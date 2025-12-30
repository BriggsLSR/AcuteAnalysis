%This is the final version of the PairsAnalMseq code used for analysis of
%msequence data to look for functionally connected pairs. In this version
%of the code, the cross-correlogram is normalized by the spike count for
%the LGN neuron in each pair. The CCGs are plotted such that the Y axis
%represents the percentage of V1 spikes that trigger an LGN spike, or
%contribution (see Alonso, Usrey, Reid 2001). JMH - 12/13/18

%cross-correlating spike trains from LGN and V1 tuning data
% duration of the grating
[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);
win = 50;
LGNunits = find(channels < 8);
V1units = find(channels > 8);
LGNunits1LEDY = [];
LGNunits2LEDY = [];
V1units1LEDY = [];
V1units2LEDY = [];
lengthLGN1LEDY = 0;
lengthLGN2LEDY = 0;
lengthV11LEDY = 0;
lengthV12LEDY = 0;
LGNunits1LEDN = [];
LGNunits2LEDN = [];
V1units1LEDN = [];
V1units2LEDN = [];
lengthLGN1LEDN = 0;
lengthLGN2LEDN = 0;
lengthV11LEDN = 0;
lengthV12LEDN = 0;
Output = [];

for z = 1:length(data)
    LEDYN(z) = str2num(data(z).results1{7,2});
