/* Adapted from Programs/final_project_ques1.sas
   Question 1: Descriptive characteristics of the NHANES study sample.
   The original reads dir.final_100 from a local libname; here the sample
   data is supplied by autoexec.sas as work.final_100. The rename/BMI
   derivation and the PROC MEANS / PROC FREQ analysis are unchanged. */

data SBP_data;
    set final_100;
run;

/*Renaming Variables and creating BMI Variable*/
data SBP_rn;
    set SBP_data (rename=(SYSBP=sbp LEADVAL=lead AGE_ASSESS=age GENDER=sex
                          RACE_ETHN=race TOBACCO=smk HOMETYPE=home CHOL_TOT=chol_tot
                          CADMVAL=cadm CHOL_HDL=hdl HTCM=height IDNUM=id
                          POV_RATIO=pratio WTKG=weight INCOME=income
                          ROOMS=rooms SMOKERS=nsmokers));
	bmi = weight/((height/100)**2);
	label bmi = 'Body Mass Index (kg/m^2)';
run;

proc contents data = SBP_rn;
run;

/*Question 1: Descriptive Characteristics*/
proc means data=SBP_rn n mean std nmiss maxdec=2;
    var sbp lead cadm age height weight bmi rooms pratio chol_tot hdl;
    title "Table 1 Descriptive Statistics: Continuous Variables (Mean, SD, Missing)";
run;

proc freq data=SBP_rn;
    tables sex race home income smk nsmokers / missing;
    title "Table 1 Descriptive Statistics: Categorical Variables (N, %, Missing)";
run;
