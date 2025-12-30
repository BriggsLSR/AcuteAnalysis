function [LEDFR, normLEDFR, Unit] = LEDpulsecftool2(UnitNumber,TrialNumber,data)
iter = 0;
XLED = [1,1.35935639087853,1.84784979742229,2.51188643150958,3.41454887383360,4.64158883361278,6.30957344480193,8.57695898590894,11.6591440117983,15.8489319246111];
for k = 1:length(UnitNumber)
    iter = iter+1;
    Unit(iter)={['V1' num2str(TrialNumber(k)) 'unit' num2str(UnitNumber(k)) 'a']};
    LEDFR(:,iter) = data(TrialNumber(k)).FRA(1:10,UnitNumber(k));
    normLEDFR(:,iter) = LEDFR(:,k)/(data(TrialNumber(k)).startSpontA(:,UnitNumber(k)));
    cftool(data(TrialNumber(k)).units,normLEDFR(:,iter))
    pause
    fit1 = fittedmodel(XLED(1):1:XLED(end));
    max(fit1)
    LEDmaxsumFR(k,1)=max(fit1);
    sum(fit1)
    LEDmaxsumFR(k,2)=sum(fit1);
    
    clear fit1 
    
    if isempty(data(TrialNumber(k)).FRB)==0
        if sum(data(TrialNumber(k)).FRB(1:10,UnitNumber(k))) > 0
            iter = iter+1;
            Unit(iter)={['V1' num2str(TrialNumber(k)) 'unit' num2str(UnitNumber(k)) 'b']};
            LEDFR(:,iter) = data(TrialNumber(k)).FRB(1:10,UnitNumber(k));
            normLEDFR(:,iter) = LEDFR(:,k)/data(TrialNumber(k)).startSpontB(:,UnitNumber(k));
            cftool(data(TrialNumber(k)).units,normLEDFR(:,iter))
            fit1 = fittedmodel(XLED(1):1:XLED(end));
            fit2 = fittedmodel1(XLED(1):1:XLED(end));
            max(fit1)
            LEDmaxsumFR(k,1)=max(fit1);
            sum(fit1)
            LEDmaxsumFR(k,2)=sum(fit1);
            clear fit1 fittedmodel 
        end
    end
    
    
end

end
