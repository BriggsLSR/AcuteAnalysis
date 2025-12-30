%% TF Fitting and Interactive Outlier Removal with TF High50 + AUC
clear; clc; close all

% --- Load data structure ---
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
    data = npxTuningData;
end

% --- Define TF units (log-spaced) ---
units = [1.0000,1.4678,2.1544,3.1623,4.6416,6.8129,10.0000,14.6780,21.5443,31.6228];

% --- Find NLED and YLED indices (first two non-empty TF entries) ---
TFrows = false(1, length(data));
for r = 1:length(data)
    TFrows(r) = ~isempty(data(r).sumTF);
end
temp = find(TFrows);
NLED = temp(1);
YLED = temp(2);

% --- Ask which unit to plot ---
name1 = 'Unit to plot';
prompt1 = {'Unit #','AorBorC (1=A,2=B,3=C)'};
defaultparams1 = {'2','1'};
params1 = inputdlg(prompt1,name1,1,defaultparams1);
unit = str2double(params1{1});
AorB = str2double(params1{2});
switch AorB
    case 2
        unit = unit + length(channels);
    case 3
        unit = unit + 2*length(channels);
end

% --- Initialize outputs ---
if ~exist('TuningData','var') || size(TuningData,2) < 4
    TuningData = zeros(max(unit,1),4);
end
if ~exist('AUC','var') || size(AUC,2) < 4
    AUC = zeros(max(unit,1),4);
end
MaxEvoked = zeros(2,2);

%% =================== NLED INTERACTIVE ===================
fitRates  = data(NLED).sumTF(:,unit)';
fitSterr  = data(NLED).TFSterr(:,unit);
fitRates0 = fitRates;
removedN  = false(size(units));
done = false; A_NLED = []; C_NLED = [];

figure('Color','w');
while ~done
    clf; hold on
    errorbar(units, fitRates, fitSterr, '.k', 'MarkerSize', 15);
    plot(units(removedN), fitRates0(removedN), 'x', 'Color', [1 .5 0], 'MarkerSize', 10, 'LineWidth', 2);
    xlabel('Hz'); ylabel('Spikes/s');
    set(gca,'XScale','log');                 
    xlim([0.05 max(units)+2]);               
    title(['NLED TF for Unit ', num2str(unit)]);


    valid = ~isnan(fitRates);
    try
        [~, fitCell] = FitDifOfGaus(units(valid), fitRates(valid), 0, 3);
        if iscell(fitCell), fitOut = cell2mat(fitCell); else, fitOut = fitCell; end
        A_NLED = logspace(log10(min(units)), log10(max(units)), 300);
        C_NLED = interp1(units(valid), fitOut, A_NLED, 'pchip', 'extrap');
        plot(A_NLED, C_NLED, 'k', 'LineWidth', 1.5);
    catch
        warning('FitDifOfGaus failed for NLED.');
        C_NLED = []; A_NLED = [];
    end

    choice = questdlg('Remove an outlier?', 'Exclude Point', 'Yes','No','Done','No');
    switch choice
        case 'Yes'
            [Xsel,~] = ginput(1);
            [~, idx] = min(abs(units - Xsel));
            fitRates(idx) = NaN;
            removedN(idx) = true;
        case 'No'
            continue
        otherwise
            done = true;
    end
end

% ---- TF High50 selection (NLED) ----
disp('Select PEAK then TAIL on NLED curve (along the curve)');
[XNLED,YNLED] = ginput(2);
TuningData(unit,1) = XNLED(1);
TuningData(unit,2) = (XNLED(2)-XNLED(1))/2 + XNLED(1);
MaxEvoked(2,1)     = YNLED(1);

% ---- AUC (NLED) ----
if ~isempty(C_NLED)
    AUC(unit,3) = sum(C_NLED - min(C_NLED));
else
    AUC(unit,3) = NaN;
end

%% =================== YLED INTERACTIVE ===================
fitRatesY  = data(YLED).sumTF(:,unit)';
fitSterrY  = data(YLED).TFSterr(:,unit);
fitRatesY0 = fitRatesY;
removedY   = false(size(units));
done = false; A_YLED = []; C_YLED = [];

