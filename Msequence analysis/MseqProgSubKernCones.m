function [Kernel_R, Kernel_G, Kernel_B]=MseqProgSubKernCones(StartEndTimes,FPT,termLengthMs,displaynum)

timestart = StartEndTimes(1);
timeend = StartEndTimes(2);
gridsize = 16*16;
if isempty(displaynum) == 1
displaydur = 1000 * (timeend - timestart);
displaynum = round((displaydur) / (FPT * termLengthMs));
else
    displaydur = displaynum * FPT * termLengthMs;
end
edge = (0:(FPT * termLengthMs):displaydur);
FrameTriggerTimes = (0:(FPT * termLengthMs):displaydur);
stH = zeros(length(edge),1);

Mseqfile='SequenceCones.mat';
load(Mseqfile);
NumberOfTerms = numel(SequenceCones_R)/gridsize;
% for red
if displaynum <= NumberOfTerms
    Frames = SequenceCones_R(1:length(FrameTriggerTimes),:);
elseif displaynum > 2 * NumberOfTerms && displaynum < 3 * NumberOfTerms
    wrapnum = displaynum - (2*NumberOfTerms);
    Frames = cat(1,SequenceCones_R,SequenceCones_R,SequenceCones_R(1:wrapnum,:));
elseif displaynum > 3 * NumberOfTerms && displaynum < 4 * NumberOfTerms
    wrapnum = displaynum - (3*NumberOfTerms);
    Frames = cat(1,SequenceCones_R,SequenceCones_R,SequenceCones_R,SequenceCones_R(1:wrapnum,:));
elseif displaynum > 4 * NumberOfTerms
    wrapnum = displaynum - (4*NumberOfTerms);
    Frames = cat(1,SequenceCones_R,SequenceCones_R,SequenceCones_R,SequenceCones_R,SequenceCones_R(1:wrapnum,:));
else
    wrapnum = displaynum - NumberOfTerms;
    Frames = cat(1,SequenceCones_R,SequenceCones_R(1:wrapnum,:));
end

stH = stH(1:length(Frames(:,1)));
stH1 = zeros(length(stH),1);
stH1(2:end) = stH(1:end-1);
stH2 = zeros(length(stH),1);
stH2(3:end) = stH(1:end-2);
stH3 = zeros(length(stH),1);
stH3(4:end) = stH(1:end-3);
stH4 = zeros(length(stH),1);
stH4(5:end) = stH(1:end-4);
stHpo = zeros(length(stH),1);
stHpo(1:end-1) = stH(2:end);

for x = 1:gridsize
    Kernel_R(x,1) = mean(stHpo .* Frames(:,x));
    Kernel_R(x,2) = mean(stH .* Frames(:,x));
    Kernel_R(x,3) = mean(stH1 .* Frames(:,x));
    Kernel_R(x,4) = mean(stH2 .* Frames(:,x));
    Kernel_R(x,5) = mean(stH3 .* Frames(:,x));
    Kernel_R(x,6) = mean(stH4 .* Frames(:,x));
end

Kernel_R(:,1) = Kernel_R(:,1); % - mean(Frames)';
Kernel_R(:,2) = Kernel_R(:,2); % - mean(Frames)';
Kernel_R(:,3) = Kernel_R(:,3); % - mean(Frames)';
Kernel_R(:,4) = Kernel_R(:,4); % - mean(Frames)';
Kernel_R(:,5) = Kernel_R(:,5); % - mean(Frames)';
Kernel_R(:,6) = Kernel_R(:,6); % - mean(Frames)';

%for blue
if displaynum <= NumberOfTerms
    Frames = SequenceCones_B(1:length(FrameTriggerTimes),:);
elseif displaynum > 2 * NumberOfTerms && displaynum < 3 * NumberOfTerms
    wrapnum = displaynum - (2*NumberOfTerms);
    Frames = cat(1,SequenceCones_B,SequenceCones_B,SequenceCones_B(1:wrapnum,:));
elseif displaynum > 3 * NumberOfTerms && displaynum < 4 * NumberOfTerms
    wrapnum = displaynum - (3*NumberOfTerms);
    Frames = cat(1,SequenceCones_B,SequenceCones_B,SequenceCones_B,SequenceCones_B(1:wrapnum,:));
elseif displaynum > 4 * NumberOfTerms
    wrapnum = displaynum - (4*NumberOfTerms);
    Frames = cat(1,SequenceCones_B,SequenceCones_B,SequenceCones_B,SequenceCones_B,SequenceCones_B(1:wrapnum,:));
