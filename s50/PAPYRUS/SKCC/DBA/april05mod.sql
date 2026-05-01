drop index "min"."tr_rcpt"."rcpt_no" ;
drop index "min"."tr_pymt"."pymt_no" ;

CREATE UNIQUE INDEX "rcpt_no"
        ON "min"."tr_rcpt"
        ("rcpt_no","acyear_ix","co_ix" ); 
 


CREATE UNIQUE INDEX "pymt_no"
        ON "min"."tr_pymt"
        ("pymt_no","acyear_ix","co_ix"  ); 
 
alter table min.df_co modify stax varchar(500);