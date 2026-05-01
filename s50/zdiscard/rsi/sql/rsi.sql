//drop table min.tr_itrn_color
//;
//drop table min.tr_itrn
//;
//drop view vdf_base_type
//;
//drop table df_pty
//;
//drop table df_input
//;
//drop table df_input_hdr
//;
//drop table df_proc
//;
//drop table df_item
//;
//drop table df_size
//;
//drop table df_color
//;
//drop table df_base
//;

//Acount Year Info

CREATE TABLE "min"."df_acyear"
               (
		"acyear_ix" numeric(18,0) NOT NULL ,              
              	"short_yr" varchar(50)  ,
              	"long_yr" varchar(50)  ,
              	"from_dt" date,
		"to_dt"   date
       	, PRIMARY KEY ("acyear_ix")
	, unique (short_yr));
 
grant all on "min"."df_acyear" to min_user;

//Material Info : base 

create table min.df_base
(min_uid		varchar(50) NOT NULL DEFAULT current user,              
 min_udt		datetime default current timestamp,
 min_mid		varchar(50),
 min_stat 	varchar(50),
 base_ix		bigint,
 base_cd		varchar(20) not null,	
 base_title	varchar(100) not null,
 type			char(1), //R=Raw,F=Finished,O=Other
 xtype		char(1),//A=Accessories
 inuse		char(1), //N=No,Y=Yes
 unit			varchar(50),
 category	varchar(50),
 size_1		varchar(15),
 size_2		varchar(15),
 size_3		varchar(15),
 size_4		varchar(15),
 size_5		varchar(15),
 size_6		varchar(15),
 size_7		varchar(15),
 size_8		varchar(15),
 size_9		varchar(15),
 primary key (base_ix)
)
;
grant all on min.df_base to min_user
;

CREATE UNIQUE INDEX "base_cd"
        ON "min"."df_base"
        ("base_cd" );

CREATE UNIQUE INDEX "base_title"
        ON "min"."df_base"
        ("base_title" );


//Material Info (Child) : Color 

create table df_color
(base_ix			bigint,
 slno				numeric(5,0),
 color_ix		bigint,
 color_cd		varchar(20),	
 color_title	varchar(100) not null,
 primary key (color_ix),
 foreign key (base_ix) references  df_base(base_ix)
)
;
grant all on df_color to min_user
;

//Material Info (Child) : Size

create table df_size
(base_ix		bigint,
 slno			numeric(5,0),
 size_ix		bigint,
 size_cd		varchar(20),	
 size_title	varchar(100) not null,
 primary key (size_ix),
 foreign key (base_ix) references df_base(base_ix)
)
;
grant all on df_size to min_user
;

//Material Info (Generated) : Element 

create table df_item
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
create index df_item_I1 on df_item( color_ix, size_ix )
;
create index df_item_I2 on df_item( color_ix, size_slno )
;
grant all on df_item to min_user
;

//Process Info (Child) 

create table df_proc
(base_ix			bigint, // Finished Base Item
 slno				numeric(5,0),
 proc_ix			bigint,
 proc_cd			varchar(20),	
 proc_title		varchar(100) not null,//Internal Slno+':'+Proc_Cd
 proc_rate 		numeric(8,2),
 primary key (proc_ix),
 foreign key (base_ix) references df_base(base_ix)
)
;
grant all on df_proc to min_user
;

// Production Inputs (Header)

create table df_input_hdr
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
 primary key (input_hdr_ix),
 foreign key (fin_color_ix) references df_color(color_ix),
 foreign key (fin_size_ix_1) references df_size(size_ix),
 foreign key (fin_size_ix_2) references df_size(size_ix),
 foreign key (fin_size_ix_3) references df_size(size_ix),
 foreign key (fin_size_ix_4) references df_size(size_ix),
 foreign key (fin_size_ix_5) references df_size(size_ix),
 foreign key (fin_size_ix_6) references df_size(size_ix),
 foreign key (fin_size_ix_7) references df_size(size_ix),
 foreign key (fin_size_ix_8) references df_size(size_ix),
 foreign key (fin_size_ix_9) references df_size(size_ix)
)
;
create unique index df_input_hdr_I1 on df_input_hdr(fin_base_ix, fin_color_ix)
;
grant all on df_input_hdr to min_user
;
	

// Production Inputs (Child) : Materials Required

