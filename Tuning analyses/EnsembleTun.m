%plot signal correlations among LGN ensembles, run Pearson correlation
%test, look at co-tuning with and without LED. Neurons in ensemble can be
%assessed using the PairsMseqLGN code

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

name = 'Enter neurons in ensemble';
prompt = {'channel','A,B,C'};
numlines = 1;
defaultparams = {'[2.1 3.1 3.2 3.3 5.1 5.2 6.1 7.1]', '[1 1 2 3 1 2 1 1]'};
params = inputdlg(prompt,name,numlines,defaultparams);
units = str2num(params{1});
ABC = str2num(params{2});
units = floor(units);
unitAs = units(find(ABC==1));
unitBs = units(find(ABC==2));
unitCs = units(find(ABC==3));

%plot sum tuning for ensemble units
for r=1:length(units)
    ABCtemp = ABC(r);
    switch ABCtemp
        case 1
            use = unitAs(find(unitAs == units(r)));
            for j = 1:length(data)
                gratts = [];
                numtrials = length(data(j).trialstartts);
                for q = 1:numtrials
                    z = [];
                    z = find(data(j).gratcyclets > data(j).trialstartts(q)); %finds grating cycle times that occured during a trial
                    gratts(q) = data(j).gratcyclets(z(1));
                end
                for x = 1:numtrials %find spike times that occured during the trial and while the grating was present
                    aA = [];
                    aA = find(data(j).unitAts(:,use) > gratts(x) & data(j).unitAts(:,use) < data(j).trialendts(x));
                    SC(j,x,r) = length(aA);
                end
            end
        case 2
            usetemp = unitBs(find(unitBs == units(r)));
            use = usetemp + length(channels);
            for j = 1:length(data)
                gratts = [];
                numtrials = length(data(j).trialstartts);
                for q = 1:numtrials
                    z = [];
                    z = find(data(j).gratcyclets > data(j).trialstartts(q)); %finds grating cycle times that occured during a trial
                    gratts(q) = data(j).gratcyclets(z(1));
                end
                for x = 1:numtrials %find spike times that occured during the trial and while the grating was present
                    aA = [];
                    aA = find(data(j).unitBts(:,usetemp) > gratts(x) & data(j).unitBts(:,usetemp) < data(j).trialendts(x));
                    SC(j,x,r) = length(aA);
                end
            end
        case 3
            usetemp = unitCs(find(unitCs == units(r)));
            use = usetemp + (2*length(channels));
            for j = 1:length(data)
                gratts = [];
                numtrials = length(data(j).trialstartts);
                for q = 1:numtrials
                    z = [];
                    z = find(data(j).gratcyclets > data(j).trialstartts(q)); %finds grating cycle times that occured during a trial
                    gratts(q) = data(j).gratcyclets(z(1));
                end
                for x = 1:numtrials %find spike times that occured during the trial and while the grating was present
                    aA = [];
                    aA = find(data(j).unitCts(:,usetemp) > gratts(x) & data(j).unitCts(:,usetemp) < data(j).trialendts(x));
                    SC(j,x,r) = length(aA);
                end
            end
    end
    OriN=[]; OriY=[];
    OriN = (SC(3,1:10,r) + SC(3,11:20,r))/6 + SC(3,21:30,r) / 6;
    OriY = (SC(4,1:10,r) + SC(4,11:20,r))/6 + SC(4,21:30,r) / 6;
    
    subplot(5,2,1), plot(data(3).units,OriN,'k')
    hold on
    subplot(5,2,2), plot(data(3).units,OriY,'b')
    hold on
    subplot(5,2,3), plot(data(1).units,ConNLED.sum(:,use),'k')
    hold on
    subplot(5,2,4), plot(data(1).units,ConYLED.sum(:,use),'b')
    hold on
    subplot(5,2,5), plot(data(5).units,SFNLED.sum(:,use),'k')
    hold on
    subplot(5,2,6), plot(data(5).units,SFYLED.sum(:,use),'b')
    hold on
    subplot(5,2,7), plot(data(7).units,TFNLED.sum(:,use),'k')
    hold on
    subplot(5,2,8), plot(data(7).units,TFYLED.sum(:,use),'b')
    hold on
    subplot(5,2,9), plot(data(9).units,sizeNLED.sum(:,use),'k')
    hold on
    subplot(5,2,10), plot(data(10).units,sizeYLED.sum(:,use),'b')
    hold on
    
    ensOriN(:,r) = OriN./max(OriN);
    ensOriY(:,r) = OriY./max(OriN);
    ensConN(:,r) = ConNLED.sum(:,use)./max(ConNLED.sum(:,use));
    ensConY(:,r) = ConYLED.sum(:,use)./max(ConNLED.sum(:,use));
    ensSFN(:,r) = SFNLED.sum(:,use)./max(SFNLED.sum(:,use));
    ensSFY(:,r) = SFYLED.sum(:,use)./max(SFNLED.sum(:,use));
    ensTFN(:,r) = TFNLED.sum(:,use)./max(TFNLED.sum(:,use));
    ensTFY(:,r) = TFYLED.sum(:,use)./max(TFNLED.sum(:,use));
    ensSizN(:,r) = sizeNLED.sum(:,use)./max(sizeNLED.sum(:,use));
    ensSizY(:,r) = sizeYLED.sum(:,use)./max(sizeNLED.sum(:,use));
    
    [c d] = max(OriN);
    [f g] = max(OriY);
    prefOri(r,1) = data(3).units(d);
    prefOri(r,2) = data(3).units(g);
