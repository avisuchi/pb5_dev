drop table min.df_dl;

create table min.df_dl 
(dl_id				varchar(10),
 min_dl				varchar(128),
 primary key (dl_id)
);

grant all on min.df_dl to min_user;
