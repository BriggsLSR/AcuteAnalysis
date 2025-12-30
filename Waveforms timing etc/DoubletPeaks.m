%%for calculating distance between peaks 

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\'); %opens the directory to allow the user to select a data file
    load(datafile);
    
 name = 'Enter cell number to analyze';  %%This opens an input GUI
prompt = {'Cell #','AorB?'};
numlines = 1;
defaultparams = {'4','1'};
params = inputdlg(prompt,name,numlines,defaultparams);
cell = str2double(params{1});
AorB = str2double(params{2});

allmnwave = []; allwaves = [];
for r = 1:length(data)
    allwavestemp = [];
    if AorB == 1
    allmnwave(r,:) = data(r).mnwaveformAs(cell,:);
    allwavestemp = data(r).waveA(cell).wave;
    elseif AorB == 2
        allmnwave(r,:) = data(r).mnwaveformBs(cell,:);
        allwavestemp = data(r).waveB(cell).wave;
    end
    allwaves = cat(1,allwaves,allwavestemp);
end
peakpoint=[];
for i = 1:length(allwaves)
    numpeaks=1;
    for j=7:(length(allwaves(i,:))-1) %%find a way to change range so it excludes dips at beginning/end of wf 
        if allwaves(i,j)< allwaves(i,j-1)& allwaves(i,j)<= allwaves(i,j+1)& allwaves(i,j)<-.03
           peakpoint(i,numpeaks)=j;
           numpeaks=numpeaks+1;
           
        end
    end
end
peakpointdouble=[]; %%want to get only doublet wfs
t=1;
r=1;
for k = 1:length(peakpoint)
    if peakpoint(k,2)~=0
        peakpointdouble(t,1)= peakpoint(k,1);
        peakpointdouble(t,2)=peakpoint(k,2);
        t=t+1;
        double(k)=1;
    else
       double(k)=0;
    end
    
end
%plot doublets based on peak number 
b = find(double == 0);
c1 = find(double == 1);
meandouble = mean(allwaves(c1,:),1);
meannondouble = mean(allwaves(b,:),1);
stddouble = std(allwaves(c1,:),0,1);
stdnondouble = std(allwaves(b,:),0,1);

figure 
plot(meandouble,'k')
hold on
plot(meandouble+stddouble,'--k')
hold on
plot(meandouble-stddouble,'--k')
hold on
plot(meannondouble,'r')
hold on
plot(meannondouble+stdnondouble,'--r')
hold on
plot(meannondouble-stdnondouble,'--r')
difference=[];
for m=1:length(peakpointdouble)
    difference(m)=peakpointdouble(m,2)-peakpointdouble(m,1);
    difference=difference';
end


%%Doublets by width
a=[]; b=[]; c=[];
mnwv = mean(allmnwave,1);
cross = ((max(mnwv) - abs(min(mnwv)))/2);
for s = 1:length(allwaves(:,1))
    a = find(allwaves(s,:) > cross);
    if length(a) > 32
        dub(s) = 0;
    else dub(s) = 1;
    end
end
b = find(dub == 0);
c = find(dub == 1);
percentdub = length(c) / length(dub) * 100;

mndub = mean(allwaves(c,:),1);
mnnondub = mean(allwaves(b,:),1);
stddub = std(allwaves(c,:),0,1);
stdnondub = std(allwaves(b,:),0,1);

figure
plot(mndub,'k')
hold on
plot(mndub+stddub,'--k')
hold on
plot(mndub-stddub,'--k')
hold on
plot(mnnondub,'r')
hold on
plot(mnnondub+stdnondub,'--r')
hold on
plot(mnnondub-stdnondub,'--r')
results(1)=mean(difference);
results(2)=var(difference);
results(3)=std(difference);
results(4)=(length(peakpointdouble)/length(allwaves))*100
disp('mean, variance, std, %two peaks')

hold on
lia = ismember(c,c1);
remove = find(lia == 0);
if length(c) > length(c1)
both = c;
both(remove) = [];
else both = c1;
    both(remove) = [];
end
dubpeaks = allwaves(both,:);
for r = 100:200
    plot(dubpeaks(r,:))
    hold on
end

