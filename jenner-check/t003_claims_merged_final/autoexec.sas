/* cap input rows for the captured run */
options obs=100;

/* sample datasets standing in for the output of the input and merged_transactions steps */
data work.transactions1;
length PayType $8 PayCat $30;
input CID IsSub IsLiti PayType $ PayCat $ TID Amount Paydate :mmddyy10. Fromdate :mmddyy10. Todate :mmddyy10.;
format Paydate Fromdate Todate date9.;
datalines;
101 0 0 P Medical 9001 250.50 1/5/2016 1/1/2016 1/4/2016
101 0 1 P Legal 9002 1200 12/5/2016 12/1/2016 12/4/2016
102 1 0 R Indemnity 9003 830.25 3/15/2016 3/1/2016 3/14/2016
;
run;

data work.transactions2;
length PayType $8 PayCat $30;
input CID IsSub IsLiti PayType $ PayCat $ TID Amount Paydate :mmddyy10. Fromdate :mmddyy10. Todate :mmddyy10.;
format Paydate Fromdate Todate date9.;
datalines;
103 0 0 P Medical 9004 75 11/20/2016 11/10/2016 11/19/2016
104 0 0 P Other 9005 410 2/2/2017 1/20/2017 2/1/2017
;
run;

data work.claims_sorted;
length status $1 gender $1 type $20 injury bodypartregion bodypart $40;
input ClaimID Paid Reserves Recovery Indemnity Other status $ Wage Opendate :mmddyy10. Closedate :mmddyy10. Incidentdate :mmddyy10. Returndate :mmddyy10. Notifydate :mmddyy10. Receivedate :mmddyy10. isdenied isfatality age gender $ type $ injury $ bodypartregion $ bodypart $;
format Opendate Closedate Incidentdate Returndate Notifydate Receivedate date9.;
datalines;
101 1500 0 0 1500 0 C 850 1/5/2016 3/1/2016 1/3/2016 2/1/2016 1/4/2016 1/6/2016 0 0 34 M 1 Sprain Lower Ankle
102 8200 0 300 7900 0 C 910 3/15/2016 7/20/2016 3/10/2016 6/1/2016 3/12/2016 3/16/2016 0 0 45 F 2 Strain Trunk Back
103 0 0 0 0 0 C 700 11/20/2016 12/1/2016 11/9/2016 11/25/2016 11/10/2016 11/21/2016 1 0 -1 M 1 Laceration Upper Hand
104 600 0 0 500 100 C 640 2/3/2017 4/9/2017 2/1/2017 3/1/2017 2/2/2017 2/4/2017 0 0 51 F 1 Bruise Head Scalp
;
run;

data work.transactions_sorted;
set work.transactions1 work.transactions2;
run;

proc sort data=work.transactions_sorted;
by cid;
run;
