alter table min.df_mproc add
( full_convert	char(1) );

alter table min.tr_chal add ( use_conversion		char(1) );


update min.df_status set status = 'WIP' where value = 'W';
commit ;

alter table min.tr_chal drop ref_chal_ix ;


alter table min.tr_itrn add ( ref_id bigint );
create index tr_itrn_i1_ref_id on min.tr_itrn( ref_id );
alter table min.tr_itrn drop ex_proc;
alter table min.tr_itrn_detl drop rec_iss;
alter table min.tr_itrn_detl add ( rec_iss char(1));

alter table min.tr_chal add ( from_ref_id bigint, to_ref_id bigint );

alter table min.tr_itrn add (	base_ix				bigint			);
alter table min.tr_itrn add (
	foreign key (base_ix) references min.df_base(base_ix));

alter table min.tr_chal add ( from_ref_completed		char(1));

alter table min.tr_itrn add ( ref_completed				char(1));
alter table min.tr_itrn add ( row_type char(1) );

alter table min.df_pty add
	(neg_stk_chk					char(1));
update min.df_pty set neg_stk_chk = 'N' where type = 'C';
update min.df_pty set neg_stk_chk = 'N' where type = 'S';
commit ;

alter table min.df_base add
( neg_stk_chk					char(1));

alter table min.tr_chal add
( rtlist_ix			bigint);
alter table min.tr_chal add
( foreign key (rtlist_ix) references min.df_rtlist( rtlist_ix ));



alter table min.df_default_gdn add
( neg_stk_chk					char(1));

alter table min.df_mproc add (slno	numeric(5,0));

alter table min.tr_itrn_detl add
(		ref_itrn_detl_ix	bigint );

alter table min.tr_itrn_detl add
(batch_ix				bigint );
