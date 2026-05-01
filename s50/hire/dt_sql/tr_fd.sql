alter table min.tr_fa_detl add(fd_ix numeric(18,0));

alter table min.tr_fa_detl add  foreign key fa_fd_ix ( fd_ix) references  min.df_fd;

alter table min.tr_fa_detl add(co_ix numeric(18,0),
pb_ix numeric(18,0));

//alter table min.tr_fa_detl add  foreign key fdetl_co_ix ( co_ix) references  min.df_co;

//alter table min.tr_fa_detl add  foreign key fdetl_pb_ix ( pb_ix) references  min.df_pb;

//update min.tr_fa_detl fd,min.tr_fa f set
//fd.co_ix = f.co_ix,fd.pb_ix = f.pb_ix where f.fa_ix = fd.fa_ix;

//commit;

update min.tr_fa_detl f,min.df_ac ac
set f.notes = ac.ac_cd where f.ac_ix=ac.ac_ix 
and rtrim(substr(ac_cd,1,4)) in ('5515','5531')  ;

commit;


//update min.tr_fa_detl f,min.df_ac ac
//set f.notes = ac.ac_cd where f.ac_ix=ac.ac_ix 
//and rtrim(substr(ac_cd,1,4)) in ('5515','5531')  ;



//create index ac_cd on min.df_ac( ac_cd );

//select count(*) from

update
min.tr_fa_detl fd, 

( select ac.ac_ix, ac.co_ix, an.ac_ix as nac_ix
	from 	min.df_ac  ac, 
		min.df_ac an 
	where 	substr(ac.ac_cd , 1, 4) = '5515' 
	and	an.ac_cd = '5515'
	and 	ac.co_ix = an.co_ix) a
set fd.ac_ix = a.nac_ix
where fd.ac_ix = a.ac_ix;


/*select count(*) from min.tr_fa_detl f, min.df_ac a
	where f.ac_ix = a.ac_ix
	and 	substr( a.ac_cd,1,4) = '5515';
*/
//ask for delete unuse ac

delete from min.df_ac  where not exists
(select null from min.tr_fa_detl fd where  fd.ac_ix = min.df_ac.ac_ix)

