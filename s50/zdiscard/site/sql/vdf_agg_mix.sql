drop view	min.vdf_agg_mix	;


create view 	min.vdf_agg_mix
(	
	agg_mix_ix, col_title, col_item_ix, col_qnty, col_perc, col_no			
)	
as		
select 	agg_mix_ix, col_1_title , col_1_item_ix, col_1_qnty, col_1_perc, 1 	
from 		min.df_agg_mix	

union all	

select 	agg_mix_ix, col_2_title , col_2_item_ix, col_2_qnty, col_2_perc, 2	 	
from 		min.df_agg_mix	

union all

select 	agg_mix_ix, col_3_title , col_3_item_ix, col_3_qnty, col_3_perc, 3	 	
from 		min.df_agg_mix	

union all

select 	agg_mix_ix, col_4_title , col_4_item_ix, col_4_qnty, col_4_perc, 4	 	
from 		min.df_agg_mix	

union all

select 	agg_mix_ix, col_5_title , col_5_item_ix, col_5_qnty, col_5_perc, 5	 	
from 		min.df_agg_mix	

union all

select 	agg_mix_ix, col_6_title , col_6_item_ix, col_6_qnty, col_6_perc, 6 	
from 		min.df_agg_mix	

union all

select 	agg_mix_ix, col_7_title , col_7_item_ix, col_7_qnty, col_7_perc, 7	 	
from 		min.df_agg_mix	

union all

select 	agg_mix_ix, col_8_title , col_8_item_ix, col_8_qnty, col_8_perc, 8	 	
from 		min.df_agg_mix	

union all

select 	agg_mix_ix, col_9_title , col_9_item_ix, col_9_qnty, col_9_perc, 9	 	
from 		min.df_agg_mix	

;


grant all on min.vdf_agg_mix to min_user	;	

