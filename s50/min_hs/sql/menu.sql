

drop table	min.menu		;

create table	min.menu
(	
	menu_ix					numeric(18,0)	not null		,
	parent_menu_ix			numeric(18,0)					,
	item						varchar(50) 					,
	description				varchar(50) 					,
	window					varchar(50) 					,
	parm 						varchar(50) 					,
	appl_id 					varchar(50)						,
	primary key	(menu_ix)									
 )	;

grant all on min.menu to min_user ;
 
insert into		min.menu		values
(	
	1, 
  	null,
  	'~Minisoft Internal',
  	null,
  	null,
  	null,
  	null
) ;

insert into		min.menu		values
( 
	2, 
  	1,
  	'~Minisoft House keeping',
  	null,
  	null,
  	null,
  	null
) ;

insert into		min.menu		values
( 
	3, 
  	2,
  	'~Menu Update',
  	null,
  	'w_menu_up_1',
  	null,
  	null
) ;

commit 	;	

