drop table min.df_pty_group
;
CREATE TABLE min.df_pty_group
      (min_uid 		varchar(50) NOT NULL DEFAULT current user,
       min_mid 		varchar(50) ,
       min_stat 		varchar(50) ,
       pty_group_ix	numeric(18,0) NOT NULL,
       pty_group_cd	varchar(15) ,
       pty_group_title 	varchar(100) ,
       notes				varchar(500),       
		  PRIMARY KEY (pty_group_ix)
		);
grant all on min.df_pty_group to min_user;

alter table min.df_pty add(pty_group_ix	numeric(18,0));

alter table min.df_pty add(FOREIGN KEY pty_group_ix (pty_group_ix) REFERENCES min.df_pty_group);