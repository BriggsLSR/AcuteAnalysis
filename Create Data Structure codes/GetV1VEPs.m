% this code opens up a .pl2 Flash file, retrieves the V1 LFPs, and produces
% VEPs to the start of each flash. Generates "popLFPstart" and "stdLFPstart" which contains
% average VEPs per session for the first flash per trial. "popLFLall" and
% "stdLFPall" contain average VEPs per session for all flashes.

name1 = 'Enter Number of flash recordings to analyze';
prompt1 = {'Number of recordings'};
numlines = 1;
defaultparams1 = {'1'};
params1 = inputdlg(prompt1,name1,numlines,defaultparams1);
numRep = str2double(params1{1});

for i = 1:numRep
    name = 'V1 channels';
    prompt = {'List V1 channels','Total channels'};
    defaultparams = {'[1:24]','32'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    V1channels = str2num(params{1});
    totalchannels = str2num(params{2});

[datafile,path] = uigetfile('.pl2','select datafiles folder','nameyourfile.pl2');
[OpenedFileName, Version, Freq, Comment, Trodalness, NPW, PreTresh, SpikePeakV, SpikeADResBits, SlowPeakV, SlowADResBits, Duration, DateTime] = plx_information(char([path datafile]));

disp(['Opened File Name: ' OpenedFileName]);
disp(['Version: ' num2str(Version)]);
disp(['Frequency : ' num2str(Freq)]);
disp(['Comment : ' Comment]);
disp(['Date/Time : ' DateTime]);
disp(['Duration : ' num2str(Duration)]);
disp(['Num Pts Per Wave : ' num2str(NPW)]);
disp(['Num Pts Pre-Threshold : ' num2str(PreTresh)]);
% some of the information is only filled if the plx file version is >102
if ( Version > 102 )
    if ( Trodalness < 2 )
        disp('Data type : Single Electrode');
    elseif ( Trodalness == 2 )
        disp('Data type : Stereotrode');
    elseif ( Trodalness == 4 )
        disp('Data type : Tetrode');
    else
        disp('Data type : Unknown');
    end
    
    disp(['Spike Peak Voltage (mV) : ' num2str(SpikePeakV)]);
    disp(['Spike A/D Resolution (bits) : ' num2str(SpikeADResBits)]);
    disp(['Slow A/D Peak Voltage (mV) : ' num2str(SlowPeakV)]);
    disp(['Slow A/D Resolution (bits) : ' num2str(SlowADResBits)]);
end

% get some counts
[tscounts, wfcounts, evcounts, slowcounts] = plx_info(OpenedFileName,1);

% tscounts, wfcounts are indexed by (unit+1,channel+1)
% tscounts(:,ch+1) is the per-unit counts for channel ch
% sum( tscounts(:,ch+1) ) is the total wfs for channel ch (all units)
% [nunits, nchannels] = size( tscounts )
% To get number of nonzero units/channels, use nnz() function

% gives actual number of units (including unsorted) and actual number of
% channels plus 1
[nunits1, nchannels1] = size( tscounts );

% we will read in the timestamps of all units,channels into a two-dim cell
% array named allts, with each cell containing the timestamps for a unit,channel.
% Note that allts second dim is indexed by the 1-based channel number.
% preallocate for speed
allts = cell(nunits1, nchannels1);
for iunit = 0:nunits1-1   % starting with unit 0 (unsorted)
    for ich = 1:nchannels1-1
        if ( tscounts( iunit+1 , ich+1 ) > 0 )
            % get the timestamps for this channel and unit
            [nts, allts{iunit+1,ich}] = plx_ts(OpenedFileName, ich , iunit );
        end
    end
end

% get some other info about the spike channels
[nspk,spk_filters] = plx_chan_filters(OpenedFileName);
[nspk,spk_gains] = plx_chan_gains(OpenedFileName);
[nspk,spk_threshs] = plx_chan_thresholds(OpenedFileName);
[nspk,spk_names] = plx_chan_names(OpenedFileName);


% get the a/d data into a cell array also.
% This is complicated by channel numbering.
% The number of samples for analog channel 0 is stored at slowcounts(1).
% Note that analog ch numbering starts at 0, not 1 in the data, but the
% 'allad' cell array is indexed by ich+1
numads = 0;
[u,nslowchannels] = size( slowcounts );
if ( nslowchannels > 0 )
    % preallocate for speed
    allad = cell(1,nslowchannels);
    for ich = 0:nslowchannels-1
        if ( slowcounts(ich+1) > 0 )
            [adfreq, nad, tsad, fnad, allad{ich+1}] = plx_ad(OpenedFileName, ich);
            numads = numads + 1;
        end
    end
end

if ( numads > 0 )
    [nad,adfreqs] = plx_adchan_freqs(OpenedFileName);
    [nad,adgains] = plx_adchan_gains(OpenedFileName);
    [nad,adnames] = plx_adchan_names(OpenedFileName);
    
    % just for fun, plot the channels with a/d data
    %     iplot = 1;
    %     numPlots = min(4, numads);
    %     for ich = 1:nslowchannels
    %         [ nsamples, u ] = size(allad{ich});
    %         if ( nsamples > 0 )
    %             subplot(numPlots,1,iplot); plot(allad{ich});
    %             iplot = iplot + 1;
    %         end
    %         if iplot > numPlots
    %            break;
    %         end
    %     end
end

% and finally the events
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
[nev,evnames] = plx_event_names(OpenedFileName);

for r = 1:length(V1channels)
    if isempty(allad{V1channels(r)+(totalchannels*2)}) ~= 1
    LFP(r,:) = allad{V1channels(r)+(totalchannels*2)};
    end
end

a = find(LFP(:,1) == 0);
LFP(a,:) = [];

flashes = tsevs{1};
trialstartts = tsevs{2};
trialendts = tsevs{3};
numflashes = length(flashes);

for y = 1:length(trialstartts)
    a = [];
    a = find(flashes > trialstartts(y) & flashes < (trialstartts(y) + 4));
    counter(y) = flashes(a(1));
end

trialstarts = round(counter*1000);
flashes = round(flashes*1000);

%U-probe params and cortical conductivity params:
%row 1 of LFP matrix corresponds to Electrode Contact 1
%condct = 0.0003; %Siemens/mm
NumElct = length(LFP(:,1)); %however many channels were non-zero from allad in the range of our V1 LFPs (allad columns 64 onward)

for x = 1:length(trialstarts)
    LFPs(:,:,x) = LFP(:,trialstarts(x)-50:trialstarts(x)+500);
end
aveLFP = mean(LFPs,3,"omitnan");
normLFP = aveLFP - repmat(mean(aveLFP,"omitnan"),NumElct,1);
popLFPstart(i,:) = mean(normLFP,1,"omitnan");
stdLFPstart(i,:) = std(normLFP,0,1,"omitnan");

for x = 1:length(flashes)
    LFPs2(:,:,x) = LFP(:,flashes(x)-50:flashes(x)+500);
end
aveLFP2 = mean(LFPs2,3,"omitnan");
normLFP2 = aveLFP2 - repmat(mean(aveLFP2,"omitnan"),NumElct,1);
popLFPall(i,:) = mean(normLFP2,1,"omitnan");
stdLFPall(i,:) = std(normLFP2,0,1,"omitnan");

clear flashes trialstarts trialstartts trialendts numflashes LFP LFPs aveLFP normLFP counter aveLFP2 normLFP2
end
