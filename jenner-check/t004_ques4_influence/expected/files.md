These URLs point to one specific run and expire when that run is reaped. Re-running the bundle (`./run_jenner.sh <bundle>`) regenerates them.

## Files

| name | content_type | size_bytes | url |
|------|--------------|-----------:|-----|
| listing.txt | text/plain | 9225 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/listing.txt?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_cooksd.png | image/png | 28578 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_cooksd.png?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_cooksd.svg | image/svg+xml | 26002 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_cooksd.svg?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_qq_plot.png | image/png | 37477 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_qq_plot.png?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_qq_plot.svg | image/svg+xml | 26254 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_qq_plot.svg?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_residual_histogram_panel.png | image/png | 36760 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_residual_histogram_panel.png?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_residual_histogram_panel.svg | image/svg+xml | 16947 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_residual_histogram_panel.svg?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_residuals_vs_obs_order.png | image/png | 29300 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_residuals_vs_obs_order.png?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_residuals_vs_obs_order.svg | image/svg+xml | 26272 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_residuals_vs_obs_order.svg?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_residuals_vs_predicted.png | image/png | 36508 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_residuals_vs_predicted.png?token=4119b9cdd29849dfb7f7d884347179f1 |
| ods_output/reg_residuals_vs_predicted.svg | image/svg+xml | 36603 | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/files/ods_output/reg_residuals_vs_predicted.svg?token=4119b9cdd29849dfb7f7d884347179f1 |

## Datasets

| name | rows | columns | preview_url |
|------|-----:|---------|-------------|
| final_100 | 91 | IDNUM, WTKG, HTCM, SYSBP, GENDER, AGE_ASSESS, RACE_ETHN, INCOME, POV_RATIO, LEADVAL, CADMVAL, ROOMS, HOMETYPE, SMOKERS, TOBACCO, CHOL_HDL, CHOL_TOT | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/final_100?token=4119b9cdd29849dfb7f7d884347179f1 |
| modeltest_inf | 91 | id, weight, height, sbp, sex, age, race, income, pratio, lead, cadm, rooms, home, nsmokers, smk, hdl, chol_tot, bmi, male, race_mexam, race_othhis, race_black, race_asian, race_other, home_rent, home_other, smk_yes, pred, resid, student, jackknife, dffits_val, cookd, leverage, abs_jackknife | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/modeltest_inf?token=4119b9cdd29849dfb7f7d884347179f1 |
| sbp_data | 91 | IDNUM, WTKG, HTCM, SYSBP, GENDER, AGE_ASSESS, RACE_ETHN, INCOME, POV_RATIO, LEADVAL, CADMVAL, ROOMS, HOMETYPE, SMOKERS, TOBACCO, CHOL_HDL, CHOL_TOT | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/sbp_data?token=4119b9cdd29849dfb7f7d884347179f1 |
| sbp_enc | 91 | id, weight, height, sbp, sex, age, race, income, pratio, lead, cadm, rooms, home, nsmokers, smk, hdl, chol_tot, bmi, male, race_mexam, race_othhis, race_black, race_asian, race_other, home_rent, home_other, smk_yes | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/sbp_enc?token=4119b9cdd29849dfb7f7d884347179f1 |
| sbp_rn | 91 | id, weight, height, sbp, sex, age, race, income, pratio, lead, cadm, rooms, home, nsmokers, smk, hdl, chol_tot, bmi | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/sbp_rn?token=4119b9cdd29849dfb7f7d884347179f1 |
| sorted_cookd | 91 | id, weight, height, sbp, sex, age, race, income, pratio, lead, cadm, rooms, home, nsmokers, smk, hdl, chol_tot, bmi, male, race_mexam, race_othhis, race_black, race_asian, race_other, home_rent, home_other, smk_yes, pred, resid, student, jackknife, dffits_val, cookd, leverage | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/sorted_cookd?token=4119b9cdd29849dfb7f7d884347179f1 |
| sorted_dffits | 91 | id, weight, height, sbp, sex, age, race, income, pratio, lead, cadm, rooms, home, nsmokers, smk, hdl, chol_tot, bmi, male, race_mexam, race_othhis, race_black, race_asian, race_other, home_rent, home_other, smk_yes, pred, resid, student, jackknife, dffits_val, cookd, leverage, abs_jackknife | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/sorted_dffits?token=4119b9cdd29849dfb7f7d884347179f1 |
| sorted_jack | 91 | id, weight, height, sbp, sex, age, race, income, pratio, lead, cadm, rooms, home, nsmokers, smk, hdl, chol_tot, bmi, male, race_mexam, race_othhis, race_black, race_asian, race_other, home_rent, home_other, smk_yes, pred, resid, student, jackknife, dffits_val, cookd, leverage, abs_jackknife | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/sorted_jack?token=4119b9cdd29849dfb7f7d884347179f1 |
| sorted_lev | 91 | id, weight, height, sbp, sex, age, race, income, pratio, lead, cadm, rooms, home, nsmokers, smk, hdl, chol_tot, bmi, male, race_mexam, race_othhis, race_black, race_asian, race_other, home_rent, home_other, smk_yes, pred, resid, student, jackknife, dffits_val, cookd, leverage, abs_jackknife | https://api.jenneranalytics.com/v1/run/r_019ebd28ec0577938c5208acb4336d9b/datasets/sorted_lev?token=4119b9cdd29849dfb7f7d884347179f1 |

