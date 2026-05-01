alter table min.df_destination add(clstr varchar(50),
											  temp  varchar(50));

alter table "min"."df_lot_bs" add(destination_ix numeric(18,0));


drop index "min"."df_lot_bs"."bs_dt" ;

CREATE unique INDEX "bs_dt"
        ON "min"."df_lot_bs"
      	  ("destination_ix","lot_no","fr_dt","to_dt" );