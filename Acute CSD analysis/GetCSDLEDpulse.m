%this opens up a .plx file and reads data into a
%structure called 'CSDdata' for a CSD analysis
%clear all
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

data.file = OpenedFileName;
data.datetime = DateTime;
data.duration = Duration;
data.samplefreq = Freq;
data.adfreq = adfreq;
if isempty(allad{85})
    for r = 1:24
        if isempty(allad{r+60})
            data.LFP(r,:) = zeros(1,length(data.LFP(1,:)));
        else
            data.LFP(r,:) = allad{r+60};
        end
    end
else
    for r = 1:22
        data.LFP(r,:) = allad{r+68};
    end
end
data.flashes = tsevs{1};
data.trialstartts = tsevs{2};
data.trialendts = tsevs{3};
numflashes = length(data.flashes);

for y = 1:length(data.trialstartts)
    a = [];
    a = find(data.flashes > data.trialstartts(y) & data.flashes < (data.trialstartts(y) + 4));
    counter(y) = data.flashes(a(1));
end

trialstarts = round(counter*1000);

%U-probe params and cortical conductivity params:
%row 1 of LFP matrix corresponds to Electrode Contact 1
%condct = 0.0003; %Siemens/mm
NumElct = r; %24 contacts on U-probe
ElctDist = 0.1; %in mm

k = normpdf([-1.5:0.24:1.5],0,1);
csdfilt = [0.2.*k; 0.5.*k; k; 0.5.*k; 0.2.*k];

for x = 1:length(trialstarts)
    LFPs(:,:,x) = data.LFP(:,trialstarts(x)-50:trialstarts(x)+100);
end
aveLFP = nanmean(LFPs,3);
normLFP = aveLFP - repmat(nanmean(aveLFP),NumElct,1);

[xaxis,yaxis] = meshgrid(0:1:150, 1:1:NumElct);
xaxis = xaxis';
yaxis = yaxis';

CSD = conv2(diff(conv2(diff(conv2(normLFP,csdfilt,'same'),1,2),csdfilt,'same'),1,2),csdfilt,'same');

timefilt = nanmean(aveLFP);
convLFP = conv2(k,timefilt,normLFP,'same');
for x = 2:(length(aveLFP(:,1))-1)
    CSD3(x,:) = (convLFP(x,:) - 2*(convLFP(x+1,:)) + convLFP(x-1,:)) / (0.00200^2);
    CSD4(x,:) = diff((convLFP(x,:) - 2*(convLFP(x+1,:)) + convLFP(x-1,:)) / (0.00200^2),1,2);
end

smCSD3 = smooth(CSD3,5);
smCSD3 = reshape(smCSD3,NumElct-1,151);
smCSD4 = smooth(CSD4,3);
smCSD4 = reshape(smCSD4,NumElct-1,150);

figure
subplot(5,1,1), plot(aveLFP');
ax = gca;
ax.XTickLabel = {'-50' '0' '50' '100'};
ax.XLim = [0 150];
ax.YTickLabel = {};
hold on
subplot(5,1,2), imagesc(CSD(:,25:125));
colorbar();
set(gca,'XTickLabel',[-5 15 35 55 75]);
hold on
subplot(5,1,3), imagesc(CSD3(:,25:125));
colorbar();
set(gca,'XTickLabel',[-5 15 35 55 75]);
hold on
subplot(5,1,4), imagesc(smCSD3(:,25:125));
colorbar();
set(gca,'XTickLabel',[-5 15 35 55 75]);
hold on
subplot(5,1,5), imagesc(smCSD4(:,25:125));
colorbar();
set(gca,'XTickLabel',[-5 15 35 55 75]);
