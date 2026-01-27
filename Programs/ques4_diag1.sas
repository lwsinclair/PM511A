DM 'odsresults; clear' continue;
DM 'odsresults' continue;
DM 'Clear log' continue;
ods graphics on;
ods word file="Z:\Desktop\PM511A\Final_Project\REPORTS\Final_Project_question4_diagram1.docx";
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
proc reg data = SBP_enc;
	model SBP = lead 
				age
				male
				race_mexam race_othhis race_black race_asian race_other 
				bmi 
				home_rent home_other  
				smk_yes
				chol_tot / vif tol;
    output out = modeltest
		        r = resid        
				p = pred;		
	title "Regression - Model Diagnostics: Colliniearity"; 
run;
quit;
*residual plot;
proc sgplot data=modeltest;
    scatter x=pred y=resid;
    refline 0 / axis=y;
	title "Residual Plot: Predicted vs Residual"; 
run;

*qq plot;
proc univariate data=modeltest normal;
    var resid;
    qqplot resid / normal(mu=est sigma=est);
	title "QQ Plot of Residuals";
run;

*log model;

data SBP_enc_log;
    set SBP_enc;
    logsbp = log(sbp);
run;

proc reg data = SBP_enc_log;
	model logsbp = lead 
				age
				male
				race_mexam race_othhis race_black race_asian race_other 
				bmi 
				home_rent home_other  
				smk_yes
				chol_tot / clb;
    output out = log_model
		        r = resid        
				p = pred;		
	title "Regression after Transforming SBP (Log SBP)"; 
run;
*residual plot;
proc sgplot data=log_model;
    scatter x=pred y=resid;
    refline 0 / axis=y;
	title "Residual Plot: Predicted vs Residual"; 
run;
*qq plot;
proc univariate data=log_model normal;
    var resid;
    qqplot resid / normal(mu=est sigma=est);
	title "QQ Plot of Residuals log transformed";
run;
ods word close;
ods graphics off;