else
    wrapnum = displaynum - NumberOfTerms;
    Frames = cat(1,SequenceCones_B,SequenceCones_B(1:wrapnum,:));
end

stH = stH(1:length(Frames(:,1)));
stH1 = zeros(length(stH),1);
stH1(2:end) = stH(1:end-1);
stH2 = zeros(length(stH),1);
stH2(3:end) = stH(1:end-2);
stH3 = zeros(length(stH),1);
stH3(4:end) = stH(1:end-3);
stH4 = zeros(length(stH),1);
stH4(5:end) = stH(1:end-4);
stHpo = zeros(length(stH),1);
stHpo(1:end-1) = stH(2:end);

for x = 1:gridsize
    Kernel_B(x,1) = mean(stHpo .* Frames(:,x));
    Kernel_B(x,2) = mean(stH .* Frames(:,x));
    Kernel_B(x,3) = mean(stH1 .* Frames(:,x));
    Kernel_B(x,4) = mean(stH2 .* Frames(:,x));
    Kernel_B(x,5) = mean(stH3 .* Frames(:,x));
    Kernel_B(x,6) = mean(stH4 .* Frames(:,x));
end

Kernel_B(:,1) = Kernel_B(:,1); % - mean(Frames)';
Kernel_B(:,2) = Kernel_B(:,2); % - mean(Frames)';
Kernel_B(:,3) = Kernel_B(:,3); % - mean(Frames)';
Kernel_B(:,4) = Kernel_B(:,4); % - mean(Frames)';
Kernel_B(:,5) = Kernel_B(:,5); % - mean(Frames)';
Kernel_B(:,6) = Kernel_B(:,6); % - mean(Frames)';

%for green
if displaynum <= NumberOfTerms
    Frames = SequenceCones_G(1:length(FrameTriggerTimes),:);
elseif displaynum > 2 * NumberOfTerms && displaynum < 3 * NumberOfTerms
    wrapnum = displaynum - (2*NumberOfTerms);
    Frames = cat(1,SequenceCones_G,SequenceCones_G,SequenceCones_G(1:wrapnum,:));
elseif displaynum > 3 * NumberOfTerms && displaynum < 4 * NumberOfTerms
    wrapnum = displaynum - (3*NumberOfTerms);
    Frames = cat(1,SequenceCones_G,SequenceCones_G,SequenceCones_G,SequenceCones_G(1:wrapnum,:));
elseif displaynum > 4 * NumberOfTerms
    wrapnum = displaynum - (4*NumberOfTerms);
    Frames = cat(1,SequenceCones_G,SequenceCones_G,SequenceCones_G,SequenceCones_G,SequenceCones_G(1:wrapnum,:));
else
    wrapnum = displaynum - NumberOfTerms;
    Frames = cat(1,SequenceCones_G,SequenceCones_G(1:wrapnum,:));
end

stH = stH(1:length(Frames(:,1)));
stH1 = zeros(length(stH),1);
stH1(2:end) = stH(1:end-1);
stH2 = zeros(length(stH),1);
stH2(3:end) = stH(1:end-2);
stH3 = zeros(length(stH),1);
stH3(4:end) = stH(1:end-3);
stH4 = zeros(length(stH),1);
stH4(5:end) = stH(1:end-4);
stHpo = zeros(length(stH),1);
stHpo(1:end-1) = stH(2:end);


for x = 1:gridsize
    Kernel_G(x,1) = mean(stHpo .* Frames(:,x));
    Kernel_G(x,2) = mean(stH .* Frames(:,x));
    Kernel_G(x,3) = mean(stH1 .* Frames(:,x));
    Kernel_G(x,4) = mean(stH2 .* Frames(:,x));
    Kernel_G(x,5) = mean(stH3 .* Frames(:,x));
    Kernel_G(x,6) = mean(stH4 .* Frames(:,x));
end

Kernel_G(:,1) = Kernel_G(:,1); % - mean(Frames)';
Kernel_G(:,2) = Kernel_G(:,2); % - mean(Frames)';
Kernel_G(:,3) = Kernel_G(:,3); % - mean(Frames)';
Kernel_G(:,4) = Kernel_G(:,4); % - mean(Frames)';
Kernel_G(:,5) = Kernel_G(:,5); % - mean(Frames)';
Kernel_G(:,6) = Kernel_G(:,6); % - mean(Frames)';
