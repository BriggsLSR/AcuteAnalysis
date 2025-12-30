%% TF Fitting and Interactive Outlier Removal with DoG
%% Reports only: R^2 (GoF) and AUC after outlier removal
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
name1   = 'Unit to plot';
prompt1 = {'Unit #','AorBorC (1=A,2=B,3=C)'};
defaultparams1 = {'2','1'};
params1 = inputdlg(prompt1,name1,1,defaultparams1);
unit   = str2double(params1{1});
AorB   = str2double(params1{2});
switch AorB
    case 2
        unit = unit + length(channels);
    case 3
        unit = unit + 2*length(channels);
end

% --- Initialize outputs ---
% GoF_TF: col1 = NLED R^2, col2 = YLED R^2
if ~exist('GoF_TF','var') || size(GoF_TF,2) < 2
    GoF_TF = NaN(max(unit,1),2);
end

% AUC: col3 = NLED AUC (DoG), col4 = YLED AUC (DoG)
if ~exist('AUC','var') || size(AUC,2) < 4
    AUC = NaN(max(unit,1),4);
end

%% =================== NLED INTERACTIVE (DoG + OUTLIERS) ===================
fitRates  = data(NLED).sumTF(:,unit)';   % responses
fitSterr  = data(NLED).TFSterr(:,unit);  % SEM
fitRates0 = fitRates;                    % backup to show removed points
removedN  = false(size(units));
done      = false;
A_NLED    = [];
C_NLED    = [];

figure('Color','w');
while ~done
    clf; hold on
    errorbar(units, fitRates, fitSterr, '.k', 'MarkerSize', 15);
    plot(units(removedN), fitRates0(removedN), 'x', 'Color', [1 .5 0], ...
         'MarkerSize', 10, 'LineWidth', 2);
    xlabel('Hz'); ylabel('Spikes/s');
    set(gca,'XScale','log');
    xlim([0.05 max(units)+2]);
    title(['NLED TF for Unit ', num2str(unit)]);

    % DoG fit for visualization on current non-NaN data
    valid = ~isnan(fitRates);
    if sum(valid) >= 4
        try
            [~, fitCell] = FitDifOfGaus(units(valid), fitRates(valid), 0, 3);
            if iscell(fitCell), fitOutVis = cell2mat(fitCell); else, fitOutVis = fitCell; end
            A_NLED = logspace(log10(min(units)), log10(max(units)), 300);
            C_NLED = interp1(units(valid), fitOutVis, A_NLED, 'pchip', 'extrap');
            plot(A_NLED, C_NLED, 'k', 'LineWidth', 1.5);
        catch
            warning('FitDifOfGaus (visual) failed for NLED.');
            C_NLED = []; A_NLED = [];
        end
    else
        C_NLED = []; A_NLED = [];
    end

    % --- Outlier removal UI (unchanged) ---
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

% ---- Final DoG fit + R^2 + AUC (NLED) after outlier removal ----
valid = ~isnan(fitRates);
xN = units(valid);
yN = fitRates(valid);

if numel(yN) >= 4
    try
        % Final DoG fit on cleaned data
        [~, fitCellFinal] = FitDifOfGaus(xN, yN, 0, 3);
        if iscell(fitCellFinal), yhatN = cell2mat(fitCellFinal); else, yhatN = fitCellFinal; end

        yN   = yN(:);
        yhatN = yhatN(:);
        goodN = isfinite(yN) & isfinite(yhatN);
        yN_good    = yN(goodN);
        yhatN_good = yhatN(goodN);

        if numel(yN_good) >= 2 && var(yN_good) > 0
            SSres = sum((yN_good - yhatN_good).^2);
            SStot = sum((yN_good - mean(yN_good)).^2);
            R2_NLED = 1 - SSres / SStot;
        else
            R2_NLED = NaN;
        end
        GoF_TF(unit,1) = R2_NLED;

        % AUC from DoG curve over dense TF grid
        A_NLED = logspace(log10(min(units)), log10(max(units)), 300);
        C_NLED = interp1(xN, yhatN, A_NLED, 'pchip', 'extrap');
        AUC(unit,3) = sum(C_NLED - min(C_NLED));

    catch ME
        warning('Final DoG fit failed for NLED: %s', ME.message);
        GoF_TF(unit,1) = NaN;
        AUC(unit,3)    = NaN;
    end
else
    warning('Not enough NLED points for DoG GOF/AUC calculation.');
    GoF_TF(unit,1) = NaN;
    AUC(unit,3)    = NaN;
end

%% =================== YLED INTERACTIVE (DoG + OUTLIERS) ===================
fitRatesY  = data(YLED).sumTF(:,unit)';
fitSterrY  = data(YLED).TFSterr(:,unit);
fitRatesY0 = fitRatesY;
removedY   = false(size(units));
done       = false;
A_YLED     = [];
C_YLED     = [];

