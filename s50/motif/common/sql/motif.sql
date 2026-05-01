//drop table min.tr_chal_prod
//;
//drop table min.tr_chal_sale
//;
//drop table min.tr_itrn_detl
//;
//drop table min.tr_itrn
//;
//drop table min.tr_chal
//;
//drop table min.tr_batch_detl
//;
//drop table min.tr_batch
//;
//drop table min.tr_po
//;
//drop table min.tr_po_detl
//;
//drop table min.tr_ord_detl
//;
//drop table min.tr_ord
//;
//drop view min.vdf_item
//;
//drop table min.df_input
//;
//drop table min.df_input_hdr
//;
//drop table min.df_mproc
//;
//drop table min.df_proc
//;
//drop table min.df_item
//;
//drop table min.df_size
//;
//drop table min.df_color
//;
//drop table min.df_base
//;
//drop table min.df_rate
//;
//drop table min.df_rate_detl
//;
//drop table min.df_rtlist
//;
//drop table min.df_default_gdn
//;
//drop table min.df_pty_group
//;
//drop table min.df_pty
//;
//drop table min.df_agent
//;

//Acount Year Info

CREATE TABLE min.df_acyear
     (acyear_ix 		numeric(18,0) NOT NULL ,              
      short_yr 		varchar(50)  ,
      long_yr 			varchar(50)  ,
      from_dt 			date,
		to_dt   			date,
		acyr_closed_yn	varchar(3)
   , PRIMARY KEY (acyear_ix)
	, unique (short_yr));
 
grant all on min.df_acyear to min_user;

//Material Info : base 

create table min.df_base
(min_uid			varchar(50) NOT NULL DEFAULT current user,              
 min_udt			datetime default current timestamp,
 min_mid			varchar(50),
 min_stat 		varchar(50),
 base_ix			bigint,
 base_cd			varchar(20) not null,	
 base_title		varchar(100) not null,
 type				char(1), //R=Raw,F=Finished,O=Other
 xtype			char(1),//A=Accessories
 inuse			char(1), //N=No,Y=Yes
 unit			varchar(50),
 category	varchar(50),
 neg_stk_chk char(1),
 size_1		varchar(15),
 size_2		varchar(15),
 size_3		varchar(15),
 size_4		varchar(15),
 size_5		varchar(15),
 size_6		varchar(15),
 size_7		varchar(15),
 size_8		varchar(15),
 size_9		varchar(15),
 size_10		varchar(15),
 size_11		varchar(15),
 size_12		varchar(15),
 size_13		varchar(15),
 size_14		varchar(15),
 size_15		varchar(15),
 all_sizes	varchar(250),
 primary key (base_ix)
)
;
grant all on min.df_base to min_user
;

CREATE UNIQUE INDEX base_cd ON min.df_base (base_cd );

CREATE UNIQUE INDEX base_title ON min.df_base (base_title );

//Material Info (Child) : Color 

create table min.df_color
(base_ix			bigint,
 slno				numeric(5,0),
 color_ix		bigint,
 color_cd		varchar(20),	
 color_title	varchar(100) not null,
 primary key (color_ix),
 foreign key (base_ix) references  min.df_base(base_ix)
)
;
grant all on min.df_color to min_user
;

//Material Info (Child) : Size

create table min.df_size
(base_ix			bigint,
 slno				numeric(5,0),
 size_ix			bigint,
 size_cd			varchar(20),	
 size_title		varchar(100) not null,
 primary key (size_ix),
 foreign key (base_ix) references min.df_base(base_ix)
)
;
grant all on min.df_size to min_user
;

//Material Info (Generated) : Element 

create table min.df_item
(item_ix		bigint,
 base_ix		bigint,
 color_ix	bigint,
 size_ix		bigint,
 size_slno	numeric(5,0),
 item_cd		varchar(20),	
 item_title	varchar(100) not null,
 type			char(1), //R=Raw, F=Finished, O=Other
 slno			numeric(5,0),
 primary key (item_ix)
)
;
create index df_item_I1 on min.df_item( color_ix, size_ix )
;
create index df_item_I2 on min.df_item( color_ix, size_slno )
;
grant all on min.df_item to min_user
;

