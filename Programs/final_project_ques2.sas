DM 'odsresults; clear' continue;
DM 'odsresults' continue;
DM 'Clear log' continue;
ods graphics on;
ods word file="Z:\Desktop\PM511A\Final_Project\REPORTS\Final_Project_question2.docx";
libname dir 'Z:\Desktop\PM511A\Final_Project\DATA';
data SBP_data;
    set dir.final_100;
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
/* Creating Dummy Variables*/
data SBP_enc;
    set SBP_rn;

	*gender, female = 2 as reference;
    male = (sex = 1);

	*race, white = 3 taken as reference; 
    race_mexam = (race = 1);
    race_othhis = (race = 2);
    race_black = (race = 4);
	race_asian = (race = 6);
	race_other = (race = 7);

	*housing, home owned =1 as reference;
    home_rent = (home = 2);
	home_other = (home = 3);

	*smoking status, no = 2 as reference;
	smk_yes = (smk = 1);

	label male="Male" 
          race_mexam="Mexican American" race_othhis="Other Hispanic" 
          race_black="Non-Hispanic Black" race_asian="Non-Hispanic Asian" 
          race_other="Other Race"
          home_rent="Rented" home_other="Other Housing"
          smk_yes="Smoker (Yes)";
run;
proc contents data = SBP_enc;
run;

/*Question 2: Preliminary Analysis of Association between 
SBP & Blood Lead Conc., Age, Sex, Race/Ethnicity, BMI, Smoking Status, Cholesterol and Housing*/ 
/* Continuous Variables */
*lead;
ods output ParameterEstimates = pe_lead;
proc reg data=SBP_enc plots=none;
    model sbp = lead / clb;
    title "SBP vs Lead";
run;
quit; 
*age;
ods output ParameterEstimates = pe_age;
proc reg data=SBP_enc plots=none;
    model sbp = age / clb;
    title "SBP vs Age";
run;
quit;
*bmi;
ods output ParameterEstimates = pe_bmi;
proc reg data=SBP_enc plots=none;
    model sbp = bmi / clb;
    title "SBP vs BMI";
run; 
quit;
ods output ParameterEstimates = pe_chol;
*cholesterol;
proc reg data=SBP_enc plots=none;
    model sbp = chol_tot / clb;
    title "SBP vs Cholesterol";
run; 
quit;

/* Categorical Variables */
*gender;
ods output ParameterEstimates = pe_sex;
proc reg data=SBP_enc plots=none;
    model sbp = male / clb;
    title "Unadjusted: SBP vs Sex";
run;
quit; 
*race;
ods output ParameterEstimates = pe_race;
proc reg data=SBP_enc plots=none;
    model sbp = race_mexam race_othhis race_black race_asian race_other / clb;
    title "SBP vs Race/Ethnicity";
run;
quit; 
*smoking status;
ods output ParameterEstimates = pe_smk;
proc reg data=SBP_enc plots=none;
    model sbp = smk_yes / clb;
    title "Unadjusted: SBP vs Smoking status";
run;
quit; 
*housing status;
ods output ParameterEstimates = pe_home;
proc reg data=SBP_enc plots=none;
    model sbp = home_rent home_other / clb;
    title "SBP vs Housing status";
run; 
quit;

*compiling in a table;
data Table2_Final;
    set pe_lead pe_age pe_bmi pe_chol pe_sex pe_race pe_smk pe_home;
    *removing intercept;
    if Variable ne 'Intercept';
    keep Variable Label Estimate LowerCL UpperCL Probt;
run;

proc print data=Table2_Final label noobs;
    title "Table 2. Associations of each variable with Systolic Blood Pressure (Without Adjusting)";
    var Label Estimate LowerCL UpperCL Probt;
    label Label="Variable" 
          Estimate="Slope Coefficient" 
          LowerCL="95% CI Lower" 
          UpperCL="95% CI Upper" 
          Probt="P-Value";
run;

ods word close;
ods graphics off;
