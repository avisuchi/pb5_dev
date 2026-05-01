drop table min.df_status;

CREATE TABLE min.df_status
        (status varchar(30) NOT NULL,
       value char(1) NOT NULL,
		 slno numeric(5,0),
		 primary key (value));

insert into min.df_status values ('Done','D',1);
insert into min.df_status values ('WIP','W',2);
insert into min.df_status values ('Alter','A',3);
insert into min.df_status values ('Reject','R',4);

grant all on min.df_status to min_user;