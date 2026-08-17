/* Adapted from proj.sas (guangrenli/projet), the PROC MI block around line 49:
   single-imputation (nimpute=1) of the listing covariates by fully conditional
   specification, with a discriminant-function imputation model for the
   categorical host_response_time -- unmodified CLASS/FCS/VAR statements and
   seed. The original PROC IMPORT of donnees.csv is replaced with an inline
   DATALINES block (the same 60-row 3-neighbourhood/3-property-type sample
   used in t002/t003, drawn from the repo's own donnees.csv), since the
   runner never uploads sibling data files. host_response_time's N/A values
   are recoded to missing first, matching the original script's cleanup step,
   so PROC MI's missing-data-pattern report reflects real gaps in the source
   data (26 of 840 cells across 60 rows/14 columns). */

data data;
   infile datalines dlm='|' missover;
   length host_response_time $20;
   input host_response_time $ host_response_rate host_acceptance_rate
         latitude longitude accommodates beds minimum_nights maximum_nights
         availability_365 number_of_reviews review_scores_rating
         reviews_per_month year;
   if host_response_time="N/A" then host_response_time=" ";
   datalines;
N/A|.|.|46.81219|-71.23081|2|1|32|1125|1|46|4.96|1.58|5
within an hour|99|100|46.81572|-71.22601|4|1|1|1139|316|302|4.77|5.49|6
within an hour|100|99|46.81455|-71.2221|4|1|1|1125|27|73|4.79|2.96|3
within an hour|100|100|46.81283|-71.22574|4|2|1|1125|347|0|.|.|7
within a few hours|100|98|46.80564|-71.21806|3|1|2|30|307|300|4.79|4.25|7
within an hour|93|91|46.81686|-71.20484|4|1|2|1125|136|45|4.71|0.78|6
within an hour|93|100|46.8115|-71.22049|4|2|1|1125|349|0|.|.|2
within an hour|100|75|46.81434|-71.20677|4|2|30|1125|297|1|5|0.1|3
within a day|100|67|46.81326|-71.20803|2|1|2|1125|0|125|4.78|2.09|5
N/A|.|.|46.81688|-71.21957|2|1|1|1125|187|9|4.89|0.45|2
within an hour|100|100|46.81667|-71.21938|4|2|1|1125|357|0|.|.|7
within an hour|93|91|46.81686|-71.20488|2|1|2|1125|145|9|4.67|0.14|6
within an hour|100|100|46.81164|-71.21907|4|2|2|65|4|39|4.67|2.37|1
within an hour|100|100|46.8123|-71.20836|3|2|1|365|148|135|4.96|3.43|5
within a few hours|100|100|46.80815|-71.22858|3|2|31|1125|204|123|4.84|1.88|7
within an hour|98|99|46.81295|-71.2265|2|0|1|1125|295|527|4.64|8.57|8
within an hour|100|92|46.81353|-71.20842|4|1|2|32|136|106|4.94|5.1|10
N/A|.|.|46.81667|-71.21891|2|1|1|1125|249|95|4.72|4.34|1
within an hour|100|97|46.81231|-71.22755|4|3|30|1125|326|2|5|0.67|9
within a day|50|40|46.8134|-71.21099|4|1|2|1125|181|47|4.77|1.28|4
within an hour|93|91|46.81506|-71.20316|4|1|2|1125|360|10|4.67|0.17|6
within an hour|100|93|46.81635|-71.20408|4|2|1|1125|318|7|4.71|0.58|1
within an hour|100|92|46.81129|-71.21812|3|2|1|1000|336|19|4.68|0.82|2
within an hour|93|91|46.81685|-71.2049|4|1|2|1125|345|19|4.68|0.54|6
within an hour|100|96|46.80788|-71.22639|2|1|1|1125|304|5|5|5|5
within an hour|94|96|46.81423|-71.20639|2|1|1|1125|353|2|5|0.45|1
within an hour|93|91|46.81234|-71.21615|6|3|2|1125|347|56|4.88|1.09|6
within an hour|100|100|46.81334|-71.22691|6|3|2|1125|39|162|4.53|4.1|5
within an hour|100|100|46.81221|-71.21061|2|1|1|1125|0|2|4|0.39|7
within an hour|100|100|46.81082|-71.21213|4|2|1|1125|0|0|.|.|7
within an hour|93|91|46.81687|-71.20487|4|1|2|1125|163|8|4.75|0.12|6
within an hour|100|100|46.81641|-71.21865|6|4|1|1125|335|19|4.89|1.61|7
within an hour|100|100|46.81539|-71.22073|4|2|1|1125|359|3|5|0.35|7
within an hour|100|83|46.81495|-71.208|4|2|2|1125|46|20|4.5|1.11|2
within an hour|100|100|46.80988|-71.2213|3|1|1|15|40|552|4.73|7.8|6
N/A|.|100|46.81383|-71.22535|2|1|1|1125|0|150|4.64|3.82|3
N/A|.|0|46.81457|-71.20194|4|2|32|1125|278|0|.|.|6
within an hour|100|93|46.81628|-71.2022|4|3|1|1125|337|3|5|0.23|1
within a few hours|90|83|46.81413|-71.21211|2|1|1|1125|256|44|4.75|0.83|5
within an hour|100|100|46.81592|-71.21939|6|2|7|1125|58|91|4.74|2.84|3
within an hour|100|99|46.81642|-71.221|4|2|1|1125|41|51|4.73|2.17|3
a few days or more|0|0|46.81238|-71.21263|2|3|5|1125|83|0|.|.|7
within an hour|100|100|46.81254|-71.20548|2|1|1|1125|358|2|5|0.18|7
within an hour|93|91|46.81234|-71.21615|6|2|31|1125|0|14|4.79|0.29|6
within an hour|94|96|46.81275|-71.20451|2|1|1|1125|352|2|4|0.26|1
within an hour|100|100|46.80361|-71.21871|4|2|1|365|144|1|5|0.06|3
within an hour|100|93|46.81638|-71.20196|7|5|1|1125|311|4|5|0.4|1
within an hour|100|100|46.80861|-71.22692|2|1|1|1125|359|0|.|.|0
N/A|.|.|46.81521|-71.21874|2|1|1|1125|343|72|4.68|7.83|1
within an hour|99|100|46.81499|-71.22691|6|3|2|1125|334|168|4.88|3.46|6
within an hour|93|91|46.81234|-71.21615|4|2|31|1125|364|2|5|0.09|6
within an hour|100|100|46.81518|-71.22075|4|2|1|1125|359|4|5|0.35|7
within an hour|100|94|46.81061|-71.20961|4|2|31|1125|271|0|.|.|6
within an hour|100|100|46.81319|-71.2286|4|2|2|1125|44|183|4.52|3.87|5
within an hour|93|100|46.81219|-71.21979|4|1|1|30|18|58|4.74|2.37|2
within an hour|100|98|46.81383|-71.22535|4|2|2|1120|58|183|4.34|3.18|6
within an hour|100|100|46.81626|-71.20221|4|1|1|1125|338|14|4.86|1.09|7
within an hour|100|94|46.81468|-71.21952|4|2|1|1125|149|6|4.67|1.25|1
within an hour|93|91|46.81686|-71.20487|4|2|2|1125|158|64|4.78|1.03|6
within an hour|100|93|46.81592|-71.20409|2|1|1|1125|356|2|5|0.15|1
;
run;

proc mi data=data out=dataImpute seed=17349087 nimpute=1;
class    host_response_time               ;
fcs nbiter=1000 discrim( host_response_time /CLASSEFFECTS=exclude );

var
    host_response_time
    host_response_rate host_acceptance_rate latitude longitude accommodates beds minimum_nights maximum_nights availability_365
    number_of_reviews review_scores_rating reviews_per_month year
	;
run;

proc print data=dataimpute(obs=10);
run;
