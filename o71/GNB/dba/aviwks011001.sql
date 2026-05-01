//alter table  "MIN"."DF_GNB_JOBTYPE" add(srv_yn char (1));
//
//ALTER TABLE MIN."DF_GNB_RJOB"
//       MODIFY ("AGGR_SPEC" VARCHAR2(2000));
//
//ALTER TABLE MIN."TR_GNB_RJOB_GP"
//       ADD ("GP_NO" VARCHAR2(15));
//
//drop index tr_gnb_rjob_gp_i1;
//create unique index tr_gnb_rjob_gp_i1 on tr_gnb_rjob_gp(rjob_ix);
//
//alter table min.tr_gnb_rjob_qc add
//( ok_unique number(12,0) );
//
//create table min.df_gnb_srv_due
//        (min_uid    number        default UID,   
//  			min_udt    date          default SYSDATE,
//  			min_mid    varchar2(50),
//  			min_stat   varchar2(50),
//       srv_due_ix number (18,0) constraint df_srv_due_PK primary key,
//       model_ix number (18,0) not null constraint df_gnb_srv_f1
//								      references df_gnb_model( model_ix ),
//       jobtype_ix number (18,0) constraint df_gnb_srv_f2
//								      references df_gnb_jobtype( jobtype_ix ),
//       kms number(10,0) ,
//       months number(10,2) ,
//       notes varchar2(500)  );
// 
//CREATE UNIQUE INDEX mj_i1
//        ON min.df_gnb_srv_due
//        (model_ix,jobtype_ix );
//
//GRANT ALL ON min.df_gnb_srv_due TO MIN_USER;
//
//
//alter table min.df_gnb_labr add(mojor_unit varchar2(200),
//											oh_yn char (1));
//
//alter table min.tr_gnb_spchbl_detl add(iss_dtm date );
//
