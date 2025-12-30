

function [Kernel_R,Kernel_G,Kernel_B]=MseqProgCones_shift_AJM(spikes,StartEndTimes,FPT,termLengthMs,displaynum,StructNum,channel,AorB,shift)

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

Mseqfile='SequenceCones.mat';
load(Mseqfile);
NumberOfTerms = numel(SequenceCones_R)/gridsize;
%for red
if displaynum <= NumberOfTerms
    Frames = SequenceCones_R(1:length(FrameTriggerTimes),:);
elseif displaynum > 2 * NumberOfTerms && displaynum < 3 * NumberOfTerms
    wrapnum = displaynum - (2*NumberOfTerms);
    Frames = cat(1,SequenceCones_R,SequenceCones_R,SequenceCones_R(1:wrapnum,:));
elseif displaynum > 3 * NumberOfTerms && displaynum < 4 * NumberOfTerms
    wrapnum = displaynum - (3*NumberOfTerms);
    Frames = cat(1,SequenceCones_R,SequenceCones_R,SequenceCones_R,SequenceCones_R(1:wrapnum,:));
elseif displaynum > 4 * NumberOfTerms
    wrapnum = displaynum - (4*NumberOfTerms);
    Frames = cat(1,SequenceCones_R,SequenceCones_R,SequenceCones_R,SequenceCones_R,SequenceCones_R(1:wrapnum,:));
else
    wrapnum = displaynum - NumberOfTerms;
    Frames = cat(1,SequenceCones_R,SequenceCones_R(1:wrapnum,:));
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

stHpo = zeros(length(stH)-1,1);
stHpo(1:end) = stH(2:end);
stH = stH(1:length(Frames(:,1)));
stHpost = cell(1,shift-1);
for i = 1:length(stHpost)
    stHpost{i} = zeros(length(stH),1);
    stHpost{i}(1+i:end) = stH(1:end-i);
end

Kernel_R = zeros(gridsize,length(stHpost)+2);
for x = 1:gridsize
        Kernel_R(x,1) = mean(stHpo .* Frames(:,x));
        Kernel_R(x,2) = mean(stH .* Frames(:,x));
    for i = 1:length(stHpost)
        Kernel_R(x,2+i) = mean(stHpost{i}.* Frames(:,x));
    end
end

% for x = 1:gridsize
%     Kernel_R(x,1) = mean(stHpo .* Frames(:,x));
%     Kernel_R(x,2) = mean(stH .* Frames(:,x));
%     Kernel_R(x,3) = mean(stH1 .* Frames(:,x));
%     Kernel_R(x,4) = mean(stH2 .* Frames(:,x));
%     Kernel_R(x,5) = mean(stH3 .* Frames(:,x));
%     Kernel_R(x,6) = mean(stH4 .* Frames(:,x));
% end

