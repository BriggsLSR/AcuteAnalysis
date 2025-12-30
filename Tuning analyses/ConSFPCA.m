%this opens up the ConSF data structures for that you've already analyzed
%for all cells across experiments from one hemisphere (either
%contralesional or ipsilesional) and performs PCA on full population

AllUnitsMat = [];

name = 'Enter # of sessions';
prompt = {'Recording Session to analyze'};
numlines = 1;
defaultparams = {'5'};
params = inputdlg(prompt,name,numlines,defaultparams);
numsessions = str2num(params{1});

for y = 1:numsessions

    [datafile,path] = uigetfile('Z:\Data\Student Temp Folder\Tanique\Tuning Data\');  %opens GUI which allows you to choose which datafile to analyze
    load(datafile);

    for r = 1:length(data)

        MatsPerPen = [];

        for x = 1:length(data(r).sumConSF(1,:))
            if sum(data(r).sumConSF(1:5,x)) > 0
                tempmat = data(r).sumConSF(:,x);
                MatsPerPen = cat(2,MatsPerPen,tempmat);
            end
        end

        AllUnitsMat = cat(2,AllUnitsMat,MatsPerPen);
    end
    clear data filelist channels
end

[PCAvals,score,eig] = pca(AllUnitsMat);

STA = mean(AllUnitsMat,2);
figure
imagesc(interp2(reshape(STA,[5 5])));

figure
subplot(2,3,1),imagesc(interp2(PCAvals));
for r = 2:6
    subplot(2,3,r),imagesc(interp2(reshape(score(:,r-1),[5 5])))
    hold on
end

figure
plot(eig)
