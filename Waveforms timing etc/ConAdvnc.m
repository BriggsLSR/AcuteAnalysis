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
    prompt = {'matlab num','AorB (1 or 2)','Contrast structure num (NO LED)','delay (not zero)','Phase-reverse (pre 2014) = 1; sinewave (post 2014) = 2'};
    defaultparams = {'2','1','1','40','2'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    unit = str2double(params{1});
    AorB = str2double(params{2});
    r = str2double(params{3});
    delay = str2num(params{4});
    gratingtype = str2num(params{5});
    
    if AorB == 1
        spikes = data(r).unitAts(:,unit);
    elseif AorB == 2
        spikes = data(r).unitBts(:,unit);
    end
    
    numtrials = length(data(r).trialstartts);
    gratdur = str2num(char(data(r).results1(4,2)));
    numrepeats = round(str2num(char(data(r).results1(3,2))));
    trialgth = round(numtrials/numrepeats);
    if trialgth == 10
        lowtrials = [1:7 11:17];
        hitrials = [8:10 18:20];
    end
    edge = (0:0.001:gratdur);
    
    for q = 1:numtrials
        z = [];
        z = find(data(r).gratcyclets > data(r).trialstartts(q));
        gratts(q) = data(r).gratcyclets(z(1));
    end
    
    histtemp = [];
    for x = 1:length(lowtrials)
        a = []; u = [];
        a = find(spikes > gratts(lowtrials(x)) & spikes < gratts(lowtrials(x)) + gratdur);
        u = spikes(a) - gratts(lowtrials(x));
        if length(u) > 1
            histtemp(x,:) = histc(u,edge);
        else histtemp(x,:) = zeros(1,length(edge));
        end
    end
    histLow = sum(histtemp,1);
    
    histtemp = [];
    for x = 1:length(hitrials)
        a = []; u = [];
        a = find(spikes > gratts(hitrials(x)) & spikes < gratts(hitrials(x)) + gratdur);
        u = spikes(a) - gratts(hitrials(x));
        if length(u) > 1
            histtemp(x,:) = histc(u,edge);
        else histtemp(x,:) = zeros(1,length(edge));
        end
    end
    histHi = sum(histtemp,1);
    
    M = []; I = []; halfmax = []; HMt = [];
    [M,I] = max(histLow(1:500));
    HMt = find(histLow(1:250) >= M/2);
    peaktmLow(i) = I(1);
    latLow(i) = HMt(1);
    
    M = []; I = []; halfmax = []; HMt = [];
    [M,I] = max(histHi(1:500));
    HMt = find(histHi(1:250) >= M/2);
    peaktmHi(i) = I(1);
    latHi(i) = HMt(1);
    
    [psthHi trialspxHi] = mpsth(spikes,gratts(hitrials),'pre',0,'post',2000,'chart',2);
    [rastmatHi timevecHi] = mraster(trialspxHi,0,2000);
    [psthLow trialspxLow] = mpsth(spikes,gratts(lowtrials),'pre',0,'post',2000,'chart',2);
    [rastmatLow timevecLow] = mraster(trialspxLow,0,2000);
    
    tf = str2num(char(data(r).results2(6,2)));
    
    switch gratingtype
        case 1
            incr = 1000 / (tf*2);
        case 2
            incr = 1000 / (tf);
    end
    
    switch tf
        case 4
            win(1,:) = (delay:1:delay+incr);
            for x = 2:(2000 / incr)
                win(x,:) = ((delay + (incr*(x-1))):1:(delay + (incr*x)));
            end
        case 5
            win(1,:) = (delay:1:delay+incr);
            for x = 2:(2000 / incr)
                win(x,:) = ((delay + (incr*(x-1))):1:(delay + (incr*x)));
            end
    end
        
    for b = 1:(length(rastmatHi(:,1))-1)
        for a = 1:(length(win(:,1))-1)
            c = [];
            c = find(rastmatHi(b,win(a,:)) == 1);
            if isempty(c) == 1
                spktmHi(b,a) = NaN;
            else
                spktmHi(b,a) = c(1);
            end
        end
    end
    
    for b = 1:(length(rastmatLow(:,1))-1)
        for a = 1:(length(win(:,1))-1)
            c = [];
            c = find(rastmatLow(b,win(a,:)) == 1);
            if isempty(c) == 1
                spktmLow(b,a) = NaN;
            else
                spktmLow(b,a) = c(1);
            end
        end
    end
    
    precdataHi(i) = nanmean(nanstd(spktmHi,0,1),2);
    precdataLow(i) = nanmean(nanstd(spktmLow,0,1),2);

    clear spikes AorB r data channels filelist GoodUnits unit gratts rastmatHi rastmatLow
end