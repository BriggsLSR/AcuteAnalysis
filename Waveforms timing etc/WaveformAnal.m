%Before you run this, type AAA = []; Allwvfms = []; in to workspace; in between runs,
%clear everything except AAA.

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

name = 'Enter sessions and units';
prompt = {'Recording Session','Unit','A=1,B=2'};
numlines = 1;
defaultparams = {'[1 1]','[2 6]','[1 1]'};
params = inputdlg(prompt,name,numlines,defaultparams);
r = str2num(params{1});
unit = str2num(params{2});
AorB = str2num(params{3});

for i = 1:length(r)
    if AorB(i) == 1
        wvfm = data(r(i)).mnwaveformAs(unit(i),:);
    elseif AorB(i) == 2
        wvfm = data(r(i)).mnwaveformBs(unit(i),:);
    end
    tempwvfms(i,:) = wvfm;
    plot(wvfm)
    hold on
    
    [a,b] = min(wvfm);
    [c,d] = max(wvfm);
    AAtemp(i,1) = abs(d-b);
    AAtemp(i,2) = abs(a) + abs(c);
end

AAA = cat(1, AAA, AAtemp);
Allwvfms = cat(1,Allwvfms, tempwvfms);

clear r unit name prompt numlines defaultparams params AorB i wvfm tempwvfms a b c d AAtemp data channels filelist datafile path 