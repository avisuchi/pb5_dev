alter table min.df_base add(
 wsal_rt	numeric(10,2),
 dist_rt numeric(10,2),
 retail_rt		numeric(10,2)
)
;

alter table min.tr_itrn_color add (color_ix bigint,
			foreign key (color_ix) references min.df_color(color_ix));


create table min.df_cust
(min_uid 	varchar(50) NOT NULL DEFAULT current user,              
 min_mid 	varchar(50)  ,
 min_stat 	varchar(50)  ,
 cust_ix 	numeric(18,0),
 cust_cd		varchar(20),
 cust_title	varchar(100) not null,
 address 	varchar(250) ,
 rate_type	char(1) , //W=Wholesale/D=Distributor/R=Retailer
 ac_ix		numeric(18,0), 
 primary key (cust_ix),
 foreign key (ac_ix) references min.df_ac(ac_ix)
)
;
grant all on min.df_cust to min_user
;

CREATE TABLE min.df_st
      (
		min_uid 			varchar(50) NOT NULL DEFAULT current user,
		min_mid 			varchar(50)  ,
		min_stat 		varchar(50)  ,
		st_ix 			numeric(18,0) NOT NULL ,
		prn_no 			numeric(1,0) not null,
		st_title 		varchar(50) NOT NULL ,
		st_rate 			numeric(10,2)  ,
		st_sc_rate 		numeric(10,2)  ,
		st_catg 			varchar(15),
      st_decl_form_no varchar(50)  ,
		unique(st_title),
       PRIMARY KEY (st_ix));

grant all on min.df_st to min_user;

CREATE TABLE  min.tr_ord
    (	min_uid 			varchar(50)     NOT NULL DEFAULT current user,
		min_mid 			varchar(50)   ,
		min_stat 		varchar(50)  ,
		ord_ix 		numeric(18,0)    NOT NULL ,
		co_ix				numeric(18,0)       NOT null,		
		acyear_ix 		numeric(18,0)    NOT null,
		ord_no    	varchar(15),
     	ord_dt		date,
		cust_ix  		numeric(18,0) ,
		dely_prd 		varchar(100),	              	
		particulars 	varchar(250),		
        PRIMARY KEY (ord_ix)
	, FOREIGN KEY co_ix (co_ix)
       	 REFERENCES min.df_co
       	ON DELETE  RESTRICT
	, FOREIGN KEY cust_ix (cust_ix)
       	 REFERENCES min.df_cust
      	ON DELETE  RESTRICT
	, FOREIGN KEY acyear_ix (acyear_ix)
       	 REFERENCES min.df_acyear
       	ON DELETE  RESTRICT);
 
grant all on min.tr_ord to min_user;

CREATE UNIQUE INDEX ord_no
        ON min.tr_ord
        (ord_no,acyear_ix );

//drop table min.tr_ord_detl ;

