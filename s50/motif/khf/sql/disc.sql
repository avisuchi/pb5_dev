drop table min.df_disc ;
create table min.df_disc
(	min_uid varchar(50)    NOT NULL DEFAULT current user,
   min_mid varchar(50)  ,
	disc_ix			bigint,
	disc_cd			varchar(20),
	disc_title   	varchar(100) not null,
	rate_1			numeric(5,2),
	rate_2			numeric(5,2),
	rate_3			numeric(5,2),
	rate_4			numeric(5,2),
   net_rate			numeric(15,10), 
 primary key (disc_ix))
;
grant all on min.df_disc to min_user
;

alter table min.tr_inv add (disc_ix bigint)
;
alter table min.tr_inv add(FOREIGN KEY "disc_ix" ("disc_ix") REFERENCES "min"."df_disc"
;
alter table min.tr_inv_detl modify cd_rate numeric(15,10)
;




