$PBExportHeader$w_epf_stmt_1.srw
forward
global type w_epf_stmt_1 from w_report_sheet_03
end type
type cb_retrieve from u_cb within w_epf_stmt_1
end type
type dw_print from u_dw within w_epf_stmt_1
end type
type dw_select from u_dw within w_epf_stmt_1
end type
end forward

global type w_epf_stmt_1 from w_report_sheet_03
int Width=2647
int Height=1841
boolean TitleBar=true
string Title="E.P.F. Statement ( Detail )"
string MenuName="m_report_sheet_03"
cb_retrieve cb_retrieve
dw_print dw_print
dw_select dw_select
end type
global w_epf_stmt_1 w_epf_stmt_1

type variables
dec{0} id_co_ix, id_codept_ix, id_prd_ix, id_emp_ix
datetime ldt_prd_fr_dt, ldt_prd_to_dt
boolean ib_delete_flg
end variables

on w_epf_stmt_1.create
int iCurrent
call w_report_sheet_03::create
if this.MenuName = "m_report_sheet_03" then this.MenuID = create m_report_sheet_03
this.cb_retrieve=create cb_retrieve
this.dw_print=create dw_print
this.dw_select=create dw_select
iCurrent=UpperBound(this.Control)
this.Control[iCurrent+1]=cb_retrieve
this.Control[iCurrent+2]=dw_print
this.Control[iCurrent+3]=dw_select
end on

on w_epf_stmt_1.destroy
call w_report_sheet_03::destroy
if IsValid(MenuID) then destroy(MenuID)
destroy(this.cb_retrieve)
destroy(this.dw_print)
destroy(this.dw_select)
end on

event open;call super::open;of_setresize( true )

inv_resize.of_register( dw_print, 'scaletoright&bottom' )
inv_resize.of_register( cb_retrieve, 'fixedtoright' )

end event

type cb_retrieve from u_cb within w_epf_stmt_1
int X=2259
int Y=29
int Width=275
int Height=77
int TabOrder=20
string Text="&Retrieve"
end type

event clicked;call super::clicked;long ll_rc
dw_select.accepttext( )
id_co_ix = dw_select.object.co_ix[ 1 ]
id_codept_ix = dw_select.object.codept_ix[ 1 ]
id_prd_ix = dw_select.object.prd_ix[ 1 ]

ll_rc = dw_print.event pfc_retrieve( )

dw_print.of_settransobject( sqlca )

dw_print.setfocus( )
if dw_print.event pfc_retrieve( ) = -1 then
	sqlca.of_rollback( )
else
	sqlca.of_commit( )
end if
end event

type dw_print from u_dw within w_epf_stmt_1
int X=69
int Y=205
int Width=2497
int Height=1381
int TabOrder=30
string DataObject="d_epf_stmt_dtl"
boolean HScrollBar=true
end type

event constructor;call super::constructor;of_setprintpreview( true )
of_settransobject( SQLCA )

inv_printpreview.of_setenabled( true )
of_setupdateable( false )

of_setsort( true )
inv_sort.of_setcolumnheader( true )

end event

event pfc_retrieve;return this.retrieve( id_co_ix, id_codept_ix, id_prd_ix, id_co_ix, id_codept_ix, id_prd_ix )


end event

type dw_select from u_dw within w_epf_stmt_1
int X=28
int Y=25
int Width=2103
int Height=177
int TabOrder=10
string DataObject="d_select_co_dept_prd"
boolean Border=false
BorderStyle BorderStyle=StyleBox!
boolean VScrollBar=false
boolean LiveScroll=false
end type

event constructor;call super::constructor;of_settransobject( SQLCA )
of_setupdateable( false )


setnull( id_co_ix )
datawindowchild dwc_co_ix
this.getchild( "co_ix", dwc_co_ix )
dwc_co_ix.settransobject( sqlca )
dwc_co_ix.retrieve( )
dwc_co_ix.insertrow( 1 )
dwc_co_ix.setitem( 1 , "co_title", "<all>" )
dwc_co_ix.setitem( 1 , "co_ix", id_co_ix ) 
dwc_co_ix.setrow( 1 )
dwc_co_ix.scrolltorow( 1 )


setnull( id_codept_ix )
datawindowchild dwc_codept_ix
this.getchild( "codept_ix", dwc_codept_ix )
dwc_codept_ix.settransobject( sqlca )
dwc_codept_ix.retrieve( )
dwc_codept_ix.insertrow( 1 )
dwc_codept_ix.setitem( 1 , "codept_title", "<all>" )
dwc_codept_ix.setitem( 1 , "codept_ix", id_codept_ix ) 
dwc_codept_ix.setrow( 1 )
dwc_codept_ix.scrolltorow( 1 )




this.of_setdropdownsearch( true )
inv_dropdownsearch.of_addcolumn( "codept_ix" )
inv_dropdownsearch.of_addcolumn( "co_ix" )
this.post event pfc_addrow( )
end event

event editchanged;call super::editchanged;inv_dropdownsearch.event pfc_editchanged( row, dwo, data )
end event

event itemfocuschanged;call super::itemfocuschanged;inv_dropdownsearch.event pfc_itemfocuschanged( row, dwo )
end event

