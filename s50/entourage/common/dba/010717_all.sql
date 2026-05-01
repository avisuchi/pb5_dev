//window w_unlock

alter table min.df_guest add ( rtlist_ix numeric(18,0) );
alter table min.df_guest add foreign key ( rtlist_ix )
			references min.df_rtlist( rtlist_ix ) ;

alter table min.tr_rmbk add ( guest_ix numeric( 18,0 ));
alter table min.tr_rmbk add foreign key ( guest_ix ) 
			references min.df_guest( guest_ix );

alter table min.df_guest add ( room_disc_perc numeric( 6, 2 ),
										 room_svchg_perc numeric( 6,2));

update min.df_guest set 		 room_svchg_perc = 10
	where room_svchg_perc is null;
commit ;

alter table min.df_table add ( min_person	numeric(5,0) );
