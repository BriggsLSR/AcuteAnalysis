function [FinalKernel,NewKernel] = GetSubUnit(Kernel,PeakFrameOn,PeakFrameOff);
NewKernel.Raw = Kernel;
NewKernel.On=zeros(size(Kernel,1),size(Kernel,2));
NewKernel.Off=zeros(size(Kernel,1),size(Kernel,2));

noise =std(reshape(NewKernel.Raw (:,:,1:9),16*16*9,1))*2;
OnPix=find(NewKernel.Raw (:,:,PeakFrameOn)>noise);
OffPix=find(NewKernel.Raw (:,:,PeakFrameOff)<-noise);

NewKernel.On(OnPix)=ones;
NewKernel.Off(OffPix)=-1*ones;
figure(1),subplot(1,3,1),imagesc(NewKernel.Raw(:,:,PeakFrameOn)),colormap gray, axis square
figure(1),subplot(1,3,2),imagesc(NewKernel.On),colormap gray, axis square
figure(1),subplot(1,3,3),imagesc(NewKernel.Off),colormap gray, axis square

[NewKernel.OnMaxVal,NewKernel.OnMaxID] = max(reshape(NewKernel.Raw(:,:,PeakFrameOn),16*16,1));
[NewKernel.OffMaxVal,NewKernel.OffMaxID] = min(reshape(NewKernel.Raw(:,:,PeakFrameOff),16*16,1));

CurrentListOn = NewKernel.OnMaxID;
NewListOn = findadjacent(NewKernel.OnMaxID, OnPix);
NewKernel.CurrentListOn = FindLoops(NewListOn,CurrentListOn,OnPix);

CurrentListOff = NewKernel.OffMaxID;
NewListOff = findadjacent(NewKernel.OffMaxID, OffPix);
NewKernel.CurrentListOff = FindLoops(NewListOff,CurrentListOff,OffPix);

FinalKernel.On=zeros(size(Kernel,1),size(Kernel,2));
FinalKernel.Off=zeros(size(Kernel,1),size(Kernel,2));
FinalKernel.On(NewKernel.CurrentListOn)=ones;
FinalKernel.On = FinalKernel.On.*NewKernel.Raw(:,:,PeakFrameOn);
FinalKernel.Off(NewKernel.CurrentListOff)=-1*ones;
FinalKernel.Off = FinalKernel.Off.*NewKernel.Raw(:,:,PeakFrameOff);
figure(2),subplot(1,2,1),imagesc(FinalKernel.On),colormap gray, axis square
figure(2),subplot(1,2,2),imagesc(FinalKernel.Off),colormap gray, axis square


function NewID = findadjacent(ID, CurrentList);
adjacents = [-1 1 -17 -16 -15 17 16 15];
c=0;
for i = 1:8
    if isempty(find(CurrentList==ID+adjacents(i)))==0
        c=c+1;
        NewID(c) = CurrentList(find(CurrentList==ID+adjacents(i)));
    end
end



function CurrentList = FindLoops(NewList,CurrentList,Pix)
temp_list=[];
while isempty(NewList)==0
    for i = 1:length(NewList)
        if isempty(find(NewList(i)==CurrentList))==1;
            temp_list=cat(2,temp_list,findadjacent(NewList(i),Pix));
        end
    end
    CurrentList = cat(2, CurrentList, NewList);
    c=0;
    NewList=[];
    for i=1:length(temp_list)
        if isempty(find(temp_list(i)==CurrentList))==1
            c=c+1;
            NewList(c)=temp_list(i);
        end
    end
    
    i=0;
    j=1;
    if length(NewList>1)
        while i==0
            NewList(j+find(NewList(j)==NewList(j+1:end)))=[];
            j=j+1;
            if j>=length(NewList)
                i=1;
            end
        end
    end
end
  
  

  