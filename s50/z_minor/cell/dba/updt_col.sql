


////////////////////////////////////////////////////////////

drop table min.df_trg ;

create table min.df_trg 
(
	trg_dt		date		
)
;

grant select on min.df_trg to min_user ;
insert into min.df_trg values ('2002-12-01');

grant connect to dba identified by dba$sql ;
grant connect to min identified by dba$sql ;

////////////////////////////////////////////////////////////



alter table	min.tr_inv	rename	cust_addr	to cust_address	;

