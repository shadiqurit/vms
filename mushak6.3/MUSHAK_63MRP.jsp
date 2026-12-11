<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %> 
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<%@ page contentType="text/html;charset=ISO-8859-1" %>
<!--
<rw:report id="report"> 
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="MUSHAK_63MRP" DTDVersion="9.0.2.0.10">
  <xmlSettings xmlTag="MUSHAK_63MRP" xmlPrologType="text">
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
    <userParameter name="P_INV_NO" datatype="character" width="40"
     defaultWidth="0" defaultHeight="0"/>
    <userParameter name="G_COMPANY_ID" datatype="character" width="40"
     defaultWidth="0" defaultHeight="0"/>
    <dataSource name="Q_1">
      <select>
      <![CDATA[SELECT d.dist_name party_name,
       d.brand_name_w iden_no,
        RTRIM(LTRIM(d.ADDRESS)) PARTY_ADDRESS,
       a.place,
       a.inv_no narration,
       a.delivery_date,
       a.pl_time1,
      PL_TIME,
       a.user_id,
       a.car_no,
       c.product_name,
       c.UOM, d.unit,
       NVL (b.inv_qty, 0) inv_qty,
       B.TOT_DISCOUNT_AMOUNT,
       NVL(B.TOT_AMOUNT_T,0) - NVL(B.TOT_DISCOUNT_AMOUNT,0) VATABLE_AMT, 
       B.TOT_AMOUNT,
       b.tot_trade_price,
       0 sd,
       b.tot_vat_price,
       b.incl_vat_amt,
       b.sd_per,
       NVL (b.tot_amount_t, 0) tot_amount_t,
       --ROUND (B.TOT_AMOUNT_T / B.INV_QTY, 2)
       NVL (b.tot_trade_price, 0) unit_price,
       b.unit_vat vat_per,
       b.tot_vat_price,
       NVL (b.incl_vat_amt, 0) - NVL (b.sd, 0) - NVL (b.tot_vat_price, 0)
          amt_without_vat,
       b.sd ssd,
       0 inv_ctn,
       0 inv_pcs,
       a.unit,
       b.uom,
       b.uomid
  FROM invoice_m a,
       invoice_d b,
       product_info c,
       distributor d
 WHERE     a.id = b.inv_id
       AND b.product_id = c.product_id
       AND a.dist_id = d.dist_id
       AND a.id = :p_inv_no
       AND a.company_id = :g_company_id]]>
      </select>
      <displayInfo x="1.65002" y="1.00000" width="0.69995" height="0.19995"/>
      <group name="G_PARTY_NAME">
        <displayInfo x="0.68115" y="1.56445" width="2.78357" height="3.16504"
        />
        <dataItem name="PARTY_NAME" datatype="vchar2" columnOrder="12"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Party Name">
          <dataDescriptor expression="d.dist_name"
           descriptiveExpression="PARTY_NAME" order="1" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="CAR_NO" datatype="vchar2" columnOrder="55" width="30"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Car No">
          <dataDescriptor expression="a.car_no" descriptiveExpression="CAR_NO"
           order="10" width="30"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PL_TIME" datatype="date" oracleDatatype="date"
         columnOrder="64" width="9" defaultWidth="90000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Pl Time">
          <dataDescriptor expression="PL_TIME" descriptiveExpression="PL_TIME"
           order="8" oracleDatatype="date" width="9"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PARTY_ADDRESS" datatype="vchar2" columnOrder="66"
         width="200" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Party Address">
          <dataDescriptor expression="RTRIM ( LTRIM ( d.ADDRESS ) )"
           descriptiveExpression="PARTY_ADDRESS" order="3" width="200"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="IDEN_NO" datatype="vchar2" columnOrder="13"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Iden No">
          <dataDescriptor expression="d.brand_name_w"
           descriptiveExpression="IDEN_NO" order="2" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PLACE" datatype="vchar2" columnOrder="14" width="150"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Place">
          <dataDescriptor expression="a.place" descriptiveExpression="PLACE"
           order="4" width="150"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="NARRATION" datatype="vchar2" columnOrder="15"
         width="20" defaultWidth="20000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Narration">
          <dataDescriptor expression="a.inv_no"
           descriptiveExpression="NARRATION" order="5" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DELIVERY_DATE" datatype="date" oracleDatatype="date"
         columnOrder="16" width="9" defaultWidth="90000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Delivery Date">
          <dataDescriptor expression="a.delivery_date"
           descriptiveExpression="DELIVERY_DATE" order="6"
           oracleDatatype="date" width="9"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="USER_ID" datatype="vchar2" columnOrder="54" width="30"
         defaultWidth="120000" defaultHeight="10000" columnFlags="1"
         defaultLabel="User Id">
          <dataDescriptor expression="a.user_id"
           descriptiveExpression="USER_ID" order="9" width="30"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="UNIT" oracleDatatype="number" columnOrder="50"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Unit">
          <dataDescriptor expression="a.unit" descriptiveExpression="UNIT"
           order="31" oracleDatatype="number" width="22" precision="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PL_TIME1" datatype="date" oracleDatatype="date"
         columnOrder="17" width="9" defaultWidth="90000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Pl Time1">
          <dataDescriptor expression="a.pl_time1"
           descriptiveExpression="PL_TIME1" order="7" oracleDatatype="date"
           width="9"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="UNIT_NAME" source="unit_nameformula"
         datatype="character" width="200" precision="10" defaultWidth="100000"
         defaultHeight="10000" columnFlags="16" defaultLabel="Unit Name"
         breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <summary name="SumINCL_VAT_AMTPerPARTY_NAME" source="INCL_VAT_AMT1"
         function="sum" width="22" precision="14" scale="2"
         reset="G_PARTY_NAME" compute="report" defaultWidth="90000"
         defaultHeight="10000" columnFlags="520" defaultLabel="Total:">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="SumTOT_VAT_PRICEPerPARTY_NAME" source="TOT_VAT_PRICE"
         function="sum" width="22" precision="20" scale="6"
         reset="G_PARTY_NAME" compute="report" defaultWidth="90000"
         defaultHeight="10000" columnFlags="520" defaultLabel="Total:">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="SumSDPerPARTY_NAME" source="SSD" function="sum"
         width="1" scale="-127" reset="G_PARTY_NAME" compute="report"
         defaultWidth="20000" defaultHeight="10000" columnFlags="520"
         defaultLabel="Total:">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
      </group>
      <group name="G_PRODUCT_NAME">
        <displayInfo x="1.18335" y="5.23254" width="1.75818" height="5.04492"
        />
        <dataItem name="unit1" oracleDatatype="number" columnOrder="69"
         width="22" defaultWidth="60000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Unit1">
          <dataDescriptor expression="d.unit" descriptiveExpression="UNIT"
           order="13" width="22" precision="4"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="uom" datatype="vchar2" columnOrder="67" width="30"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Uom">
          <dataDescriptor expression="b.uom" descriptiveExpression="UOM"
           order="32" width="30"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="uomid" oracleDatatype="number" columnOrder="68"
         width="22" defaultWidth="20000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Uomid">
          <dataDescriptor expression="b.uomid" descriptiveExpression="UOMID"
           order="33" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TOT_DISCOUNT_AMOUNT" oracleDatatype="number"
         columnOrder="59" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1"
         defaultLabel="Tot Discount Amount">
          <dataDescriptor expression="B.TOT_DISCOUNT_AMOUNT"
           descriptiveExpression="TOT_DISCOUNT_AMOUNT" order="15"
           oracleDatatype="number" width="22" scale="4" precision="18"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="VATABLE_AMT" oracleDatatype="number" columnOrder="60"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Vatable Amt">
          <dataDescriptor
           expression="NVL ( B.TOT_AMOUNT_T , 0 ) - NVL ( B.TOT_DISCOUNT_AMOUNT , 0 )"
           descriptiveExpression="VATABLE_AMT" order="16"
           oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TOT_AMOUNT" oracleDatatype="number" columnOrder="61"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Tot Amount">
          <dataDescriptor expression="B.TOT_AMOUNT"
           descriptiveExpression="TOT_AMOUNT" order="17"
           oracleDatatype="number" width="22" scale="6" precision="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="SD_PER" oracleDatatype="number" columnOrder="57"
         width="22" defaultWidth="120000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Sd Per" valueIfNull="0">
          <dataDescriptor expression="b.sd_per" descriptiveExpression="SD_PER"
           order="22" oracleDatatype="number" width="22" precision="5"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="SSD" oracleDatatype="number" columnOrder="49"
         width="22" defaultWidth="20000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Sd2" valueIfNull="0">
          <xmlSettings xmlTag="SD2"/>
          <dataDescriptor expression="b.sd" descriptiveExpression="SSD"
           order="28" oracleDatatype="number" width="22" scale="6"
           precision="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="SD" oracleDatatype="number" columnOrder="46" width="1"
         defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Inv Ctn">
          <xmlSettings xmlTag="INV_CTN"/>
          <dataDescriptor expression="0" descriptiveExpression="SD" order="19"
           oracleDatatype="number" width="1" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="INV_CTN" oracleDatatype="number" columnOrder="45"
         width="1" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Sd1">
          <xmlSettings xmlTag="SD1"/>
          <dataDescriptor expression="0" descriptiveExpression="INV_CTN"
           order="29" oracleDatatype="number" width="1" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="AMT_WITHOUT_VAT" oracleDatatype="number"
         columnOrder="44" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1" defaultLabel="Amt Without Vat">
          <dataDescriptor
           expression="NVL ( b.incl_vat_amt , 0 ) - NVL ( b.sd , 0 ) - NVL ( b.tot_vat_price , 0 )"
           descriptiveExpression="AMT_WITHOUT_VAT" order="27"
           oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TOT_VAT_PRICE1" oracleDatatype="number"
         columnOrder="41" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1" defaultLabel="Tot Vat Price1">
          <dataDescriptor expression="b.tot_vat_price"
           descriptiveExpression="TOT_VAT_PRICE" order="20"
           oracleDatatype="number" width="22" scale="9" precision="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="VAT_PER" oracleDatatype="number" columnOrder="40"
         width="22" defaultWidth="120000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Vat Per">
          <dataDescriptor expression="b.unit_vat"
           descriptiveExpression="VAT_PER" order="25" oracleDatatype="number"
           width="22" scale="2" precision="10"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TOT_AMOUNT_T" oracleDatatype="number" columnOrder="38"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Tot Amount T">
          <dataDescriptor expression="NVL ( b.tot_amount_t , 0 )"
           descriptiveExpression="TOT_AMOUNT_T" order="23"
           oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="UNIT_PRICE" oracleDatatype="number" columnOrder="39"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Unit Price">
          <dataDescriptor expression="NVL ( b.tot_trade_price , 0 )"
           descriptiveExpression="UNIT_PRICE" order="24"
           oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TOT_VAT_PRICE" oracleDatatype="number"
         columnOrder="36" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1" defaultLabel="Tot Vat Price">
          <dataDescriptor expression="b.tot_vat_price"
           descriptiveExpression="TOT_VAT_PRICE" order="26"
           oracleDatatype="number" width="22" scale="9" precision="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <summary name="SERIAL" source="PRODUCT_NAME" function="count"
         width="20" precision="10" reset="G_PARTY_NAME" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <dataItem name="PRODUCT_NAME" datatype="vchar2" columnOrder="18"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Product Name">
          <dataDescriptor expression="c.product_name"
           descriptiveExpression="PRODUCT_NAME" order="11" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="UOM1" datatype="vchar2" columnOrder="19" width="40"
         defaultWidth="40000" defaultHeight="10000" columnFlags="33"
         defaultLabel="D Unit">
          <xmlSettings xmlTag="D_UNIT"/>
          <dataDescriptor expression="c.UOM" descriptiveExpression="UOM"
           order="12" width="40"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="INV_QTY" oracleDatatype="number" columnOrder="20"
         width="22" defaultWidth="90000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Inv Qty">
          <dataDescriptor expression="NVL ( b.inv_qty , 0 )"
           descriptiveExpression="INV_QTY" order="14" oracleDatatype="number"
           width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="INV_PCS" oracleDatatype="number" columnOrder="21"
         width="1" defaultWidth="20000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Sd">
          <xmlSettings xmlTag="SD"/>
          <dataDescriptor expression="0" descriptiveExpression="INV_PCS"
           order="30" oracleDatatype="number" width="1" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TOT_TRADE_PRICE1" oracleDatatype="number"
         columnOrder="22" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="33" defaultLabel="Tot Vat Price">
          <xmlSettings xmlTag="TOT_VAT_PRICE"/>
          <dataDescriptor expression="b.tot_trade_price"
           descriptiveExpression="TOT_TRADE_PRICE" order="18"
           oracleDatatype="number" width="22" scale="9" precision="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="INCL_VAT_AMT1" oracleDatatype="number"
         columnOrder="23" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="33" defaultLabel="Incl Vat Amt">
          <xmlSettings xmlTag="INCL_VAT_AMT"/>
          <dataDescriptor expression="b.incl_vat_amt"
           descriptiveExpression="INCL_VAT_AMT" order="21"
           oracleDatatype="number" width="22" scale="9" precision="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <dataSource name="Q_2">
      <select>
      <![CDATA[SELECT ALL COMPANY.COMPANY_NAME, COMPANY.ADDRESS, COMPANY.VAT_REG_NOS
FROM COMPANY 
WHERE COM_ID =  :G_COMPANY_ID]]>
      </select>
      <displayInfo x="4.89587" y="1.15625" width="0.69995" height="0.19995"/>
      <group name="G_COMPANY_NAME">
        <displayInfo x="4.46753" y="1.85620" width="1.55676" height="1.28516"
        />
        <dataItem name="COMPANY_NAME" datatype="vchar2" columnOrder="30"
         width="60" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Company Name">
          <dataDescriptor expression="COMPANY.COMPANY_NAME"
           descriptiveExpression="COMPANY_NAME" order="1" width="60"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="ADDRESS" datatype="vchar2" columnOrder="31"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Address">
          <dataDescriptor expression="COMPANY.ADDRESS"
           descriptiveExpression="ADDRESS" order="2" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="VAT_REG_NOS" datatype="vchar2" columnOrder="32"
         width="25" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Vat Reg Nos">
          <dataDescriptor expression="COMPANY.VAT_REG_NOS"
           descriptiveExpression="VAT_REG_NOS" order="3" width="25"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <dataSource name="Q_3">
      <select>
      <![CDATA[SELECT ALL CM_PROJECT.PROJECT_ID, CM_PROJECT.PROJECT_NAME, CM_PROJECT.PRJ_ADDRESS1
FROM CM_PROJECT 
WHERE CM_PROJECT.PROJECT_ID = :UNIT
AND COMPANY_ID = :G_COMPANY_ID]]>
      </select>
      <displayInfo x="5.03125" y="3.46875" width="0.69995" height="0.32983"/>
      <group name="G_PROJECT_ID">
        <displayInfo x="4.57690" y="4.48120" width="1.48376" height="0.77246"
        />
        <dataItem name="PROJECT_ID" oracleDatatype="number" columnOrder="51"
         width="22" defaultWidth="20000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Project Id">
          <dataDescriptor expression="CM_PROJECT.PROJECT_ID"
           descriptiveExpression="PROJECT_ID" order="1"
           oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PROJECT_NAME" datatype="vchar2" columnOrder="52"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Project Name">
          <dataDescriptor expression="CM_PROJECT.PROJECT_NAME"
           descriptiveExpression="PROJECT_NAME" order="2" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PRJ_ADDRESS1" datatype="vchar2" columnOrder="53"
         width="200" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Prj Address1">
          <dataDescriptor expression="CM_PROJECT.PRJ_ADDRESS1"
           descriptiveExpression="PRJ_ADDRESS1" order="3" width="200"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <summary name="SumINCL_VAT_AMTPerReport" source="INCL_VAT_AMT1"
     function="sum" width="22" precision="14" scale="2" reset="report"
     compute="report" defaultWidth="90000" defaultHeight="10000"
     columnFlags="552" defaultLabel="Total:">
      <displayInfo x="0.00000" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SumTOT_VAT_PRICEPerReport" source="TOT_VAT_PRICE"
     function="sum" width="22" precision="20" scale="6" reset="report"
     compute="report" defaultWidth="90000" defaultHeight="10000"
     columnFlags="552" defaultLabel="Total:">
      <displayInfo x="0.79993" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SumSDPerReport" source="INV_PCS" function="sum" width="1"
     scale="-127" reset="report" compute="report" defaultWidth="20000"
     defaultHeight="10000" columnFlags="552" defaultLabel="Total:">
      <displayInfo x="1.59985" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <formula name="SumTOT_VATPerReport" source="sumtot_vatperreportformula"
     datatype="number" width="32" precision="30" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="2.82288" y="0.06250" width="1.71875" height="0.19995"/>
    </formula>
    <formula name="SumTOT_VAT_SOURCEPerReport"
     source="sumtot_vat_sourceperreportform" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="4.98962" y="0.15625" width="1.82288" height="0.19995"/>
    </formula>
    <summary name="SUM_VAT" source="TOT_VAT_PRICE" function="sum" width="24"
     precision="22" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="0.82288" y="0.41663" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SUM_AMT" source="TOT_AMOUNT_T" function="sum" width="22"
     precision="20" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="2.16663" y="0.53125" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SUM_CTN" source="INV_QTY" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.42712" y="0.17712" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SUM_PCS" source="INV_PCS" function="sum" width="22"
     precision="20" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="8.45837" y="0.25000" width="0.79993" height="0.19995"/>
    </summary>
    <formula name="CF_1" source="cf_1formula" datatype="character" width="152"
     precision="150" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="0.39587" y="0.96875" width="0.79993" height="0.19995"/>
    </formula>
    <summary name="SUM_DISCOUNT" source="TOT_DISCOUNT_AMOUNT" function="sum"
     width="22" precision="20" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="7.10413" y="1.16663" width="1.57300" height="0.25000"/>
    </summary>
    <summary name="CS_SUM_AMT" source="TOT_AMOUNT_T" function="sum" width="22"
     precision="20" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.11462" y="1.57288" width="1.63538" height="0.25000"/>
    </summary>
    <summary name="SUM_VATABLE_AMT" source="VATABLE_AMT" function="sum"
     width="32" precision="30" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="5.47913" y="0.59375" width="1.40625" height="0.21875"/>
    </summary>
    <summary name="CS_SUMSD" source="SSD" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.15625" y="1.97913" width="1.80212" height="0.29175"/>
    </summary>
    <link parentGroup="G_PARTY_NAME" parentColumn="UNIT" childQuery="Q_3"
     childColumn="PROJECT_ID" condition="eq" sqlClause="where"/>
  </data>
  <layout>
    <rulers gridSpacing="0.5"/>
  <section name="main">
    <body width="8.37500" height="6.68750">
      <location x="0.06250" y="1.81250"/>
      <repeatingFrame name="R_G_PARTY_NAME" source="G_PARTY_NAME"
       printDirection="down" minWidowRecords="1" columnMode="no">
        <geometryInfo x="0.00000" y="0.00000" width="8.21875" height="6.43750"
        />
        <generalLayout verticalElasticity="variable"/>
        <frame name="M_G_PARTY_NAME_GRPFR">
          <geometryInfo x="0.06250" y="0.00000" width="7.31250"
           height="2.01050"/>
          <generalLayout verticalElasticity="variable"/>
          <field name="F_PARTY_NAME" source="PARTY_NAME" minWidowLines="1"
           spacing="0" alignment="start">
            <font face="Tahoma" size="10"/>
            <geometryInfo x="1.31250" y="0.00000" width="3.81250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
          </field>
          <field name="F_IDEN_NO" source="IDEN_NO" minWidowLines="1"
           spacing="0" alignment="start">
            <font face="Tahoma" size="10"/>
            <geometryInfo x="2.15625" y="0.18750" width="1.62500"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
          </field>
          <field name="F_PLACE2" source="PARTY_ADDRESS" minWidowLines="1"
           spacing="0" alignment="start">
            <font face="Tahoma" size="10"/>
            <geometryInfo x="1.31250" y="0.37500" width="4.65625"
             height="0.37500"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
          </field>
          <field name="F_PLACE" source="PLACE" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="Tahoma" size="10"/>
            <geometryInfo x="1.31250" y="0.75000" width="4.68750"
             height="0.37500"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
          </field>
          <field name="F_PLACE1" source="CAR_NO" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="Tahoma" size="10"/>
            <geometryInfo x="1.56250" y="1.12500" width="4.43750"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
          </field>
          <text name="B_61" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="0.06250" y="1.12500" width="1.43750"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="12"/>
              <string>
              <![CDATA[hvbevn‡bi cÖK„wZ I b¤^i t]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[ ]]>
              </string>
            </textSegment>
          </text>
          <text name="B_8" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="0.06250" y="0.18750" width="1.93750"
             height="0.26038"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[‡µZvi weAvBGb (cÖ‡hvR¨ †ÿ‡Î) ]]>
              </string>
            </textSegment>
          </text>
          <text name="B_9" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="0.06250" y="0.75000" width="1.19788"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[mieiv‡ni MšÍe¨¯’j ]]>
              </string>
            </textSegment>
          </text>
          <text name="B_56" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="1.18750" y="0.75000" width="0.12500"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[ t]]>
              </string>
            </textSegment>
          </text>
          <text name="B_55" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="2.00000" y="0.18750" width="0.12500"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[ t]]>
              </string>
            </textSegment>
          </text>
          <text name="B_7" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="0.06250" y="0.00000" width="0.75000"
             height="0.18750"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[‡µZvi bvg ]]>
              </string>
            </textSegment>
          </text>
          <text name="B_10" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="5.56250" y="0.00000" width="0.81250"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[PvjvbcÎ b¤^i]]>
              </string>
            </textSegment>
          </text>
          <text name="B_11" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="5.78125" y="0.43750" width="0.71875"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[Bmy¨i ZvwiL]]>
              </string>
            </textSegment>
          </text>
          <text name="B_12" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="5.78125" y="0.62500" width="0.62891"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[Bmy¨i mgq]]>
              </string>
            </textSegment>
          </text>
          <text name="B_54" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="1.12500" y="0.00000" width="0.12500"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[ t]]>
              </string>
            </textSegment>
          </text>
          <text name="B_57" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="6.34375" y="0.00000" width="0.12500"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[ t]]>
              </string>
            </textSegment>
          </text>
          <text name="B_58" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="6.46875" y="0.43750" width="0.12500"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[ t]]>
              </string>
            </textSegment>
          </text>
          <text name="B_59" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="6.46875" y="0.62500" width="0.12500"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[ t]]>
              </string>
            </textSegment>
          </text>
          <text name="B_28" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="0.06250" y="0.37500" width="1.00000"
             height="0.26038"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[‡µZvi wVKvbv  ]]>
              </string>
            </textSegment>
          </text>
          <text name="B_40" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="1.18750" y="0.37500" width="0.12500"
             height="0.19788"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <textSegment>
              <font face="SutonnyMJ" size="13"/>
              <string>
              <![CDATA[ t]]>
              </string>
            </textSegment>
          </text>
        </frame>
        <field name="F_NARRATION" source="NARRATION" minWidowLines="1"
         spacing="0" alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.46875" y="0.00000" width="1.53125"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
          <advancedLayout printObjectOnPage="firstPage"
           basePrintingOn="enclosingObject"/>
        </field>
        <field name="F_NARRATION1" source="CF_1" minWidowLines="1" spacing="0"
         alignment="center">
          <font face="Tahoma" size="12" bold="yes"/>
          <geometryInfo x="5.93750" y="0.18750" width="2.15625"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
          <advancedLayout printObjectOnPage="firstPage"
           basePrintingOn="enclosingObject"/>
        </field>
        <field name="F_DELIVERY_DATE" source="DELIVERY_DATE" minWidowLines="1"
         spacing="0" alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.65625" y="0.43750" width="1.31250"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
          <advancedLayout printObjectOnPage="firstPage"
           basePrintingOn="enclosingObject"/>
        </field>
        <field name="F_PL_TIME1" source="PL_TIME" minWidowLines="1"
         formatMask="HH:MI AM" spacing="0" alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.65625" y="0.62500" width="1.31250"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
          <advancedLayout printObjectOnPage="firstPage"
           basePrintingOn="enclosingObject"/>
        </field>
        <frame name="M_G_PRODUCT_NAME_GRPFR">
          <geometryInfo x="0.00000" y="1.31250" width="8.12500"
           height="5.12500"/>
          <generalLayout verticalElasticity="variable"/>
          <visualSettings linePattern="solid"/>
          <field name="F_NARRATION2" source="CF_1" minWidowLines="1"
           spacing="0" alignment="center">
            <font face="Tahoma" size="60" bold="yes" textColor="gray12"/>
            <geometryInfo x="0.62500" y="2.37500" width="7.06250"
             height="1.12500"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout printObjectOnPage="firstPage"
             basePrintingOn="enclosingObject"/>
          </field>
          <frame name="M_G_PRODUCT_NAME_FTR">
            <geometryInfo x="0.00000" y="6.25000" width="8.12500"
             height="0.18750"/>
            <advancedLayout printObjectOnPage="lastPage"
             basePrintingOn="anchoringObject"/>
            <visualSettings linePattern="solid"/>
            <field name="F_SumINCL_VAT_AMTPerPARTY_NAME"
             source="SumINCL_VAT_AMTPerPARTY_NAME" minWidowLines="1"
             formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="7.31250" y="6.25000" width="0.80212"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_SumSDPerPARTY_NAME" source="CS_SUM_AMT"
             minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D00" spacing="0"
             alignment="end">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="3.87500" y="6.25000" width="0.87500"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <text name="B_20" minWidowLines="1">
              <textSettings justify="end" spacing="0"/>
              <geometryInfo x="1.25000" y="6.25000" width="0.93750"
               height="0.18750"/>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[me©‡gvU]]>
                </string>
              </textSegment>
            </text>
            <line name="B_30" arrow="none">
              <geometryInfo x="7.31250" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="7.31250" y="6.25000"/>
                <point x="7.31250" y="6.43750"/>
              </points>
            </line>
            <field name="F_SumSDPerPARTY_NAME2" source="SUM_VAT"
             minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D00" spacing="0"
             alignment="end">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="6.50684" y="6.25000" width="0.78125"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_INV_QTY3" source="SUM_CTN" minWidowLines="1"
             spacing="0" alignment="center">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="2.50000" y="6.25000" width="0.62500"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <line name="B_44" arrow="none">
              <geometryInfo x="2.50000" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="2.50000" y="6.25000"/>
                <point x="2.50000" y="6.43750"/>
              </points>
            </line>
            <line name="B_45" arrow="none">
              <geometryInfo x="3.12500" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="3.12500" y="6.25000"/>
                <point x="3.12500" y="6.43750"/>
              </points>
            </line>
            <line name="B_47" arrow="none">
              <geometryInfo x="5.15625" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="5.15625" y="6.25000"/>
                <point x="5.15625" y="6.43750"/>
              </points>
            </line>
            <line name="B_48" arrow="none">
              <geometryInfo x="5.81250" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="5.81250" y="6.25000"/>
                <point x="5.81250" y="6.43750"/>
              </points>
            </line>
            <line name="B_49" arrow="none">
              <geometryInfo x="6.50000" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="6.50000" y="6.25000"/>
                <point x="6.50000" y="6.43750"/>
              </points>
            </line>
            <line name="B_50" arrow="none">
              <geometryInfo x="7.31250" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="7.31250" y="6.25000"/>
                <point x="7.31250" y="6.43750"/>
              </points>
            </line>
            <line name="B_51" arrow="none">
              <geometryInfo x="8.12500" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="8.12500" y="6.25000"/>
                <point x="8.12500" y="6.43750"/>
              </points>
            </line>
            <line name="B_70" arrow="none">
              <geometryInfo x="3.12500" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="3.12500" y="6.25000"/>
                <point x="3.12500" y="6.43750"/>
              </points>
            </line>
            <line name="B_71" arrow="none">
              <geometryInfo x="3.87134" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="3.87134" y="6.25000"/>
                <point x="3.87134" y="6.43750"/>
              </points>
            </line>
            <line name="B_73" arrow="none">
              <geometryInfo x="5.15625" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="5.15625" y="6.25000"/>
                <point x="5.15625" y="6.43750"/>
              </points>
            </line>
            <line name="B_46" arrow="none">
              <geometryInfo x="4.74890" y="6.25000" width="0.00000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="4.74890" y="6.25000"/>
                <point x="4.74890" y="6.43750"/>
              </points>
            </line>
            <field name="F_SumSDPerPARTY_NAME1" source="CS_SUMSD"
             minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D00" spacing="0"
             alignment="end">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="5.12500" y="6.25000" width="0.68750"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
          </frame>
          <repeatingFrame name="R_G_PRODUCT_NAME" source="G_PRODUCT_NAME"
           printDirection="down" minWidowRecords="1" columnMode="no">
            <geometryInfo x="0.00000" y="2.37500" width="8.10413"
             height="0.25000"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings linePattern="solid"/>
            <field name="F_PRODUCT_NAME" source="PRODUCT_NAME"
             minWidowLines="1" spacing="0" alignment="start">
              <font face="Arial" size="9"/>
              <geometryInfo x="0.40198" y="2.40625" width="1.34375"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_D_UNIT" source="UOM1" minWidowLines="1" spacing="0"
             alignment="center">
              <font face="Arial" size="9"/>
              <geometryInfo x="1.75000" y="2.40625" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_INV_QTY" source="INV_QTY" minWidowLines="1"
             spacing="0" alignment="center">
              <font face="Arial" size="8"/>
              <geometryInfo x="2.50000" y="2.40625" width="0.62500"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_TOT_TRADE_PRICE" source="TOT_TRADE_PRICE1"
             minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D00" spacing="0"
             alignment="end">
              <font face="Arial" size="8"/>
              <geometryInfo x="3.10156" y="2.40625" width="0.77344"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_SD" source="SSD" minWidowLines="1"
             formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
              <font face="Arial" size="8"/>
              <geometryInfo x="5.15625" y="2.40625" width="0.65625"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_INCL_VAT_AMT" source="INCL_VAT_AMT1"
             minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D00" spacing="0"
             alignment="end">
              <font face="Arial" size="8"/>
              <geometryInfo x="7.31250" y="2.40625" width="0.79163"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_D_UNIT1" source="SERIAL" minWidowLines="1"
             spacing="0" alignment="center">
              <font face="Tahoma" size="10"/>
              <geometryInfo x="0.00000" y="2.40625" width="0.37500"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_SD1" source="VAT_PER" minWidowLines="1"
             formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="center">
              <font face="Arial" size="8"/>
              <geometryInfo x="5.81250" y="2.40625" width="0.68750"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_SD2" source="TOT_VAT_PRICE" minWidowLines="1"
             formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
              <font face="Arial" size="8"/>
              <geometryInfo x="6.50085" y="2.40625" width="0.79163"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_SD3" source="SD_PER" minWidowLines="1"
             formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
              <font face="Arial" size="8"/>
              <geometryInfo x="4.75000" y="2.40625" width="0.37500"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
            <field name="F_TOT_TRADE_PRICE2" source="TOT_AMOUNT_T"
             minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D00" spacing="0"
             alignment="end">
              <font face="Arial" size="8"/>
              <geometryInfo x="3.89844" y="2.40625" width="0.85156"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand"/>
            </field>
          </repeatingFrame>
          <frame name="M_G_PRODUCT_NAME_HDR">
            <geometryInfo x="0.00000" y="1.31250" width="8.12500"
             height="1.06250"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <text name="B_13" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="0.37500" y="1.31250" width="1.37500"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="0"/>
                <string>
                <![CDATA[cY¨/‡mevi eY©bv (cÖ‡hvR¨ ‡ÿ‡Î eª¨vÛ bvg mn)]]>
                </string>
              </textSegment>
            </text>
            <text name="B_14" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="1.75000" y="1.31250" width="0.75000"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="12"/>
                <string>
                <![CDATA[mieiv‡ni
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="12"/>
                <string>
                <![CDATA[GKK]]>
                </string>
              </textSegment>
            </text>
            <text name="B_15" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="2.50000" y="1.31250" width="0.62500"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="0"/>
                <string>
                <![CDATA[cwigvY
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="0"/>
                <string>
                <![CDATA[
]]>
                </string>
              </textSegment>
            </text>
            <text name="B_16" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="3.12500" y="1.31250" width="0.75000"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="0"/>
                <string>
                <![CDATA[GKK g~j¨* 1
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="0"/>
                <string>
                <![CDATA[(UvKvq) 
]]>
                </string>
              </textSegment>
            </text>
            <text name="B_17" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="0.00000" y="1.31250" width="0.37500"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="0"/>
                <string>
                <![CDATA[µwgK]]>
                </string>
              </textSegment>
            </text>
            <text name="B_18" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="5.15625" y="1.31250" width="0.65625"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[m¤úyiK 
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[ï‡éi 
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[cwigvY
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[(UvKvq) ]]>
                </string>
              </textSegment>
            </text>
            <text name="B_19" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="7.31250" y="1.31250" width="0.81250"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[mKj cÖKvi ïé I Kimn g~j¨ 
]]>
                </string>
              </textSegment>
            </text>
            <text name="B_35" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="5.81250" y="1.31250" width="0.68750"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="12"/>
                <string>
                <![CDATA[g~j¨ ms‡hvRb K‡ii nvi /mywbw`©ó Ki ]]>
                </string>
              </textSegment>
            </text>
            <text name="B_38" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="6.50000" y="1.31250" width="0.81250"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[g~j¨ ms‡hvRb
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[ Ki/
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[mywbw`©ó Ki Gi cwigvY 
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[(UvKvq) ]]>
                </string>
              </textSegment>
            </text>
            <text name="B_66" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="4.75000" y="1.31250" width="0.40625"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[m¤úyiK ï‡éi
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="11"/>
                <string>
                <![CDATA[nvi ]]>
                </string>
              </textSegment>
            </text>
            <text name="B_60" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="3.87500" y="1.31250" width="0.87500"
               height="1.06250"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="12"/>
                <string>
                <![CDATA[†gvU g~j¨
]]>
                </string>
              </textSegment>
              <textSegment>
                <font face="SutonnyMJ" size="12"/>
                <string>
                <![CDATA[(UvKvq) 
]]>
                </string>
              </textSegment>
            </text>
            <text name="B_62" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="0.00000" y="2.18750" width="0.37500"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[1]]>
                </string>
              </textSegment>
            </text>
            <text name="B_65" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="0.37500" y="2.18750" width="1.37500"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[2]]>
                </string>
              </textSegment>
            </text>
            <text name="B_68" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="1.75000" y="2.18750" width="0.75000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[3]]>
                </string>
              </textSegment>
            </text>
            <text name="B_69" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="2.50000" y="2.18750" width="0.62500"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[4]]>
                </string>
              </textSegment>
            </text>
            <text name="B_72" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="3.12500" y="2.18750" width="0.75000"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[5]]>
                </string>
              </textSegment>
            </text>
            <text name="B_74" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="3.87500" y="2.18750" width="0.87500"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[6]]>
                </string>
              </textSegment>
            </text>
            <text name="B_75" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="4.75000" y="2.18750" width="0.37500"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[7]]>
                </string>
              </textSegment>
            </text>
            <text name="B_76" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="5.15625" y="2.18750" width="0.65625"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[8]]>
                </string>
              </textSegment>
            </text>
            <text name="B_77" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="5.81250" y="2.18750" width="0.68750"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[9]]>
                </string>
              </textSegment>
            </text>
            <text name="B_78" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="6.50000" y="2.18750" width="0.81250"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[10]]>
                </string>
              </textSegment>
            </text>
            <text name="B_79" minWidowLines="1">
              <textSettings justify="center" spacing="0"/>
              <geometryInfo x="7.31250" y="2.18750" width="0.81250"
               height="0.18750"/>
              <visualSettings linePattern="solid"/>
              <textSegment>
                <font face="SutonnyMJ" size="13"/>
                <string>
                <![CDATA[11]]>
                </string>
              </textSegment>
            </text>
          </frame>
          <line name="B_21" arrow="none">
            <geometryInfo x="0.37500" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.37500" y="2.37500"/>
              <point x="0.37500" y="6.43750"/>
            </points>
          </line>
          <line name="B_22" arrow="none">
            <geometryInfo x="1.75000" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="1.75000" y="2.37500"/>
              <point x="1.75000" y="6.43750"/>
            </points>
          </line>
          <line name="B_23" arrow="none">
            <geometryInfo x="2.50000" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="2.50000" y="2.37500"/>
              <point x="2.50000" y="6.43750"/>
            </points>
          </line>
          <line name="B_24" arrow="none">
            <geometryInfo x="3.12500" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="3.12500" y="2.37500"/>
              <point x="3.12500" y="6.43750"/>
            </points>
          </line>
          <line name="B_25" arrow="none">
            <geometryInfo x="3.87500" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="3.87500" y="2.37500"/>
              <point x="3.87500" y="6.43750"/>
            </points>
          </line>
          <line name="B_26" arrow="none">
            <geometryInfo x="4.75000" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.75000" y="2.37500"/>
              <point x="4.75000" y="6.43750"/>
            </points>
          </line>
          <line name="B_27" arrow="none">
            <geometryInfo x="5.15625" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="5.15625" y="2.37500"/>
              <point x="5.15625" y="6.43750"/>
            </points>
          </line>
          <line name="B_29" arrow="none">
            <geometryInfo x="5.81250" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="5.81250" y="2.37500"/>
              <point x="5.81250" y="6.43750"/>
            </points>
          </line>
          <line name="B_33" arrow="none">
            <geometryInfo x="6.50000" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.50000" y="2.37500"/>
              <point x="6.50000" y="6.43750"/>
            </points>
          </line>
          <line name="B_36" arrow="none">
            <geometryInfo x="7.31250" y="2.37500" width="0.00000"
             height="4.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="7.31250" y="2.37500"/>
              <point x="7.31250" y="6.43750"/>
            </points>
          </line>
        </frame>
      </repeatingFrame>
    </body>
    <margin>
      <text name="B_3" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="2.37500" y="0.12500" width="3.75000" height="0.93750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[MYcÖRvZš¿x evsjv‡`k miKvi 
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[RvZxq ivR¯^ †evW©
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[Ki PvjvbcÎ
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[[wewa 40 Gi  Dcwewa  (1) Gi `dv (M) I `dv (P) `ªóe¨]
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
      </text>
      <text name="B_2" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="6.53125" y="0.43750" width="1.25000" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="13" bold="yes"/>
          <string>
          <![CDATA[g~mK-6.3]]>
          </string>
        </textSegment>
      </text>
      <repeatingFrame name="R_1" source="G_COMPANY_NAME" printDirection="down"
       minWidowRecords="1" columnMode="no">
        <geometryInfo x="0.18750" y="1.06250" width="8.25000" height="0.75000"
        />
        <text name="B_6" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="2.31250" y="1.06250" width="1.37500"
           height="0.19788"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <textSegment>
            <font face="SutonnyMJ" size="13"/>
            <string>
            <![CDATA[wbewÜZ e¨w³i bvg ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_5" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="2.31250" y="1.25000" width="1.50000"
           height="0.19788"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <textSegment>
            <font face="SutonnyMJ" size="13"/>
            <string>
            <![CDATA[wbewÜZ e¨w³i weAvBGb ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_4" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="2.31250" y="1.43750" width="1.68750"
           height="0.19788"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <textSegment>
            <font face="SutonnyMJ" size="13"/>
            <string>
            <![CDATA[wbewÜZ e¨w³i wVKvbv ]]>
            </string>
          </textSegment>
        </text>
        <field name="F_1" source="COMPANY_NAME" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="9"/>
          <geometryInfo x="3.96875" y="1.06250" width="2.50000"
           height="0.18750"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
        </field>
        <repeatingFrame name="R_2" source="G_PROJECT_ID" printDirection="down"
         minWidowRecords="1" columnMode="no">
          <geometryInfo x="6.75000" y="1.06250" width="1.68750"
           height="0.75000"/>
          <generalLayout verticalElasticity="variable"/>
        </repeatingFrame>
        <text name="B_39" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="3.75000" y="1.06250" width="0.12500"
           height="0.19788"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <textSegment>
            <font face="SutonnyMJ" size="13"/>
            <string>
            <![CDATA[ t]]>
            </string>
          </textSegment>
        </text>
        <text name="B_52" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="3.75000" y="1.25000" width="0.12500"
           height="0.19788"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <textSegment>
            <font face="SutonnyMJ" size="13"/>
            <string>
            <![CDATA[ t]]>
            </string>
          </textSegment>
        </text>
        <text name="B_53" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="3.75000" y="1.43750" width="0.12500"
           height="0.19788"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <textSegment>
            <font face="SutonnyMJ" size="13"/>
            <string>
            <![CDATA[ t]]>
            </string>
          </textSegment>
        </text>
        <field name="F_6" source="VAT_REG_NOS" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="3.96875" y="1.25000" width="2.50000"
           height="0.18750"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
        </field>
        <field name="F_7" source="ADDRESS" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="3.96875" y="1.43750" width="2.84375"
           height="0.37500"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
        </field>
      </repeatingFrame>
      <text name="B_31" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.43750" y="8.50000" width="3.00000" height="0.19788"
        />
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="enclosingObject"/>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[cÖwZôv‡bi KZ…©c‡ÿi `vwqZ¡cÖvß e¨w³i- ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_32" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.43750" y="10.12500" width="6.62500"
         height="0.18750"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="enclosingObject"/>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[*1 mKj cÖKvi Ki e¨ZxZ g~j¨Ó;
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
      </text>
      <text name="B_41" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.43750" y="8.93750" width="0.56250" height="0.20837"
        />
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[c`ex   t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_42" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.43750" y="9.34375" width="0.71875" height="0.20837"
        />
        <textSegment>
          <font face="SutonnyMJ" size="14"/>
          <string>
          <![CDATA[¯^vÿi  t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_43" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="5.87500" y="9.50000" width="0.84375" height="0.20837"
        />
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[ wmj   t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_34" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.43750" y="8.68750" width="0.56250" height="0.20837"
        />
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[bvg     t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_PAGENUM1" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.05212" y="10.77087" width="2.51038"
         height="0.16663"/>
        <textSegment>
          <font face="Tahoma" size="10"/>
          <string>
          <![CDATA[Page &<PageNumber> of &<TotalPages>]]>
          </string>
        </textSegment>
      </text>
      <field name="F_DATE1" source="CurrentDate" minWidowLines="1"
       formatMask="DD-MON-RR HH:MI AM" spacing="0" alignment="right">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.89587" y="10.77087" width="1.35413"
         height="0.16663"/>
        <generalLayout horizontalElasticity="variable"/>
      </field>
      <text name="B_1" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="6.00000" y="10.75000" width="0.81250"
         height="0.19788"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="enclosingObject"/>
        <textSegment>
          <font face="SutonnyMJ" size="13"/>
          <string>
          <![CDATA[wcÖw›Us mgqt]]>
          </string>
        </textSegment>
      </text>
      <rectangle name="B_37">
        <geometryInfo x="7.03125" y="0.37500" width="0.90625" height="0.34375"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="7.03125" y="0.37500"/>
          <point x="0.90625" y="0.34375"/>
        </points>
      </rectangle>
      <text name="B_63" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="1.00000" y="8.68750" width="1.93750" height="0.20837"
        />
        <textSegment>
          <font face="Arial" size="11"/>
          <string>
          <![CDATA[Sonjoy Sutro Dhar]]>
          </string>
        </textSegment>
      </text>
      <text name="B_64" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="1.00000" y="8.93750" width="3.03125" height="0.20837"
        />
        <textSegment>
          <font face="Arial" size="11"/>
          <string>
          <![CDATA[Assistant Manager, Factory Operation & QA ]]>
          </string>
        </textSegment>
      </text>
    </margin>
  </section>
  </layout>
  <programUnits>
    <function name="sumtot_vatperreportformula" returnType="number">
      <textSource>
      <![CDATA[function SumTOT_VATPerReportFormula return Number is
begin
  RETURN NVL(:SumTOT_VAT_PRICEPerReport,0)+NVL(:SumSDPerReport,0);
end;]]>
      </textSource>
    </function>
    <function name="sumtot_vat_sourceperreportform" returnType="number">
      <textSource>
      <![CDATA[function SumTOT_VAT_SOURCEPerReportForm return Number is
begin
  RETURN 0;
end;]]>
      </textSource>
    </function>
    <function name="unit_nameformula" returnType="character">
      <textSource>
      <![CDATA[function UNIT_NAMEFormula return Char is
ad varchar2(200);
begin
select ADDRESS into ad from COMPANY
WHERE COM_ID = :G_COMPANY_ID;
--where PROJECT_ID = :UNIT;
return(ad);
exception
when no_data_found then
return NULL;


end;]]>
      </textSource>
    </function>
    <function name="cf_1formula" returnType="character">
      <textSource>
      <![CDATA[function CF_1Formula return Char is
tt number(5);
begin
  SELECT invoice_m.p_no into tt
  FROM invoice_m
  where invoice_m.ID = :P_INV_NO;
  
  if tt > 1 then
  	return('(Duplicate Copy)');
  else
  	return(' ');
  end if;
end;]]>
      </textSource>
    </function>
  </programUnits>
  <reportPrivate defaultReportType="masterDetail" versionFlags2="0"
   templateName=""/>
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
