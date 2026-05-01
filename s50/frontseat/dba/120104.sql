alter table min.tr_mcust
add
(	area_ix 			numeric(18,0) 
					   references min.df_gnb_area(area_ix),
   contact_person	varchar(50),
	phone_no			numeric(20,0),
	direct_no		numeric(20,0)
);