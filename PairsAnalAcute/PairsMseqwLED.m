%cross-correlating spike trains among LGN neurons for Ferret msequence data

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

name = 'Which data structure elements to analyze?';
prompt = {'[noLED wLED]'};
numlines = 1;
defaultparams = {'[1 2]'};
params = inputdlg(prompt,name,numlines,defaultparams);
usefile = str2num(params{1});

for m = 1:length(usefile) %add a for loop for each tuning curve type
    r=usefile(m)
    totaldur = data(r).gratcyclets(3) - data(r).gratcyclets(2);
    
    %edges of our time bins (1ms bins)
    edge = (0:0.001:totaldur);
    win = 50;
    uAH = []; uBH = []; uCH = []; lengthAs = []; lengthBs = []; lengthCs = [];
    uLEDAH = []; uLEDBH = []; uLEDCH = []; lengthLEDAs = []; lengthLEDBs = []; lengthLEDCs = [];
    
    uAHS = []; uBHS = []; uCHS = []; lengthAsS = []; lengthBsS = []; lengthCsS = [];
    uLEDAHS = []; uLEDBHS = []; uLEDCHS = []; lengthLEDAsS = []; lengthLEDBsS = []; lengthLEDCsS = [];
    
    
    %grab the time stamps for the beginning of the stimulus display on each trial
    gratts = data(r).gratcyclets;
    
    %loop over tuning data for each tuning type
    % we are going to use a window that starts 200 ms after the grating start
    % time so that we dont get the transient activity in the data
    for x = 1:length(gratts)
        %loop over each unitA
        for y = 1:length(data(r).unitAts(1,:))
            aA = []; uA = []; aAS = []; uAS = [];
            %find all unitsA TSs that occured within 1 sec following the
            %current A2 TS
            aA = find(data(r).unitAts(:,y) > gratts(x) & data(r).unitAts(:,y) < gratts(x) + totaldur);
            %convert all TSs to be relative to the current A2TS
            uA = data(r).unitAts(aA,y) - gratts(x);
            %keep track of the number of TSs that met our criteria for this
            %cell/ this A2 TS
      
            %if any TSs met our criteria
            if str2num(char(data(r).results{7,2})) == 0
                lengthAs(y,x) = length(uA);
                if length(uA) > 1
                    %count the number of TSs that occured in each bin (bin edges
                    %are defined by 'edge')
                    uAH(:,y,x) = histc(uA,edge);
                else
                    %0 TSs met our criteria so 0 spikes occured in each bin
                    uAH(:,y,x) = zeros(length(edge),1);
                end
                if x ~= length(gratts)
                    aAS = find(data(r).unitAts(:,y) > gratts(x+1) & data(r).unitAts(:,y) < gratts(x+1) + totaldur);
                    uAS = data(r).unitAts(aAS,y) - gratts(x+1);
                    lengthAsS(y,x) = length(uAS);
                    if length(uAS) > 1
                        uAHS(:,y,x) = histc(uAS,edge);
                    else
                        uAHS(:,y,x) = zeros(length(edge),1);
                    end
                else aAS = find(data(r).unitAts(:,y) > gratts(1) & data(r).unitAts(:,y) < gratts(1) + totaldur);
                    uAS = data(r).unitAts(aAS,y) - gratts(1);
                    lengthAsS(y,x) = length(uAS);
                    if length(uAS) > 1
                        uAHS(:,y,x) = histc(uAS,edge);
                    else
                        uAHS(:,y,x) = zeros(length(edge),1);
                    end
            end
       
            elseif str2num(char(data(r).results{7,2})) == 1
             lengthLEDAs(y,x) = length(uA);
                if length(uA) > 1
                %count the number of TSs that occured in each bin (bin edges
                %are defined by 'edge')
                uLEDAH(:,y,x) = histc(uA,edge);
            else
                %0 TSs met our criteria so 0 spikes occured in each bin
                uLEDAH(:,y,x) = zeros(length(edge),1);
            end
            %here we grab the shuffled spikes
            if x ~= length(gratts)
                aAS = find(data(r).unitAts(:,y) > gratts(x+1) & data(r).unitAts(:,y) < gratts(x+1) + totaldur);
                uAS = data(r).unitAts(aAS,y) - gratts(x+1);
                lengthLEDAsS(y,x) = length(uAS);
                if length(uAS) > 1
                    uLEDAHS(:,y,x) = histc(uAS,edge);
                else
                    uLEDAHS(:,y,x) = zeros(length(edge),1);
                end
            else aAS = find(data(r).unitAts(:,y) > gratts(1) & data(r).unitAts(:,y) < gratts(1) + totaldur);
                uAS = data(r).unitAts(aAS,y) - gratts(1);
                lengthLEDAsS(y,x) = length(uAS);
                if length(uAS) > 1
                    uLEDAHS(:,y,x) = histc(uAS,edge);
                else
                    uLEDAHS(:,y,x) = zeros(length(edge),1);
                end
            end
            end
        end
        
        %do the exact same thing for unitBs (if there are any)
        if length(data(r).unitBts(:,1)) > 1
            for y = 1:length(data(r).unitBts(1,:))
                aB = []; uB = []; aBS = []; uBS = [];
                aB = find(data(r).unitBts(:,y) > gratts(x) & data(r).unitBts(:,y) < gratts(x) + totaldur);
                uB = data(r).unitBts(aB,y) - gratts(x);
           
                if str2num(char(data(r).results{7,2})) == 0
                   lengthBs(y,x) = length(uB);
                    if length(uB) > 1
                        uBH(:,y,x) = histc(uB,edge);
                    else
                        uBH(:,y,x) = zeros(length(edge),1);
                    end
                    
                    if x ~= length(gratts)
                        aBS = find(data(r).unitBts(:,y) > gratts(x+1) & data(r).unitBts(:,y) < gratts(x+1) + totaldur);
                        uBS = data(r).unitBts(aBS,y) - gratts(x+1);
                        lengthBsS(y,x) = length(uBS);
                        if length(uBS) > 1
                            uBHS(:,y,x) = histc(uBS,edge);
                        else
                            uBHS(:,y,x) = zeros(length(edge),1);
                        end
                    else aBS = find(data(r).unitBts(:,y) > gratts(1) & data(r).unitBts(:,y) < gratts(1) + totaldur);
                        uBS = data(r).unitBts(aBS,y) - gratts(1);
                        lengthBsS(y,x) = length(uBS);
                        if length(uBS) > 1
                            uBHS(:,y,x) = histc(uBS,edge);
                        else
                            uBHS(:,y,x) = zeros(length(edge),1);
                        end
                    end
                elseif str2num(char(data(r).results{7,2})) == 1
                     lengthLEDBs(y,x) = length(uB);
                    if length(uB) > 1
                        uLEDBH(:,y,x) = histc(uB,edge);
                    else
                        uLEDBH(:,y,x) = zeros(length(edge),1);
                    end
                    
                    if x ~= length(gratts)
                        aBS = find(data(r).unitBts(:,y) > gratts(x+1) & data(r).unitBts(:,y) < gratts(x+1) + totaldur);
                        uBS = data(r).unitBts(aBS,y) - gratts(x+1);
                        lengthLEDBsS(y,x) = length(uBS);
                        if length(uBS) > 1
                            uLEDBHS(:,y,x) = histc(uBS,edge);
                        else
                            uLEDBHS(:,y,x) = zeros(length(edge),1);
                        end
                    else aBS = find(data(r).unitBts(:,y) > gratts(1) & data(r).unitBts(:,y) < gratts(1) + totaldur);
                        uBS = data(r).unitBts(aBS,y) - gratts(1);
                        lengthLEDBsS(y,x) = length(uBS);
                        if length(uBS) > 1
                            uLEDBHS(:,y,x) = histc(uBS,edge);
                        else
                            uLEDBHS(:,y,x) = zeros(length(edge),1);
                        end
                end
            end
        end
        end
        if length(data(r).unitCts(:,1)) > 1
            for y = 1:length(data(r).unitCts(1,:))
                aC = []; uC = []; aCS = []; uCS = [];
                aC = find(data(r).unitCts(:,y) > gratts(x) & data(r).unitCts(:,y) < gratts(x) + totaldur);
                uC = data(r).unitCts(aC,y) - gratts(x);
              
                if str2num(char(data(r).results{7,2})) == 0
                     lengthCs(y,x) = length(uC);
                    if length(uC) > 1
                        uCH(:,y,x) = histc(uC,edge);
                    else
                        uCH(:,y,x) = zeros(length(edge),1);
                    end
                    
                    if x ~= length(gratts)
                        aCS = find(data(r).unitCts(:,y) > gratts(x+1) & data(r).unitCts(:,y) < gratts(x+1) + totaldur);
                        uCS = data(r).unitCts(aCS,y) - gratts(x+1);
                        lengthCsS(y,x) = length(uCS);
                        if length(uCS) > 1
                            uCHS(:,y,x) = histc(uCS,edge);
                        else
                            uCHS(:,y,x) = zeros(length(edge),1);
                        end
                    else aCS = find(data(r).unitCts(:,y) > gratts(1) & data(r).unitCts(:,y) < gratts(1) + totaldur);
                        uCS = data(r).unitCts(aCS,y) - gratts(1);
                        lengthCsS(y,x) = length(uCS);
                        if length(uCS) > 1
                            uCHS(:,y,x) = histc(uCS,edge);
                        else
                            uCHS(:,y,x) = zeros(length(edge),1);
                        end
                    end
                elseif str2num(char(data(r).results{7,2})) == 1
                    lengthLEDCs(y,x) = length(uC);
                    if length(uC) > 1
                        uLEDCH(:,y,x) = histc(uC,edge);
                    else
                        uLEDCH(:,y,x) = zeros(length(edge),1);
                    end
                    
                    if x ~= length(gratts)
                        aCS = find(data(r).unitCts(:,y) > gratts(x+1) & data(r).unitCts(:,y) < gratts(x+1) + totaldur);
                        uCS = data(r).unitCts(aCS,y) - gratts(x+1);
                        lengthLEDCsS(y,x) = length(uCS);
                        if length(uCS) > 1
                            uLEDCHS(:,y,x) = histc(uCS,edge);
                        else
                            uLEDCHS(:,y,x) = zeros(length(edge),1);
                        end
                    else aCS = find(data(r).unitCts(:,y) > gratts(1) & data(r).unitCts(:,y) < gratts(1) + totaldur);
                        uCS = data(r).unitCts(aCS,y) - gratts(1);
                        lengthLEDCsS(y,x) = length(uCS);
                        if length(uCS) > 1
                            uLEDCHS(:,y,x) = histc(uCS,edge);
                        else
                            uLEDCHS(:,y,x) = zeros(length(edge),1);
                        end
                    end
                end
            end
        end
    end
     
    %throw out bad units and then create one big matrix of all our good units
    if str2num(char(data(r).results{7,2})) == 0
        uAH = uAH(:,data(r).GoodUnitAs,:); %1001 x 6 x 20
        uBH = uBH(:,data(r).GoodUnitBs,:); %1001 x 2 x 115
        uCH = uCH(:,data(r).GoodUnitCs,:); %1001 x 0 x 115
        units = cat(2,uAH,uBH,uCH);
        lengthUnits = cat(1,lengthAs(data(r).GoodUnitAs,:),lengthBs(data(r).GoodUnitBs,:),lengthCs(data(r).GoodUnitCs,:));
        uAHS = uAHS(:,data(r).GoodUnitAs,:); %1001 x 3 x 115
        uBHS = uBHS(:,data(r).GoodUnitBs,:); %1001 x 2 x 115
        uCHS = uCHS(:,data(r).GoodUnitCs,:); %1001 x 0 x 115
        unitsS = cat(2,uAHS,uBHS,uCHS);
        lengthUnitsS = cat(1,lengthAsS(data(r).GoodUnitAs,:),lengthBsS(data(r).GoodUnitBs,:),lengthCsS(data(r).GoodUnitCs,:));
        numUnits = length(units(1,:,1));
        Combos = combnk(1:numUnits,2);
        numPairs = length(Combos(:,1));
        Xcorr = zeros(length(units(1,1,:)),(win*2 + 1),numPairs);
    elseif str2num(char(data(r).results{7,2})) == 1
        uLEDAH = uLEDAH(:,data(r).GoodUnitAs,:);
        uLEDBH = uLEDBH(:,data(r).GoodUnitBs,:);
        uLEDCH = uLEDCH(:,data(r).GoodUnitCs,:);
        unitsLED = cat(2,uLEDAH,uLEDBH,uLEDCH);
        lengthUnitsLED = cat(1,lengthLEDAs(data(r).GoodUnitAs,:),lengthLEDBs(data(r).GoodUnitBs,:),lengthLEDCs(data(r).GoodUnitCs,:));
        uLEDAHS = uLEDAHS(:,data(r).GoodUnitAs,:); %1001 x 3 x 115
        uLEDBHS = uLEDBHS(:,data(r).GoodUnitBs,:); %1001 x 2 x 115
        uLEDCHS = uLEDCHS(:,data(r).GoodUnitCs,:); %1001 x 0 x 115
        unitsLEDS = cat(2,uLEDAHS,uLEDBHS,uLEDCHS);
        lengthUnitsLEDS = cat(1,lengthLEDAsS(data(r).GoodUnitAs,:),lengthLEDBsS(data(r).GoodUnitBs,:),lengthLEDCsS(data(r).GoodUnitCs,:));
        numUnitsLED = length(unitsLED(1,:,1));
        CombosLED = combnk(1:numUnits,2);
        numPairsLED = length(Combos(:,1));
        XcorrLED = zeros(length(unitsLED(1,1,:)),(win*2 + 1),numPairs);
    end
