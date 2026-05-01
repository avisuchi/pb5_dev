alter table min.df_cust add(remarks varchar (250)) ;
alter table min.df_pos add(stax_no varchar (50)) ;
alter table min.df_cust add(cust_class varchar(250));

 

create table min.tr_wakeup
(	min_uid 			varchar(50),
 	min_udt 			datetime,
 	min_mid 			varchar(50),
 	min_stat			varchar(50),
	wakeup_ix 		numeric(18,0)not null,
	room_ix 			numeric(18,0)not null,
	wakeup_dtm 		datetime,
	epabx_chkd		char(1),
	notes				varchar(250),
	cancel_yn 		char(1),
	primary key (wakeup_ix),
	foreign key (room_ix) references min.df_room(room_ix)
)
;

grant all on min.tr_wakeup to min_user ;



1 cust master remarks added and reflected in reservation entry.
2 cust master cust class added and reflected in room rate list rpt.
3 pos master stax no added and reflected in bill print.
4 store purchase narrartion in ledger abbr
5 store ledger with fleet to delete
6 store ledger central stock in stock stmt window
7 payroll to see
8 wakeup call window to add and chk its working. w_tr_wakeup_1
9 rate list wise retrieve 

update min.tr_fa_detl
	min.tr_fa
set tr_fa_detl.narration = tr_fa.narration
where tr_fa.fa_ix = tr_fa_detl.fa_ix
and tr_fa.min_mid = 'd_tr_purch_1'
and tr_fa.narration is not null