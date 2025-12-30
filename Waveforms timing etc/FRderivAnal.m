%analyze the rate of change of firing rate over session for gratings

name1 = 'Enter Number of cells to analyze';
prompt1 = {'Number of cells'};
numlines = 1;
defaultparams1 = {'1'};
params1 = inputdlg(prompt1,name1,numlines,defaultparams1);
numRep = str2double(params1{1});
step = 0.4;

for i = 1:numRep
[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

name = 'Enter infor for cell to analyze';
prompt = {'matlab num','AorB (1 or 2)','filew/LED','filew/0LED'};
defaultparams = {'3','1','8','7'};
params = inputdlg(prompt,name,numlines,defaultparams);
unit = str2double(params{1});
AorB = str2double(params{2});
r1 = str2double(params{3});
r2 = str2double(params{4});

if AorB == 1
    spikes1 = data(r1).unitAts(:,unit);
    spikes2 = data(r2).unitAts(:,unit);
elseif AorB == 2
    spikes1 = data(r1).unitBts(:,unit);
    spikes2 = data(r2).unitAts(:,unit);
end

if length(data(r1).gratcyclets) < 2
    start1 = data(r1).gratcyclets - 327.5962;
    win1 = (start1:2:data(r1).gratcyclets);
else win1 = (data(r1).gratcyclets(1):2:data(r1).gratcyclets(end));
end
if length(data(r2).gratcyclets) < 2
    start2 = data(r2).gratcyclets - 327.5962;
    win2 = (start2:2:data(r2).gratcyclets);
else win2 = (data(r2).gratcyclets(1):2:data(r2).gratcyclets(end));
end
    
for x = 1:(length(win1)-1)
    a = [];
    a = find(spikes1 > win1(x) & spikes1 < win1(x+1));
    if isempty(a) == 1
        sc1(x) = 0;
    else sc1(x) = length(a);
    end
end

for x = 1:(length(win2)-1)
    a = [];
    a = find(spikes2 > win2(x) & spikes2 < win2(x+1));
    if isempty(a) == 1
        sc2(x) = 0;
    else sc2(x) = length(a);
    end
end

sc1 = smooth(sc1,3);
sc2 = smooth(sc2,3);

dervwithLED(i,1:(length(win1)-2)) = diff(sc1)/step;
dervnoLED(i,1:(length(win2)-2)) = diff(sc2)/step;

clear spikes1 spikes2 AorB r1 r2 data channels filelist GoodUnits unit win1 win2 sc1 sc2
end