CREATE VIEW min.vdf_ac_fa_ix AS
select  tr_fa_detl.fa_ix,tr_fa_detl.ac_ix from min.tr_fa_detl
group by fa_ix, ac_ix;
 
