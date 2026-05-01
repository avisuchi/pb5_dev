drop table min.df_item		;

create table	min.df_item	
(	
	min_uid					varchar(50)		not null	default current user	,
	min_mid 					varchar(50)   											,
	min_stat					varchar(50)												,
	item_ix					numeric(18,0)	not null								,
	item_cd					varchar(15)												,
	item_title				varchar(50)												,
	item_uom					varchar(10)												,
	item_type				varchar(10) 											, 
	min_qnty					numeric(12,4)											,
	max_qnty					numeric(12,4)											,
	rol_qnty					numeric(12,4)											,
	ord_qnty					numeric(12,4)											,
	notes						varchar(200)             							,
	primary key (item_ix)	
);
 
grant all on min.df_item to min_user	;


drop table min.tr_purch ;

create table min.tr_purch
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	purch_ix					numeric(18,0)	not null								,
	docno						varchar(20)												,
	docdt						date														,
	co_ix						numeric(18,0)											,
	pb_ix						numeric(18,0)											,
	ac_ix						numeric(18,0)											,
	fa_ix						numeric(18,0)											,
	fa_inv_ix				numeric(18,0)											,
	value						numeric(12,2)											,
	other_adj				numeric(12,2)											,
	bill_value				numeric(12,2)											,
	narration				varchar(2000)											,
	adj_id					numeric(18,0)											,
	godown_ix				numeric(18,0)											,
	ac_docno					varchar(20)												,
	ac_docdt					date														,
	primary key (purch_ix) 
 );

grant all on min.tr_purch to min_user	;


drop table min.tr_purch_detl ;

create table min.tr_purch_detl
(
	purch_detl_ix			numeric(18,0)	not null								,
	purch_ix					numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	value						numeric(12,2)											,
	narration				varchar(200)											,
	itld_ix					numeric(18,0)											,
	part_no					varchar(20)												,
	qnty_cft					numeric(12,2)											,
	doc_no					varchar(20)												,
	doc_dt					date														,
	primary key (purch_detl_ix) 
);

grant all on min.tr_purch_detl to min_user	;


drop table min.tr_issue ;
 
create table min.tr_issue
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	issue_ix					numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	docno						varchar(20)												,
	docdt						date														,
	value						numeric(12,2)											,
	narration				varchar(2000)											,
	ac_ix						numeric(18,0)											,
	godown_ix				numeric(18,0)											,
	primary key (issue_ix)
);
 
grant all on min.tr_issue to min_user	;


drop table min.tr_issue_detl ;

create table min.tr_issue_detl
(
	issue_detl_ix			numeric(18,0)	not null								,
	issue_ix					numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	value						numeric(12,2)											,
	narration				varchar(200)											,
	equip_ix					numeric(18,0)											,
	act_ix					numeric(18,0)											,
	itld_ix					numeric(18,0)											,
	part_no					varchar(20)												,
	qnty_cft					numeric(12,2)											,
	primary key (issue_detl_ix)
);

grant all on min.tr_issue_detl to min_user	;


drop table min.tr_nc_rcpt ;
 
create table min.tr_nc_rcpt
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	nc_rcpt_ix				numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	docno						varchar(20)												,
	docdt						date														,
	value						numeric(12,2)											,
	narration				varchar(2000)											,
	godown_ix				numeric(18,0)											,
	primary key (nc_rcpt_ix)
);
 
grant all on min.tr_nc_rcpt to min_user	;


drop table min.tr_nc_rcpt_detl ;

create table min.tr_nc_rcpt_detl
(
	nc_rcpt_detl_ix		numeric(18,0)	not null								,
	nc_rcpt_ix				numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	value						numeric(12,2)											,
	narration				varchar(200)											,
	equip_ix					numeric(18,0)											,
	act_ix					numeric(18,0)											,
	part_no					varchar(20)												,
	primary key (nc_rcpt_detl_ix)
);

grant all on min.tr_nc_rcpt_detl to min_user	;


drop table min.tr_nc_issue ;
 
