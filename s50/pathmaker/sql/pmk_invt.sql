// //  Pathmaker : SQL's for Inventory					// //

//	//	Latest Updation On : 11th September 2003		//	//



//Item Group Info.

drop table	min.df_item_gr		;

create table	min.df_item_gr						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	item_gr_ix			numeric(18,0)	not null								,
	item_gr_cd			varchar(20)												,
	item_gr_title		varchar(100)											,
	notes					varchar(200)											,	
	primary key (item_gr_ix)			
);

grant all on min.df_item_gr	to min_user		;	




