
// warning !!! this will destroy sanctity of data.
//
// use this to allow back date chkin's, after uncommenting insert ...
//

drop table min.min_bkdt
;
create table min.min_bkdt
(
	bkdt_flg				char(1)
);

grant all on min.min_bkdt to min_user;
//insert into min.min_bkdt (bkdt_flg) values ('1');
//commit ;