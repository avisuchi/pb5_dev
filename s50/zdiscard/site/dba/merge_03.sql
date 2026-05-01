// not reqd. anymore.
//		the problem occuring due to overlapping of ix values across 
//		source & target db's has been sorted by assigning a separate 
//		sequence value in the target db after the first exercise

update min.tr_fa_detl 
	set fa_ix = fa_ix           + 10000000000,
	    fa_detl_ix = fa_detl_ix + 10000000000
 
;

update min.tr_fa_doc 
	set fa_ix = fa_ix           + 10000000000,
	    fa_doc_ix = fa_doc_ix + 10000000000
 
;
update min.tr_fa_item
	set fa_ix = fa_ix           + 10000000000,
	    fa_item_ix = fa_item_ix + 10000000000
 
;
update min.tr_fa
	set fa_ix = fa_ix           + 10000000000
	
;

update min.ti_itld
	set itld_ix = itld_ix           + 10000000000
 
;
update min.ti_py_pay
	set pc_ix = pc_ix           + 10000000000,
       att_ix = att_ix         +  10000000000
 
;
update min.ti_py_paysum
   set fa_ix = fa_ix           + 10000000000,
	    paysum_ix = paysum_ix   + 10000000000
 ;

update min.tr_issue
   set issue_ix = issue_ix           + 10000000000

 ;

update min.tr_issue_detl
   set issue_ix = issue_ix           + 10000000000,
       issue_detl_ix = issue_detl_ix + 10000000000,
       itld_ix = itld_ix + 10000000000 

 ;

update min.tr_purch
   set purch_ix = purch_ix           + 10000000000,
       fa_ix = fa_ix + 10000000000
 ;

update min.tr_purch_detl
   set purch_ix = purch_ix           + 10000000000,
       purch_detl_ix = purch_detl_ix + 10000000000,
       itld_ix = itld_ix + 10000000000 

 ;
update min.tr_py_att
   set att_ix = att_ix           + 10000000000
;
update min.tr_py_pmnt
   set pmnt_ix = pmnt_ix           + 10000000000,
       fa_ix = fa_ix + 10000000000
      

 ;
update min.tr_py_recv
   set recv_ix = recv_ix           + 10000000000,
       fa_ix = fa_ix + 10000000000
     
;
commit ;