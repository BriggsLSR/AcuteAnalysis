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
filenum= 2; %1=nled, 2=yled

 FPT = 2; %may want to import this from data(r).results - flip time?

for k = 1:length(data)
    lgts(k) = length(data(k).gratcyclets);
end
goodlgts = find(lgts > 2);
totaldur = data(goodlgts(1)).gratcyclets(3) - data(goodlgts(1)).gratcyclets(2);
monitorRefreshRateHz = round(16383 / totaldur * FPT, 4);
%termLengthMs = round((1000 / monitorRefreshRateHz),3);
switch monitorRefreshRateHz
    case 100.1342
        termLengthMs=9.9873;
    case 99.9307
        termLengthMs= 10.00755;
    case 100.0195
        termLengthMs=9.9987;
    case 99.9308
        termLengthMs=10.0074;
    case 100.1343
        termLengthMs=9.98705;
    otherwise
        termLengthMs=1000/monitorRefreshRateHz;
        disp(['Refresh rate ', num2str(monitorRefreshRateHz), 'is not optimized. Using estimated RR. Please optimize and add to code.'])
end 
%termLengthMs = 1000 / monitorRefreshRateHz;

for r = filenum %1:length(data) %1:length(data) %1:2
    displaynum = [];
    starttemp = find(data(r).gratcyclets >= totaldur & data(r).gratcyclets < totaldur*2);
    if isempty(starttemp) == 0
        tstart = data(r).gratcyclets(starttemp) - totaldur;
        tend = data(r).trialendts(end);
        if isempty(tend) == 1
            tend = data(r).unitAts(end);
        end
        StartEndTimes = [tstart tend];
        %subtractkernel = MseqProgSubKern_more_shift_AJM(StartEndTimes,FPT,termLengthMs,displaynum,shift);
        
        switch AorBorC
            case 'A'
        % for y = 1:length(channels)
        for y = selected_channel
            h = []; spikes = [];
            h = find(data(r).unitAts(:,y) > tstart & data(r).unitAts(:,y) < tend);
            spikes = data(r).unitAts(h,y) - tstart;
            if length(spikes) > 200
                channel = channels(y);
                AorB = 1;
                StructNum = r;
                %[data(r).kernelAs(:,:,y),data(r).PCA] = MseqProg_more_shift(spikes,StartEndTimes,FPT,subtractkernel,termLengthMs,displaynum,StructNum,channel,AorB,shift);
                kernalA = MseqProg_more_shift_AJM(spikes,StartEndTimes,FPT,termLengthMs,displaynum,StructNum,channel,AorB,shift);
            end
        end
        
            case 'B'
        if sum(data(r).unitBts(1,:)) > 0
            % for y = 1:length(channels)
            for y = selected_channel
                h2 = []; spikes2 = [];
                h2 = find(data(r).unitBts(:,y) > tstart & data(r).unitBts(:,y) < tend);
                spikes2 = data(r).unitBts(h2,y) - tstart;
                if length(spikes2) >200
                    channel = channels(y);
                    AorB = 2;
                    StructNum = r;
                    % data(r).kernelBs(:,:,y) = MseqProg_more_shift(spikes2,StartEndTimes,FPT,subtractkernel,termLengthMs,displaynum,StructNum,channel,AorB,shift);
                    kernalB = MseqProg_more_shift(spikes2,StartEndTimes,FPT,subtractkernel,termLengthMs,displaynum,StructNum,channel,AorB,shift);
                end
            end
        end
        
            case 'C'
        if sum(data(r).unitCts(1,:)) > 0
            % for y = 1:length(channels)
            for y = selected_channel
                h3 = []; spikes3 = [];
                h3 = find(data(r).unitCts(:,y) > tstart & data(r).unitCts(:,y) < tend);
                spikes3 = data(r).unitCts(h3,y) - tstart;
                if length(spikes3) > 1000
                    channel = channels(y);
                    AorB = 3;
                    StructNum = r;
                    % data(r).kernelCs(:,:,y) = MseqProg_more_shift(spikes3,StartEndTimes,FPT,subtractkernel,termLengthMs,displaynum,StructNum,channel,AorB,shift);
                    kernalC = MseqProg_more_shift(spikes3,StartEndTimes,FPT,subtractkernel,termLengthMs,displaynum,StructNum,channel,AorB,shift);
                end
            end
        end
        end
    end
end
% save([path datafile],'data','filelist','channels','-mat')
% Save plots
% FolderName = [path,datafile(1:end-4),'_shift'];   % Your destination folder
% if ~exist(FolderName)
%     mkdir(FolderName)
% end
% FigList = findobj(allchild(0), 'flat', 'Type', 'figure');
% for iFig = 1:length(FigList)
%   % FigHandle = FigList(iFig);
%   % FigName   = get(FigHandle, 'Name');
%   FigName = [num2str(iFig),'.jpg'];
%   saveas(figure(iFig), fullfile(FolderName, FigName));
% end