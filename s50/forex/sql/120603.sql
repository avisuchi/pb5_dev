//drop table min.tr_chq_ret_detl;
//drop table min.tr_chq_ret;

CREATE TABLE min.tr_chq_ret
(
	min_uid       		varchar(50) NOT NULL DEFAULT current user,
	min_mid       		varchar(50) NULL,
	min_stat      		varchar(50) NULL,
	chq_ret_ix    		numeric(18,0) NOT NULL,
	co_ix 			numeric(18,0) not NULL references min.df_co (co_ix),
	acyear_ix		numeric(18,0) not null references min.df_acyear(acyear_ix),
	docno 			varchar(20) NULL,
	docdt 			date NULL,
	cust_ix     		numeric(18,0) NULL references min.df_ac (ac_ix),
   bank_ix     		numeric(18,0) NULL references min.df_ac (ac_ix),	
	tot_amt       		numeric(15,2) NULL,
	chq_detials   		varchar(200) NULL,
   chq_no			   varchar(100) NULL,	
	fa_ix 			numeric(18,0) NULL references min.tr_fa(fa_ix),
	pb_ix 			numeric(18,0) NULL references min.df_pb(pb_ix),
	notes 			varchar(500) NULL,
	PRIMARY KEY (chq_ret_ix)
);

grant all on min.tr_chq_ret to min_user;

CREATE TABLE min.tr_chq_ret_detl
(
	chq_ret_detl_ix 		numeric(18,0) NOT NULL,
	chq_ret_ix      		numeric(18,0) NOT NULL references min.tr_chq_ret (chq_ret_ix),
	slno  					numeric(5,0) NOT NULL,
	sale_ix 					numeric(18,0) NULL references min.tr_sale (sale_ix),		
	amt   					numeric(15,2) NULL,
	PRIMARY KEY (chq_ret_detl_ix)
);

grant all on min.tr_chq_ret_detl to min_user;

alter table minsys.min_const modify const_value varchar(2000);