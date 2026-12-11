<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %> 
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<%@ page contentType="text/html;charset=ISO-8859-1" %>
<!--
<rw:report id="report"> 
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="stock_dtime_value" DTDVersion="9.0.2.0.10"
 afterParameterFormTrigger="afterpform">
  <xmlSettings xmlTag="STOCK_DTIME_VALUE" xmlPrologType="text">
  <![CDATA[<?xml version="1.0"?>]]>
  </xmlSettings>
  <reportHtmlEscapes>
    <beforeReportHtmlEscape>
    <![CDATA[<html>
<body dir=&Direction bgcolor="#ffffff">
]]>
    </beforeReportHtmlEscape>
    <afterPageHtmlEscape>
    <![CDATA[<hr size=5 noshade>
]]>
    </afterPageHtmlEscape>
    <beforeFormHtmlEscape>
    <![CDATA[<html>
<body dir=&Direction bgcolor="#ffffff">
<form method=post action="_action_">
<input name="hidden_run_parameters" type=hidden value="_hidden_">
<font color=red><!--error--></font>
<center>
<p><table border=0 cellspacing=0 cellpadding=0>
<tr>
<td><input type=submit></td>
<td width=15>
<td><input type=reset></td>
</tr>
</table>
<p><hr><p>
]]>
    </beforeFormHtmlEscape>
    <pageNavigationHtmlEscape>
    <![CDATA[<HTML>
<TITLE>Oracle HTML Navigator</TITLE>
<HEAD>
<SCRIPT LANGUAGE = "JavaScript">

var jump_index = 1			// Jump to this page
var num_pages = &TotalPages			// Total number of pages
var basefilename = "&file_name"		// Base file name
var fileext = "&file_ext"		//File extension

/* jumps to "new_page" */
function new_page(form, new_page)
{
	form.reqpage.value = new_page;
	parent.frames[0].location = basefilename + "_" + new_page + "."+fileext;
}

/* go back one page */
function back(form)
{
	/* if we are not in first page */
	if (jump_index > 1)
	{
		jump_index--;
		new_page(form, jump_index);
	}
}

/* go forward one page */
function forward(form)
{
	/* if we are not in last page */
	if (jump_index < num_pages)
	{
		jump_index++;
		new_page(form, jump_index);
	}
}

/* go to first page */
function first(form)
{
	if(jump_index != 1)
	{
		jump_index = 1;
		new_page(form, jump_index);
	}
}

/* go to last page */
function last(form)
{
	if(jump_index != num_pages)
	{
		jump_index = num_pages;
		new_page(form, jump_index);
	}
}

/* go to the user specified page number */
function pagenum(form)
{
	/* sanity check */
	if (form.reqpage.value < 1)
	{
		form.reqpage.value = 1;
	}
	if (form.reqpage.value > num_pages)
	{
		form.reqpage.value = num_pages;
	}
	jump_index = form.reqpage.value;
	new_page(form, jump_index);
}
</SCRIPT>
</HEAD>

<BODY>
<FORM NAME="ThisForm" onSubmit="pagenum(this); return false;">
<center><table><tr>
<td> <INPUT TYPE="button"  VALUE="<< " onClick="first(this.form)">
<td> <INPUT TYPE="button"  VALUE=" < " onClick="back(this.form)">
<td> <INPUT TYPE="button"  VALUE="Page:" onClick="pagenum(this.form)">
<td> <INPUT NAME="reqpage" VALUE="1" SIZE=2>
<td> <INPUT TYPE="button"  VALUE=" > " onClick="forward(this.form)">
<td> <INPUT TYPE="button"  VALUE=" >>" onClick="last(this.form)">
</table></center>
</FORM></BODY>
</HTML>
]]>
    </pageNavigationHtmlEscape>
  </reportHtmlEscapes>
  <data>
    <userParameter name="P_FROM_DATE" datatype="date" width="15"
     inputMask="DD-MM-RR" label="P From Date" defaultWidth="0"
     defaultHeight="0">
      <listOfValues restrictToList="no">
        <selectStatement hideFirstColumn="no">
        <![CDATA[select sysdate from dual]]>
        </selectStatement>
      </listOfValues>
    </userParameter>
    <userParameter name="P_TO_DATE" datatype="date" width="15"
     inputMask="DD-MM-RR" label="P To Date" defaultWidth="0" defaultHeight="0"
      >
      <listOfValues restrictToList="no">
        <selectStatement hideFirstColumn="no">
        <![CDATA[select sysdate from dual]]>
        </selectStatement>
      </listOfValues>
    </userParameter>
    <userParameter name="PR" datatype="character" width="4000" label="Pr"
     defaultWidth="0" defaultHeight="0"/>
    <userParameter name="UNIT" datatype="number" precision="10" label="Unit"
     defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_UNIT" datatype="character" width="40"
     defaultWidth="0" defaultHeight="0"/>
    <userParameter name="G_COMPANY_ID" datatype="number" width="10"
     defaultWidth="0" defaultHeight="0"/>
    <dataSource name="Q_1">
      <select>
      <![CDATA[/* Formatted on 14/Jun/23 5:12:27 PM (QP5 v5.227.12220.39754) */
  SELECT product_id,
         product_name,
         opening,
         rec_qty,
         inv_qty,
         credit_note,
         debit_note,
         free_issue,
         dmg_dt,
         closing,
         op_t,
         vat,
         exp_qty,
         exp_val,
         trans,
         tr_rec,
         trval,
         tr_rec_val,
         (  NVL (opening, 0)
          + NVL (rec_qty, 0)
          + NVL (credit_note, 0)
          + NVL (tr_rec, 0)
          - NVL (inv_qty, 0)
          - NVL (trans, 0)
          - NVL(debit_note,0))
            closing_l
    FROM (  SELECT product_id,
                   product_name,
                   (SUM (op_rec) - SUM (op_iss)) opening,
                   SUM (rec_dt) rec_qty,
                   SUM (inv_dt) inv_qty,
                   SUM (crnt_dt) credit_note,
                   SUM( del_qty) debit_note,
                   SUM (fr_dt) free_issue,
                   SUM (cl_iss) cl_iss,
                   SUM (cl_rec) cl_rec,
                   SUM (dmg_dt) dmg_dt,
                   (SUM (cl_rec) - SUM (cl_iss)) closing,
                   SUM (crnt_dt) crnt_dt,
                   SUM (NVL (op_t, 0)) op_t,
                   SUM (vat) vat,
                   SUM (exp_qty) exp_qty,
                   SUM (exp_val) exp_val,
                   SUM (trans) trans,
                   SUM (tr_rec) tr_rec,
                   SUM (transv) trval,
                   SUM (tr_recv) tr_rec_val
              FROM (  SELECT c.product_id,
                             c.product_name,
                             SUM (b.good_qty) op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                             0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
                       WHERE     a.rec_batch_id = b.rec_batch_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.rec_date < :p_from_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             SUM (b.good_qty) op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_rec_m a, goods_rec_d b, product_info c
                       WHERE     a.rec_batch_id = b.rec_batch_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.rec_date < :p_from_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             SUM (b.trd_qty) op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM transfer_receive_m a,
                             transfer_receive_d b,
                             product_info c
                       WHERE     a.trm_id = b.trm_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.trm_date < :p_from_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                               SUM (NVL (b.inv_qty, 0))
                             + SUM (NVL (b.discount_qty, 0))
                                op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM invoice_m a, invoice_d b, product_info c
                       WHERE     a.id = b.inv_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.inv_date < :p_from_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             SUM (b.good_qty) op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_dispatch_m a, goods_dispatch_d b, product_info c
                       WHERE     a.disp_batch_no = b.disp_batch_no
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.disp_date < :p_from_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             SUM (b.good_qty) op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM return_m a, return_d b, product_info c
                       WHERE     a.rtn_id = b.rtn_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND b.product_id = c.product_id
                             AND a.return_date < :p_from_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             SUM (b.del_qty) op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                             0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_distribution_m_fg a,
                             goods_distribution_d_fg b,
                             product_info c
                       WHERE     a.distribution_no = b.distribution_no
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.delivery_date < :p_from_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    ------------------------------------------------------------
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             SUM (b.good_qty) rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
                       WHERE     a.rec_batch_id = b.rec_batch_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.rec_date BETWEEN :p_from_date AND :p_to_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             SUM (b.good_qty) rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_rec_m a, goods_rec_d b, product_info c
                       WHERE     a.rec_batch_id = b.rec_batch_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.rec_date BETWEEN :p_from_date AND :p_to_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             SUM (b.trd_qty) tr_rec,
                             0 transv,
                             SUM (b.trd_amt) tr_recv
                        FROM transfer_receive_m a,
                             transfer_receive_d b,
                             product_info c
                       WHERE     a.trm_id = b.trm_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.trm_date BETWEEN :p_from_date AND :p_to_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             SUM (b.inv_qty) + SUM (NVL (b.discount_qty, 0)) inv_dt,
                             (SUM (b.tot_amount_t)) fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             SUM (tot_vat_price) vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM invoice_m a, invoice_d b, product_info c
                       WHERE     a.id = b.inv_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.inv_date BETWEEN :p_from_date AND :p_to_date
                             AND a.unit = :p_unit
                             AND a.company_id = :g_company_id
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                             0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             SUM (b.inv_qty) + SUM (NVL (b.discount_qty, 0))
                                exp_qty,
                             SUM (b.tot_amount_t) exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM invoice_m a, invoice_d b, product_info c
                       WHERE     a.id = b.inv_id
                             AND b.product_id = c.product_id
                             AND a.inv_date BETWEEN :p_from_date AND :p_to_date
                             AND a.inv_type = 'E'
                             AND a.unit = :p_unit
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                    GROUP BY c.product_id, c.product_name, c.price_group_a
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             SUM (b.good_qty) trans,
                             0 tr_rec,
                             SUM (b.tot_price) transv,
                             0 tr_recv
                        FROM goods_dispatch_m a, goods_dispatch_d b, product_info c
                       WHERE     a.disp_batch_no = b.disp_batch_no
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.disp_date BETWEEN :p_from_date AND :p_to_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             SUM (b.good_qty) trans,
                             0 tr_rec,
                             SUM (b.tot_price) transv,
                             0 tr_recv
                        FROM goods_dispatch_m_p a,
                             goods_dispatch_d_p b,
                             product_info c
                       WHERE     a.disp_batch_no = b.disp_batch_no
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.disp_date BETWEEN :p_from_date AND :p_to_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    ----------------ISSUE----------------------------------------------
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             SUM (b.good_qty) crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             0 cl_iss,
                             SUM (tot_amount) op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM return_m a, return_d b, product_info c
                       WHERE     a.rtn_id = b.rtn_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.return_date BETWEEN TRUNC (:p_from_date)
                                                   AND TRUNC (:p_to_date)
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    -----------------------------------------------------
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             SUM (b.good_qty) cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
                       WHERE     a.rec_batch_id = b.rec_batch_id
                             AND b.product_id = c.product_id
                             AND a.rec_date <= :p_to_date
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             SUM (b.good_qty) cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_rec_m a, goods_rec_d b, product_info c
                       WHERE     a.rec_batch_id = b.rec_batch_id
                             AND b.product_id = c.product_id
                             AND a.rec_date <= :p_to_date
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             SUM (b.trd_qty) cl_rec,
                             0 cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM transfer_receive_m a,
                             transfer_receive_d b,
                             product_info c
                       WHERE     a.trm_id = b.trm_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.trm_date <= :p_to_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                               SUM (NVL (b.inv_qty, 0))
                             + SUM (NVL (b.discount_qty, 0))
                                cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM invoice_m a, invoice_d b, product_info c
                       WHERE     a.id = b.inv_id
                             AND b.product_id = c.product_id
                             AND a.inv_date <= :p_to_date
                             AND a.unit = :p_unit
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             SUM (b.good_qty) cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_dispatch_m a, goods_dispatch_d b, product_info c
                       WHERE     a.disp_batch_no = b.disp_batch_no
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.disp_date <= :p_to_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                              0 del_qty,
                             0 cl_rec,
                             SUM (b.good_qty) cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM return_m a, return_d b, product_info c
                       WHERE     a.rtn_id = b.rtn_id
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.company_id = :g_company_id
                             AND a.return_date <= :p_to_date
                             AND a.unit = :p_unit
                    GROUP BY c.product_id, c.product_name
                    UNION ALL
                      SELECT c.product_id,
                             c.product_name,
                             0 op_rec,
                             0 op_iss,
                             0 rec_dt,
                             0 inv_dt,
                             0 fr_dt,
                             0 crnt_dt,
                             b.del_qty,
                             0 cl_rec,
                             SUM (b.del_qty) cl_iss,
                             0 op_t,
                             0 dmg_dt,
                             0 vat,
                             0 exp_qty,
                             0 exp_val,
                             0 trans,
                             0 tr_rec,
                             0 transv,
                             0 tr_recv
                        FROM goods_distribution_m_fg a,
                             goods_distribution_d_fg b,
                             product_info c
                       WHERE     a.distribution_no = b.distribution_no
                             AND b.product_id = c.product_id
                             AND a.status = 'P'
                             AND a.delivery_date <= :p_to_date
                             AND a.unit = :p_unit
                             AND a.company_id = :g_company_id
                    GROUP BY c.product_id, c.product_name, b.del_qty)
          GROUP BY product_id, product_name)
GROUP BY product_id,
         product_name,
         opening,
         rec_qty,
         inv_qty,
         credit_note,
         debit_note,
         free_issue,
         dmg_dt,
         closing,
         op_t,
         vat,
         exp_qty,
         exp_val,
         trans,
         tr_rec,
         trval,
         tr_rec_val
ORDER BY TO_NUMBER (product_id) ASC]]>
      </select>
      <displayInfo x="1.61877" y="0.01050" width="0.69995" height="0.19995"/>
      <group name="G_PRODUCT_ID">
        <displayInfo x="2.12708" y="1.53418" width="1.79016" height="4.19043"
        />
        <dataItem name="debit_note" oracleDatatype="number" columnOrder="62"
         width="22" defaultWidth="20000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Debit Note">
          <dataDescriptor expression="debit_note"
           descriptiveExpression="DEBIT_NOTE" order="7" width="22"
           scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="CLOSING_L" oracleDatatype="number" columnOrder="58"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Closing L">
          <dataDescriptor
           expression="( NVL ( opening , 0 ) + NVL ( rec_qty , 0 ) + NVL ( credit_note , 0 ) + NVL ( tr_rec , 0 ) - NVL ( inv_qty , 0 ) - NVL ( trans , 0 ) - NVL ( debit_note , 0 ) )"
           descriptiveExpression="CLOSING_L" order="19"
           oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TRVAL" oracleDatatype="number" columnOrder="51"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Trval">
          <dataDescriptor expression="trval" descriptiveExpression="TRVAL"
           order="17" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TR_REC_VAL" oracleDatatype="number" columnOrder="52"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Tr Rec Val">
          <dataDescriptor expression="tr_rec_val"
           descriptiveExpression="TR_REC_VAL" order="18"
           oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TRANS" oracleDatatype="number" columnOrder="49"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Trans">
          <dataDescriptor expression="trans" descriptiveExpression="TRANS"
           order="15" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TR_REC" oracleDatatype="number" columnOrder="50"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Tr Rec">
          <dataDescriptor expression="tr_rec" descriptiveExpression="TR_REC"
           order="16" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="EXP_QTY" oracleDatatype="number" columnOrder="43"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Exp Qty">
          <dataDescriptor expression="exp_qty" descriptiveExpression="EXP_QTY"
           order="13" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="EXP_VAL" oracleDatatype="number" columnOrder="44"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Exp Val">
          <dataDescriptor expression="exp_val" descriptiveExpression="EXP_VAL"
           order="14" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="VAT" oracleDatatype="number" columnOrder="36"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Vat">
          <dataDescriptor expression="vat" descriptiveExpression="VAT"
           order="12" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="dmg_dt" oracleDatatype="number" columnOrder="25"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Dmg Dt">
          <dataDescriptor expression="dmg_dt" descriptiveExpression="DMG_DT"
           order="9" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="op_t" oracleDatatype="number" columnOrder="24"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Op T">
          <dataDescriptor expression="op_t" descriptiveExpression="OP_T"
           order="11" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PRODUCT_ID" datatype="vchar2" columnOrder="13"
         width="20" defaultWidth="60000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Product Id">
          <dataDescriptor expression="product_id"
           descriptiveExpression="PRODUCT_ID" order="1" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PRODUCT_NAME" datatype="vchar2" columnOrder="14"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Product Name">
          <dataDescriptor expression="product_name"
           descriptiveExpression="PRODUCT_NAME" order="2" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="OPENING" oracleDatatype="number" columnOrder="15"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Opening">
          <dataDescriptor expression="opening" descriptiveExpression="OPENING"
           order="3" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="REC_QTY" oracleDatatype="number" columnOrder="16"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Rec Qty">
          <dataDescriptor expression="rec_qty" descriptiveExpression="REC_QTY"
           order="4" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="INV_QTY" oracleDatatype="number" columnOrder="17"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Inv Qty">
          <dataDescriptor expression="inv_qty" descriptiveExpression="INV_QTY"
           order="5" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="CREDIT_NOTE" oracleDatatype="number" columnOrder="18"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Credit Note">
          <dataDescriptor expression="credit_note"
           descriptiveExpression="CREDIT_NOTE" order="6"
           oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="FREE_ISSUE" oracleDatatype="number" columnOrder="19"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Free Issue">
          <dataDescriptor expression="free_issue"
           descriptiveExpression="FREE_ISSUE" order="8"
           oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="CLOSING" oracleDatatype="number" columnOrder="20"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Closing">
          <dataDescriptor expression="closing" descriptiveExpression="CLOSING"
           order="10" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_UNIT_PRICE" source="cf_unit_priceformula"
         datatype="number" width="20" precision="10" defaultWidth="120000"
         defaultHeight="10000" columnFlags="16" defaultLabel="Cf Unit Price"
         breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <formula name="CF_OPENING_VALUE" source="cf_opening_valueformula"
         datatype="number" width="20" precision="18" defaultWidth="90000"
         defaultHeight="10000" columnFlags="16"
         defaultLabel="Cf Opening Value" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <formula name="CF_PROD_VALUE" source="cf_prod_valueformula"
         datatype="number" width="20" precision="18" defaultWidth="90000"
         defaultHeight="10000" columnFlags="16" defaultLabel="Cf Prod Value"
         breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <formula name="CF_CLOSING_VALUE" source="cf_closing_valueformula"
         datatype="number" width="20" precision="18" defaultWidth="90000"
         defaultHeight="10000" columnFlags="16"
         defaultLabel="Cf Closing Value" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
      </group>
    </dataSource>
    <formula name="CF_company_name" source="cf_company_nameformula"
     datatype="character" width="100" precision="100" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="5.25000" y="2.17725" width="1.34375" height="0.23962"/>
    </formula>
    <formula name="CF_address" source="cf_addressformula" datatype="character"
     width="100" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.25000" y="1.45837" width="1.34375" height="0.23962"/>
    </formula>
    <formula name="CF_brand" source="cf_brandformula" datatype="character"
     width="100" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.25000" y="1.69800" width="1.34375" height="0.23962"/>
    </formula>
    <summary name="CS_OPENING_VALUE" source="CF_OPENING_VALUE" function="sum"
     width="20" precision="18" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="2.62537" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_PROD_VALUE" source="CF_PROD_VALUE" function="sum"
     width="20" precision="10" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="2.86499" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_INVOICE_VALUE" source="FREE_ISSUE" function="sum"
     width="20" precision="10" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="3.10461" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_CRD_VALUE" source="op_t" function="sum" width="20"
     precision="18" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="3.34424" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_CLOSING_VLUE" source="CF_CLOSING_VALUE" function="sum"
     width="20" precision="10" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="0.94800" width="1.34375" height="0.23962"/>
    </summary>
    <formula name="CF_YEAR" source="cf_yearformula" datatype="character"
     width="20" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.25000" y="1.21875" width="1.34375" height="0.23962"/>
    </formula>
    <summary name="CS_VAT" source="VAT" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="0.70837" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_OPENING" source="OPENING" function="sum" width="20"
     precision="18" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="1.18762" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_PROD" source="REC_QTY" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="1.42725" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_INV" source="INV_QTY" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="1.66687" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_CREDIT" source="CREDIT_NOTE" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="1.90649" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="CS_CLOSING" source="CLOSING_L" function="sum" width="20"
     precision="18" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="2.14612" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="SUM_EXP_QTY" source="EXP_QTY" function="sum" width="22"
     precision="20" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="2.38574" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="SUM_EXP_VAL" source="EXP_VAL" function="sum" width="22"
     precision="20" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="3.58386" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="SUM_TRNS" source="TRANS" function="sum" width="22"
     precision="20" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="3.82349" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="SUM_TRNSVAL" source="TRVAL" function="sum" width="22"
     precision="20" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="4.06311" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="SUM_TR_REC" source="TR_REC" function="sum" width="22"
     precision="20" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="4.30273" width="1.34375" height="0.23962"/>
    </summary>
    <summary name="SUM_TR_REC_VAL" source="TR_REC_VAL" function="sum"
     width="22" precision="20" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="7.69800" y="4.54236" width="1.34375" height="0.23962"/>
    </summary>
    <formula name="CF_UNIT_NAME" source="cf_1formula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.25000" y="1.93762" width="1.34375" height="0.23962"/>
    </formula>
    <formula name="CF_Unit_Address" source="cf_unit_addressformula"
     datatype="character" width="500" precision="10" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="5.25000" y="2.43750" width="1.35413" height="0.19995"/>
    </formula>
  </data>
  <layout>
  <section name="main" width="14.00000" height="8.50000"
   orientation="landscape">
    <body width="13.56250" height="7.12500">
      <location x="0.12500" y="1.37500"/>
      <frame name="M_G_PRODUCT_ID_GRPFR">
        <geometryInfo x="0.00000" y="0.00000" width="13.25000"
         height="0.93750"/>
        <generalLayout verticalElasticity="variable"/>
        <visualSettings linePattern="solid"/>
        <repeatingFrame name="R_G_PRODUCT_ID" source="G_PRODUCT_ID"
         printDirection="down" minWidowRecords="1" columnMode="no">
          <geometryInfo x="0.00000" y="0.56250" width="13.23450"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
          <field name="F_PRODUCT_ID" source="PRODUCT_ID" minWidowLines="1"
           spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="0.00000" y="0.56250" width="0.56250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_PRODUCT_NAME" source="PRODUCT_NAME" minWidowLines="1"
           spacing="0" alignment="start">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="0.56250" y="0.56250" width="2.25000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_OPENING" source="OPENING" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="2.81250" y="0.56250" width="0.62500"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_REC_QTY" source="REC_QTY" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="4.25000" y="0.56250" width="0.62500"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_INV_QTY" source="INV_QTY" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="8.18750" y="0.56250" width="0.68750"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_CREDIT_NOTE" source="CREDIT_NOTE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="5.56250" y="0.56250" width="0.56250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_CLOSING" source="CLOSING_L" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="11.68750" y="0.56250" width="0.62500"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_OPENING1" source="CF_OPENING_VALUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="3.43750" y="0.56250" width="0.81250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_OPENING2" source="CF_PROD_VALUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="4.87500" y="0.56250" width="0.68750"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_OPENING3" source="FREE_ISSUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="8.87500" y="0.56250" width="0.81250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_OPENING4" source="op_t" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="6.12500" y="0.56250" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_OPENING5" source="CF_CLOSING_VALUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="12.31250" y="0.56250" width="0.87500"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_CREDIT_NOTE1" source="VAT" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="9.68750" y="0.56250" width="0.68750"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <line name="B_8" arrow="none" stretchWithFrame="R_G_PRODUCT_ID">
            <geometryInfo x="0.56250" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.56250" y="0.75000"/>
              <point x="0.56250" y="0.56250"/>
            </points>
          </line>
          <line name="B_10" arrow="none" stretchWithFrame="R_G_PRODUCT_ID">
            <geometryInfo x="2.81250" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="2.81250" y="0.75000"/>
              <point x="2.81250" y="0.56250"/>
            </points>
          </line>
          <line name="B_16" arrow="none" stretchWithFrame="R_G_PRODUCT_ID">
            <geometryInfo x="2.81250" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="2.81250" y="0.75000"/>
              <point x="2.81250" y="0.56250"/>
            </points>
          </line>
          <field name="F_CREDIT_NOTE3" source="TR_REC" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="6.87500" y="0.56250" width="0.56250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_OPENING7" source="TR_REC_VAL" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="7.43750" y="0.56250" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_INV_QTY1" source="TRANS" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="10.37500" y="0.56250" width="0.50000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_OPENING8" source="TRVAL" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="10.87500" y="0.56250" width="0.81250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
          </field>
        </repeatingFrame>
        <frame name="M_G_PRODUCT_ID_HDR1">
          <geometryInfo x="0.00000" y="0.75000" width="13.23450"
           height="0.18750"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="anchoringObject"/>
          <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          <field name="F_4" source="CS_OPENING_VALUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="3.43750" y="0.75000" width="0.81250"
             height="0.18750"/>
          </field>
          <field name="F_5" source="CS_PROD_VALUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="4.87500" y="0.75000" width="0.68750"
             height="0.18750"/>
          </field>
          <field name="F_6" source="CS_INVOICE_VALUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="8.87500" y="0.75000" width="0.75000"
             height="0.18750"/>
          </field>
          <field name="F_7" source="CS_CRD_VALUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="6.12500" y="0.75000" width="0.75000"
             height="0.18750"/>
          </field>
          <field name="F_8" source="CS_CLOSING_VLUE" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="12.31250" y="0.75000" width="0.87500"
             height="0.18750"/>
          </field>
          <field name="F_9" source="CS_VAT" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="9.68750" y="0.75000" width="0.68750"
             height="0.18750"/>
          </field>
          <field name="F_10" source="CS_OPENING" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="2.81250" y="0.75000" width="0.62500"
             height="0.18750"/>
          </field>
          <field name="F_11" source="CS_PROD" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="4.25000" y="0.75000" width="0.62500"
             height="0.18750"/>
          </field>
          <field name="F_12" source="CS_INV" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="8.18750" y="0.75000" width="0.68750"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
          </field>
          <field name="F_13" source="CS_CREDIT" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="5.56250" y="0.75000" width="0.56250"
             height="0.18750"/>
          </field>
          <field name="F_14" source="CS_CLOSING" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="11.68750" y="0.75000" width="0.62500"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
          </field>
          <line name="B_17" arrow="none">
            <geometryInfo x="4.87500" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.87500" y="0.75000"/>
              <point x="4.87500" y="0.93750"/>
            </points>
          </line>
          <line name="B_18" arrow="none">
            <geometryInfo x="4.25000" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.25000" y="0.75000"/>
              <point x="4.25000" y="0.93750"/>
            </points>
          </line>
          <line name="B_21" arrow="none">
            <geometryInfo x="3.43750" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="3.43750" y="0.75000"/>
              <point x="3.43750" y="0.93750"/>
            </points>
          </line>
          <line name="B_22" arrow="none">
            <geometryInfo x="8.87500" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="8.87500" y="0.75000"/>
              <point x="8.87500" y="0.93750"/>
            </points>
          </line>
          <line name="B_23" arrow="none">
            <geometryInfo x="9.68750" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="9.68750" y="0.75000"/>
              <point x="9.68750" y="0.93750"/>
            </points>
          </line>
          <line name="B_25" arrow="none">
            <geometryInfo x="6.12500" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.12500" y="0.75000"/>
              <point x="6.12500" y="0.93750"/>
            </points>
          </line>
          <line name="B_26" arrow="none">
            <geometryInfo x="8.18750" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="8.18750" y="0.75000"/>
              <point x="8.18750" y="0.93750"/>
            </points>
          </line>
          <line name="B_27" arrow="none">
            <geometryInfo x="2.81250" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="2.81250" y="0.75000"/>
              <point x="2.81250" y="0.93750"/>
            </points>
          </line>
          <line name="B_29" arrow="none">
            <geometryInfo x="5.56250" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="5.56250" y="0.75000"/>
              <point x="5.56250" y="0.93750"/>
            </points>
          </line>
          <field name="F_18" source="SUM_TR_REC_VAL" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="7.43750" y="0.75000" width="0.75000"
             height="0.18750"/>
          </field>
          <field name="F_17" source="SUM_TR_REC" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="6.87500" y="0.75000" width="0.56250"
             height="0.18750"/>
          </field>
          <line name="B_34" arrow="none">
            <geometryInfo x="7.43750" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="7.43750" y="0.75000"/>
              <point x="7.43750" y="0.93750"/>
            </points>
          </line>
          <line name="B_28" arrow="none">
            <geometryInfo x="6.87500" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.87500" y="0.75000"/>
              <point x="6.87500" y="0.93750"/>
            </points>
          </line>
          <field name="F_20" source="SUM_TRNSVAL" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="10.87500" y="0.75000" width="0.81250"
             height="0.18750"/>
          </field>
          <field name="F_19" source="SUM_TRNS" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="10.37500" y="0.75000" width="0.50000"
             height="0.18750"/>
          </field>
          <line name="B_39" arrow="none">
            <geometryInfo x="10.37500" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="10.37500" y="0.75000"/>
              <point x="10.37500" y="0.93750"/>
            </points>
          </line>
          <line name="B_36" arrow="none">
            <geometryInfo x="10.37500" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="10.37500" y="0.75000"/>
              <point x="10.37500" y="0.93750"/>
            </points>
          </line>
          <text name="B_5" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.25000" y="0.75000" width="0.34375"
             height="0.16663"/>
            <textSegment>
              <font face="Tahoma" size="10" bold="yes"/>
              <string>
              <![CDATA[Total]]>
              </string>
            </textSegment>
          </text>
          <line name="B_6" arrow="none">
            <geometryInfo x="11.68750" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="11.68750" y="0.75000"/>
              <point x="11.68750" y="0.93750"/>
            </points>
          </line>
          <line name="B_7" arrow="none">
            <geometryInfo x="10.87500" y="0.75000" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="10.87500" y="0.75000"/>
              <point x="10.87500" y="0.93750"/>
            </points>
          </line>
        </frame>
        <frame name="M_G_PRODUCT_ID_HDR">
          <geometryInfo x="0.00000" y="0.00000" width="13.25000"
           height="0.56250"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="anchoringObject"/>
          <text name="B_PRODUCT_ID" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.00000" y="0.00000" width="0.62500"
             height="0.56250"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Product
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[ ID]]>
              </string>
            </textSegment>
          </text>
          <text name="B_PRODUCT_NAME" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.56250" y="0.00000" width="2.25000"
             height="0.56250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Product
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Name]]>
              </string>
            </textSegment>
          </text>
          <text name="B_REC_QTY" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="4.25000" y="0.00000" width="1.31250"
             height="0.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Production/ Receive]]>
              </string>
            </textSegment>
          </text>
          <text name="B_INV_QTY" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="8.18750" y="0.31250" width="0.68750"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Qty]]>
              </string>
            </textSegment>
          </text>
          <text name="B_CREDIT_NOTE" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="5.56250" y="0.00000" width="1.31250"
             height="0.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Market Return]]>
              </string>
            </textSegment>
          </text>
          <text name="B_CLOSING" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="11.68750" y="0.00000" width="0.62500"
             height="0.56250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Closing
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Qty.]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.81250" y="0.00000" width="1.43750"
             height="0.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Opening Stock
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING3" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="8.87500" y="0.31250" width="0.81250"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Value(Tk.)
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_CREDIT_NOTE1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="9.68750" y="0.31250" width="0.68750"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[VAT  (Tk.)]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING5" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.81250" y="0.31250" width="0.62500"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Qty
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING7" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="3.43750" y="0.31250" width="0.81250"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Value
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING8" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="4.25000" y="0.31250" width="0.62500"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Qty
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING2" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="4.87500" y="0.31250" width="0.68750"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Value
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING9" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="5.56250" y="0.31250" width="0.56250"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Qty
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING4" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.12500" y="0.31250" width="0.75000"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Value
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_CREDIT_NOTE3" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.87500" y="0.00000" width="1.31250"
             height="0.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8"/>
              <string>
              <![CDATA[Transfer
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8"/>
              <string>
              <![CDATA[Receive]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING11" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.87500" y="0.31250" width="0.56250"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Rec
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING10" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.43750" y="0.31250" width="0.75000"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Value
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_CREDIT_NOTE4" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="8.18750" y="0.00000" width="3.50000"
             height="0.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Local Sales]]>
              </string>
            </textSegment>
          </text>
          <text name="B_INV_QTY1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="10.37500" y="0.31250" width="0.50000"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Trans]]>
              </string>
            </textSegment>
          </text>
          <text name="B_OPENING12" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="10.87500" y="0.31250" width="0.81250"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Value(Tk.)
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_CLOSING1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="12.31250" y="0.00000" width="0.93750"
             height="0.56250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Closing
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="10"/>
              <string>
              <![CDATA[Value]]>
              </string>
            </textSegment>
          </text>
        </frame>
      </frame>
    </body>
    <margin>
      <text name="B_2" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="11.47974" y="1.18579" width="0.74780"
         height="0.16663"/>
        <textSegment>
          <font face="Tahoma" size="8" italic="yes"/>
          <string>
          <![CDATA[Printing Date :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_1" source="CurrentDate" minWidowLines="1"
       formatMask="DD/MM/YYYY  hh:mi:ss am" spacing="0" alignment="start">
        <font face="Tahoma" size="8" italic="yes"/>
        <geometryInfo x="12.24927" y="1.18750" width="1.43823"
         height="0.14551"/>
      </field>
      <field name="F_depot_name1" source="CF_address" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Tahoma" size="8"/>
        <geometryInfo x="0.12500" y="0.27051" width="4.62500" height="0.17773"
        />
        <visualSettings lineForegroundColor="green"/>
      </field>
      <field name="F_CompanyName1" source="CF_company_name" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Courier New" size="16" bold="yes"/>
        <geometryInfo x="0.12500" y="0.00000" width="4.06250" height="0.27051"
        />
        <visualSettings lineBackgroundColor="black"/>
      </field>
      <field name="F_brand1" source="CF_brand" minWidowLines="1"
       spacing="single" alignment="start">
        <font face="Courier New" size="12" bold="yes"/>
        <geometryInfo x="0.12500" y="0.45801" width="4.12500" height="0.16699"
        />
      </field>
      <text name="B_1" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.75000" y="0.87500" width="2.87500" height="0.31250"
        />
        <visualSettings lineForegroundColor="green"/>
        <textSegment>
          <font face="Arial" size="14" bold="yes" underline="yes"/>
          <string>
          <![CDATA[Product Wise Stock Report]]>
          </string>
        </textSegment>
      </text>
      <field name="F_2" source="P_FROM_DATE" minWidowLines="1" spacing="0"
       alignment="start">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="1.06250" y="1.12500" width="1.06250" height="0.18750"
        />
      </field>
      <text name="B_3" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.12500" y="1.12500" width="0.84375" height="0.18750"
        />
        <visualSettings lineForegroundColor="green"/>
        <textSegment>
          <font face="Arial" size="11"/>
          <string>
          <![CDATA[From Date :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_3" source="P_TO_DATE" minWidowLines="1" spacing="0"
       alignment="start">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="2.87500" y="1.12500" width="1.43750" height="0.18750"
        />
      </field>
      <text name="B_4" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.25000" y="1.12500" width="0.62500" height="0.18750"
        />
        <visualSettings lineForegroundColor="green"/>
        <textSegment>
          <font face="Arial" size="11"/>
          <string>
          <![CDATA[To Date :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_unit_name" source="CF_UNIT_NAME" minWidowLines="1"
       spacing="single" alignment="start">
        <font face="Courier New" size="12" bold="yes"/>
        <geometryInfo x="9.06250" y="0.14551" width="4.56250" height="0.22949"
        />
        <advancedLayout formatTrigger="f_unit_nameformattrigger"/>
      </field>
      <field name="F_Unit_Address" source="CF_Unit_Address" minWidowLines="1"
       spacing="single" alignment="start">
        <font face="Courier New" size="12" bold="yes"/>
        <geometryInfo x="9.06250" y="0.45801" width="4.62500" height="0.16699"
        />
      </field>
      <text name="B_9" minWidowLines="1">
        <textSettings justify="end" spacing="single"/>
        <geometryInfo x="7.93750" y="0.18750" width="1.06250" height="0.18750"
        />
        <textSegment>
          <font face="Courier New" size="12" bold="yes"/>
          <string>
          <![CDATA[Unit Name:]]>
          </string>
        </textSegment>
      </text>
      <text name="B_11" minWidowLines="1">
        <textSettings justify="end" spacing="single"/>
        <geometryInfo x="8.12500" y="0.43750" width="0.83337" height="0.18750"
        />
        <textSegment>
          <font face="Courier New" size="12" bold="yes"/>
          <string>
          <![CDATA[Address:]]>
          </string>
        </textSegment>
      </text>
    </margin>
  </section>
  </layout>
  <parameterForm>
  <field name="PF_P_FROM_DATE" source="P_FROM_DATE" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="0.78430" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_P_TO_DATE" source="P_TO_DATE" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.11755" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_PR1" source="PR" pageNumber="1" minWidowLines="1"
   spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.45081" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_UNIT1" source="P_UNIT" pageNumber="1" minWidowLines="1"
   spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.78406" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_COMPANY_ID" source="G_COMPANY_ID" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.48962" y="2.11743" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <text name="PB_1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="1.20142" y="0.15979" width="1.62476" height="0.22205"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="12" bold="yes"/>
      <string>
      <![CDATA[Report Parameters]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_2" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.86816" y="0.49304" width="2.29138" height="0.18042"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="10" bold="yes"/>
      <string>
      <![CDATA[Enter values for the parameters]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_P_FROM_DATE" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="0.82629" width="0.77051" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[P From Date]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_P_TO_DATE" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="1.15955" width="0.64551" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[P To Date]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_PR1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="1.49280" width="0.16638" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[Pr]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_UNIT1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="1.82605" width="0.28101" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[Unit]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_3" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24304" y="2.19385" width="0.73608" height="0.28503"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[Company ID]]>
      </string>
    </textSegment>
  </text>
  </parameterForm>
  <programUnits>
    <function name="cf_company_nameformula" returnType="character">
      <textSource>
      <![CDATA[function CF_company_nameFormula return Char is
v_company    varchar(80);
begin
  select COMPANY_NAME into v_company 
  from COMPANY
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_company );
Exception
	when no_data_found then
	null;
end;
]]>
      </textSource>
    </function>
    <function name="cf_addressformula" returnType="character">
      <textSource>
      <![CDATA[function CF_addressFormula return Char is
v_company    varchar2(100);
begin
  select address into v_company 
  from COMPANY
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_company);
Exception
	when no_data_found then
	null;
end;
]]>
      </textSource>
    </function>
    <function name="cf_brandformula" returnType="character">
      <textSource>
      <![CDATA[function CF_brandFormula return Char is
v_company    varchar(80);
begin
  select vat_reg_nos into v_company 
  from COMPANY
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_company );
Exception
	when no_data_found then
	null;
end;
]]>
      </textSource>
    </function>
    <function name="cf_unit_priceformula" returnType="number">
      <textSource>
      <![CDATA[function CF_UNIT_PRICEFormula return Number is
V_UNIT_PRICE NUMBER(12,2);
begin
  SELECT PRICE_GROUP_A INTO V_UNIT_PRICE
  FROM PRODUCT_INFO
  WHERE PRODUCT_ID=:PRODUCT_ID;
  RETURN V_UNIT_PRICE;
end;]]>
      </textSource>
    </function>
    <function name="cf_opening_valueformula" returnType="number">
      <textSource>
      <![CDATA[function CF_OPENING_VALUEFormula return Number is
begin
  RETURN NVL(:CF_UNIT_PRICE,0)*NVL(:OPENING,0);
end;]]>
      </textSource>
    </function>
    <function name="cf_prod_valueformula" returnType="number">
      <textSource>
      <![CDATA[function CF_PROD_VALUEFormula return Number is
begin
  RETURN NVL(:CF_UNIT_PRICE,0)*NVL(:REC_QTY,0);
end;]]>
      </textSource>
    </function>
    <function name="cf_closing_valueformula" returnType="number">
      <textSource>
      <![CDATA[function CF_CLOSING_VALUEFormula return Number is
begin
  ---RETURN NVL(:CF_UNIT_PRICE,0)*NVL(:CLOSING,0);
  RETURN NVL(:CF_UNIT_PRICE,0)*NVL(:CLOSING_L,0);
end;]]>
      </textSource>
    </function>
    <function name="cf_yearformula" returnType="character">
      <textSource>
      <![CDATA[function CF_YEARFormula return Char is
V_YEAR VARCHAR2(20);
begin
  SELECT FY_YEAR INTO V_YEAR
  FROM CM_FISCAL_YEAR
  WHERE FY_STATUS='O'
  AND COMPANY_ID = :G_COMPANY_ID;
  RETURN V_YEAR;
end;]]>
      </textSource>
    </function>
    <function name="afterpform">
      <textSource>
      <![CDATA[function AfterPForm return boolean is
QT VARCHAR2(10):='''';
begin

  
  IF :UNIT IS NOT NULL THEN
  	:PR:='  AND A.UNIT='||QT||:UNIT||QT;
  END IF;
 
  
  
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_1formula" returnType="character">
      <textSource>
      <![CDATA[function CF_1Formula return Char is
	V_PROJECT VARCHAR2(200);
begin
SELECT cm_project.project_name INTO 	V_PROJECT
  FROM cm_project
   WHERE cm_project.project_id = :p_UNIT
   AND COMPANY_ID = :G_COMPANY_ID;
  RETURN (V_PROJECT);
end;]]>
      </textSource>
    </function>
    <function name="cf_unit_addressformula" returnType="character">
      <textSource>
      <![CDATA[function CF_Unit_AddressFormula return Char is
	V_PROJECT VARCHAR2(500);
begin
SELECT cm_project.PRJ_ADDRESS1 INTO 	V_PROJECT
  FROM cm_project
   WHERE cm_project.project_id = :p_UNIT
   AND COMPANY_ID =  :G_COMPANY_ID;
  RETURN (V_PROJECT);
end;]]>
      </textSource>
    </function>
    <function name="f_unit_nameformattrigger">
      <textSource>
      <![CDATA[function F_unit_nameFormatTrigger return boolean is
begin
  
  return (TRUE);
end;]]>
      </textSource>
    </function>
  </programUnits>
  <reportPrivate defaultReportType="tabular" versionFlags2="0" templateName=""
  />
</report>
</rw:objects>
-->

<html>

<head>
<meta name="GENERATOR" content="Oracle 9i Reports Developer"/>
<title> Your Title </title>

<rw:style id="yourStyle">
   <!-- Report Wizard inserts style link clause here -->
</rw:style>

</head>


<body>

<rw:dataArea id="yourDataArea">
   <!-- Report Wizard inserts the default jsp here -->
</rw:dataArea>



</body>
</html>

<!--
</rw:report> 
-->