create table min.tr_nc_issue
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	nc_issue_ix				numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	docno						varchar(20)												,
	docdt						date														,
	value						numeric(12,2)											,
	narration				varchar(2000)											,
	godown_ix				numeric(18,0)											,
	primary key (nc_issue_ix)
);
 
grant all on min.tr_nc_issue to min_user	;


drop table min.tr_nc_issue_detl ;

create table min.tr_nc_issue_detl
(
	nc_issue_detl_ix		numeric(18,0)	not null								,
	nc_issue_ix				numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	value						numeric(12,2)											,
	narration				varchar(200)											,
	equip_ix					numeric(18,0)											,
	act_ix					numeric(18,0)											,
	part_no					varchar(20)												,
	primary key (nc_issue_detl_ix)
);

grant all on min.tr_nc_issue_detl to min_user	;


drop table min.tr_nc_rcpt ;
 
create table min.tr_nc_rcpt
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	nc_rcpt_ix				numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	docno						varchar(20)												,
	docdt						date														,
	value						numeric(12,2)											,
	narration				varchar(2000)											,
	godown_ix				numeric(18,0)											,
	primary key (nc_rcpt_ix)
);
 
grant all on min.tr_nc_rcpt to min_user	;


drop table min.tr_nc_rcpt_detl ;

create table min.tr_nc_rcpt_detl
(
	nc_rcpt_detl_ix		numeric(18,0)	not null								,
	nc_rcpt_ix				numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	value						numeric(12,2)											,
	narration				varchar(200)											,
	equip_ix					numeric(18,0)											,
	act_ix					numeric(18,0)											,
	part_no					varchar(20)												,
	primary key (nc_rcpt_detl_ix)
);

grant all on min.tr_nc_rcpt_detl to min_user	;


drop table min.tr_nc_issue ;
 
create table min.tr_nc_issue
(
	min_uid					varchar(50)		not null	default current user	,
	min_mid					varchar(50)												,
	min_stat					varchar(50)												,
	nc_issue_ix				numeric(18,0)	not null								,
	co_ix						numeric(18,0)											,
	docno						varchar(20)												,
	docdt						date														,
	value						numeric(12,2)											,
	narration				varchar(2000)											,
	godown_ix				numeric(18,0)											,
	primary key (nc_issue_ix)
);
 
grant all on min.tr_nc_issue to min_user	;


drop table min.tr_nc_issue_detl ;

create table min.tr_nc_issue_detl
(
	nc_issue_detl_ix		numeric(18,0)	not null								,
	nc_issue_ix				numeric(18,0)	not null								,
	slno						numeric(5,0)											,
	item_ix					numeric(18,0)											,
	qnty						numeric(12,4)											,
	rate						numeric(12,2)											,
	value						numeric(12,2)											,
	narration				varchar(200)											,
	equip_ix					numeric(18,0)											,
	act_ix					numeric(18,0)											,
	part_no					varchar(20)												,
	primary key (nc_issue_detl_ix)
);

grant all on min.tr_nc_issue_detl to min_user	;



//create unique column

create unique	itemcd	
	on	min.df_item	(item_cd)	;	

create unique	itemtitle
	on	min.df_item	(item_title)	;	



//foreign key	

alter table min.tr_purch
    add foreign key ph_co_ix_fk (co_ix)
       references min.df_co (co_ix);

alter table min.tr_purch
    add foreign key ph_pb_ix_fk (pb_ix)
       references min.df_pb (pb_ix);

alter table min.tr_purch
    add foreign key ph_ac_ix_fk (ac_ix)
       references min.df_ac (ac_ix);

alter table min.tr_purch
    add foreign key ph_god_ix_fk (godown_ix)
       references min.df_godown (godown_ix);

alter table min.tr_purch_detl
    add foreign key purch_master_fk (purch_ix)
       references min.tr_purch (purch_ix);

alter table min.tr_purch_detl
    add foreign key pd_it_ix_fk (item_ix)
       references min.df_item (item_ix);	

alter table min.tr_issue
    add foreign key ih_co_fk (co_ix)
       references min.df_co (co_ix);

