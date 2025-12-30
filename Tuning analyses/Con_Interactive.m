% Con
clear all
[datafile,path] = uigetfile('Z:\Data\Acute\Ferrets\DataFolders\NPX work\Matlab data structures\');
load(datafile);
name = 'Data type and structure numbers';
prompt = {'NPX(1) or PL2(2)?','GoodUnits'};
numlines = 1;
defaultparams = {'1','[1]'};
params = inputdlg(prompt,name,numlines,defaultparams);
NPXorPL2 = str2num(params{1});
LEDrs = [1,2];
GoodUnits = str2num(params{2});

if NPXorPL2 == 1
    data = npxTuningData;
end
AUC = [];
TuningData = [];
spont = [];

% X axis: contrast levels (in %)
units = [1,1.668100537200059,2.782559402207125,4.641588833612778,7.742636826811269, ...
         12.915496650148840,21.544346900318835,35.938136638046274,59.948425031894090,100];

NLED = LEDrs(1);
YLED = LEDrs(2);

weights = ones(1,10);

for a = 1:length(GoodUnits)
    i = GoodUnits(a);

    % ---------- NLED & YLED raw data ----------
    fitRates      = data(NLED).sumContrast(:,i)';   % NLED rates
    fitSterr      = data(NLED).conSterr(:,i);       % NLED SEM
    fitRates0     = fitRates;                       % preserve original for plotting outliers
    removedN      = false(size(units));             % NLED outlier flags

    fitRatesYLED  = data(YLED).sumContrast(:,i)';   % YLED rates
    fitSterrYLED  = data(YLED).conSterr(:,i);       % YLED SEM
    fitRatesYLED0 = fitRatesYLED;                   % preserve original
    removedY      = false(size(units));             % YLED outlier flags

    % ---------- Initial fits before any outlier removal ----------
    Powfit     = [];
    PowfitYLED = [];

    validN = ~isnan(fitRates);
    if any(validN)
        try
            Powfit = fit(units(validN)', fitRates(validN)', 'power2');
        catch
            Powfit = [];
        end
    end

    validY = ~isnan(fitRatesYLED);
    if any(validY)
        try
            PowfitYLED = fit(units(validY)', fitRatesYLED(validY)', 'power2');
        catch
            PowfitYLED = [];
        end
    end

    % ============================================================
    %   FIRST: SHOW BOTH CURVES + FITS (NO QUESTIONS YET)
    % ============================================================
    hFig = figure('Color','w'); hold on;

    % NLED data & fit
    errorbar(units, fitRates, fitSterr, '.k', 'MarkerSize', 15, ...
             'DisplayName', 'NLED data');
    if ~isempty(Powfit)
        hNFit = plot(Powfit, 'k');
        set(hNFit, 'Color', 'k', 'LineWidth', 1.5, 'DisplayName', 'NLED fit');
    end

    % YLED data & fit
    if YLED ~= 0
        errorbar(units, fitRatesYLED, fitSterrYLED, '.b', 'MarkerSize', 15, ...
                 'DisplayName', 'YLED data');
        if ~isempty(PowfitYLED)
            hYFit = plot(PowfitYLED, 'b');
            set(hYFit, 'Color', 'b', 'LineWidth', 1.5, 'DisplayName', 'YLED fit');
        end
    end

    xlabel('Contrast (%)');
    ylabel('Spikes/s');
    xlim([0 100]);
    % set(gca,'XScale','log');   % REMOVED
    title(['Contrast fit for unit ', num2str(i)]);
    legend('Location','best'); box off; grid on;

    % ------- NEW: ask user for Y-limits after first plot -------
    currY = ylim;
    yPromptName   = 'Y-axis limits';
    yPromptFields = {'Y min','Y max'};
    yDefaults     = {num2str(currY(1)), num2str(currY(2))};
    yAns = inputdlg(yPromptFields, yPromptName, 1, yDefaults);

    if ~isempty(yAns)
        yMin = str2double(yAns{1});
        yMax = str2double(yAns{2});
        if ~isnan(yMin) && ~isnan(yMax) && yMin < yMax
            yBounds = [yMin yMax];    % store for rest of figures for this unit
            ylim(yBounds);
        else
            yBounds = currY;          % fall back to current if bad input
        end
    else
        yBounds = currY;              % if dialog cancelled, keep current
    end
    % ----------------- end new Y-limit block --------------------

    % ============================================================
    %           N L E D   G O O D   C U R V E ?  (after plot)
    % ============================================================
    nameN = 'Good Curve NLED?';
    promptN = {'Good Curve NLED? 1 = OK as is, 0 = remove outliers'};
    paramsN = inputdlg(promptN, nameN, 1, {'1'});
    goodcurveNLED = str2double(paramsN{1});

    if goodcurveNLED == 0
        % ---- interactive outlier removal for NLED ----
        doneN = false;
        while ~doneN
            figure(hFig); clf; hold on;

            % NLED data
            errorbar(units, fitRates, fitSterr, '.k', 'MarkerSize', 15, ...
                     'DisplayName', 'NLED data');
            % NLED outliers (RED Xs)
            if any(removedN)
                plot(units(removedN), fitRates0(removedN), 'xr', ...
                     'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'NLED outliers');
            end

            % YLED data & outliers (for context only)
            if YLED ~= 0
                errorbar(units, fitRatesYLED, fitSterrYLED, '.b', 'MarkerSize', 15, ...
                         'DisplayName', 'YLED data');
                if any(removedY)
                    plot(units(removedY), fitRatesYLED0(removedY), 'x', 'Color', [1 .5 0], ...
                         'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'YLED outliers');
                end
            end

            % Refit NLED after exclusions
            validN = ~isnan(fitRates);
            if any(validN)
                try
                    Powfit = fit(units(validN)', fitRates(validN)', 'power2');
                    hNFit = plot(Powfit, 'k');
                    set(hNFit, 'Color', 'k', 'LineWidth', 1.5, 'DisplayName', 'NLED fit');
                catch
                    warning('NLED contrast fit failed for unit %d.', i);
                    Powfit = [];
                end
            end

            % Replot YLED fit (unchanged in this phase)
            if YLED ~= 0 && ~isempty(PowfitYLED)
                hYFit = plot(PowfitYLED, 'b');
                set(hYFit, 'Color', 'b', 'LineWidth', 1.5, 'DisplayName', 'YLED fit');
            end

            xlabel('Contrast (%)');
            ylabel('Spikes/s');
            xlim([0 100]);
            if exist('yBounds','var') && numel(yBounds)==2
                ylim(yBounds);
            end
            % set(gca,'XScale','log');   % REMOVED
            title(['NLED Contrast fit (outlier removal) unit ', num2str(i)]);
            legend('Location','best'); box off; grid on;

            choiceN = questdlg('Remove an outlier from NLED?', ...
                               'Exclude NLED Point', ...
                               'Yes','Done','Done');

            switch choiceN
                case 'Yes'
                    [Xsel,~] = ginput(1);
                    [~, idx] = min(abs(units - Xsel));
                    fitRates(idx) = NaN;
                    removedN(idx) = true;
                otherwise
                    doneN = true;
            end
        end
    end

    % ============================================================
    %           Y L E D   G O O D   C U R V E ?  (after NLED)
    % ============================================================
    nameY = 'Good Curve YLED?';
    promptY = {'Good Curve YLED? 1 = OK as is, 0 = remove outliers'};
    paramsY = inputdlg(promptY, nameY, 1, {'1'});
    goodcurveYLED = str2double(paramsY{1});

    if goodcurveYLED == 0 && YLED ~= 0
        % ---- interactive outlier removal for YLED ----
        doneY = false;
        while ~doneY
            figure(hFig); clf; hold on;

            % NLED data & outliers for context
            errorbar(units, fitRates, fitSterr, '.k', 'MarkerSize', 15, ...
                     'DisplayName', 'NLED data');
            if any(removedN)
                plot(units(removedN), fitRates0(removedN), 'xr', ...
                     'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'NLED outliers');
            end

            % YLED data
            errorbar(units, fitRatesYLED, fitSterrYLED, '.b', 'MarkerSize', 15, ...
                     'DisplayName', 'YLED data');
            % YLED outliers (ORANGE Xs)
            if any(removedY)
                plot(units(removedY), fitRatesYLED0(removedY), 'x', 'Color', [1 .5 0], ...
                     'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'YLED outliers');
            end

            % Refit YLED after exclusions
            validY = ~isnan(fitRatesYLED);
            if any(validY)
                try
                    PowfitYLED = fit(units(validY)', fitRatesYLED(validY)', 'power2');
                    hYFit = plot(PowfitYLED, 'b');
                    set(hYFit, 'Color', 'b', 'LineWidth', 1.5, 'DisplayName', 'YLED fit');
                catch
                    warning('YLED contrast fit failed for unit %d.', i);
                    PowfitYLED =[];
                end
            end

            % Replot NLED fit (already cleaned)
            if ~isempty(Powfit)
                hNFit = plot(Powfit, 'k');
                set(hNFit, 'Color', 'k', 'LineWidth', 1.5, 'DisplayName', 'NLED fit');
            end

            xlabel('Contrast (%)');
            ylabel('Spikes/s');
            xlim([0 100]);
            if exist('yBounds','var') && numel(yBounds)==2
                ylim(yBounds);
            end
            % set(gca,'XScale','log');   % REMOVED
            title(['YLED Contrast fit (outlier removal) unit ', num2str(i)]);
            legend('Location','best'); box off; grid on;

            choiceY2 = questdlg('Remove an outlier from YLED?', ...
                                'Exclude YLED Point', ...
                                'Yes','Done','Done');

            switch choiceY2
                case 'Yes'
                    [Xsel,~] = ginput(1);
                    [~, idx] = min(abs(units - Xsel));
                    fitRatesYLED(idx) = NaN;
                    removedY(idx) = true;
                otherwise
                    doneY = true;
            end
        end
    end

    % ============================================================
    %    FINAL FITS AFTER ANY OUTLIERS (for Naka + metrics)
    % ============================================================
    % Naka-Rushton on cleaned NLED
    validN_final = ~isnan(fitRates);
    if any(validN_final)
        [params{a}, error{a}] = fit_nakarushtsat(units(validN_final), ...
                                                 fitRates(validN_final), ...
                                                 weights(validN_final), 1);
        ConFits{a} = nakarushtsat(units, params{a});
    else
        params{a}  = [];
        error{a}   = [];
        ConFits{a} = NaN(size(units));
    end

    % Naka-Rushton on cleaned YLED
    if YLED ~= 0
        validY_final = ~isnan(fitRatesYLED);
        if any(validY_final)
            [paramsYLED{a}, errorYLED{a}] = fit_nakarushtsat(units(validY_final), ...
                                                             fitRatesYLED(validY_final), ...
                                                             weights(validY_final), 1);
            ConFitsYLED{a} = nakarushtsat(units, paramsYLED{a});
        else
            paramsYLED{a}  = [];
            errorYLED{a}   = [];
            ConFitsYLED{a} = NaN(size(units));
        end
    end

    % ============================================================
    %   FINAL OVERLAY (cleaned fits + outliers) + METRICS INPUT
    % ============================================================
    figure(hFig); clf; hold on;

    % NLED final data & outliers
    errorbar(units, fitRates, fitSterr, '.k', 'MarkerSize', 15, ...
             'DisplayName', 'NLED data');
    if any(removedN)
        plot(units(removedN), fitRates0(removedN), 'xr', ...
             'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'NLED outliers');
    end
    if ~isempty(Powfit)
        hNFit = plot(Powfit, 'k');
        set(hNFit, 'Color', 'k', 'LineWidth', 1.5, 'DisplayName', 'NLED fit');
    end

    % YLED final data & outliers
    if YLED ~= 0
        errorbar(units, fitRatesYLED, fitSterrYLED, '.b', 'MarkerSize', 15, ...
                 'DisplayName', 'YLED data');
        if any(removedY)
            plot(units(removedY), fitRatesYLED0(removedY), 'x', 'Color', [1 .5 0], ...
                 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'YLED outliers');
        end
        if ~isempty(PowfitYLED)
            hYFit = plot(PowfitYLED, 'b');
            set(hYFit, 'Color', 'b', 'LineWidth', 1.5, 'DisplayName', 'YLED fit');
        end
    end

    xlabel('Contrast (%)');
    ylabel('Spikes/s');
    xlim([0 100]);
    if exist('yBounds','var') && numel(yBounds)==2
        ylim(yBounds);
    end
    % set(gca,'XScale','log');   % REMOVED
    title(['Final contrast fits for unit ', num2str(i)]);
    legend('Location','best'); box off; grid on;

    % --------- NLED half-max metric ---------
    if ~isempty(Powfit)
        disp('Select PEAK then TAIL on NLED curve (along the curve)');
        [XNLED,YNLED] = ginput(2);
        tempN = (YNLED(2) - YNLED(1))/2 + YNLED(1);
        x_evalN = feval(Powfit, XNLED(1):XNLED(2));
        TuningData(a,1) = mean(find(x_evalN > tempN-0.1 & x_evalN < tempN+0.1));
    else
        TuningData(a,1) = 0;
    end

   % --------- YLED half-max metric ---------
    if YLED ~= 0 && ~isempty(PowfitYLED)
        disp('Select PEAK then TAIL on YLED curve (along the curve)');
        [XYLED,YYLED] = ginput(2);
        tempY = (YYLED(2) - YYLED(1))/2 + YYLED(1);
        x_evalY = feval(PowfitYLED, XYLED(1):XYLED(2));
        TuningData(a,2) = mean(find(x_evalY > tempY-0.1 & x_evalY < tempY+0.1));
    else
        TuningData(a,2) = 0;
    end

    % ---------- Spontaneous contrast activity ----------
    spontC(:,1) = data(NLED).spontContrast(:,i);
    spontC(:,2) = data(YLED).spontContrast(:,i);
    spont = cat(1, spont, spontC);

    close(hFig);
end
