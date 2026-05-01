alter table min.df_base add
(
 all_sizes	varchar(250)
);

update min.df_base set 
	all_sizes = isnull(trim(size_1),'') + ',' 
				 + isnull(trim(size_2),'') + ',' 
				 + isnull(trim(size_3),'') + ',' 
				 + isnull(trim(size_4),'') + ',' 
				 + isnull(trim(size_5),'') + ',' 
				 + isnull(trim(size_6),'') + ',' 
				 + isnull(trim(size_7),'') + ',' 
				 + isnull(trim(size_8),'') + ',' 
				 + isnull(trim(size_9),'') + ',' 
				 + isnull(trim(size_10),'') + ',' 
				 + isnull(trim(size_11),'') + ',' 
				 + isnull(trim(size_12),'') + ',' 
				 + isnull(trim(size_13),'') + ',' 
				 + isnull(trim(size_14),'') + ',' 
				 + isnull(trim(size_15),'') + ',' ;

commit ;