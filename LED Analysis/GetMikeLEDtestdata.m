% This opens up .pl2 files recorded in conjunction with the Han20ms20hz, Han200ms1hz, or Zhang4ms1hz .opt stimulus files and plots
% LED PSTHs in order to look for light responses -- JMH 1/17/2019
%% load datafile
[datafile,path] = uigetfile('C:\Users\jmh31\Documents\Briggs Data\Primate\LED Pulse\'); % load the .pl2 file
FileName = cat(2,path,datafile);
%% Enter Channels to Plot
name = 'Enter Channels to plot';  %%This opens an input GUI
prompt = {'Channels to Plot','A or B (1 for A, 2 for B)'};
numlines = 1;
defaultparams = {'25,26,27,28,29,30','1,1,1,1,1,1'};
params = inputdlg(prompt,name,numlines,defaultparams);
plotchans = str2num(params{1});
AorB = str2num(params{2});

%% get light pulse timestamps
[OpenedFileName, Version, Freq, Comment, Trodalness, NPW, PreThresh, SpikePeakV, SpikeADResBits, SlowPeakV, SlowADResBits, Duration, DateTime] = plx_information(FileName);
[tscounts, wfcounts, evcounts, slowcounts] = plx_info(OpenedFileName,1);

 [u,nevchannels] = size( evcounts );
        if ( nevchannels > 0 )
            % need the event chanmap to make any sense of these
            [u,evchans] = plx_event_chanmap(OpenedFileName);
            for iev = 1:nevchannels
                if ( evcounts(iev) > 0 )
                    evch = evchans(iev);
                    if ( evch == 257 )
                        [nevs{iev}, tsevs{iev}, svStrobed] = plx_event_ts(OpenedFileName, evch);
                    else
                        [nevs{iev}, tsevs{iev}, svdummy] = plx_event_ts(OpenedFileName, evch);
                    end
                end
            end
        end
        
        trigTimes = tsevs{1}; % trig times should be the same regardless of unit on the array
% if numel(trigTimes) > 20 % We want the PSTH to trigger on the repetition of the pulse pattern (1hz pulse trains should have 20 trig times, 20hz pulse trains should have 100 trig times)
%    trialTimes = trigTimes(1:5:end); % Every 5th trig time should be the start of a new pulse train repetition in the 20hz case
% else
    trialTimes = trigTimes; 
% end

%% find spike times
for i = 1:length(plotchans)
   
    [nts(i),allts{plotchans(i)}] = plx_ts(OpenedFileName,plotchans(i),AorB(i));
        
    end

for k = 1:length(plotchans)
    if max(allts{plotchans(k)} > 0)
        spxtimes{:,plotchans(k)} = allts{plotchans(k)};
    else
        spxtimes{:,plotchans(k)} = [];
    end
end

%% Plot PSTHs for all good channels

for r = 1:length(plotchans)
    if max(spxtimes{plotchans(r)} > 0)
    [psth,times] = mpsth(spxtimes{plotchans(r)},trialTimes,'pre',200,'post',600,'binsz',5,'chart',2);
    title(['CH' num2str(plotchans(r))]); % plots a PSTH with time zero on the first pulse of a spike train. Should be 20 trials in the raster with 200ms preceding the start of the pulse train and 600 ms following the pulse train (see Han et al. 2009 for examples)
    end
end