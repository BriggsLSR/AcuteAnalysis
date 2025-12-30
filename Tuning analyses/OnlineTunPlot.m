%Program to plot tuning curves online
name = 'enter tuning params';
prompt = {'grating duration (msec)','# repeats','# steps','tuning test'};
numlines = 1;
defaultparams = {'2000','2','10','1'};
params = inputdlg(prompt,name,numlines,defaultparams);
waitTimeout = str2double(params{1});
gratdur = waitTimeout/1000; %in seconds
waitTimeout = waitTimeout + 2000;
numrepeats = str2double(params{2});
numtrials = str2double(params{3});
tunetest = str2double(params{4});
switch tunetest
    case 1 %ori
        xaxis = (0:(360/numtrials):(360 - 360/numtrials));
    case 2 %contrast
        xaxis = logspace(0,2,numtrials);
    case 3 % SF
        xaxis = linspace(0.05,3,numtrials);
    case 4 %TF
        xaxis = logspace(0,1.5,numtrials);
    case 5 %area
        xaxis = logspace(-0.5,1.1,numtrials);
end

startTrialEventCode = 2;     %event that defines the start of a trial
endTrialEventCode = 3;      %event that defines the end of a trial
startSpikeEventCode = 2;   %event that starts the trial-oriented saving of spike data
endSpikeEventCode = 3;      %event that ends the trial-oriented saving of spike data
startAnalogEventCode = 0;   %event that starts the trial-oriented saving of analog data
endAnalogEventCode = 0;    %event that ends the trial-oriented saving of analog data
activeSpikeChannels = [1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16];    %array of spike channel numbers to save
activeAnalogChannels = 0;   %array of analog channel numbers to save
sizeLimitMB = 0;           %maximum amount of data that can be buffered before trial end is forced

s = PL_InitClient(0);
if s == 0
   return
end
PL_TrialDefine(s, startTrialEventCode, endTrialEventCode, startSpikeEventCode, endSpikeEventCode, startAnalogEventCode, endAnalogEventCode, activeSpikeChannels, activeAnalogChannels, sizeLimitMB);
figure
for i = 1:numrepeats
    if i == numrepeats-1
    for j = 1:numtrials
        [n, spikeList] = PL_TrialSpikes(s, startSpikeEventCode, waitTimeout);
        %a = find(spikeList(:,3) == 1);
        plot(xaxis(j),n/gratdur,'-ok')
        hold on
        pause(1)
    end
    else
        for k = 1:numtrials
            [n, spikeList] = PL_TrialSpikes(s, startSpikeEventCode, waitTimeout);
        %a = find(spikeList(:,3) == 1);
        plot(xaxis(j),n/gratdur,'--ok')
        hold on
        pause(1)
        end
    end
end

PL_Close(s);
s = 0;