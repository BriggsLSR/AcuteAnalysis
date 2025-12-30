%cross-correlating spike trains among LGN neurons for Ferret msequence data
%% New version of PairsMseqLGN082319 code by AJM 3/16/23.
%Edited to work with nled experiments, automatically detect good units, and
%automatically runs on all files in a data structure. 
% [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
% load(datafile);
% 
OutputPosAll=[];
OutputNegAll=[];
GoodUnitAs=[];
GoodUnitBs=[];
GoodUnitCs=[];
for m = 1:length(data) 
    GoodUnitAs=[];
GoodUnitBs=[];
GoodUnitCs=[];
    r=m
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
         GoodUnitAs=find(data(r).unitAts(1,:)~=0);
         
            aA = []; uA = []; aAS = []; uAS = [];
            %find all unitsA TSs that occured within 1 sec following the
            %current A2 TS
            aA = find(data(r).unitAts(:,y) > gratts(x) & data(r).unitAts(:,y) < gratts(x) + totaldur);
            %convert all TSs to be relative to the current A2TS
            uA = data(r).unitAts(aA,y) - gratts(x);
            %keep track of the number of TSs that met our criteria for this
            %cell/ this A2 TS
            lengthAs(y,x) = length(uA);
            %if any TSs met our criteria
            if length(uA) > 1
                %count the number of TSs that occured in each bin (bin edges
                %are defined by 'edge')
                uAH(:,y,x) = histc(uA,edge);
            else
                %0 TSs met our criteria so 0 spikes occured in each bin
                uAH(:,y,x) = zeros(length(edge),1);
            end
            %here we grab the shuffled spikes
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
        end
        
        %do the exact same thing for unitBs (if there are any)
        if length(data(r).unitBts(:,1)) > 1
            for y = 1:length(data(r).unitBts(1,:))
                GoodUnitBs=find(data(r).unitBts(1,:)~=0);
                aB = []; uB = []; aBS = []; uBS = [];
                aB = find(data(r).unitBts(:,y) > gratts(x) & data(r).unitBts(:,y) < gratts(x) + totaldur);
                uB = data(r).unitBts(aB,y) - gratts(x);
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
            end
        end
        
        if length(data(r).unitCts(:,1)) > 1
            for y = 1:length(data(r).unitCts(1,:))
                
               GoodUnitCs=find(data(r).unitCts(1,:)~=0);
                aC = []; uC = []; aCS = []; uCS = [];
                aC = find(data(r).unitCts(:,y) > gratts(x) & data(r).unitCts(:,y) < gratts(x) + totaldur);
                uC = data(r).unitCts(aC,y) - gratts(x);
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
            end
        end
    end
    
    %throw out bad units and then create one big matrix of all our good units
   
        uAH = uAH(:,GoodUnitAs,:); %1001 x 6 x 20
        uBH = uBH(:,GoodUnitBs,:); %1001 x 2 x 115
        uCH = uCH(:,GoodUnitCs,:); %1001 x 0 x 115
        units = cat(2,uAH,uBH,uCH);
        lengthUnits = cat(1,lengthAs(GoodUnitAs,:),lengthBs(GoodUnitBs,:),lengthCs(GoodUnitCs,:));
        uAHS = uAHS(:,GoodUnitAs,:); %1001 x 3 x 115
        uBHS = uBHS(:,GoodUnitBs,:); %1001 x 2 x 115
        uCHS = uCHS(:,GoodUnitCs,:); %1001 x 0 x 115
        unitsS = cat(2,uAHS,uBHS,uCHS);
        numUnits = length(units(1,:,1));
        Combos = combnk(1:numUnits,2);
        numPairs = length(Combos(:,1));
        Xcorr = zeros(length(units(1,1,:)),(win*2 + 1),numPairs);
        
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
        data(r).sigXcorrShufneg = mean(data(r).sumXcorrShuf,1) - 2*std(data(r).sumXcorrShuf,0,1);
        Xcorr1 = data(r).sumXcorrShuf;
        sigupXcorr1 = data(r).sigXcorrShuf;
        sigdwXcorr1 = data(r).sigXcorrShufneg;
        
        %         numFigs = floor(numPairs / 9);
        %         if rem(numPairs,9) > 0
        %             extra = 1;
        %         else extra = 0;
        %         end
        %         numFigs = numFigs + extra;
        %
        %         for i = 1:numFigs
        %             figure(i)
        %             for j = 1:9
        %                 if ((i-1)*9)+j <= numPairs
        %                     subplot(3,3,j); plot((-25:1:24),data(r).sumXcorr(26:75,((i-1)*9)+j),'k')
        %                     set(gca,'XLim',[-25 24])
        %                     hold on
        %                     subplot(3,3,j);plot((-25:1:24),data(r).sigXcorr(((i-1)*9)+j)*ones(1,50),'--k');
        %                     hold on
        %                     subplot(3,3,j); plot((-25:1:24),data(r).sumXcorrShuf(26:75,((i-1)*9)+j),'y')
        %                     set(gca,'XLim',[-25 24])
        %                     hold on
        %                     subplot(3,3,j);plot((-25:1:24),data(r).sigXcorrShuf(((i-1)*9)+j)*ones(1,50),'--y');
        %                     hold on
        %                 end
        %             end
        %         end
        
   


allunits = cat(2,GoodUnitAs+0.1,GoodUnitBs+0.2,GoodUnitCs+0.3);
OutputPos(:,1) = allunits(Combos(:,1));
OutputPos(:,2) = allunits(Combos(:,2));
for k = 1:numPairs
    [max1 ind1] = max(Xcorr1(43:56,k)); % find the max of the attend toward condition
    
    if max1 > sigupXcorr1(k) %if  xcorr is significant...
        
            indtemp = ind1 + 42; %..shift the index of the greater peak by 25 (Ethel data specific?)
       
        OutputPos(k,3) = indtemp - 50; %populate Output matrix with shifted indices for max values
        OutputPos(k,4) = sum(Xcorr1(indtemp-2:indtemp+2,k)); % integral of attend toward peak (4 ms window)
    end
end

badpairs1 = find(OutputPos(:,4)==0); %identifies pairs w/ no correlation
OutputPos(badpairs1,:) = [];

OutputNeg(:,1) = allunits(Combos(:,1));
OutputNeg(:,2) = allunits(Combos(:,2));
for k = 1:numPairs
    [min1 ind3] = min(Xcorr1(43:56,k)); % find the max of the attend toward condition
  
    
            indtemp = ind3 + 42;
       
        OutputNeg(k,3) = indtemp - 50; %populate Output matrix with shifted indices for max values
        OutputNeg(k,4) = sum(Xcorr1(indtemp-2:indtemp+2,k)); % integral of attend toward peak (4 ms window)
    
end

badpairs2 = find(OutputNeg(:,4)==0);
OutputNeg(badpairs2,:) = [];
badpairs = intersect(badpairs1,badpairs2);
Xcorr1(:,badpairs) = []; %removes the non-significant correlations (attend toward)

sigupXcorr1(badpairs) = [];
sigdwXcorr1(badpairs) = [];

UseCombos(:,1) = allunits(Combos(:,1));
UseCombos(:,2) = allunits(Combos(:,2));
UseCombos(badpairs,:) = [];
numGoodPairs = length(sigupXcorr1);
numFigs = floor(numGoodPairs / 9);
if rem(numGoodPairs,9) > 0
    extra = 1;
else extra = 0;
end
numFigs = numFigs + extra;

for i = 1:numFigs
    figure
    for j = 1:9
        if ((i-1)*9)+j <= numGoodPairs
            subplot(3,3,j); plot((-25:1:24),Xcorr1(26:75,((i-1)*9)+j),'k')
            set(gca,'XLim',[-25 24])
            hold on
         
            subplot(3,3,j); plot((-25:1:24), sigupXcorr1(((i-1)*9)+j)*ones(1,50), '--k')
         
            hold on
            subplot(3,3,j); plot((-25:1:24), sigdwXcorr1(((i-1)*9)+j)*ones(1,50), '--k')
            hold on
           
            title(['unit ',num2str(UseCombos(((i-1)*9)+j,1)),' Xcorr unit ',num2str(UseCombos(((i-1)*9)+j,2)), ' file ', num2str(r)])
        end
    end
end
OutputPosAll=[OutputPosAll; OutputPos];
OutputNegAll=[OutputNegAll; OutputNeg]; 
OutputPos=[]; 
OutputNeg=[];
Combos=[];
Xcorr=[];
XcorrShuf=[];
Xcorr1=[];
Shufcorr=[];
sigdwXcorr1=[];
sigupXcorr1=[];
allunits=[];
UseCombos=[];
end





