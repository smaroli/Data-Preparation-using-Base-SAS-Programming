/* cap input rows for the captured run */
options obs=100;

/* sample rows standing in for Transactions_part1.csv */
data _null_;
file 'Transactions_part1.csv';
put '101,1/5/2016,0,0,P,Medical,9001,250.50,1/1/2016,1/4/2016';
put '101,12/5/2016,0,1,P,Legal,9002,1200,12/1/2016,12/4/2016';
put '102,3/15/2016,1,0,R,Indemnity,9003,830.25,3/1/2016,3/14/2016';
put '103,11/20/2016,0,0,P,Medical,9004,75,11/10/2016,11/19/2016';
put '104,2/2/2017,0,0,P,Other,9005,410,1/20/2017,2/1/2017';
run;
