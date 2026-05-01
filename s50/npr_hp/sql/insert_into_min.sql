
INSERT INTO min.df_co  
         ( min_mid,              
           co_ix,   
           co_cd,   
           co_title,   
           address
            )  
  ( SELECT  'd_df_co_1' ,
				minold.xf_co.co_ix,
				trim(minold.xf_co.co_code) ,          		      
      		trim(minold.xf_co.name),   
      		trim(minold.xf_co.add_1 )|| char(13) || char(10) ||   
      		trim(minold.xf_co.add_2 )|| char(13) || char(10) ||   
      		trim(minold.xf_co.add_3) 
      FROM minold.xf_co )
;

commit ;

drop index ac_title;
drop index ac_cd ;


  INSERT INTO min.df_ac  
         ( min_mid,              
           ac_ix,   
           ac_cd,   
           ac_title,   
           address,             
           co_ix   
            )  
  ( SELECT  'd_df_ac' ,
				minold.xf_achd.ac_ix,
				trim(minold.xf_achd.gl_code) || trim(minold.xf_achd.sl_code),          		      
      		trim(minold.xf_achd.name),   
      		trim(minold.xf_achd.add_1) || char(13) || char(10) ||   
      		trim(minold.xf_achd.add_2) || char(13) || char(10) ||   
      		trim(minold.xf_achd.add_3) || char(13) || char(10) ||    
         	trim(minold.xf_achd.add_4),           			   
         	minold.xf_achd.co_ix  
      FROM minold.xf_achd  
)  ;

commit ;

INSERT INTO min.df_cust 
         ( min_mid,              
           cust_ix,   
           cust_cd,   
           cust_title,   
           off_address,             
           res_address,
			  area_code   
            )  
  ( SELECT  'd_df_cust' ,
				minold.xf_cmas.cust_ix,
				trim(minold.xf_cmas.code) ,          		      
      		trim(minold.xf_cmas.name),   
      		trim(minold.xf_cmas.off_add_1) || char(13) || char(10) ||   
      		trim(minold.xf_cmas.off_add_2) || char(13) || char(10) ||   
      		trim(minold.xf_cmas.off_add_3),
           	trim(minold.xf_cmas.res_add_1) || char(13) || char(10) ||   
      		trim(minold.xf_cmas.res_add_2) || char(13) || char(10) ||   
      		trim(minold.xf_cmas.res_add_3) ,		   
         	minold.xf_cmas.area_code  
      FROM minold.xf_cmas  
 );
commit ;

INSERT INTO min.df_veh_type 
         ( min_mid,              
           veh_type_ix,   
           veh_cd,   
           veh_title  
            ) 
(	SELECT 
		'd_df_veh_type',
		minold.xf_vmas.vmas_ix,
		trim(minold.xf_vmas.code),
		trim(minold.xf_vmas.title)
	FROM minold.xf_vmas
);
commit ;

INSERT INTO min.tr_hire  
         ( min_mid,
           co_ix,   
           hire_ix,   
           hire_no,   
           veh_code,   
           veh_type_ix,   
           veh_no,   
           eng_no,   
           chas_no,   
           ins_with,   
           model,   
           dealer_ix,   
           dd_rem,   
           od_note,   
           bank_1,   
           bank_rest,   
           prnc,   
           hire_date,   
           hire_type,   
           hire_num,   
           tot_rec,   
           tot_pay,   
           agr_date,   
           hire_stat,   
           hire_flg,   
           ins_amt,   
           int_amt )  
 (SELECT 'd_tr_hire',
			minold.xf_hire.co_ix,   
         minold.xf_hire.hire_ix,   
         trim(minold.xf_hire.hire_no),   
         minold.xf_hire.veh_code,   
         minold.xf_hire.vmas_ix,   
         trim(minold.xf_hire.veh_no),   
         trim(minold.xf_hire.eng_no),   
         trim(minold.xf_hire.chas_no),   
         minold.xf_hire.ins_with,   
         minold.xf_hire.model,   
         minold.xf_hire.dealer_ix,   
         minold.xf_hire.dd_rem,   
         minold.xf_hire.od_note,   
         minold.xf_hire.bank_1,   
         minold.xf_hire.bank_rest,   
         minold.xf_hire.prnc,   
         minold.xf_hire.hire_date,   
         minold.xf_hire.hire_type,   
         minold.xf_hire.hire_num,   
         minold.xf_hire.tot_rec,   
         minold.xf_hire.tot_pay,   
         minold.xf_hire.agr_date,   
         minold.xf_hire.hire_stat,   
         minold.xf_hire.hire_flg,   
         minold.xf_hire.ins_amt,   
         minold.xf_hire.int_amt  
    FROM minold.xf_hire 
) ;
commit ;

