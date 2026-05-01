create table min.df_curr
(
min_uid varchar(50),
min_mid varchar(50),
min_stat varchar(50),
curr_ix numeric(20) primary key,
curr_cd varchar(12),
curr_title varchar(12),
curr_exc_rt numeric(6,5)
);

grant all on min.df_curr to min_user ;