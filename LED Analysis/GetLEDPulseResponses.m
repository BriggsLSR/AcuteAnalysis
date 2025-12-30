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
    
    for r = 1:length(data)
        numflashes = length(data(r).gratcyclets);
        itt = data(r).gratcyclets(2) - data(r).gratcyclets(1);
        dur = itt / 2;
        edge = (0:0.001:dur);
        histA = zeros(length(data(r).unitAts(1,:)),length(edge));
        spntA = zeros(length(data(r).unitAts(1,:)),length(edge));
        histB = zeros(length(data(r).unitBts(1,:)),length(edge));
        spntB = zeros(length(data(r).unitBts(1,:)),length(edge));
        histC = zeros(length(data(r).unitCts(1,:)),length(edge));
        spntC = zeros(length(data(r).unitCts(1,:)),length(edge));
        
        
        if length(data(r).unitAts(:,1)) > 1
            for x = 1:numflashes
                histtempA = []; histsptA = [];
                for y = 1:length(data(r).unitAts(1,:))
                    sponttempA = []; aA = []; uA = []; sA = [];
                    aA = find(data(r).unitAts(:,y) > data(r).gratcyclets(x) & data(r).unitAts(:,y) < (data(r).gratcyclets(x) + dur));
                    uA = data(r).unitAts(aA,y) - data(r).gratcyclets(x);
                    if length(uA) > 1
                        HzA(x,y) = length(uA) / dur;
                        histtempA(y,:) = histc(uA, edge);
                    else
                        HzA(x,y) = length(uA);
                        histtempA(y,:) = zeros(1,length(edge));
                    end
                    sA = find(data(r).unitAts(:,y) > (data(r).gratcyclets(x) + dur) & data(r).unitAts(:,y) < (data(r).gratcyclets(x) + itt));
                    sponttempA = data(r).unitAts(sA,y) - (data(r).gratcyclets(x) + dur);
                    if length(sponttempA) > 1
                        spontA(x,y) = length(sponttempA) / dur;
                        histsptA(y,:) = histc(sponttempA, edge);
                    else spontA(x,y) = length(sponttempA);
                        histsptA(y,:) = zeros(1,length(edge));
                    end
                end
                histA = histA + histtempA;
                spntA = spntA + histsptA;
            end
            data(r).mnHzA = mean(HzA,1);
            data(r).stdHzA = std(HzA,0,1) / sqrt(length(HzA(:,1)) - 1);
            data(r).mnspontA = mean(spontA,1);
            data(r).stdspontA = std(spontA,0,1) / sqrt(length(spontA(:,1)) - 1);
            data(r).mnhistA = histA / numflashes;
            data(r).mnspthistA = spntA / numflashes;
            data(r).psthA = cat(2,(spntA / numflashes),(histA / numflashes));
            xaxis = (-dur-0.001:0.001:dur);
            if length(xaxis) > length(data(r).psthA(1,:))
                xaxis(1) = [];
            end
            for z = 1:length(histA(:,1))
                figure
            bar(xaxis,data(r).psthA(z,:)); %subplot(length(histA(:,1)),1,z), 
            end
        end
        
        if length(data(r).unitCts(:,1)) > 1
            for x = 1:numflashes
                histtempB = []; histsptB = [];
                for y = 1:length(data(r).unitBts(1,:))
                    sponttempB = []; aB = []; uB = []; sB = [];
                    aB = find(data(r).unitBts(:,y) > data(r).gratcyclets(x) & data(r).unitBts(:,y) < (data(r).gratcyclets(x) + dur));
                    uB = data(r).unitBts(aB,y) - data(r).gratcyclets(x);
                    if length(uB) > 1
                        HzB(x,y) = length(uB) / dur;
                        histtempB(y,:) = histc(uB, edge);
                    else
                        HzB(x,y) = length(uB);
                        histtempB(y,:) = zeros(1,length(edge));
                    end
                    sB = find(data(r).unitBts(:,y) > (data(r).gratcyclets(x) + dur) & data(r).unitBts(:,y) < (data(r).gratcyclets(x) + itt));
                    sponttempB = data(r).unitBts(sB,y) - (data(r).gratcyclets(x) + dur);
                    if length(sponttempB) > 1
                        spontB(x,y) = length(sponttempB) / dur;
                        histsptB(y,:) = histc(sponttempB, edge);
                    else spontB(x,y) = length(sponttempB);
                        histsptB(y,:) = zeros(1,length(edge));
                    end
                end
                histB = histB + histtempB;
                spntB = spntB + histsptB;
            end
            data(r).mnHzB = mean(HzB,1);
            data(r).stdHzB = std(HzB,0,1) / sqrt(length(HzB(:,1)) - 1);
            data(r).mnspontB = mean(spontB,1);
            data(r).stdspontB = std(spontB,0,1) / sqrt(length(spontB(:,1)) - 1);
            data(r).mnhistB = histB / numflashes;
            data(r).mnspthistB = spntB / numflashes;
            data(r).psthB = cat(2,(spntB / numflashes),(histB / numflashes));
            xaxis = (-dur-0.001:0.001:dur);
            if length(xaxis) > length(data(r).psthB(1,:))
                xaxis(1) = [];
            end
            figure
            for z = 1:length(histB(:,1))
            subplot(length(histB(:,1)),1,z), bar(xaxis,data(r).psthB(z,:));
            end
        end
        
        if length(data(r).unitCts(:,1)) > 1
            for x = 1:numflashes
                histtempC = []; histsptC = [];
                for y = 1:length(data(r).unitCts(1,:))
                    sponttempC = []; aC = []; uC = []; sC = [];
                    aC = find(data(r).unitCts(:,y) > data(r).gratcyclets(x) & data(r).unitCts(:,y) < (data(r).gratcyclets(x) + dur));
                    uC = data(r).unitCts(aC,y) - data(r).gratcyclets(x);
                    if length(uC) > 1
                        HzC(x,y) = length(uC) / dur;
                        histtempC(y,:) = histc(uC, edge);
                    else
                        HzC(x,y) = length(uC);
                        histtempC(y,:) = zeros(1,length(edge));
                    end
                    sC = find(data(r).unitCts(:,y) > (data(r).gratcyclets(x) + dur) & data(r).unitCts(:,y) < (data(r).gratcyclets(x) + itt));
                    sponttempC = data(r).unitCts(sC,y) - (data(r).gratcyclets(x) + dur);
                    if length(sponttempC) > 1
                        spontC(x,y) = length(sponttempC) / dur;
                        histsptC(y,:) = histc(sponttempC, edge);
                    else spontC(x,y) = length(sponttempC);
                        histsptC(y,:) = zeros(1,length(edge));
                    end
                end
                histC = histC + histtempC;
                spntC = spntC + histsptC;
            end
            data(r).mnHzC = mean(HzC,1);
            data(r).stdHzC = std(HzC,0,1) / sqrt(length(HzC(:,1)) - 1);
            data(r).mnspontC = mean(spontC,1);
            data(r).stdspontC = std(spontC,0,1) / sqrt(length(spontC(:,1)) - 1);
            data(r).mnhistC = histC / numflashes;
            data(r).mnspthistC = spntC / numflashes;
            data(r).psthC = cat(2,(spntC / numflashes),(histC / numflashes));
            xaxis = (-dur-0.001:0.001:dur);
            if length(xaxis) > length(data(r).psthC(1,:))
                xaxis(1) = [];
            end
            figure
            for z = 1:length(histC(:,1))
            subplot(length(histC(:,1)),1,z), bar(xaxis,data(r).psthC(z,:));
            end
        end
    end
    save([path datafile],'data','filelist','channels','-mat')
    clear channels data filelist
end
            
            
            
            