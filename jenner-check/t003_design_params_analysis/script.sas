/*
 * Derived from data/clusterRandomizedParams.csv and data/longitudinalParams.csv
 * in the mixedPower package.
 *
 * The mixedPower package generates these parameter tables in R to define
 * the full factorial design space for the power study. This bundle reads
 * a representative sample of each and summarizes the parameter distributions.
 */

* Load a sample of cluster randomized design parameters;
* (from data/clusterRandomizedParams.csv);
data clusterParams;
    infile datalines delimiter=',' dsd missover firstobs=1;
    input missingPercent clusterSize perGroupN targetPower
          sigmaSq icc numGroups betaScale;
    label missingPercent = "Missing %"
          clusterSize    = "Cluster Size"
          perGroupN      = "Per-Group N"
          targetPower    = "Target Power";
    datalines;
0,50,40,0.2,2,0.04,2,0.0857863973512316
0.2,50,40,0.2,2,0.04,2,0.0874333903402875
0.4,50,40,0.2,2,0.04,2,0.0898503876195848
0,50,40,0.5,2,0.04,2,0.150765908406073
0.2,50,40,0.5,2,0.04,2,0.153734888434041
0.4,50,40,0.5,2,0.04,2,0.158007905458362
0,50,40,0.8,2,0.04,2,0.215557587427683
0.2,50,40,0.8,2,0.04,2,0.21971780160775
0.4,50,40,0.8,2,0.04,2,0.225828686797177
0,50,40,0.2,2,0.1,2,0.121073321266391
0.2,50,40,0.2,2,0.1,2,0.122203329844568
0.4,50,40,0.2,2,0.1,2,0.123970403614076
0,50,40,0.5,2,0.1,2,0.212894253160278
0.2,50,40,0.5,2,0.1,2,0.214881545454765
0.4,50,40,0.5,2,0.1,2,0.217989092418009
0,50,40,0.8,2,0.1,2,0.304331219918702
0.2,50,40,0.8,2,0.1,2,0.30715520151991
0.4,50,40,0.8,2,0.1,2,0.311606395661085
0,50,40,0.2,2,0.2,2,0.163810653698027
0.2,50,40,0.2,2,0.2,2,0.164572982510905
0.4,50,40,0.2,2,0.2,2,0.165784066976692
0,50,40,0.5,2,0.2,2,0.28802765921154
0.2,50,40,0.5,2,0.2,2,0.289365906589601
0.4,50,40,0.5,2,0.2,2,0.291492155633474
;
run;

* Load a sample of longitudinal design parameters;
* (from data/longitudinalParams.csv);
data longitudinalParams;
    infile datalines delimiter=',' dsd missover firstobs=1;
    input monotone maxObservations missingPercent perGroupN targetPower
          rho delta sigmaSq numGroups covariance $ missingType $ betaScale;
    datalines;
1,5,0,50,0.2,0.4,1,1,2,AR(1),monotone,0.309532922403263
0,5,0,50,0.2,0.4,1,1,2,AR(1),non-monotone,0.309532922403263
1,5,0.2,50,0.2,0.4,1,1,2,AR(1),monotone,0.311580164983877
0,5,0.2,50,0.2,0.4,1,1,2,AR(1),non-monotone,0.318053395584207
1,5,0.4,50,0.2,0.4,1,1,2,AR(1),monotone,0.313889492230601
0,5,0.4,50,0.2,0.4,1,1,2,AR(1),non-monotone,0.327539024161961
1,5,0,50,0.5,0.4,1,1,2,AR(1),monotone,0.506160490925166
0,5,0,50,0.5,0.4,1,1,2,AR(1),non-monotone,0.506160490925166
1,5,0.2,50,0.5,0.4,1,1,2,AR(1),monotone,0.50950743989235
0,5,0.2,50,0.5,0.4,1,1,2,AR(1),non-monotone,0.5200906220982
1,5,0.4,50,0.5,0.4,1,1,2,AR(1),monotone,0.513282919550003
0,5,0.4,50,0.5,0.4,1,1,2,AR(1),non-monotone,0.535634769204653
;
run;

* Summarize cluster randomized design parameters;
proc means data=clusterParams n mean min max;
    var missingPercent clusterSize perGroupN targetPower sigmaSq icc betaScale;
    title "Cluster Randomized Design Parameters (sample)";
run;

* Count designs by group count and target power;
proc freq data=clusterParams;
    tables numGroups * targetPower / nocum nopercent;
    title "Cluster Randomized: Designs by Group Count and Target Power";
run;

* Summarize longitudinal design parameters;
proc means data=longitudinalParams n mean min max;
    var missingPercent maxObservations perGroupN targetPower rho sigmaSq betaScale;
    title "Longitudinal Design Parameters (sample)";
run;
