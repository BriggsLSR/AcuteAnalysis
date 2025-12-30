
allLGNspikepow = []; allV1spikepow = []; allLGNLFPpow = []; allV1LFPpow = [];
for r = 1:6
    [datafile,path] = uigetfile('\Users\fbriggs\Library\Mobile Documents\com~apple~CloudDocs\Documents\Documents-Farransmacbook\MATLAB\matlabfiles\CG stuff\datafiles\PowerAnalysisResults');
    load(datafile);
    
    allLGNspikepow = cat(2,allLGNspikepow,nex(:,LGNspikes));
    V1spikes = goodspikes(LGNspikes(end)+1:end);
    allV1spikepow = cat(2,allV1spikepow,nex(:,V1spikes));
    allLGNLFPpow = cat(2,allLGNLFPpow,nex(:,goodLFPs(LGNLFPs)));
    V1LFPs = goodLFPs(LGNLFPs(end)+1:end);
    allV1LFPpow = cat(2,allV1LFPpow,nex(:,V1LFPs));
end

%LGNLFPs = (1:4);
%LGNspikes = (1:2);




allLGNLFPpow = allLGNLFPpow - mean(mean(allLGNLFPpow,2));
allLGNspikepow = allLGNspikepow - mean(mean(allLGNspikepow,2));
allV1LFPpow = allV1LFPpow - mean(mean(allV1LFPpow,2));
allV1spikepow = allV1spikepow - mean(mean(allV1spikepow,2));

mnLGNLFPpow = mean(allLGNLFPpow,2);
mnLGNspikepow = mean(allLGNspikepow,2);
mnV1LFPpow = mean(allV1LFPpow,2);
mnV1spikepow = mean(allV1spikepow,2);

sterrLGNLFPpow = std(allLGNLFPpow,0,2)./sqrt(length(allLGNLFPpow(1,:)));
sterrLGNspikepow = std(allLGNspikepow,0,2)./sqrt(length(allLGNspikepow(1,:)));
sterrV1LFPpow = std(allV1LFPpow,0,2)./sqrt(length(allV1LFPpow(1,:)));
sterrV1spikepow = std(allV1spikepow,0,2)./sqrt(length(allV1spikepow(1,:)));

figure(1)
plot(mnLGNLFPpow,'k')
hold on
plot(mnLGNLFPpow+sterrLGNLFPpow,'--k')
hold on
plot(mnLGNLFPpow-sterrLGNLFPpow,'--k')
hold on

plot(mnV1LFPpow,'y')
hold on
plot(mnV1LFPpow+sterrV1LFPpow,'--y')
hold on
plot(mnV1LFPpow-sterrV1LFPpow,'--y')
hold on

figure(2)
plot(mnLGNspikepow,'k')
hold on
plot(mnLGNspikepow+sterrLGNspikepow,'--k')
hold on
plot(mnLGNspikepow-sterrLGNspikepow,'--k')
hold on

plot(mnV1spikepow,'y')
hold on
plot(mnV1spikepow+sterrV1spikepow,'--y')
hold on
plot(mnV1spikepow-sterrV1spikepow,'--y')
hold on




