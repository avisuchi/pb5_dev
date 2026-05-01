ALTER TABLE "minold"."xf_co" ADD "co_ix" numeric(18,0);

ALTER TABLE "minold"."xf_pb" ADD ("pb_ix" numeric(18,0),"ac_ix" numeric(18,0));

ALTER TABLE "minold"."xf_achd" ADD ("ac_ix" numeric(18,0),"co_ix" numeric(18,0));

ALTER TABLE "minold"."xf_cmas" ADD "cust_ix" numeric(18,0);

ALTER TABLE "minold"."xf_vmas" ADD "vmas_ix" numeric(18,0);

ALTER TABLE "minold"."xf_stage" ADD "stage_ix" numeric(18,0);

ALTER TABLE "minold"."xf_pend" ADD ("pend_ix" numeric(18,0),"co_ix" numeric(18,0),
				    "hire_ix" numeric(18,0));

ALTER TABLE "minold"."xf_inex" ADD "inex_ix" numeric(18,0);

ALTER TABLE "minold"."xf_hire" ADD ("hire_ix" numeric(18,0),"co_ix" numeric(18,0),
			"cust1_ix" numeric(18,0),"cust2_ix" numeric(18,0),
			"cust3_ix" numeric(18,0),"cust4_ix" numeric(18,0),
			"cust5_ix" numeric(18,0),"cust6_ix" numeric(18,0),
			"vmas_ix" numeric(18,0),"dealer_ix" numeric(18,0));
ALTER TABLE "minold"."xf_fvch" ADD ("fvch_ix" numeric(18,0),"co_ix" numeric(18,0),
			"pb_ix" numeric(18,0),"ac_ix" numeric(18,0),"hire_ix" numeric(18,0));

ALTER TABLE "minold"."xf_hrtr" ADD ("hrtr_ix" numeric(18,0),"co_ix" numeric(18,0),
			"pb_ix" numeric(18,0),"hire_ix" numeric(18,0),
			"inex_ix" numeric(18,0),adj_id numeric(18,0));


//indexing

CREATE  INDEX "achd_cd"
        ON "minold"."xf_achd"
        ("gl_code" ,
       "sl_code","co_code" );
 
CREATE  INDEX "cust_cd"
        ON "minold"."xf_cmas"
        ("code" );
 
CREATE  INDEX "co_cd"
        ON "minold"."xf_co"
        ("co_code" );

CREATE  INDEX "pb_cd"
        ON "minold"."xf_pb"
        ("pb_code","co_code" );
 
CREATE  INDEX "hire_no"
        ON "minold"."xf_hire"
        ("hire_no","co_code" );
 
CREATE  INDEX "inex_cd"
        ON "minold"."xf_inex"
        ("code" );
 
CREATE  INDEX "veh_cd"
        ON "minold"."xf_vmas"
        ("code" );

CREATE  INDEX hrtr_index
        ON minold.xf_hrtr
        (co_code ,
       pb_code ,
       rcv_date ,
       doc_no ,
       key_ext );

CREATE  INDEX hrtr_co_hire_exp
        ON minold.xf_hrtr
        (co_code ,       
         hire_no ,
         exp_code );

 
CREATE  INDEX fvch_index
        ON minold.xf_fvch
        (co_code ,
       pb_code ,
       fa_date ,
       doc_no ,
       key_ext );

CREATE  INDEX co_hire_exp
        ON minold.xf_hrtr
        (co_code ,
       hire_no ,
       slno ,
       exp_code );

CREATE  INDEX rcvpay_hire_exp
        ON minold.xf_hire_rp
        (co_code ,
       hire_no ,
       slno ,
       exp_code );
 

 
CREATE  INDEX rp_hrtr_hire_exp
        ON minold.xf_hrtr_rp
        (co_code ,
       hire_no ,
       slno ,
       exp_code );
 
CREATE  INDEX rp_hrtr_doc_ext
        ON minold.xf_hrtr_rp
        (co_code ,
       pb_code ,
       rcv_date ,
       doc_no ,
       key_ext ); 


CREATE  INDEX fvch_co_doc_ext
        ON minold.xf_fvch_detl
        (co_code ,
       pb_code ,
       fa_date ,
       doc_no ,
       key_ext );


//Generating Primary Key



update minold.xf_co set co_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( co_ix ) from minold.xf_co )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_pb set pb_ix = <     > + number(*) ;



update minsys.min_seq
	 set seq_value = 
	 ( select max( pb_ix ) from minold.xf_pb )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_achd set ac_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( ac_ix ) from minold.xf_achd )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_cmas set cust_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( cust_ix ) from minold.xf_cmas )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_vmas set vmas_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( vmas_ix ) from minold.xf_vmas )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_stage set stage_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( stage_ix ) from minold.xf_stage )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_pend set pend_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( pend_ix ) from minold.xf_pend )
	 where upper(seq_name) = upper('site_seq') ;

update minold.xf_inex set inex_ix = <     > + number(*);

