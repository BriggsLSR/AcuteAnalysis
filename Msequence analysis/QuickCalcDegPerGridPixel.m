pixSize = 0.0383;
%viewDist = [copy paste]
%gridSiz = [copy paste]
pixPerDeg = (viewDist * tand(1))/pixSize;
gridSizPix = gridSiz .* pixPerDeg;
out = (gridSizPix ./pixPerDeg) / 16;