DM 'odsresults; clear' continue;
DM 'odsresults' continue;
DM 'Clear log' continue;
ods graphics on;
ods word file="Z:\Desktop\PM511A\Final_Project\REPORTS\Final_Project_question4_influence.docx";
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
/* Influence Diagnostics */
proc reg data = SBP_enc;
	model SBP = lead 
				age
				male
				race_mexam race_othhis race_black race_asian race_other 
				bmi 
				home_rent home_other  
				smk_yes
				chol_tot;
    output out = modeltest_inf
		        r = resid        
				p = pred		
				student = student
		        rstudent = jackknife 
		        h = leverage        
		        cookd = cookd
				dffits = dffits_val;;
	title "Regression - Model Diagnostics: Influence"; 
run;
quit;

/* Sorting and Listing Influential Points */
*sorting based on cook's D;
proc sort data=modeltest_inf out=sorted_cookd;
    by descending cookd;
run;
proc print data=sorted_cookd(obs=5);
    var id pred resid jackknife leverage cookd dffits_val;
    title "Points with Highest Cook's D";
run;

*sorting based on Jackknife;
data modeltest_inf;
    set modeltest_inf;
    abs_jackknife = abs(jackknife);
run;
proc sort data=modeltest_inf out=sorted_jack;
    by descending abs_jackknife;
run;
proc print data=sorted_jack(obs=5);
    var id pred resid jackknife leverage cookd dffits_val;
    title "Points with Highest Jackknife Residuals";
run;

*sorting based on Leverage;
proc sort data=modeltest_inf out=sorted_lev;
    by descending leverage;
run;
proc print data=sorted_lev(obs=5);
    var id pred resid jackknife leverage cookd dffits_val;
    title "Points with Highest Leverage";
run;

*sorting based on DFFITS;
proc sort data=modeltest_inf out=sorted_dffits;
    by descending dffits_val;
run;
proc print data=sorted_dffits(obs=5);
    var id pred resid jackknife leverage cookd dffits_val;
    title "Points with Highest DFFITS";
run;
/*Transforming SBP to log SBP and refitting model*/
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
				chol_tot;
    output out = log_model_inf
		        r = resid        
				p = pred		
				student = student
		        rstudent = jackknife 
		        h = leverage        
		        cookd = cookd
				dffits=dffits_val;
	title "Regression - Model Diagnostics: Influence"; 
run;
quit;
/* Sorting and Listing Influential Points */
*sorting based on cook's D;
proc sort data=log_model_inf out=sorted_cookd;
    by descending cookd;
run;
proc print data=sorted_cookd(obs=5);
    var id pred resid jackknife leverage cookd dffits_val;
    title "Points with Highest Cook's D";
run;

*sorting based on Jackknife;
data log_model_inf_jack;
    set log_model_inf;
    abs_jackknife = abs(jackknife);
run;
proc sort data=log_model_inf_jack out=sorted_jack;
    by descending abs_jackknife;
run;
proc print data=sorted_jack(obs=5);
    var id pred resid jackknife leverage cookd dffits_val;
    title "Points with Highest Jackknife Residuals";
run;

*sorting based on Leverage;
proc sort data=log_model_inf out=sorted_lev;
    by descending leverage;
run;
proc print data=sorted_lev(obs=5);
   var id pred resid jackknife leverage cookd dffits_val;
    title "Points with Highest Leverage";
run;

*sorting based on DFFITS;
proc sort data=log_model_inf out=sorted_dffits;
    by descending dffits_val;
run;
proc print data=sorted_dffits(obs=5);
    var id pred resid jackknife leverage cookd dffits_val;
    title "Points with Highest DFFITS";
run;
ods word close;
ods graphics off;
