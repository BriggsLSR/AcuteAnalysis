 %% FLASH DATA (calculating Jitter/spike timing precision)
clear all
[datafile, path] = uigetfile('Z:\Data\Ferret corticogeniculate opto\', ...
    'Select data structure file');
if isequal(datafile,0)
    error('No file selected.');
end
load(fullfile(path, datafile));

name1 = 'Unit info'; 
prompt1 = {'NPX(1) or PL2(2)','struct #s','unit','AorBorC'};
defaultparams1 = {'1','1','1','1'}; %{'1','[1 2 3 4]','1','1'};
numlines = 1;
params1 = inputdlg(prompt1,name1,numlines,defaultparams1);
NPXorPL2 = str2num(params1{1});
r = str2num(params1{2}); 
unit = str2num(params1{3});
AorB = str2num(params1{4});

if NPXorPL2 == 1
    data = npxFlashData;
end

%cheat for if this is flash versus T/S file
if length(data(1).gratcyclets) > 200
    dur = 150;
else
    dur = 450;
end
spktmwin = 9;
combos = dec2bin(0:800,1) - '0';
nix = find(sum(combos,2) > 3);
combos(nix,:) = [];
singles = find(sum(combos,2) == 1);

for i = 1:length(r)
    gratts=[]; psth = []; trialspx = []; timevec = []; rastmat=[]; jit=[]; spkwin=[]; spkdist=[];
    gratts = data(r(i)).gratcyclets;
    if NPXorPL2 == 1
        spikes = data(r(i)).spiketimes{1,unit};
        spikes = spikes / 1000;
        [psth trialspx] = mpsth(spikes,gratts,'pre',0,'post',400,'chart',2);
    elseif NPXorPL2 == 2
    switch AorB
        case 1
            [psth trialspx] = mpsth(data(r(i)).unitAts(:,unit),gratts,'pre',0,'post',400,'chart',2);
        case 2
            [psth trialspx] = mpsth(data(r(i)).unitBts(:,unit),gratts,'pre',0,'post',400,'chart',2);
        case 3
            [psth trialspx] = mpsth(data(r(i)).unitCts(:,unit),gratts,'pre',0,'post',400,'chart',2);
    end
    end
    [rastmat timevec] = mraster(trialspx,0,100); 

        pause 
        name = 'Pick peak bin LED';
        prompt = {'peak bin (msec)','window (msec)','sust.add'}; % x of the peak, window of jitter is +/-
        defaultparams = {'[71]','1','10'};
        params = inputdlg(prompt,name,numlines,defaultparams);
        pkbin = str2num(params{1});
        jitwin = str2num(params{2});
        sustadd = str2num(params{3});

    Output(i,1) = pkbin;
    Output(i,2) = jitwin;
    Output(i,3) = sustadd;
    Output(i,4) = psth(pkbin,2) / length(gratts); %reliability = probability of spike in bin across trials   
    jit = psth(pkbin-jitwin:pkbin+jitwin,2);
    ft = fit((pkbin-jitwin:pkbin+jitwin)',jit,'gauss1');
    Output(i,5) = ft.c1*2; %jitter as STD of distribution of spikes around peak bin
    [a,b] = max(psth(pkbin:pkbin+10,2));
    pkbin2 = pkbin + b - 2;
    spkwin = rastmat(:,pkbin2:pkbin2+spktmwin);
    for y = 1:length(spkwin(:,1))
        for x = 1:length(combos(:,1))
        spkdist(y,x) = isequal(spkwin(y,:),combos(x,:));
        end
    end
    sumprob(i,:) = sum(spkdist,1);
end

pkbin = round(ft.b1);  
jitwin2 = round(ft.c1/2);
Onset = sum(psth(pkbin-jitwin2:pkbin+jitwin2,2))/(jitwin2*2);
Sust = sum(psth(pkbin+jitwin2*2:pkbin+jitwin2*2+sustadd,2)) / sustadd;
Output(:,6) = Onset/Sust;

% clear ... before moving to next section