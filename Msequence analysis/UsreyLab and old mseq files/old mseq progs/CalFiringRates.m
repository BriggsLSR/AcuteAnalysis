function SpikeData =CalFiringRates(SpikeData,TrialInfo,Parameters)
SpikeTimes=SpikeData.SpikeTimes;
StimChangeTimes=TrialInfo.StimChangeTimes;
StimOnTimesAll=TrialInfo.KeyBoard(find(TrialInfo.KeyBoard(:,2)==83),1);
StimOffTimesAll=TrialInfo.KeyBoard(find(TrialInfo.KeyBoard(:,2)==115),1);
TF=Parameters.TF;
IV=Parameters.IndependentVariable;
if length(TF)==1
    f=ones(1,length(IV))/TF;
else
    f=1./TF;
end

RC=zeros(1,length(IV));
AdvanceTimes=TrialInfo.KeyBoard(find(TrialInfo.KeyBoard(:,2)==97),1);
StimOffTimes=TrialInfo.KeyBoard(find(TrialInfo.KeyBoard(:,2)==115),1);

for i=1:length(AdvanceTimes)
    r=mod(i,length(IV));
    if r==0
        r=length(IV);
    end
    RC(r)=RC(r)+1;
    
    
    tempS=find(StimOffTimes<AdvanceTimes(i));
    SpikeData.StimOff(i)=StimOffTimes(tempS(end));
    temp=find(StimChangeTimes<SpikeData.StimOff(i));
    SpikeData.StimOn(i)=StimChangeTimes(temp(end));
    
    tempSpikeTimes=SpikeTimes(find(SpikeTimes>=SpikeData.StimOn(i) & SpikeTimes<=SpikeData.StimOff(i)));
    if i>1
        tempSponSpikeTimes=SpikeTimes(find(SpikeTimes>=SpikeData.StimOff(i-1)+.5 & SpikeTimes<=SpikeData.StimOn(i)));
        SpikeData.SponFiringRate(i-1)=length(tempSponSpikeTimes)/(SpikeData.StimOn(i)-(SpikeData.StimOff(i-1)+.5));
    end
    
    if isempty(tempSpikeTimes)==1
        tempSpikeTimes=0;
    end
    
    SpikeData.SpikeCount(i)=length(tempSpikeTimes);
    if length(tempSpikeTimes)==1 & tempSpikeTimes(1)==0
        SpikeData.SpikeCount(i)=0;
    end
    SpikeData.MeanA(r,RC(r))=SpikeData.SpikeCount(i)/(SpikeData.StimOff(i)-SpikeData.StimOn(i));
    tempSpikeTimes=mod(tempSpikeTimes,f(r));
    tempSpikeHist=histc(tempSpikeTimes,0:f(r)/32:f(r));
    tempFFT=fft(tempSpikeHist);
    SpikeData.averA(r,RC(r))=(abs(tempFFT(1)))/(SpikeData.StimOff(i)-SpikeData.StimOn(i));
    SpikeData.F1A(r,RC(r))=(abs(tempFFT(2))*2)/(SpikeData.StimOff(i)-SpikeData.StimOn(i));
    SpikeData.F2A(r,RC(r))=(abs(tempFFT(3)))/(SpikeData.StimOff(i)-SpikeData.StimOn(i));
end

temp=(find(RC>0));
RC=RC(temp);
SpikeData.IndependentVariable2=IV(temp);
%SpikeData,RC
for i=1:length(RC)
    SpikeData.Mean(i)=mean(SpikeData.MeanA(i,1:RC(i)));
    SpikeData.aver(i)=mean(SpikeData.averA(i,1:RC(i)));
    SpikeData.F1(i)=mean(SpikeData.F1A(i,1:RC(i)));
    SpikeData.F2(i)=mean(SpikeData.F2A(i,1:RC(i)));
end