create table df_input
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
 remarks 		varchar(100) ,	
 primary key (input_ix),
 foreign key (input_hdr_ix) references df_input_hdr(input_hdr_ix),
 foreign key (proc_ix) references df_proc(proc_ix),
 foreign key (raw_color_ix) references df_color(color_ix),
 foreign key (raw_size_ix_1) references df_size(size_ix),
 foreign key (raw_size_ix_2) references df_size(size_ix),
 foreign key (raw_size_ix_3) references df_size(size_ix),
 foreign key (raw_size_ix_4) references df_size(size_ix),
 foreign key (raw_size_ix_5) references df_size(size_ix),
 foreign key (raw_size_ix_6) references df_size(size_ix),
 foreign key (raw_size_ix_7) references df_size(size_ix),
 foreign key (raw_size_ix_8) references df_size(size_ix),
 foreign key (raw_size_ix_9) references df_size(size_ix)
)
;
grant all on df_input to min_user
;


//Party info (Customer/Contractor/Supplier/Labour)

create table df_pty
(min_uid 	varchar(50) NOT NULL DEFAULT current user,              
 min_mid 	varchar(50)  ,
 min_stat 	varchar(50)  ,
 pty_ix 		bigint,
 pty_cd		varchar(20),
 pty_title	varchar(100) not null,
 address 	varchar(250) ,
 type			char(1) , //C=Customer/O=Contractor/S=Supplier/L=Labour
 primary key (pty_ix)
)
;
grant all on df_pty to min_user
;

create view vdf_item
as
SELECT "min"."df_item"."item_ix",   
         "min"."df_base"."base_ix",   
         "min"."df_color"."color_ix",   
         "min"."df_size"."size_ix",   
         "min"."df_item"."item_title",   
         "min"."df_base"."base_cd",   
         "min"."df_base"."base_title",   
         "min"."df_color"."color_title",   
         "min"."df_size"."size_title",   
         "min"."df_base"."type",
  	 "min"."df_base"."xtype",
	 "min"."df_base"."category"
    FROM "min"."df_base",   
         "min"."df_color",   
         "min"."df_item",   
         "min"."df_size"  
   WHERE ( "min"."df_item"."base_ix" = "min"."df_base"."base_ix" ) and  
         ( "min"."df_color"."color_ix" = "min"."df_item"."color_ix" ) and  
         ( "min"."df_item"."size_ix" = "min"."df_size"."size_ix" ) and  
         ( ( "min"."df_base"."inuse" <> 'N' ) );

grant all on vdf_item to min_user
;

create table min.tr_itrn
(
	min_uid					varchar(50) default current user,
	min_udt					datetime default current timestamp,
	min_mid					varchar(50),
	min_stat					varchar(50),
	itrn_ix					bigint,
	itrn_dt					date,
	rec_iss					tinyint,
	doc_no					varchar(15),
	pty_ix					bigint,
	base_ix					bigint,
	lot_no					varchar(25),
	batch_no					varchar(15),
	proc_ix					bigint,
	rate_1					numeric(8,2),	
	rate_2					numeric(8,2),	
	rate_3					numeric(8,2),	
	rate_4					numeric(8,2),	
	rate_5					numeric(8,2),	
	rate_6					numeric(8,2),	
	rate_7					numeric(8,2),	
	rate_8					numeric(8,2),	
	rate_9					numeric(8,2),
	grn_qnty 				numeric (10,3),
	primary key	(itrn_ix),
	foreign key (pty_ix) references min.df_pty(pty_ix),
	foreign key (base_ix) references min.df_base(base_ix),
	foreign key (proc_ix) references min.df_proc(proc_ix)
)
;

create table min.tr_itrn_color
(
	itrn_color_ix			bigint,
	itrn_ix					bigint,
	slno						tinyint,
	qnty_1					numeric(10,3),
	qnty_2					numeric(10,3),
	qnty_3					numeric(10,3),
	qnty_4					numeric(10,3),
	qnty_5					numeric(10,3),
	qnty_6					numeric(10,3),
	qnty_7					numeric(10,3),
	qnty_8					numeric(10,3),
	qnty_9					numeric(10,3),
	tot_qnty					numeric(10,3),
	primary key	(itrn_color_ix),
	foreign key (itrn_ix) references min.tr_itrn(itrn_ix)
)
;
