%let input_table=SASHELP.CARS;
%let nominal_vars=Make Model Type Origin DriveTrain;
%let other_vars=MSRP Invoice EngineSize Cylinders Horsepower MPG_City MPG_Highway Weight Wheelbase Length;
%let num_dimensions=8;
%let method=MCA;
%let prefix=mca_rv_;
%let output_table=WORK.NEWCARS;
%let rstore_name=MCASTORE;


proc NOMINALDR data=&input_table. dimension=&num_dimensions. method=&method. prefix=&prefix.;
    input &nominal_vars. / level=nominal;
    output out=&output_table.  copyVars=(&other_vars.);
    savestate RSTORE=&rstore_name.;
run;

