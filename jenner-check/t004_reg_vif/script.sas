/* Adapted from proj.sas (guangrenli/projet), the closing PROC REG block
   (line 227): fits price_boxcox against the listing covariates and reports
   variance inflation factors, tolerance, and collinearity diagnostics --
   unmodified MODEL statement and options. The original PROC IMPORT of
   donnees.csv is replaced with an inline DATALINES block (40 rows sampled
   from the repo's own donnees.csv, filtered to rows with a numeric
   reviews_per_month), since the runner never uploads sibling data files.
   price_boxcox is computed here with a plain log() transform (the full
   script derives it from PROC TRANSREG's fitted Box-Cox lambda earlier in
   the pipeline) and WEIGHT is dropped since the upstream PROC ROBUSTREG
   weight step is out of scope for this bundle. */

data data;
   infile datalines dlm='|' missover;
   input accommodates minimum_nights reviews_per_month availability_365 price;
   price_boxcox = log(price);
   datalines;
4|2|1.03|0|70
2|2|1.61|350|45
8|2|0.34|0|200
6|2|2|60|238
2|1|0.1|179|96
4|1|5.69|80|100
6|2|1.09|243|138
8|2|1.97|53|234
4|4|1|84|119
4|2|5.1|136|149
2|1|6.57|331|47
2|30|0.23|91|40
4|1|0.88|175|137
3|2|1.47|155|90
4|32|0.25|311|45
6|2|2|15|120
6|30|0.11|363|200
8|1|3.1|351|128
6|2|5.21|300|146
6|3|0.28|0|139
2|1|0.13|0|80
2|2|0.1|178|244
3|31|0.02|29|144
4|2|1.03|158|405
6|28|0.43|365|100
4|1|1.73|172|137
4|1|1|308|101
4|1|0.48|326|370
4|1|6.12|330|122
4|1|0.8|327|130
6|2|0.09|0|300
8|3|0.31|0|300
1|3|1.12|0|45
2|1|1.64|171|72
2|2|0.18|0|60
3|1|0.24|178|70
2|15|0.34|65|93
6|2|3.56|287|180
2|30|0.78|45|45
2|2|1.53|70|139
;
run;

proc reg data=data;
model price_boxcox = accommodates  minimum_nights reviews_per_month  availability_365 / vif tol collin collinoint;
run;quit;
