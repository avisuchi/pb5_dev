

drop table min.df_item ;

CREATE TABLE min.df_item
(	item_date   		varchar(15),
	port   				varchar(10),
	be_no   				varchar(20), 
	be_date 				varchar(15),
	m_unid01 	 		varchar(10),
	m_unid02 			varchar(10),
	iec_no				varchar(20),
	importer 			varchar(50),
	pan_no				varchar(20),
	m_unid03  			varchar(10),
	gross_wt				varchar(10),
	unit 					varchar(10),
	origin				varchar(10),	
	m_unid04       	varchar(10),
	m_unid05       	varchar(10),
	m_unid06       	varchar(10),
	m_unid07       	varchar(10),
	m_item_ix 			numeric(18,0) ,
	g_wt					numeric(15,3),
	be_dt					date
) ;	

grant all on	min.df_item	to	 min_user	;



drop table min.df_item_detl ;

CREATE TABLE min.df_item_detl
(	port   			varchar(10),
	be_no        	varchar(20),
	be_date    		varchar(15),
	i_unid01    	varchar(10),
	i_unid02 		varchar(10),
	i_unid03 		varchar(10),
	product_descp 	varchar(200),
	i_unid04       varchar(10),
	net_wt        	varchar(10),
	unit 				varchar(10),
	item_value 		varchar(10),
	i_unid05       varchar(10),
	i_unid06       varchar(10),
	i_unid07       varchar(10),
	i_unid08       varchar(10),
	i_item_ix 		numeric(18,0),
	n_wt				numeric(15,3), 
	be_dt				date,	
	item_val 		numeric(15,2)	
) ;

grant all on	min.df_item_detl	to	 min_user	;



CREATE INDEX idx1 ON min.df_item
(
	be_no ASC
)
;

CREATE INDEX idx1 ON min.df_item_detl
(
	be_no ASC
)
;