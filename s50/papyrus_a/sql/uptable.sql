ALTER TABLE "min"."tr_crnt" add "crnt_type" varchar(50);

ALTER TABLE "min"."tr_rcpt_st" ADD "rcpt_amt" numeric(13,2),
       ADD "cradj_amt" numeric(13,2);

ALTER TABLE "min"."tr_rcpt_st_detl" ADD "crnt_ix" numeric(18,0),
       ADD "chq_slno" numeric(5,0);

ALTER TABLE "min"."tr_rcpt_st_detl" ADD FOREIGN KEY 
	"crnt_ix"("crnt_ix") REFERENCES 
	"min"."tr_crnt" ON DELETE RESTRICT;

ALTER TABLE "min"."tr_rcpt_cst" ADD "cradj_amt" numeric(13,2),
       ADD "rcpt_amt" numeric(13,2);

ALTER TABLE "min"."tr_rcpt_cst_detl" ADD "crnt_ix" numeric(18,0),
       ADD "chq_slno" numeric(5,0);

ALTER TABLE "min"."tr_rcpt_cst_detl" ADD FOREIGN KEY 
	"crnt_ix"("crnt_ix") REFERENCES 
	"min"."tr_cst_bill" ON DELETE RESTRICT;

ALTER TABLE "min"."tr_cst_bill" ADD "ledg_type" numeric(5,0);


//foreign key delete add 

ALTER TABLE "min"."tr_inv"
       DELETE FOREIGN KEY "pb_ix";
 
ALTER TABLE "min"."tr_inv"
       ADD FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_inv"
       DELETE FOREIGN KEY "fa_ix";
 
ALTER TABLE "min"."tr_inv"
       ADD FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_crnt"
       DELETE FOREIGN KEY "fa_ix";
 
ALTER TABLE "min"."tr_crnt"
       ADD FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_crnt"
       DELETE FOREIGN KEY "pb_ix";
 
ALTER TABLE "min"."tr_crnt"
       ADD FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_crnt"
       DELETE FOREIGN KEY "drac_ix";
 
ALTER TABLE "min"."tr_crnt"
       ADD FOREIGN KEY "drac_ix" ("drac_ix"
       ) REFERENCES "min"."df_ac_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_drnt"
       DELETE FOREIGN KEY "fa_ix";
 
ALTER TABLE "min"."tr_drnt"
       ADD FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_drnt"
       DELETE FOREIGN KEY "pb_ix";
 
ALTER TABLE "min"."tr_drnt"
       ADD FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_drnt"
       DELETE FOREIGN KEY "drac_ix";
 
ALTER TABLE "min"."tr_drnt"
       ADD FOREIGN KEY "drac_ix" ("crac_ix"
       ) REFERENCES "min"."df_ac_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_rcpt_st"
       DELETE FOREIGN KEY "fa_ix";
 
ALTER TABLE "min"."tr_rcpt_st"
       ADD FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_rcpt_st"
       DELETE FOREIGN KEY "pb_ix";
 
ALTER TABLE "min"."tr_rcpt_st"
       ADD FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_rcpt_st"
       DELETE FOREIGN KEY "bankac_ix";
 
ALTER TABLE "min"."tr_rcpt_st"
       ADD FOREIGN KEY "bankac_ix" ("bankac_ix"
       ) REFERENCES "min"."df_ac_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_opbl"
       DELETE FOREIGN KEY "fa_ix";
 
ALTER TABLE "min"."tr_opbl"
       ADD FOREIGN KEY "fa_ix" ("fa_ix"
       ) REFERENCES "min"."tr_fa_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_opbl"
       DELETE FOREIGN KEY "pb_ix";
 
ALTER TABLE "min"."tr_opbl"
       ADD FOREIGN KEY "pb_ix" ("pb_ix"
       ) REFERENCES "min"."df_pb_z"
       ON DELETE  RESTRICT;
 
 
ALTER TABLE "min"."tr_opbl"
       DELETE FOREIGN KEY "ac_ix";
 
