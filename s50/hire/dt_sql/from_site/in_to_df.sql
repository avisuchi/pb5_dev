//area

insert into min.df_area
	(	
	min_uid,
	min_mid,
	min_stat,
	area_ix,	
	area_cd	,		
	area_title,		
	notes)
select  min_uid,
	min_mid,
	min_stat,
	area_ix,	
	area_cd	,		
	area_title,		
	notes from min.xf_area;

commit;

//customer type

insert into min.df_cust_ty
	(cust_ty_ix,	
	 cust_ty_cd,	
	 cust_ty_title)
values(1,'C1','Customer - 1');

insert into min.df_cust_ty
	(cust_ty_ix,	
	 cust_ty_cd,	
	 cust_ty_title)
values(2,'C2','Customer - 2');

insert into min.df_cust_ty
	(cust_ty_ix,	
	 cust_ty_cd,	
	 cust_ty_title)
values(3,'C3','Customer - 3');

insert into min.df_cust_ty
	(cust_ty_ix,	
	 cust_ty_cd,	
	 cust_ty_title)
values(4,'I1','Introducer - 1');

insert into min.df_cust_ty
	(cust_ty_ix,	
	 cust_ty_cd,	
	 cust_ty_title)
values(5,'G1','Guarantor - 1');

insert into min.df_cust_ty
	(cust_ty_ix,	
	 cust_ty_cd,	
	 cust_ty_title)
values(6,'G2','Guarantor - 2');

insert into min.df_cust_ty
	(cust_ty_ix,	
	 cust_ty_cd,	
	 cust_ty_title)
values(7,'G3','Guarantor - 3');

commit;

//customer info

insert into min.df_cust
	(
	min_mid		,	
	cust_ix		,
	cust_cd		,
	cust_title	,	
	resi_addr	,	
	offi_addr	,	
	area_ix		,	
	cust_class	)
(select   
	'd_df_cust_1' ,	
	cust_ix       ,
	cust_cd       ,
	cust_title    ,
	res_address   ,
	off_address   ,	
	area_ix ,
	'C' from min.xf_cust);

commit;

//A/c Sl group

insert into min.df_acsl_gr(
	min_uid		,
	min_mid		,
	min_stat	,
	acsl_gr_ix	,
	acsl_gr_cd	,
	acsl_gr_title	,
	acsl_gr_type	,
	print_pos	,	
	notes	)
(select min_uid		,
	min_mid		,
	min_stat	,
	acsl_gr_ix	,
	acsl_gr_cd	,
	acsl_gr_title	,
	acsl_gr_type	,
	print_pos	,	
	notes from min.xf_acsl_gr );

//vehicle type 

insert into min.df_veh_ty
	(min_uid	,			
	min_mid		,		
	min_stat	,	
	veh_ty_ix	,
	veh_ty_cd	,
	veh_ty_title	,
	notes	)

(select min_uid ,     
	min_mid  ,    
	min_stat ,    
	veh_type_ix, 
	veh_cd   ,    
	veh_title  , 
	notes from min.xf_veh_type );

commit; 

//inserting in df_inex only requirement

	
insert into min.df_inex 
(min_uid, min_mid, min_stat, inex_ix, inex_cd, inex_title, inex_ty)
select min_uid, min_mid, min_stat, inex_ix, inex_cd, inex_title, inex_type   from min.xf_inex
	where not ( rtrim(substr( inex_cd, 2,1)) >= '0' and rtrim(substr(inex_cd, 2,1)) <= '9' )
	    or rtrim(substr(inex_cd,2)) = '01';

commit ;



// df_ac


alter table min.xf_acsl_gr add (hire_related char(1));

// tentative -- list to be corrected
update min.xf_acsl_gr set hire_related = 'Y'
	where rtrim(acsl_gr_cd) in ('5540','6115','6005','6300',
'8005','6112','6002','8003','7022','6100','7042','8500',
'1250','5800','2600','1300','6110','5514','6000','8000');

commit ;

alter table min.xf_ac add (hire_related char(1));

update min.xf_ac, min.xf_acsl_gr  set xf_ac.hire_related = 'N'
	where xf_ac.acsl_gr_ix = xf_acsl_gr.acsl_gr_ix
	  and xf_acsl_gr.hire_related is null;

commit ;

delete from min.df_acsl_gr where 
	'Y' = ( select hire_related from min.xf_acsl_gr
		where df_acsl_gr.acsl_gr_ix = xf_acsl_gr.acsl_gr_ix
		     and df_acsl_gr.acsl_gr_cd = xf_acsl_gr.acsl_gr_cd);

