%% BARS AK and FB Dec 18 2025
[datafile, path] = uigetfile('Z:\Data\Ferret corticogeniculate opto\', ...
    'Select data structure file');
if isequal(datafile,0)
    error('No file selected.');
end
load(fullfile(path, datafile));

S = load(fullfile(path, datafile));
if isfield(S, 'data')
    data = S.data;
else
    data = npxBarsData;
end

binsize = 10;
dur = 0.25;
numlines = 1;
units = [0 -1 90 -90 180 -180 270 -270];
channels = 32;

name1   = 'Unit to plot';
prompt1 = {'Unit #','AorBorC (1=A,2=B,3=C)'};
defaultparams1 = {'2','1'};
params1 = inputdlg(prompt1,name1,1,defaultparams1);
unit   = str2double(params1{1});
AorB   = str2double(params1{2});
switch AorB
    case 2
        unit = unit + length(channels);
    case 3
        unit = unit + 2*length(channels);
end
GoodUnits2 = [unit]; %% Adam edit so this is an input

for i = 1:length(GoodUnits2)
    p = GoodUnits2(i);  % Current unit to analyze
    FRNL=[]; % To store firing rates for non-LED (NL) conditions
    % FRL=[]; % To store firing rates for LED (L) conditions
    for r = 1:length(data)
        spikes=[]; gratts=[]; % Clear variables
        spikes = npxBarsData(r).spiketimes{1,p}; % Spike times for the current unit and all sweeps for one bar presentation
        spikes = spikes / 1000; % Convert spike times to seconds
        gratts = npxBarsData(r).gratcyclets; % Grating cycle times
        
        % Compute PSTH
        [psth{r} trialspx{r}] = mpsth(spikes,gratts,'pre',10,'post',1000,'binsz',binsize,'chart',2);
        %  if rem(r,2) == 0  %  r indexes all trials, alternating between non-LED (odd r) and LED (even r).
        
        % Pause for user input
        pause
        name = 'Pick 3 peak bins';
        prompt = {'peak bin 1 (msec)','peak bin 2 (msec)','peak bin 3 (msec)','window'}; % x of the peak, window of jitter is +/-
        defaultparams = {'190','440','690','40'};
        params = inputdlg(prompt,name,numlines,defaultparams);
        
        % Process the user's input
        pkbin = str2num(params{1}); % Peak bin (user input)
        pkbin2 = str2num(params{2});
        pkbin3 = str2num(params{3});
        win = str2num(params{4}); % Window (user input)
        win = win/binsize; %this adjusts your msec window selection into appropriate index number given binsize
        
        % Define time windows for analysis
        NLspikes = psth{1,r}; % PSTH for current trial
        % NLspikes = psth{1,r-1}; % use this instead if non-LED condition are paired with LED conditions
        % Lspikes = psth{1,r}; % assumes that current trial and all subsequent even trials are LED conditions
        t1 = find(NLspikes(:,1) == pkbin); % Index for first peak bin
        t2 = find(NLspikes(:,1) == pkbin2); % Index for second peak bin
        t3 = find(NLspikes(:,1) == pkbin3); % Index for third peak bin
        %NLspikes(:,1) = [];
        % Lspikes(:,1) = [];
        
        % Compute firing rate for non-LED condition
        FRNL(r) = sum([sum(NLspikes(t1-win:t1+win)) sum(NLspikes(t2-win:t2+win)) sum(NLspikes(t3-win:t3+win))])/(win*binsize*2*3);
        % FRNL(r/2) = sum([sum(NLspikes(t1-win:t1+win)) sum(NLspikes(t2-win:t2+win)) sum(NLspikes(t3-win:t3+win))])/(win*binsize*2*3); % FRNL stored in FRNL(r/2), where r/2 maps: r=1(nLED)→FRNL(1), r=3(nLED)→FRNL(2)
        %  FRL(r/2) = sum([sum(Lspikes(t1-win:t1+win)) sum(Lspikes(t2-win:t2+win)) sum(Lspikes(t3-win:t3+win))])/(win*binsize*2*3);
    end
    % end
    
    close all
    figure
    bar(units,FRNL,'k') % FRNL in black
    % hold on
    % plot(units,FRL,'b')
    title('Firing Rates for nLED Conditions')
    xlabel('Orientation (°)')
    ylabel('Firing Rate (spikes/s)')

    FRnoLED = FRNL([1 3 5 7]);
    FRwLED = FRNL([2 4 6 8]);
    
    [h1,k1] = max(FRnoLED); % Peak FRNL
    [h2,k2] = max(FRwLED);  % Peak FRL
    switch k1
        case 1
            null = 3;
            prefDir = 0;
        case 2
            null = 4;
            prefDir = 90;
        case 3
            null = 1;
            prefDir = 180;
        case 4
            null = 2;
            prefDir = 270;
    end
    switch k2
        case 1
            null2 = 3;
            prefDir2 = 0;
        case 2
            null2 = 4;
            prefDir2 = 90;
        case 3
            null2 = 1;
            prefDir2 = 180;
        case 4
            null2 = 2;
            prefDir2 = 270;
    end
    DSI(i,1) = prefDir; % Preferred direction NLED
    DSI(i,2) = h1 / FRnoLED(null); % DSI for NLED
    DSI(i,3) = prefDir2; % Preferred direction NLED
    DSI(i,4) = h2 / FRwLED(null2); % DSI for NLED
end

% clear ... before moving to next section 