//Process title code info

create table min.df_mproc
(	mproc_ix			bigint,
	mproc_cd			varchar(20),
	mproc_title 	varchar(100) not null,
	mproc_type		varchar(1),
	full_convert	char(1),
	ex_mproc_title	varchar(100) ,
	slno				numeric(5,0),
 primary key (mproc_ix))
;
grant all on min.df_mproc to min_user

create unique index df_mproc_i1 on min.df_mproc( mproc_type )
;

//Process Info (Child) 

create table min.df_proc
(base_ix			bigint, // Finished Base Item
 slno				numeric(5,0),
 proc_ix			bigint, 
 mproc_ix		bigint,
 proc_rate		numeric(8,2),
 primary key (proc_ix),
 foreign key (base_ix) references min.df_base(base_ix),
 foreign key (mproc_ix) references min.df_mproc(mproc_ix)
)
;
grant all on min.df_proc to min_user
;

// Production Inputs (Header)
create table min.df_input_hdr
(min_uid			varchar(50) NOT NULL DEFAULT current user,              
 min_mid			varchar(50),
 min_stat 		varchar(50),
 input_hdr_ix	bigint,
 fin_base_ix	bigint,//redundant
 fin_color_ix	bigint,
 fin_size_ix_1	bigint,
 fin_size_ix_2	bigint,
 fin_size_ix_3	bigint,
 fin_size_ix_4	bigint,
 fin_size_ix_5	bigint,
 fin_size_ix_6	bigint,
 fin_size_ix_7	bigint,
 fin_size_ix_8	bigint,
 fin_size_ix_9	bigint,
 fin_size_ix_10	bigint,
 fin_size_ix_11	bigint,
 fin_size_ix_12	bigint,
 fin_size_ix_13	bigint,
 fin_size_ix_14	bigint,
 fin_size_ix_15	bigint,
 primary key (input_hdr_ix),
 foreign key (fin_color_ix) references min.df_color(color_ix),
 foreign key (fin_size_ix_1) references min.df_size(size_ix),
 foreign key (fin_size_ix_2) references min.df_size(size_ix),
 foreign key (fin_size_ix_3) references min.df_size(size_ix),
 foreign key (fin_size_ix_4) references min.df_size(size_ix),
 foreign key (fin_size_ix_5) references min.df_size(size_ix),
 foreign key (fin_size_ix_6) references min.df_size(size_ix),
 foreign key (fin_size_ix_7) references min.df_size(size_ix),
 foreign key (fin_size_ix_8) references min.df_size(size_ix),
 foreign key (fin_size_ix_9) references min.df_size(size_ix),
 foreign key (fin_size_ix_10) references min.df_size(size_ix),
 foreign key (fin_size_ix_11) references min.df_size(size_ix),
 foreign key (fin_size_ix_12) references min.df_size(size_ix),
 foreign key (fin_size_ix_13) references min.df_size(size_ix),
 foreign key (fin_size_ix_14) references min.df_size(size_ix),
 foreign key (fin_size_ix_15) references min.df_size(size_ix)
)
;
create unique index df_input_hdr_I1 on min.df_input_hdr(fin_base_ix, fin_color_ix)
;
grant all on min.df_input_hdr to min_user
;
	

// Production Inputs (Child) : Materials Required

