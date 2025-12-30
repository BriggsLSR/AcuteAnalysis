function [Kernel,ResponseHist,BinTimes]=MseqProg(RawSpikeTimes,TriggerTimes,SubBinSize, FPT,PreZeroFrames,PostZeroFrames);

RawSpikeTimes = textread('C:\Farran\data\041108\SpikeTimesBCM\H2_mseq2.spt11');
TriggerTimes = textread('C:\Farran\data\041108\SpikeTimesBCM\H2_mseq2.trt11');

% SubBinSize = 1;
% FPT = 4;
% PreZeroFrames = 10;

NumberOfTerms = 32767;
%SubBinMseq
if length(TriggerTimes)==32766
    TriggerTimes=cat(1,0,TriggerTimes);
   
end
Mseqfile='mseq_f537.mat';
load(Mseqfile);
    SubBinedMSeq=(Mseq*2) -1;
if SubBinSize ==1
    SubBinedMSeq=SubBinedMSeq';
else
    size(repmat(SubBinedMSeq,SubBinSize,1));
    SubBinedMSeq(1:SubBinSize,:) =  repmat(SubBinedMSeq,SubBinSize,1);
    SubBinedMSeq=reshape(SubBinedMSeq,32767*SubBinSize,1);
    
end
NewTriggers=[];

for i=1:length(TriggerTimes)-1
    
    temp=TriggerTimes(i):(TriggerTimes(i+1)-TriggerTimes(i))/(SubBinSize):TriggerTimes(i+1);
    NewTriggers=cat(2,NewTriggers,temp(1:end-1));
end
temp =TriggerTimes(end):(.00713*FPT)/SubBinSize:TriggerTimes(end)+(.00713*FPT);
NewTriggers=cat(2,NewTriggers,temp(1:end-1));


TriggerTimes=NewTriggers;


% if SubBinSize > 1
%     SubBinedMSeq = MSeqSub (SubBinSize,FPT);
%     SubBinedMSeq=(SubBinedMSeq*2) -1;
% else
%     Mseqfile='mseq_f537.mat';
%     load(Mseqfile);
%     SubBinedMSeq=(Mseq*2) -1;
% end

j=1;
k=1;
TempSpikeTimes=[];
% while 32767*j <= length(TriggerTimes)
% 
%     for i=1:length(RawSpikeTimes)
% 
%         if RawSpikeTimes(i)> TriggerTimes(32767*j)
%             TempSpikeTimes(k:k+i-2) = RawSpikeTimes(1 : i-1);
%             RawSpikeTimes(1:i-1) =[];
%             if j > 1 
%                TempSpikeTimes(k:k+i-2)= TempSpikeTimes(k:k+i-2) - TriggerTimes((32767*(j-1))+1); 
%               
%             end
% 
% 
%             j=j+1;
%             k=length(TempSpikeTimes)+1;
%             break
%         elseif i ==length(RawSpikeTimes)
%             j=j+1;
%         end
%     end
%     for i=1:length(RawSpikeTimes)
%         if RawSpikeTimes(i)>TriggerTimes(32767*(j-1))+1
%             RawSpikeTimes(1:i-1) =[];
%             
%             break
%         end
%     end
%             
% end
        
if isempty(TempSpikeTimes)==1
    TempSpikeTimes=RawSpikeTimes;
end

TotalTime = .0071394*(FPT)*32767;
BinSize = .0071394*(FPT)/SubBinSize;

%[ResponseHist,BinTimes]=histc(RawSpikeTimes,0:BinSize:(TotalTime-.0071394));
[ResponseHist,BinTimes]=histc(RawSpikeTimes,TriggerTimes);
ResponseHist = ResponseHist';


