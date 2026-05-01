//update minsys.min_const set co_ix = 2;
//update min.df_intt_slab set co_ix = 2;
//
//DELETE FROM MIN.DF_CO WHERE CO_IX = 1;
//
//alter table min.tr_cst_bill modify ledg_type varchar(10);

////form 15 - feb -2003

//alter table min.tr_inchal_item_st add (bales_from varchar(20),bales_to varchar(20));

//alter table min.tr_dely add prfx varchar (5);

//alter table min.tr_dely_item add (bales_from varchar(20),bales_to varchar(20));

//alter table min.tr_inv add prfx varchar (5);

alter table min.tr_rcpt_st add prfx varchar (5);

alter table min.tr_rcpt_cst add prfx varchar (5);