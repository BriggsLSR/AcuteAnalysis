function SpikeData = AnalyzeSpikeTimes(SpikeTimes,TriggerTimes,IndependentVariable,TF);
%SpikeData = AnalyzeSpikeTimes(SpikeTimes,TriggerTimes,IndependentVariable,TF);
% Input : SpikeTimes - An array of raw spike times extracted from txt file.
%         TriggerTimes - An array of trigger times extracted from txt file
%         IndependentVariable - An array denoting the value of the IV for each stimulus presentation
%         TF - An array denoting the TF for each stimulus presentation
% OutPut: SpikeData - A structure containing firing rate information.  
% This script is called by LoadExperimentData.m

s=0;
b=0;
NumBins=32;

FullSignalSpikeTimes=[];
BlankSignalSpikeTimes=[];
[IVList,junk2,IVID]=unique(IndependentVariable);  % identify the independent variable id for each stimulus presentation
SpikeData.IndependentVariable=IndependentVariable;
SpikeData.RawSpikeTimes=SpikeTimes;
SpikeData.TriggerTimes=TriggerTimes;
%SpikeHist=histc(SpikeData.RawSpikeTimes,0:.001:max(SpikeData.RawSpikeTimes));
%SpikeData.AutoCorr=xcorr(SpikeHist,40);
%SpikeData.AutoCorr(41)=0;
%Seperate spike times into apporpriate stimulus presentations.
for i=1:length(TriggerTimes)-1
    if mod(i,2)==1
        s=s+1;
        temp=find(SpikeTimes>=TriggerTimes(i) & SpikeTimes<TriggerTimes(i+1));
        if isempty(temp)==0
            % reset spike times relative to onset trigger
            SpikeData.SignalSpikeTimes(s,1:length(temp))=[SpikeTimes(temp)-TriggerTimes(i)]';  
  
            SpikeData.SignalSpikeCount(s)=length(temp);
   
            SignalDuration=TriggerTimes(i+1)-TriggerTimes(i);
        else
            SpikeData.SignalSpikeTimes(s,1)=0;
            SpikeData.SignalSpikeCount(s)=0;
        end
        SpikeData.SignalVariableID(s)=IVID(s);
        SpikeData.SignalTriggers(s,1:2)=TriggerTimes(i:i+1);
    else
        % for odd # onset triggers, find blank spike information
        b=b+1;
        temp=find(SpikeTimes>TriggerTimes(i)+.5 & SpikeTimes<TriggerTimes(i+1));
        if isempty(temp)==0
         %   SpikeData.BlankSpikeTimes(b,1:length(temp))=[SpikeTimes(temp)-TriggerTimes(i)]';
            SpikeData.BlankSpikeCount(b)=length(temp);
            SpikeData.BlankFiringRate(b)=length(temp)/(TriggerTimes(i+1) -TriggerTimes(i)+.5);
        else
        %    SpikeData.BlankSpikeTimes(b,1)=0;
            SpikeData.BlankSpikeCount(b)=0;
            SpikeData.BlankFiringRate(b)=0;
        end
    end
end

if length(TF)==1
    
    TF=ones(1,length(SpikeData.SignalVariableID))*TF;
end
%group stimulus presentations by independent variable id.
for i=min(SpikeData.SignalVariableID):max(SpikeData.SignalVariableID)
    temp =find(SpikeData.SignalVariableID==i);
    CurrentTF=TF(temp(1));
    SpikeData.IndependentVariable2(i) = IndependentVariable(temp(1));
    temp=SpikeData.SignalSpikeTimes(temp,:);
    SpikeData.SignalSpikeTimes2(i,1:size(temp,1),1:size(temp,2))=temp;
    AllSpikes=[];
    TotalSignalDuration=0;
    for j=1:size(SpikeData.SignalSpikeTimes2,2)
        CurrentRepeat=squeeze(SpikeData.SignalSpikeTimes2(i,j,:));
        CurrentRepeat=CurrentRepeat(find(CurrentRepeat~=0));
        CurrentRepeat=sort(mod(CurrentRepeat,1/CurrentTF));  % reset spike times relative to stimulus cycle
        if isempty(CurrentRepeat)==1
            CurrentRepeat=zeros(10,1);
        end
        p=1/CurrentTF;
        SpikeHist=histc(CurrentRepeat,0:p/NumBins:p)/SignalDuration;
        tempFFT =fft(SpikeHist);
        SpikeData.averA(i,j)= abs(tempFFT(1));
        SpikeData.F1A(i,j) = 2*abs(tempFFT(2));
        SpikeData.F2A(i,j)= 2*abs(tempFFT(3));
        AllSpikes=cat(1,AllSpikes,CurrentRepeat);
        TotalSignalDuration=TotalSignalDuration+SignalDuration;
    end
    AllSpikes=sort(AllSpikes);
    SpikeData.SignalSpikeTimes3(i,1:length(AllSpikes))=AllSpikes;
    p=1/CurrentTF;
    SpikeHist=histc(AllSpikes,0:p/NumBins:p)/TotalSignalDuration;
    tempFFT =fft(SpikeHist);
    SpikeData.aver(i)= abs(tempFFT(1));
    SpikeData.F1(i) = 2*abs(tempFFT(2));
    SpikeData.F2(i)= 2*abs(tempFFT(3));
end

    