end
XcorrLEDN = []; XcorrLEDY = []; sigXcorrLEDY = []; sigXcorrLEDN = []; RawXcorrLEDN = []; RawXcorrLEDY = []; NormXcorrLEDY = []; NormXcorrLEDN = [];
for r = 1:length(data)/2 %add a for loop for each tuning curve type?
    LGNAH1LEDY = []; LGNBH1LEDY = []; lengthLGNAs1LEDY = []; lengthLGNBs1LEDY = []; lengthV1As1LEDY = []; lengthV1Bs1LEDY = [];
    lengthLGNAs2LEDY = []; lengthLGNBs2LEDY = []; lengthV1As2LEDY = []; lengthV1Bs2LEDY = [];
    LGNAH2LEDY = []; LGNBH2LEDY = []; V1AH1LEDY = []; V1AH2LEDY = []; V1BH1LEDY = []; V1BH2LEDY = [];
    LGNAH1LEDN = []; LGNBH1LEDN = []; lengthLGNAs1LEDN = []; lengthLGNBs1LEDN = []; lengthLGNAs2LEDN = []; lengthLGNBs2LEDN = [];
    lengthV1As1LEDN = []; lengthV1Bs1LEDN = []; lengthV1As2LEDN = []; lengthV1Bs2LEDN = [];
    LGNAH2LEDN = []; LGNBH2LEDN = []; V1AH1LEDN = []; V1AH2LEDN = []; V1BH1LEDN = []; V1BH2LEDN = []; Combos = [];
    Xcorr1LEDY = []; Xcorr2LEDY = []; Xcorr1LEDN = []; Xcorr2LEDN = []; Shufcorr1LEDY = []; XcorrShuf1LEDY = [];
    Shufcorr2LEDY = []; XcorrShuf2LEDY = []; Shufcorr1LEDN = []; XcorrShuf1LEDN = [];
    Shufcorr2LEDN = []; XcorrShuf2LEDN = []; SumXCorrLEDY = []; SumXCorrLEDN = [];
    Outputtemp = [];
    
    firstfile = (r-1)*1 + 1*r;
    secondfile = (r-1)*1 + 1*r + 1;
    
    if LEDYN(firstfile) == 1 && LEDYN(secondfile) == 0
        LEDY = firstfile;
        LEDN = secondfile;
    else LEDY = secondfile;
        LEDN = firstfile;
    end
    
    dur1 = floor((data(LEDN).trialstartts(10)+4) - data(LEDN).trialstartts(1));
    dur2 = floor((data(LEDN).trialstartts(20)+4) - data(LEDN).trialstartts(11));
    dur3 = floor((data(LEDY).trialstartts(10)+4) - data(LEDY).trialstartts(1));
    dur4 = floor((data(LEDY).trialstartts(20)+4) - data(LEDY).trialstartts(11));
    usedur = max([dur1 dur2 dur3 dur4]);
    edge = (0:0.001:usedur); %edges of time bins (1ms)
    
    for y = 1:length(LGNunits)
        
        a1 = []; u1 = []; a2 = []; u2 = []; b1 = []; b2 = []; w1 = []; w2 = [];
        %find all unitsA TSs that occured within 1 sec following the
        %current A2 TS
        a1 = find(data(LEDN).unitAts(:,LGNunits(y)) > data(LEDN).trialstartts(1) & data(LEDN).unitAts(:,LGNunits(y)) < data(LEDN).trialstartts(10)+4);
        a2 = find(data(LEDN).unitAts(:,LGNunits(y)) > data(LEDN).trialstartts(11) & data(LEDN).unitAts(:,LGNunits(y)) < data(LEDN).trialstartts(20)+4);
        b1 = find(data(LEDN).unitBts(:,LGNunits(y)) > data(LEDN).trialstartts(1) & data(LEDN).unitBts(:,LGNunits(y)) < data(LEDN).trialstartts(10)+4);
        b2 = find(data(LEDN).unitBts(:,LGNunits(y)) > data(LEDN).trialstartts(11) & data(LEDN).unitBts(:,LGNunits(y)) < data(LEDN).trialstartts(20)+4);
        %convert all TSs to be relative to the current A2TS
        u1 = data(LEDN).unitAts(a1,LGNunits(y)) - data(LEDN).trialstartts(1); %probably ok to keep
        u2 = data(LEDN).unitAts(a2,LGNunits(y)) - data(LEDN).trialstartts(11);
        w1 = data(LEDN).unitBts(b1,LGNunits(y)) - data(LEDN).trialstartts(1);
        w2 = data(LEDN).unitBts(b2,LGNunits(y)) - data(LEDN).trialstartts(11);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthLGNAs1LEDN(y) = length(u1)/usedur;
        lengthLGNAs2LEDN(y) = length(u2)/usedur;
        lengthLGNBs1LEDN(y) = length(w1)/usedur;
        lengthLGNBs2LEDN(y) = length(w2)/usedur;
        %if any TSs met our criteria
        if length(u1) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
            LGNAH1LEDN(:,y) = histc(u1,edge);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            LGNAH1LEDN(:,y) = zeros(length(edge),1);
        end
        if length(u2) > 1
            LGNAH2LEDN(:,y) = histc(u2,edge);
        else LGNAH2LEDN(:,y) = zeros(length(edge),1);
        end
        if length(w1) > 1
            LGNBH1LEDN(:,y) = histc(w1,edge);
        else LGNBH1LEDN(:,y) = zeros(length(edge),1);
        end
        if length(w2) > 1
            LGNBH2LEDN(:,y) = histc(w2,edge);
        else LGNBH2LEDN(:,y) = zeros(length(edge),1);
        end
        
        a1 = []; u1 = []; a2 = []; u2 = []; b1 = []; b2 = []; w1 = []; w2 = [];
        %find all unitsA TSs that occured within 1 sec following the
        %current A2 TS
        a1 = find(data(LEDY).unitAts(:,LGNunits(y)) > data(LEDY).trialstartts(1) & data(LEDY).unitAts(:,LGNunits(y)) < data(LEDY).trialstartts(10)+4);
        a2 = find(data(LEDY).unitAts(:,LGNunits(y)) > data(LEDY).trialstartts(11) & data(LEDY).unitAts(:,LGNunits(y)) < data(LEDY).trialstartts(20)+4);
        b1 = find(data(LEDY).unitBts(:,LGNunits(y)) > data(LEDY).trialstartts(1) & data(LEDY).unitBts(:,LGNunits(y)) < data(LEDY).trialstartts(10)+4);
        b2 = find(data(LEDY).unitBts(:,LGNunits(y)) > data(LEDY).trialstartts(11) & data(LEDY).unitBts(:,LGNunits(y)) < data(LEDY).trialstartts(20)+4);
        %convert all TSs to be relative to the current A2TS
        u1 = data(LEDY).unitAts(a1,LGNunits(y)) - data(LEDY).trialstartts(1); %probably ok to keep
        u2 = data(LEDY).unitAts(a2,LGNunits(y)) - data(LEDY).trialstartts(11);
        w1 = data(LEDY).unitBts(b1,LGNunits(y)) - data(LEDY).trialstartts(1);
        w2 = data(LEDY).unitBts(b2,LGNunits(y)) - data(LEDY).trialstartts(11);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthLGNAs1LEDY(y) = length(u1)/usedur;
        lengthLGNAs2LEDY(y) = length(u2)/usedur;
        lengthLGNBs1LEDY(y) = length(w1)/usedur;
        lengthLGNBs2LEDY(y) = length(w2)/usedur;
        %if any TSs met our criteria
        if length(u1) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
            LGNAH1LEDY(:,y) = histc(u1,edge);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            LGNAH1LEDY(:,y) = zeros(length(edge),1);
        end
        if length(u2) > 1
            LGNAH2LEDY(:,y) = histc(u2,edge);
        else LGNAH2LEDY(:,y) = zeros(length(edge),1);
        end
        if length(w1) > 1
            LGNBH1LEDY(:,y) = histc(w1,edge);
        else LGNBH1LEDY(:,y) = zeros(length(edge),1);
        end
        if length(w2) > 1
            LGNBH2LEDY(:,y) = histc(w2,edge);
        else LGNBH2LEDY(:,y) = zeros(length(edge),1);
        end
    end
    
    for y = 1:length(V1units)
        
        a1 = []; u1 = []; a2 = []; u2 = []; b1 = []; b2 = []; w1 = []; w2 = [];
        %find all unitsA TSs that occured within 1 sec following the
        %current A2 TS
        a1 = find(data(LEDN).unitAts(:,V1units(y)) > data(LEDN).trialstartts(1) & data(LEDN).unitAts(:,V1units(y)) < data(LEDN).trialstartts(10)+4); % why 10 + 4?
        a2 = find(data(LEDN).unitAts(:,V1units(y)) > data(LEDN).trialstartts(11) & data(LEDN).unitAts(:,V1units(y)) < data(LEDN).trialstartts(20)+4);
        b1 = find(data(LEDN).unitBts(:,V1units(y)) > data(LEDN).trialstartts(1) & data(LEDN).unitBts(:,V1units(y)) < data(LEDN).trialstartts(10)+4);
        b2 = find(data(LEDN).unitBts(:,V1units(y)) > data(LEDN).trialstartts(11) & data(LEDN).unitBts(:,V1units(y)) < data(LEDN).trialstartts(20)+4);
        %convert all TSs to be relative to the current A2TS
        u1 = data(LEDN).unitAts(a1,V1units(y)) - data(LEDN).trialstartts(1);
        u2 = data(LEDN).unitAts(a2,V1units(y)) - data(LEDN).trialstartts(11);
        w1 = data(LEDN).unitBts(b1,V1units(y)) - data(LEDN).trialstartts(1);
        w2 = data(LEDN).unitBts(b2,V1units(y)) - data(LEDN).trialstartts(11);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthV1As1LEDN(y) = length(u1)/usedur;
        lengthV1As2LEDN(y) = length(u2)/usedur;
        lengthV1Bs1LEDN(y) = length(w1)/usedur;
        lengthV1Bs2LEDN(y) = length(w2)/usedur;
        %if any TSs met our criteria
        if length(u1) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
            V1AH1LEDN(:,y) = histc(u1,edge);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            V1AH1LEDN(:,y) = zeros(length(edge),1);
        end
        if length(u2) > 1
            V1AH2LEDN(:,y) = histc(u2,edge);
        else V1AH2LEDN(:,y) = zeros(length(edge),1);
        end
        if length(w1) > 1
            V1BH1LEDN(:,y) = histc(w1,edge);
        else V1BH1LEDN(:,y) = zeros(length(edge),1);
        end
        if length(w2) > 1
            V1BH2LEDN(:,y) = histc(w2,edge);
        else V1BH2LEDN(:,y) = zeros(length(edge),1);
        end
        
        a1 = []; u1 = []; a2 = []; u2 = []; b1 = []; b2 = []; w1 = []; w2 = [];
        %find all unitsA TSs that occured within 1 sec following the
        %current A2 TS
        a1 = find(data(LEDY).unitAts(:,V1units(y)) > data(LEDY).trialstartts(1) & data(LEDY).unitAts(:,V1units(y)) < data(LEDY).trialstartts(10)+4);
        a2 = find(data(LEDY).unitAts(:,V1units(y)) > data(LEDY).trialstartts(11) & data(LEDY).unitAts(:,V1units(y)) < data(LEDY).trialstartts(20)+4);
        b1 = find(data(LEDY).unitBts(:,V1units(y)) > data(LEDY).trialstartts(1) & data(LEDY).unitBts(:,V1units(y)) < data(LEDY).trialstartts(10)+4);
        b2 = find(data(LEDY).unitBts(:,V1units(y)) > data(LEDY).trialstartts(11) & data(LEDY).unitBts(:,V1units(y)) < data(LEDY).trialstartts(20)+4);
        %convert all TSs to be relative to the current A2TS
        u1 = data(LEDY).unitAts(a1,V1units(y))- data(LEDY).trialstartts(1);
        u2 = data(LEDY).unitAts(a2,V1units(y))- data(LEDY).trialstartts(11);
        w1 = data(LEDY).unitBts(b1,V1units(y))- data(LEDY).trialstartts(1);
        w2 = data(LEDY).unitBts(b2,V1units(y))- data(LEDY).trialstartts(11);
        %keep track of the number of TSs that met our criteria for this
        %cell/ this A2 TS
        lengthV1As1LEDY(y) = length(u1)/usedur;
        lengthV1As2LEDY(y) = length(u2)/usedur;
        lengthV1Bs1LEDY(y) = length(w1)/usedur;
        lengthV1Bs2LEDY(y) = length(w2)/usedur;
        %if any TSs met our criteria
        if length(u1) > 1
            %count the number of TSs that occured in each bin (bin edges
            %are defined by 'edge')
            V1AH1LEDY(:,y) = histc(u1,edge);
        else
            %0 TSs met our criteria so 0 spikes occured in each bin
            V1AH1LEDY(:,y) = zeros(length(edge),1);
        end
        if length(u2) > 1
            V1AH2LEDY(:,y) = histc(u2,edge);
        else V1AH2LEDY(:,y) = zeros(length(edge),1);
        end
        if length(w1) > 1
            V1BH1LEDY(:,y) = histc(w1,edge);
        else V1BH1LEDY(:,y) = zeros(length(edge),1);
        end
        if length(w2) > 1
            V1BH2LEDY(:,y) = histc(w2,edge);
        else V1BH2LEDY(:,y) = zeros(length(edge),1);
        end
    end
    
    LGNunits1LEDYtemp = cat(2,LGNAH1LEDY,LGNBH1LEDY);
    LGNunits2LEDYtemp = cat(2,LGNAH2LEDY,LGNBH2LEDY);
    V1units1LEDYtemp = cat(2,V1AH1LEDY,V1BH1LEDY);
    V1units2LEDYtemp = cat(2,V1AH2LEDY,V1BH2LEDY);
    lengthLGN1LEDYtemp = cat(2,lengthLGNAs1LEDY,lengthLGNBs1LEDY);
    lengthLGN2LEDYtemp = cat(2,lengthLGNAs2LEDY,lengthLGNBs2LEDY);
    lengthV11LEDYtemp = cat(2,lengthV1As1LEDY,lengthV1Bs1LEDY);
    lengthV12LEDYtemp = cat(2,lengthV1As2LEDY,lengthV1Bs2LEDY);
    
    LGNunits1LEDNtemp = cat(2,LGNAH1LEDN,LGNBH1LEDN);
    LGNunits2LEDNtemp = cat(2,LGNAH2LEDN,LGNBH2LEDN);
    V1units1LEDNtemp = cat(2,V1AH1LEDN,V1BH1LEDN);
    V1units2LEDNtemp = cat(2,V1AH2LEDN,V1BH2LEDN);
    lengthLGN1LEDNtemp = cat(2,lengthLGNAs1LEDN,lengthLGNBs1LEDN);
    lengthLGN2LEDNtemp = cat(2,lengthLGNAs2LEDN,lengthLGNBs2LEDN);
    lengthV11LEDNtemp = cat(2,lengthV1As1LEDN,lengthV1Bs1LEDN);
    lengthV12LEDNtemp = cat(2,lengthV1As2LEDN,lengthV1Bs2LEDN);
    
    
    LGNunits1LEDY = cat(1,LGNunits1LEDY,LGNunits1LEDYtemp); %concatenate each iteration of loop in order to create matrix with spike times from every file
    LGNunits2LEDY = cat(1,LGNunits2LEDY,LGNunits2LEDYtemp);
    V1units1LEDY = cat(1,V1units1LEDY,V1units1LEDYtemp);
    V1units2LEDY = cat(1,V1units2LEDY,V1units2LEDYtemp);
    lengthLGN1LEDY = lengthLGN1LEDY + lengthLGN1LEDYtemp;
    lengthLGN2LEDY = lengthLGN2LEDY + lengthLGN2LEDYtemp;
    lengthV11LEDY = lengthV11LEDY + lengthV11LEDYtemp;
    lengthV12LEDY = lengthV12LEDY + lengthV12LEDYtemp;
    
    LGNunits1LEDN = cat(1,LGNunits1LEDN,LGNunits1LEDNtemp); %concatenate each iteration of loop in order to create matrix with spike times from every file
    LGNunits2LEDN = cat(1,LGNunits2LEDN,LGNunits2LEDNtemp);
    V1units1LEDN = cat(1,V1units1LEDN,V1units1LEDNtemp);
    V1units2LEDN = cat(1,V1units2LEDN,V1units2LEDNtemp);
    lengthLGN1LEDN = lengthLGN1LEDN + lengthLGN1LEDNtemp;
    lengthLGN2LEDN = lengthLGN2LEDN + lengthLGN2LEDNtemp;
    lengthV11LEDN = lengthV11LEDN + lengthV11LEDNtemp;
    lengthV12LEDN = lengthV12LEDN + lengthV12LEDNtemp;