commit ;


insert into min.df_ac 
(min_uid, min_mid, min_stat, ac_ix, ac_cd, ac_title, address, phone, 
fax, itax, stax, ac_type, co_ix, print_pos, notes )
select  
min_uid, min_mid, min_stat, ac_ix, ac_cd, ac_title, address, phone, 
fax, itax, stax, ac_type, co_ix, print_pos, notes 
from min.xf_ac where acsl_gr_ix is null;

commit ;

insert into min.df_ac 
(min_uid, min_mid, min_stat, ac_ix, ac_cd, ac_title, address, phone, 
fax, itax, stax, ac_type, co_ix, print_pos, notes, acsl_gr_ix )
select  
min_uid, min_mid, min_stat, ac_ix, ac_cd, ac_title, address, phone, 
fax, itax, stax, ac_type, co_ix, print_pos, notes, acsl_gr_ix
from min.xf_ac where acsl_gr_ix is not null
	and xf_ac.hire_related = 'N';

commit ;

insert into min.df_ac
	( ac_ix, ac_cd, ac_title )
select 	acsl_gr_ix, acsl_gr_cd, acsl_gr_title
	from min.xf_acsl_gr 
	where hire_related = 'Y';

commit ; 

//Agrmnt from hire

insert into min.tr_agrmnt(
	min_mid	,agrmnt_ix,agrmnt_no,agrmnt_dt,co_ix,veh_ty_ix,veh_no,
	veh_make,veh_model,veh_eng_no,veh_chasis_no,asset_amt,initial_hire,
	finance_amt,hire_chrg,tot_insu_amt,
	is_running,
	is_status,narration)

(select 'd_tr_agrmnt_1',hire_ix,hire_no,agr_date,co_ix,veh_type_ix,veh_no,
	veh_code,model,eng_no,chas_no,prnc ,bank_1,
	bank_rest,int_amt,ins_amt,
	if (hire_stat = 'N') then 'Y' else 'N' endif,
	hire_stat ,narration from min.xf_hire);
	   
commit;


//agrmnt detl from hire detl

insert into min.tr_agrmnt_detl					
	(agrmnt_detl_ix,agrmnt_ix,slno,
	instl_slno,inex_ix,amt,due_dt,	
	rcvbl_paybl,	
	inex_ty,inex_type,
	narration)	
	
(select hd.hire_detl_ix ,hd.hire_ix , hd.slno ,
	hd.slno,df.inex_ix,amt,rp_date,	  
	if (hd.amt >= 0 ) then 'D' else 'C' endif ,
	df.inex_ty,
	if (hd.amt > 0 ) then '1' 
		else if (hd.amt < 0 ) then '2'  else '3' endif endif ,   
	particular from min.xf_hire_detl hd,
	min.xf_inex xf 
	left outer join min.df_inex df on df.inex_cd = xf.inex_cd
	where  hd.inex_ix = xf.inex_ix) ;

commit;

//updating inex_ix for Hire type

update min.tr_agrmnt_detl ad,min.xf_hire_detl hd,min.xf_inex i
set ad.inex_ix = 10000055359
where ad.agrmnt_detl_ix = hd.hire_detl_ix and
      i.inex_ix = hd.inex_ix and      
      rtrim(substr( inex_cd, 1,1)) = 'H' and
      ad.inex_ix is null;

commit ;

//updating ins policy inex

update min.tr_agrmnt_detl ad,min.xf_hire_detl hd,min.xf_inex i
set ad.inex_ix = 10000055419
where ad.agrmnt_detl_ix = hd.hire_detl_ix and
      i.inex_ix = hd.inex_ix and      
      rtrim(substr( inex_cd, 1,1)) = 'I' and
      ad.inex_ix is null;

commit ;

//updating insurance inex

update min.tr_agrmnt_detl ad,min.xf_hire_detl hd,min.xf_inex i
set ad.inex_ix = 10000055440
where ad.agrmnt_detl_ix = hd.hire_detl_ix and
      i.inex_ix = hd.inex_ix and      
      rtrim(substr( inex_cd, 1,1)) = 'N' and
      ad.inex_ix is null;

commit ;
		
	    
//customer detl

update  min.xf_hire_cust_detl set cust_type = 'C1' where cust_type is null;
update  min.xf_hire_cust_detl set cust_type = 'I1' where cust_type='I';

commit;

