

function Kernel = MseqProg_more_shift_AJM(spikes,StartEndTimes,FPT,termLengthMs,displaynum,StructNum,channel,AorB,shift);
%Companion function for MseqAnal_more_shift_AJM
% [Kernel,PCA]=MseqProg(spikes,StartEndTimes,FPT,subtractkernel,termLengthMs,displaynum,StructNum,channel,AorB);
timestart = StartEndTimes(1);
timeend = StartEndTimes(2);
spiketimes = spikes * 1000;
gridsize = 16*16;
if isempty(displaynum) == 1
displaydur = 1000 * (timeend - timestart);
displaynum = round((displaydur) / (FPT * termLengthMs));
else
    displaydur = displaynum * FPT * termLengthMs;
end
edge = (0:(FPT * termLengthMs):displaydur);
FrameTriggerTimes = (0:(FPT * termLengthMs):displaydur);
spiketimes(find(spiketimes > FrameTriggerTimes(end)+(termLengthMs*FPT))) = [];
stH = histc(spiketimes,edge);

Mseqfile='Sequence.mat';
load(Mseqfile);
NumberOfTerms = numel(Sequence)/gridsize;

if displaynum <= NumberOfTerms
    Frames = Sequence(1:length(FrameTriggerTimes),:);
elseif displaynum > 2 * NumberOfTerms && displaynum < 3 * NumberOfTerms
    wrapnum = displaynum - (2*NumberOfTerms);
    Frames = cat(1,Sequence,Sequence,Sequence(1:wrapnum,:));
elseif displaynum > 3 * NumberOfTerms && displaynum < 4 * NumberOfTerms
    wrapnum = displaynum - (3*NumberOfTerms);
    Frames = cat(1,Sequence,Sequence,Sequence,Sequence(1:wrapnum,:));
elseif displaynum > 4 * NumberOfTerms
    wrapnum = displaynum - (4*NumberOfTerms);
    Frames = cat(1,Sequence,Sequence,Sequence,Sequence,Sequence(1:wrapnum,:));
else
    wrapnum = displaynum - NumberOfTerms;
    Frames = cat(1,Sequence,Sequence(1:wrapnum,:));
end

% stH = stH(1:length(Frames(:,1)));
% stH1 = zeros(length(stH),1);
% stH1(2:end) = stH(1:end-1);
% stH2 = zeros(length(stH),1);
% stH2(3:end) = stH(1:end-2);
% stH3 = zeros(length(stH),1);
% stH3(4:end) = stH(1:end-3);
% stH4 = zeros(length(stH),1);
% stH4(5:end) = stH(1:end-4);
% stHpo = zeros(length(stH),1);
% stHpo(1:end-1) = stH(2:end);
stHpo = zeros(length(stH),1);
stHpo(1:end-1) = stH(2:end);
stH = stH(1:length(Frames(:,1)));
stHpost = cell(1,shift-1);
for i = 1:length(stHpost)
    stHpost{i} = zeros(length(stH),1);
    stHpost{i}(1+i:end) = stH(1:end-i);
end

% for x = 1:gridsize
%     Kernel(x,1) = mean(stHpo .* Frames(:,x));
%     Kernel(x,2) = mean(stH .* Frames(:,x));
%     Kernel(x,3) = mean(stH1 .* Frames(:,x));
%     Kernel(x,4) = mean(stH2 .* Frames(:,x));
%     Kernel(x,5) = mean(stH3 .* Frames(:,x));
%     Kernel(x,6) = mean(stH4 .* Frames(:,x));
% end
Kernel = zeros(gridsize,length(stHpost)+2);
for x = 1:gridsize
        Kernel(x,1) = mean(stHpo .* Frames(:,x));
        Kernel(x,2) = mean(stH .* Frames(:,x));
    for i = 1:length(stHpost)
        Kernel(x,2+i) = mean(stHpost{i}.* Frames(:,x));
    end
end