end
%plot ensemble tuning
figure
subplot(1,5,1), errorbar(data(3).units,nanmean(ensOriN,2),nanstd(ensOriN,0,2)/sqrt(r),'k')
hold on
subplot(1,5,1), errorbar(data(3).units,nanmean(ensOriY,2),nanstd(ensOriY,0,2)/sqrt(r),'b')
hold on
subplot(1,5,2), errorbar(data(1).units,nanmean(ensConN,2),nanstd(ensConN,0,2)/sqrt(r),'k')
hold on
subplot(1,5,2), errorbar(data(1).units,nanmean(ensConY,2),nanstd(ensConY,0,2)/sqrt(r),'b')
hold on
subplot(1,5,3), errorbar(data(5).units,nanmean(ensSFN,2),nanstd(ensSFN,0,2)/sqrt(r),'k')
hold on
subplot(1,5,3), errorbar(data(5).units,nanmean(ensSFY,2),nanstd(ensSFY,0,2)/sqrt(r),'b')
hold on
subplot(1,5,4), errorbar(data(7).units,nanmean(ensTFN,2),nanstd(ensTFN,0,2)/sqrt(r),'k')
hold on
subplot(1,5,4), errorbar(data(7).units,nanmean(ensTFY,2),nanstd(ensTFY,0,2)/sqrt(r),'b')
hold on
subplot(1,5,5), errorbar(data(9).units,nanmean(ensSizN,2),nanstd(ensSizN,0,2)/sqrt(r),'k')
hold on
subplot(1,5,5), errorbar(data(9).units,nanmean(ensSizY,2),nanstd(ensSizY,0,2)/sqrt(r),'b')

%Compute HWHH with and without LED for ensemble orientation tuning
oriunits = data(3).units;
mnOriN = nanmean(ensOriN,2);
mnOriY = nanmean(ensOriY,2);