CREATE TABLE min.tr_ord_detl
 ( ord_detl_ix numeric(18,0) NOT NULL ,
	ord_ix numeric(18,0)      NOT NULL ,
	slno numeric(5,0)         NOT NULL ,
	base_ix					bigint,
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

CREATE TABLE  min.tr_batch
		(min_uid 			varchar(50)     NOT NULL DEFAULT current user,
		min_mid 			varchar(50)   ,
		min_stat 		varchar(50)  ,
		batch_ix 		numeric(18,0)    NOT NULL ,
		co_ix				numeric(18,0)       NOT null,		
		acyear_ix 		numeric(18,0)    NOT null,
		batch_no    	varchar(15),
     	batch_dt			date,
		base_ix			bigint				NOT null,
		ord_ix	numeric(18,0) ,			              	
		particulars 	varchar(250),
		comp_yn			char(1),		
        PRIMARY KEY (batch_ix)
	, FOREIGN KEY co_ix (co_ix)
       	 REFERENCES min.df_co
       	ON DELETE  RESTRICT
	, FOREIGN KEY base_ix (base_ix)
       	 REFERENCES min.df_base
      	ON DELETE  RESTRICT
	, FOREIGN KEY acyear_ix (acyear_ix)
       	 REFERENCES min.df_acyear
       	ON DELETE  RESTRICT);
 
grant all on min.tr_batch to min_user;

CREATE UNIQUE INDEX batch_no
        ON min.tr_batch
        (batch_no,acyear_ix );

//drop table min.tr_batch_detl ;

CREATE TABLE min.tr_batch_detl
 ( batch_detl_ix numeric(18,0) NOT NULL ,
	batch_ix numeric(18,0)      NOT NULL ,
	slno numeric(5,0)            NOT NULL ,	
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
	tot_qnty					numeric(10,3),
	max_size					numeric(5,0),
   comp_yn   				char(1)
	 , PRIMARY KEY (batch_detl_ix)       
	 , FOREIGN KEY batch_ix (batch_ix
	 ) REFERENCES min.tr_batch
	 ON DELETE  RESTRICT,	
	foreign key (color_ix) references min.df_color(color_ix)
       );
grant all on min.tr_batch_detl to min_user; 

////////////////////////////////////////////


CREATE TABLE  min.tr_chal
    (	min_uid 			varchar(50)     NOT NULL DEFAULT current user,
		min_mid 			varchar(50)   ,
		min_stat 		varchar(50)  ,
		chal_ix 		numeric(18,0)    NOT NULL ,
		co_ix				numeric(18,0)       NOT null,		
		acyear_ix 		numeric(18,0)    NOT null,
		chal_no    	varchar(15),
     	chal_dt		date,
		cust_ix  		numeric(18,0) ,			              	
		particulars 	varchar(250),		
        PRIMARY KEY (chal_ix)
	, FOREIGN KEY co_ix (co_ix)
       	 REFERENCES min.df_co
       	ON DELETE  RESTRICT
	, FOREIGN KEY cust_ix (cust_ix)
       	 REFERENCES min.df_cust
      	ON DELETE  RESTRICT
	, FOREIGN KEY acyear_ix (acyear_ix)
       	 REFERENCES min.df_acyear
       	ON DELETE  RESTRICT);
 
grant all on min.tr_chal to min_user;

CREATE UNIQUE INDEX chal_no
        ON min.tr_chal
        (chal_no,acyear_ix );

//drop table min.tr_chal_detl ;

CREATE TABLE min.tr_chal_detl
 ( chal_detl_ix numeric(18,0) NOT NULL ,
	chal_ix numeric(18,0)      NOT NULL ,
	slno numeric(5,0)         NOT NULL ,
	base_ix					bigint,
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
	tot_qnty					numeric(10,3),
	max_size					numeric(5,0),
   rate	   				numeric(10,3),
	batch_detl_ix			numeric(18,0),
	container				varchar(100) 
	 , PRIMARY KEY (chal_detl_ix)       
	 , FOREIGN KEY chal_ix (chal_ix
	 ) REFERENCES min.tr_chal
	 ON DELETE  RESTRICT,
	foreign key (batch_detl_ix) references min.tr_batch_detl(batch_detl_ix),
	foreign key (base_ix) references min.df_base(base_ix),
	foreign key (color_ix) references min.df_color(color_ix)
    );
grant all on min.tr_chal_detl to min_user;

alter table min.tr_itrn add(for_alt char(1));
alter table min.tr_itrn add(batch_ix numeric(18,0),
				foreign key (batch_ix) references min.tr_batch(batch_ix));
alter table min.tr_itrn add(acyear_ix numeric(18,0),			
			foreign key (acyear_ix) references min.df_acyear(acyear_ix));

alter table min.tr_itrn add(rejected char(1));
update min.tr_itrn set rejected = 'N';

delete from min.tr_itrn_color;
delete from min.tr_itrn;


