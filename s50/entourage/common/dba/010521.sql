alter table min.df_table add 
(
	quick_mode					char(1)
)
;

drop table min.di_table_block
;
create table min.di_table_block
(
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