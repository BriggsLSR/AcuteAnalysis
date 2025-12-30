CBsize = Data(cluster1,1);
CBsize(1:25,2) = Data(cluster2,1);
CBsize(1:30,3) = Data(cluster3,1);
CBsize(find(CBsize==0)) = NaN;
[p,table,stats] = kruskalwallis(CBsize)

multcompare(stats)

%if you have real zeros in your stats matrix:
BDL5(26:end,2) = NaN;
BDL5(31:end,3) = NaN;