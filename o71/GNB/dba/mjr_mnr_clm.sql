select a.rjob_no, a.doc_dt, f.co_title,  
 c.wsbl_no, c.wsbl_dt, a.cmpl_dt, d.chas_no, e.model_title,
 ceil((months_between(a.cmpl_dt,a.doc_dt))*30) as x ,
 ceil((months_between(c.wsbl_dt,a.doc_dt))*30) as y ,
 b.cust_title, c.bill_value,c.tot_labour,c.tot_spares,rjt.notes,nvl(c.rjob_type,a.rjob_type) as job_type
 from min.df_gnb_rjob a, min.df_gnb_cust b, min.tr_gnb_w_wsbl c, min.df_co f,
 min.df_gnb_chas d, min.df_gnb_model e,min.df_gnb_jobtype rjt
 where c.rjob_ix=a.rjob_ix and
 a.rjob_type = ltrim(rtrim(rjt.jobtype_cd)) and
 f.co_ix = c.co_ix and
 a.mf_ix = 2000183017 and
 a.chas_ix = d.chas_ix and
 d.model_ix = e.model_ix and
 a.cust_ix=b.cust_ix and
 c.wsbl_dt>= to_date('010103','ddmmyy')
 and c.wsbl_dt<= to_date('310303','ddmmyy')
 and c.wsbl_type like 'CLM%' 
 and c.rjob_type = 'WA'
 and f.co_ix = 2000005736
 order by c.wsbl_dt;