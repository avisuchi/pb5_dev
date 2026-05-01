//	//	11th Apr 2001


//Field Officer Info.

drop table	min.df_fldoff	;

create table	min.df_fldoff	
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
 	fldoff_ix			numeric(18,0)	not null								,
 	fldoff_cd			varchar(20)												,
	fldoff_title		varchar(100)											,
	fldoff_addr			varchar(200)											,
	notes					varchar(500)											,	
	primary key	( fldoff_ix )													
);	

grant all on min.df_fldoff to min_user		;	


alter table	min.df_area						
add	
(	
	fldoff_ix			numeric(18,0)								
);		

alter table min.df_area
	add foreign key area_fldoff_fk (fldoff_ix)	
		references min.df_fldoff (fldoff_ix)
;

alter table	min.df_trnty						
add	
(	
	trnty_type			varchar(1)								
);		

alter table	min.tr_agrmnt						
add	
(	
	ter_date				date				,
	ter_type				varchar(1)			
);		

alter table	min.df_fd						
add	
(	
	fa_post_dt				date				
);		

update	min.df_fd	
set		fa_post_dt	= fd_docdt		
where		fapost_yn = 'Y'	
;	

commit ;