figure('Color','w');
while ~done
    clf; hold on
    errorbar(units, fitRatesY, fitSterrY, '.b', 'MarkerSize', 15);
    plot(units(removedY), fitRatesY0(removedY), 'xr', 'MarkerSize', 10, 'LineWidth', 2);
    xlabel('Hz'); ylabel('Spikes/s');
    set(gca,'XScale','log');                 
    xlim([0.05 max(units)+2]);               
    title(['YLED TF for Unit ', num2str(unit)]);


    validY = ~isnan(fitRatesY);
    try
        [~, fitCellY] = FitDifOfGaus(units(validY), fitRatesY(validY), 0, 3);
        if iscell(fitCellY), fitOutY = cell2mat(fitCellY); else, fitOutY = fitCellY; end
        A_YLED = logspace(log10(min(units)), log10(max(units)), 300);
        C_YLED = interp1(units(validY), fitOutY, A_YLED, 'pchip', 'extrap');
        plot(A_YLED, C_YLED, 'b', 'LineWidth', 1.5);
    catch
        warning('FitDifOfGaus failed for YLED.');
        C_YLED = []; A_YLED = [];
    end

    choice = questdlg('Remove an outlier?', 'Exclude Point', 'Yes','No','Done','No');
    switch choice
        case 'Yes'
            [Xsel,~] = ginput(1);
            [~, idx] = min(abs(units - Xsel));
            fitRatesY(idx) = NaN;
            removedY(idx) = true;
        case 'No'
            continue
        otherwise
            done = true;
    end
end

% ---- TF High50 selection (YLED) ----
disp('Select PEAK then TAIL on YLED curve (along the curve)');
[XYLED,YYLED] = ginput(2);
TuningData(unit,3) = XYLED(1);
TuningData(unit,4) = (XYLED(2)-XYLED(1))/2 + XYLED(1);
MaxEvoked(2,2)     = YYLED(1);

% ---- AUC (YLED) ----
if ~isempty(C_YLED)
    AUC(unit,4) = sum(C_YLED - min(C_YLED));
else
    AUC(unit,4) = NaN;
end

% ---- Spontaneous activity (append for this unit) ----
spontT(:,1) = data(NLED).spontTF(:,unit);
spontT(:,2) = data(YLED).spontTF(:,unit);
if exist('spont','var')
    spont = cat(1, spont, spontT);
else
    spont = spontT;
end

%% =================== OVERLAY ===================
figOL = figure('Color','w'); hold on

% NLED
hNData = errorbar(units, data(NLED).sumTF(:,unit)', data(NLED).TFSterr(:,unit), ...
    '.k', 'MarkerSize', 15, 'DisplayName', 'NLED data');
if ~isempty(C_NLED)
    plot(A_NLED, C_NLED, 'k', 'LineWidth', 1.5, 'DisplayName', 'NLED fit');
end
if any(removedN)
    plot(units(removedN), fitRates0(removedN), 'x', 'Color', [1 .5 0], ...
        'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'NLED outliers');
end

% YLED
hYData = errorbar(units, data(YLED).sumTF(:,unit)', data(YLED).TFSterr(:,unit), ...
    '.b', 'MarkerSize', 15, 'DisplayName', 'YLED data');
if ~isempty(C_YLED)
    plot(A_YLED, C_YLED, 'b', 'LineWidth', 1.5, 'DisplayName', 'YLED fit');
end
if any(removedY)
    plot(units(removedY), fitRatesY0(removedY), 'xr', 'MarkerSize', 10, ...
        'LineWidth', 2, 'DisplayName', 'YLED outliers');
end

set(gca,'XScale','log');                 
xlim([0.05 max(units)+2]);               
xlabel('Temporal Frequency (Hz)');
ylabel('Spikes/s');
title(['Overlay: TF Fits for Unit ', num2str(unit)]);
legend('Location','best'); grid on; box off;

%% =================== TEXT SUMMARY ===================
TFHigh50_NLED = TuningData(unit,2);
TFHigh50_YLED = TuningData(unit,4);
fprintf('\n===== Quick Summary: Unit %d (A/B/C = %d) =====\n', unit, AorB);
fprintf('NLED: Peak TF = %.4g Hz, TF High50 = %.4g Hz\n', TuningData(unit,1), TFHigh50_NLED);
fprintf('YLED: Peak TF = %.4g Hz, TF High50 = %.4g Hz\n', TuningData(unit,3), TFHigh50_YLED);
if any(removedN)
    fprintf('NLED outliers removed at TFs: %s\n', sprintf(' %.4g', units(removedN)));
else
    fprintf('NLED outliers removed at TFs: none\n');
end
if any(removedY)
    fprintf('YLED outliers removed at TFs: %s\n', sprintf(' %.4g', units(removedY)));
else
    fprintf('YLED outliers removed at TFs: none\n');
end
fprintf('AUC (NLED) = %.4g, AUC (YLED) = %.4g\n', AUC(unit,3), AUC(unit,4));
fprintf('===============================================\n\n');