LGNchans = (1:1:length(LGNunits1LEDY(1,:)));
V1chans = (1:1:length(V1units1LEDY(1,:)));
Combos = combvec(LGNchans,V1chans);
numPairs = length(Combos(1,:));
end 
 for g = 1:numPairs
        Xcorr1LEDYraw(:,g) = xcorr(LGNunits1LEDY(:,Combos(1,g)),V1units1LEDY(:,Combos(2,g)),win);
        Xcorr1LEDYnorm(:,g) = Xcorr1LEDYraw(:,g) / lengthLGN1LEDY(Combos(1,g));
        Shufcorr1LEDY(:,g) = xcorr(LGNunits1LEDY(:,Combos(1,g)),V1units2LEDY(:,Combos(2,g)),win)  / lengthLGN1LEDY(Combos(1,g));
        XcorrShuf1LEDY(:,g) = Xcorr1LEDYnorm(:,g) - Shufcorr1LEDY(:,g);
        
        Xcorr2LEDYraw(:,g) = xcorr(LGNunits2LEDY(:,Combos(1,g)),V1units2LEDY(:,Combos(2,g)),win);
        Xcorr2LEDYnorm(:,g) = Xcorr2LEDYraw(:,g) / lengthLGN2LEDY(Combos(1,g));
        Shufcorr2LEDY(:,g) = xcorr(LGNunits2LEDY(:,Combos(1,g)),V1units1LEDY(:,Combos(2,g)),win)  / lengthLGN2LEDY(Combos(1,g));
        XcorrShuf2LEDY(:,g) = Xcorr2LEDYnorm(:,g) - Shufcorr2LEDY(:,g);
        
        Xcorr1LEDNraw(:,g) = xcorr(LGNunits1LEDN(:,Combos(1,g)),V1units1LEDN(:,Combos(2,g)),win); 
        Xcorr1LEDNnorm(:,g) = Xcorr1LEDNraw(:,g) / lengthLGN1LEDN(Combos(1,g));
        Shufcorr1LEDN(:,g) = xcorr(LGNunits1LEDN(:,Combos(1,g)),V1units2LEDN(:,Combos(2,g)),win) / lengthLGN1LEDN(Combos(1,g));
        XcorrShuf1LEDN(:,g) = Xcorr1LEDNnorm(:,g) - Shufcorr1LEDN(:,g);
        
        Xcorr2LEDNraw(:,g) = xcorr(LGNunits2LEDN(:,Combos(1,g)),V1units2LEDN(:,Combos(2,g)),win); 
        Xcorr2LEDNnorm(:,g) = Xcorr2LEDNraw(:,g) / lengthLGN2LEDN(Combos(1,g));
        Shufcorr2LEDN(:,g) = xcorr(LGNunits2LEDN(:,Combos(1,g)),V1units1LEDN(:,Combos(2,g)),win) / lengthLGN2LEDN(Combos(1,g));
        XcorrShuf2LEDN(:,g) = Xcorr2LEDNnorm(:,g) - Shufcorr2LEDN(:,g);
    end
    
    SumXCorrLEDY = (XcorrShuf1LEDY + XcorrShuf2LEDY) .* 100; % multiplied by 100 to express values in percent rather than decimal
    SumXCorrLEDN = (XcorrShuf1LEDN + XcorrShuf2LEDN) .* 100; 
    
    normXcorrLEDY = (Xcorr1LEDYnorm + Xcorr2LEDYnorm);  % normalized non shuffle corrected Xcorr
    normXcorrLEDN = (Xcorr2LEDNnorm + Xcorr2LEDNnorm);
    
    rawXcorrLEDY = (Xcorr1LEDYraw + Xcorr2LEDYraw); % raw xcorr
    rawXcorrLEDN = (Xcorr1LEDNraw + Xcorr2LEDNraw);
    
