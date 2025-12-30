
%If I did this correctly, this should plot the average waveforms for units
%in a data structure. It creates a different figure for each file. 
%Double-check the number of units in the mnwaveformAs/Bs matrix- 
%sometimes the numbers don't correspond to the actual unit numbers.  -AJM

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

for p=1:length(data)

    for k= 1:length(data(p).mnwaveformAs(:,1))
        if sum(data(p).mnwaveformAs(k,:))~=0
            figure
            x = [1:length(data(p).mnwaveformAs(k,:))];
            x = x';
            y=data(p).mnwaveformAs(k,:);
            y=y';
            waveform=fit(x,y,'smoothingspline');
            plot(waveform)
            title(['Unit ',num2str(k), 'A ', 'datafile', num2str(p)])
        end
    end
 
    if sum(data(p).unitBts(1,:))>0  %Repeat for Unit Bs 
        for k=1:length(data(p).mnwaveformBs(:,1))
            if sum(data(p).mnwaveformBs(k,:))~=0
                figure
                x = [1:length(data(p).mnwaveformBs(k,:))];
                x = x';
                y=data(p).mnwaveformBs(k,:);
                y=y';
                waveform=fit(x,y,'smoothingspline');
                plot(waveform)
                title(['Unit ',num2str(k), 'B ', 'datafile', num2str(p)])
            end
        end
    end
     if sum(data(p).unitCts(1,:))>0  %Repeat for Unit Cs 
        for k=1:length(data(p).mnwaveformCs(:,1))
            if sum(data(p).mnwaveformCs(k,:))~=0
                figure
                x = [1:length(data(p).mnwaveformCs(k,:))];
                x = x';
                y=data(p).mnwaveformCs(k,:);
                y=y';
                waveform=fit(x,y,'smoothingspline');
                plot(waveform)
                title(['Unit ',num2str(k), 'C', 'datafile', num2str(p)])
            end
        end
    end
 pause %pause if the number of figures is stressing you out and you want to stop and close some between datafiles 
end

