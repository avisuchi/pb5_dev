//create table	min.df_site						
//(	
//	min_uid				varchar(50)		not null	default current user	,
//	min_mid				varchar(50)												,
//	min_stat				varchar(50)												,
//	site_ix				numeric(18,0)	not null								,
//	site_cd				varchar(20)												,
//	site_title			varchar(100)											,
//	site_seq_min		numeric(12,0)											,
//	site_seq_max		numeric(12,0)											,
//	notes					varchar(200)											,	
//	primary key (site_ix)			
//)
//;
//
alter table min.df_site add
(	site_seq_min			numeric(12,0),
	site_seq_max			numeric(12,0)
)
;

// WARNING ! SET SITE_SEQ_MIN & SITE_SEQ_MAX IN THE DATABASE FOR ALL SITES

