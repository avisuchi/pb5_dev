drop view	min.vdf_ac	;

create view 	min.vdf_ac
(	
	ac_ix, acsl_gr_ix, ac_categ_ix		
)	
as		
select 	ac.ac_ix, ac.acsl_gr_ix, ac.ac_categ_ix		 	
from		min.df_ac			ac,
			min.df_ac_categ	gc							
where		ac.ac_categ_ix = gc.ac_categ_ix		

union all	

select 	ac.ac_ix, ac.acsl_gr_ix, ag.ac_categ_ix		 	
from		min.df_ac			ac,
			min.df_acsl_gr		ag									
where		ac.acsl_gr_ix = ag.acsl_gr_ix		

;


grant all on min.vdf_ac to min_user	;	
