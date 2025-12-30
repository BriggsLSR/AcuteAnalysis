
[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

name = 'Enter cells to analyze';  %%This opens an input GUI
prompt = {'Cell #s','AorBs?','data structure fields'};
numlines = 1;
defaultparams = {'[6 6]','[1 2]','[1 2]'};
params = inputdlg(prompt,name,numlines,defaultparams);
unitnum = str2num(params{1});
AorB = str2num(params{2});
fields = str2num(params{3});

for i = 1:length(unitnum)
    datanum = fields(1); %use the STAs for the no-LED condition only
    FPT = str2double(data(datanum).results{4,2}) / 10;
    gridsize = str2double(data(datanum).results{3,2});
    if gridsize < 10 || gridsize > 20
        display('gridsize is either too small or too big');
    end
    degperpix = gridsize / 16;
    switch AorB(i)
        case 1
            kA = data(datanum).kernelAs(:,:,unitnum(i));
            KernelS.MseqN1 = interp2(reshape(kA(:,1),16,16),2);
            KernelS.Mseq0 = interp2(reshape(kA(:,2),16,16),2);
            KernelS.Mseq1 = interp2(reshape(kA(:,3),16,16),2);
            KernelS.Mseq2 = interp2(reshape(kA(:,4),16,16),2);
            KernelS.Mseq3 = interp2(reshape(kA(:,5),16,16),2);
            KernelS.Mseq4 = interp2(reshape(kA(:,6),16,16),2);

        case 2
            kB = data(datanum).kernelBs(:,:,unitnum(i));
            KernelS.MseqN1 = interp2(reshape(kB(:,1),16,16),2);
            KernelS.Mseq0 = interp2(reshape(kB(:,2),16,16),2);
            KernelS.Mseq1 = interp2(reshape(kB(:,3),16,16),2);
            KernelS.Mseq2 = interp2(reshape(kB(:,4),16,16),2);
            KernelS.Mseq3 = interp2(reshape(kB(:,5),16,16),2);
            KernelS.Mseq4 = interp2(reshape(kB(:,6),16,16),2);
        case 3
            kC = data(datanum).kernelCs(:,:,unitnum(i));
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

for m = 1:length(fields) %add a for loop for each tuning curve type
    r=fields(m);
    totaldur = data(r).gratcyclets(3) - data(r).gratcyclets(2);
    switch AorB(1)
        case 1
            spikes1 = data(r).unitAts(:,unitnum(1));
        case 2
            spikes1 = data(r).unitBts(:,unitnum(1));
        case 3
            spikes1 = data(r).unitCts(:,unitnum(1));
    end
    switch AorB(2)
        case 1
            spikes2 = data(r).unitAts(:,unitnum(2));
        case 2
            spikes2 = data(r).unitBts(:,unitnum(2));
        case 3
            spikes2 = data(r).unitCts(:,unitnum(2));
    end

    %edges of our time bins (1ms bins)
    edge = (0:0.001:totaldur);
    win = 50;
    uAH = []; uBH = []; uCH = []; lengthAs = []; lengthBs = []; lengthCs = [];
    uAHS = []; uBHS = []; uCHS = []; lengthAsS = []; lengthBsS = []; lengthCsS = [];
    %grab the time stamps for the beginning of the stimulus display on each trial
    gratts = data(r).gratcyclets;

    for x = 1:length(gratts)
        aA = []; uA = []; aAS = []; uAS = []; %find all unitsA TSs that occured within 1 sec following the current TS
        aA = find(spikes1 > gratts(x) & spikes1 < gratts(x) + totaldur);
        %convert all TSs to be relative to the current A2TS
        uA = spikes1(aA) - gratts(x);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthAs(x) = length(uA);
        %if any TSs met our criteria
        if length(uA) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
            uAH(:,x) = histc(uA,edge);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            uAH(:,x) = zeros(length(edge),1);
        end
        %here we grab the shuffled spikes
        if x ~= length(gratts)
            aAS = find(spikes1 > gratts(x+1) & spikes1 < gratts(x+1) + totaldur);
            uAS = spikes1(aAS) - gratts(x+1);
            lengthAsS(x) = length(uAS);
            if length(uAS) > 1
                uAHS(:,x) = histc(uAS,edge);
            else
                uAHS(:,x) = zeros(length(edge),1);
            end
        else aAS = find(spikes1 > gratts(1) & spikes1 < gratts(1) + totaldur);
            uAS = spikes1(aAS) - gratts(1);
            lengthAsS(x) = length(uAS);
            if length(uAS) > 1
                uAHS(:,x) = histc(uAS,edge);
            else
                uAHS(:,x) = zeros(length(edge),1);
            end
        end

        aB = []; uB = []; aBS = []; uBS = [];
        aB = find(spikes2 > gratts(x) & spikes2 < gratts(x) + totaldur);
        uB = spikes2(aB) - gratts(x);
        lengthBs(x) = length(uB);
        if length(uB) > 1
            uBH(:,x) = histc(uB,edge);
        else
            uBH(:,x) = zeros(length(edge),1);
        end

        if x ~= length(gratts)
            aBS = find(spikes2 > gratts(x+1) & spikes2 < gratts(x+1) + totaldur);
            uBS = spikes2(aBS) - gratts(x+1);
            lengthBsS(x) = length(uBS);
            if length(uBS) > 1
                uBHS(:,x) = histc(uBS,edge);
            else
                uBHS(:,x) = zeros(length(edge),1);
            end
        else aBS = find(spikes2 > gratts(1) & spikes2 < gratts(1) + totaldur);
            uBS = spikes2(aBS) - gratts(1);
            lengthBsS(x) = length(uBS);
            if length(uBS) > 1
                uBHS(:,x) = histc(uBS,edge);
            else
                uBHS(:,x) = zeros(length(edge),1);
            end
        end
    end

    Xcorr = zeros(length(gratts),(win*2 + 1));

    for f = 1:length(gratts)
            Xcorr(f,:) = xcorr(uAH(:,f),uBH(:,f),win) / lengthAs(f);
            Shufcorr(f,:) = xcorr(uAH(:,f),uBHS(:,f),win) / lengthAs(f);
            XcorrShuf(f,:) = Xcorr(f,:) - Shufcorr(f,:);
    end

    sumXcorr(m,:) = sum(Xcorr,1);
    sumXcorrShuf(m,:) = sum(XcorrShuf,1);
    sigXcorrpos(m,:) = mean(sumXcorrShuf(m,:),2) + 2*std(sumXcorrShuf(m,:),0,2);
    sigXcorrneg(m,:) = mean(sumXcorrShuf(m,:),2) - 2*std(sumXcorrShuf(m,:),0,2);
end

    figure
         plot((-25:1:24),sumXcorrShuf(1,26:75),'k')
            set(gca,'XLim',[-25 24])
            hold on
           plot((-25:1:24),sumXcorrShuf(2,26:75),'b')
            set(gca,'XLim',[-25 24])
            hold on
        plot((-25:1:24), sigXcorrpos(1)*ones(1,50), '--k')
            hold on
     plot((-25:1:24), sigXcorrpos(2)*ones(1,50), '--b')
            hold on
    plot((-25:1:24), sigXcorrneg(1)*ones(1,50), '--k')
            hold on
     plot((-25:1:24), sigXcorrneg(2)*ones(1,50), '--b')
            hold on
            title(['unit ',num2str(unitnum(1)+AorB(1)/10),' Xcorr unit ',num2str(unitnum(2)+AorB(2)/10)])






