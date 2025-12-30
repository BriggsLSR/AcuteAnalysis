name = 'Enter Number of sessions to analyze';
prompt = {'Number of Sessions'};
numlines = 1;
defaultparams = {'1'};
params = inputdlg(prompt,name,numlines,defaultparams);
numRep = str2double(params{1});
PopOriYLED = []; PopOriNLED = []; PopConYLED = []; PopConNLED = []; PopSFYLED = []; PopSFNLED = [];
PopTFYLED = []; PopTFNLED = []; PopSizeYLED=[]; PopSizeNLED=[]; A=[]; B=[]; UnitsCon=[]; UnitsSF=[]; 
UnitsTF=[]; UnitsSize=[];

for i = 1:numRep
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    tempOriY = []; tempOriN = []; tempConY = []; tempConN = []; tempSFY = []; tempSFN = []; tempTFY = []; tempTFN = [];
    UnitsCon=data(1).units;
    UnitsSF=data(5).units;
    UnitsTF=data(7).units;
    %UnitsSize=data(9).units;
    
%     for r = 1:length(GoodUnitsOri)
%         tempOriN(:,r) = OriNLED.sum(:,GoodUnitsOri(r)) - OriYLED.spont(:,GoodUnitsOri(r));
%         maxO = max(tempOriN(:,r));
%         tempOriN(:,r) = tempOriN(:,r) / maxO;
%         tempOriY(:,r) = OriYLED.sum(:,GoodUnitsOri(r)) - OriYLED.spont(:,GoodUnitsOri(r));
%         tempOriY(:,r) = tempOriY(:,r) / maxO;
%     end
%     
%     PopOriYLED = cat(2,PopOriYLED,tempOriY);
%     PopOriNLED = cat(2,PopOriNLED,tempOriN);
    
    for r = 1:length(GoodUnitsCon)
        tempConN(:,r) = ConNLED.sum(:,GoodUnitsCon(r)) - ConYLED.spont(:,GoodUnitsCon(r));
        maxO = max(tempConN(:,r));
        tempConN(:,r) = tempConN(:,r) / maxO;
        tempConY(:,r) = ConYLED.sum(:,GoodUnitsCon(r)) - ConYLED.spont(:,GoodUnitsCon(r));
        tempConY(:,r) = tempConY(:,r) / maxO;
    end
    
    PopConYLED = cat(2,PopConYLED,tempConY);
    PopConNLED = cat(2,PopConNLED,tempConN);
    
    for r = 1:length(GoodUnitsSF)
        tempSFN(:,r) = SFNLED.sum(:,GoodUnitsSF(r)) - SFYLED.spont(:,GoodUnitsSF(r));
        maxO = max(tempSFN(:,r));
        tempSFN(:,r) = tempSFN(:,r) / maxO;
        tempSFY(:,r) = SFYLED.sum(:,GoodUnitsSF(r)) - SFYLED.spont(:,GoodUnitsSF(r));
        tempSFY(:,r) = tempSFY(:,r) / maxO;
    end
    
    PopSFYLED = cat(2,PopSFYLED,tempSFY);
    PopSFNLED = cat(2,PopSFNLED,tempSFN);
    
    for r = 1:length(GoodUnitsTF)
        tempTFN(:,r) = TFNLED.sum(:,GoodUnitsTF(r)) - TFYLED.spont(:,GoodUnitsTF(r));
        maxO = max(tempTFN(:,r));
        tempTFN(:,r) = tempTFN(:,r) / maxO;
        tempTFY(:,r) = TFYLED.sum(:,GoodUnitsTF(r)) - TFYLED.spont(:,GoodUnitsTF(r));
        tempTFY(:,r) = tempTFY(:,r) / maxO;
    end
    
    PopTFYLED = cat(2,PopTFYLED,tempTFY);
    PopTFNLED = cat(2,PopTFNLED,tempTFN);
    
%     for r = 1:length(GoodUnitsSize)
%         tempSizeN(:,r) = sizeNLED.sum(:,GoodUnitsSize(r)) - sizeYLED.spont(:,GoodUnitsSize(r));
%         maxO = max(tempSizeN(:,r));
%         tempSizeN(:,r) = tempSizeN(:,r) / maxO;
%         tempSizeY(:,r) = sizeYLED.sum(:,GoodUnitsSize(r)) - sizeYLED.spont(:,GoodUnitsSize(r));
%         tempSizeY(:,r) = tempSizeY(:,r) / maxO;
%     end
%     
%     PopSizeYLED = cat(2,PopSizeYLED,tempSizeY);
%     PopSizeNLED = cat(2,PopSizeNLED,tempSizeN);
    
    clear channels data filelist units OriYLED OriNLED ConYLED ConNLED SFYLED SFNLED TFYLED TFNLED sizeNLED sizeLED GoodUnitsOri GoodUnitsCon GoodUnitsSF GoodUnitsTF GoodUnitsSize
