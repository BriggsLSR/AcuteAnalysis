%cross-correlating spike trains from LGN and V1 Ferret data
% duration of the grating
[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);
win = 50;

for r = 1:length(data) %add a for loop for each tuning curve type
LGNAH1 = []; LGNBH1 = []; lengthLGNAs = []; lengthLGNBs = []; lengthV1As = []; lengthV1Bs = [];
LGNAH2 = []; LGNBH2 = []; V1AH1 = []; V1AH2 = []; V1BH1 = []; V1BH2 = [];
% tstart1 = data(r).trialstartts(:,(1:10)+4;
% tstart2 = data(r).trialstartts(:,(11:20)+4);
dur1 = floor((data(r).trialstartts(10)+4) - data(r).trialstartts(1));
dur2 = floor((data(r).trialstartts(20)+4) - data(r).trialstartts(11));
edge1 = (0:0.001:dur1); %edges of time bins (1ms)
edge2 = (0:0.001:dur2); 

for y = 1:length(LGNunits)
        
a1 = []; u1 = []; a2 = []; u2 = []; b1 = []; b2 = []; w1 = []; w2 = [];
        %find all unitsA TSs that occured within 1 sec following the
        %current A2 TS
        a1 = find(data(r).unitAts(:,LGNunits(y)) > data(r).trialstartts(1) & data(r).unitAts(:,LGNunits(y)) < data(r).trialstartts(10)+4);
        a2 = find(data(r).unitAts(:,LGNunits(y)) > data(r).trialstartts(11) & data(r).unitAts(:,LGNunits(y)) < data(r).trialstartts(20)+4);
        b1 = find(data(r).unitBts(:,LGNunits(y)) > data(r).trialstartts(1) & data(r).unitBts(:,LGNunits(y)) < data(r).trialstartts(10)+4);
        b2 = find(data(r).unitBts(:,LGNunits(y)) > data(r).trialstartts(11) & data(r).unitBts(:,LGNunits(y)) < data(r).trialstartts(20)+4);
        %convert all TSs to be relative to the current A2TS
        u1 = data(r).unitAts(a1,LGNunits(y)) - data(r).trialstartts(1); %probably ok to keep
        u2 = data(r).unitAts(a2,LGNunits(y)) - data(r).trialstartts(11);
        w1 = data(r).unitBts(b1,LGNunits(y)) - data(r).trialstartts(1);
        w2 = data(r).unitBts(b2,LGNunits(y)) - data(r).trialstartts(11);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthLGNAs1(y) = length(u1)/dur1;
        lengthLGNAs2(y) = length(u2)/dur2;
        lengthLGNBs1(y) = length(w1)/dur1;
        lengthLGNBs2(y) = length(w2)/dur2;
        %if any TSs met our criteria
        if length(u1) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
            LGNAH1(:,y) = histc(u1,edge1);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            LGNAH1(:,y) = zeros(length(edge1),1);
        end
        if length(u2) > 1
            LGNAH2(:,y) = histc(u2,edge2);
        else LGNAH2(:,y) = zeros(length(edge2),1);
        end
        if length(w1) > 1
            LGNBH1(:,y) = histc(w1,edge1);
        else LGNBH1(:,y) = zeros(length(edge1),1);
        end
        if length(w2) > 1
            LGNBH2(:,y) = histc(w2,edge2);
        else LGNBH2(:,y) = zeros(length(edge2),1);
        end
    end  

for y = 1:length(V1units)
        
a1 = []; u1 = []; a2 = []; u2 = []; b1 = []; b2 = []; w1 = []; w2 = [];
        %find all unitsA TSs that occured within 1 sec following the
        %current A2 TS
        a1 = find(data(r).unitAts(:,V1units(y)) > data(r).trialstartts(1) & data(r).unitAts(:,V1units(y)) < data(r).trialstartts(10)+4);
        a2 = find(data(r).unitAts(:,V1units(y)) > data(r).trialstartts(11) & data(r).unitAts(:,V1units(y)) < data(r).trialstartts(20)+4);
        b1 = find(data(r).unitBts(:,V1units(y)) > data(r).trialstartts(1) & data(r).unitBts(:,V1units(y)) < data(r).trialstartts(10)+4);
        b2 = find(data(r).unitBts(:,V1units(y)) > data(r).trialstartts(11) & data(r).unitBts(:,V1units(y)) < data(r).trialstartts(20)+4);
        %convert all TSs to be relative to the current A2TS
        u1 = data(r).unitAts(a1,V1units(y)) - data(r).trialstartts(1);
        u2 = data(r).unitAts(a2,V1units(y)) - data(r).trialstartts(11);
        w1 = data(r).unitBts(b1,V1units(y)) - data(r).trialstartts(1);
        w2 = data(r).unitBts(b2,V1units(y)) - data(r).trialstartts(11);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthV1As1(y) = length(u1)/dur1;
        lengthV1As2(y) = length(u2)/dur2;
        lengthV1Bs1(y) = length(w1)/dur1;
        lengthV1Bs2(y) = length(w2)/dur2;
        %if any TSs met our criteria
        if length(u1) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
           V1AH1(:,y) = histc(u1,edge1);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            V1AH1(:,y) = zeros(length(edge1),1);
        end
        if length(u2) > 1
            V1AH2(:,y) = histc(u2,edge2);
        else V1AH2(:,y) = zeros(length(edge2),1);
        end
        if length(w1) > 1
            V1BH1(:,y) = histc(w1,edge1);
        else V1BH1(:,y) = zeros(length(edge1),1);
        end
        if length(w2) > 1
           V1BH2(:,y) = histc(w2,edge2);
        else V1BH2(:,y) = zeros(length(edge2),1);
        end
    end  

LGNunits1m = cat(2,LGNAH1,LGNBH1);
LGNunits2 = cat(2,LGNAH2,LGNBH2);
V1units1 = cat(2,V1AH1,V1BH1);
V1units2 = cat(2,V1AH2,V1BH2);
lengthLGN1 = cat(2,lengthLGNAs1,lengthLGNBs1);
lengthLGN2 = cat(2,lengthLGNAs2,lengthLGNBs2);
lengthV11 = cat(2,lengthV1As1,lengthV1Bs1);
lengthV12 = cat(2,lengthV1As2,lengthV1Bs2);
LGNchans = (1:1:length(LGNunits1(1,:)));
V1chans = (1:1:length(V1units1(1,:)));

LGN
end

Combos = combvec(LGNchans,V1chans);
numPairs = length(Combos(1,:));

    for g = 1:numPairs
        Xcorr1(:,g) = xcorr(LGNunits1(:,Combos(1,g)),V1units1(:,Combos(2,g)),win) / lengthLGN1(Combos(1,g));
        Shufcorr1(:,g) = xcorr(LGNunits1(:,Combos(1,g)),V1units2(:,Combos(2,g)),win) / lengthLGN1(Combos(1,g));
        XcorrShuf1(:,g) = Xcorr1(:,g) - Shufcorr1(:,g);
        
        Xcorr2(:,g) = xcorr(LGNunits2(:,Combos(1,g)),V1units2(:,Combos(2,g)),win) / lengthLGN2(Combos(1,g));
        Shufcorr2(:,g) = xcorr(LGNunits2(:,Combos(1,g)),V1units1(:,Combos(2,g)),win) / lengthLGN2(Combos(1,g));
        XcorrShuf2(:,g) = Xcorr2(:,g) - Shufcorr2(:,g);
    end
SumXCorr = (XcorrShuf1 + XcorrShuf2) ./ 2;
sigXcorr = mean(SumXCorr,1) + 2*std(SumXCorr,0,1);

for h = 1:numPairs
    [m ind] = max(SumXCorr(31:70,h));
    lat(h) = ind - 20;
end
     
numFigs = ceil(numPairs / 9);
for i = 1:numFigs
    figure('Name',data(r).file)
    for j = 1:9
        if ((i-1)*9)+j <= numPairs
            subplot(3,3,j); plot((-25:1:24),SumXCorr(26:75,((i-1)*9)+j),'k')
            set(gca,'XLim',[-25 24])
            LGNch = Combos(1,((i-1)*9)+j);
            if LGNch < 8
                LGNlabel = ['LGN' num2str(LGNch) 'A'];
            elseif LGNch > 7
                LGNlabel = ['LGN' num2str(LGNch-7) 'B'];
            end
            V1ch = Combos(2,((i-1)*9)+j);
            if V1ch < 23
                V1label = ['V1' num2str(V1ch+8) 'A'];
            elseif V1ch > 22
                V1label = ['V1' num2str(V1ch - 14) 'B'];
            end
            xlabel([LGNlabel V1label num2str(lat(((i-1)*9)+j))])
            hold on
            subplot(3,3,j);plot((-25:1:24),sigXcorr(((i-1)*9)+j)*ones(1,50),'--k');
            hold on
        end
    end
end
end



