/* Adapted from proj.sas (guangrenli/projet), lines 1-45: the host_response_rate /
   host_acceptance_rate percent-string-to-numeric conversion, the
   host_response_time N/A recode, the price-missing filter, and the summary
   PROC MEANS -- unmodified logic. The original PROC IMPORT of donnees.csv is
   replaced with an inline DATALINES block of 30 rows sampled from the repo's
   own donnees.csv (2322-row Quebec City Airbnb extract), since the runner
   never uploads sibling data files (see jenner-check/README.md). */

data import;
   infile datalines dlm='|' missover;
   length host_response_time $20;
   input host_response_time $ host_response_rate $ host_acceptance_rate $
         latitude longitude accommodates beds minimum_nights maximum_nights
         availability_365 number_of_reviews review_scores_rating
         reviews_per_month year price;
   datalines;
N/A|NA|NA|46.80372|-71.23533|1|1|20|1125|0|1|5|0.02|7|32
within a few hours|100|NA|46.81187|-71.21766|2|1|30|1125|348|45|4.73|0.59|7|125
within a few hours|100|88|46.80375|-71.23194|2|1|1|28|21|43|4.35|1.71|3|61
N/A|NA|NA|46.80935|-71.21944|2|1|2|5|0|11|4.64|0.44|3|68
within an hour|100|67|46.84256|-71.22382|3|1|3|1125|340|22|4.41|0.71|3|83
within a day|100|100|46.81073|-71.22228|3|2|30|365|4|100|4.75|0.42|4|110
within an hour|100|100|46.80904|-71.21982|4|2|60|1125|1|.|.|0.02|4|130
within a day|90|94|46.80759|-71.22261|3|2|32|1125|69|76|4.4|1.85|5|170
NA|NA|NA|46.81572|-71.29737|4|2|3|365|21|13|4.85|0.83|8|113
within an hour|100|100|46.80838|-71.22157|1|1|92|1123|2|1|5|0.03|5|65
NA|NA|NA|46.80328|-71.23531|3|2|30|1125|43|41|4.24|1.19|4|110
within a day|100|93|46.90007|-71.28584|8|4|1|30|1|.|.|0.04|4|300
within an hour|100|100|46.81269|-71.21937|2|1|30|730|39|39|4.44|0.98|5|129
within a day|100|100|46.80816|-71.22447|2|1|30|1125|9|10|4.5|0.5|4|65
within an hour|100|94|46.80699|-71.21798|4|2|30|1125|84|108|4.72|1.7|4|155
within an hour|100|100|46.75643|-71.32241|4|2|2|1125|191|187|4.94|3.13|4|95
within an hour|100|100|46.81187|-71.21987|6|3|30|1125|100|108|4.72|1.62|3|175
within an hour|100|100|46.82298|-71.23941|2|1|3|1125|248|188|4.78|3.61|4|75
within a few hours|100|97|46.80596|-71.22518|3|2|30|1125|18|17|4.65|0.46|4|115
within an hour|100|100|46.80673|-71.21603|2|1|30|1125|82|76|4.65|1.25|3|69
within a day|100|100|46.80917|-71.21856|4|2|30|1125|11|10|4.3|0.32|6|155
within an hour|100|100|46.80958|-71.22225|2|1|29|1125|221|93|4.69|3.99|3|60
within an hour|92|93|46.81423|-71.22112|4|2|30|1125|94|127|4.5|1.62|5|150
within an hour|100|100|46.80488|-71.22168|1|1|31|365|39|42|4.62|0.75|4|69
within a few hours|100|100|46.81375|-71.22222|2|1|1|1125|19|9|4.47|0.31|5|60
within a day|75|.|46.8055|-71.22307|4|2|30|1125|11|8|4.71|0.21|8|139
within a day|100|100|46.81089|-71.22203|4|2|30|1125|2|.|.|0.05|4|100
within an hour|100|100|46.80637|-71.22453|2|1|30|1125|92|65|4.7|1.6|3|80
within an hour|100|100|46.81322|-71.19947|3|2|180|1125|32|31|4.31|0.55|3|168
within an hour|100|100|46.82632|-71.30146|4|2|1|1125|171|253|4.86|2.86|3|58
;
run;

data data;
set import;
   new = input(host_response_rate	, 8.);
   drop host_response_rate	;
   rename new=host_response_rate	;
   new1 = input(host_acceptance_rate	, 8.);
   drop host_acceptance_rate	;
   rename new1=host_acceptance_rate	;
run;

data data;
set data;
if host_response_time="N/A" then host_response_time= .;
if missing(price) then delete;
run;

proc print data=data;
run;

proc means data=data n nmiss;
var
    host_response_rate host_acceptance_rate latitude longitude accommodates beds minimum_nights maximum_nights availability_365
    number_of_reviews review_scores_rating reviews_per_month year;
run;
