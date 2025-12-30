%function [Bins,auto_corr,SpikeHist] = AutoCorr;
%Spike Times and BinSize should be entered in seconds
BinSize = 0.001;
NumberofBins = 30;

FileName = 'FerretFeedforwardCellDirectory.txt';
[SpikeFile,TriggerFile,SpikeFile2,TriggerFile2,Path]=textread(FileName,'%s%s%s%s%s');

for r = 1:length(SpikeFile)
    SpikeTimes = textread([Path{r} '\' SpikeFile{r}]);
    SpikeHist = histc(SpikeTimes,min(SpikeTimes):BinSize:max(SpikeTimes));
    auto_corr =xcorr(SpikeHist,NumberofBins);
    auto_corr(floor(length(auto_corr)/2+1))=0;
    Bins = -BinSize*NumberofBins:BinSize:NumberofBins*BinSize;
    figure(1),bar(Bins,auto_corr)

    [a,b] = max(auto_corr);
    halfheight = 0.5*a;

    halfwidthatmax = Bins(b);
    zerobin = find(Bins == 0);

    newBins = Bins(b:zerobin);
    newauto_corr = auto_corr(b:zerobin);

    if isempty(find(newauto_corr < a)) == 1;
        hwathmax(r) = halfwidthatmax;
    else
        if isempty(find(newauto_corr == halfheight)) == 1;
            if isempty(find((newauto_corr < a) & (newauto_corr > halfheight))) == 1;
                hwathmax(r) = halfwidthatmax;
            else
                d = find((newauto_corr < a) & (newauto_corr > halfheight));
                e = d(length(d));
                hwathmax(r) = newBins(e);
            end
        else
            c = find(newauto_corr == halfheight);
            hwathmax(r) = newBins(c);
        end
    end
end

xlswrite('AutoCHWSheet', hwathmax', 3)