commit ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( inex_ix ) from minold.xf_inex )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_hire set hire_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( hire_ix ) from minold.xf_hire )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_fvch set fvch_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( fvch_ix ) from minold.xf_fvch )
	 where upper(seq_name) = upper('site_seq') ;

commit;

update minold.xf_fvch set pb_code = 'JH'  where
				pb_code = '00';

commit;

update minold.xf_hrtr set hrtr_ix = <     > + number(*) ;

update minsys.min_seq
	 set seq_value = 
	 ( select max( hrtr_ix ) from minold.xf_hrtr )
	 where upper(seq_name) = upper('site_seq') ;


commit;

insert into min.df_dealer
	(dealer_ix,dealer_cd) 
	(select  <   > + number(*),
		max(del_cd) from minold.xf_hire group by del_cd
		having trim(max(del_cd)) <> '')
;
update minsys.min_seq
	 set seq_value = 
	 ( select max( dealer_ix ) from min.df_dealer )
	 where upper(seq_name) = upper('site_seq') ;

commit;

//Updating other key

update minold.xf_achd  o set co_ix = ( select co_ix  from
		minold.xf_co i where o.co_code = i. co_code);

commit;

update minold.xf_pb  o set ac_ix = ( select ac_ix  from
		minold.xf_achd i where o.co_code = i. co_code and
		o.ac_code = i.gl_code);

commit;


update minold.xf_hire  o set co_ix = ( select co_ix  from
		minold.xf_co i where o.co_code = i. co_code);

commit;

update minold.xf_pend  o set co_ix = ( select co_ix  from
		minold.xf_co i where o.co_code = i. co_code);

commit;

update minold.xf_pend  o set hire_ix = ( select hire_ix  from
		minold.xf_hire i where o.co_code = i. co_code
		and o.pend_code = i.hire_no);

commit;

update minold.xf_hire  o set cust1_ix = ( select cust_ix  from
		minold.xf_cmas i where i.code = o. hire_code1);

commit;

update minold.xf_hire  o set cust2_ix = ( select cust_ix  from
		minold.xf_cmas i where i.code = o. hire_code2);

commit;

update minold.xf_hire  o set cust3_ix = ( select cust_ix  from
		minold.xf_cmas i where i.code = o. hire_intr);

commit;

update minold.xf_hire  o set cust4_ix = ( select cust_ix  from
		minold.xf_cmas i where i.code = o. hire_gaur1);
commit;

update minold.xf_hire  o set cust5_ix = ( select cust_ix  from
		minold.xf_cmas i where i.code = o. hire_gaur2);
commit;

update minold.xf_hire  o set cust6_ix = ( select cust_ix  from
		minold.xf_cmas i where i.code = o. hire_gaur3);

commit;

update minold.xf_hire  o set dealer_ix = ( select dealer_ix  from
		min.df_dealer i where i.dealer_cd = o. del_cd);

commit;

update minold.xf_hire  o set vmas_ix = ( select vmas_ix  from
		minold.xf_vmas i where i.code = o. veh_code);
commit;

update minold.xf_fvch  o set co_ix = ( select co_ix  from
		minold.xf_co i where o.co_code = i. co_code);
commit;

update minold.xf_fvch  o set pb_ix = ( select pb_ix  from
		minold.xf_pb i where o.pb_code = i. pb_code and 
					o.co_code = i. co_code);

commit;

update minold.xf_fvch  o set ac_ix = ( select ac_ix  from
		minold.xf_achd i where o.ac_sl_code = i. sl_code and
					o.ac_gl_code = i. gl_code and 
					o.co_code = i. co_code);
commit;

 update minold.xf_fvch o set hire_ix = 
        (  select max(i.hire_ix) from minold.xf_hrtr i 
          where i.co_code = o.co_code and
	 				i.pb_code = o.pb_code and
	 				i.rcv_date = o.fa_date and
	 				i.doc_no = o.doc_no and
					i.key_ext = o.key_ext and
					pb_ix is not null
            group by  i.co_code ,
	          			 i.pb_code,
	          			 i.rcv_date,
	          			 i.doc_no,i.key_ext,i.hire_ix
              );

commit;

update minold.xf_hrtr  o set co_ix = ( select co_ix  from
		minold.xf_co i where o.co_code = i. co_code);
commit;

update minold.xf_hrtr  o set pb_ix = ( select pb_ix  from
		minold.xf_pb i where o.pb_code = i. pb_code and 
					o.co_code = i. co_code);

commit;

update minold.xf_hrtr  o set hire_ix = ( select hire_ix  from
		minold.xf_hire i where o.hire_no = i. hire_no and 
					o.co_code = i. co_code);
commit;

update minold.xf_hrtr  o set inex_ix = ( select inex_ix  from
		minold.xf_inex i where o.exp_code = i. code);

commit;

update minold.xf_hrtr  set slno = 1 where slno is null;

commit;

update minold.xf_hrtr  o set adj_id = ( select min(hrtr_ix)  from
		minold.xf_hrtr i where 
			o.co_code = i.co_code and
			o.hire_no = i.hire_no and
			o.exp_code = i.exp_code
		  group by i.co_code,i.hire_no,i.exp_code
			);

commit;

commit;