end

subplot(2,2,1)
plot(mean(PopConYLED,2),'b')
hold on
plot(mean(PopConYLED,2) + std(PopConYLED,0,2), 'b--')
hold on
plot(mean(PopConYLED,2) - std(PopConYLED,0,2), 'b--')
hold on 
plot(mean(PopConNLED,2),'k')
hold on
plot(mean(PopConNLED,2) + std(PopConNLED,0,2), 'k--')
hold on
plot(mean(PopConNLED,2) - std(PopConNLED,0,2), 'k--')
hold on 



subplot(2,2,2)
plot(mean(PopSFYLED,2),'b')
hold on
plot(mean(PopSFYLED,2) + std(PopSFYLED,0,2), 'b--')
hold on
plot(mean(PopSFYLED,2) - std(PopSFYLED,0,2), 'b--')
hold on 
plot(mean(PopSFNLED,2),'k')
hold on
plot(mean(PopSFNLED,2) + std(PopSFNLED,0,2), 'k--')
hold on
plot(mean(PopSFNLED,2) - std(PopSFNLED,0,2), 'k--')
hold on 

subplot(2,2,3)
plot(mean(PopTFYLED,2),'b')
hold on
plot(mean(PopTFYLED,2) + std(PopTFYLED,0,2), 'b--')
hold on
plot(mean(PopTFYLED,2) - std(PopTFNLED,0,2), 'b--')
hold on 
plot(mean(PopTFNLED,2),'k')
hold on
plot(mean(PopTFNLED,2) + std(PopTFYLED,0,2), 'k--')
hold on
plot(mean(PopTFNLED,2) - std(PopTFNLED,0,2), 'k--')
hold on 


subplot(2,2,4)
plot(mean(PopSizeYLED,2),'b')
hold on
plot(mean(PopSizeYLED,2) + std(PopSizeYLED,0,2), 'b--')
hold on
plot(mean(PopSizeYLED,2) - std(PopSizeYLED,0,2), 'b--')
hold on 
plot(mean(PopSizeNLED,2),'k')
hold on
plot(mean(PopSizeNLED,2) + std(PopSizeNLED,0,2), 'k--')
hold on
plot(mean(PopSizeNLED,2) - std(PopSizeNLED,0,2), 'k--')
hold on 

subplot(2,4,1)
A=mean(PopConYLED,2);
B=mean(PopConNLED,2);
errorbar(UnitsCon, mean(PopConYLED,2), std(PopConYLED,0,2), 'b')
hold on
cftool
pause
plot(fittedmodel,'b')
title('Con YLED')
subplot(2,4,2)
errorbar(UnitsCon,mean(PopConNLED,2), std(PopConNLED,0,2), 'k')
hold on
cftool
pause
plot(fittedmodel1, 'k')
title('Con NLED')
clear fittedmodel fittedmodel1 A B 

subplot(2,4,3)
A=mean(PopSFYLED,2);
B=mean(PopSFNLED,2);
errorbar(UnitsSF, mean(PopSFYLED,2), std(PopSFYLED,0,2), 'b')
hold on
cftool
pause
plot(fittedmodel,'b')
title('SF YLED')
subplot(2,4,4)
errorbar(UnitsSF, mean(PopSFNLED,2), std(PopSFNLED,0,2), 'k')
hold on
cftool
pause
plot(fittedmodel1, 'k')
title('SF NLED')
clear fittedmodel fittedmodel1 A B 

subplot(2,4,5)
A=mean(PopTFYLED,2);
B=mean(PopTFNLED,2);
errorbar(UnitsTF, mean(PopTFYLED,2), std(PopTFYLED,0,2), 'b')
hold on
cftool
pause
plot(fittedmodel,'b')
title('TF YLED')
subplot(2,4,6)
errorbar(UnitsTF, mean(PopTFNLED,2), std(PopTFNLED,0,2), 'k')
hold on
cftool
pause
plot(fittedmodel1, 'k')
title('TF NLED')
clear fittedmodel fittedmodel1 A B 

% subplot(2,4,7)
% A=mean(PopSizeYLED,2);
% B=mean(PopSizeNLED,2);
% errorbar(UnitsSize, mean(PopSizeYLED,2), std(PopSizeYLED,0,2), 'b')
% hold on
% cftool
% pause
% plot(fittedmodel,'b')
% title('Size YLED')
% subplot(2,4,8)
% errorbar(UnitsSize, mean(PopSizeNLED,2), std(PopSizeNLED,0,2), 'k')
% hold on
% cftool
% pause
% plot(fittedmodel1, 'k')
% title('Size NLED')
% clear fittedmodel fittedmodel1 A B

 