alter table min.tr_issue
    add foreign key ih_ac_fk (ac_ix)
       references min.df_ac (ac_ix);

alter table min.tr_issue
    add foreign key ih_god_fk (godown_ix)
       references min.df_godown (godown_ix);

alter table min.tr_issue_detl
    add foreign key issu_master_fk (issue_ix)
       references min.tr_issue (issue_ix);

alter table min.tr_issue_detl
    add foreign key id_it_fk (item_ix)
       references min.df_item (item_ix);

alter table min.tr_issue_detl
    add foreign key id_equip_fk (equip_ix)
       references min.df_equip (equip_ix);

alter table min.tr_issue_detl
    add foreign key id_act_fk (act_ix)
       references min.df_act (act_ix);

alter table min.tr_nc_rcpt
    add foreign key nrh_co_fk (co_ix)
       references min.df_co (co_ix);

alter table min.tr_nc_rcpt
    add foreign key nrh_god_fk (godown_ix)
       references min.df_godown (godown_ix);

alter table min.tr_nc_rcpt_detl
    add foreign key nc_rcpt_master_fk (nc_rcpt_ix)
       references min.tr_nc_rcpt (nc_rcpt_ix);

alter table min.tr_nc_rcpt_detl
    add foreign key nrd_it_fk (item_ix)
       references min.df_item (item_ix);

alter table min.tr_nc_rcpt_detl
    add foreign key nrd_equip_fk (equip_ix)
       references min.df_equip (equip_ix);

alter table min.tr_nc_rcpt_detl
    add foreign key nrd_act_fk (act_ix)
       references min.df_act (act_ix);

alter table min.tr_nc_issue
    add foreign key nih_co_fk (co_ix)
       references min.df_co (co_ix);

alter table min.tr_nc_issue
    add foreign key nih_god_fk (godown_ix)
       references min.df_godown (godown_ix);

alter table min.tr_nc_issue_detl
    add foreign key nc_issue_master_fk (nc_issue_ix)
       references min.tr_nc_issue (nc_issue_ix);

alter table min.tr_nc_issue_detl
    add foreign key nid_it_fk (item_ix)
       references min.df_item (item_ix);

alter table min.tr_nc_issue_detl
    add foreign key nid_equip_fk (equip_ix)
       references min.df_equip (equip_ix);

alter table min.tr_nc_issue_detl
    add foreign key nid_act_fk (act_ix)
       references min.df_act (act_ix);

alter table min.tr_nc_rcpt
    add foreign key nrh_co_fk (co_ix)
       references min.df_co (co_ix);

alter table min.tr_nc_rcpt
    add foreign key nrh_god_fk (godown_ix)
       references min.df_godown (godown_ix);

alter table min.tr_nc_rcpt_detl
    add foreign key nc_rcpt_master_fk (nc_rcpt_ix)
       references min.tr_nc_rcpt (nc_rcpt_ix);

alter table min.tr_nc_rcpt_detl
    add foreign key nrd_it_fk (item_ix)
       references min.df_item (item_ix);

alter table min.tr_nc_rcpt_detl
    add foreign key nrd_equip_fk (equip_ix)
       references min.df_equip (equip_ix);

alter table min.tr_nc_rcpt_detl
    add foreign key nrd_act_fk (act_ix)
       references min.df_act (act_ix);

alter table min.tr_nc_issue
    add foreign key nih_co_fk (co_ix)
       references min.df_co (co_ix);

alter table min.tr_nc_issue
    add foreign key nih_god_fk (godown_ix)
       references min.df_godown (godown_ix);

alter table min.tr_nc_issue_detl
    add foreign key nc_issue_master_fk (nc_issue_ix)
       references min.tr_nc_issue (nc_issue_ix);

alter table min.tr_nc_issue_detl
    add foreign key nid_it_fk (item_ix)
       references min.df_item (item_ix);

alter table min.tr_nc_issue_detl
    add foreign key nid_equip_fk (equip_ix)
       references min.df_equip (equip_ix);

alter table min.tr_nc_issue_detl
    add foreign key nid_act_fk (act_ix)
       references min.df_act (act_ix);
