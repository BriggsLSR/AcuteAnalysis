%This grabs the spike counts and times from a pre-existing data
%structure and puts it into a structure "S" to be used by Robbe Goris's
%"runAnalysis" code. This only grabs TF data assuming that they are in rows
%7 (nled) and 8 (yled) of data structure. Edit the 'k' values if your
%structure is formatted differently. Be sure to save S at the end (right
%click, then save). 

%For non opto data, only use nled. 

% numRepeats=data(7).results1{3,2};
trialDur=[];
spikeTimes={};
spikeCounts=[];
gratts=[];
grattstemp=[];

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);
name = 'Info';
prompt = {'LED (0=nled, 1=yled)', 'A or B? (0=A, 1=B, 2=C)', 'Unit?'};
numlines = 1;
defaultparams = {'0', '0', '1'};
params = inputdlg(prompt,name,numlines,defaultparams);
LED = str2double(params{1});
AorB = str2double(params{2});
Unit=str2double(params{3}); 
% 
<<<<<<< .mine
% if LED==0
   %  k=7; % make sure to change k if not doing TF variance analysis
% else
    % k=8;
 %end
num=4; % change when doing variance analysis other than TF, 4 for TF, 3 for SF
||||||| .r411
% if LED==0
%     k=7; % make sure to change k if not doing TF variance analysis
% else
%     k=8;
% end
num=3; % change when doing variance analysis other than TF
=======
 %if LED==0
     %k=4; % make sure to change k if not doing TF variance analysis
 %else
    % k=8;
 %end
num=4; % change if not doing TF tuning
>>>>>>> .r414
if AorB==0
%%Unit As 
%for k=8 %needed loop when TF was in multiple sessions
    %Get Trial durations
<<<<<<< .mine
     %num=k;
     %for i=1:length(data(num).trialstartts)
           %trialDur=[trialDur, data(num).trialendts(i)-data(num).trialstartts(i)];
           %trialDur=[trialDur,2];
     %end
||||||| .r411
%     num=k;
%     for i=1:length(data(num).trialstartts)
%         trialDur=[trialDur, data(num).trialendts(i)-data(num).trialstartts(i)];
%         %trialDur=[trialDur,2];
%     end
=======
     %num=k;
     %for i=1:length(data(num).trialstartts)
         %trialDur=[trialDur, data(num).trialendts(i)-data(num).trialstartts(i)];
         %trialDur=[trialDur,2];
     %end
>>>>>>> .r414
    %Get Trial Times for which Stim was present
    %Get first grating stamp for each trial 
    %Get Trial dur based on first time stamp and trial end time stamp
    for i=1:length(data(num).trialstartts)
        grattstemp=[];
        grattstemp=find(data(num).gratcyclets(:,1)>data(num).trialstartts(i)& data(num).gratcyclets(:,1)<data(num).trialendts(i));
        gratts(i)=data(num).gratcyclets(grattstemp(1));
        %grattsend(i)=data(num).gratcyclets(grattstemp(end), Unit);
        trialDur=[trialDur, data(num).trialendts(i)-gratts(i)];
    end
    
       
    %Get Spike Times during each trial
    m=length(spikeTimes);
    for  i=1:length(data(num).trialstartts)
        a=find(data(num).unitAts(:,Unit)>gratts(i)& data(num).unitAts(:,Unit)<(data(num).trialendts(i)));
        for j=1:length(a)
            b=data(num).unitAts(a,Unit);
        end
        spikeTimes{i+m,1}=b;
        
    end
    
    %Get Spike Counts during each trial
    
    for  i=m+1:length(spikeTimes)
        spikeCounts(i)=length(spikeTimes{i,1});
    end
%end

elseif AorB==1
%%for unit bs 
%for k=9
     %Get Trial Times for which Stim was present
    %Get first grating stamp for each trial 
    %Get Trial dur based on first time stamp and trial end time stamp
    for i=1:length(data(num).trialstartts)
        grattstemp=[];
        grattstemp=find(data(num).gratcyclets(:,1)>data(num).trialstartts(i)& data(num).gratcyclets(:,1)<data(num).trialendts(i));
        gratts(i)=data(num).gratcyclets(grattstemp(1));
        %grattsend(i)=data(num).gratcyclets(grattstemp(end), Unit);
        trialDur=[trialDur, data(num).trialendts(i)-gratts(i)];
    end
    
        
    %Get Spike Times during each trial
    m=length(spikeTimes);
    for  i=1:length(data(num).trialstartts)
        a=find(data(num).unitBts(:,Unit)>gratts(i)& data(num).unitBts(:,Unit)<(data(num).trialendts(i)));
        for j=1:length(a)
            b=data(num).unitBts(a,Unit);
        end
        spikeTimes{i+m,1}=b;
        
    end
    
    %Get Spike Counts during each trial
    
    for  i=m+1:length(spikeTimes)
        spikeCounts(i)=length(spikeTimes{i,1});
    end
%end

elseif AorB==2
%%for unit cs 
%for k=8
     %Get Trial Times for which Stim was present
    %Get first grating stamp for each trial 
    %Get Trial dur based on first time stamp and trial end time stamp
      for i=1:length(data(num).trialstartts)
        grattstemp=[];
        grattstemp=find(data(num).gratcyclets(:,1)>data(num).trialstartts(i)& data(num).gratcyclets(:,1)<data(num).trialendts(i));
        gratts(i)=data(num).gratcyclets(grattstemp(1));
        %grattsend(i)=data(num).gratcyclets(grattstemp(end), Unit);
        trialDur=[trialDur, data(num).trialendts(i)-gratts(i)];
    end
    
        
    %Get Spike Times during each trial
    m=length(spikeTimes);
    for  i=1:length(data(num).trialstartts)
        a=find(data(num).unitCts(:,Unit)>gratts(i)& data(num).unitCts(:,Unit)<( data(num).trialendts(i)));
        for j=1:length(a)
            b=data(num).unitCts(a,Unit);
        end
        spikeTimes{i+m,1}=b;
        
    end
    
    %Get Spike Counts during each trial
    
    for  i=m+1:length(spikeTimes)
        spikeCounts(i)=length(spikeTimes{i,1});
    end
end
%end

<<<<<<< .mine
condVec=[1.0000,1.4678,2.1544,3.1623,4.6416,6.8129,10.0000,14.6780,21.5443,31.6228]; %% TF
%condVec=[0.0100,0.1756,0.3411,0.5067,0.6722,0.8378,1.0033,1.1689,1.3344,1.5000];%%SF
||||||| .r411
%condVec=[1.0000,1.4678,2.1544,3.1623,4.6416,6.8129,10.0000,14.6780,21.5443,31.6228]; %% TF
condVec=[0.0100,0.1756,0.3411,0.5067,0.6722,0.8378,1.0033,1.1689,1.3344,1.5000];%%SF
=======
condVec=[1.0000,1.4678,2.1544,3.1623,4.6416,6.8129,10.0000,14.6780,21.5443,31.6228];  %%TF
%condVec=[0.0100,0.1756,0.3411,0.5067,0.6722,0.8378,1.0033,1.1689,1.3344,1.5000]; %%SF
>>>>>>> .r414
%condVec=[con units here];
%conVec is different for different tuning
numRepeats=length(trialDur)/10;
condVec=repmat(condVec,1,numRepeats);

%This is you data structure 
S.trialDur=trialDur';
S.spikeTimes=spikeTimes;
S.spikeCounts=spikeCounts;
S.condVec=condVec';
S.area=['LGN'];
disp('do not forget to save S')