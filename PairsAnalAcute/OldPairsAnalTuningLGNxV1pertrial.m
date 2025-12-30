%cross-correlating spike trains from LGN and V1 Ferret data
% duration of the grating
[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

for r = 1:length(data); %add a for loop for each tuning curve type

autocordur = 1;
transdelay = 0.2;
totaldur = autocordur + transdelay;

%edges of our time bins (1ms bins)

edge = (0:0.001:autocordur);
win = 50;
uAH = []; uBH = []; uCH = []; lengthLGNAs = []; lengthBs = []; lengthCs = [];
% uLEDAH = []; uLEDBH = []; uLEDCH = []; lengthLEDAs = []; lengthLEDBs = []; lengthLEDCs = [];

uAHS = []; uBHS = []; uCHS = []; lengthAsS = []; lengthBsS = []; lengthCsS = [];
% uLEDAHS = []; uLEDBHS = []; uLEDCHS = []; lengthLEDAsS = []; lengthLEDBsS = []; lengthLEDCsS = [];

%this will take into consideration the temporal frequency of the gratings in the session
gratTF = str2double(data(r).results2{6,2});
shufwin = (1000/gratTF) / 1000;

%grab the time stamps for the beginning of the stimulus display on each trial
gratts = data(r).trialstartts;
LGNunits = find(data(r).channels < 8);
V1units = find(data(r).channels > 8);

for x = 1:length(gratts)
    %loop over each unitA
    for y = 1:length(LGNunits)
        aA = []; uA = []; aAS = []; uAS = [];
        %find all unitsA TSs that occured within 1 sec following the
        %current A2 TS
        aA = find(data(r).unitAts(:,y) > gratts(x) + transdelay & data(r).unitAts(:,y) < gratts(x) + totaldur);
        %convert all TSs to be relative to the current A2TS
        uA = data(r).unitAts(aA,y) - (gratts(x) + transdelay);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthLGNAs(y,x) = length(uA);
        %if any TSs met our criteria
        if length(uA) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
            uLGNAH(:,y,x) = histc(uA,edge);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            uLGNAH(:,y,x) = zeros(length(edge),1);
        end
        %here we grab the shuffled spikes
        aAS = find(data(r).unitAts(:,y) > gratts(x) + transdelay + shufwin & data(r).unitAts(:,y) < gratts(x) + totaldur + shufwin);
        uAS = data(r).unitAts(aAS,y) - (gratts(x) + transdelay + shufwin);
        lengthAsS(y,x) = length(uAS);
        if length(uAS) > 1
            uLGNAHS(:,y,x) = histc(uAS,edge);
        else
            uLGNAHS(:,y,x) = zeros(length(edge),1);
        end
    end
     for y = 1:length(LGNunits)
        aA = []; uA = []; aAS = []; uAS = [];
        %find all unitsA TSs that occured within 1 sec following the
        %current A2 TS
        aA = find(data(r).unitAts(:,y) > gratts(x) + transdelay & data(r).unitAts(:,y) < gratts(x) + totaldur);
        %convert all TSs to be relative to the current A2TS
        uA = data(r).unitAts(aA,y) - (gratts(x) + transdelay);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthLGNAs(y,x) = length(uA);
        %if any TSs met our criteria
        if length(uA) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
            uLGNAH(:,y,x) = histc(uA,edge);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            uLGNAH(:,y,x) = zeros(length(edge),1);
        end
        %here we grab the shuffled spikes
        aAS = find(data(r).unitAts(:,y) > gratts(x) + transdelay + shufwin & data(r).unitAts(:,y) < gratts(x) + totaldur + shufwin);
        uAS = data(r).unitAts(aAS,y) - (gratts(x) + transdelay + shufwin);
        lengthAsS(y,x) = length(uAS);
        if length(uAS) > 1
            uLGNAHS(:,y,x) = histc(uAS,edge);
        else
            uLGNAHS(:,y,x) = zeros(length(edge),1);
        end
    end
    %do the exact same thing for unitBs (if there are any)
    if length(data(r).unitBts(:,1)) > 1
        for y = 1:length(data(r).unitBts(1,:))
            aB = []; uB = []; aBS = []; uBS = [];
            aB = find(data(r).unitBts(:,y) > gratts(x) + transdelay & data(r).unitBts(:,y) < gratts(x) + totaldur);
            uB = data(r).unitBts(aB,y) - (gratts(x) + transdelay);
            lengthBs(y,x) = length(uB);
            if length(uB) > 1
                uBH(:,y,x) = histc(uB,edge);
            else
                uBH(:,y,x) = zeros(length(edge),1);
            end
            
            aBS = find(data(r).unitBts(:,y) > gratts(x) + transdelay + shufwin & data(r).unitBts(:,y) < gratts(x) + totaldur + shufwin);
            uBS = data(r).unitBts(aB,y) - (gratts(x) + transdelay + shufwin);
            lengthBsS(y,x) = length(uBS);
            if length(uBS) > 1
                uBHS(:,y,x) = histc(uBS,edge);
            else
                uBHS(:,y,x) = zeros(length(edge),1);
            end
        end
    end
    
    if length(data(r).unitCts(:,1)) > 1
        for y = 1:length(data(r).unitCts(1,:))
            aC = []; uC = []; aCS = []; uCS = [];
            aC = find(data(r).unitCts(:,y) > gratts(x) + transdelay & data(r).unitCts(:,y) < gratts(x) + totaldur);
            uC = data(r).unitCts(aC,y) - (gratts(x) + transdelay);
            lengthCs(y,x) = length(uC);
            if length(uC) > 1
                uCH(:,y,x) = histc(uC,edge);
            else
                uCH(:,y,x) = zeros(length(edge),1);
            end
            
            aCS = find(data(r).unitCts(:,y) > gratts(x) + transdelay + shufwin & data(r).unitCts(:,y) < gratts(x) + totaldur + shufwin);
            uCS = data(r).unitCts(aCS,y) - (gratts(x) + transdelay + shufwin);
            lengthCsS(y,x) = length(uCS);
            if length(uCS) > 1
                uCHS(:,y,x) = histc(uC,edge);
            else
                uCHS(:,y,x) = zeros(length(edge),1);
            end
        end
    end
end

%throw out bad units and then create one big matrix of all our good units
uAH = uAH(:,data(r).GoodUnitAs,:); %1001 x 6 x 20
uBH = uBH(:,data(r).GoodUnitBs,:); %1001 x 2 x 115
%uCH = uCH(:,data(r).GoodUnitCs,:); %1001 x 0 x 115
units = cat(2,uAH,uBH);%uCH;

% if lengthAs isa 
% if lengthsAs(GoodUnitsAs,:) isa good = units x trials
% units x trials 
%have to do the 1st dimention because we have to keep the matrix in terms
%of the rectangle rule

%%units by trials matrix representing the total number of spikes per unit
%%per trial
lengthUnits = cat(1,lengthLGNAs(data(r).GoodUnitAs,:),lengthBs(data(r).GoodUnitBs,:));
% lengthUnits = squeeze(sum(units,1)); - this will get rid of the first
% variable because it ends up being 1 and is unimportant

%the number of units total
%numUnits = size(units,2); instead of doing the next line
numUnits = length(units(1,:,1));
Combos = combnk(1:numUnits,2);
numPairs = length(Combos(:,1));
Xcorr = zeros(length(units(1,1,:)),(win*2 + 1),numPairs);


uAHS = uAHS(:,data(r).GoodUnitAs,:); %1001 x 3 x 115
uBHS = uBHS(:,data(r).GoodUnitBs,:); %1001 x 2 x 115
%uCHS = uCHS(:,data(r).GoodUnitCs,:); %1001 x 0 x 115
unitsS = cat(2,uAHS,uBHS,uCHS);
lengthUnitsS = cat(1,lengthAsS(data(r).GoodUnitAs,:),lengthBsS(data(r).GoodUnitBs,:));
% numUnitsS = length(unitsS(1,:,1));
% CombosS = combnk(1:numUnitsS,2);
% numPairsS = length(CombosS(:,1));
% XcorrS = zeros(length(units(1,1,:)),(win*2 + 1),numPairsS);


for f = 1:length(gratts)
    for g = 1:numPairs
        Xcorr(f,:,g) = xcorr(units(:,Combos(g,1),f),units(:,Combos(g,2),f),win) / lengthUnits(Combos(g,1),f);
        Shufcorr(f,:,g) = xcorr(units(:,Combos(g,1),f),unitsS(:,Combos(g,2),f),win) / lengthUnits(Combos(g,1),f);
        XcorrShuf(f,:,g) = Xcorr(f,:,g) - Shufcorr(f,:,g);
    end
end

data(r).sumXcorr = sum(Xcorr,1);
data(r).sumXcorrShuf = sum(XcorrShuf,1);
data(r).sumXcorr = reshape(data(r).sumXcorr,(win*2 + 1),numPairs);
data(r).sumXcorrShuf = reshape(data(r).sumXcorrShuf,(win*2 + 1),numPairs);
data(r).sigXcorr = mean(data(r).sumXcorr,1) + 2*std(data(r).sumXcorr,0,1);
data(r).sigXcorrShuf = mean(data(r).sumXcorrShuf,1) + 2*std(data(r).sumXcorrShuf,0,1);
     
numFigs = floor(numPairs / 9);
if rem(numPairs,9) > 0
    extra = 1;
else extra = 0;
end
numFigs = numFigs + extra;

for i = 1:numFigs
    figure
    for j = 1:9
        if ((i-1)*9)+j <= numPairs
            subplot(3,3,j); plot((-25:1:24),data(r).sumXcorr(26:75,((i-1)*9)+j),'r')
            set(gca,'XLim',[-25 24])
            hold on
            subplot(3,3,j);plot((-25:1:24),data(r).sigXcorr(((i-1)*9)+j)*ones(1,50),'--r');
            hold on
            subplot(3,3,j); plot((-25:1:24),data(r).sumXcorrShuf(26:75,((i-1)*9)+j),'b')
            set(gca,'XLim',[-25 24])
            hold on
            subplot(3,3,j);plot((-25:1:24),data(r).sigXcorrShuf(((i-1)*9)+j)*ones(1,50),'--b');
        end
    end
end
end