create view min.vdf_proc as 

SELECT   o.proc_title as proc_title,
			o.base_ix	 as base_ix,
			o.slno       as slno,
			o.proc_ix as proc_ix,
			isnull((select i.proc_ix from 
			  	"min"."df_proc" i
			 where i.base_ix = o.base_ix and
					 i.slno + 1 = o.slno),0) as prev_proc_ix,
			isnull((select i.proc_ix from 
			  	"min"."df_proc" i
			 where i.base_ix = o.base_ix and
					 i.slno = o.slno + 1),0) as next_proc_ix
	   FROM "min"."df_proc"  o ;

//drop view min.vtr_xmri
//;
create view min.vtr_xmri 
(item_ix,batch_ix,lot_no,supp_lot_no,
qnty,rate,amt,orej_qnty,
proc_ix,co_ix,ref_no,doc_dt,
doc_type,ri,pty_ix,tot_qnty,rej_qnty
) 
as
(
SELECT "min"."tr_mri"."item_ix",         
         "min"."tr_mri"."batch_ix",   
         "min"."tr_mri"."lot_no",   
         "min"."tr_mri"."supp_lot_no",   
         "min"."tr_mri"."qnty",   
         "min"."tr_mri"."rate",   
         "min"."tr_mri"."amt",   
         "min"."tr_mri"."rej_qnty",   
         "min"."tr_mri"."proc_ix",             
         "min"."tr_mri_hdr"."co_ix",   
         "min"."tr_mri_hdr"."ref_no",   
         "min"."tr_mri_hdr"."doc_dt",   
         "min"."tr_mri_hdr"."doc_type",   
         "min"."tr_mri_hdr"."ri",   
         "min"."tr_mri_hdr"."pty_ix" ,
			(("min"."tr_mri"."qnty" + isnull("min"."tr_mri"."rej_qnty",0)) *-1),
			 0 
    FROM "min"."tr_mri",   
         "min"."tr_mri_hdr"  
   WHERE ( "min"."tr_mri_hdr"."mri_hdr_ix" = "min"."tr_mri"."mri_hdr_ix" )    and
			( "min"."tr_mri"."ri" = 'R') 
	union all
	SELECT "min"."tr_mri"."item_ix",   
         "min"."tr_mri"."batch_ix",   
         "min"."tr_mri"."lot_no",   
         "min"."tr_mri"."supp_lot_no",   
         "min"."tr_mri"."qnty",   
         "min"."tr_mri"."rate",   
         "min"."tr_mri"."amt",   
         "min"."tr_mri"."rej_qnty",   
         "min"."tr_mri"."proc_ix",             
         "min"."tr_mri_hdr"."co_ix",   
         "min"."tr_mri_hdr"."ref_no",   
         "min"."tr_mri_hdr"."doc_dt",   
         "min"."tr_mri_hdr"."doc_type",   
         "min"."tr_mri_hdr"."ri",   
          null ,
			"min"."tr_mri"."qnty",
			"min"."tr_mri"."rej_qnty" 
    FROM "min"."tr_mri",   
         "min"."tr_mri_hdr"  
   WHERE ( "min"."tr_mri_hdr"."mri_hdr_ix" = "min"."tr_mri"."mri_hdr_ix" )    and
			( "min"."tr_mri"."ri" = 'R')
	union all
	SELECT "min"."tr_mri"."item_ix",   
         "min"."tr_mri"."batch_ix",   
         "min"."tr_mri"."lot_no",   
         "min"."tr_mri"."supp_lot_no",   
         "min"."tr_mri"."qnty",   
         "min"."tr_mri"."rate",   
         "min"."tr_mri"."amt",   
         "min"."tr_mri"."rej_qnty",	
          (select max(min.vdf_proc.proc_ix)
				from min.vdf_proc
				where isnull(min.tr_mri.proc_ix,0) =  min.vdf_proc.next_proc_ix
				  and min.df_item.base_ix = min.vdf_proc.base_ix) as proc_ix,
         "min"."tr_mri_hdr"."co_ix",   
         "min"."tr_mri_hdr"."ref_no",   
         "min"."tr_mri_hdr"."doc_dt",   
         "min"."tr_mri_hdr"."doc_type",   
         "min"."tr_mri_hdr"."ri",   
          null ,
			("min"."tr_mri"."qnty" * -1) ,
			("min"."tr_mri"."rej_qnty" * -1) 
    FROM "min"."tr_mri", 
         "min"."tr_mri_hdr",
			"min"."df_item"  
   WHERE ( "min"."tr_mri_hdr"."mri_hdr_ix" = "min"."tr_mri"."mri_hdr_ix" ) and
			( "min"."tr_mri"."item_ix" = "min"."df_item"."item_ix") and
			( "min"."tr_mri"."ri" = 'I')
	union all
	SELECT "min"."tr_mri"."item_ix", 
         "min"."tr_mri"."batch_ix",   
         "min"."tr_mri"."lot_no",   
         "min"."tr_mri"."supp_lot_no",   
         "min"."tr_mri"."qnty",   
         "min"."tr_mri"."rate",   
         "min"."tr_mri"."amt",   
         "min"."tr_mri"."rej_qnty",   
         round(isnull("min"."tr_mri"."proc_ix",0),0),             
         "min"."tr_mri_hdr"."co_ix",   
         "min"."tr_mri_hdr"."ref_no",   
         "min"."tr_mri_hdr"."doc_dt",   
         "min"."tr_mri_hdr"."doc_type",   
         "min"."tr_mri_hdr"."ri",   
         "min"."tr_mri_hdr"."pty_ix" ,
			"min"."tr_mri"."qnty" ,
			 0 
    FROM "min"."tr_mri",   
         "min"."tr_mri_hdr"  
   WHERE ( "min"."tr_mri_hdr"."mri_hdr_ix" = "min"."tr_mri"."mri_hdr_ix" )    and
			( "min"."tr_mri"."ri" = 'I') 
);