create table min.df_input
(input_hdr_ix	bigint not null,
 slno				numeric(5,0) ,
 input_ix 		bigint,
 fin_base_ix	bigint, //redundant
 fin_color_ix	bigint,
 proc_ix			bigint,
 raw_base_ix	bigint, //redundant
 raw_color_ix	bigint,
 raw_size_ix_1	bigint,
 raw_qnty_1		numeric(8,4) ,
 raw_size_ix_2	bigint,
 raw_qnty_2		numeric(8,4) ,
 raw_size_ix_3	bigint,
 raw_qnty_3		numeric(8,4) ,
 raw_size_ix_4	bigint,
 raw_qnty_4		numeric(8,4) ,
 raw_size_ix_5	bigint,
 raw_qnty_5		numeric(8,4) ,
 raw_size_ix_6	bigint,
 raw_qnty_6		numeric(8,4) ,
 raw_size_ix_7	bigint,
 raw_qnty_7		numeric(8,4) ,
 raw_size_ix_8	bigint,
 raw_qnty_8		numeric(8,4) ,
 raw_size_ix_9	bigint,
 raw_qnty_9		numeric(8,4) ,
 raw_size_ix_10	bigint,
 raw_qnty_10		numeric(8,4) ,
 raw_size_ix_11	bigint,
 raw_qnty_11		numeric(8,4) ,
 raw_size_ix_12	bigint,
 raw_qnty_12		numeric(8,4) ,
 raw_size_ix_13	bigint,
 raw_qnty_13		numeric(8,4) ,
 raw_size_ix_14	bigint,
 raw_qnty_14		numeric(8,4) ,
 raw_size_ix_15	bigint,
 raw_qnty_15		numeric(8,4) ,
 remarks 			varchar(100) ,	
 primary key (input_ix),
 foreign key (input_hdr_ix) references min.df_input_hdr(input_hdr_ix),
 foreign key (proc_ix) references min.df_proc(proc_ix),
 foreign key (raw_color_ix) references min.df_color(color_ix),
 foreign key (raw_size_ix_1) references min.df_size(size_ix),
 foreign key (raw_size_ix_2) references min.df_size(size_ix),
 foreign key (raw_size_ix_3) references min.df_size(size_ix),
 foreign key (raw_size_ix_4) references min.df_size(size_ix),
 foreign key (raw_size_ix_5) references min.df_size(size_ix),
 foreign key (raw_size_ix_6) references min.df_size(size_ix),
 foreign key (raw_size_ix_7) references min.df_size(size_ix),
 foreign key (raw_size_ix_8) references min.df_size(size_ix),
 foreign key (raw_size_ix_9) references min.df_size(size_ix),
 foreign key (raw_size_ix_10) references min.df_size(size_ix),
 foreign key (raw_size_ix_11) references min.df_size(size_ix),
 foreign key (raw_size_ix_12) references min.df_size(size_ix),
 foreign key (raw_size_ix_13) references min.df_size(size_ix),
 foreign key (raw_size_ix_14) references min.df_size(size_ix),
 foreign key (raw_size_ix_15) references min.df_size(size_ix)
)
;
grant all on min.df_input to min_user
;

create view min.vdf_item
as
SELECT min.df_item.item_ix,   
         min.df_base.base_ix,   
         min.df_color.color_ix,   
         min.df_size.size_ix,   
         min.df_item.item_title,   
         min.df_base.base_cd,   
         min.df_base.base_title,   
         min.df_color.color_title,   
         min.df_size.size_title,   
         min.df_base.type,
  	 min.df_base.xtype,
	 min.df_base.category
    FROM min.df_base,   
         min.df_color,   
         min.df_item,   
         min.df_size  
   WHERE ( min.df_item.base_ix = min.df_base.base_ix ) and  
         ( min.df_color.color_ix = min.df_item.color_ix ) and  
         ( min.df_item.size_ix = min.df_size.size_ix ) and  
         ( ( min.df_base.inuse <> 'N' ) );

grant all on min.vdf_item to min_user
;

//Rate list

create table  min.df_rtlist
(	rtlist_ix		bigint,
	rtlist_cd		varchar(15),
	rtlist_title	varchar(50),
	primary key (rtlist_ix)
);
grant all on min.df_rtlist to min_user
;
//Rate master

create table min.df_rate
(	min_uid		varchar(50) NOT NULL DEFAULT current user,    
	min_mid		varchar(50),
	min_stat 	varchar(50),
	rate_ix		bigint ,
	rtlist_ix   bigint not null,
	base_ix		bigint not null,
	from_dt		date	 not null,
	disc_1 numeric(10,2) NULL,
        disc_2 numeric(10,2) NULL,
        disc_3 numeric(10,2) NULL,
	primary key (rate_ix),
 foreign key (base_ix) references min.df_base(base_ix),
 foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix)
);
grant all on min.df_rate to min_user
;

create unique index rtlst_base_dt_i on min.df_rate(rtlist_ix,base_ix,from_dt);


