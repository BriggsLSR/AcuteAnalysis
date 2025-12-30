%this opens up variable containing a data structure for each session (made with
%CreateDataStructureMseq) and analyzes msequences which are then saved to the
%'data' structure within each session variable. This is for the CONEISO
%mseq recording!

%edit AJM 1/2021 to remove PCA and add correct termlengthms 

 [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
 load(datafile);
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
        termLengthMs= 9.9873; %9.9873;
    case 99.9307
        termLengthMs= 10.00755; %10.00755;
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

for r = 1:length(data)
    displaynum = [];
    starttemp = find(data(r).gratcyclets >= totaldur & data(r).gratcyclets < totaldur*2);
    if isempty(starttemp) == 0
        tstart = data(r).gratcyclets(starttemp) - totaldur;
        tend = data(r).trialendts(end);
        if isempty(tend) == 1
            tend = data(r).unitAts(end);
        end
        StartEndTimes = [tstart tend];
        [subKernel_R, subKernel_G, subKernel_B] = MseqProgSubKernCones(StartEndTimes,FPT,termLengthMs,displaynum);
        
        
        for y = 1:7 %length(channels)
            h = []; spikes = [];
            h = find(data(r).unitAts(:,y) > tstart & data(r).unitAts(:,y) < tend);
            spikes = data(r).unitAts(h,y) - tstart;
            if length(spikes) > 200
                channel = channels(y);
                AorB = 1;
                StructNum = r;
                %[data(r).kernelAs_R(:,:,y),data(r).PCA_R,data(r).kernelAs_G(:,:,y),data(r).PCA_G,data(r).kernelAs_B(:,:,y),data(r).PCA_B] = MseqProgCones(spikes,StartEndTimes,FPT,subKernel_R,subKernel_G,subKernel_B,termLengthMs,displaynum,StructNum,channel,AorB);
            [data(r).kernelAs_R(:,:,y),data(r).kernelAs_G(:,:,y),data(r).kernelAs_B(:,:,y)] = MseqProgCones(spikes,StartEndTimes,FPT,subKernel_R,subKernel_G,subKernel_B,termLengthMs,displaynum,StructNum,channel,AorB);
            end
        end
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
                     [data(r).kernelBs_R(:,:,y),data(r).kernelBs_G(:,:,y),data(r).kernelBs_B(:,:,y)] = MseqProgCones(spikes2,StartEndTimes,FPT,subKernel_R,subKernel_G,subKernel_B,termLengthMs,displaynum,StructNum,channel,AorB);

                end
            end
        end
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
                     [data(r).kernelCs_R(:,:,y),data(r).kernelCs_G(:,:,y),data(r).kernelCs_B(:,:,y)] = MseqProgCones(spikes3,StartEndTimes,FPT,subKernel_R,subKernel_G,subKernel_B,termLengthMs,displaynum,StructNum,channel,AorB);

                end
            end
        end
    end
end
save([path datafile],'data','filelist','channels','-mat')