INSERT INTO minold.xf_hire_cust
         ( hire_ix,	             
           cust_ix,   
           cust_type,
	   slno 
            )  
  ( SELECT 
	  hire_ix,
	  cust1_ix,
	  'C1',
	   1
    FROM  minold.xf_hire where cust1_ix is not null
 );

commit ;

INSERT INTO minold.xf_hire_cust
         ( hire_ix,	             
           cust_ix,   
           cust_type,
	   slno 
            )  
  ( SELECT 
	  hire_ix,
	  cust2_ix,
	  'C2',
	   2
    FROM  minold.xf_hire where cust2_ix is not null
 );

commit ;

INSERT INTO minold.xf_hire_cust
         ( hire_ix,	             
           cust_ix,   
           cust_type,
	   slno 
            )  
  ( SELECT 
	  hire_ix,
	  cust3_ix,
	  'I',
	   3
    FROM  minold.xf_hire where cust3_ix is not null
 );

commit ;

INSERT INTO minold.xf_hire_cust
         ( hire_ix,	             
           cust_ix,   
           cust_type,
	   slno 
            )  
  ( SELECT 
	  hire_ix,
	  cust4_ix,
	  'G1',
	   4
    FROM  minold.xf_hire where cust4_ix is not null
 );

commit ;

INSERT INTO minold.xf_hire_cust
         ( hire_ix,	             
           cust_ix,   
           cust_type,
	   slno 
            )  
  ( SELECT 
	  hire_ix,
	  cust5_ix,
	  'G2',
	   5
    FROM  minold.xf_hire where cust5_ix is not null
 );

commit ;

INSERT INTO minold.xf_hire_cust
         ( hire_ix,	             
           cust_ix,   
           cust_type,
	   slno 
            )  
  ( SELECT 
	  hire_ix,
	  cust6_ix,
	  'G3',
	   6
    FROM  minold.xf_hire where cust6_ix is not null
 );

commit ;

update minold.xf_hire_cust set hire_cust_detl_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( hire_cust_detl_ix ) from minold.xf_hire_cust )
	 where upper(seq_name) = upper('site_seq') ;

commit;

INSERT INTO min.tr_hire_cust_detl
         ( hire_cust_detl_ix,
	   hire_ix,	             
           cust_ix,   
           cust_type,
	   slno 
            )  
  ( SELECT hire_cust_detl_ix,
	   hire_ix,	             
           cust_ix,   
           cust_type,
	   slno 
    FROM  minold.xf_hire_cust 
 );

commit ;

INSERT INTO min.df_inex  
         ( min_mid,
           inex_ix,   
           inex_cd,   
           inex_title,   
           use_hire_chgs,   
           use_tot_rec,   
           use_hire_ac,   
           use_fa_ac_code )  
   (SELECT 'd_df_inex',
	   minold.xf_inex.inex_ix,   
           trim(minold.xf_inex.code),   
           trim(minold.xf_inex.title),   
           minold.xf_inex.use_hire_chgs,   
           minold.xf_inex.use_tot_rec,   
           minold.xf_inex.use_hire_ac,   
           minold.xf_inex.use_fa_ac_code  
    FROM minold.xf_inex 
) ;

commit;

INSERT INTO minold.xf_hire_rp  
         ( co_code,   
           pb_code,   
           rcv_date,   
           doc_no,   
           key_ext,   
           slno,   
           hire_no,   
           exp_code,   
           tran_code,   
           amt,   
           part,   
           hrtr_ix,   
           hire_ix,
			  inex_ix,
	   hire_adj_id )  
  (  SELECT minold.xf_hrtr.co_code,   
         minold.xf_hrtr.pb_code,   
         minold.xf_hrtr.rcv_date,   
         minold.xf_hrtr.doc_no,   
         minold.xf_hrtr.key_ext,   
         minold.xf_hrtr.slno,   
         minold.xf_hrtr.hire_no,   
         minold.xf_hrtr.exp_code,   
         minold.xf_hrtr.tran_code,   
         minold.xf_hrtr.amt,   
         minold.xf_hrtr.part,   
         minold.xf_hrtr.hrtr_ix,
	 minold.xf_hrtr.hire_ix,         
         minold.xf_hrtr.inex_ix,  
         minold.xf_hrtr.adj_id
    FROM minold.xf_hrtr  where pb_ix is null  and pb_code <>'#B'
);

