

create table min.tr_req_task
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  task_ix     number(18,0)  constraint tr_req_task_PK primary key,  
  ref_no      varchar2(15),
  doc_dt      date    not null,
  requestor	  varchar2(50),
  narration	  varchar2(500));

grant all on min.tr_req_task to min_user;

create table min.tr_req_task_detl
( task_ix     number(18,0)  not null constraint tr_req_task_detl_F1
                              references min.tr_req_task( task_ix ),
  task_detl_ix  number(18,0)  constraint tr_req_task_detl_PK primary key,
  slno		number(5,0),
  report_id		varchar2(50),
  report_title varchar2(100),	
  req_task		varchar2(2000),
  notes			varchar2(500));

grant all on min.tr_req_task_detl to min_user;