Outputtemp(:,2) = Combos(1,:);
As = find(Outputtemp(:,2) <= max(LGNunits));
Bs = find(Outputtemp(:,2) > max(LGNunits));
Outputtemp(As,2) = channels(Outputtemp(As,2));
Outputtemp(Bs,2) = channels(Outputtemp(Bs,2) - length(LGNunits)) + 0.2;
Outputtemp(:,3) = Combos(2,:);
As = find(Outputtemp(:,3) <= length(V1units));
Bs = find(Outputtemp(:,3) > length(V1units));
Outputtemp(As,3) = channels(V1units(Outputtemp(As,3)));
Outputtemp(Bs,3) = channels(V1units((Outputtemp(Bs,3) - length(V1units)))) + 0.2;
Outputtemp(:,1) = Outputtemp(:,1) + r;

for k = 1:numPairs
        [max1 ind1] = max(SumXCorrLEDY(26:75,k)); % find the max of the attend toward condition
        [max2 ind2] = max(SumXCorrLEDN(26:75,k)); % find the max of the attend away condition
%         if max1 > max2
%             indtemp = ind1 + 25; %..shift the index of the greater peak by 25 (Ethel data specific?)
%         else indtemp = ind2 + 25;
%         end
        ind1 = ind1 + 25; % changed to report latency and integral of both LED and LEDN peaks 12/13/18 JMH
        ind2 = ind2 + 25;
        Outputtemp(k,4) = ind1 - 50; %populate Output matrix with shifted indices for max values
        Outputtemp(k,5) = ind2 - 50;
        % if Outputtemp(k,4) >= 0