commit;


INSERT INTO min.tr_hire_detl  
         ( hire_detl_ix,   
           hire_ix,   
           rp_date,   
           slno,
	   inex_ix,	   
           amt,
	   trans_type,   
           particular,
	   hire_adj_id )  
   ( SELECT rp.hrtr_ix,   
         rp.hire_ix,          
         rp.rcv_date,
	 rp.slno,
	 rp.inex_ix,     
         rp.amt,
	 rp.tran_code,   
         rp.part,
	 rp.hire_adj_id  
    FROM minold.xf_hire_rp rp     
) ;

				
commit;
 


INSERT INTO minold.xf_hrtr_rp  
         ( co_code,   
           pb_code,   
           rcv_date,   
           doc_no,   
           key_ext,   
           slno,   
           hire_no,   
           exp_code,   
           tran_code,   
           amt,   
           part,   
           hrtr_ix,   
           hire_ix,
	  		  inex_ix,
	   hire_adj_id )  
  (  SELECT minold.xf_hrtr.co_code,   
         minold.xf_hrtr.pb_code,   
         minold.xf_hrtr.rcv_date,   
         minold.xf_hrtr.doc_no,   
         minold.xf_hrtr.key_ext,   
         minold.xf_hrtr.slno,   
         minold.xf_hrtr.hire_no,   
         minold.xf_hrtr.exp_code,   
         minold.xf_hrtr.tran_code,   
         minold.xf_hrtr.amt,   
         minold.xf_hrtr.part,   
         minold.xf_hrtr.hrtr_ix,
	 minold.xf_hrtr.hire_ix,         
         minold.xf_hrtr.inex_ix ,
	 minold.xf_hrtr.adj_id  
    FROM minold.xf_hrtr  where pb_ix is  not null  
);

commit;


//received,paid

INSERT INTO minold.xf_fvch_detl  
         ( co_code,   
           rec_type,   
           pb_code,   
           fa_date,   
           doc_no,   
           key_ext,   
           ac_gl_code,   
           ac_sl_code,   
           amt_post,   
           narration,   
           item_rec,   
           fa_ix,   
           pb_ix,   
           ac_ix,  
           hire_ix,
	   hire_adj_id,
	   slno ,
	   inex_ix,
	   trans_code)   
   ( SELECT v."co_code",   
         v."rec_type",   
         v."pb_code",   
         v."fa_date",   
         v."doc_no",   
         v."key_ext",   
         v."ac_gl_code",   
         v."ac_sl_code",   
         r."amt" * -1,   
         v."narration",   
         v."item_rec",   
         v."fvch_ix",          
         v."pb_ix",   
         v."ac_ix",   
         v."hire_ix",   
         r."hire_adj_id",
	 1 ,
	 inex_ix,
	 r.tran_code 
    FROM "minold"."xf_fvch" v,   
         "minold"."xf_hrtr_rp" r 
   WHERE ( v."co_code" = r."co_code" ) and  
         ( v."pb_code" = r."pb_code" ) and  
         ( v."fa_date" = r."rcv_date" ) and  
         ( v."doc_no" = r."doc_no" ) and  
         ( v."key_ext" = r."key_ext" ) 
 ) ;

commit ;

//others

