create index log_fa_log_id on min.log_fa ( log_id )
;
create index log_fa_detl_log_id on min.log_fa_detl( log_id )
;
create index log_fa_new_log_id on min.log_fa ( new_log_id )
;

create index log_fa_fa_ix on min.log_fa ( fa_ix )
;