create table  min.df_rate_detl	
(	rate_ix			bigint,
	rate_detl_ix	bigint,
	slno				numeric(5,0),
	color_ix			bigint,
	rate_1					numeric(10,2),
	rate_2					numeric(10,2),
	rate_3					numeric(10,2),
	rate_4					numeric(10,2),
	rate_5					numeric(10,2),
	rate_6					numeric(10,2),
	rate_7					numeric(10,2),
	rate_8					numeric(10,2),
	rate_9					numeric(10,2),
	rate_10					numeric(10,2),
	rate_11					numeric(10,2),
	rate_12					numeric(10,2),
	rate_13					numeric(10,2),
	rate_14					numeric(10,2),
	rate_15					numeric(10,2),
	max_size					numeric(5,0),
	primary key (rate_detl_ix),
 foreign key (color_ix) references min.df_color(color_ix),
 foreign key (rate_ix) references min.df_rate(rate_ix)
);
grant all on min.df_rate_detl to min_user
;

//Agent information

create table min.df_agent
             (min_uid varchar(50) NOT NULL DEFAULT current user,
              min_mid varchar(50)  ,
              min_stat varchar(50)  ,
              agent_ix bigint  ,
              agent_title varchar(100) NOT NULL ,
              agent_cd varchar(15) ,
              notes varchar(100)              
       , PRIMARY KEY (agent_ix));

CREATE UNIQUE INDEX agent ON min.df_agent (agent_title);

GRANT ALL ON min.df_agent TO min_user ;


CREATE TABLE min.df_pty_group
      (min_uid 		varchar(50) NOT NULL DEFAULT current user,
       min_mid 		varchar(50) ,
       min_stat 		varchar(50) ,
       pty_group_ix	numeric(18,0) NOT NULL,
       pty_group_cd	varchar(15) ,
       pty_group_title 	varchar(100) ,
       notes				varchar(500),       
		  PRIMARY KEY (pty_group_ix)
		);
grant all on min.df_pty_group to min_user;

//Party info (Customer/Contractor/Supplier/Labour)

create table min.df_pty
(min_uid 	varchar(50) NOT NULL DEFAULT current user,              
 min_mid 	varchar(50)  ,
 min_stat 	varchar(50)  ,
 pty_ix 		bigint,
 pty_cd		varchar(20),
 pty_title	varchar(100) not null,
 ac_ix		numeric(18,0)  ,
 address 	varchar(250) ,
 type			char(1) , //C=Customer/O=Contractor/S=Supplier/L=Labour
 st_ix  		numeric(18,0) , 
 rtlist_ix  bigint,
 agent_ix	bigint,
 transporter varchar(100),
 notes	   varchar(500),
 state_cd   varchar(50),
 city_cd    varchar(50),
 bank_cd    varchar(250),
 cust_st_no varchar(100),
 cust_cst_no varchar(100),
 neg_stk_chk char(1),
 cust_disc	numeric(10,2),
 pty_group_ix	numeric(18,0),
 primary key (pty_ix),
foreign key (ac_ix) references min.df_ac(ac_ix),
foreign key (st_ix) references min.df_st(st_ix),
foreign key (pty_group_ix) references min.df_pty_group(pty_group_ix),
foreign key (agent_ix) references min.df_agent(agent_ix),
foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix));

grant all on min.df_pty to min_user
;

//default godown

create table min.df_default_gdn
 (min_uid 			varchar(50) NOT NULL DEFAULT current user,
  min_mid 			varchar(50)  ,
  min_stat 			varchar(50)  ,
  default_gdn_ix 	bigint  ,
  co_ix				numeric(18,0) ,
  pty_ix				bigint,
  neg_stk_chk		char(1),
  notes varchar(100) ,
unique(co_ix,pty_ix),
 PRIMARY KEY (default_gdn_ix),
foreign key (co_ix) references min.df_co(co_ix),
foreign key (pty_ix) references min.df_pty(pty_ix));

grant all on min.df_default_gdn to min_user;


//Order entry

