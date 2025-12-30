%population data analysis

name = 'Enter Number of sessions to analyze';
prompt = {'Number of Sessions'};
numlines = 1;
defaultparams = {'1'};
params = inputdlg(prompt,name,numlines,defaultparams);
numRep = str2double(params{1});
PopOriYLEDCGYs = []; PopOriNLEDCGYs = []; PopConYLEDCGYs = []; PopConNLEDCGYs = []; PopSFYLEDCGYs = []; PopSFNLEDCGYs = [];
PopTFYLEDCGYs = []; PopTFNLEDCGYs = [];
PopOriYLEDCGXs = []; PopOriNLEDCGXs = []; PopConYLEDCGXs = []; PopConNLEDCGXs = []; PopSFYLEDCGXs = []; PopSFNLEDCGXs = [];
PopTFYLEDCGXs = []; PopTFNLEDCGXs = [];
for i = 1:numRep
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    tempOriY = []; tempOriN = []; tempConY = []; tempConN = []; tempSFY = []; tempSFN = []; tempTFY = []; tempTFN = [];
    
    for r = 1:length(GoodUnitsOriCGYs)
        tempOriN(:,r) = OriNLED.sum(:,GoodUnitsOriCGYs(r)) - OriNLED.spont(:,GoodUnitsOriCGYs(r));
        maxO = max(tempOriN(:,r));
        tempOriN(:,r) = tempOriN(:,r) / maxO;
        tempOriY(:,r) = OriYLED.sum(:,GoodUnitsOriCGYs(r)) - OriYLED.spont(:,GoodUnitsOriCGYs(r));
        tempOriY(:,r) = tempOriY(:,r) / maxO;
    end
    
    PopOriYLEDCGYs = cat(2,PopOriYLEDCGYs,tempOriY);
    PopOriNLEDCGYs = cat(2,PopOriNLEDCGYs,tempOriN);
    
    for r = 1:length(GoodUnitsConCGYs)
        tempConN(:,r) = ConNLED.sum(:,GoodUnitsConCGYs(r)) - ConNLED.spont(:,GoodUnitsConCGYs(r));
        maxO = max(tempConN(:,r));
        tempConN(:,r) = tempConN(:,r) / maxO;
        tempConY(:,r) = ConYLED.sum(:,GoodUnitsConCGYs(r)) - ConYLED.spont(:,GoodUnitsConCGYs(r));
        tempConY(:,r) = tempConY(:,r) / maxO;
    end
    
    PopConYLEDCGYs = cat(2,PopConYLEDCGYs,tempConY);
    PopConNLEDCGYs = cat(2,PopConNLEDCGYs,tempConN);
    
    for r = 1:length(GoodUnitsSFCGYs)
        tempSFN(:,r) = SFNLED.sum(:,GoodUnitsSFCGYs(r)) - SFYLED.spont(:,GoodUnitsSFCGYs(r));
        maxO = max(tempSFN(:,r));
        tempSFN(:,r) = tempSFN(:,r) / maxO;
        tempSFY(:,r) = SFYLED.sum(:,GoodUnitsSFCGYs(r)) - SFYLED.spont(:,GoodUnitsSFCGYs(r));
        tempSFY(:,r) = tempSFY(:,r) / maxO;
    end
    
    PopSFYLEDCGYs = cat(2,PopSFYLEDCGYs,tempSFY);
    PopSFNLEDCGYs = cat(2,PopSFNLEDCGYs,tempSFN);
    
    for r = 1:length(GoodUnitsTFCGYs)
        tempTFN(:,r) = TFNLED.sum(:,GoodUnitsTFCGYs(r)) - TFYLED.spont(:,GoodUnitsTFCGYs(r));
        maxO = max(tempTFN(:,r));
        tempTFN(:,r) = tempTFN(:,r) / maxO;
        tempTFY(:,r) = TFYLED.sum(:,GoodUnitsTFCGYs(r)) - TFYLED.spont(:,GoodUnitsTFCGYs(r));
        tempTFY(:,r) = tempTFY(:,r) / maxO;
    end
    
    PopTFYLEDCGYs = cat(2,PopTFYLEDCGYs,tempTFY);
    PopTFNLEDCGYs = cat(2,PopTFNLEDCGYs,tempTFN);
    
    clear channels data filelist units OriYLED OriNLED ConYLED ConNLED SFYLED SFNLED TFYLED TFNLED GoodUnitsOri GoodUnitsCon GoodUnitsSF GoodUnitsTF