fitN = fit(oriunits',mnOriN,'gauss3');
fitY = fit(oriunits',mnOriY,'gauss3');

figure(3)
plot(fitN,'k')
hold on
plot(fitY,'b')
hold on

set(figure(3),'Visible','on'); %calls figure 1, which should be NLED data
[XNLED,YNLED] = ginput(3); %use cursor to specify first min, peak, second min for NoLED
fitN1 = fitN(XNLED(1):XNLED(3));
HH_N = (max(YNLED) - min(YNLED)) / 2 + min(YNLED);
hiX_N = find(fitN1 > HH_N);
HWHH_N = length(hiX_N)/2
mnPrefOriN = mean(prefOri(:,1))
stdPrefOriN = std(prefOri(:,1))
[XYLED,YYLED] = ginput(3); %use cursor to specify first min, peak, second min for YesLED
fitY1 = fitY(XYLED(1):XYLED(3));
HH_Y = (max(YYLED) - min(YYLED)) / 2 + min(YYLED);
hiX_Y = find(fitY1 > HH_Y);
HWHH_Y = length(hiX_Y)/2
mnPrefOriY = mean(prefOri(:,2))
stdPrefOriY = std(prefOri(:,2))

%Plot trial-by-trial spike counts for ensemble neurons for tuning and then
%compute Pearson correlation coefficients with and without LED

SCTF = SC(7:8,:,:);
SCtun = SC;
SCtun(7:8,:,:) = [];
SCtun(:,31:end,:) = [];
figure
for k = 1:length(units)
    if sum(SCtun(1,:,k)) > 0
        subplot(5,2,1), scatter((1:1:30),SCtun(1,:,k),'k')
        hold on
        subplot(5,2,2), scatter((1:1:30),SCtun(2,:,k),'b')
        hold on
    end
    if sum(SCtun(3,:,k)) > 0
        subplot(5,2,3), scatter((1:1:30),SCtun(3,:,k),'k')
        hold on
        subplot(5,2,4), scatter((1:1:30),SCtun(4,:,k),'b')
        hold on
    end
    if sum(SCtun(5,:,k)) > 0
        subplot(5,2,5), scatter((1:1:30), SCtun(5,:,k),'k')
        hold on
        subplot(5,2,6), scatter((1:1:30), SCtun(6,:,k),'b')
        hold on
    end
    if sum(SCtun(7,:,k)) > 0
        subplot(5,2,7), scatter((1:1:30), SCtun(7,:,k),'k')
        hold on
        subplot(5,2,8), scatter((1:1:30), SCtun(8,:,k),'b')
        hold on
    end
    if sum(SCtun(9,:,k)) > 0
        subplot(5,2,9), scatter((1:1:30), SCtun(9,:,k),'k')
        hold on
        subplot(5,2,10), scatter((1:1:30), SCtun(10,:,k),'b')
        hold on
    end
end
figure
for k = 1:length(units)
    subplot(2,1,1), scatter((1:1:200), SCTF(1,:,k),'k')
    hold on
    subplot(2,1,2), scatter((1:1:200), SCTF(2,:,k),'b')
    hold on
end

SCTFN = squeeze(SCTF(1,:,:));
SCTFY = squeeze(SCTF(2,:,:));
R_TFN = corrcoef(SCTFN);
R_TFY = corrcoef(SCTFY);
R_TFN(find(R_TFN==1)) = [];
R_TFY(find(R_TFY==1)) = [];

SCconN = squeeze(SCtun(1,:,:));
SCconY = squeeze(SCtun(2,:,:));
SCoriN = squeeze(SCtun(3,:,:));
SCoriY = squeeze(SCtun(4,:,:));
SCsfN = squeeze(SCtun(5,:,:));
SCsfY = squeeze(SCtun(6,:,:));
SCsizN = squeeze(SCtun(7,:,:));
SCsizY = squeeze(SCtun(8,:,:));
R_conN = corrcoef(SCconN);
R_conY = corrcoef(SCconY);
R_oriN = corrcoef(SCoriN);
R_oriY = corrcoef(SCoriY);
R_sfN = corrcoef(SCsfN);
R_sfY = corrcoef(SCsfY);
R_sizN = corrcoef(SCsizN);
R_sizY = corrcoef(SCsizY);
R_conN(find(R_conN==1)) = [];
R_conY(find(R_conY==1)) = [];
R_oriN(find(R_oriN==1)) = [];
R_oriY(find(R_oriY==1)) = [];
R_sfN(find(R_sfN==1)) = [];
R_sfY(find(R_sfY==1)) = [];
R_sizN(find(R_sizN==1)) = [];
R_sizY(find(R_sizY==1)) = [];

mnR_N = cat(1,R_conN,R_oriN,R_sfN,R_TFN,R_sizN);
mnR_Y = cat(1,R_conY,R_oriY,R_sfY,R_TFY,R_sizY);