CREATE TABLE  min.tr_ord
    (	min_uid 			varchar(50)     DEFAULT current user,
		min_mid 			varchar(50)   ,
		min_stat 		varchar(50)  ,
		ord_ix 			bigint				  NOT NULL ,
		co_ix				numeric(18,0)       NOT null,		
		acyear_ix 		numeric(18,0)    NOT null,
		ord_no    		varchar(15),
    ord_dt			date,
		pty_ref_no		varchar(30),
		pty_ref_dt		date,
		pty_ix  			bigint ,
		rtlist_ix		bigint ,
		rate_as_on_dt	date,
		dely_prd 		varchar(100),	              	
		particulars 	varchar(250),		
		adv_amt        numeric (10,2),
        PRIMARY KEY (ord_ix)
	, FOREIGN KEY co_ix (co_ix) REFERENCES min.df_co(co_ix) 
	, FOREIGN KEY pty_ix (pty_ix) REFERENCES min.df_pty(pty_ix)
	, FOREIGN KEY acyear_ix (acyear_ix)  REFERENCES min.df_acyear(acyear_ix) 	
	, FOREIGN KEY rtlist_ix (rtlist_ix) REFERENCES min.df_rtlist(rtlist_ix));
 
grant all on min.tr_ord to min_user;

CREATE UNIQUE INDEX ord_no  ON min.tr_ord (ord_no,acyear_ix );

//drop table min.tr_ord_detl ;

CREATE TABLE min.tr_ord_detl
 ( ord_detl_ix 			bigint  ,
	ord_ix 					bigint      	 ,
	slno 						numeric(5,0)    ,
	base_ix					bigint,
	color_ix					bigint not null,
	qnty_1					numeric(10,3),
	qnty_2					numeric(10,3),
	qnty_3					numeric(10,3),
	qnty_4					numeric(10,3),
	qnty_5					numeric(10,3),
	qnty_6					numeric(10,3),
	qnty_7					numeric(10,3),
	qnty_8					numeric(10,3),
	qnty_9					numeric(10,3),
   qnty_10					numeric(10,3),
   qnty_11					numeric(10,3),
	qnty_12					numeric(10,3),
	qnty_13					numeric(10,3),
	qnty_14					numeric(10,3),
	qnty_15					numeric(10,3),
	tot_qnty					numeric(10,3),
	max_size					numeric(5,0),
   comp_yn   				char(1)
	 , PRIMARY KEY (ord_detl_ix)       
	 , FOREIGN KEY ord_ix (ord_ix
	 ) REFERENCES min.tr_ord
	 ON DELETE  RESTRICT,
	foreign key (base_ix) references min.df_base(base_ix),
	foreign key (color_ix) references min.df_color(color_ix)
    );
grant all on min.tr_ord_detl to min_user;

////Batch Entry
//
CREATE TABLE  min.tr_batch
		(min_uid 		varchar(50)     NOT NULL DEFAULT current user,
		min_mid 			varchar(50)   ,
		min_stat 		varchar(50)  ,
		batch_ix 		bigint ,
		co_ix				numeric(18,0)    NOT null,		
		acyear_ix 		numeric(18,0)    NOT null,
		batch_no    	varchar(15),
     	batch_dt			date,
		base_ix			bigint				NOT null,
		ord_ix			bigint ,			              	
		particulars 	varchar(250),
		comp_yn			char(1),		
   PRIMARY KEY (batch_ix)
	, FOREIGN KEY co_ix (co_ix) REFERENCES min.df_co(co_ix)
	, FOREIGN KEY base_ix (base_ix) REFERENCES min.df_base(base_ix)
	, FOREIGN KEY acyear_ix (acyear_ix) REFERENCES min.df_acyear (acyear_ix)
	, FOREIGN KEY ord_ix (ord_ix) REFERENCES min.tr_ord (ord_ix));
 
grant all on min.tr_batch to min_user;

CREATE UNIQUE INDEX batch_no ON min.tr_batch (batch_no,acyear_ix );

//drop table min.tr_batch_detl ;