FullKer = 0;
TotalNumberofFrames = PreZeroFrames+16;
% StimMatrix=meshgrid(ResponseHist,zeros(1,TotalNumberofFrames+1))'; % creates n copies of Response Hist (i.e., StimMatrix is a 32767 X n matrix)
%                                                         % n = PreZeroFrames+17;
% StimMatrix=reshape(StimMatrix,length(ResponseHist)*(TotalNumberofFrames+1),1); %StimMatrix is now a long 1D vector 
% StimMatrix=StimMatrix(1:(length(ResponseHist)+1)*TotalNumberofFrames); %Now the StimMatrix is a (32768*TotalNumberofFrames) X 1 vector
% StimMatrix=reshape(StimMatrix,length(ResponseHist)+1,TotalNumberofFrames);   %Now the StimMatrix is a 32768 X TotalNumberofFrames matrix
% StimMatrix(length(ResponseHist)+1,:)=[]; %Now the StimMatrix is a 32767 X TotalNumberofFrames matrix
Kernel=[];
TempMseq = SubBinedMSeq;
for x=[1 16:-1:2]
    x;
    for y=[1 16:-1:2]
            %Kernel(x,y,:) = xcorr(ResponseHist,TempMseq,9);
            temp_response = cat(2,ResponseHist(end-(PreZeroFrames):end),ResponseHist(1:end-(PreZeroFrames+1)));
            for z= 1:PostZeroFrames+PreZeroFrames+1
                
                Kernel(x,y,z) = sum(temp_response'.*TempMseq);
                
                temp_response = cat(2,temp_response(2:end),temp_response(1));
            end
            temp_response=[];
%             ShiftTerm=TempMseq(32640:32767); 
%             TempMseq(32640:32767)=[];
             ShiftTerm=TempMseq(SubBinSize*32640-(SubBinSize-1):end); 
             TempMseq(SubBinSize*32640-(SubBinSize-1):end)=[];
            TempMseq=[ShiftTerm' TempMseq']'; 
 
    end 
end

Kernel = Kernel - mean(mean(mean(Kernel)));


%plot now
    
SmoothFactor = 2;
FigureNumber = 1;

Frames = size(Kernel,3);
%close all
figure(FigureNumber);
load('rfcolor.mat');
Image.Kernel= Kernel;
x=Kernel;
x =scaleimagetocolor(Kernel);
%x(1,1,:)=ones*max(max(max(x)));
%x(1,2,:)=ones*min(min(min(x)));
for index=1:Frames
    subplot(ceil(sqrt(Frames)),ceil(sqrt(Frames)),index);
    mat = x(:,:,index);
    mat = interp2(mat,SmoothFactor);
    image(mat);

    colormap(clay_color);
    %colormap gray
    axis('square');
    axis off;
   grid on
   set(gca,'GridLineStyle','--')



    title(['Frame ',num2str(index)]);       
end

Handle = gcf;



function [CycleEndTimes,TempMSeq] = MSeqCorrelateTrigger(TriggerTimes,SubBinedMSeq);

CurrentTrigger = 0;
CycleNumber=1;
Lim = 0;
while CurrentTrigger+32767<= length(TriggerTimes)
    TempMSeq(Lim+1 : Lim+32767) = SubBinedMSeq;
    Lim = length(TempMSeq);
    TempMSeq(Lim+1) = 0;
    Lim=Lim+1;
    CurrentTrigger = 32767*CycleNumber;
    CycleEndTimes(CycleNumber) = TriggerTimes(CurrentTrigger);
    
    CycleNumber = CycleNumber+1;
end

function [TempSpikeTimes] =  ResetSpikeTimes(RawSpikeTimes, TriggerTimes);

j=1;
k=1;
TempSpikeTimes=[];
while 32767*j <= length(TriggerTimes)

    for i=1:length(RawSpikeTimes)

        if RawSpikeTimes(i)> TriggerTimes(32767*j)
            TempSpikeTimes(k:k+i-2) = RawSpikeTimes(1 : i-1);
            RawSpikeTimes(1:i-1) =[];
            if j > 1 
               TempSpikeTimes(k:k+i-2)= TempSpikeTimes(k:k+i-2) - TriggerTimes((32767*(j-1))+1); 
              
            end


            j=j+1;
            k=length(TempSpikeTimes)+1;
            break
        elseif i ==length(RawSpikeTimes)
            j=j+1;
        end
    end
    for i=1:length(RawSpikeTimes)
        if RawSpikeTimes(i)>TriggerTimes(32767*(j-1))+1
            RawSpikeTimes(1:i-1) =[];
            
            break
        end
    end
            
end
        
if isempty(TempSpikeTimes)==1
    TempSpikeTimes=RawSpikeTimes;
end
    