INSERT INTO minold.xf_fvch_detl  
         ( co_code,   
           rec_type,   
           pb_code,   
           fa_date,   
           doc_no,   
           key_ext,   
           ac_gl_code,   
           ac_sl_code,   
           amt_post,   
           narration,   
           item_rec,   
           fa_ix,   
           pb_ix,   
           ac_ix,  
           hire_ix,
	   slno )   
   ( SELECT v."co_code",   
         v."rec_type",   
         v."pb_code",   
         v."fa_date",   
         v."doc_no",   
         v."key_ext",   
         v."ac_gl_code",   
         v."ac_sl_code",   
         v."amt_post",   
         v."narration",   
         v."item_rec",   
         v."fvch_ix",          
         v."pb_ix",   
         v."ac_ix",   
         v."hire_ix",
	 1  
    FROM "minold"."xf_fvch" v where 
	v.rec_type <> '*' and v."amt_post" is not null
	and not exists
	(select null from  "minold"."xf_hrtr" r 
   		WHERE ( v."co_code" = r."co_code" ) and  
         	      ( v."pb_code" = r."pb_code" ) and  
         	      ( v."fa_date" = r."rcv_date" ) and  
         	      ( v."doc_no" = r."doc_no" ) and  
         	      ( v."key_ext" = r."key_ext" ) )
 ) ;

commit ;

INSERT INTO minold.xf_fvch_detl  
         ( co_code,   
           rec_type,   
           pb_code,   
           fa_date,   
           doc_no,   
           key_ext,   
           ac_gl_code,   
           ac_sl_code,   
           amt_post,   
           narration,   
           item_rec,   
           fa_ix,   
           pb_ix,   
           ac_ix,
	   slno)
   (select v.co_code,   
           v.rec_type,   
           v.pb_code,   
           v.fa_date,   
           v.doc_no,   
           v.key_ext,   
           p.ac_code,   
           null,   
           v.amt_post * -1,   
           v.narration,   
           v.item_rec,   
           v.fvch_ix,   
           v.pb_ix,   
           p.ac_ix,
	   2
    from minold.xf_fvch v,
	 minold.xf_pb p
       where v.co_code = p.co_code and
	     v.pb_code = p.pb_code and
	     v.rec_type <> '*' 
	);	
commit ;

update minold.xf_fvch_detl set fa_detl_ix = <     > + number(*) ;

commit;

update minsys.min_seq
	 set seq_value = 
	 ( select max( fa_detl_ix ) from minold.xf_fvch_detl )
	 where upper(seq_name) = upper('site_seq') ;

commit; 

update "minold"."xf_fvch" v,"minold"."xf_hrtr" r
	 set v.pb_code = 'RC'         
   WHERE ( v."co_code" = r."co_code" ) and  
         ( v."pb_code" = r."pb_code" ) and  
         ( v."fa_date" = r."rcv_date" ) and  
         ( v."doc_no" = r."doc_no" ) and  
         ( v."key_ext" = r."key_ext" ) and
	 ( r.tran_code = 'R');
  
commit;

update "minold"."xf_fvch" v,"minold"."xf_hrtr" r
	 set v.pb_code = 'PM'         
   WHERE ( v."co_code" = r."co_code" ) and  
         ( v."pb_code" = r."pb_code" ) and  
         ( v."fa_date" = r."rcv_date" ) and  
         ( v."doc_no" = r."doc_no" ) and  
         ( v."key_ext" = r."key_ext" ) and
	 ( r.tran_code = 'P');
  
commit;

update "minold"."xf_fvch" set pb_code = 'CB' where 
	pb_code in ('AB','AC','AS','BA','BB','BC','BD',
		'BI','BM','BP','CF','CH','DB','HC','KB',
		'PB','SA','UC')
commit;

update "minold"."xf_fvch" set pb_code = 'JH' where 
	pb_code ='LN'
commit;

// don't transfer enter only 8 pb
// drop through central

drop index "pb_cd";
drop index "pb_title";

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type,   
           ac_ix)  
 (SELECT 'd_df_pb',
	 minold.xf_pb.pb_ix,   
         trim(minold.xf_pb.pb_code),   
         trim(minold.xf_pb.name),   
         minold.xf_pb.pb_type,   
         minold.xf_pb.ac_ix  
    FROM minold.xf_pb  
);

commit;

*/

//updating pb and fa for pb code unique

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type)
  values ( 'd_df_pb_1',1,'JA','Journal (H.A.N.)','J');

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type)
  values ( 'd_df_pb_1',2,'JF','Journal (FD Dept.)','J');

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type)
  values ( 'd_df_pb_1',3,'JH','Journal ','J');

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type)
  values ( 'd_df_pb_1',4,'JN','Journal (H.N.)','J');

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type)
  values ( 'd_df_pb_1',5,'JL','Journal (Vehicle Lease Rent)','J');

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type)
  values ( 'd_df_pb_1',6,'RC','Receipts','J');

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type)
  values ( 'd_df_pb_1',7,'PM','Payments','J');

