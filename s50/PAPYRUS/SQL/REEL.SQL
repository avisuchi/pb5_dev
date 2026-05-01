drop table min.tr_reel
;
create table min.tr_reel
(
	grandparent_ix		numeric(18,0),
	parent_ix			numeric(18,0),
	itld_ix				numeric(18,0),
	reel_ix				numeric(18,0),
	slno 					numeric(5,0),
	reel_no				varchar(50),
	rec_dt				date,
	reel_len				numeric(10,0),
	reel_wid				numeric(7,2),
	reel_wt				numeric(10,3),
	len_unit				varchar(6),
	wid_unit				varchar(6),		
	primary key ( reel_ix )
)
;
grant all on min.tr_reel to min_user
;
	
create index tr_reel_i1 on min.tr_reel ( grandparent_ix )
;
create index tr_reel_i2 on min.tr_reel ( parent_ix )
;
create index tr_reel_i3 on min.tr_reel ( itld_ix )
;
create unique index tr_reel_i4 on min.tr_reel( reel_no )
// if a reel is returned, it will have a change of no.
;
create index tr_reel_i5 on min.tr_reel ( rec_dt )
;



drop table min.tr_reel_iss
;
create table min.tr_reel_iss
(
	grandparent_ix		numeric(18,0),
	parent_ix			numeric(18,0),
	itld_ix				numeric(18,0),
	reel_iss_ix			numeric(18,0),
	reel_ix				numeric(18,0),
	slno 					numeric(5,0),
	iss_dt				date,
	primary key ( reel_iss_ix ),
	foreign key ( reel_ix ) references min.tr_reel( reel_ix )
)
;
grant all on min.tr_reel_iss to min_user
;
	
create index tr_reel_iss_i1 on min.tr_reel_iss ( grandparent_ix )
;
create index tr_reel_iss_i2 on min.tr_reel_iss ( parent_ix )
;
create index tr_reel_iss_i3 on min.tr_reel_iss ( itld_ix )
;
create unique index tr_reel_iss_i4 on min.tr_reel_iss( reel_ix )
;
create index tr_reel_iss_i5 on min.tr_reel_iss ( iss_dt )
;


	