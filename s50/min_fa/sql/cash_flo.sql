drop table min.tmp_cash_flow ;

create table min.tmp_cash_flow
				(	session_id numeric(18,0) not null,
					co_ix numeric(18,0) not null,
					fa_ix numeric(18,0) not null,
					pb_ix numeric(18,0) not null,
					fa_date date,
					ac_ix numeric(18,0) not null,
					drcr char(1),
					amt numeric(18,2) ) ;

grant all on min.tmp_cash_flow to min_user ;