ALTER TABLE "min"."tr_opbl"
       ADD FOREIGN KEY "ac_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac_z"
       ON DELETE  RESTRICT;

ALTER TABLE "min"."df_cust"
       DELETE FOREIGN KEY "ac_ix";
 
ALTER TABLE "min"."df_cust"
       ADD FOREIGN KEY "ac_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac_z"
       ON DELETE  RESTRICT;
 
	

//after pipeline of df_ac

update min.df_ac_z set ac_type = (select ac_type from min.df_ac where
      min.df_ac_z.ac_ix = min.df_ac.ac_ix);

//changed view for cst bill

drop view vdf_cst_adjix;

create view vdf_cst_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as
	(
	select co_ix,cust_ix,aradj_ix,doc_no,doc_dt,amt,'1'
		from min.tr_cst_bill where doc_type <> 'C'
	union all
	select co_ix,cust_ix,aradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
		adj_amt * -1.0 ,'9'	from min.tr_rcpt_cst key join tr_rcpt_cst_detl
	);
grant all on vdf_cst_adjix to min_user;

drop view vdf_adjix; 

create view vdf_adjix(co_ix,cust_ix,adj_id,doc_no,doc_dt,amt,seq) as
	(
	select co_ix,cust_ix,aradj_ix,inv_no,inv_dt,inv_nett_amt,'1'
		from min.tr_inv
	union all
	select co_ix,cust_ix,aradj_ix,rcpt_no||'/'||rcpt_slno,rcpt_dt,
		adj_amt * -1.0 ,'9'	from min.tr_rcpt_st key join tr_rcpt_st_detl
	union all
	select co_ix,cust_ix,aradj_ix,drnt_no,drnt_dt,amt,'2'		from min.tr_drnt
	
	union all
	select co_ix,cust_ix,aradj_ix,opbl_docno,opbl_docdt,amt ,'0'
		from min.tr_opbl
	
	);

//insert into min.tr_crnt
//		( "min_uid",   
//         "min_mid",   
//         "min_stat",   
//         "crnt_ix",   
//         "co_ix",   
//         "fa_ix",   
//         "pb_ix",   
//         "crnt_no",   
//         "crnt_dt",   
//         "cust_ix",   
//         "drac_ix",   
//         "amt")
// SELECT "min"."tr_opbl"."min_uid",   
//         'w_crnt_entry',   
//         "min"."tr_opbl"."min_stat",   
//         "min"."tr_opbl"."opbl_ix",   
//         "min"."tr_opbl"."co_ix",   
//         "min"."tr_opbl"."fa_ix",   
//         "min"."tr_opbl"."pb_ix",   
//         "min"."tr_opbl"."opbl_docno",   
//         "min"."tr_opbl"."opbl_docdt",   
//         "min"."tr_opbl"."cust_ix",   
//         "min"."tr_opbl"."ac_ix",   
//         "min"."tr_opbl"."amt"  
//    FROM "min"."tr_opbl"  
//   WHERE "min"."tr_opbl"."opbl_doctype" = 'C' ; 

//commit ;
//
//delete from min.tr_opbl WHERE 
//		opbl_doctype = 'C' ; 
//commit ;
//



//delete from min.tr_fa_detl  where tr_fa_detl.fa_ix = 
//		(select i.fa_ix from min.tr_fa i where tr_fa_detl.fa_ix = i.fa_ix 
//					and i.min_mid <> 'd_tr_fa_1' );

//commit ;

//delete from min.tr_fa where min_mid <> 'd_tr_fa_1';

//commit ;
//
//select * from min.tr_fa where min_mid <> 'd_tr_fa_1';

//update min.tr_crnt set amt = abs(amt);

delete from min.tr_fa_detl_z  where tr_fa_detl_z.fa_ix = 
		(select i.fa_ix from min.tr_fa_z i where tr_fa_detl_z.fa_ix = i.fa_ix 
					and i.min_mid = 'd_tr_rcpt_cst_1' );

commit ;

delete from min.tr_fa_z where min_mid = 'd_tr_rcpt_cst_1';

commit ;