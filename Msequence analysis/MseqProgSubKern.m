function [Kernel]=MseqProgSubKern(StartEndTimes,FPT,termLengthMs,displaynum);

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

Mseqfile='Sequence.mat';
load(Mseqfile);
NumberOfTerms = numel(Sequence)/gridsize;

if displaynum <= NumberOfTerms
    Frames = Sequence(1:length(FrameTriggerTimes),:);
elseif displaynum > 2 * NumberOfTerms && displaynum < 3 * NumberOfTerms
    wrapnum = displaynum - (2*NumberOfTerms);
    Frames = cat(1,Sequence,Sequence,Sequence(1:wrapnum,:));
elseif displaynum > 3 * NumberOfTerms && displaynum < 4 * NumberOfTerms
    wrapnum = displaynum - (3*NumberOfTerms);
    Frames = cat(1,Sequence,Sequence,Sequence,Sequence(1:wrapnum,:));
elseif displaynum > 4 * NumberOfTerms
    wrapnum = displaynum - (4*NumberOfTerms);
    Frames = cat(1,Sequence,Sequence,Sequence,Sequence,Sequence(1:wrapnum,:));
else
    wrapnum = displaynum - NumberOfTerms;
    Frames = cat(1,Sequence,Sequence(1:wrapnum,:));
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
stH5 = zeros(length(stH),1);
stH5(6:end) = stH(1:end-5);
stH6 = zeros(length(stH),1);
stH6(7:end) = stH(1:end-6);
stH7 = zeros(length(stH),1);
stH7(8:end) = stH(1:end-7);
stH8 = zeros(length(stH),1);
stH8(9:end) = stH(1:end-8);
stHpo = zeros(length(stH),1);
stHpo(1:end-1) = stH(2:end);


for x = 1:gridsize
    Kernel(x,1) = mean(stHpo .* Frames(:,x));
    Kernel(x,2) = mean(stH .* Frames(:,x));
    Kernel(x,3) = mean(stH1 .* Frames(:,x));
    Kernel(x,4) = mean(stH2 .* Frames(:,x));
    Kernel(x,5) = mean(stH3 .* Frames(:,x));
    Kernel(x,6) = mean(stH4 .* Frames(:,x));
    Kernel(x,7) = mean(stH5 .* Frames(:,x));
    Kernel(x,8) = mean(stH6 .* Frames(:,x));
    Kernel(x,9) = mean(stH7 .* Frames(:,x));
    Kernel(x,10) = mean(stH8 .* Frames(:,x));
end

% Kernel(:,1) = Kernel(:,1); % - mean(Frames)';
% Kernel(:,2) = Kernel(:,2); % - mean(Frames)';
% Kernel(:,3) = Kernel(:,3); % - mean(Frames)';
% Kernel(:,4) = Kernel(:,4); % - mean(Frames)';
% Kernel(:,5) = Kernel(:,5); % - mean(Frames)';
% Kernel(:,6) = Kernel(:,6); % - mean(Frames)';

% KernelS.Mseq0 = interp2(reshape(Kernel(:,2),16,16),2);
% KernelS.Mseq1 = interp2(reshape(Kernel(:,3),16,16),2);
% KernelS.Mseq2 = interp2(reshape(Kernel(:,4),16,16),2);
% KernelS.Mseq3 = interp2(reshape(Kernel(:,5),16,16),2);