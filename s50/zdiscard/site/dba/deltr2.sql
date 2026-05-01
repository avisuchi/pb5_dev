delete from min.tr_py_att 
    FROM min.df_py_prd,   
         min.tr_py_att a,   
         min.df_py_codept,   
         min.df_py_emp  
   WHERE ( a.prd_ix = min.df_py_prd.prd_ix ) and  
         ( min.df_py_emp.codept_ix = min.df_py_codept.codept_ix ) and  
         ( min.df_py_emp.emp_ix = a.emp_ix ) and  
         ( min.df_py_codept.co_ix not in  (519000002090, 519000082901) )  ;

 delete from min.ti_elec_gen_detl
    FROM min.ti_elec_gen_detl d,
			min.ti_elec_gen r,   
         min.df_rent_prd  p
   WHERE ( r.prd_ix = p.prd_ix ) and  
			( r.elec_gen_ix = d.elec_gen_ix ) and
         ( co_ix not in (519000002090, 519000082901) );

 delete from min.ti_elec_gen
    FROM min.ti_elec_gen r,   
         min.df_rent_prd  p
   WHERE ( r.prd_ix = p.prd_ix ) and  
         co_ix not in (519000002090, 519000082901);

 delete from min.ti_rent_gen
    FROM min.ti_rent_gen r,   
         min.df_rent_prd  p
   WHERE ( r.prd_ix = p.prd_ix ) and  
		 co_ix not in (519000002090, 519000082901);

 DELETE FROM min.tr_py_recv  
   WHERE co_ix not in (519000002090, 519000082901);   

  DELETE FROM min.tr_py_pmnt  
   WHERE co_ix not in (519000002090, 519000082901);

 DELETE min.ti_py_paysum  
    FROM min.ti_py_paysum,   
         min.df_py_prd  
   WHERE ( min.df_py_prd.prd_ix = min.ti_py_paysum.prd_ix ) and  
co_ix not in (519000002090, 519000082901);
 
  DELETE min.ti_py_pay  
    FROM min.ti_py_pay,   
         min.df_py_prd  
   WHERE ( min.df_py_prd.prd_ix = min.ti_py_pay.prd_ix ) and  
co_ix not in (519000002090, 519000082901);

DELETE min.tr_py_att  
    FROM min.tr_py_att,   
         min.df_py_prd  
   WHERE ( min.df_py_prd.prd_ix = min.tr_py_att.prd_ix ) and  
co_ix not in (519000002090, 519000082901);

  DELETE min.tr_purch_detl  
    FROM min.tr_purch_detl,   
         min.tr_purch  
   WHERE ( min.tr_purch.purch_ix = min.tr_purch_detl.purch_ix ) and  
co_ix not in (519000002090, 519000082901);


 DELETE  
    FROM min.tr_purch
   WHERE co_ix not in (519000002090, 519000082901);


 DELETE  min.tr_issue_detl
   from   min.tr_issue_detl,
          min.tr_issue 
   WHERE min.tr_issue_detl.issue_ix = min.tr_issue.issue_ix
    and  co_ix not in (519000002090, 519000082901);

 DELETE FROM min.tr_issue  
   WHERE co_ix not in (519000002090, 519000082901);

  DELETE min.tr_fa_doc  
    FROM min.tr_fa_doc,   
         min.tr_fa  
   WHERE ( min.tr_fa.fa_ix = min.tr_fa_doc.fa_ix ) and  
co_ix not in (519000002090, 519000082901);


  DELETE min.tr_fa_item  
    FROM min.tr_fa_item,   
         min.tr_fa  
   WHERE ( min.tr_fa.fa_ix = min.tr_fa_item.fa_ix ) and  
co_ix not in (519000002090, 519000082901);


  DELETE min.tr_fa_detl  
    FROM min.tr_fa_detl,   
         min.tr_fa  
   WHERE ( min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix ) and  
co_ix not in (519000002090, 519000082901);


 DELETE FROM min.tr_fa  
   WHERE co_ix not in (519000002090, 519000082901);

 DELETE FROM min.ti_itld
   WHERE co_ix not in (519000002090, 519000082901);

// commit ;