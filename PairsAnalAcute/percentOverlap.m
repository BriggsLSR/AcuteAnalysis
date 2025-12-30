function [overlapResults]=percentOverlap(RFpairinfo, data)

% [Cx,ia,ib] = intersect(RFpairinfo.LGNRFpixXN,RFpairinfo.LGN2RFpixXN);
% [Cy,ia,ib] = intersect(RFpairinfo.LGNRFpixYN,RFpairinfo.LGN2RFpixYN);
% pixOverlapN=length(Cx)*length(Cy);
% overlapResults(1,1)=(pixOverlapN)/(length(RFpairinfo.LGNRFpixXN)*length(RFpairinfo.LGNRFpixYN));
[X1,Y1] = meshgrid(RFpairinfo.LGNRFpixYY,RFpairinfo.LGNRFpixXY);
[X2,Y2] = meshgrid(RFpairinfo.LGN2RFpixXY,RFpairinfo.LGN2RFpixYY);
for p=1:length(X1)*length(Y1)
    LGNpix1(p,:)=[X1(p), Y1(p)];
end
    LGNpix1=LGNpix1(RFpairinfo.LGNRFpix,:);

for q=1:length(X2)*length(Y2)
    LGNpix2(q,:)=[X2(q), Y2(q)];
end
 LGNpix2=LGNpix2(RFpairinfo.LGN2RFpix,:);

[C,ia, ib]= intersect(LGNpix1, LGNpix2, 'rows');
pixOverlap=length(C);
overlapResults.percent1=pixOverlap/(length(LGNpix1(:,1))); %as proportion of 1st neuron
overlapResults.percent2=pixOverlap/(length(LGNpix2(:,1))); %as proportion of 2nd neuron

%deg per pixel: 
gridsizeNLED=str2num(data(1).results{3,2});
gridsizeYLED=str2num(data(2).results{3,2});
degPPN=gridsizeNLED/61;
%degPPY=gridsizeYLED/61;
%overlapResults(2,1)=RFpairinfo.DistN*degPPN;
overlapResults.distDegrees=RFpairinfo.DistY*degPPN;
%overlapResults(3,1)=pixOverlapN*degPPN;
overlapResults.overlapDegrees2=pixOverlap*degPPN;

figure
scatter(LGNpix1(:,1), LGNpix1(:,2), 'o', 'markerfacecolor' , 'r', 'markerfacealpha', .5 )
hold on 
scatter(LGNpix2(:,1), LGNpix2(:,2), 'o', 'markerfacecolor' , 'c', 'markerfacealpha', .5)
legend('LGN cell 1', 'LGN cell 2')
axis([0 61 0 61])
set ( gca, 'ydir', 'reverse' )
title('RF overlap')