INSERT INTO min.df_pb  
         ( min_mid,           
           pb_ix,   
           pb_cd,   
           pb_title,   
           pb_type)
  values ( 'd_df_pb_1',8,'CB','Cash/Bank','J');

commit;

update minold.xf_fvch f set pb_ix =
	(select pb_ix from min.df_pb p where 
		f.pb_code = p.pb_cd);

commit;



INSERT INTO min.tr_fa  
         ( min_mid,           
           fa_ix,   
           co_ix,   
           pb_ix,   
           ref_no,   
           fa_date,   
           narration
	    )  
 (SELECT 'd_tr_fa_1',
			minold.xf_fvch.fvch_ix,			  
         minold.xf_fvch.co_ix,
			minold.xf_fvch.pb_ix,
			minold.xf_fvch.doc_no,           
         minold.xf_fvch.fa_date,
			minold.xf_fvch.narration
    FROM minold.xf_fvch WHERE rec_type <> '*')
 ;

commit ;

INSERT INTO min.tr_fa_detl  
         ( fa_ix,   
           fa_detl_ix,   
           ac_ix,   
           drcr,   
           amt,   
           slno,   
           hire_adj_id,  
           inex_ix )
 ( SELECT f.fa_ix,
	  f.fa_detl_ix,		
          f.ac_ix,
          if  f.amt_post >= 0  then 'D'
			else 'C' endif,
          f.amt_post  ,
	  slno,
	  hire_adj_id,
	  inex_ix
     FROM minold.xf_fvch_detl f where f.amt_post is not null
) ;

commit;




INSERT INTO min.tr_pend  
         ( min_mid,
           pend_ix,   
           co_ix,   
           pend_code,   
           hire_ix,   
           suit_date,   
           rec_date,   
           repr_name1,   
           repr_name2,   
           Particular,   
           pend_conf,   
           pend_setl,   
           pend_sol_name )  
(SELECT  'd_tr_pend',
			minold.xf_pend.pend_ix,   
         minold.xf_pend.co_ix,
			trim(minold.xf_pend.pend_code),
			minold.xf_pend.hire_ix,
   	   if trim(minold.xf_pend.suit_date) <> '' then
         	date(substr(minold.xf_pend.suit_date,1,2) +'/'+
				substr(minold.xf_pend.suit_date,3,2) +'/'+
				substr(minold.xf_pend.suit_date,5,2))
			else null endif,
			if trim( minold.xf_pend.rec_date) <> '' then  
	         date(substr(minold.xf_pend.rec_date,1,2) +'/'+
				substr(minold.xf_pend.rec_date,3,2) +'/'+
				substr(minold.xf_pend.rec_date,5,2))
			else null endif,   
         minold.xf_pend.repr_name1,   
         minold.xf_pend.repr_name2,   
         trim(minold.xf_pend.pend_part1) || char(13)|| char(10) ||  
         trim(minold.xf_pend.pend_part2) || char(13)|| char(10) ||
         trim(minold.xf_pend.pend_part3),   
         minold.xf_pend.pend_conf,   
         minold.xf_pend.pend_setl,   
         minold.xf_pend.pend_sol_name  
    FROM minold.xf_pend  
);

commit ;

INSERT INTO "min"."df_stage"  
         ( "stage_ix",   
           "code",   
           "slno",   
           "title" )  
    (SELECT "minold"."xf_stage"."stage_ix",   
         "minold"."xf_stage"."code",
			"minold"."xf_stage"."code",   
         "minold"."xf_stage"."title"  
    FROM "minold"."xf_stage"
) ;

commit ;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 1,
			(select stage_ix from minold.xf_stage
				where code = 1),   
         "minold"."xf_pend"."stage1"  
    FROM "minold"."xf_pend" 
) ;

commit;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 2,
			(select stage_ix from minold.xf_stage
				where code = 2),   
         "minold"."xf_pend"."stage2"  
    FROM "minold"."xf_pend" 
) ;

