
%For determining the correct shift time for an mseq file with lost event
%timestamps 
%Need to start by putting in estimated timestamps in the file and have
%datafile open

%Adapted from Silei's shift code by AJM 3/2022
% [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
% load(datafile);

%%Sabrina: change these three for each unit that you run! 
shift = 500; %This is number of shifts it does, I think? ends up printing shift/4 figures. 
selected_channel= 1; %channel you'd like to analyze
AorBorC= 'A'; %put a/b/c
filenum= 2
; %1=nled, 2=yled

FPT = 2; %may want to import this from data(r).results - flip time?

for k = 1:length(data)
    lgts(k) = length(data(k).gratcyclets);
end
goodlgts = find(lgts > 2);
totaldur = data(goodlgts(1)).gratcyclets(3) - data(goodlgts(1)).gratcyclets(2);
monitorRefreshRateHz = 16383 / totaldur * FPT;
monitorRefreshRateHz=round(monitorRefreshRateHz, 4);
switch monitorRefreshRateHz
    case 100.1342
        termLengthMs= 9.98725; %9.9873;
    case 99.9307
        termLengthMs= 10.00755;
    case 100.0195
        termLengthMs=9.9987;
    case 99.9308
        termLengthMs=10.0074;
    case 100.1343
        termLengthMs=9.98703; % 9.98705;
    otherwise
        termLengthMs=1000/monitorRefreshRateHz;
        disp(['Refresh rate ', num2str(monitorRefreshRateHz), ' is not optimized. Using estimated RR. Please optimize and add to code.'])
end 
        
%termLengthMs=9.9873;
 %10.00755;%termLengthMs = 1000 / monitorRefreshRateHz;

for r = filenum %1:length(data)
    displaynum = [];
    starttemp = find(data(r).gratcyclets >= totaldur & data(r).gratcyclets < totaldur*2);
    if isempty(starttemp) == 0
        tstart = data(r).gratcyclets(starttemp) - totaldur;
        tend = data(r).trialendts(end);
        if isempty(tend) == 1
            tend = data(r).unitAts(end);
        end
        StartEndTimes = [tstart tend];
        %[subKernel_R, subKernel_G, subKernel_B] = MseqProgSubKernCones(StartEndTimes,FPT,termLengthMs,displaynum);
        
        
        switch AorBorC
            case 'A'
        for y = selected_channel %length(channels)
            h = []; spikes = [];
            h = find(data(r).unitAts(:,y) > tstart & data(r).unitAts(:,y) < tend);
            spikes = data(r).unitAts(h,y) - tstart;
            if length(spikes) > 200
                channel = channels(y);
                AorB = 1;
                StructNum = r;
                %[data(r).kernelAs_R(:,:,y),data(r).PCA_R,data(r).kernelAs_G(:,:,y),data(r).PCA_G,data(r).kernelAs_B(:,:,y),data(r).PCA_B] = MseqProgCones(spikes,StartEndTimes,FPT,subKernel_R,subKernel_G,subKernel_B,termLengthMs,displaynum,StructNum,channel,AorB);
            [kernelAs_R(:,:,y),kernelAs_G(:,:,y),kernelAs_B(:,:,y)] = MseqProgCones_shift_AJM(spikes,StartEndTimes,FPT,termLengthMs,displaynum,StructNum,channel,AorB, shift);
            end
        end
         case 'B'
        if sum(data(r).unitBts(1,:)) > 0
            for y = 1:7 %length(channels)
                h2 = []; spikes2 = [];
                h2 = find(data(r).unitBts(:,y) > tstart & data(r).unitBts(:,y) < tend);
                spikes2 = data(r).unitBts(h2,y) - tstart;
                if length(spikes2) >200
                    channel = channels(y);
                    AorB = 2;
                    StructNum = r;
                   % [data(r).kernelBs_R(:,:,y),data(r).PCAb_R,data(r).kernelBs_G(:,:,y),data(r).PCAb_G,data(r).kernelBs_B(:,:,y),data(r).PCAb_B] = MseqProgCones(spikes2,StartEndTimes,FPT,subKernel_R,subKernel_G,subKernel_B,termLengthMs,displaynum,StructNum,channel,AorB);
                     [kernelBs_R(:,:,y),kernelBs_G(:,:,y),kernelBs_B(:,:,y)] = MseqProgCones_shift_AJM(spikes2,StartEndTimes,FPT,termLengthMs,displaynum,StructNum,channel,AorB, shift);

                end
            end
        end
        
            case 'C'
        if sum(data(r).unitCts(1,:)) > 0
            for y = 1:7 %length(channels)
                h3 = []; spikes3 = [];
                h3 = find(data(r).unitCts(:,y) > tstart & data(r).unitCts(:,y) < tend);
                spikes3 = data(r).unitCts(h3,y) - tstart;
                if length(spikes3) > 1000
                    channel = channels(y);
                    AorB = 3;
                    StructNum = r;
                    %[data(r).kernelCs_R(:,:,y),data(r).PCAc_R,data(r).kernelCs_G(:,:,y),data(r).PCAc_G,data(r).kernelCs_B(:,:,y),data(r).PCAc_B] = MseqProgCones(spikes3,StartEndTimes,FPT,subKernel_R,subKernel_G,subKernel_B,termLengthMs,displaynum,StructNum,channel,AorB);
                     [kernelCs_R(:,:,y),kernelCs_G(:,:,y),kernelCs_B(:,:,y)] = MseqProgCones_shift_AJM(spikes3,StartEndTimes,FPT,termLengthMs,displaynum,StructNum,channel,AorB, shift);

                end
            end
        end
    end
    end
end
% save([path datafile],'data','filelist','channels','-mat')