%% SF Fitting and Interactive Outlier Removal + AUC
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

% --- Define SF units (log-spaced) ---
units = [0.010000000000000,0.175555555555556,0.341111111111111,0.506666666666667,0.672222222222222,0.837777777777778,1.003333333333333,1.168888888888889,1.334444444444445,1.500000000000000];

% --- Find NLED and YLED indices (first two non-empty SF entries) ---
SFrows = false(1, length(data));
for r = 1:length(data)
    SFrows(r) = ~isempty(data(r).sumSF);
end
temp = find(SFrows);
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
fitRates  = data(NLED).sumSF(:,unit)';
fitSterr  = data(NLED).SFSterr(:,unit);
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
    title(['NLED SF for Unit ', num2str(unit)]);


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

% ---- AUC (NLED) ----
if ~isempty(C_NLED)
    AUC(unit,3) = sum(C_NLED - min(C_NLED));
else
    AUC(unit,3) = NaN;
end

% ---- Peak SF (NLED) ----
if ~isempty(C_NLED) && ~isempty(A_NLED)
    disp('Click on the preferred SF (NLED) in the tuning curve figure...');
    [xN, ~] = ginput(1);
    % snap to closest SF in the smooth fit grid
    [~, ixN] = min(abs(A_NLED - xN));
    TuningData(unit,1) = A_NLED(ixN);
else
    % fallback: use max of the non-NaN data points if fit failed
    validN = ~isnan(fitRates0) & ~removedN;
    if any(validN)
        [~, ixN] = max(fitRates0(validN));
        sfListN = units(validN);
        TuningData(unit,1) = sfListN(ixN);
    else
        TuningData(unit,1) = NaN;
    end
end

%% =================== YLED INTERACTIVE ===================
fitRatesY  = data(YLED).sumSF(:,unit)';
fitSterrY  = data(YLED).SFSterr(:,unit);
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
    title(['YLED SF for Unit ', num2str(unit)]);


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

% ---- AUC (YLED) ----
if ~isempty(C_YLED)
    AUC(unit,4) = sum(C_YLED - min(C_YLED));
else
    AUC(unit,4) = NaN;
end

% ---- Peak SF (YLED) ----
if ~isempty(C_YLED) && ~isempty(A_YLED)
    disp('Click on the preferred SF (YLED) in the tuning curve figure...');
    [xY, ~] = ginput(1);
    % snap to closest SF in the smooth fit grid
    [~, ixY] = min(abs(A_YLED - xY));
    TuningData(unit,3) = A_YLED(ixY);
else
    % fallback: use max of the non-NaN data points if fit failed
    validY = ~isnan(fitRatesY0) & ~removedY;
    if any(validY)
        [~, ixY] = max(fitRatesY0(validY));
        sfListY = units(validY);
        TuningData(unit,3) = sfListY(ixY);
    else
        TuningData(unit,3) = NaN;
    end
end

% ---- Spontaneous activity (append for this unit) ----
spontT(:,1) = data(NLED).spontSF(:,unit);
spontT(:,2) = data(YLED).spontSF(:,unit);
if exist('spont','var')
    spont = cat(1, spont, spontT);
else
    spont = spontT;
end

%% =================== OVERLAY ===================
figOL = figure('Color','w'); hold on

% NLED
hNData = errorbar(units, data(NLED).sumSF(:,unit)', data(NLED).SFSterr(:,unit), ...
    '.k', 'MarkerSize', 15, 'DisplayName', 'NLED data');
if ~isempty(C_NLED)
    plot(A_NLED, C_NLED, 'k', 'LineWidth', 1.5, 'DisplayName', 'NLED fit');
end
if any(removedN)
    plot(units(removedN), fitRates0(removedN), 'x', 'Color', [1 .5 0], ...
        'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'NLED outliers');
end

% YLED
hYData = errorbar(units, data(YLED).sumSF(:,unit)', data(YLED).SFSterr(:,unit), ...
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
xlabel('Spatial Frequency (Hz)');
ylabel('Spikes/s');
title(['Overlay: SF Fits for Unit ', num2str(unit)]);
legend('Location','best'); grid on; box off;

%% =================== TEXT SUMMARY ===================
fprintf('\n===== Quick Summary: Unit %d (A/B/C = %d) =====\n', unit, AorB);
fprintf('NLED: Peak SF = %.4g Hz', TuningData(unit,1));
fprintf('YLED: Peak SF = %.4g Hz', TuningData(unit,3));
if any(removedN)
    fprintf('NLED outliers removed at SFs: %s\n', sprintf(' %.4g', units(removedN)));
else
    fprintf('NLED outliers removed at SFs: none\n');
end
if any(removedY)
    fprintf('YLED outliers removed at SFs: %s\n', sprintf(' %.4g', units(removedY)));
else
    fprintf('YLED outliers removed at SFs: none\n');
end
fprintf('AUC (NLED) = %.4g, AUC (YLED) = %.4g\n', AUC(unit,3), AUC(unit,4));
fprintf('===============================================\n\n');
