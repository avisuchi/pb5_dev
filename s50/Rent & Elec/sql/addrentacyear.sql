alter table min.ti_rent_gen add(acyear_ix numeric (18,0));
alter table min.ti_rent_gen
add foreign key acyear_fk (acyear_ix)
       references min.df_acyear (acyear_ix)
;

alter table min.ti_elec_gen add(acyear_ix numeric (18,0));
alter table min.ti_elec_gen
add foreign key acyear_fk (acyear_ix)
       references min.df_acyear (acyear_ix)
;
CREATE UNIQUE INDEX "rent_bill_no"
        ON "min"."ti_rent_gen"
        ("rent_bill_no" ,
       "acyear_ix" );
CREATE UNIQUE INDEX "elec_bill_no"
        ON "min"."ti_elec_gen"
        ("elec_bill_no" ,
       "acyear_ix" );

//SELECT ref_no,count(ref_no)
//FROM "min"."tr_fa"
//where min_mid = 'd_ti_rent_gen'
//group by ref_no
//having count(ref_no) >1 ;
//
//delete FROM min.tr_fa_detl
//from "min"."tr_fa" fa,min.tr_fa_detl fd
//where min_mid = 'd_ti_rent_gen'
//and fa.fa_ix not in ( select fa_ix from min.ti_rent_gen)
//and fa.fa_ix = fd.fa_ix
//;
//commit;
//
//delete FROM min.tr_fa
//where min_mid = 'd_ti_rent_gen'
//and fa_ix not in ( select fa_ix from min.ti_rent_gen)
//;
//commit ;