%             SumXCorrLEDY(:,k) = SumXCorrLEDY(:,k) / (lengthLGN1LEDY(Combos(1,k)) + lengthLGN2LEDY(Combos(1,k))) * 50;
%             SumXCorrLEDN(:,k) = SumXCorrLEDN(:,k) / (lengthLGN1LEDN(Combos(1,k)) + lengthLGN2LEDN(Combos(1,k))) * 50;
%         else
%             SumXCorrLEDY(:,k) = SumXCorrLEDY(:,k) / (lengthV11LEDY(Combos(2,k)) + lengthV12LEDY(Combos(2,k))) * 50;
%             SumXCorrLEDN(:,k) = SumXCorrLEDN(:,k) / (lengthV11LEDN(Combos(2,k)) + lengthV12LEDN(Combos(2,k))) * 50;
%         end
        sigXcorrLEDYtemp = mean(SumXCorrLEDY,1) + 2*std(SumXCorrLEDY,0,1);
        sigXcorrLEDNtemp = mean(SumXCorrLEDN,1) + 2*std(SumXCorrLEDN,0,1);
        
        if (max1 > sigXcorrLEDYtemp(k) || max2 > sigXcorrLEDNtemp(k))  && (max1 > 2 || max2 > 2) % significant peaks must be more than 2 std above mean and be greater than 2%
            Outputtemp(k,6) = sum(SumXCorrLEDY(ind1-1:ind1+1,k)); % integral of LEDY peak
            Outputtemp(k,7) = sum(SumXCorrLEDN(ind2-1:ind2+1,k)); % integral of LEDN peak
            Outputtemp(k,8) = sum(SumXCorrLEDY(ind2-1:ind2+1,k)); % integral of LEDY window at same location as LEDN peak (to compare size changes w/ LED)
        else
            Outputtemp(k,6) = 0;
            Outputtemp(k,7) = 0;
            Outputtemp(k,8) = 0;
        end
    end

