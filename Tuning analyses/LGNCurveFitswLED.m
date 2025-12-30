%%This is adapted from Mike's NPX tuning code, and some of the comments are
%%his. Be sure to change the NLED/YLED file numbers to correspond to the
%%correct file in the data structure. If there is no YLED, then change it
%%to 0. This needs the corresponding code folders in order to function. 

%Updated by SM 02/24/2023

AUC = [];
TuningData = []; %starts with a blank matrix
spont = [];
%%Dashed fits are the original fits, while solid lines are the smoothed
%%ones.

%Updated by SM 02/24/2023

TuningData = [] %starts with a blank matrix
%%Dashed fits are the original fits, while solid lines are the smoothed
%%ones.

%Con
units = [1,1.668100537200059,2.782559402207125,4.641588833612778,7.742636826811269,12.915496650148840,21.544346900318835,35.938136638046274,59.948425031894090,100];  %defines X axis units for contrast tuning curves
%File #s. If no LED file, put '0' for YLED and only use NLED.
NLED=1;
YLED=0;

weights = ones(1,10); %Not sure what this is-AJM. %Same :( -SM % Size of the stimulus steps JY
for a=1:length(GoodUnits)
    i=GoodUnits(a);
    fitRates=data(NLED).sumContrast(:,i)';
  fitSterr=data(NLED).conSterr(:,i);
    [params{a},error{a}] = fit_
rushtsat(units,fitRates,weights,1);  % modified naka rushton fit to accomodate supersaturating CRFs (Peirce 2007)
    ConFits{a} = nakarushtsat(units,params{a});
    Powfit = fit(units',fitRates','power2');
    figure
   errorbar(units, fitRates, fitSterr, '.k');
    hold on
    plot(Powfit,'k');
    xlabel('Contrast (%)');
    ylabel('Spikes/s');
    xlim([0 100]);
    set(gca,'XScale','log');
    title(['Contrast fit for unit ', num2str(i)]);
    hold on
    if YLED~=0
        fitRatesYLED=data(YLED).sumContrast(:,i)';
        fitSterrYLED=data(YLED).conSterr(:,i);
        [paramsYLED{a},errorYLED{a}] = fit_nakarushtsat(units,fitRatesYLED,weights,1);  % modified naka rushton fit to accomodate supersaturating CRFs (Peirce 2007)
        ConFitsYLED{a} = nakarushtsat(units,paramsYLED{a});
        PowfitYLED = fit(units',fitRatesYLED','power2');
        errorbar(units, fitRatesYLED, fitSterrYLED, '.b');
        hold on
        plot(PowfitYLED,'b');
    end

    name = 'Good Curves?';  %input GUI allows user to specify if tuning metrics are worth calculating.
    prompt = {'Good Curve No LED? No = 0, Yes = 1','Good Curve w/ LED? No = 0, Yes = 1'};
    numlines = 1;
    defaultparams = {'0','0'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    goodcurveNLED = (str2double(params{1}));
    goodcurveYLED = (str2double(params{2}));

    if goodcurveNLED > 0
        set(figure(1),'Visible','on'); %calls figure 1, both curves will be on same figure. 
        [XNLED,YNLED] = ginput(2);
        temp = (YNLED(2) - YNLED(1))/2 + YNLED(1);
        x=[];
        x = feval(Powfit,[XNLED(1):XNLED(2)]);
        TuningData(a,1) = mean(find(x>temp-0.1 & x <temp+0.1)); 
    else
        TuningData(a,1) = 0; 
    end
    if goodcurveYLED > 0
        set(figure(1),'Visible','on');
        [XYLED,YYLED] = ginput(2);
        temp = (YYLED(2) - YYLED(1))/2 + YYLED(1);
        x=[];
        x = feval(PowfitYLED,[XYLED(1):XYLED(2)]);
        TuningData(a,2) = mean(find(x>temp-0.1 & x <temp+0.1)); 
    else 
        TuningData(a,2) = 0; 
    end
    spontC(:,1) = data(NLED).spontContrast(:,i);
    spontC(:,2) = data(YLED).spontContrast(:,i);
    spont = cat(1,spont,spontC);

    close figure 1
end

% %Ori 
% %units=[-108,-72,-36,0,36,72,108,144,180,216];
% NLED=2;
% YLED=0;
% %Not sure if you want to include Ori or not. Mike's code used double von
% %mises fit. 
% FitOri=1;
% if FitOri==1
%     for a=1:length(GoodUnits)
%         i=GoodUnits(a);
%         fitRates=data(NLED).sumOri(:,i)';
%         fitSterr=data(NLED).oriSterr(:,i);
%         [P{a},OriFits{a}] = FitDoubleVonMises(units,fitRates,3); % FitDoubleVonMises found in vnl-tools GitHub.
%         
%         OriFit.fits{1,1} = OriFits;
%         OriFit.P{1,1} = P;
%         OriFit.rates{1,1} = fitRates;
%         
%         figure
%         errorbar(units, fitRates, fitSterr, '.k');
%         hold on
%         plot(units, OriFit.fits{a}{a}, 'k');
%         xlabel('Ori (deg)');
%         ylabel('Spikes/s');
%         xlim([min(units)-2 max(units)+2]);
%         
%         title(['Orientation for Unit ', num2str(i)]);
%         hold on
%         if YLED~=0
%             fitRatesYLED=data(YLED).sumOri(:,i)';
%             fitSterrYLED=data(YLED).oriSterr(:,i);
%             [PYLED{a},OriFitsYLED{a}] = FitDoubleVonMises(units,fitRatesYLED,3);% FitDoubleVonMises found in vnl-tools GitHub.
%             
%             OriFitYLED.fits{1,1} = OriFitsYLED;
%             OriFitYLED.P{1,1} = PYLED;
%             OriFitYLED.rates{1,1} = fitRatesYLED;
%             errorbar(units, fitRatesYLED, fitSterrYLED, '.b');
%             hold on
%             plot(units, OriFitYLED.fits{a}{a}, 'b');
%         end
%     end
% 
%     if goodcurveNLED > 0
%         set(figure(1),'Visible','on');
%         [XYLED,YYLED] = ginput(2);
%         temp = (YNLED(2) - YNLED(1))/2 + YNLED(1);
%         x=[];
%         x = feval(PowfitYLED,[XNLED(1):XNLED(2)]);
%         TuningData(a,2) = mean(find(x>temp-0.1 & x <temp+0.1)); 
% 
%         %%Area Under the Curve
%         con = feval(Powfit,[units]);
%         conLED = feval(PowfitYLED,[units]);
%         AUC(a,1) = sum(con-min(con)); 
%         AUC(a,2) = sum(conLED-min(conLED)); 
%     else 
%         TuningData(a,2) = 0; 
%     end
%     close figure 1
% 
%     if goodcurveYLED > 0
%         set(figure(1),'Visible','on');
%         [XYLED,YYLED] = ginput(2);
%         temp = (YYLED(2) - YYLED(1))/2 + YYLED(1);
%         x=[];
%         x = feval(PowfitYLED,[XYLED(1):XYLED(2)]);
%         TuningData(a,2) = mean(find(x>temp-0.1 & x <temp+0.1)); 
%     else 
%         TuningData(a,2) = 0; 
%     end
%     close figure 1
% 
%     
% end


%SF
units=[0.010000000000000,0.175555555555556,0.341111111111111,0.506666666666667,0.672222222222222,0.837777777777778,1.003333333333333,1.168888888888889,1.334444444444445,1.500000000000000];
NLED=3;
YLED=0;
for a=1:length(GoodUnits)
  i=GoodUnits(a);
    fitRates=data(NLED).sumSF(:,i)';
    fitSterr=data(NLED).SFSterr(:,i);
    [P{a},SFFits{a}] = FitDifOfGaus(units,fitRates,0,3); % FitDifOfGaus found in vnl-tools GitHub.

SFFit.fits{1,1} = SFFits;
SFFit.P{1,1} = P;
SFFit.rates{1,1} = fitRates;

    figure
    %Plotting a smoothed curve on top of original plot. SM 2/20/2023
    %Upsampling only units and SFFits, NOT original data values. SM
    D = interp(units,2);
    %interp(x,#) --> You can edit the factor (#), and test which ones fit
    %the data best. SM
    E = cell2mat(SFFits); %Making sure SFFits is the correct data type to 
    %be used with 'interp'. SM
    F = interp(E,2);

    errorbar(units, fitRates, fitSterr, '.k');
    hold on
    %plot(units, SFFit.fits{a}{a}, '--k'); %Original curve fit
    plot(D, F, 'k'); %Plotting the smooth curve. SM
    xlabel('Cyles/Deg');
    ylabel('Spikes/s');
    xlim([0.05 max(units)]);   
    set(gca,'XScale','log');
    title(['Spatial Frequency for Unit ', num2str(i)]);
    hold on
    if YLED~=0
         fitRatesYLED=data(YLED).sumSF(:,i)';
    fitSterrYLED=data(YLED).SFSterr(:,i);
    [PYLED{a},SFFitsYLED{a}] = FitDifOfGaus(units,fitRatesYLED,0,3); % FitDifOfGaus found in vnl-tools GitHub.

SFFitYLED.fits{1,1} = SFFitsYLED;
SFFitYLED.P{1,1} = PYLED;
SFFitYLED.rates{1,1} = fitRatesYLED;

    E2 = cell2mat(SFFitsYLED);
    F2 = interp(E2, 2);

errorbar(units, fitRatesYLED, fitSterrYLED, '.b');
    hold on
    %plot(units, SFFitYLED.fits{a}{a}, 'b');
    plot(D,F2, 'b');
    end

    name = 'Good Curves?';  %input GUI allows user to specify if tuning metrics are worth calculating.
    prompt = {'Good Curve No LED? No = 0, Yes = 1','Good Curve w/ LED? No = 0, Yes = 1'};
    numlines = 1;
    defaultparams = {'0','0'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    goodcurveNLED = (str2double(params{1}));
    goodcurveYLED = (str2double(params{2}));

    if goodcurveNLED > 0
        set(figure(1),'Visible','on'); %Calls figure 2
        [XYLED,YYLED] = ginput(1);
        TuningData(a,3) = XYLED;
        MaxEvoked(1,1) = YYLED;
    else 
        TuningData(a,3) = 0;
        MaxEvoked(1,1) = 0;
    end

    %%Area Under the Curve
    AUC(a,1) = sum(F-min(F)); 
    AUC(a,2) = sum(F2-min(F2)); 
    

    spontS(:,1) = data(NLED).spontSF(:,i);
    spontS(:,2) = data(YLED).spontSF(:,i);
    spont = cat(1,spont,spontS);
   

    if goodcurveYLED > 0
        set(figure(1),'Visible','on');
        [XYLED,YYLED] = ginput(1);
        TuningData(a,4) = XYLED;
        MaxEvoked(1,2) = YYLED;
    else 
        TuningData(a,4) = 0; 
        MaxEvoked(1,2) = 0;
    end 
    close figure 1

end


%TF
units=[1.0000,1.4678,2.1544,3.1623,4.6416,6.8129,10.0000,14.6780,21.5443,31.6228];
NLED=7;
YLED=8;
for a=1:length(GoodUnits)
  i=GoodUnits(a);
    fitRates=data(NLED).sumTF(:,i)';
    fitSterr=data(NLED).TFSterr(:,i);
    [P{a},TFFits{a}] = FitDifOfGaus(units,fitRates,0,3); % FitDifOfGaus found in vnl-tools GitHub.

TFFit.fits{1,1} = TFFits;
TFFit.P{1,1} = P;
TFFit.rates{1,1} = fitRates;

    figure
    A = interp(units,3);
    B = cell2mat(TFFits);
    C = interp(B,3);

    errorbar(units, fitRates, fitSterr, '.k');
    hold on
%     plot(units, TFFit.fits{a}{a}, 'k');
    plot(A, C, 'k')

    xlabel('Hz');
    ylabel('Spikes/s');
    xlim([0.05 max(units)+2]);
    set(gca,'XScale','log');
    title(['Temporal Frequency for Unit ', num2str(i)]);
    hold on
    if YLED~=0
        fitRatesYLED=data(YLED).sumTF(:,i)';
        fitSterrYLED=data(YLED).TFSterr(:,i);
        [PYLED{a},TFFitsYLED{a}] = FitDifOfGaus(units,fitRatesYLED,0,3); % FitDifOfGaus found in vnl-tools GitHub.
        
        TFFitYLED.fits{1,1} = TFFitsYLED;
        TFFitYLED.P{1,1} = PYLED;
        TFFitYLED.rates{1,1} = fitRatesYLED;

        B2 = cell2mat(TFFitsYLED);
        C2 = interp(B2, 3);

        errorbar(units, fitRatesYLED, fitSterrYLED, '.b');
        hold on
%         plot(units, TFFitYLED.fits{a}{a}, 'b');
        plot(A, C2, 'b')
    end


    name = 'Good Curves?';  %input GUI allows user to specify if tuning metrics are worth calculating.
    prompt = {'Good Curve No LED? No = 0, Yes = 1','Good Curve w/ LED? No = 0, Yes = 1'};
    numlines = 1;
    defaultparams = {'0','0'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    goodcurveNLED = (str2double(params{1}));
    goodcurveYLED = (str2double(params{2}));

    if goodcurveNLED > 0
        set(figure(1),'Visible','on'); %calls figure 3.
        [XNLED,YNLED] = ginput(2);
        TuningData(a,5) = XNLED(1);
        TuningData(a,11)= (XNLED(2)- XNLED(1))/2 + XNLED(1); %T50NLED, updated 4/8/23 SM
        MaxEvoked(2,1) = YNLED(1);
         
    else
        TuningData(a,5) = 0;
        TuningData(a,11) = 0;
        MaxEvoked(2,1) = 0;
    end
    if goodcurveYLED > 0
        set(figure(1),'Visible','on');
        [XYLED,YYLED] = ginput(2);
        TuningData(a,6) = XYLED(1);
        TuningData(a,12)= (XYLED(2)- XYLED(1))/2 + XYLED(1); %T50YLED
        MaxEvoked(2,2) = YYLED(1);
    else 
        TuningData(a,6) = 0; 
        TuningData(a,12) = 0;
        MaxEvoked(2,2) = 0;
    end
%%Area Under the Curve
    AUC(a,3) = sum(C-min(C)); 
    AUC(a,4) = sum(C2-min(C2)); 
        
    close figure 1

    spontT(:,1) = data(NLED).spontTF(:,i);
    spontT(:,2) = data(YLED).spontTF(:,i);
    spont = cat(1,spont,spontT);
end

%Size %%Updated 05/22/2023 SM
units=[0.316227766016838,0.476187266300854,0.717060097040961,1.079775162327710,1.625964693881482,2.448436746822227,3.686945064519577,5.551935914386210,8.360306936514643,12.589254117941675];
%File # in data structure. If no LED file, put '0' for YLED and only use NLED.


NLED=0; %%Change depending on what the good size file for the units
NLED=17; %%Change depending on what the good size file for the units
NLED=15; %%Change depending on what the good size file for the units

%are. SM

YLED=0;
YLED=18;
YLED=16;

for a=1:length(GoodUnits)
    i=GoodUnits(a);
    fitRates=data(NLED).sumSize(:,i)';
%     fitSterr=data(NLED).sizeSterr(:,i);
    [P{a},RFSizeFits{a}] = FitDifOfGaus(units,fitRates,1,1); % FitRatOfGausInt found in vnl-tools GitHub.
    
    figure
    K = interp(units,1);
    L = cell2mat(RFSizeFits);
    M = interp(L,1);

%     errorbar(units, fitRates, fitSterr, '.k')
    hold on
%     plot(units, RFSizeFits{a}, 'k')
%     hold on
    plot(K, M, 'k');
    hold on
    xlabel('Deg')
    ylabel('Spikes/sec')
    title(['Size Fit for Unit ', num2str(i)])
    xlim([.05 max(units)+2])
    set(gca,'XScale','log');
    hold on
    if YLED~=0 %won't plot YLED curve if no LED file
        i=GoodUnits(a);
        fitRatesYLED=data(YLED).sumSize(:,i)';
        fitSterrYLED=data(YLED).sizeSterr(:,i);
        [PYLED{a},RFSizeFitsYLED{a}] = FitDifOfGaus(units,fitRatesYLED,1,1); % FitRatOfGausInt found in vnl-tools GitHub.
        
    L2 = cell2mat(RFSizeFitsYLED);
    M2 = interp(L2,1);

        errorbar(units, fitRatesYLED, fitSterrYLED, '.b')
        hold on
%         plot(units, RFSizeFitsYLED{a}, 'b') %%Original Fit
        hold on
        plot(K, M2, 'b');
    end

    name = 'Good Curves?';  %input GUI allows user to decide if tuning metrics are worth calculating, and if there is a CRF present
    prompt = {'Good Curve NLED? No = 0, Yes = 1','Good Curve YLED? No = 0, Yes = 1','CRF present No LED? No = 0, Yes = 1','CRF present w/ LED? No = 0, Yes = 1'};
    numlines = 1;
    defaultparams = {'1','1','1','1'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    goodcurveNLED = (str2double(params{1}));
    goodcurveYLED = (str2double(params{2}));
    CRFpresentNLED = (str2double(params{3}));
    CRFpresentYLED = (str2double(params{4}));    
    if goodcurveNLED > 0
        if CRFpresentNLED > 0
                set(figure(1),'Visible','on'); %calls figure 4. 
                [XNLED,YNLED] = ginput(5);
                CRFNLED = XNLED(3); %Preferred size 
                MaxCRFNLED = YNLED(3); %Magnitude
                baselineFR = YNLED(1); %baseline firing rate 
                R = MaxCRFNLED - baselineFR; 
                x = find(K>XNLED(4));
                S = mean(M(x)) - baselineFR;
                SSINLED = (R - S)/(R + S);
                TuningData(a,7) = CRFNLED;
                TuningData(a,8) = SSINLED;
                MaxEvoked(3,1) = YNLED(3);
        else
                set(figure(1),'Visible','on'); %calls figure 4. 
                [XNLED,YNLED] = ginput(1);
                CRFNLED = XNLED(1);
                SSINLED = 0;
                TuningData(a,7)= CRFNLED;
                TuningData(a,8)= SSINLED;
                MaxEvoked(3,1) = 0;
        end
%     else
%         TuningData(a,7) = 0;
%         TuningData(a,8) = 0;

    end
    if goodcurveYLED > 0
        if CRFpresentYLED > 0
                set(figure(1),'Visible','on'); %calls figure 4. 
                [XYLED,YYLED] = ginput(5);
                CRFYLED = XYLED(3); %Preferred size 
                MaxCRFYLED = YYLED(3); %Magnitude
                baselineFR = YYLED(1); %baseline firing rate 
                R2 = MaxCRFYLED - baselineFR; 
                x2 = find(K>XNLED(4));
                S2 = mean(M2(x2)) - baselineFR;
                SSIYLED = (R2 - S2)/(R2 + S2);
                TuningData(a,9) = CRFYLED;
                TuningData(a,10) = SSIYLED;
                MaxEvoked(3,2) = YYLED(3);
        else
                set(figure(1),'Visible','on'); %calls figure 4. 
                [XYLED,YYLED] = ginput(1);
                CRFYLED = XYLED(1);
                SSIYLED = 0;
                TuningData(a,9)= CRFYLED;
                TuningData(a,10)= SSIYLED;
                MaxEvoked(3,2) = 0;
        end
    end
    close figure 1
    
    spontZ(:,1) = data(NLED).spontSize(:,i);
    spontZ(:,2) = data(YLED).spontSize(:,i);
    spont = cat(1,spont,spontZ);
end

SpontData(1,1:2) = mean(spont);
SpontData(1,3:4) = std(spont,0,1)/sqrt(length(spont(:,1))-1);
EvokedData = mean(MaxEvoked);


