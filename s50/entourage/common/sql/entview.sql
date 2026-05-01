drop view min.vtr_hguest_curr_room
;
create view min.vtr_hguest_curr_room
//used:d_tr_rmbk_1_select
as
select 
	parent_ix as hguest_ix,
	max(room_ix) as room_ix
	from min.ti_room_dt
	where chkin_flg = 'Y'
	group by parent_ix
;

drop view min.vdf_rmtype_cnt
;
create view min.vdf_rmtype_cnt
// used:?
as
select
	hotel_ix,
	rmtype_ix,
	count(*) as room_cnt
	from min.df_room 
	group by hotel_ix, rmtype_ix 
;


drop view min.vti_room_pos
;
create view min.vti_room_pos
//used:d_house_pos
as
select room_ix,
	min(if chkin_flg = 'Y' then datetime('2100/01/01') else schd_arv_dtm endif) as schd_arv_dtm,
	max(if chkin_flg = 'Y' then schd_dep_dtm else datetime('1900/01/01') endif) as schd_dep_dtm,
	max(if chkin_flg = 'Y' then 1 else 0 endif) as occu_stat	
	from min.ti_room_dt
	group by room_ix;
	
drop view min.vti_exp_arv
;
create view min.vti_exp_arv
// used:d_exp_arv
as
select 	parent_ix
	from min.ti_rmtype_dt
	where slno = 1
union
select 	parent_ix
	from min.ti_room_dt
	where slno = 1
	  and chkin_flg <> 'Y';	

drop table min.r$_summary
;
create table min.r$_summary
(
	session_id			numeric(18,0),
	summary_1			varchar(2000)
)
;

drop table minsys.min_login_ctrl
;
create table minsys.min_login_ctrl
(
	dummy				numeric(1,0)
)
;
grant all on minsys.min_login_ctrl to min_user;

insert into minsys.min_login_ctrl
	(dummy) values (0);


drop table min.df_hguest_type
;
create table min.df_hguest_type 
(
	hguest_type_ix			numeric(18,0),
	hguest_type				char(1),
	pos						numeric(2,0),
	booking_flg				char(1),	
	room_flg					char(1),
	group_flg				char(1),
	fo_int_flg				char(1),			
	local_flg				char(1), //N=front office use, Y=POS use ???
	payment_flg				char(1),
	provisional_flg		char(1), //No FA Posting
	valid_for				varchar(15), 
// F:FrontOffSetl, P:POSSetl, B:POSBill, R:RoomXfer, C:Chrg&PaymEntry, A:Bookings, D:Dummy(w_tr_hguest_1), S:SettlementExclusive, G:Room+Group
	similar_types			varchar(15),
	hguest_type_title		varchar(50),	
	primary key (hguest_type)
)
;
grant all on min.df_hguest_type to min_user;

insert into min.df_hguest_type values (01,'B',01,'Y','N','N','N','N','N','N','A',  '',	  	'Reservation');
insert into min.df_hguest_type values (11,'R',11,'N','Y','N','N','N','N','N','CFBRG','RCH','Room Guest');
insert into min.df_hguest_type values (12,'C',12,'N','Y','N','N','N','N','N','CFBRG','RCH','Complimentary');
insert into min.df_hguest_type values (13,'H',13,'N','Y','N','N','N','N','N','CFBRG','RCH','House Use');
insert into min.df_hguest_type values (21,'T',21,'N','N','Y','N','N','N','N','CFBDG','',	'Group');
insert into min.df_hguest_type values (22,'I',22,'N','N','N','Y','N','N','N','CFD', '',	'Front Office');
insert into min.df_hguest_type values (31,'L',31,'N','N','N','N','Y','Y','N','CPBDS','',	'Settlement');
insert into min.df_hguest_type values (32,'O',32,'N','N','N','N','Y','N','N','CPBD','',	'O/s Sales');
insert into min.df_hguest_type values (33,'P',32,'N','N','N','N','Y','N','Y','D','',		'Not Posted');

commit ;

drop table min.df_pay_type
;
create table min.df_pay_type
(	ordr				numeric(3,0),
	pay_code			char(2),
	pay_type 		varchar(50),
	primary key 	(pay_code)
)
;

insert into min.df_pay_type values (01, 'C', 'Cash');	
insert into min.df_pay_type values (02, 'Q', 'Cheque');	
insert into min.df_pay_type values (03, 'D', 'Cr.Card');	
insert into min.df_pay_type values (04, 'X', 'BillToCo');	
insert into min.df_pay_type values (05, 'T', 'Trav.Chq');	
insert into min.df_pay_type values (06, 'G', 'GuestTrfr');	
insert into min.df_pay_type values (07, 'A', 'A/c.Trfr');
commit ;


drop view min.df_rest_sec
;
create view min.df_rest_sec
as
select 	pos_ix as rest_sec_ix,
			pos_title as rest_sec_title,
			pos_cd as rest_sec_cd,
			hotel_ix
from 		min.df_pos
;

drop view min.df_pay_mode
;
create view min.df_pay_mode 
as
select 	ch.cgpost_ix as pay_mode_ix,
			ch.cgpost_title as pay_mode_title,
			ch.cgpost_cd as pay_mode_cd,
			ch.pay_mode_type as pay_mode_type,
			cd.ac_ix as ac_ix
from		min.df_cgpost ch,
			min.df_cgpost_detl cd
where 	ch.cgpost_ix = cd.cgpost_ix
  and		cd.slno = 1
  and		ch.payment_type is not null
;