% for x = 1:gridsize
%     PCAtemp0(x,:) = stH .* Frames(:,x);
%     PCAtemp1(x,:) = stH1 .* Frames(:,x);
%     PCAtemp2(x,:) = stH2 .* Frames(:,x);
%     PCAtemp3(x,:) = stH3 .* Frames(:,x);
% end
% PCA(:,:,1) = pca(PCAtemp0');
% PCA(:,:,2) = pca(PCAtemp1');
% PCA(:,:,3) = pca(PCAtemp2');
% PCA(:,:,4) = pca(PCAtemp3');

% Kernel(:,1) = Kernel(:,1) - subtractkernel(:,1);
% Kernel(:,2) = Kernel(:,2) - subtractkernel(:,2);
% Kernel(:,3) = Kernel(:,3) - subtractkernel(:,3);
% Kernel(:,4) = Kernel(:,4) - subtractkernel(:,4);
% Kernel(:,5) = Kernel(:,5) - subtractkernel(:,5);
% Kernel(:,6) = Kernel(:,6) - subtractkernel(:,6);

for i = 1:(length(stHpost)+1)/4
    KernelS.Mseq0 = interp2(reshape(Kernel(:,2+i-1),16,16),2);
    KernelS.Mseq1 = interp2(reshape(Kernel(:,3+i-1),16,16),2);
    KernelS.Mseq2 = interp2(reshape(Kernel(:,4+i-1),16,16),2);
    KernelS.Mseq3 = interp2(reshape(Kernel(:,5+i-1),16,16),2);

    scrsz = get(groot,'ScreenSize');
    figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
    subplot(1,5,3)
    imagesc(KernelS.Mseq1)
    v = caxis;
    title(['data ',num2str(StructNum),' channel ',num2str(channel),' A,B,C ',num2str(AorB)])
    hold on
    subplot(1,5,1)
    imagesc(KernelS.Mseq3)
    caxis(v);
    hold on
    subplot(1,5,2)
    imagesc(KernelS.Mseq2)
    caxis(v)
    hold on
    subplot(1,5,4)
    imagesc(KernelS.Mseq0)
    caxis(v);
    % save
end

%colorbar
% hold on

% win = [5:57];
% %plot the impluse-response curves
% [f,z] = max(max(KernelS.Mseq1(win,win)));
% [c,d] = max(KernelS.Mseq1(win,z));
% [a,b] = max(max(KernelS.Mseq2(win,win)));
% [g,h] = max(KernelS.Mseq2(win,b));
%             Cntrpix1 = [win(z),win(d)];
%             Cntrpix2 = [win(b),win(h)];
% if z > b
%     ONpix = Cntrpix1;
% else ONpix = Cntrpix2;
% end
%     
% 
% [i,j] = min(min(KernelS.Mseq1(win,win)));
% [k,l] = min(KernelS.Mseq1(win,j));
% [m,n] = min(min(KernelS.Mseq2(win,win)));
% [o,p] = min(KernelS.Mseq2(win,n));
%             Cntrpix3 = [win(j),win(l)];
%             Cntrpix4 = [win(n),win(p)];
% if j < n
%     OFFpix = Cntrpix3;
% else OFFpix = Cntrpix4;
% end
% 
% RFpixY = (ONpix(1)-4:1:ONpix(1)+4);
% RFpixX = (ONpix(2)-4:1:ONpix(2)+4);
% RF = KernelS.Mseq2(RFpixX,RFpixY);
% [f,z] = max(max(RF));
% [c,d] = max(RF(:,z));
% ONpix = [z,d];
% [i,j] = min(min(RF));
% [k,l] = min(RF(:,j));
% OFFpix = [j,l];
% tempRF = cat(3,KernelS.Mseq3(RFpixX,RFpixY),KernelS.Mseq2(RFpixX,RFpixY),KernelS.Mseq1(RFpixX,RFpixY),KernelS.Mseq0(RFpixX,RFpixY));
% 
% xaxis = [-3*FPT*10 -2*FPT*10 -10*FPT 0];
% ONImpRes = tempRF(ONpix(1),ONpix(2),:);
% ONImpRes = reshape(ONImpRes,[1 4]);
% OFFImpRes = tempRF(OFFpix(1),OFFpix(2),:);
% OFFImpRes = reshape(OFFImpRes,[1 4]);
% subplot(1,5,5), plot(xaxis, ONImpRes,'r')
% hold on
% subplot(1,5,5), plot(xaxis, OFFImpRes,'b')
% 
% figure
% subplot(4,4,1), imagesc(interp2(reshape(PCA(:,1,4),16,16),2))
% hold on
% subplot(4,4,2), imagesc(interp2(reshape(PCA(:,2,4),16,16),2))
% hold on
% subplot(4,4,3), imagesc(interp2(reshape(PCA(:,3,4),16,16),2))
% hold on
% subplot(4,4,4), imagesc(interp2(reshape(PCA(:,4,4),16,16),2))
% hold on
% subplot(4,4,5), imagesc(interp2(reshape(PCA(:,1,3),16,16),2))
% hold on
% subplot(4,4,6), imagesc(interp2(reshape(PCA(:,2,3),16,16),2))
% hold on
% subplot(4,4,7), imagesc(interp2(reshape(PCA(:,3,3),16,16),2))
% hold on
% subplot(4,4,8), imagesc(interp2(reshape(PCA(:,4,3),16,16),2))
% hold on
% subplot(4,4,9), imagesc(interp2(reshape(PCA(:,1,2),16,16),2))
% hold on
% subplot(4,4,10), imagesc(interp2(reshape(PCA(:,2,2),16,16),2))
% hold on
% subplot(4,4,11), imagesc(interp2(reshape(PCA(:,3,2),16,16),2))
% hold on
% subplot(4,4,12), imagesc(interp2(reshape(PCA(:,4,2),16,16),2))
% hold on
% subplot(4,4,13), imagesc(interp2(reshape(PCA(:,1,1),16,16),2))
% hold on
% subplot(4,4,14), imagesc(interp2(reshape(PCA(:,2,1),16,16),2))
% hold on
% subplot(4,4,15), imagesc(interp2(reshape(PCA(:,3,1),16,16),2))
% hold on
% subplot(4,4,16), imagesc(interp2(reshape(PCA(:,4,1),16,16),2))









