long ll_sqlcode
string ls_ac_title, ls_ref_no, ls_doc_no, ls_co_cd
dec{0} ld_ac_ix, ld_adj_id, ld_orig_adj_id, ld_dept_ix, ld_pb_ix
dec{0} ld_curr_adj_id, ld_curr_ac_ix , ld_curr_co_ix
dec{2} ld_amt, ld_doc_amt
datetime ldtm_fa, ldtm_doc
boolean lb_skip
dec{2} ld_init[], ld_tot_os_anly[], ld_tot_rlz_anly[]
dec{2} ld_tot_os_amt, ld_tot_doc_amt, ld_tot_rlz_amt

declare debtors_anly_cur cursor for
  SELECT ac.ac_title,
			fd.ac_ix,
			fd.adj_id,
			fd.orig_adj_id,
			fh.fa_date,
			fh.ref_no,
			fd.dept_ix,
			fh.pb_ix,
			fd.amt 
    FROM min.tr_fa_detl fd, 
         min.tr_fa fh, 
         min.df_pb pb,
         min.df_ac ac,
			(select distinct ac_ix, session_id from min.d$_acgr_range) acgr_range
   where fd.ac_ix = acgr_range.ac_ix and
			acgr_range.session_id = :id_session_id and
         fd.fa_ix = fh.fa_ix and
         fh.co_ix = nvl( :id_co_ix, fh.co_ix ) AND
			(not (fd.adj_id is null and (fh.fa_date < nvl(:idt_start_doc_dt,fh.fa_date) or fh.fa_date > nvl(:idt_stop_doc_dt,fh.fa_date)))) and 
         fh.fa_date <= nvl( :idt_stop_dt, fh.fa_date ) and 
			fh.co_ix = co.co_ix and
         fd.ac_ix = ac.ac_ix and 
         fh.pb_ix = pb.pb_ix and
         ac.ac_type = 'A' 
order by ac.ac_title,
			fd.ac_ix,
         fh.co_ix,
         fd.adj_id,
			decode(fd.orig_adj_id, fd.adj_id, 1, 2),
			fh.fa_date,
			fh.ref_no;

open debtors_anly_cur; // close before return
ll_sqlcode = sqlca.sqlcode
if sqlca.sqlcode <> 0 then
	messagebox( 'Failed to open cursor', sqlca.sqlerrtext )
	close debtors_anly_cur;
	return -1
end if 

fetch debtors_anly_cur into 
	:ls_ac_title,	:ld_ac_ix, :ld_adj_id,
	:ld_orig_adj_id, :ldtm_fa, :ls_ref_no,
	:ld_dept_ix, :ld_pb_ix, :ld_amt;
ll_sqlcode = sqlca.sqlcode
 
if sqlca.sqlcode <> 0 then
	messagebox( 'No data found', sqlca.sqlerrtext )
	close debtors_anly_cur;
	return -1
end if 

### filter

do while ll_sqlcode = 0
	
	ld_curr_co_ix = ld_co_ix
	select co_cd into :ls_co_cd 
		from min.df_co where co_ix = :ld_co_ix;

	ld_tot_os_anly = ld_init
	ld_tot_rlz_anly = ld_init
	ld_tot_rlz_amt = 0
	ld_tot_doc_amt = 0
	ld_tot_ob_amt = 0
	
	do while ll_sqlcode = 0 &
		  and ld_co_ix = ld_curr_co_ix 

		ld_curr_ac_ix = ld_ac_ix
		setmicrohelp( ls_co_cd + ' ' + ls_ac_title )

		do while ll_sqlcode = 0 &
			  and ld_ac_ix = ld_curr_ac_ix &
			  and ld_co_ix = ld_curr_co_ix 
	
			lb_skip = false
			ld_curr_adj_id = ld_adj_id
		
			if ld_adj_id is not null then
				if ld_dept_ix is null then
					select dept_ix into :ld_dept_ix
						from min.df_pb_dept
						where pb_ix = :ld_pb_ix;
				end if
			end if
			
			for li_i = upperbound(id_dept_list) to 1 step -1
				if id_dept_list[li_i] = ld_dept_ix then
					exit
				end if
			next
			if li_i < 1 then
				lb_skip = true
			end if
		
			if isnull( ld_adj_id ) then
				ls_doc_no = 'On A/c'
				setnull(ldtm_doc)
				setnull(ld_doc_amt)
			else
				ls_doc_no = ls_ref_no
				ldtm_doc = ldtm_fa
				ld_doc_amt = ld_amt
			end if
		
			do while ll_sqlcode = 0 &
				  and ld_adj_id = ld_curr_adj_id &
				  and ld_ac_ix = ld_curr_ac_ix &
				  and ld_co_ix = ld_curr_co_ix 
				
				if not lb_skip then
								
					if ld_adj_id is null then
						ldtm_doc = ldtm_fa
						ld_doc_amt = ld_amt
					end if				
		
					for li_doc_period = 1 to upperbound( idtm_period )
						if ldtm_doc >= idtm_period[ li_doc_period ] // >= ???
							exit
						end if
					next
		
					ld_tot_os_anly[li_doc_period] += ld_amt
		
					if ldtm_fa < idtm_month_from then
						ld_tot_ob_amt += ld_amt
					elseif ld_adj_id = ld_orig_adj_id then // covers null case
						ld_tot_doc_amt += ld_amt
					else
						ld_tot_rlz_amt += ld_amt
						ld_tot_rlz_anly[li_doc_period] += ld_amt
					end if						
					
				end if
					
				fetch debtors_anly_cur into 
					:ls_ac_title,	:ld_ac_ix, :ld_adj_id,
					:ld_orig_adj_id, :ldtm_fa, :ls_ref_no,
					:ld_dept_ix, :ld_pb_ix, :ld_amt;
				ll_sqlcode = sqlca.sqlcode
				
			loop
		
		loop

	loop	

	insert into min.r$_debtors_analysis 
		(	ob_amt, doc_amt, rlz_amt, 
			os_anly_1, os_anly_2, os_anly_3, os_anly_4, 
			rlz_anly_1, rlz_anly_2, rlz_anly_3, rlz_anly_4 )
		values
		(	:ld_tot_ob_amt, :ld_tot_doc_amt, :ld_tot_rlz_amt, 
			:ld_tot_os_anly[1], :ld_tot_os_anly[2], :ld_tot_os_anly[3], :ld_tot_os_anly[4], 
			:ld_tot_rlz_anly[1], :ld_tot_rlz_anly[2], :ld_tot_rlz_anly[3], :ld_tot_rlz_anly[4] )
		using itr;

loop

close debtors_anly_cur;
return 1

















 
   
 