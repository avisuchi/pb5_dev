

epabx updt FOR HALDIA ONLY
===============
update min.tr_telcalls
set call_type = 'LOCAL'
where chrg_ix is null
;

update min.tr_telcalls
set call_type = 'STD'
where chrg_ix is null
and called_no like '0%';

update min.tr_telcalls
set call_type = 'ISD'
where chrg_ix is null
and called_no like '00%';