badpairs1 = find(Outputtemp(:,6)==0); %identifies LEDY pairs w/ no correlation
badpairs2 = find(abs(Outputtemp(:,6) > 100)); % identifies LEDY pairs w/ huge correlations due to noise
badpairs = cat(1,badpairs1,badpairs2);
Outputtemp(badpairs,:) = [];
if isempty(Outputtemp) == 0
    Output = cat(1,Output,Outputtemp);
    XcorrLEDYtemp = SumXCorrLEDY; % renames the shuffled xcorr (attend toward)
    XcorrLEDYtemp(:,badpairs) = []; %removes the non-significant correlations (attend toward)
    XcorrLEDNtemp = SumXCorrLEDN; %
    XcorrLEDNtemp(:,badpairs) = [];
    sigXcorrLEDYtemp(badpairs) = [];
    sigXcorrLEDNtemp(badpairs) = [];
    normXcorrLEDY(:,badpairs) = [];
    normXcorrLEDN(:,badpairs) = [];
    rawXcorrLEDY(:,badpairs) = [];
    rawXcorrLEDN(:,badpairs) = [];
    RawXcorrLEDY = cat(2,RawXcorrLEDY,rawXcorrLEDY);
    RawXcorrLEDN = cat(2,RawXcorrLEDN,rawXcorrLEDN);
    NormXcorrLEDY = cat(2,NormXcorrLEDY,normXcorrLEDY);
    NormXcorrLEDN = cat(2,NormXcorrLEDN,normXcorrLEDN);
    XcorrLEDY = cat(2,XcorrLEDY,XcorrLEDYtemp);
    XcorrLEDN = cat(2,XcorrLEDN,XcorrLEDNtemp);
    sigXcorrLEDY{r} = sigXcorrLEDYtemp;
    sigXcorrLEDN{r} = sigXcorrLEDNtemp;
    numGoodPairs = length(Outputtemp(:,1));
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
                    subplot(3,3,j); plot((-25:1:24),XcorrLEDNtemp(26:75,((i-1)*9)+j),'k')
                    set(gca,'XLim',[-25 24])
                    hold on
                    subplot(3,3,j); plot((-25:1:24), sigXcorrLEDNtemp(((i-1)*9)+j)*ones(1,50), '--k')
                    title([num2str(Outputtemp(((i-1)*9)+j,1)),'LGN ',num2str(Outputtemp(((i-1)*9)+j,2)),'V1 ',num2str(Outputtemp(((i-1)*9)+j,3))])
                end
            end
        end
        for i = 1:numFigs
            figure
            for j = 1:9
                if ((i-1)*9)+j <= numGoodPairs
                    subplot(3,3,j); plot((-25:1:24),XcorrLEDYtemp(26:75,((i-1)*9)+j),'b')
                    set(gca,'XLim',[-25 24])
                    hold on
                    subplot(3,3,j); plot((-25:1:24), sigXcorrLEDYtemp(((i-1)*9)+j)*ones(1,50), '--b')
                    title([num2str(Outputtemp(((i-1)*9)+j,1)),'LGN ',num2str(Outputtemp(((i-1)*9)+j,2)),'V1 ',num2str(Outputtemp(((i-1)*9)+j,3))])
                end
            end
        end
