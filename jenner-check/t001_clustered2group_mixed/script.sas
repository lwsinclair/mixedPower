/*
 * Derived from inst/sas/clusterRandomizedExamples.sas
 * Tests the clustered2Group macro from the mixedPower package.
 *
 * The mixedPower package validates power calculations for linear mixed
 * models by running PROC MIXED on simulated data. This bundle exercises
 * the 2-group cluster randomized design macro with Kenward-Roger DDF.
 *
 * Mock data: 2 treatment groups, 3 clusters each, cluster size 5.
 */

* Define the 2-group cluster randomized mixed model macro;
* (from inst/sas/clusterRandomizedExamples.sas);
%macro clustered2Group(datasetName);
    proc mixed data=&datasetName;
        model y = trt1 trt2 / noint solution ddfm=kr;
        random int / subject=clusterID;
        by setID;
        contrast "2 group main effect" trt1 1 trt2 -1;
    run;
%mend;

* Create mock cluster randomized data (2 groups x 3 clusters x 5 obs);
data clusterMock;
    call streaminit(42);
    setID = 1;
    * Treatment group 1: clusters 1-3;
    do clusterID = 1 to 3;
        do obs = 1 to 5;
            trt1 = 1; trt2 = 0;
            y = 10 + 0.5*ranuni(0) + 0.3*ranuni(0);
            output;
        end;
    end;
    * Treatment group 2: clusters 4-6;
    do clusterID = 4 to 6;
        do obs = 1 to 5;
            trt1 = 0; trt2 = 1;
            y = 9.7 + 0.5*ranuni(0) + 0.3*ranuni(0);
            output;
        end;
    end;
    drop obs;
run;

proc print data=clusterMock(obs=10);
    title "Cluster Randomized Mock Data (first 10 obs)";
run;

%clustered2Group(clusterMock);