CREATE TABLE min.tr_batch_detl
 ( batch_detl_ix 			bigint ,
	batch_ix 				bigint ,
	slno 						numeric(5,0),	
	color_ix					bigint,
	qnty_1					numeric(10,3),
	qnty_2					numeric(10,3),
	qnty_3					numeric(10,3),
	qnty_4					numeric(10,3),
	qnty_5					numeric(10,3),
	qnty_6					numeric(10,3),
	qnty_7					numeric(10,3),
	qnty_8					numeric(10,3),
	qnty_9					numeric(10,3),
	qnty_10					numeric(10,3),
   qnty_11					numeric(10,3),
	qnty_12					numeric(10,3),
	qnty_13					numeric(10,3),
	qnty_14					numeric(10,3),
	qnty_15					numeric(10,3),
	tot_qnty					numeric(10,3),	
	max_size					numeric(5,0),
   comp_yn   				char(1)
	, PRIMARY KEY (batch_detl_ix)       
	, FOREIGN KEY batch_ix (batch_ix) REFERENCES min.tr_batch(batch_ix)
	, foreign key (color_ix) references min.df_color(color_ix)
       );
grant all on min.tr_batch_detl to min_user; 
	

////Purchase order Entry
//
CREATE TABLE  min.tr_po
		(min_uid 			varchar(50)     NOT NULL DEFAULT current user,
		min_mid 				varchar(50)   	,
		min_stat 			varchar(50)  	,
		po_ix					bigint 			,					
		acyear_ix			numeric(18,0)	not null,
		co_ix					numeric(18,0)	not null,
		po_no					varchar(15)		,
		po_dt					date,
		pty_ref_no			varchar(30)		,
		pty_ref_dt			date,
		pty_ix				bigint 			,
		ord_ix 				bigint 			,
		dely_prd				varchar(50)		,
		particulars			varchar(200)	,
		comp_yn				char(1)			,
		adj_1_amt			numeric(10,2)	,
		adj_1_rate			numeric(10,2)	,	
		adj_2_amt			numeric(10,2)	,
		adj_3_amt			numeric(10,2)	,
		adj_1_narr			varchar(200)	,
		adj_2_narr			varchar(200)	,
		adj_3_narr			varchar(200)	,
		total_amt			numeric(10,2)	,
	PRIMARY KEY (po_ix)
	, FOREIGN KEY co_ix (co_ix) REFERENCES min.df_co(co_ix)
	, FOREIGN KEY pty_ix (pty_ix) REFERENCES min.df_pty(pty_ix)
	, FOREIGN KEY acyear_ix (acyear_ix)	 REFERENCES min.df_acyear(acyear_ix)
	, FOREIGN KEY ord_ix (ord_ix) REFERENCES min.tr_ord(ord_ix));

CREATE TABLE min.tr_po_detl
 ( po_detl_ix 			bigint ,
	po_ix 				bigint ,
	slno 						numeric(5,0),
	base_ix					bigint,
	color_ix					bigint			not null,
	qnty_1					numeric(10,3),
	qnty_2					numeric(10,3),
	qnty_3					numeric(10,3),
	qnty_4					numeric(10,3),
	qnty_5					numeric(10,3),
	qnty_6					numeric(10,3),
	qnty_7					numeric(10,3),
	qnty_8					numeric(10,3),
	qnty_9					numeric(10,3),
	qnty_10					numeric(10,3),
   qnty_11					numeric(10,3),
	qnty_12					numeric(10,3),
	qnty_13					numeric(10,3),
	qnty_14					numeric(10,3),
	qnty_15					numeric(10,3),
	tot_qnty					numeric(10,3),
	tot_amt					numeric(12,2),
	rate_1					numeric(10,2),
	rate_2					numeric(10,2),
	rate_3					numeric(10,2),
	rate_4					numeric(10,2),
	rate_5					numeric(10,2),
	rate_6					numeric(10,2),
	rate_7					numeric(10,2),
	rate_8					numeric(10,2),
	rate_9					numeric(10,2),
	rate_10					numeric(10,2),
	rate_11					numeric(10,2),
	rate_12					numeric(10,2),
	rate_13					numeric(10,2),
	rate_14					numeric(10,2),
	rate_15					numeric(10,2),
	max_size					numeric(5,0),
   comp_yn   				char(1),
	mill_ix 					bigint
	 , PRIMARY KEY (po_detl_ix)       
	 , FOREIGN KEY po_ix (po_ix
	 ) REFERENCES min.tr_po
	 ON DELETE  RESTRICT,	
	 foreign key (color_ix) references min.df_color(color_ix)
	,foreign key (base_ix) references min.df_base(base_ix),
	 FOREIGN KEY mill_ix (mill_ix) REFERENCES min.df_mill(mill_ix)
	 );
