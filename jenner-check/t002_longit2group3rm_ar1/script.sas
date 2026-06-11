/*
 * Derived from inst/sas/longitudinalExamples.sas
 * Tests the longit2Group3Rm macro from the mixedPower package.
 *
 * The mixedPower package validates power for longitudinal designs with
 * repeated measures and various missing data patterns. This bundle
 * exercises the 2-group, 3 repeated-measures design with AR(1) covariance.
 *
 * Mock data: 10 subjects per group, 3 time points (20 subjects total, 60 obs).
 */

* Define the 2-group, 3 repeated measures mixed model macro;
* (from inst/sas/longitudinalExamples.sas);
%macro longit2Group3Rm(datasetName);
    proc mixed data=&datasetName;
        model y = trt1_rep1 trt1_rep2 trt1_rep3
                trt2_rep1 trt2_rep2 trt2_rep3 / noint solution;
        repeated / subject=subjectID type=AR(1);
        by setID;
        contrast "time by treatment"
            trt1_rep1 1 trt1_rep2 -1 trt2_rep1 -1 trt2_rep2 1,
            trt1_rep1 1 trt1_rep3 -1 trt2_rep1 -1 trt2_rep3 1;
    run;
%mend;

* Create mock longitudinal data (2 groups x 10 subjects x 3 time points);
data longitMock;
    call streaminit(99);
    setID = 1;
    * Treatment group 1: subjects 1-10;
    do subjectID = 1 to 10;
        do rep = 1 to 3;
            trt1_rep1 = (rep=1); trt1_rep2 = (rep=2); trt1_rep3 = (rep=3);
            trt2_rep1 = 0;       trt2_rep2 = 0;       trt2_rep3 = 0;
            y = 5.0 + 0.3*(rep-1) + 0.4*ranuni(0);
            output;
        end;
    end;
    * Treatment group 2: subjects 11-20;
    do subjectID = 11 to 20;
        do rep = 1 to 3;
            trt1_rep1 = 0;       trt1_rep2 = 0;       trt1_rep3 = 0;
            trt2_rep1 = (rep=1); trt2_rep2 = (rep=2); trt2_rep3 = (rep=3);
            y = 5.5 + 0.1*(rep-1) + 0.4*ranuni(0);
            output;
        end;
    end;
    drop rep;
run;

%longit2Group3Rm(longitMock);