insert into min.tr_agrmnt_cust					
	(agrmnt_cust_ix,agrmnt_ix,slno,	
	cust_ix,
	cust_ty_ix,cust_ty_cd,area_ix,status )

(select hd.hire_cust_detl_ix,hd.hire_ix,hd.slno,
	hd.cust_ix,cty.cust_ty_ix,hd.cust_type,ad.area_ix,'E'
	from min.xf_hire_cust_detl hd
	left outer join 
	min.df_cust cd on hd.cust_ix = cd.cust_ix
	left outer join 
	min.df_area ad on ad.area_ix = cd.area_ix ,
	min.df_cust_ty cty
	where cty.cust_ty_cd = hd.cust_type);

commit;


// Fa header
insert into min.tr_fa
	(min_uid,min_mid,min_stat,fa_ix	,co_ix,	
	pb_ix,ref_no,fa_date,narration,notes,acyear_ix)
(select 
	min_uid,min_mid ,min_stat,fa_ix,co_ix, 	
	pb_ix,ref_no,fa_date,narration,notes,acyear_ix from min.xf_fa);

commit;

// fa_detl

//agrmnt_detl_ix

alter table min.xf_fa_detl add(agrmnt_detl_ix numeric(18,0)
		,new_inex_ix numeric(18,0),new_ac_ix numeric(18,0));

update min.xf_fa_detl xf,min.xf_hire_detl hd
set xf.agrmnt_detl_ix = hd.hire_detl_ix
where xf.hire_adj_id = hd.hire_adj_id;

commit ;

//new_inex_ix

update min.xf_fa_detl xf,min.df_inex i
set xf.new_inex_ix = i.inex_ix
where xf.inex_ix = i.inex_ix;

commit ;

update min.xf_fa_detl xf,min.xf_inex i
set xf.new_inex_ix = 10000055359
where xf.inex_ix = i.inex_ix and
      rtrim(substr( inex_cd, 1,1)) = 'H' and
      xf.new_inex_ix is null ;

commit ;

update min.xf_fa_detl xf,min.xf_inex i
set xf.new_inex_ix = 10000055419
where xf.inex_ix = i.inex_ix and
      rtrim(substr( inex_cd, 1,1)) = 'I' and
      xf.new_inex_ix is null ;

commit ;

update min.xf_fa_detl xf,min.xf_inex i
set xf.new_inex_ix = 10000055440
where xf.inex_ix = i.inex_ix and
      rtrim(substr( inex_cd, 1,1)) = 'N' and
      xf.new_inex_ix is null ;

commit ;

//new_ac_ix

update min.xf_fa_detl xf,min.df_ac ac
set xf.new_ac_ix = ac.ac_ix
where xf.ac_ix = ac.ac_ix ;

commit;

update min.xf_fa_detl xf,min.xf_ac ac
set xf.new_ac_ix = ac.acsl_gr_ix
where xf.ac_ix = ac.ac_ix  and xf.new_ac_ix is null;

commit;

//xf_fa_detl to tr_fa_detl

alter table min.tr_fa_detl delete foreign key fd_ac_fk;
alter table min.tr_fa_detl delete foreign key fd_agd_fk;
alter table min.tr_fa_detl delete foreign key fd_master_fk;

insert into min.tr_fa_detl
	(fa_detl_ix,fa_ix,slno,ac_ix,drcr,amt,narration,notes,
	cq_no,cq_clg_dt,cost_ix,adj_id,orig_adj_id,print_summary,	
	agrmnt_detl_ix,agrmnt_ix,inex_ix )

(select fa_detl_ix,fa_ix,slno,new_ac_ix,drcr,amt,narration,notes,
	cq_no,cq_clg_dt,cost_ix,adj_id,orig_adj_id,print_summary, 	
	agrmnt_detl_ix,hire_ix,new_inex_ix from min.xf_fa_detl) ; 

commit;

alter table min.tr_fa_detl add foreign key fd_master_fk (fa_ix) references min.tr_fa (fa_ix);	
	
alter table min.tr_fa_detl add foreign key fd_ac_fk (ac_ix)	references min.df_ac (ac_ix);

alter table min.tr_fa_detl add foreign key fd_agd_fk (agrmnt_detl_ix) references min.tr_agrmnt_detl (agrmnt_detl_ix);	

//add after adding df_trnty

update min.tr_agrmnt set trnty_ix = (select trnty_ix from min.df_trnty )
;
	       
	 	


	
	    
	    
	    
	 
