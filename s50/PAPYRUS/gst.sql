//w_df_state_1,w_df_gst_1,w_df_hsnsac_1

drop table min.df_state
;
create table min.df_state
(	min_uid 			varchar(50)DEFAULT current user,
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	state_ix			numeric(18,0),
	state_cd			varchar(20)not null,
	state_title		varchar(50)not null,
	gst_cd			varchar(20)not null,
	narr				varchar(100),
	primary key (state_ix)
);

grant  all on min.df_state to min_user
;


drop table min.df_hsnsac
;
create table min.df_hsnsac
(	min_uid 			varchar(50)DEFAULT current user,
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	hsnsac_ix		numeric(18,0),
	hsnsac_cd		varchar(10)not null,
	hsnsac_title	varchar(1500)not null,
	gst_catg			varchar(20) not null,
	stax_ix			numeric(18,0)  references min.df_st(st_ix),
	narr				varchar(100),
	primary key (hsnsac_ix)
);


CREATE unique INDEX hsnsac_cd
        ON min.df_hsnsac
        (hsnsac_cd);


grant  all on min.df_hsnsac to min_user;
alter table min.df_co add (gst_no	varchar(20));
alter table min.df_co add (state_ix	numeric(18,0));
alter table min.df_co add foreign key ( state_ix ) 
			references min.df_state( state_ix );

alter table min.df_ac add (gst_no	varchar(20),
aadhar_no varchar(20));

alter table min.df_ac add (state_ix	numeric(18,0));
alter table min.df_ac add foreign key ( state_ix ) 
			references min.df_state( state_ix );




alter table min.df_st add (gst_catg	varchar(20),
										calc_on varchar(10),
										tax4_amt numeric(10,2),
										tax4_title varchar(100),
										tax4_ac_ix numeric(18,0),
										foreign key tax4_ac_ix (tax4_ac_ix)	references min.df_ac (ac_ix));




alter table min.df_qlty add (hsnsac_ix numeric(18,0)  references min.df_hsnsac(hsnsac_ix));

alter table min.df_item add (hsnsac_ix numeric(18,0)  references min.df_hsnsac(hsnsac_ix));//for skccmum
alter table min.df_base add (hsnsac_ix numeric(18,0)  references min.df_hsnsac(hsnsac_ix));//for skcmumu
update min.df_st
set tax3_amt = 0
where tax3_amt is null ;
commit ;

//  will change as per databse
 drop view	min.vdf_gst_rt	;

create view	min.vdf_gst_rt
(gst_title,sgst_rt,cgst_rt,igst_rt,ugst_rt,sgst_ac_ix,cgst_ac_ix,igst_ac_ix,ugst_ac_ix,stax_ix)as
(	

  SELECT min.df_st.st_title,   
         min.df_st.tax1_amt,   
         min.df_st.tax2_amt,   
         min.df_st.tax3_amt,   
         min.df_st.tax4_amt, 
         min.df_st.tax1_ac_ix,   
         min.df_st.tax2_ac_ix,   
         min.df_st.tax3_ac_ix,   
			min.df_st.tax4_ac_ix,  
         min.df_st.st_ix  
    FROM min.df_st  

);

grant all on min.vdf_gst_rt to min_user ;


 drop view	min.vdf_item	;

create view	min.vdf_item
(item_cd,item_title,item_ix,hsnsac_ix)as
(	

  SELECT qlty_cd,   
         qlty_title,   
        	qlty_ix,
			hsnsac_ix  
    FROM min.df_qlty 

);

grant all on min.vdf_item to min_user ;

