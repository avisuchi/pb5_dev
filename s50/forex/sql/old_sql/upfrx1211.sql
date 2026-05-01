alter table min.tr_purch
add( dealer_ix numeric(18,0))
;

alter table min.tr_purch
add( FOREIGN KEY "fk_delr_ix" ("dealer_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT);

alter table min.tr_sale
add( dealer_ix numeric(18,0))
;

alter table min.tr_sale
add( FOREIGN KEY "fk_delr_ix" ("dealer_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT);
