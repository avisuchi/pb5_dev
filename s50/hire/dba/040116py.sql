//Create ptax

drop table	min.df_py_ptax	;

create table	min.df_py_ptax		
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
 	ptax_ix			   numeric(18,0)	not null								,
 	ptax_cd			   varchar(20)												,
	ptax_title        varchar(100)											,
   notes					varchar(500)											,	
	primary key	( ptax_ix )													
);	

grant all on min.df_py_ptax to min_user		;	


drop table	min.df_py_ptax_detl	;

create table min.df_py_ptax_detl				
(	
	ptax_detl_ix		numeric(18,0)	not null								,		
	ptax_ix			   numeric(18,0)	not null								,		
	slno					numeric(5,0)											,		
	min_amt				numeric(12,2)											,	
 	max_amt				numeric(12,2)											,
   ptax_rate         numeric(12,2)  			                     ,
	notes			      varchar(500)		    								,
	primary key	( ptax_detl_ix )										   	,	
	foreign key ptax_master_fk (ptax_ix)	references min.df_py_ptax (ptax_ix)			
);

grant all on min.df_py_ptax_detl	 to min_user		;	
 