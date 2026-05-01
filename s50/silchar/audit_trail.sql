drop table "min"."tr_fa_log" ;
CREATE TABLE "min"."tr_fa_log"
(
	"min_uid"       		varchar(50) NOT NULL ,
	"min_mid"       		varchar(50) NULL,
	"min_stat"      		varchar(50) NULL,
	"fa_ix" 			numeric(18,0) NOT NULL,
	"co_ix" 			numeric(18,0) NULL,
	"pb_ix" 			numeric(18,0) NULL,
	"ref_no"        		varchar(20) NULL,
	"fa_date"       		date NULL,
	"narration"     		varchar(2000) NULL,
	"notes" 			varchar(500) NULL,
	fa_log_ix numeric(18,0) NOT NULL default autoincrement,
	min_uid_log varchar(50) NOT NULL DEFAULT current user,
	min_dtm	datetime not null default timestamp,	
	change_type char(1) not null,
	PRIMARY KEY ("fa_log_ix")
)
;
GRANT all ON "min"."tr_fa_log" TO "min_user"
;

drop TABLE "min"."tr_fa_detl_log" ;
CREATE TABLE "min"."tr_fa_detl_log"
(
	"fa_detl_ix"    		numeric(18,0) NOT NULL,
	"fa_ix" 			numeric(18,0) NOT NULL,
	"slno"  			numeric(5,0) NULL,
	"ac_ix" 			numeric(18,0) NULL,
	"drcr"  			varchar(1) NULL,
	"amt"   			numeric(15,2) NULL,
	"narration"     		varchar(2000) NULL,
	"adj_id"        		numeric(18,0) NULL,
	fa_detl_log_ix numeric(18,0) NOT NULL default autoincrement,
	min_uid_log varchar(50) NOT NULL DEFAULT current user,
	min_dtm	datetime not null default timestamp,	
	change_type char(1) not null,
	PRIMARY KEY ("fa_detl_log_ix")
);
GRANT all ON "min"."tr_fa_detl_log" TO "min_user"
;

drop trigger audit_update_fa ;
CREATE TRIGGER audit_update_fa
ON min.tr_fa
for update
as
BEGIN
    INSERT INTO min.tr_fa_log (min_uid,min_mid,min_stat,fa_ix,co_ix,pb_ix,ref_no,fa_date,narration,notes, change_type)
  SELECT d.min_uid,d.min_mid,d.min_stat,d.fa_ix,d.co_ix,d.pb_ix,d.ref_no,d.fa_date,d.narration,d.notes,'U'
     FROM deleted d 
	
END
;


drop trigger audit_delete_fa ;
CREATE TRIGGER audit_delete_fa
ON min.tr_fa
for delete
as
BEGIN
    INSERT INTO min.tr_fa_log (min_uid,min_mid,min_stat,fa_ix,co_ix,pb_ix,ref_no,fa_date,narration,notes, change_type)
  SELECT d.min_uid,d.min_mid,d.min_stat,d.fa_ix,d.co_ix,d.pb_ix,d.ref_no,d.fa_date,d.narration,d.notes,'D'
      FROM deleted d 
	
END
;

drop trigger audit_update_fa_detl ;
CREATE TRIGGER audit_update_fa_detl
ON min.tr_fa_detl
for update
as
BEGIN
    INSERT INTO min.tr_fa_detl_log (fa_detl_ix,fa_ix,slno,ac_ix,drcr,amt,narration,adj_id, change_type)
  SELECT d.fa_detl_ix,d.fa_ix,d.slno,d.ac_ix,d.drcr,d.amt,d.narration,d.adj_id,'U'
     FROM deleted d 
	
END
;

drop trigger audit_delete_fa_detl ;
CREATE TRIGGER audit_delete_fa_detl
ON min.tr_fa_detl
for delete
as
BEGIN
    INSERT INTO min.tr_fa_detl_log (fa_detl_ix,fa_ix,slno,ac_ix,drcr,amt,narration,adj_id, change_type)
  SELECT d.fa_detl_ix,d.fa_ix,d.slno,d.ac_ix,d.drcr,d.amt,d.narration,d.adj_id,'D'
     FROM deleted d 
	
END
;
