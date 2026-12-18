/* cap input rows for the captured run */
options obs=100;

/* sample rows standing in for ClaimsDataFall2017.csv */
data _null_;
file 'ClaimsDataFall2017.csv';
put '101,1500,0,0,1500,0,C,1/3/2016,Slipped on wet floor,2/1/2016,850,1/5/2016,3/1/2016,1/4/2016,1/6/2016,0,0,34,M,1,Sprain,Lower Extremity,Ankle';
put '102,8200,0,300,7900,0,C,3/10/2016,Lifting injury,6/1/2016,910,3/15/2016,7/20/2016,3/12/2016,3/16/2016,0,0,45,F,2,Strain,Trunk,Back';
put '103,0,0,0,0,0,C,11/9/2016,Cut by blade,,700,11/20/2016,12/1/2016,11/10/2016,11/21/2016,1,0,-1,M,1,Laceration,Upper Extremity,Hand';
run;
