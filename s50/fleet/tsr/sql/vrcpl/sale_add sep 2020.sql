alter table min.tr_sale add(slip_no varchar(50),
										lupoint_ix numeric(18,0) ,
										dest_ix numeric(18,0) );
alter table min.tr_sale add (foreign key lupoint_ix_fk (lupoint_ix)	references min.df_lupoint (lupoint_ix));		
alter table min.tr_sale add (foreign key dest_ix_fk (dest_ix)	references min.df_lupoint (lupoint_ix));		

alter table min.tr_sale_detl add(chal_qty numeric(12,4) not null,
									chal_rate numeric(10,2) not null,
										chal_amt numeric(10,2) not null);


alter table min.tr_sale add(tds_rt numeric(10,2) ,
									tds_amt numeric(10,2));
update min.tr_sale 
set tds_rt = 0, tds_amt = 0
where tds_amt is null;
commit;

alter table min.tr_sale modify tds_rt numeric(10,2) not null;
alter table min.tr_sale modify tds_amt numeric(10,2) not null;