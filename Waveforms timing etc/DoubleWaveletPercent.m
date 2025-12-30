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
a=[]; b=[]; c=[];
mnwv = mean(allmnwave,1);
cross = ((max(mnwv) - abs(min(mnwv)))/2);
for s = 1:length(allwaves(:,1))
    a = find(allwaves(s,:) > cross);
    if length(a) > 25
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