figure('Color','w');
while ~done
    clf; hold on
    errorbar(units, fitRatesY, fitSterrY, '.b', 'MarkerSize', 15);
    plot(units(removedY), fitRatesY0(removedY), 'xr', 'MarkerSize', 10, ...
         'LineWidth', 2);
    xlabel('Hz'); ylabel('Spikes/s');
    set(gca,'XScale','log');
    xlim([0.05 max(units)+2]);
    title(['YLED TF for Unit ', num2str(unit)]);

    % DoG fit for visualization
    validY = ~isnan(fitRatesY);
    if sum(validY) >= 4
        try
            [~, fitCellY] = FitDifOfGaus(units(validY), fitRatesY(validY), 0, 3);
            if iscell(fitCellY), fitOutYVis = cell2mat(fitCellY); else, fitOutYVis = fitCellY; end
            A_YLED = logspace(log10(min(units)), log10(max(units)), 300);
            C_YLED = interp1(units(validY), fitOutYVis, A_YLED, 'pchip', 'extrap');
            plot(A_YLED, C_YLED, 'b', 'LineWidth', 1.5);
        catch
            warning('FitDifOfGaus (visual) failed for YLED.');
            C_YLED = []; A_YLED = [];
        end
    else
        C_YLED = []; A_YLED = [];
    end

    % --- Outlier removal UI (unchanged) ---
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

% ---- Final DoG fit + R^2 + AUC (YLED) after outlier removal ----
validY = ~isnan(fitRatesY);
xY = units(validY);
yY = fitRatesY(validY);

if numel(yY) >= 4
    try
        [~, fitCellYFinal] = FitDifOfGaus(xY, yY, 0, 3);
        if iscell(fitCellYFinal), yhatY = cell2mat(fitCellYFinal); else, yhatY = fitCellYFinal; end

        yY    = yY(:);
        yhatY = yhatY(:);
        goodY = isfinite(yY) & isfinite(yhatY);
        yY_good    = yY(goodY);
        yhatY_good = yhatY(goodY);

        if numel(yY_good) >= 2 && var(yY_good) > 0
            SSresY = sum((yY_good - yhatY_good).^2);
            SStotY = sum((yY_good - mean(yY_good)).^2);
            R2_YLED = 1 - SSresY / SStotY;
        else
            R2_YLED = NaN;
        end
        GoF_TF(unit,2) = R2_YLED;

        A_YLED = logspace(log10(min(units)), log10(max(units)), 300);
        C_YLED = interp1(xY, yhatY, A_YLED, 'pchip', 'extrap');
        AUC(unit,4) = sum(C_YLED - min(C_YLED));

    catch ME
        warning('Final DoG fit failed for YLED: %s', ME.message);
        GoF_TF(unit,2) = NaN;
        AUC(unit,4)    = NaN;
    end
else
    warning('Not enough YLED points for DoG GOF/AUC calculation.');
    GoF_TF(unit,2) = NaN;
    AUC(unit,4)    = NaN;
end

% ---- Spontaneous activity (append for this unit; unchanged) ----
spontT(:,1) = data(NLED).spontTF(:,unit);
spontT(:,2) = data(YLED).spontTF(:,unit);
if exist('spont','var')
    spont = cat(1, spont, spontT);
else
    spont = spontT;
end

%% =================== OVERLAY FIGURE (optional) ===================
figOL = figure('Color','w'); hold on

% NLED
errorbar(units, data(NLED).sumTF(:,unit)', data(NLED).TFSterr(:,unit), ...
    '.k', 'MarkerSize', 15, 'DisplayName', 'NLED data');
if ~isempty(C_NLED)
    plot(A_NLED, C_NLED, 'k', 'LineWidth', 1.5, 'DisplayName', 'NLED DoG');
end
if any(removedN)
    plot(units(removedN), fitRates0(removedN), 'x', 'Color', [1 .5 0], ...
        'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'NLED outliers');
end

% YLED
errorbar(units, data(YLED).sumTF(:,unit)', data(YLED).TFSterr(:,unit), ...
    '.b', 'MarkerSize', 15, 'DisplayName', 'YLED data');
if ~isempty(C_YLED)
    plot(A_YLED, C_YLED, 'b', 'LineWidth', 1.5, 'DisplayName', 'YLED DoG');
end
if any(removedY)
    plot(units(removedY), fitRatesY0(removedY), 'xr', 'MarkerSize', 10, ...
        'LineWidth', 2, 'DisplayName', 'YLED outliers');
end

set(gca,'XScale','log');
xlim([0.05 max(units)+2]);
xlabel('Temporal Frequency (Hz)');
ylabel('Spikes/s');
title(['Overlay: TF DoG Fits for Unit ', num2str(unit)]);
legend('Location','best'); grid on; box off;

%% =================== TEXT SUMMARY: R^2 + AUC ONLY ===================
fprintf('\n===== DoG TF Summary: Unit %d (A/B/C = %d) =====\n', unit, AorB);
fprintf('NLED: R^2 (DoG) = %.4g, AUC = %.4g\n', GoF_TF(unit,1), AUC(unit,3));
fprintf('YLED: R^2 (DoG) = %.4g, AUC = %.4g\n', GoF_TF(unit,2), AUC(unit,4));
fprintf('===============================================\n\n');
