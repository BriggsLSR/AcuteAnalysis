
    
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    
    name = 'Enter UnitNumber and TrialNumber';
    prompt = {'UnitNumber','TrialNumber','AorB'};
    numlines = 1;
    defaultparams = {'[1 3 5]','[1 2 3]','[1 1 2]'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    UnitNumber = str2num(params{1});
    TrialNumber = str2num(params{2});
    AorB = str2num(params{3});
    
    for k = 1:length(UnitNumber)
        XLED = data(TrialNumber(k)).units;
        switch AorB(k)
            case 1
                fit1 = [];
       Unitcontrol(k)={['V1' num2str(TrialNumber(k)) 'unit' num2str(UnitNumber(k)) 'a']};
       LEDFRcontrol(:,k) = data(TrialNumber(k)).FRA(1:10,UnitNumber(k));
       normLEDFRcontrol(:,k) = LEDFRcontrol(:,k)/data(TrialNumber(k)).startSpontA(UnitNumber(k));
       cftool(XLED,normLEDFRcontrol(:,k))
       pause
       fit1 = fittedmodel(XLED(1):1:XLED(end));
       [LEDmaxsumFRcontrol(k,1),peakLEDfrq(k,1)] = max(fit1);
       fit1(find(fit1 < 0)) = 0;
       LEDmaxsumFRcontrol(k,2) = sum(fit1);
       clear('fittedmodel')
       
       
            case 2
                fit1 = [];
               Unitcontrol(k)={['V1' num2str(TrialNumber(k)) 'unit' num2str(UnitNumber(k)) 'b']};
       LEDFRcontrol(:,k) = data(TrialNumber(k)).FRB(1:10,UnitNumber(k));
       normLEDFRcontrol(:,k) = LEDFRcontrol(:,k)/data(TrialNumber(k)).startSpontB(UnitNumber(k));
       cftool(data(TrialNumber(k)).units,normLEDFRcontrol(:,k)) 
            pause
       fit1 = fittedmodel(XLED(1):1:XLED(end));
       [LEDmaxsumFRcontrol(k,1),peakLEDfrq(k,1)] = max(fit1);
       fit1(find(fit1 < 0)) = 0;
       LEDmaxsumFRcontrol(k,2) = sum(fit1);
       clear('fittedmodel')    
        end
       
       

       
       

  
end