grant all on min.tr_po_detl to min_user; 

////	Challan entry
//
//drop table min.tr_chal_sale;
//drop table min.tr_chal_prod;
//drop table min.tr_itrn_detl;
//drop table min.tr_itrn;
//drop table min.tr_chal;
//
//CREATE TABLE  min.tr_chal
//	(	min_uid 				varchar(50)     NOT NULL DEFAULT current user,
//		min_mid 				varchar(50)   	,
//		min_stat 			varchar(50)  	,	
//		chal_ix				bigint	,
//		acyear_ix			numeric(18,0),
//		co_ix					numeric(18,0),
//		chal_no				varchar(15),
//		chal_dt				date,
//		item_type  			char(1),
//		rec_iss    			char(1),
//		doc_type   			char(1),
//		po_ix					bigint,
//		ord_ix				bigint,
//		from_mproc_ix		bigint,
//		from_pty_ix			bigint,
//		from_status			char(1),
//		ref_chal_ix			bigint,
//		to_mproc_ix			bigint,
//		to_pty_ix			bigint,
//		to_status			char(1),
//		batch_ix				bigint,
//		fg_base_ix			bigint,
//		defect_pty_ix		bigint,
//		defect_dt			date,
//		defect_remarks		varchar(200),
//		primary key (chal_ix) ,
//foreign key (co_ix) references min.df_co(co_ix),
//foreign key (acyear_ix) references min.df_acyear(acyear_ix),
//foreign key (po_ix) references min.tr_po(po_ix),
//foreign key (ord_ix) references min.tr_ord(ord_ix),
//foreign key (from_mproc_ix) references min.df_mproc(mproc_ix),
//foreign key (from_pty_ix) references min.df_pty(pty_ix),
//foreign key (to_mproc_ix) references min.df_mproc(mproc_ix),
//foreign key (to_pty_ix) references min.df_pty(pty_ix),
//foreign key (fg_base_ix) references min.df_base(base_ix) ,
//foreign key (batch_ix) references min.tr_batch(batch_ix) ,
//foreign key (defect_pty_ix) references min.df_pty(pty_ix));
//	
//grant all on min.tr_chal to min_user;
//
//create table  min.tr_itrn
//(			min_uid 				varchar(50)     NOT NULL DEFAULT current user,
//			min_mid 				varchar(50)   	,
//			min_stat 			varchar(50)  	,
//			rec_iss				char(1)			,	
//			chal_ix				bigint			,
//			itrn_ix				bigint			,
//			itrn_no				varchar(15)		,
//			itrn_dt				date				,
//			mproc_ix				bigint			,
//			ex_proc				numeric(2,0)	,	
//			pty_ix				bigint			,
//			status				numeric(2,0)	,
//			ref_itrn_ix			bigint			,
//	primary key (itrn_ix) ,
//	foreign key (chal_ix) references min.tr_chal(chal_ix),
//	foreign key (mproc_ix) references min.df_mproc(mproc_ix),
//	foreign key (pty_ix) references min.df_pty(pty_ix));
//
//grant all on min.tr_itrn to min_user;
//
//	
// 
//create table min.tr_itrn_detl
//(		chal_ix			bigint,
//		itrn_ix 			bigint,
//		itrn_detl_ix	bigint,
//		row_type 		char(1),	  //= I (internal)
//		slno				numeric(5,0),
//		rec_iss	 		numeric(2,0),   //R/I
//		status			numeric(2,0),	//(rej/alt/normal)
//		base_ix				bigint,			// if this is F, fg_base_ix = base_ix
//		color_ix				bigint,			// if this is F, fg_color_ix = color_ix
//		batch_detl_ix		bigint,			// if this is F, fg_batch_detl_ix = batch_detl_ix
//		case_no				varchar(50),
//		lot_no				varchar(50),
//		qnty_1					numeric(10,3),
//		qnty_2					numeric(10,3),
//		qnty_3					numeric(10,3),
//		qnty_4					numeric(10,3),
//		qnty_5					numeric(10,3),
//		qnty_6					numeric(10,3),
//		qnty_7					numeric(10,3),
//		qnty_8					numeric(10,3),
//		qnty_9					numeric(10,3),
//		qnty_10					numeric(10,3),
//		qnty_11					numeric(10,3),
//		qnty_12					numeric(10,3),
//		qnty_13					numeric(10,3),
//		qnty_14					numeric(10,3),
//		qnty_15					numeric(10,3),
//		tot_qnty					numeric(10,3),
//		tot_amt					numeric(12,2),
//		rate_1					numeric(10,2),
//		rate_2					numeric(10,2),
//		rate_3					numeric(10,2),
//		rate_4					numeric(10,2),
//		rate_5					numeric(10,2),
//		rate_6					numeric(10,2),
//		rate_7					numeric(10,2),
//		rate_8					numeric(10,2),
//		rate_9					numeric(10,2),
//		rate_10					numeric(10,2),
//		rate_11					numeric(10,2),
//		rate_12					numeric(10,2),
//		rate_13					numeric(10,2),
//		rate_14					numeric(10,2),
//		rate_15					numeric(10,2),
//		max_size					numeric(5,0),
//		prog_rt_1					numeric(10,2),
//		prog_rt_2					numeric(10,2),
//		prog_rt_3					numeric(10,2),
//		prog_rt_4					numeric(10,2),
//		prog_rt_5					numeric(10,2),
//		prog_rt_6					numeric(10,2),
//		prog_rt_7					numeric(10,2),
//		prog_rt_8					numeric(10,2),
//		prog_rt_9					numeric(10,2),
//		prog_rt_10					numeric(10,2),
//		prog_rt_11					numeric(10,2),
//		prog_rt_12					numeric(10,2),
//		prog_rt_13					numeric(10,2),
//		prog_rt_14					numeric(10,2),
//		prog_rt_15					numeric(10,2),
//		pty_chgbl					char(1)  	 ,// this may have to be set to null in Internal rows sometimes
//		primary key (itrn_detl_ix) ,
//	foreign key (chal_ix) references min.tr_chal(chal_ix),
//	foreign key (base_ix) references min.df_base(base_ix),
//	foreign key (color_ix) references min.df_color(color_ix),
//	foreign key (itrn_ix) references min.tr_itrn(itrn_ix),
//	foreign key (batch_detl_ix) references min.tr_batch_detl(batch_detl_ix));
//
//grant all on min.tr_itrn_detl to min_user;
//		
////Finish	product against raw mateial
//
//create table  min.tr_chal_prod
//(	chal_ix					bigint,
//	chal_prod_ix			bigint,
//	batch_detl_ix			bigint not null,
//	slno						numeric(5,0),
//	qnty_1					numeric(10,3),
//	qnty_2					numeric(10,3),
//	qnty_3					numeric(10,3),
//	qnty_4					numeric(10,3),
//	qnty_5					numeric(10,3),
//	qnty_6					numeric(10,3),
//	qnty_7					numeric(10,3),
//	qnty_8					numeric(10,3),
//	qnty_9					numeric(10,3),
//	qnty_10					numeric(10,3),
//	qnty_11					numeric(10,3),
//	qnty_12					numeric(10,3),
//	qnty_13					numeric(10,3),
//	qnty_14					numeric(10,3),
//	qnty_15					numeric(10,3),
//	tot_qnty					numeric(10,3),		
//	primary key (chal_prod_ix) ,
//	foreign key (batch_detl_ix) references min.tr_batch_detl(batch_detl_ix),
//	foreign key (chal_ix) references min.tr_chal(chal_ix));
//
//grant all on min.tr_chal_prod to min_user;
//
//
//create table  min.tr_chal_sale
//(	chal_ix				bigint,
//	chal_sale_ix		bigint,
//	rtlist_ix			bigint ,
//	case_no				varchar(200),		
//	primary key (chal_sale_ix) ,
//	foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix),
//	foreign key (chal_ix) references min.tr_chal(chal_ix));
//
//grant all on min.tr_chal_prod to min_user;
//
//

			