drop table min.tr_gst_detl ;
CREATE TABLE min.tr_gst_detl
	(min_mid		varchar(50),	
	gst_ix 			numeric(18,0) NOT NULL,	//uf_nextval( )
   trans_detl_ix	 	numeric(18,0) NOT NULL,
	hsnsac_ix		numeric(18,0) references min.df_hsnsac(hsnsac_ix),
	item_ix			numeric(18,0) ,
	state_ix			numeric(18,0) references min.df_state(state_ix),	
	ac_ix				numeric(18,0) NOT NULL references min.df_ac(ac_ix),
	co_ix				numeric(18,0) NOT NULL references min.df_co(co_ix),
	trans_type		varchar(2) NOT NULL,//purcahse,sale,sale return
	invoice_type		varchar(2) NOT NULL, // tax inv,purchase inv
	trans_no		varchar(50),
	trans_dt		date NOT NULL,
	trnas_item_amt		numeric(12,2) NOT NULL,	
	cgst_rate		numeric(10,2) NOT NULL,	
	igst_rate		numeric(10,2) NOT NULL,
	sgst_rate		numeric(10,2) NOT NULL,
	ugst_rate		numeric(10,2) NOT NULL,
	cgst_amt			numeric(10,2) NOT NULL,	
	igst_amt			numeric(10,2) NOT NULL,
	sgst_amt			numeric(10,2) NOT NULL,
	ugst_amt			numeric(10,2) NOT NULL,
	upload_flag		varchar(1) NOT NULL,
	upload_date		date,
	narr				varchar(250),
	primary key (gst_ix)); 			

CREATE  INDEX gst_ix
        ON min.tr_gst_detl
        (gst_ix);

grant  all on min.tr_gst_detl to min_user;




//alter table min.tr_purch_detl add (hsnsac_cd varchar(20)); //only for kf_nts

// for all gst need to create item master
create function min.wf_igst_rt(in arg_item_ix numeric(18))
returns decimal(10,2)
begin
  declare gst_rt decimal(10,2);
  select min.df_st.tax3_amt 
    into gst_rt
    from min.df_qlty,min.df_hsnsac,
    min.df_st where
    min.df_qlty.hsnsac_ix = min.df_hsnsac.hsnsac_ix and
    min.df_st.st_ix = min.df_hsnsac.st_ix and
    min.df_qlty.qlty_ix = arg_qlty_ix;
  return(gst_rt)
end
;
grant execute on min.wf_igst_rt to min_user ;




create function min.wf_sgst_rt(in arg_item_ix numeric(18))
returns decimal(10,2)
begin
  declare gst_rt decimal(10,2);
  select min.df_st.tax2_amt 
    into gst_rt
    from min.df_qlty,min.df_hsnsac,
    min.df_st where
    min.df_qlty.hsnsac_ix = min.df_hsnsac.hsnsac_ix and
    min.df_st.st_ix = min.df_hsnsac.st_ix and
    min.df_qlty.qlty_ix = arg_qlty_ix;
  return(gst_rt)
end
;
grant execute on min.wf_sgst_rt to min_user ;

create function min.wf_cgst_rt(in arg_item_ix numeric(18))
returns decimal(10,2)
begin
  declare gst_rt decimal(10,2);
  select min.df_st.tax1_amt 
    into gst_rt
    from min.df_qlty,min.df_hsnsac,
    min.df_st where
    min.df_qlty.hsnsac_ix = min.df_hsnsac.hsnsac_ix and
    min.df_st.st_ix = min.df_hsnsac.st_ix and
    min.df_qlty.qlty_ix = arg_qlty_ix;
  return(gst_rt)
end
;
grant execute on min.wf_cgst_rt to min_user ;

create function min.wf_ugst_rt(in arg_item_ix numeric(18))
returns decimal(10,2)
begin
  declare gst_rt decimal(10,2);
  select min.df_st.tax4_amt 
    into gst_rt
    from min.df_qlty,min.df_hsnsac,
    min.df_st where
    min.df_qlty.hsnsac_ix = min.df_hsnsac.hsnsac_ix and
    min.df_st.st_ix = min.df_hsnsac.st_ix and
    min.df_qlty.qlty_ix = arg_qlty_ix;
  return(gst_rt)
end
;
grant execute on min.wf_ugst_rt to min_user ;
// new addtion 050717

alter table min.tr_chal_inv add (consignee_ac_ix numeric(18,0),
										foreign key consignee_ac_ix (consignee_ac_ix)	references min.df_ac (ac_ix));

alter table min.df_st add (notes	varchar(200));
alter table min.tr_inv add (consignee_ac_ix numeric(18,0),
										foreign key consignee_ac_ix (consignee_ac_ix)	references min.df_ac (ac_ix));//for skccmum

