//////////////////////////////////////////////////////////////
// These are required to implement date limit checking 
//		in any application.
//	The table min.df_trg is vital. If this table is missing,
//		the checking is disabled, i.e., user can make entries.
//	Important: 
//		We grant only select rights on this table to min_user. 
//		We hide passwords of MIN & DBA.
//////////////////////////////////////////////////////////////


//////////////////////////////////////////////////////////////
//
//create table min.df_trg 
//(
//	trg_dt		date
//)
//;
//
//grant select on min.df_trg to min_user ;
//insert into min.df_trg values ('2002-12-31');
//
//grant connect to dba identified by dba$sql ;
//grant connect to min identified by dba$sql ;
//
//////////////////////////////////////////////////////////////



//////////////////////////////////////////////////////////////
//
//n_cst_con_appmanager...
//========================
//1.event ue_chkdatelimitset( )
//return 1
//
//2.event ue_chkdatelimit( )
//if not isnull(idt_dl) then
//	if adt_validate > idt_dl then
//		messagebox('Minisoft','System Error: Software Licence Validity Has Expired')
//		return -1
//	end if
//end if
//return 1
//
//3.event pfc_logon( ) 
//setnull(idt_dl)
//select max(trg_dt) into :idt_dl from min.df_trg;
//
//////////////////////////////////////////////////////////////


//////////////////////////////////////////////////////////////
//
//at the required check points:
//		if uf_chk_date_limit( <entry_date> ) < 0 then return -1
//
//////////////////////////////////////////////////////////////

