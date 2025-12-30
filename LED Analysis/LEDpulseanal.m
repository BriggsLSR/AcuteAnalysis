%this opens up the data structure for each session (made with
%CreateDataStructureLEDtest) and analyzes LED flash responses which are then saved to the
%'data' structure within each session variable.

name = 'Enter Number of sessions to analyze';
prompt = {'Number of Sessions'};
numlines = 1;
defaultparams = {'1'};
params = inputdlg(prompt,name,numlines,defaultparams);
numRep = str2double(params{1});

for i = 1:numRep
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    LEDFRA = []; spontFRA = []; LEDFRB = []; spontFRB = []; LEDFRC = []; spontFRC = [];
    for r = 1:length(data);
        trialstart = [];
        numsteps = str2num(char(data(r).results(1,2)));
        numrepeats = str2num(char(data(r).results(2,2)));
        numtrials = numsteps * numrepeats;
        if numtrials > length(data(r).trialstartts) && numtrials > length(data(r).trialendts)
            if length(data(r).trialendts) > length(data(r).trialstartts)
                numtrials = length(data(r).trialendts);
                for s = 1:numtrials
                    a = [];
                    a = find(data(r).gratcyclets < data(r).trialendts(s));
                    trialstart(s) = data(r).gratcyclets(a(end));
                end
            else numtrials = length(data(r).trialstartts);
                for s = 1:numtrials
                    a = [];
                    a = find(data(r).gratcyclets > data(r).trialstartts(s));
                    trialstart(s) = data(r).gratcyclets(a(1));
                end
            end
        else
            for s = 1:numtrials
                a = [];
                a = find(data(r).gratcyclets > data(r).trialstartts(s));
                trialstart(s) = data(r).gratcyclets(a(1));
            end
        end
        
        itt = str2num(char(data(r).results(4,2)));
        trialdur = str2num(char(data(r).results(3,2)));
        units = data(r).units;
        numflashes = round(round(units) * trialdur);
        edge = (0:0.001:trialdur);
       
        if length(data(r).unitAts(:,1)) > 1
            LEDFRA = []; histA = []; spontFRA = []; histsptA = [];
            for y = 1:length(data(r).unitAts(1,:))
                sAr = find(data(r).unitAts(:,y) > 0 & data(r).unitAts(:,y) < trialstart(1));
                data(r).startSpontA(y) = length(sAr) / trialstart(1);
            end
            for x = 1:length(trialstart)
                for y = 1:length(data(r).unitAts(1,:))
                    aA = []; sA = []; uA = []; sponttempA = [];
                    aA = find(data(r).unitAts(:,y) > trialstart(x) & data(r).unitAts(:,y) < (trialstart(x) + trialdur));
                    uA = data(r).unitAts(aA,y) - trialstart(x);
                    LEDFRA(x,y) = length(uA) / trialdur;
                    if length(uA) > 1
                        histA(y,:,x) = histc(uA, edge);
                    else
                        histA(y,:,x) = zeros(1,length(edge));
                    end
                    sA = find(data(r).unitAts(:,y) > (trialstart(x) - (itt - 1)) & data(r).unitAts(:,y) < trialstart(x));
                    sponttempA = data(r).unitAts(sA,y) - (trialstart(x) - (itt - 1));
                    spontFRA(x,y) = length(sponttempA) / (itt - 1);
                    if length(sponttempA) > 1
                        histsptA(y,:,x) = histc(sponttempA, edge);
                    else
                        histsptA(y,:,x) = zeros(1,length(edge));
                    end
                end
            end
            data(r).FRA = LEDFRA;
            data(r).spontFRA = spontFRA;
            data(r).histA = histA;
            data(r).histsptA = histsptA;
           
            for z = 1:length(LEDFRA(1,:))
                figure
            plot(1:numtrials,LEDFRA(:,z),'b')
            hold on
            plot(1:numtrials,spontFRA(:,z),'k')
            end
        end
        
        if length(data(r).unitBts(:,1)) > 1
            LEDFRB = []; histB = []; spontFRB = []; histsptB = [];
            for y = 1:length(data(r).unitBts(1,:))
                sBr = find(data(r).unitBts(:,y) > 0 & data(r).unitBts(:,y) < trialstart(1));
                data(r).startSpontB(y) = length(sBr) / trialstart(1);
            end
            for x = 1:length(trialstart)
                for y = 1:length(data(r).unitBts(1,:))
                    aA = []; sA = []; uA = []; sponttempB = [];
                    aA = find(data(r).unitBts(:,y) > trialstart(x) & data(r).unitBts(:,y) < (trialstart(x) + trialdur));
                    uA = data(r).unitBts(aA,y) - trialstart(x);
                    LEDFRB(x,y) = length(uA) / trialdur;
                    if length(uA) > 1
                        histB(y,:,x) = histc(uA, edge);
                    else
                        histB(y,:,x) = zeros(1,length(edge));
                    end
                    sA = find(data(r).unitBts(:,y) > (trialstart(x) - (itt - 1)) & data(r).unitBts(:,y) < trialstart(x));
                    sponttempB = data(r).unitBts(sA,y) - (trialstart(x) - (itt - 1));
                    spontFRB(x,y) = length(sponttempB) / (itt - 1);
                    if length(sponttempB) > 1
                        histsptB(y,:,x) = histc(sponttempB, edge);
                    else
                        histsptB(y,:,x) = zeros(1,length(edge));
                    end
                end
            end
            data(r).FRB = LEDFRB;
            data(r).spontFRB = spontFRB;
            data(r).histB = histB;
            data(r).histsptB = histsptB;
           
            for z = 1:length(LEDFRB(1,:))
                figure
            plot(1:numtrials,LEDFRB(:,z),'b')
            hold on
            plot(1:numtrials,spontFRB(:,z),'k')
            end
        end
        
        if length(data(r).unitCts(:,1)) > 1
            LEDFRC = []; histC = []; spontFRC = []; histsptC = [];
            for y = 1:length(data(r).unitCts(1,:))
                sCr = find(data(r).unitCts(:,y) > 0 & data(r).unitCts(:,y) < trialstart(1));
                data(r).startSpontC(y) = length(sCr) / trialstart(1);
            end
            for x = 1:length(trialstart)
                for y = 1:length(data(r).unitCts(1,:))
                    aA = []; sA = []; uA = []; sponttempA = [];
                    aA = find(data(r).unitCts(:,y) > trialstart(x) & data(r).unitCts(:,y) < (trialstart(x) + trialdur));
                    uA = data(r).unitCts(aA,y) - trialstart(x);
                    LEDFRC(x,y) = length(uA) / trialdur;
                    if length(uA) > 1
                        histC(y,:,x) = histc(uA, edge);
                    else
                        histC(y,:,x) = zeros(1,length(edge));
                    end
                    sA = find(data(r).unitCts(:,y) > (trialstart(x) - (itt - 1)) & data(r).unitCts(:,y) < trialstart(x));
                    sponttempA = data(r).unitCts(sA,y) - (trialstart(x) - (itt - 1));
                    spontFRC(x,y) = length(sponttempA) / (itt - 1);
                    if length(sponttempA) > 1
                        histsptC(y,:,x) = histc(sponttempA, edge);
                    else
                        histsptC(y,:,x) = zeros(1,length(edge));
                    end
                end
            end
            data(r).FRC = LEDFRC;
            data(r).spontFRC = spontFRC;
            data(r).histC = histC;
            data(r).histsptC = histsptC;
            sCr = find(data(r).unitCts(:,y) > 0 & data(r).unitCts(:,y) < trialstart(1));
            data(r).startSpontC(y) = length(sCr) / trialstart(1);
           
            for z = 1:length(LEDFRC(1,:))
                figure
            plot(1:numtrials,LEDFRC(:,z),'b')
            hold on
            plot(1:numtrials,spontFRC(:,z),'k')
            end
        end
        
    end
    save([path datafile],'data','filelist','channels','-mat','LEDFRA','spontFRA','LEDFRB','spontFRB','LEDFRC','spontFRC')
    clear channels data filelist
end
            
            
            
            