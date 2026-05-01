drop TABLE min.tr_pmrcpt_issu_detl
;
drop TABLE min.tr_pmrcpt_issu
;
drop TABLE min.df_pmparty
;
drop TABLE min.df_item
;

CREATE TABLE min.df_item
(	min_uid 			varchar(50) NOT NULL DEFAULT current user,
   min_mid 			varchar(50)  ,
   min_stat 		varchar(50)  ,   
   item_ix 			numeric(18,0) NOT NULL ,
   item_cd 			varchar(15)  ,
   item_title 		varchar(50) NOT NULL ,
   item_uom 		varchar(10)  ,
	item_size		varchar(20)	,
   item_type 		varchar(30)  , 
	min_qnty 		numeric(20,4) NOT NULL ,
   max_qnty 		numeric(20,4) NOT NULL ,
   rol_qnty 		numeric(20,4) NOT NULL ,
   ord_qnty 		numeric(20,4) NOT NULL ,             
   notes 			varchar(500) , 
	req_for			varchar(30)  ,

	PRIMARY KEY (item_ix),
);
 
CREATE UNIQUE INDEX itemcd ON min.df_item (item_cd )
;

grant all on min.df_item to min_user
;

CREATE TABLE min.df_pmparty
(	min_uid 				varchar(50) NOT NULL DEFAULT current user,
   min_mid 				varchar(50)  ,
   min_stat 			varchar(50)  ,
   
	pmparty_ix 			numeric(18,0) NOT NULL ,
	pmparty_cd 			varchar(15)  NOT NULL,
   pmparty_title 		varchar(50)  ,
	pmparty_type		varchar(10)	,
   address  			varchar(250)  ,           
   notes 				varchar(100),

	PRIMARY KEY (pmparty_ix),
	unique(pmparty_cd)
);

grant all on min.df_pmparty to min_user
;

CREATE TABLE min.tr_pmrcpt_issu
( 	min_uid 				varchar(50) NOT NULL DEFAULT current user,
	min_mid 				varchar(15)  ,
	min_stat 			varchar(15)  ,
	
	pmrcpt_issu_ix 	numeric(18,0) NOT NULL ,
	co_ix 				numeric(18,0) NOT NULL,
	godown_ix 			numeric(18,0),		
	supplier_ix 		numeric(18,0) ,
	contractor_ix 		numeric(18,0) ,
	machine_ix			numeric(18,0),		
	rcpt_issu			varchar(10),
	ref_no 				varchar(15)  ,
	doc_dt 				date  ,
	sir_no				varchar(15),
	sir_dt				date NOT NULL,
	rcpt_issu_dt		date,
	particulars 		varchar(250),
	
	PRIMARY KEY (pmrcpt_issu_ix), 
	FOREIGN KEY supplier_ix (supplier_ix) REFERENCES min.df_pmparty ON DELETE  RESTRICT,
	FOREIGN KEY contractor_ix (contractor_ix) REFERENCES min.df_pmparty ON DELETE  RESTRICT,
	FOREIGN KEY co_ix (co_ix) REFERENCES min.df_co ON DELETE  RESTRICT,
	FOREIGN KEY godown_ix (godown_ix) REFERENCES min.df_godown ON DELETE  RESTRICT,
	FOREIGN KEY machine_ix (machine_ix) REFERENCES min.df_machine ON DELETE  RESTRICT
);

grant all on min.tr_pmrcpt_issu to min_user
;

CREATE TABLE min.tr_pmrcpt_issu_detl
(	pmrcpt_issu_detl_ix 		numeric(18,0), 
	pmrcpt_issu_ix 			numeric(18,0) NOT NULL ,
	
	slno 							numeric(5,0)  NOT NULL ,
	item_ix 						numeric(18,0) NOT NULL ,				
	itld_ix						numeric(18,0) ,
	qnty 							numeric(12,2) NOT NULL, 
	rate							numeric(12,2) ,
	item_value					numeric(12,2),

	PRIMARY KEY (pmrcpt_issu_detl_ix ), 
	FOREIGN KEY item_ix (item_ix) REFERENCES min.df_item ON DELETE  RESTRICT	, 
	FOREIGN KEY pmrcpt_issu_ix (pmrcpt_issu_ix) REFERENCES min.tr_pmrcpt_issu ON DELETE  RESTRICT
);

grant all on min.tr_pmrcpt_issu_detl to min_user
; 
