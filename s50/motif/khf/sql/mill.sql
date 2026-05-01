//drop table min.df_mill
//;

create table min.df_mill
(
			min_uid 		varchar(50) NOT NULL DEFAULT current user,
			min_mid 		varchar(15)  ,
			min_stat 	varchar(15)  ,
			mill_ix 		bigint,
			mill_cd		varchar(50),
			mill_title	varchar(200) not null,
			narration 	varchar(250)
   , PRIMARY KEY (mill_ix)
   )
;
 
grant all on min.df_mill to min_user
;

create unique index mill_title
   on min.df_mill
	(mill_title) ;
