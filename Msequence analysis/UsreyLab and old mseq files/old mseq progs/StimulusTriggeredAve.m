% function STA=StimulusTriggeredAve(FileName, WS);
FileName = 'FerretFeedforwardCellDirectory.txt';
[SpikeFile,TriggerFile,SpikeFile2,TriggerFile2,Path]=textread(FileName,'%s%s%s%s%s');

WS = 0.001;
temp=0:WS:5;

for i=1:length(SpikeFile)
    SpikeTimes=textread([Path{i} '\' SpikeFile{i}]);
    TriggerTimes=textread([Path{i} '\' TriggerFile{i}]);
    STA=[];
    for j=1:length(TriggerTimes)
        STA(j,1:length(temp))=histc(SpikeTimes,TriggerTimes(j):WS:TriggerTimes(j)+5);
    end
    STA =mean(STA);
    M=mean(STA(400:501));
    figure(i),bar(0:WS:5,STA)
    hold on
    plot(0:WS:5,ones(1,length(temp))*M,'r--')
    hold off
    set(gca,'xlim',[0 1])
    saveas(gca,['C:\Farran\data\matlabFiles\Figures\STAs\FerretCell_' num2str(i) '.fig'])
    saveas(gca,['C:\Farran\data\matlabFiles\Figures\STAs\FerretCell_' num2str(i) '.emf'])
    pause
end
