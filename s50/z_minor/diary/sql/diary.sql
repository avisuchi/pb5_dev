//drop table min.tr_diary_detl
//;
//drop table min.tr_diary
//;
//drop table min.df_job
//;
//drop table min.df_proj
//;
//drop table min.df_person
//;
//drop table min.df_jobtype
//;
//drop table min.df_clnt
//;

CREATE TABLE   min.df_clnt
 (
	  min_uid          varchar(50) NOT NULL DEFAULT current user,
	  min_mid          varchar(50) ,
     min_stat         varchar(50) ,
     clnt_ix          numeric(18,0)  NOT NULL,
     clnt_cd          varchar(15) ,
     clnt_title       varchar(50) ,
     notes            varchar(500),
	  primary key (clnt_ix)
 );
 
CREATE UNIQUE INDEX df_clnt_U1
        ON min.df_clnt (clnt_cd )
;

grant all on min.df_clnt to min_user
;

CREATE TABLE   min.df_jobtype
 (
      min_uid         varchar(50) NOT NULL DEFAULT current user,
      min_mid         varchar(50) ,
      min_stat        varchar(50) ,
      jobtype_ix      numeric(18,0)  NOT NULL,
      jobtype_cd      varchar(15) ,
      jobtype_title   varchar(50) ,
      notes           varchar(500),
	   primary key (jobtype_ix)
 );
 
CREATE UNIQUE INDEX df_jobtype_U1
        ON min.df_jobtype (jobtype_cd )
;

grant all on min.df_jobtype to min_user 
;

CREATE TABLE min.df_person
 (         
       min_uid        varchar(50) NOT NULL DEFAULT current user,
       min_mid        varchar(50) ,
       min_stat       varchar(50) ,
       person_ix      numeric(18,0) NOT NULL,
       person_cd      varchar(15) ,
       person_title   varchar(50) ,
       desg           varchar(20) ,
       addres         varchar(250) ,
       phone          varchar(25) ,
       join_dt        date ,
       notes          varchar(500),
	    primary key (person_ix)
);
 
CREATE UNIQUE INDEX df_person_U1
        ON min.df_person(person_cd )
;

grant all on min.df_person to min_user 
;

CREATE TABLE min.df_proj
 (       
       min_uid       varchar(50) NOT NULL   DEFAULT current user,
       min_mid       varchar(50) ,
       min_stat      varchar(50) ,
       proj_ix       numeric(18,0)  NOT NULL,
       proj_cd       varchar(15) ,
       proj_title    varchar(50) ,
       notes         varchar(500),
	    primary key (proj_ix)
 );
 
CREATE UNIQUE INDEX df_proj_U1
        ON min.df_proj(proj_cd )
 ;

grant all on min.df_proj to min_user
 ;

CREATE TABLE  "min"."df_job"
 (
       min_uid       varchar(50) default current user,
	    min_udt		   timestamp default current timestamp,
       min_mid       varchar(50),
       min_stat      varchar(50) ,
       job_ix        numeric(18,0)  NOT NULL,
       jobtype_ix    numeric(18,0),
       jobtype_cd 	varchar(15),
       clnt_ix       numeric(18,0),
       proj_ix       numeric(18,0),
       person_ix     numeric(18.0),
       window_name   varchar(200),
	    job_desc	   varchar(500),
       open_dt       date,
       open_reason   varchar(500),
       stat          char(1),
       report_id     varchar(10),
       module_name   varchar(50),
       section_name  varchar(50),
       primary key (job_ix),
       foreign key (clnt_ix) references min.df_clnt(clnt_ix),
       foreign key (proj_ix) references min.df_proj(proj_ix),
       foreign key (jobtype_ix) references min.df_jobtype(jobtype_ix)
);


GRANT ALL ON min.df_job TO min_user
;

CREATE TABLE  "min"."tr_diary"
 (
       min_uid       varchar(50) default current user,
	    min_udt		   timestamp default current timestamp,
       min_mid       varchar(50),
       min_stat      varchar(50) ,
       diary_ix      numeric(18,0),
       diary_dt      date,
       person_ix     numeric(18,0),
       primary key   (diary_ix),
       foreign key   (person_ix) references  min.df_person(person_ix)
);

GRANT ALL ON min.tr_diary TO min_user
;


CREATE TABLE  "min"."tr_diary_detl"
 (
       diary_ix      numeric(18,0),
       diary_detl_ix numeric(18,0),
       slno          numeric(4,0) ,
       job_ix        numeric(18,0),
       clnt_ix       numeric(18,0),
       proj_ix       numeric(18,0),
       hours         decimal(6,2),
       remarks       varchar(500),
       dstat         char(1),
       person_ix     numeric(18,0),
       diary_dt      date,
       primary key   (diary_detl_ix),
       foreign key   (diary_ix) references min.tr_diary(diary_ix),
       foreign key   (job_ix) references min.df_job(job_ix),
       foreign key   (clnt_ix) references min.df_clnt(clnt_ix),
       foreign key   (proj_ix) references min.df_proj(proj_ix)
                                                                                                  
);

GRANT ALL ON min.tr_diary_detl TO min_user
;

//drop table min.df_procl;

CREATE TABLE min.df_procl
(
 
 min_uid       varchar(50) default current user,
 min_udt		   timestamp default current timestamp,
 min_mid       varchar(50),
 min_stat      varchar(50) ,
 procl_ix      numeric(18,0)  ,
 proj_ix       numeric(18,0),
 clnt_ix       numeric(18,0),
 notes         char(60),
 primary key   (procl_ix),
 foreign key   (proj_ix) references min.df_proj(proj_ix),
 foreign key   (clnt_ix) references min.df_clnt(clnt_ix)
);
GRANT ALL ON min.df_proc1 TO min_user

;

CREATE TABLE  "min"."tr_work"
 (
       min_uid       varchar(50) default current user,
	    min_udt		   timestamp default current timestamp,
       min_mid       varchar(50),
       min_stat      varchar(50) ,
       work_ix      numeric(18,0),
		 code				varchar(50),
		 co_name       varchar(100),
		 co_person     varchar(100),
       address		   varchar(500),
	    phone_no	   varchar(100),
	    cell_no	      varchar(100),
		 email_add		varchar(100),
		 status			varchar(100),	
		 catg varchar(100),
		remarks varchar(100),
       primary key   (work_ix),
);

GRANT ALL ON min.tr_work TO min_user
;



CREATE TABLE  "min"."tr_work_detl"
 (
       work_ix      numeric(18,0),
       work_detl_ix numeric(18,0),
       slno          numeric(4,0) ,
       call_dt	      date,
       product       varchar(100),
       our_person    varchar(100),
       remarks   	 	varchar(500),
		 status			varchar(100),
		 nature varchar(100),
		purpose varchar(100),
		next_dt date,
		assigned_to varchar(100),
       primary key   (work_detl_ix),
       foreign key   (work_ix) references min.tr_work(work_ix)
                                                                                                  
);

GRANT ALL ON min.tr_work_detl TO min_user
;
