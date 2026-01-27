DM 'odsresults; clear' continue;
DM 'odsresults' continue;
DM 'Clear log' continue;
ods graphics on;
ods word file="Z:\Desktop\PM511A\Final_Project\REPORTS\Final_Project_question5.docx";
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
	if income in (1,2,3,4,5,6,7,13) then income_binary = 0; 
	else if income in (8,9,10,11,12,14,15) then income_binary = 1;
	else income_binary = .;
	label income_binary = 'Income (0=Lower, 1=Higher)';
	bmi = weight/((height/100)**2);
    label bmi = 'Body Mass Index (kg/m^2)';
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
				cadm 
				hdl 
				pratio 
				rooms 
				nsmokers
				income_binary
				chol_tot / selection=stepwise slentry=0.05 slstay=0.05;
    output out = modeltest
		        r = resid        
				p = pred;
	title Prediction Model; 
run;
quit;

ods word close;
ods graphics off;
