//exec in all db

alter publication min.minpubl1 delete table min.tr_nc_rcpt ;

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


alter publication min.minpubl1 delete table min.tr_nc_rcpt_detl ;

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


alter publication min.minpubl1 delete table min.tr_nc_issue ;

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


alter publication min.minpubl1 delete table min.tr_nc_issue_detl ;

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

alter publication min.minpubl1 add table min.tr_nc_rcpt ;

alter publication min.minpubl1 add table min.tr_nc_rcpt_detl ;

alter publication min.minpubl1 add table min.tr_nc_issue ;

alter publication min.minpubl1 add table min.tr_nc_issue_detl ;