drop table min.r$_bill
;
create table min.r$_bill
(
	session_id			numeric(18,0),
	rowtype				numeric(1,0),
	part_no				numeric(4,0),
	slno					numeric(5,0),	
	hguest_ix			numeric(18,0),
	hguest_name			varchar(50),
	hguest_add			varchar(500),
	hguest_ctry			varchar(50),
	cust_title			varchar(50),
	tag_title			varchar(200),
	trv_title			varchar(50),
	pay_mode				varchar(50),
	room_no				varchar(20),
	pax					varchar(25),
	folio_no				varchar(20),
	chkin_dtm			datetime,
	chkout_dtm			datetime,
	chrg_dt				date,
	ref_no				varchar(20),
	narration			varchar(500),
	chrg_amt				numeric(12,2),
	bill_inst			varchar(250),
	payment_type		char(10),
	cgtype_ix			numeric(18,0),
	bill_ix				numeric(18,0),
	sum_type				numeric(1),
	sum_id				numeric(18)
)
;
drop table min.df_book_stat
;
create table min.df_book_stat
(	ordr							numeric(2,0),
	book_stat					char(2),					
	book_stat_title			varchar(50),
	primary key (book_stat)
)
;	

insert into min.df_book_stat values (01,'OK','OK');
insert into min.df_book_stat values (02,'WL','WaitList');
insert into min.df_book_stat values (03,'XX','Cancelled');
insert into min.df_book_stat values (04,'NS','NoShow');
insert into min.df_book_stat values (05,'NA','Refused');
insert into min.df_book_stat values (99,'**','Other');

commit ;

drop table min.df_inv_item_type
;
create table min.df_inv_item_type
(	ordr							numeric(2,0),
	item_type					varchar(10),					
	item_type_title			varchar(50),
	primary key (item_type)
)
;	

insert into min.df_inv_item_type values (01,'F&B','Food & Beverages');
insert into min.df_inv_item_type values (02,'LDY','Laundry');

commit ;

drop view min.vdf_pos_item
;
create view min.vdf_pos_item as
select  	p.hotel_ix,
			p.pos_ix,
		  	i.item_ix,
			i.item_cd,
			i.item_title,
			i.item_alter_title,
			i.item_cat_ix, 
		  	i.item_type,
			i.kitchen_ix,
			i.stax_ix,
			i.ltax_ix,
			i.disc_yn
	from 	min.df_inv_item i,
		  	min.df_pos p
	where locate(p.item_types, i.item_type) <> 0
;

drop view min.vdf_inv_item
;
create view min.vdf_inv_item as
select 	pi.pos_ix,
			pi.item_ix,
			pi.item_cd,
			pi.item_title,
			pi.item_alter_title,
			pi.item_cat_ix,
			pi.item_type,
			(if ip.inv_item_ix is not null then 
				ip.kitchen_ix 
			else if ih.inv_item_ix is not null then
				ih.kitchen_ix
			else
				pi.kitchen_ix
			endif endif) as kitchen_ix,
			(if ip.inv_item_ix is not null then 
				ip.stax_ix 
			else if ih.inv_item_ix is not null then
				ih.stax_ix
			else
				pi.stax_ix
			endif endif) as stax_ix,	 
			(if ip.inv_item_ix is not null then 
				ip.ltax_ix 
			else if ih.inv_item_ix is not null then
				ih.ltax_ix
			else
				pi.ltax_ix
			endif endif) as ltax_ix,
			(if ip.inv_item_ix is not null then 
				ip.disc_yn 
			else if ih.inv_item_ix is not null then
				ih.disc_yn
			else
				pi.disc_yn
			endif endif) as disc_yn
	from	{oj {oj 
			min.vdf_pos_item pi
			left outer join min.df_inv_item_pos ih 
				on string(pi.item_ix)+';;'+string(pi.hotel_ix) = string(ih.inv_item_ix)+';'+string(ih.pos_ix)+';'+string(ih.hotel_ix)}
			left outer join min.df_inv_item_pos ip
				on string(pi.item_ix)+';'+string(pi.pos_ix)+';'+string(pi.hotel_ix) = string(ip.inv_item_ix)+';'+string(ip.pos_ix)+';'+string(ip.hotel_ix)}
;				

drop table min.df_tax_type
;
create table min.df_tax_type 
(	ordr				numeric(2,0),
	tax_type			char(1),
	tax_type_title	varchar(50),
	primary key (tax_type)
)
;

insert into min.df_tax_type values(1, 'S', 'Sales Tax');
insert into min.df_tax_type values(2, 'U', 'Surcharge');
insert into min.df_tax_type values(3, 'L', 'Service Charges');
insert into min.df_tax_type values(4, 'E', 'Entertainment Tax');
insert into min.df_tax_type values(5, 'X', 'Expenditure Tax');
insert into min.df_tax_type values(6, 'Y', 'Luxury Tax');
insert into min.df_tax_type values(7, 'A', 'Amusement Tax');
insert into min.df_tax_type values(99, 'T', 'Tips');
commit ;

drop table min.r$_bill_tax
;
create table min.r$_bill_tax
(
	session_id		numeric(18,0),
	chrg_ix			numeric(18,0),
	
	slno				numeric(4,0),
	tax_ix			numeric(18,0), 
	col_amt			numeric(12,2), 
	stax_ix			numeric(18,0), 
	ltax_ix			numeric(18,0), 
	tax_type			char(1)
)
;

drop table min.di_table_block
;
create table min.di_table_block
(
	// temporary table 
	min_uid				varchar(50),	
	min_udt				datetime,
	min_node				varchar(50),
	table_ix				numeric(18,0),
	session_dt			date,
	session_ix			numeric(18,0),
	session_id			numeric(12,0),
	block_stat			char(1),
	guest_title			varchar(50),
	primary key (session_dt, session_ix, table_ix)	
)
;
grant all on min.di_table_block to min_user
;

commit ; // for all the insert statements