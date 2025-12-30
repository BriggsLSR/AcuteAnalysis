%% This code plots 8 subplots of Mseq
function [Kernel,PCA]=MseqProg(spikes,StartEndTimes,FPT,subtractkernel,termLengthMs,displaynum,StructNum,channel,AorB);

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

stH = stH(1:length(Frames(:,1)));
stH1 = zeros(length(stH),1);
stH1(2:end) = stH(1:end-1);
stH2 = zeros(length(stH),1);
stH2(3:end) = stH(1:end-2);
stH3 = zeros(length(stH),1);
stH3(4:end) = stH(1:end-3);
stH4 = zeros(length(stH),1);
stH4(5:end) = stH(1:end-4);
stH5 = zeros(length(stH),1);
stH5(6:end) = stH(1:end-5);
stH6 = zeros(length(stH),1);
stH6(7:end) = stH(1:end-6);
stH7 = zeros(length(stH),1);
stH7(8:end) = stH(1:end-7);
stH8 = zeros(length(stH),1);
stH8(9:end) = stH(1:end-8);
stHpo = zeros(length(stH),1);
stHpo(1:end-1) = stH(2:end);


for x = 1:gridsize
    Kernel(x,1) = mean(stHpo .* Frames(:,x));
    Kernel(x,2) = mean(stH .* Frames(:,x));
    Kernel(x,3) = mean(stH1 .* Frames(:,x));
    Kernel(x,4) = mean(stH2 .* Frames(:,x));
    Kernel(x,5) = mean(stH3 .* Frames(:,x));
    Kernel(x,6) = mean(stH4 .* Frames(:,x));
    Kernel(x,7) = mean(stH5 .* Frames(:,x));
    Kernel(x,8) = mean(stH6 .* Frames(:,x));
    Kernel(x,9) = mean(stH7 .* Frames(:,x));
    Kernel(x,10) = mean(stH8 .* Frames(:,x));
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
% for x = 1:gridsize % this is just to avoid error
%     PCAtemp0(x,:) = stH .* Frames(:,x);
%     PCAtemp1(x,:) = stH1 .* Frames(:,x);
%     PCAtemp2(x,:) = stH2 .* Frames(:,x);
%     PCAtemp3(x,:) = stH3 .* Frames(:,x);
%     PCAtemp4(x,:) = stH4 .* Frames(:,x);
%     PCAtemp5(x,:) = stH5 .* Frames(:,x);
%     PCAtemp6(x,:) = stH6 .* Frames(:,x);
%     PCAtemp7(x,:) = stH7 .* Frames(:,x);
%     PCAtemp8(x,:) = stH8 .* Frames(:,x);
% end
% [PCA(:,:,1),score,eig(:,:,1)] = pca(PCAtemp0');
% [PCA(:,:,2),score,eig(:,:,2)] = pca(PCAtemp1');
% [PCA(:,:,3),score,eig(:,:,3)] = pca(PCAtemp2');
% [PCA(:,:,4),score,eig(:,:,4)] = pca(PCAtemp3');
% [PCA(:,:,5),score,eig(:,:,5)] = pca(PCAtemp4');
% [PCA(:,:,6),score,eig(:,:,6)] = pca(PCAtemp5');
% [PCA(:,:,7),score,eig(:,:,7)] = pca(PCAtemp6');
% [PCA(:,:,8),score,eig(:,:,8)] = pca(PCAtemp7');
% [PCA(:,:,9),score,eig(:,:,9)] = pca(PCAtemp8');
% eig = squeeze(eig);
% 
% Kernel(:,1) = Kernel(:,1) - subtractkernel(:,1);
% Kernel(:,2) = Kernel(:,2) - subtractkernel(:,2);
% Kernel(:,3) = Kernel(:,3) - subtractkernel(:,3);
% Kernel(:,4) = Kernel(:,4) - subtractkernel(:,4);
% Kernel(:,5) = Kernel(:,5) - subtractkernel(:,5);
% Kernel(:,6) = Kernel(:,6) - subtractkernel(:,6);
% Kernel(:,7) = Kernel(:,7) - subtractkernel(:,7);
% Kernel(:,8) = Kernel(:,8) - subtractkernel(:,8);
% Kernel(:,9) = Kernel(:,9) - subtractkernel(:,9);
% Kernel(:,10) = Kernel(:,10) - subtractkernel(:,10);

%% this section interpolates your 16x16 grid and could mask some RFs
KernelS.Mseq0 = interp2(reshape(Kernel(:,2),16,16),2);
KernelS.Mseq1 = interp2(reshape(Kernel(:,3),16,16),2);
KernelS.Mseq2 = interp2(reshape(Kernel(:,4),16,16),2);
KernelS.Mseq3 = interp2(reshape(Kernel(:,5),16,16),2);
KernelS.Mseq4 = interp2(reshape(Kernel(:,6),16,16),2);
KernelS.Mseq5 = interp2(reshape(Kernel(:,7),16,16),2);
KernelS.Mseq6 = interp2(reshape(Kernel(:,8),16,16),2);
KernelS.Mseq7 = interp2(reshape(Kernel(:,9),16,16),2);
KernelS.Mseq8 = interp2(reshape(Kernel(:,10),16,16),2);

% KernelS.Mseq0 = reshape(Kernel(:,2),16,16);  
% KernelS.Mseq1 = reshape(Kernel(:,3),16,16);
% KernelS.Mseq2 = reshape(Kernel(:,4),16,16);
% KernelS.Mseq3 = reshape(Kernel(:,5),16,16);
% KernelS.Mseq4 = reshape(Kernel(:,6),16,16);
% KernelS.Mseq5 = reshape(Kernel(:,7),16,16);
% KernelS.Mseq6 = reshape(Kernel(:,8),16,16);
% KernelS.Mseq7 = reshape(Kernel(:,9),16,16);
% KernelS.Mseq8 = reshape(Kernel(:,10),16,16);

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
%colorbar
hold on

% figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3]) %Plots longer latencies for each figure if needed 
% subplot(1,5,3)
% imagesc(KernelS.Mseq6)
% v = caxis;
% title(['data ',num2str(StructNum),' channel ',num2str(channel),' A,B,C ',num2str(AorB)])
% hold on
% subplot(1,5,1)
% imagesc(KernelS.Mseq8)
% caxis(v);
% hold on
% subplot(1,5,2)
% imagesc(KernelS.Mseq7)
% caxis(v)
% hold on
% subplot(1,5,4)
% imagesc(KernelS.Mseq5)
% caxis(v);
% hold on
% subplot(1,5,5)
% imagesc(KernelS.Mseq4)
% caxis(v);

%<<<<<<< .mine
%win = [5:57];
%plot the impluse-response curves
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
%||||||| .r394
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
    
% =======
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
% >>>>>>> .r401

% figure %% this plots an interpolated version of the 16x16 grid and could
% average out some good stuff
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

% figure
% subplot(4,4,1), imagesc(reshape(PCA(:,1,4),16,16))
% hold on
% subplot(4,4,2), imagesc(reshape(PCA(:,2,4),16,16))
% hold on
% subplot(4,4,3), imagesc(reshape(PCA(:,3,4),16,16))
% hold on
% subplot(4,4,4), imagesc(reshape(PCA(:,4,4),16,16))
% hold on
% subplot(4,4,5), imagesc(reshape(PCA(:,1,3),16,16))
% hold on
% subplot(4,4,6), imagesc(reshape(PCA(:,2,3),16,16))
% hold on
% subplot(4,4,7), imagesc(reshape(PCA(:,3,3),16,16))
% hold on
% subplot(4,4,8), imagesc(reshape(PCA(:,4,3),16,16))
% hold on
% subplot(4,4,9), imagesc(reshape(PCA(:,1,2),16,16))
% hold on
% subplot(4,4,10), imagesc(reshape(PCA(:,2,2),16,16))
% hold on
% subplot(4,4,11), imagesc(reshape(PCA(:,3,2),16,16))
% hold on
% subplot(4,4,12), imagesc(reshape(PCA(:,4,2),16,16))
% hold on
% subplot(4,4,13), imagesc(reshape(PCA(:,1,1),16,16))
% hold on
% subplot(4,4,14), imagesc(reshape(PCA(:,2,1),16,16))
% hold on
% subplot(4,4,15), imagesc(reshape(PCA(:,3,1),16,16))
% hold on
% subplot(4,4,16), imagesc(reshape(PCA(:,4,1),16,16))