commit;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 3,
			(select stage_ix from minold.xf_stage
				where code = 3),   
         "minold"."xf_pend"."stage3"  
    FROM "minold"."xf_pend" 
) ;

commit;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 4,
			(select stage_ix from minold.xf_stage
				where code = 4),   
         "minold"."xf_pend"."stage4"  
    FROM "minold"."xf_pend" 
) ;

commit;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 5,
			(select stage_ix from minold.xf_stage
				where code = 5),   
         "minold"."xf_pend"."stage5"  
    FROM "minold"."xf_pend" 
) ;

commit;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 6,
			(select stage_ix from minold.xf_stage
				where code = 6),   
         "minold"."xf_pend"."stage6"  
    FROM "minold"."xf_pend" 
) ;

commit;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 7,
			(select stage_ix from minold.xf_stage
				where code = 7),   
         "minold"."xf_pend"."stage7"  
    FROM "minold"."xf_pend" 
) ;

commit;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 8,
			(select stage_ix from minold.xf_stage
				where code = 8),   
         "minold"."xf_pend"."stage8"  
    FROM "minold"."xf_pend" 
) ;

commit;

INSERT INTO "minold"."xf_pend_stage"  
         (    
           "pend_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat" )  
 (  SELECT "minold"."xf_pend"."pend_ix",
			 9,
			(select stage_ix from minold.xf_stage
				where code = 9),   
         "minold"."xf_pend"."stage9"  
    FROM "minold"."xf_pend" 
) ;

commit;

update minold.xf_pend_stage set pend_detl_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( pend_detl_ix ) from minold.xf_pend_stage )
	 where upper(seq_name) = upper('site_seq') ;

commit;

INSERT INTO "min"."tr_pend_detl"  
         ( "pend_ix",   
           "pend_detl_ix",   
           "slno",   
           "stage_ix",   
           "stage_stat")  
  ( SELECT "minold"."xf_pend_stage"."pend_ix",   
         "minold"."xf_pend_stage"."pend_detl_ix",   
         "minold"."xf_pend_stage"."slno",   
         "minold"."xf_pend_stage"."stage_ix",   
         "minold"."xf_pend_stage"."stage_stat"  
    FROM "minold"."xf_pend_stage" 
);

commit;

INSERT INTO "min"."df_acsl_gr"  
         ( "acsl_gr_cd",
	   "acsl_gr_title",	
	   "acsl_gr_ix" )   
	(select 
		max(gl_code),
		max(gl_code), 
		<   > + number(*)
	from minold.xf_achd 
	where trim(sl_code) <> '' group by gl_code
	);

commit;

update minsys.min_seq
	 set seq_value = 
	 ( select max( acsl_gr_ix ) from min.df_acsl_gr )
	 where upper(seq_name) = upper('site_seq') ;

commit; 

update min.df_ac ao set acsl_gr_ix = 
	(select gr.acsl_gr_ix from min.df_acsl_gr gr,minold.xf_achd ai
	 where  gr.acsl_gr_cd = ai.gl_code and
		ai.ac_ix = ao.ac_ix);

commit;

CREATE  INDEX "hire_adj_id_fa"
        ON "min"."tr_fa_detl"
        ("hire_adj_id" );
 

 
CREATE  INDEX "hire_adj_id_hire"
        ON "min"."tr_hire_detl"
        ("hire_adj_id" );
 





insert into min.df_area
	(area_ix,area_cd) 
	(select  <   > + number(*),
		max(area_code) from min.df_cust group by area_code
		having trim(max(area_code)) <> '')
;
update minsys.min_seq
	 set seq_value = 
	 ( select max( area_ix ) from min.df_area )
	 where upper(seq_name) = upper('site_seq') ;

commit;


update min.df_cust  o set area_ix = ( select area_ix  from
		min.df_area i where o.area_code = i. area_cd );

commit;
update min.tr_fa_detl fd,min.tr_hire_detl hd 
	set fd.hire_ix = hd.hire_ix where 
	fd.hire_adj_id = hd.hire_adj_id ;

commit; 

update min.df_ac am,min.tr_fa_detl fd,min.df_inex im
		set am.hire_ix = fd.hire_ix
		where am.ac_ix = fd.ac_ix and
		      fd.inex_ix = im.inex_ix and
		      im.inex_type = 'H'

commit;		
		

		



		 



