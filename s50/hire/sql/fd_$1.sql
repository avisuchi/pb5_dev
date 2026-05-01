//select	*	
//from		min.df_fd		fd	
//where		(fd.fd_docdt >= date('2002/01/01'))
//and		(fd.fd_docdt <= date('2002/01/31'))
//and		(fd.fd_docdt < fd.fa_post_dt)	
//;


select	*	
from		min.tr_fa_detl	
where		fa_ix = 10002520868	
;