% for x = 1:gridsize
%     PCAtemp0(x,:) = stH .* Frames(:,x);
%     PCAtemp1(x,:) = stH1 .* Frames(:,x);
%     PCAtemp2(x,:) = stH2 .* Frames(:,x);
%     PCAtemp3(x,:) = stH3 .* Frames(:,x);
% end
% PCA_R(:,:,1) = pca(PCAtemp0');
% PCA_R(:,:,2) = pca(PCAtemp1');
% PCA_R(:,:,3) = pca(PCAtemp2');
% PCA_R(:,:,4) = pca(PCAtemp3');
% 
% Kernel_R(:,1) = Kernel_R(:,1) - subKernel_R(:,1);
% Kernel_R(:,2) = Kernel_R(:,2) - subKernel_R(:,2);
% Kernel_R(:,3) = Kernel_R(:,3) - subKernel_R(:,3);
% Kernel_R(:,4) = Kernel_R(:,4) - subKernel_R(:,4);
% Kernel_R(:,5) = Kernel_R(:,5) - subKernel_R(:,5);
% Kernel_R(:,6) = Kernel_R(:,6) - subKernel_R(:,6);

%for green
if displaynum <= NumberOfTerms
    Frames = SequenceCones_G(1:length(FrameTriggerTimes),:);
elseif displaynum > 2 * NumberOfTerms && displaynum < 3 * NumberOfTerms
    wrapnum = displaynum - (2*NumberOfTerms);
    Frames = cat(1,SequenceCones_G,SequenceCones_G,SequenceCones_G(1:wrapnum,:));
elseif displaynum > 3 * NumberOfTerms && displaynum < 4 * NumberOfTerms
    wrapnum = displaynum - (3*NumberOfTerms);
    Frames = cat(1,SequenceCones_G,SequenceCones_G,SequenceCones_G,SequenceCones_G(1:wrapnum,:));
elseif displaynum > 4 * NumberOfTerms
    wrapnum = displaynum - (4*NumberOfTerms);
    Frames = cat(1,SequenceCones_G,SequenceCones_G,SequenceCones_G,SequenceCones_G,SequenceCones_G(1:wrapnum,:));
else
    wrapnum = displaynum - NumberOfTerms;
    Frames = cat(1,SequenceCones_G,SequenceCones_G(1:wrapnum,:));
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
 Kernel_G = zeros(gridsize,length(stHpost)+2);
for x = 1:gridsize
        Kernel_G(x,1) = mean(stHpo .* Frames(:,x));
        Kernel_G(x,2) = mean(stH .* Frames(:,x));
    for i = 1:length(stHpost)
        Kernel_G(x,2+i) = mean(stHpost{i}.* Frames(:,x));
    end
end
% for x = 1:gridsize
%     Kernel_G(x,1) = mean(stHpo .* Frames(:,x));
%     Kernel_G(x,2) = mean(stH .* Frames(:,x));
%     Kernel_G(x,3) = mean(stH1 .* Frames(:,x));
%     Kernel_G(x,4) = mean(stH2 .* Frames(:,x));
%     Kernel_G(x,5) = mean(stH3 .* Frames(:,x));
%     Kernel_G(x,6) = mean(stH4 .* Frames(:,x));
% end
% 
% for x = 1:gridsize
%     PCAtemp0(x,:) = stH .* Frames(:,x);
%     PCAtemp1(x,:) = stH1 .* Frames(:,x);
%     PCAtemp2(x,:) = stH2 .* Frames(:,x);
%     PCAtemp3(x,:) = stH3 .* Frames(:,x);
% end
% PCA_G(:,:,1) = pca(PCAtemp0');
% PCA_G(:,:,2) = pca(PCAtemp1');
% PCA_G(:,:,3) = pca(PCAtemp2');
% PCA_G(:,:,4) = pca(PCAtemp3');
% 
% Kernel_G(:,1) = Kernel_G(:,1) - subKernel_G(:,1);
% Kernel_G(:,2) = Kernel_G(:,2) - subKernel_G(:,2);
% Kernel_G(:,3) = Kernel_G(:,3) - subKernel_G(:,3);
% Kernel_G(:,4) = Kernel_G(:,4) - subKernel_G(:,4);
% Kernel_G(:,5) = Kernel_G(:,5) - subKernel_G(:,5);
% Kernel_G(:,6) = Kernel_G(:,6) - subKernel_G(:,6);

%for blue
if displaynum <= NumberOfTerms
    Frames = SequenceCones_B(1:length(FrameTriggerTimes),:);
elseif displaynum > 2 * NumberOfTerms && displaynum < 3 * NumberOfTerms
    wrapnum = displaynum - (2*NumberOfTerms);
    Frames = cat(1,SequenceCones_B,SequenceCones_B,SequenceCones_B(1:wrapnum,:));
elseif displaynum > 3 * NumberOfTerms && displaynum < 4 * NumberOfTerms
    wrapnum = displaynum - (3*NumberOfTerms);
    Frames = cat(1,SequenceCones_B,SequenceCones_B,SequenceCones_B,SequenceCones_B(1:wrapnum,:));
elseif displaynum > 4 * NumberOfTerms
    wrapnum = displaynum - (4*NumberOfTerms);
    Frames = cat(1,SequenceCones_B,SequenceCones_B,SequenceCones_B,SequenceCones_B,SequenceCones_B(1:wrapnum,:));
else
    wrapnum = displaynum - NumberOfTerms;
    Frames = cat(1,SequenceCones_B,SequenceCones_B(1:wrapnum,:));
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

Kernel_B = zeros(gridsize,length(stHpost)+2);
for x = 1:gridsize
        Kernel_B(x,1) = mean(stHpo .* Frames(:,x));
        Kernel_B(x,2) = mean(stH .* Frames(:,x));
    for i = 1:length(stHpost)
        Kernel_B(x,2+i) = mean(stHpost{i}.* Frames(:,x));
    end
end

% for x = 1:gridsize
%     Kernel_B(x,1) = mean(stHpo .* Frames(:,x));
%     Kernel_B(x,2) = mean(stH .* Frames(:,x));
%     Kernel_B(x,3) = mean(stH1 .* Frames(:,x));
%     Kernel_B(x,4) = mean(stH2 .* Frames(:,x));
%     Kernel_B(x,5) = mean(stH3 .* Frames(:,x));
%     Kernel_B(x,6) = mean(stH4 .* Frames(:,x));
% end

% for x = 1:gridsize
%     PCAtemp0(x,:) = stH .* Frames(:,x);
%     PCAtemp1(x,:) = stH1 .* Frames(:,x);
%     PCAtemp2(x,:) = stH2 .* Frames(:,x);
%     PCAtemp3(x,:) = stH3 .* Frames(:,x);
% end
% PCA_B(:,:,1) = pca(PCAtemp0');
% PCA_B(:,:,2) = pca(PCAtemp1');
% PCA_B(:,:,3) = pca(PCAtemp2');
% PCA_B(:,:,4) = pca(PCAtemp3');

% Kernel_B(:,1) = Kernel_B(:,1) - subKernel_B(:,1);
% Kernel_B(:,2) = Kernel_B(:,2) - subKernel_B(:,2);
% Kernel_B(:,3) = Kernel_B(:,3) - subKernel_B(:,3);
% Kernel_B(:,4) = Kernel_B(:,4) - subKernel_B(:,4);
% Kernel_B(:,5) = Kernel_B(:,5) - subKernel_B(:,5);
% Kernel_B(:,6) = Kernel_B(:,6) - subKernel_B(:,6);
for i = 1:(length(stHpost)+1)/4
%this paragraph interpolates the 16x16 grid
  KernelSr.Mseq0 = interp2(reshape(Kernel_R(:,2+i-1),16,16),2);
    KernelSr.Mseq1 = interp2(reshape(Kernel_R(:,3+i-1),16,16),2);
    KernelSr.Mseq2 = interp2(reshape(Kernel_R(:,4+i-1),16,16),2);
    KernelSr.Mseq3 = interp2(reshape(Kernel_R(:,5+i-1),16,16),2);

% 
% KernelS.Mseq0 = reshape(Kernel_R(:,2),16,16);
% KernelS.Mseq1 = reshape(Kernel_R(:,3),16,16);
% KernelS.Mseq2 = reshape(Kernel_R(:,4),16,16);
% KernelS.Mseq3 = reshape(Kernel_R(:,5),16,16);

%scrsz = get(groot,'ScreenSize');
%figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
figure
ax1 = subplot(3,4,3);
imagesc(KernelSr.Mseq1)
%colormap(ax1, autumn)
v = caxis;
title(['data ',num2str(StructNum),' channel ',num2str(channel),' A,B,C ',num2str(AorB)])
hold on
ax2 = subplot(3,4,1);
imagesc(KernelSr.Mseq3)
%colormap(ax2, autumn)
caxis(v);
hold on
ax3 = subplot(3,4,2);
imagesc(KernelSr.Mseq2)
%colormap(ax3, autumn)
caxis(v)
hold on
ax4 = subplot(3,4,4);
imagesc(KernelSr.Mseq0)
%colormap(ax4, autumn)
caxis(v);
%colorbar
hold on
%this paragraph interpolates the 16x16 grid
  KernelSg.Mseq0 = interp2(reshape(Kernel_G(:,2+i-1),16,16),2);
    KernelSg.Mseq1 = interp2(reshape(Kernel_G(:,3+i-1),16,16),2);
    KernelSg.Mseq2 = interp2(reshape(Kernel_G(:,4+i-1),16,16),2);
    KernelSg.Mseq3 = interp2(reshape(Kernel_G(:,5+i-1),16,16),2);

% 
% KernelS.Mseq0 = reshape(Kernel_G(:,2),16,16);
% KernelS.Mseq1 = reshape(Kernel_G(:,3),16,16);
% KernelS.Mseq2 = reshape(Kernel_G(:,4),16,16);
% KernelS.Mseq3 = reshape(Kernel_G(:,5),16,16);

ax5 = subplot(3,4,7);
imagesc(KernelSg.Mseq1)
%colormap(ax5, summer)
v = caxis;
hold on
ax6 = subplot(3,4,5);
imagesc(KernelSg.Mseq3)
%colormap(ax6, summer)
caxis(v);
hold on
ax7 = subplot(3,4,6);
imagesc(KernelSg.Mseq2)
%colormap(ax7, summer)
caxis(v)
hold on
ax8 = subplot(3,4,8);
imagesc(KernelSg.Mseq0)
%colormap(ax8, summer)
caxis(v);
%colorbar
hold on
%this paragraph interpolates the 16x16 grid
  KernelSb.Mseq0 = interp2(reshape(Kernel_B(:,2+i-1),16,16),2);
    KernelSb.Mseq1 = interp2(reshape(Kernel_B(:,3+i-1),16,16),2);
    KernelSb.Mseq2 = interp2(reshape(Kernel_B(:,4+i-1),16,16),2);
    KernelSb.Mseq3 = interp2(reshape(Kernel_B(:,5+i-1),16,16),2);


% KernelS.Mseq0 = reshape(Kernel_B(:,2),16,16);
% KernelS.Mseq1 = reshape(Kernel_B(:,3),16,16);
% KernelS.Mseq2 = reshape(Kernel_B(:,4),16,16);
% KernelS.Mseq3 = reshape(Kernel_B(:,5),16,16);

ax9 = subplot(3,4,11);
imagesc(KernelSb.Mseq1)
%colormap(ax9, winter)
v = caxis;
hold on
ax10 = subplot(3,4,9);
imagesc(KernelSb.Mseq3)
%colormap(ax10, winter)
caxis(v);
hold on
ax11 = subplot(3,4,10);
imagesc(KernelSb.Mseq2)
%colormap(ax11, winter)
caxis(v)
hold on
ax12 = subplot(3,4,12);
imagesc(KernelSb.Mseq0)
%colormap(ax12, winter)
caxis(v);
%colorbar

end
%figure
% subplot(4,4,1), imagesc(interp2(reshape(PCA_R(:,1,4),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,2), imagesc(interp2(reshape(PCA_R(:,2,4),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,3), imagesc(interp2(reshape(PCA_R(:,3,4),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,4), imagesc(interp2(reshape(PCA_R(:,4,4),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,5), imagesc(interp2(reshape(PCA_R(:,1,3),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,6), imagesc(interp2(reshape(PCA_R(:,2,3),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,7), imagesc(interp2(reshape(PCA_R(:,3,3),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,8), imagesc(interp2(reshape(PCA_R(:,4,3),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,9), imagesc(interp2(reshape(PCA_R(:,1,2),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,10), imagesc(interp2(reshape(PCA_R(:,2,2),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,11), imagesc(interp2(reshape(PCA_R(:,3,2),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,12), imagesc(interp2(reshape(PCA_R(:,4,2),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,13), imagesc(interp2(reshape(PCA_R(:,1,1),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,14), imagesc(interp2(reshape(PCA_R(:,2,1),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,15), imagesc(interp2(reshape(PCA_R(:,3,1),16,16),2))
% %colormap(autumn)
% hold on
% subplot(4,4,16), imagesc(interp2(reshape(PCA_R(:,4,1),16,16),2))
% %colormap(autumn)
% 
% figure
% subplot(4,4,1), imagesc(interp2(reshape(PCA_G(:,1,4),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,2), imagesc(interp2(reshape(PCA_G(:,2,4),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,3), imagesc(interp2(reshape(PCA_G(:,3,4),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,4), imagesc(interp2(reshape(PCA_G(:,4,4),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,5), imagesc(interp2(reshape(PCA_G(:,1,3),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,6), imagesc(interp2(reshape(PCA_G(:,2,3),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,7), imagesc(interp2(reshape(PCA_G(:,3,3),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,8), imagesc(interp2(reshape(PCA_G(:,4,3),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,9), imagesc(interp2(reshape(PCA_G(:,1,2),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,10), imagesc(interp2(reshape(PCA_G(:,2,2),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,11), imagesc(interp2(reshape(PCA_G(:,3,2),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,12), imagesc(interp2(reshape(PCA_G(:,4,2),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,13), imagesc(interp2(reshape(PCA_G(:,1,1),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,14), imagesc(interp2(reshape(PCA_G(:,2,1),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,15), imagesc(interp2(reshape(PCA_G(:,3,1),16,16),2))
% %colormap(summer)
% hold on
% subplot(4,4,16), imagesc(interp2(reshape(PCA_G(:,4,1),16,16),2))
% %colormap(summer)
% 
% figure
% subplot(4,4,1), imagesc(interp2(reshape(PCA_B(:,1,4),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,2), imagesc(interp2(reshape(PCA_B(:,2,4),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,3), imagesc(interp2(reshape(PCA_B(:,3,4),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,4), imagesc(interp2(reshape(PCA_B(:,4,4),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,5), imagesc(interp2(reshape(PCA_B(:,1,3),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,6), imagesc(interp2(reshape(PCA_B(:,2,3),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,7), imagesc(interp2(reshape(PCA_B(:,3,3),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,8), imagesc(interp2(reshape(PCA_B(:,4,3),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,9), imagesc(interp2(reshape(PCA_B(:,1,2),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,10), imagesc(interp2(reshape(PCA_B(:,2,2),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,11), imagesc(interp2(reshape(PCA_B(:,3,2),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,12), imagesc(interp2(reshape(PCA_B(:,4,2),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,13), imagesc(interp2(reshape(PCA_B(:,1,1),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,14), imagesc(interp2(reshape(PCA_B(:,2,1),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,15), imagesc(interp2(reshape(PCA_B(:,3,1),16,16),2))
% %colormap(winter)
% hold on
% subplot(4,4,16), imagesc(interp2(reshape(PCA_B(:,4,1),16,16),2))
% %colormap(winter)