end
    for f = 1:length(gratts)
        for g = 1:numPairs
            Xcorr(f,:,g) = xcorr(units(:,Combos(g,1),f),units(:,Combos(g,2),f),win) / lengthUnits(Combos(g,1),f);
            Shufcorr(f,:,g) = xcorr(units(:,Combos(g,1),f),unitsS(:,Combos(g,2),f),win) / lengthUnitsS(Combos(g,1),f);
            XcorrShuf(f,:,g) = Xcorr(f,:,g) - Shufcorr(f,:,g);
        end
        for g = 1:numPairsLED
            XcorrLED(f,:,g) = xcorr(unitsLED(:,CombosLED(g,1),f),unitsLED(:,CombosLED(g,2),f),win) / lengthUnitsLED(CombosLED(g,1),f);
            ShufcorrLED(f,:,g) = xcorr(unitsLED(:,CombosLED(g,1),f),unitsLEDS(:,CombosLED(g,2),f),win) / lengthUnitsLEDS(CombosLED(g,1),f);
            XcorrShufLED(f,:,g) = XcorrLED(f,:,g) - ShufcorrLED(f,:,g);
        end
    end
    
  for m = 1:length(usefile) 
    r=usefile(m);
    if str2num(char(data(r).results{7,2})) == 0
    data(r).sumXcorr = sum(Xcorr,1);
    data(r).sumXcorrShuf = sum(XcorrShuf,1);
    data(r).sumXcorr = reshape(data(r).sumXcorr,(win*2 + 1),numPairs);
    data(r).sumXcorrShuf = reshape(data(r).sumXcorrShuf,(win*2 + 1),numPairs);
    data(r).sigXcorr = mean(data(r).sumXcorr,1) + 2*std(data(r).sumXcorr,0,1);
    data(r).sigXcorrShuf = mean(data(r).sumXcorrShuf,1) + 2*std(data(r).sumXcorrShuf,0,1);
    nLEDr=r;
    elseif str2num(char(data(r).results{7,2})) == 1
    data(r).sumXcorrLED = sum(XcorrLED,1);
    data(r).sumXcorrShufLED = sum(XcorrShufLED,1);
    data(r).sumXcorrLED = reshape(data(r).sumXcorrLED,(win*2 + 1),numPairsLED);
    data(r).sumXcorrShufLED = reshape(data(r).sumXcorrShufLED,(win*2 + 1),numPairsLED);
    data(r).sigXcorrLED = mean(data(r).sumXcorrLED,1) + 2*std(data(r).sumXcorrLED,0,1);
    data(r).sigXcorrShufLED = mean(data(r).sumXcorrShufLED,1) + 2*std(data(r).sumXcorrShufLED,0,1);
    LEDr=r;
    end
  end
  Outputtemp=[];

     for k = 1:numPairs
        [max1 ind1] = max(data(nLEDr).sumXcorr(26:75,k)); % find the max of the nled condition
        [max2 ind2] = max(data(LEDr).sumXcorrLED(26:75,k)); % find the max of the yled condition
        if max1 > max2
            indtemp = ind1 + 25; %..shift the index of the greater peak by 25 (Ethel data specific?)
        else indtemp = ind2 + 25;
        end
       Outputtemp(k,4) = indtemp - 50; %populate Output matrix with shifted indices for max values
       Outputtemp(k,5) = sum(data(nLEDr).sumXcorr(indtemp-1:indtemp+1,k)); % integral of nled (2 ms window)
       Outputtemp(k,6) = sum(data(LEDr).sumXcorrLED(indtemp-1:indtemp+1,k)); % integral of yled (2 ms window)
        
    end
  
  CombosTitle=[];
  UnitAs=data(r).GoodUnitAs;
  UnitBs=data(r).GoodUnitBs;
  UnitCs=data(r).GoodUnitCs;
  AllUnits=cat(2,UnitAs, UnitBs, UnitCs);
  for i=1:length(Combos)
     if Combos(i,1)>length(UnitAs)+length(UnitBs)
         CombosTitle(i,1)=AllUnits(Combos(i,1))+.3;
     elseif Combos (i,1)>length(UnitAs)
         CombosTitle(i,1)=AllUnits(Combos(i,1))+.2;
     else 
         CombosTitle(i,1)=AllUnits(Combos(i,1));
     end
     if Combos(i,2)>length(UnitAs)+length(UnitBs)
         CombosTitle(i,2)=AllUnits(Combos(i,2))+.3;
     elseif Combos (i,2)>length(UnitAs)
         CombosTitle(i,2)=AllUnits(Combos(i,2))+.2;
     else 
         CombosTitle(i,2)=AllUnits(Combos(i,2));
     end
     
  end
 Outputtemp(:,1:2) = CombosTitle(:,:);
   
 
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
                subplot(3,3,j); plot((-25:1:24),data(nLEDr).sumXcorrShuf(26:75,((i-1)*9)+j),'r')
                set(gca,'XLim',[-25 24])
                hold on
                subplot(3,3,j);plot((-25:1:24),data(nLEDr).sigXcorrShuf(((i-1)*9)+j)*ones(1,50),'--r');
                hold on
                subplot(3,3,j); plot((-25:1:24),data(LEDr).sumXcorrShufLED(26:75,((i-1)*9)+j),'b')
                set(gca,'XLim',[-25 24])
                hold on
                subplot(3,3,j);plot((-25:1:24),data(LEDr).sigXcorrShufLED(((i-1)*9)+j)*ones(1,50),'--b');
                title(num2str(CombosTitle(((i-1)*9)+j,:)))
            end
        end
    end