%     for i = 1:numFigs
%         figure
%         for j = 1:9
%             if ((i-1)*9)+j <= numGoodPairs
%                 subplot(3,3,j); plot((-25:1:24),XcorrLEDN(26:75,((i-1)*9)+j),'k')
%                 set(gca,'XLim',[-25 24])
%                 hold on
%                 subplot(3,3,j); plot((-25:1:24),XcorrLEDY(26:75,((i-1)*9)+j),'b')
%                 set(gca,'XLim',[-25 24])
%                 hold on
%                 subplot(3,3,j); plot((-25:1:24), sigXcorrLEDN(((i-1)*9)+j)*ones(1,50), '--k')
%                 hold on
%                 subplot(3,3,j); plot((-25:1:24), sigXcorrLEDY(((i-1)*9)+j)*ones(1,50), '--b')
%                 title(['LGN',num2str(Outputtemp(((i-1)*9)+j,2)),'V1 ',num2str(Outputtemp(((i-1)*9)+j,3))])
%             end
%         end
%     end
end



save([path datafile],'data','filelist','channels','XcorrLEDY','XcorrLEDN','sigXcorrLEDY','sigXcorrLEDN','RawXcorrLEDN','RawXcorrLEDY','NormXcorrLEDY','NormXcorrLEDN','Output','ConNLED','ConYLED','GoodUnits','OriNLED','OriYLED','SFNLED','SFYLED','TFNLED','TFYLED','sizeNLED','sizeYLED','-mat');


