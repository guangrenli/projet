/* Adapted from proj.sas (guangrenli/projet), the PROC GLM block around line 184:
   models nightly price against neighbourhood_cleansed, property_type and the
   listing's location/size/availability covariates, with LSMEANS pairwise
   comparisons -- unmodified logic. The original PROC IMPORT of donnees.csv is
   replaced with an inline DATALINES block (60 rows sampled from the repo's own
   donnees.csv, filtered to its 3 most common neighbourhoods and property types
   so the two CLASS variables aren't rank-deficient at this sample size), since
   the runner never uploads sibling data files. The upstream weight step (from
   PROC ROBUSTREG earlier in the pipeline) is skipped, so this bundle runs an
   unweighted OLS fit instead of the full script's weighted one. */

data data;
   infile datalines dlm='|' missover;
   length neighbourhood_cleansed $60 property_type $25;
   input neighbourhood_cleansed $ property_type $ longitude accommodates
         minimum_nights availability_365 price;
   datalines;
Saint-Roch|Entire loft|-71.23081|2|32|1|80
Saint-Roch|Entire loft|-71.22601|4|1|316|96
Saint-Roch|Entire apartment|-71.2221|4|1|27|109
Saint-Roch|Entire apartment|-71.22574|4|1|347|350
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.21806|3|2|307|129
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20484|4|2|136|325
Saint-Jean-Baptiste|Entire loft|-71.22049|4|1|349|93
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire condominium|-71.20677|4|30|297|127
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20803|2|2|0|100
Saint-Roch|Entire loft|-71.21957|2|1|187|400
Saint-Roch|Entire apartment|-71.21938|4|1|357|323
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20488|2|2|145|325
Saint-Jean-Baptiste|Entire apartment|-71.21907|4|2|4|104
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire loft|-71.20836|3|1|148|175
Saint-Jean-Baptiste|Entire apartment|-71.22858|3|31|204|37
Saint-Roch|Entire loft|-71.2265|2|1|295|79
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20842|4|2|136|149
Saint-Roch|Entire loft|-71.21891|2|1|249|117
Saint-Roch|Entire condominium|-71.22755|4|30|326|62
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.21099|4|2|181|150
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20316|4|2|360|265
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20408|4|1|318|347
Saint-Jean-Baptiste|Entire apartment|-71.21812|3|1|336|151
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.2049|4|2|345|325
Saint-Jean-Baptiste|Entire apartment|-71.22639|2|1|304|120
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20639|2|1|353|228
Saint-Jean-Baptiste|Entire apartment|-71.21615|6|2|347|768
Saint-Roch|Entire apartment|-71.22691|6|2|39|115
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.21061|2|1|0|23
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.21213|4|1|0|38
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20487|4|2|163|370
Saint-Roch|Entire apartment|-71.21865|6|1|335|313
Saint-Roch|Entire apartment|-71.22073|4|1|359|333
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.208|4|2|46|200
Saint-Jean-Baptiste|Entire apartment|-71.2213|3|1|40|125
Saint-Roch|Entire loft|-71.22535|2|1|0|50
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20194|4|32|278|100
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.2022|4|1|337|317
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire loft|-71.21211|2|1|256|176
Saint-Roch|Entire apartment|-71.21939|6|7|58|225
Saint-Roch|Entire apartment|-71.221|4|1|41|111
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.21263|2|5|83|140
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20548|2|1|358|350
Saint-Jean-Baptiste|Entire condominium|-71.21615|6|31|0|115
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20451|2|1|352|232
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire loft|-71.21871|4|1|144|227
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20196|7|1|311|407
Saint-Jean-Baptiste|Entire apartment|-71.22692|2|1|359|56
Saint-Roch|Entire loft|-71.21874|2|1|343|80
Saint-Roch|Entire apartment|-71.22691|6|2|334|168
Saint-Jean-Baptiste|Entire apartment|-71.21615|4|31|364|144
Saint-Roch|Entire apartment|-71.22075|4|1|359|303
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire condominium|-71.20961|4|31|271|40
Saint-Roch|Entire apartment|-71.2286|4|2|44|69
Saint-Jean-Baptiste|Entire apartment|-71.21979|4|1|18|94
Saint-Roch|Entire apartment|-71.22535|4|2|58|89
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20221|4|1|338|307
Saint-Roch|Entire loft|-71.21952|4|1|149|181
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20487|4|2|158|405
Vieux-Québec/Cap-Blanc/Colline parlementaire|Entire apartment|-71.20409|2|1|356|303
;
run;

ods graphics on;
proc glm data = data plots=all;
class neighbourhood_cleansed property_type ;
model price =neighbourhood_cleansed property_type  longitude accommodates minimum_nights availability_365/e ss1 ss3 solution;
lsmeans neighbourhood_cleansed property_type /stderr pdiff;
output out=verif1 r=residus1 p=predite;
run;

proc print data=verif1(obs=10);
run;
