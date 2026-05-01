create index fh_fa_date	on min.tr_fa	( fa_date ) ;	

create index fd_ac_ix	on min.tr_fa_detl	( ac_ix ) ;

create index fd1_doc_ix	on min.tr_fa_doc	( doc_ix ) ;

create index fd2_item_ix	on min.tr_fa_item	( item_ix ) ;

create index ih_docdt	on min.tr_issue	( docdt ) ;

create index id_item_ix	on min.tr_issue_detl	( item_ix ) ;

create index ph_docdt	on min.tr_purch	( docdt ) ;

create index pd_item_ix	on min.tr_purch_detl	( item_ix ) ;
