
[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

name = 'Enter cell number to analyze';  %%This opens an input GUI
prompt = {'Cell #','AorB?','data structure fields'};
numlines = 1;
defaultparams = {'5','1','[1 2]'};
params = inputdlg(prompt,name,numlines,defaultparams);
unitnum = str2double(params{1});
AorB = str2double(params{2});
fields = str2num(params{3});

% numchannels = length(channels);
% b = find(GoodUnits(:,2) > numchannels);
% a = find(GoodUnits(:,2) <= numchannels);
% GoodUnitBs = GoodUnits(b,:);
% GoodUnitAs = GoodUnits(a,:);


for r = 1:length(fields)
    datanum = fields(r);
    FPT = str2double(data(datanum).results{4,2}) / 10;
    gridsize = str2double(data(datanum).results{3,2});
    if gridsize < 10 || gridsize > 20
        display('gridsize is either too small or too big');
    end
    degperpix = gridsize / 16;
    switch AorB
        case 1
            kA = data(datanum).kernelAs(:,:,unitnum);
            KernelS.MseqN1 = interp2(reshape(kA(:,1),16,16),2);
            KernelS.Mseq0 = interp2(reshape(kA(:,2),16,16),2);
            KernelS.Mseq1 = interp2(reshape(kA(:,3),16,16),2);
            KernelS.Mseq2 = interp2(reshape(kA(:,4),16,16),2);
            KernelS.Mseq3 = interp2(reshape(kA(:,5),16,16),2);
            KernelS.Mseq4 = interp2(reshape(kA(:,6),16,16),2);
          
        case 2
            kB = data(datanum).kernelBs(:,:,unitnum);
            KernelS.MseqN1 = interp2(reshape(kB(:,1),16,16),2);
            KernelS.Mseq0 = interp2(reshape(kB(:,2),16,16),2);
            KernelS.Mseq1 = interp2(reshape(kB(:,3),16,16),2);
            KernelS.Mseq2 = interp2(reshape(kB(:,4),16,16),2);
            KernelS.Mseq3 = interp2(reshape(kB(:,5),16,16),2);
            KernelS.Mseq4 = interp2(reshape(kB(:,6),16,16),2);
        case 3
            kC = data(datanum).kernelCs(:,:,unitnum);
            KernelS.MseqN1 = interp2(reshape(kC(:,1),16,16),2);
            KernelS.Mseq0 = interp2(reshape(kC(:,2),16,16),2);
            KernelS.Mseq1 = interp2(reshape(kC(:,3),16,16),2);
            KernelS.Mseq2 = interp2(reshape(kC(:,4),16,16),2);
            KernelS.Mseq3 = interp2(reshape(kC(:,5),16,16),2);
            KernelS.Mseq4 = interp2(reshape(kC(:,6),16,16),2);
    end
    
    scrsz = get(groot,'ScreenSize');
    figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
    subplot(1,5,4)
    imagesc(KernelS.Mseq0)
    hold on
    subplot(1,5,3)
    imagesc(KernelS.Mseq1)
    hold on
    subplot(1,5,2)
    imagesc(KernelS.Mseq2)
    hold on
    subplot(1,5,1)
    imagesc(KernelS.Mseq3)
    hold on
end