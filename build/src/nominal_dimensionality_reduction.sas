
/* input_table takes in the name of the input data set from an input port */
%let input_table=SASHELP.CARS;

/* nominal_vars takes in the list of nominal variables to be reduced through a column selector */
%let nominal_vars=Make Model Type Origin DriveTrain;

/* other_vars takes in the list of other variables to copy to output through a column selector */
%let other_vars=MSRP Invoice EngineSize Cylinders Horsepower MPG_City MPG_Highway Weight Wheelbase Length;

/* num_dimensions takes in the number of dimensions specified for the analysis */
%let num_dimensions=8;

/* method takes in the method to be used for the analysis, either MCA or LPCA*/
%let method=MCA;

/* prefix takes in the prefix for the output variables */
%let prefix=mca_rv_;

/* output_table takes in the name of the output data set with reduced dimensions */
%let output_table=WORK.NEWCARS;

/* rstore_name takes in the name of the RStore file to save the model binary.  */
%let rstore_name=MCASTORE;


/* The code snippet provided is a SAS program that uses the PROC NOMINALDR procedure to perform a dimension reduction for nominal variables on the input data set, with the specified parameters. The output data set will contain the reduced variables and original variables to copy over, and the RStore file holding the binary model will be saved with the specified name. */
proc NOMINALDR data=&input_table. dimension=&num_dimensions. method=&method. prefix=&prefix.;
    input &nominal_vars. / level=nominal;
    output out=&output_table.  copyVars=(&other_vars.);
    savestate RSTORE=&rstore_name.;
run;

