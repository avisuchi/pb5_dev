// add to fa_post for trip,bill,supbill
//w_veh_mov_stmt
//w_vehicle_repair_history_billing_km
//w_trip_stmt
//w_vehicle_running_statement_inc

alter table min.tr_sup_bill add(adj_perc numeric(8,2),	
										  adj_amt numeric(10,2));


alter table min.tr_sup_bill add(gross_amt numeric(10,2));


alter table min.tr_trip add(adj_amt numeric(10,2));

alter table min.tr_trip add(cust_ac_ix numeric(18,0),
									 hsd_ac_ix numeric(18,0),
									 fa_ix numeric(18,0),
									 adj_id			numeric(18,0),
									  pb_ix				numeric(18,0));

alter table min.tr_trip add (foreign key trip_fa_fk (fa_ix)	references min.tr_fa (fa_ix));		



alter table min.tr_bill add(tot_adj_amt numeric(10,2),
									 srv_tax_perc numeric(8,2),
									 srv_tax_amt numeric(10,2));


alter table min.tr_bill add(hsd_ix numeric(18,0));
alter table min.tr_bill add(gross_amt numeric(10,2));

ALTER TABLE "min"."tr_tyre_dismount" MODIFY "part_no" varchar(20);

update min.tr_sup_bill
set adj_perc = 0
where adj_perc is null
;
commit
;

update min.tr_sup_bill
set adj_amt = 0
where adj_amt is null
;
commit
;

update min.tr_bill
set srv_tax_perc = 0
where srv_tax_perc is null
;
commit
;

update min.tr_bill
set srv_tax_amt = 0
where srv_tax_amt is null
;
commit


;

update min.tr_trip
set adj_amt = 0
where adj_amt is null
;
commit
;
update min.tr_bill
set gross_amt = bill_amt
where gross_amt is null 
;
commit
;

update min.tr_sup_bill
set gross_amt = bill_amt
where gross_amt is null
;
commit
;