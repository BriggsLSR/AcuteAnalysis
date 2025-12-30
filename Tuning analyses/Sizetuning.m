
%This program helps calculate tuning metrics for units in a single session for the acute optogenetic experiment.
%Needs matrix GoodUnits -- JMH

%5/22/18: edited to add Unit readout (line 23) -- JMH

% name = 'Enter Number of sessions to analyze';
% prompt = {'Number of Sessions'};
% numlines = 1;
% defaultparams = {'1'};
% params = inputdlg(prompt,name,numlines,defaultparams);
% numRep = str2double(params{1});
% TuningData = []; %starts with a blank matrix
% 
% 
% for i = 1:numRep
%     [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\')
%     load(datafile);
    
    
    for  k =1 :length(GoodUnits)  %This loop helps streamline the curve fitting process and calculates tuning metrics from user-defined curve fits and populates a matrix called Tuning Data
        % Calculates Contrast Sensitivity (c50)
        Unit = GoodUnits(k)
        
        %Calculates preferred Size
        Xsize = [0.316227766016838,0.476187266300854,0.717060097040961,1.079775162327710,1.625964693881482,2.448436746822227,3.686945064519577,5.551935914386210,8.360306936514643,12.589254117941675];
        cftool(Xsize,sizeNLED.sum(:,GoodUnits(k)))
        cftool(Xsize,sizeYLED.sum(:,GoodUnits(k)))
        pause
        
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
                
                set(figure(1),'Visible','on'); %calls figure 1, which should be NLED data
                [XNLED,YNLED] = ginput(3);
                close figure 1;
                
                fit1 = fittedmodel(0:0.1:XNLED(3));
                CRFNLED = median(find(fit1 > (YNLED(1))-0.01 & fit1 <  (YNLED(1))+0.01))/10; %finds the preferred size of the classical receptive field
                MaxCRFNLED = interp1(fit1,CRFNLED*10); %finds the magnitude of the response to the largest grating
                ECRFNLED = fit1((XNLED(2)*10):1:(XNLED(3)*10));
                
                TuningData(k,11) = CRFNLED;
                TuningData(k,12) = (MaxCRFNLED - median(ECRFNLED))/(MaxCRFNLED + median(ECRFNLED)); %calculates the surround suppression index by dividing the difference between the CRF and ECRF by the sum (ECRF defined as the median of the range specified with the cursor)
            else
                set(figure(1),'Visible','on'); %calls figure 1, which should be NLED data
                [XNLED,YNLED] = ginput(1);
                close figure 1;
                fit1 = fittedmodel(0:0.1:Xsize(end));
                CRFNLED = median(find(fit1 > (YNLED(1))-0.01 & fit1 <  (YNLED(1))+0.01))/10;
                SSINLED = (YNLED(1) - fittedmodel(Xsize(end)))/(YNLED(1) + fittedmodel(Xsize(end)));
                TuningData(k,11)= CRFNLED;
                TuningData(k,12)=SSINLED;
            end
        else
            TuningData(k,11) = 0;
            TuningData(k,12) = 0;
            
        end
        if goodcurveYLED > 0
            if CRFpresentYLED > 0
                
                set(figure(2),'Visible','on'); %calls figure 2, which should be YLED data
                [XYLED,YYLED] = ginput(3);
                close figure 2;
                
                fit2 = fittedmodel1(0:0.1:XYLED(3));
                CRFYLED = median(find(fit2 > (YYLED(1))-0.01 & fit2 <  (YYLED(1))+0.01))/10; %finds the preferred size of the classical receptive field
                MaxCRFYLED = interp1(fit2,CRFYLED*10); %finds the magnitude of the response to the largest grating
                ECRFYLED = fit2((XYLED(2)*10):1:(XYLED(3)*10));
                
                TuningData(k,13) = CRFYLED;
                TuningData(k,14) = (MaxCRFYLED - median(ECRFYLED))/(MaxCRFYLED + median(ECRFYLED)); %calculates the surround suppression index by dividing the difference between the CRF and ECRF by the sum (ECRF defined as the median of the range specified with the cursor)
            else
                set(figure(2),'Visible','on'); %calls figure 2, which should be YLED data
                [XYLED,YYLED] = ginput(1);
                close figure 2;
                fit2 = fittedmodel1(0:0.1:Xsize(end));
                CRFYLED = median(find(fit2 > (YYLED(1))-0.01 & fit2 <  (YYLED(1))+0.01))/10;
                SSIYLED = (YYLED(1) - fittedmodel1(Xsize(end)))/(YYLED(1) + fittedmodel1(Xsize(end)));
                TuningData(k,13)= CRFYLED;
                TuningData(k,14)=SSIYLED;
            end
        else
            TuningData(k,13) = 0;
            TuningData(k,14) = 0;
            
        end
        
        clear fit1 fittedmodel fit2 fittedmodel1
    end
% end