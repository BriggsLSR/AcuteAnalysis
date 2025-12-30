%analyze latency and precision of high versus low contrast grating stimuli
%(no LED)

name1 = 'Enter Number of cells to analyze';
prompt1 = {'Number of cells'};
numlines = 1;
defaultparams1 = {'1'};
params1 = inputdlg(prompt1,name1,numlines,defaultparams1);
numRep = str2double(params1{1});

for i = 1:numRep
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    
    name = 'Enter info for cell to analyze';
    prompt = {'TF data struct # NoLED','TF data struct # w/LED','unit','AorB (1 or 2)'};
    defaultparams = {'7','8','3','1'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    TFnLED = str2double(params{1});
    TFwLED = str2double(params{2});
    unittemp = str2double(params{3});
    AorB = str2double(params{4});
    
    unit = find(channels == unittemp);
    
    if AorB == 1
        spikes1 = data(TFnLED).unitAts(:,unit);
        spikes2 = data(TFwLED).unitAts(:,unit);
    elseif AorB == 2
        spikes1 = data(TFnLED).unitBts(:,unit);
        spikes2 = data(TFwLED).unitBts(:,unit);
    end
    
    r = TFnLED;
    phaseF1 = []; gratts = [];
    numtrials = length(data(r).trialstartts);
    gratdur = str2num(char(data(r).results1(4,2)));
    edge = (0:0.001:gratdur);
    numrepeats = round(str2num(char(data(r).results1(3,2))));
    tfs = repmat(data(r).units,1,numrepeats);
    for q = 1:numtrials
        z = [];
        z = find(data(r).gratcyclets > data(r).trialstartts(q));
        gratts(q) = data(r).gratcyclets(z(1));
    end
    
    for x = 1:numtrials
        histtempA = []; ffttempA = []; aA = []; uA = []; phasetemp = [];
        aA = find(spikes1 > gratts(x) & spikes1 < data(r).trialendts(x));
        uA = spikes1(aA) - gratts(x);
        if length(uA) > 1
            histtempA = histc(uA, edge);
            ffttempA = fft(histtempA);
            phasetemp = unwrap(angle(ffttempA));
            phaseF1(x) = phasetemp(round(tfs(x))); %conversion from radians to msec * 57.2958 * 2.7777778;
        else phaseF1(x) = 0;
        end
    end
    phaseF1 = reshape(phaseF1,length(data(r).units),numrepeats);
    phaseF1(find(phaseF1 == 0)) = NaN;
    
    allphasesNoLED(:,i) = nanmean(phaseF1,2);
    
    r = TFwLED;
    phaseF1 = []; gratts = [];
    numtrials = length(data(r).trialstartts);
    gratdur = str2num(char(data(r).results1(4,2)));
    edge = (0:0.001:gratdur);
    numrepeats = round(str2num(char(data(r).results1(3,2))));
    tfs = repmat(data(r).units,1,numrepeats);
    for q = 1:numtrials
        z = [];
        z = find(data(r).gratcyclets > data(r).trialstartts(q));
        gratts(q) = data(r).gratcyclets(z(1));
    end
    
    for x = 1:numtrials
        histtempA = []; ffttempA = []; aA = []; uA = []; phasetemp = [];
        aA = find(spikes2 > gratts(x) & spikes2 < data(r).trialendts(x));
        uA = spikes2(aA) - gratts(x);
        if length(uA) > 1
            histtempA = histc(uA, edge);
            ffttempA = fft(histtempA);
            phasetemp = unwrap(angle(ffttempA));
            phaseF1(x) = phasetemp(round(tfs(x))); % conversion from rad to msec * 57.2958 * 2.7777778;
        else phaseF1(x) = 0;
        end
    end
    phaseF1 = reshape(phaseF1,length(data(r).units),numrepeats);
    phaseF1(find(phaseF1 == 0)) = NaN;
    
    allphasesWLED(:,i) = nanmean(phaseF1,2);
    xaxis = data(r).units';
    plot(xaxis,allphasesWLED(:,i),'--b')
    hold on
    plot(xaxis,allphasesNoLED(:,i),'--k')
    hold on
    
    xaxis = data(r).units';
    wLED = allphasesWLED(:,i);
    y = find(isnan(wLED)==1);
    wLED(y) = [];
    xaxis(y) = [];
    fitobject1 = fit(xaxis,wLED,'poly1');
    plot(fitobject1,'b')
    hold on
    xaxis = data(r).units';
    nLED = allphasesNoLED(:,i);
    y = find(isnan(nLED)==1);
    nLED(y) = [];
    xaxis(y) = [];
    fitobject2 = fit(xaxis,nLED,'poly1');
    plot(fitobject2,'k')
    hold on
    
    yinterceptWLED(i) = fitobject1.p2;
    yinterceptNoLED(i) = fitobject2.p2;
   
end