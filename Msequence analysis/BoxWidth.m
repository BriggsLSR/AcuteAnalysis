
[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

for r = 1:length(data)
pixSize = 0.0383;
viewDist(r) = str2double(data(r).results{6,2});
PixPerDeg = (viewDist(r) * tand(1))/pixSize;
gridWidth(r) = str2double(data(r).results{3,2});
boxWidth(r) = gridWidth(r) / 16;
boxWidthPix(r) = boxWidth(r) * PixPerDeg;
BoxData(r,:) = [viewDist(r) gridWidth(r) boxWidthPix(r)];
data(r).BoxData(r,:) = BoxData(r,:);
end

save([path datafile],'data','filelist','channels','-mat')

BoxData