end
for i = 1:numRep
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    tempOriY = []; tempOriN = []; tempConY = []; tempConN = []; tempSFY = []; tempSFN = []; tempTFY = []; tempTFN = [];
    
    for r = 1:length(GoodUnitsOriCGXs)
        tempOriN(:,r) = OriNLED.sum(:,GoodUnitsOriCGXs(r)) - OriNLED.spont(:,GoodUnitsOriCGXs(r));
        maxO = max(tempOriN(:,r));
        tempOriN(:,r) = tempOriN(:,r) / maxO;
        tempOriY(:,r) = OriYLED.sum(:,GoodUnitsOriCGXs(r)) - OriYLED.spont(:,GoodUnitsOriCGXs(r));
        tempOriY(:,r) = tempOriY(:,r) / maxO;
    end
    
    PopOriYLEDCGXs = cat(2,PopOriYLEDCGXs,tempOriY);
    PopOriNLEDCGXs = cat(2,PopOriNLEDCGXs,tempOriN);
    
    for r = 1:length(GoodUnitsConCGXs)
        tempConN(:,r) = ConNLED.sum(:,GoodUnitsConCGXs(r)) - ConNLED.spont(:,GoodUnitsConCGXs(r));
        maxO = max(tempConN(:,r));
        tempConN(:,r) = tempConN(:,r) / maxO;
        tempConY(:,r) = ConYLED.sum(:,GoodUnitsConCGXs(r)) - ConYLED.spont(:,GoodUnitsConCGXs(r));
        tempConY(:,r) = tempConY(:,r) / maxO;
    end
    
    PopConYLEDCGXs = cat(2,PopConYLEDCGXs,tempConY);
    PopConNLEDCGXs = cat(2,PopConNLEDCGXs,tempConN);
    
    for r = 1:length(GoodUnitsSFCGXs)
        tempSFN(:,r) = SFNLED.sum(:,GoodUnitsSFCGXs(r)) - SFYLED.spont(:,GoodUnitsSFCGXs(r));
        maxO = max(tempSFN(:,r));
        tempSFN(:,r) = tempSFN(:,r) / maxO;
        tempSFY(:,r) = SFYLED.sum(:,GoodUnitsSFCGXs(r)) - SFYLED.spont(:,GoodUnitsSFCGXs(r));
        tempSFY(:,r) = tempSFY(:,r) / maxO;
    end
    
    PopSFYLEDCGXs = cat(2,PopSFYLEDCGXs,tempSFY);
    PopSFNLEDCGXs = cat(2,PopSFNLEDCGXs,tempSFN);
    
    for r = 1:length(GoodUnitsTFCGXs)
        tempTFN(:,r) = TFNLED.sum(:,GoodUnitsTFCGXs(r)) - TFYLED.spont(:,GoodUnitsTFCGXs(r));
        maxO = max(tempTFN(:,r));
        tempTFN(:,r) = tempTFN(:,r) / maxO;
        tempTFY(:,r) = TFYLED.sum(:,GoodUnitsTFCGXs(r)) - TFYLED.spont(:,GoodUnitsTFCGXs(r));
        tempTFY(:,r) = tempTFY(:,r) / maxO;
    end
    
    PopTFYLEDCGXs = cat(2,PopTFYLEDCGXs,tempTFY);
    PopTFNLEDCGXs = cat(2,PopTFNLEDCGXs,tempTFN);
    
    clear channels data filelist units OriYLED OriNLED ConYLED ConNLED SFYLED SFNLED TFYLED TFNLED GoodUnitsOri GoodUnitsCon GoodUnitsSF GoodUnitsTF
end

for x = 1:length(PopOriYLEDCG(1,:))
tempend = []; tempmid = []; tempstr = [];
[a,b] = max(PopOriYLEDCG(:,x));
shift = 5 - b;
if shift > 0
tempend = PopOriYLEDCG(b:(10-shift),x);
tempmid = PopOriYLEDCG(1:(b-1),x);
tempstr = PopOriYLEDCG(11-shift:end,x);
PopOriYLEDCG(:,x) = cat(1,tempstr,tempmid,tempend);
elseif shift < 0
tempmid = PopOriYLEDCG(b:end,x);
tempend = PopOriYLEDCG(1:abs(shift),x);
tempstr = PopOriYLEDCG((abs(shift)+1):(b-1),x);
PopOriYLEDCG(:,x) = cat(1,tempstr,tempmid,tempend);
end
end

for x = 1:length(PopOriNLEDCG(1,:))
tempend = []; tempmid = []; tempstr = [];
[a,b] = max(PopOriNLEDCG(:,x));
shift = 5 - b;
if shift > 0
tempend = PopOriNLEDCG(b:(10-shift),x);
tempmid = PopOriNLEDCG(1:(b-1),x);
tempstr = PopOriNLEDCG(11-shift:end,x);
PopOriNLEDCG(:,x) = cat(1,tempstr,tempmid,tempend);
elseif shift < 0
tempmid = PopOriNLEDCG(b:end,x);
tempend = PopOriNLEDCG(1:abs(shift),x);
tempstr = PopOriNLEDCG((abs(shift)+1):(b-1),x);
PopOriNLEDCG(:,x) = cat(1,tempstr,tempmid,tempend);
end
end

figure
for j = 1:length(PopOriYLEDCG(1,:))
plot(PopOriYLEDCG(:,j),'b')
hold on
plot(PopOriNLEDCG(:,j),'k')
hold on
end

figure
for j = 1:length(PopConYLEDCG(1,:))
plot(PopConYLEDCG(:,j),'b')
hold on
plot(PopConNLEDCG(:,j),'k')
hold on
end

figure
for j = 1:length(PopSFYLEDCG(1,:))
plot(PopSFYLEDCG(:,j),'b')
hold on
plot(PopSFNLEDCG(:,j),'k')
hold on
end

figure
for j = 1:length(PopTFYLEDCG(1,:))
plot(PopTFYLEDCG(:,j),'b')
hold on
plot(PopTFNLEDCG(:,j),'k')
hold on
end