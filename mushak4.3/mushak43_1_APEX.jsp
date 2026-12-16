<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %> 
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<%@ page contentType="text/html;charset=ISO-8859-1" %>
<!--
<rw:report id="report"> 
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="mushak1_1_APEX" DTDVersion="9.0.2.0.10">
  <xmlSettings xmlTag="MUSHAK1_1_APEX" xmlPrologType="text">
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
    <userParameter name="P_SL_NO" datatype="character" width="40"
     defaultWidth="0" defaultHeight="0"/>
    <userParameter name="G_COMPANY_ID" datatype="character" width="40"
     defaultWidth="0" defaultHeight="0"/>
    <dataSource name="Q_1">
      <select>
      <![CDATA[SELECT ALL p.PRODUCT_NAME,
             vd.RMPMEXP_CODE,
             vd.REQUIRED_QTY REQUIRED_QTY_DISP,
             vd.PRICE,
             vd.EXP_CODE,
             v.SD_APPLICABLE_PROPOSED_PRICE,
             v.SD_ON_SD_APP_PROPOSED_PRICE,
             v.VAT_APPLICABLE_PROPOSED_PRICE,
             vd.REQUIRED_QTY,
             vd.EXP_PRICE,
             SD_APPLICABLE_CURRENT_PRICE,
             VAT_APPLICABLE_CURRENT_PRICE,
             WHOLE_SALE_PRICE,
             RETAIL_PRICE,
             p.hscode,
             p.UOM pack_size,
             WASTAGE_QTY WASTAGE_QTY,
             WASTAGE_PER
    FROM VAT_FORMULATION v, RMPMEXP_VAT_FORMULA_MASTER vd, PRODUCT_INFO p
   WHERE     v.company_id = :g_company_id
         AND (    (v.VAT_FORMULA_SLNO = vd.VAT_FORMULA_SLNO)
              AND (v.PRODUCT_CODE = p.PRODUCT_ID))
         AND v.VAT_FORMULA_SLNO = :p_sl_no
ORDER BY vd.slno]]>
      </select>
      <displayInfo x="1.65002" y="1.00000" width="0.69995" height="0.19995"/>
      <group name="G_PRODUCT_NAME">
        <displayInfo x="0.64990" y="1.52283" width="2.78357" height="1.11426"
        />
        <dataItem name="RETAIL_PRICE" oracleDatatype="number" columnOrder="30"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Retail Price">
          <dataDescriptor expression="RETAIL_PRICE"
           descriptiveExpression="RETAIL_PRICE" order="14"
           oracleDatatype="number" width="22" scale="9" precision="13"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="hscode" datatype="vchar2" columnOrder="41" width="50"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Hscode">
          <dataDescriptor expression="p.hscode" descriptiveExpression="HSCODE"
           order="15" width="50"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="pack_size" datatype="vchar2" columnOrder="43"
         width="40" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Pack Size">
          <dataDescriptor expression="p.UOM" descriptiveExpression="PACK_SIZE"
           order="16" width="40"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="SD_APPLICABLE_PROPOSED_PRICE" oracleDatatype="number"
         columnOrder="14" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1"
         defaultLabel="Sd Applicable Proposed Price">
          <dataDescriptor expression="v.SD_APPLICABLE_PROPOSED_PRICE"
           descriptiveExpression="SD_APPLICABLE_PROPOSED_PRICE" order="6"
           oracleDatatype="number" width="22" scale="9" precision="13"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <summary name="CS_8" source="PRODUCT_NAME" function="count" width="20"
         precision="10" reset="report" compute="report" defaultWidth="120000"
         defaultHeight="10000" columnFlags="8" defaultLabel="Cs 8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <dataItem name="PRODUCT_NAME" datatype="vchar2" columnOrder="11"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Product Name1">
          <xmlSettings xmlTag="PRODUCT_NAME1"/>
          <dataDescriptor expression="p.PRODUCT_NAME"
           descriptiveExpression="PRODUCT_NAME" order="1" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="WHOLE_SALE_PRICE" oracleDatatype="number"
         columnOrder="29" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1" defaultLabel="Whole Sale Price">
          <dataDescriptor expression="WHOLE_SALE_PRICE"
           descriptiveExpression="WHOLE_SALE_PRICE" order="13"
           oracleDatatype="number" width="22" scale="9" precision="13"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="SD_APPLICABLE_CURRENT_PRICE" oracleDatatype="number"
         columnOrder="27" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1"
         defaultLabel="Sd Applicable Current Price">
          <dataDescriptor expression="SD_APPLICABLE_CURRENT_PRICE"
           descriptiveExpression="SD_APPLICABLE_CURRENT_PRICE" order="11"
           oracleDatatype="number" width="22" scale="9" precision="13"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="VAT_APPLICABLE_CURRENT_PRICE" oracleDatatype="number"
         columnOrder="28" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1"
         defaultLabel="Vat Applicable Current Price">
          <dataDescriptor expression="VAT_APPLICABLE_CURRENT_PRICE"
           descriptiveExpression="VAT_APPLICABLE_CURRENT_PRICE" order="12"
           oracleDatatype="number" width="22" scale="9" precision="13"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="SD_ON_SD_APP_PROPOSED_PRICE" oracleDatatype="number"
         columnOrder="15" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1"
         defaultLabel="Sd On Sd App Proposed Price">
          <dataDescriptor expression="v.SD_ON_SD_APP_PROPOSED_PRICE"
           descriptiveExpression="SD_ON_SD_APP_PROPOSED_PRICE" order="7"
           oracleDatatype="number" width="22" scale="9" precision="13"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_1" source="cf_1formula" datatype="number" width="20"
         precision="10" defaultWidth="120000" defaultHeight="10000"
         columnFlags="16" defaultLabel="Cf 1" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="VAT_APPLICABLE_PROPOSED_PRICE" oracleDatatype="number"
         columnOrder="16" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1"
         defaultLabel="Vat Applicable Proposed Price">
          <dataDescriptor expression="v.VAT_APPLICABLE_PROPOSED_PRICE"
           descriptiveExpression="VAT_APPLICABLE_PROPOSED_PRICE" order="8"
           oracleDatatype="number" width="22" scale="9" precision="13"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <summary name="SumEXP_PRICEPerPRODUCT_NAME" source="EXP_PRICE"
         function="sum" width="22" precision="17" scale="8"
         reset="G_PRODUCT_NAME" compute="report" defaultWidth="90000"
         defaultHeight="10000" columnFlags="520" defaultLabel="Total:">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
      </group>
      <group name="G_PRODUCT_NAME1">
        <displayInfo x="1.04773" y="3.53125" width="1.90466" height="2.13965"
        />
        <dataItem name="WASTAGE_PER" oracleDatatype="number" columnOrder="51"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Wastage Per">
          <dataDescriptor expression="WASTAGE_PER"
           descriptiveExpression="WASTAGE_PER" order="18"
           oracleDatatype="number" width="22" scale="8" precision="17"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="WASTAGE_QTY" oracleDatatype="number" columnOrder="50"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Wastage Qty">
          <dataDescriptor expression="WASTAGE_QTY"
           descriptiveExpression="WASTAGE_QTY" order="17"
           oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="REQUIRED_QTY_DISP1" oracleDatatype="number"
         columnOrder="42" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1" defaultLabel="Required Qty">
          <xmlSettings xmlTag="REQUIRED_QTY"/>
          <dataDescriptor expression="vd.REQUIRED_QTY"
           descriptiveExpression="REQUIRED_QTY_DISP" order="3"
           oracleDatatype="number" width="22" scale="8" precision="17"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="RMPMEXP_CODE" datatype="vchar2" columnOrder="36"
         width="15" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Rmpmexp Code">
          <dataDescriptor expression="vd.RMPMEXP_CODE"
           descriptiveExpression="RMPMEXP_CODE" order="2" width="15"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_mu" source="cf_muformula" datatype="character"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="EXP_CODE" oracleDatatype="number" columnOrder="37"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Exp Code">
          <dataDescriptor expression="vd.EXP_CODE"
           descriptiveExpression="EXP_CODE" order="5" oracleDatatype="number"
           width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_exp_name" source="cf_exp_nameformula"
         datatype="character" width="200" precision="10" defaultWidth="0"
         defaultHeight="0" columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <formula name="CF_rm_name" source="cf_rm_nameformula"
         datatype="character" width="200" precision="10" defaultWidth="0"
         defaultHeight="0" columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="REQUIRED_QTY_DISP" oracleDatatype="number"
         columnOrder="12" width="22" defaultWidth="100000"
         defaultHeight="10000" columnFlags="33"
         defaultLabel="Required Qty Disp">
          <dataDescriptor expression="vd.REQUIRED_QTY"
           descriptiveExpression="REQUIRED_QTY" order="9"
           oracleDatatype="number" width="22" scale="8" precision="17"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PRICE" oracleDatatype="number" columnOrder="13"
         width="22" defaultWidth="90000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Price">
          <dataDescriptor expression="vd.PRICE" descriptiveExpression="PRICE"
           order="4" oracleDatatype="number" width="22" scale="8"
           precision="17"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="EXP_PRICE" oracleDatatype="number" columnOrder="17"
         width="22" defaultWidth="90000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Exp Price">
          <dataDescriptor expression="vd.EXP_PRICE"
           descriptiveExpression="EXP_PRICE" order="10"
           oracleDatatype="number" width="22" scale="8" precision="17"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <summary name="SumSD_APPLICABLE_PROPOSED_PRIC"
     source="SD_APPLICABLE_PROPOSED_PRICE" function="sum" width="22"
     precision="13" scale="9" reset="report" compute="report"
     defaultWidth="90000" defaultHeight="10000" columnFlags="552"
     defaultLabel="Total:">
      <displayInfo x="0.00000" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SumSD_ON_SD_APP_PROPOSED_PRICE"
     source="SD_ON_SD_APP_PROPOSED_PRICE" function="sum" width="22"
     precision="13" scale="9" reset="report" compute="report"
     defaultWidth="90000" defaultHeight="10000" columnFlags="552"
     defaultLabel="Total:">
      <displayInfo x="0.79993" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SumVAT_APPLICABLE_PROPOSED_PRI"
     source="VAT_APPLICABLE_PROPOSED_PRICE" function="sum" width="22"
     precision="13" scale="9" reset="report" compute="report"
     defaultWidth="90000" defaultHeight="10000" columnFlags="552"
     defaultLabel="Total:">
      <displayInfo x="1.59985" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SumEXP_PRICEPerReport" source="EXP_PRICE" function="sum"
     width="22" precision="17" scale="8" reset="report" compute="report"
     defaultWidth="90000" defaultHeight="10000" columnFlags="552"
     defaultLabel="Total:">
      <displayInfo x="2.39978" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_1" source="CF_1" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="3.70837" y="0.11462" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_2" source="EXP_PRICE" function="count" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="3.90625" y="0.85413" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_3" source="SD_APPLICABLE_CURRENT_PRICE" function="sum"
     width="20" precision="10" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="5.41663" y="0.16663" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_4" source="VAT_APPLICABLE_CURRENT_PRICE" function="sum"
     width="20" precision="10" reset="report" compute="report"
     defaultWidth="0" defaultHeight="0" columnFlags="8">
      <displayInfo x="5.52087" y="0.95837" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_5" source="WHOLE_SALE_PRICE" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.46875" y="0.18750" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_6" source="RETAIL_PRICE" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="7.75000" y="0.84375" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_7" source="PRICE" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="9.09375" y="0.43750" width="0.79993" height="0.19995"/>
    </summary>
    <formula name="CF_company_name" source="cf_company_nameformula"
     datatype="character" width="150" precision="10" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="4.52087" y="1.69788" width="1.35413" height="0.19995"/>
    </formula>
    <formula name="CF_address" source="cf_addressformula" datatype="character"
     width="150" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="4.34375" y="2.15625" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_vat" source="cf_vatformula" datatype="character"
     width="100" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="4.87500" y="2.80212" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_tel" source="cf_telformula" datatype="character"
     width="100" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="4.81250" y="3.19788" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_fax" source="cf_faxformula" datatype="character"
     width="100" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.19788" y="3.60413" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="ISSUE_DATE" source="issue_dateformula" datatype="date"
     width="20" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="6.22913" y="1.78125" width="1.72925" height="0.25000"/>
    </formula>
    <formula name="CF_TOTAL" source="cf_totalformula" datatype="number"
     width="22" precision="20" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="4.29163" y="4.26038" width="0.79993" height="0.19995"/>
    </formula>
  </data>
  <layout>
  <section name="main" width="11.69000" height="8.50000"
   orientation="landscape">
    <body width="11.62500" height="5.18750">
      <location x="0.06250"/>
      <frame name="M_G_PRODUCT_NAME_GRPFR">
        <geometryInfo x="0.00000" y="0.00000" width="11.56250"
         height="2.56250"/>
        <generalLayout verticalElasticity="variable"/>
        <visualSettings linePattern="solid"/>
        <repeatingFrame name="R_G_PRODUCT_NAME" source="G_PRODUCT_NAME"
         printDirection="down" minWidowRecords="1" columnMode="no">
          <geometryInfo x="0.00000" y="1.56250" width="10.81250"
           height="0.75000"/>
          <generalLayout verticalElasticity="variable"/>
          <visualSettings linePattern="solid"/>
          <frame name="M_G_PRODUCT_NAME1_GRPFR">
            <geometryInfo x="2.56250" y="1.56250" width="8.25000"
             height="0.12500"/>
            <generalLayout verticalElasticity="variable"/>
            <visualSettings linePattern="solid"/>
            <repeatingFrame name="R_G_PRODUCT_NAME1" source="G_PRODUCT_NAME1"
             printDirection="down" minWidowRecords="1" columnMode="no">
              <geometryInfo x="2.56250" y="1.56250" width="8.18750"
               height="0.12500"/>
              <generalLayout verticalElasticity="expand"/>
              <field name="F_PRODUCT_NAME1" source="CF_rm_name"
               minWidowLines="1" spacing="0" alignment="start">
                <font face="Calibri" size="8"/>
                <geometryInfo x="2.62500" y="1.57288" width="2.12500"
                 height="0.11462"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
              <field name="F_REQUIRED_QTY_DISP" source="REQUIRED_QTY_DISP"
               minWidowLines="1" spacing="0" alignment="end">
                <font face="Tahoma" size="7"/>
                <geometryInfo x="4.81250" y="1.56250" width="0.56250"
                 height="0.12500"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
              <field name="F_PRICE" source="PRICE" minWidowLines="1"
               formatMask="NNNGNNNGNNNGNN0D000000" spacing="0" alignment="end"
                >
                <font face="Tahoma" size="7"/>
                <geometryInfo x="5.62500" y="1.57288" width="0.75000"
                 height="0.11462"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
              <field name="F_EXP_NAME" source="CF_exp_name" minWidowLines="1"
               spacing="0" alignment="start">
                <font face="Tahoma" size="7"/>
                <geometryInfo x="8.00000" y="1.57288" width="2.06250"
                 height="0.11462"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
              <field name="F_REQUIRED_QTY_DISP1" source="CF_mu"
               minWidowLines="1" spacing="0" alignment="center">
                <font face="Tahoma" size="7"/>
                <geometryInfo x="5.37500" y="1.56250" width="0.25000"
                 height="0.12500"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
              <field name="F_REQUIRED_QTY_DISP2" source="WASTAGE_QTY"
               minWidowLines="1" formatMask="(NNNGNNNGNNNGNN0D000000)"
               spacing="0" alignment="end">
                <font face="Tahoma" size="7"/>
                <geometryInfo x="6.43750" y="1.56250" width="0.62500"
                 height="0.12500"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
              <field name="F_REQUIRED_QTY_DISP3" source="CF_mu"
               minWidowLines="1" spacing="0" alignment="start">
                <font face="Tahoma" size="7"/>
                <geometryInfo x="7.06250" y="1.56250" width="0.25000"
                 height="0.12500"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
              <field name="F_REQUIRED_QTY_DISP4" source="WASTAGE_PER"
               minWidowLines="1" formatMask="(NNNGNNNGNNNGNN0D00)" spacing="0"
               alignment="end">
                <font face="Tahoma" size="7"/>
                <geometryInfo x="7.31250" y="1.56250" width="0.56250"
                 height="0.12500"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
              <field name="F_REQUIRED_QTY_DISP5" source="EXP_PRICE"
               minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D000000"
               spacing="0" alignment="end">
                <font face="Tahoma" size="7"/>
                <geometryInfo x="10.06250" y="1.56250" width="0.68750"
                 height="0.12500"/>
                <generalLayout verticalElasticity="expand"/>
              </field>
            </repeatingFrame>
          </frame>
          <field name="F_PRODUCT_NAME" source="PRODUCT_NAME" minWidowLines="1"
           spacing="0" alignment="center">
            <font face="Calibri" size="8"/>
            <geometryInfo x="1.00000" y="1.57288" width="1.00000"
             height="0.73962"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
          </field>
          <field name="F_1" source="CS_8" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="0.00000" y="1.57288" width="0.37500"
             height="0.73962"/>
          </field>
          <field name="F_2" source="hscode" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Tahoma" size="8"/>
            <geometryInfo x="0.37500" y="1.57288" width="0.62500"
             height="0.73962"/>
          </field>
          <field name="F_3" source="pack_size" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="2.00000" y="1.57288" width="0.56250"
             height="0.73962"/>
          </field>
          <line name="B_33" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="0.37500" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.37500" y="1.56250"/>
              <point x="0.37500" y="2.31250"/>
            </points>
          </line>
          <line name="B_36" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="1.00000" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="1.00000" y="1.56250"/>
              <point x="1.00000" y="2.31250"/>
            </points>
          </line>
          <line name="B_40" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="2.00000" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="2.00000" y="1.56250"/>
              <point x="2.00000" y="2.31250"/>
            </points>
          </line>
          <line name="B_41" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="2.56250" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="2.56250" y="1.56250"/>
              <point x="2.56250" y="2.31250"/>
            </points>
          </line>
          <line name="B_42" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="4.75000" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.75000" y="1.56250"/>
              <point x="4.75000" y="2.31250"/>
            </points>
          </line>
          <line name="B_43" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="5.62500" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="5.62500" y="1.56250"/>
              <point x="5.62500" y="2.31250"/>
            </points>
          </line>
          <line name="B_44" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="6.43750" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.43750" y="1.56250"/>
              <point x="6.43750" y="2.31250"/>
            </points>
          </line>
          <line name="B_13" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="7.31250" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="7.31250" y="1.56250"/>
              <point x="7.31250" y="2.31250"/>
            </points>
          </line>
          <line name="B_16" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="7.93750" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="7.93750" y="1.56250"/>
              <point x="7.93750" y="2.31250"/>
            </points>
          </line>
          <line name="B_21" arrow="none" stretchWithFrame="R_G_PRODUCT_NAME">
            <geometryInfo x="10.06250" y="1.56250" width="0.00000"
             height="0.75000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="10.06250" y="1.56250"/>
              <point x="10.06250" y="2.31250"/>
            </points>
          </line>
        </repeatingFrame>
        <frame name="M_G_PRODUCT_NAME_FTR">
          <geometryInfo x="0.00000" y="2.31250" width="11.56250"
           height="0.25000"/>
          <advancedLayout printObjectOnPage="lastPage"
           basePrintingOn="anchoringObject"/>
          <visualSettings linePattern="solid"/>
          <text name="B_Total1" minWidowLines="1">
            <textSettings justify="end" spacing="0"/>
            <geometryInfo x="0.00000" y="2.31250" width="1.75000"
             height="0.22949"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Total:]]>
              </string>
            </textSegment>
          </text>
          <field name="F_SumEXP_PRICEPerReport1" source="CS_7"
           minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D000000" spacing="0"
           alignment="end">
            <font face="Tahoma" size="8"/>
            <geometryInfo x="4.37500" y="2.31250" width="2.00000"
             height="0.25000"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_SumEXP_PRICEPerReport2"
           source="SumEXP_PRICEPerReport" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D000000" spacing="0" alignment="end">
            <font face="Tahoma" size="8"/>
            <geometryInfo x="8.75000" y="2.31250" width="2.00000"
             height="0.25000"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
        </frame>
        <frame name="M_G_PRODUCT_NAME_HDR">
          <geometryInfo x="0.00000" y="0.00000" width="11.56250"
           height="1.31250"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="anchoringObject"/>
          <visualSettings linePattern="solid"/>
          <text name="B_PRODUCT_NAME" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="1.00000" y="0.00000" width="1.00000"
             height="1.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[mieivnZe¨  c‡Y¨i  eY©bv (cÖ‡hvR¨‡ÿ‡Î eª¨vÛ bvgmn)]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EXP_PRICE" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.56250" y="0.00000" width="5.37500"
             height="0.50000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[GKK cY¨ mieiv‡n e¨envh© hveZxq DcKi‡Yi/KvuPvgv‡ji I c¨vwKs mvgMÖxi
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[weeib, cwigvY I µqg~j¨ (DcKiYwfwËK AcP‡qi kZKiv nvimn)
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="11"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_PRODUCT_NAME3" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.37500" y="0.00000" width="0.62500"
             height="1.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[c‡Y¨i 
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[GBP Gm †KvW]]>
              </string>
            </textSegment>
          </text>
          <text name="B_PRODUCT_NAME4" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.00000" y="0.00000" width="0.56250"
             height="1.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[mieivn /weµ‡qi GKK]]>
              </string>
            </textSegment>
          </text>
          <text name="B_39" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.00000" y="0.00000" width="0.37500"
             height="1.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[µwgK 
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[msL¨v]]>
              </string>
            </textSegment>
          </text>
          <text name="B_1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.56250" y="0.50000" width="2.18750"
             height="0.81250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[weeib]]>
              </string>
            </textSegment>
          </text>
          <text name="B_2" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="4.75000" y="0.50000" width="0.87500"
             height="0.81250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[AcPqmn cwigvY]]>
              </string>
            </textSegment>
          </text>
          <text name="B_11" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="5.62500" y="0.50000" width="0.81250"
             height="0.81250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[µq g~j¨]]>
              </string>
            </textSegment>
          </text>
          <text name="B_12" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.43750" y="0.50000" width="0.87500"
             height="0.81250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[AcP‡qi cwigvY]]>
              </string>
            </textSegment>
          </text>
          <text name="B_14" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.31250" y="0.50000" width="0.62500"
             height="0.81250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[kZKiv nvi]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EXP_PRICE1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.93750" y="0.00000" width="2.87500"
             height="0.50000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[g~j¨ ms‡hvR‡bi weeiY
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="11"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
          </text>
          <text name="B_17" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.93750" y="0.50000" width="2.12500"
             height="0.81250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[g~j¨ ms‡hvR‡bi LvZ]]>
              </string>
            </textSegment>
          </text>
          <text name="B_19" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="10.06250" y="0.50000" width="0.75000"
             height="0.81250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[g~j¨]]>
              </string>
            </textSegment>
          </text>
          <text name="B_22" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="10.81250" y="0.00000" width="0.75000"
             height="1.31250"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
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
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[gšÍe¨]]>
              </string>
            </textSegment>
          </text>
        </frame>
        <frame name="M_1">
          <geometryInfo x="0.00000" y="1.31250" width="10.81250"
           height="0.25000"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <visualSettings linePattern="solid"/>
          <text name="B_10" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.00000" y="1.31250" width="0.37500"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[1]]>
              </string>
            </textSegment>
          </text>
          <text name="B_9" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.37500" y="1.31250" width="0.62500"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[2]]>
              </string>
            </textSegment>
          </text>
          <text name="B_8" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="1.00000" y="1.31250" width="1.00000"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[3]]>
              </string>
            </textSegment>
          </text>
          <text name="B_7" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.00000" y="1.31250" width="0.56250"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[4]]>
              </string>
            </textSegment>
          </text>
          <text name="B_6" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.56250" y="1.31250" width="2.18750"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[5]]>
              </string>
            </textSegment>
          </text>
          <text name="B_5" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="4.75000" y="1.31250" width="0.87500"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[6]]>
              </string>
            </textSegment>
          </text>
          <text name="B_4" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="5.62500" y="1.31250" width="0.81250"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[7]]>
              </string>
            </textSegment>
          </text>
          <text name="B_3" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.43750" y="1.31250" width="0.87500"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[8]]>
              </string>
            </textSegment>
          </text>
          <text name="B_15" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.31250" y="1.31250" width="0.62500"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[9]]>
              </string>
            </textSegment>
          </text>
          <text name="B_18" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.93750" y="1.31250" width="2.12500"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[10]]>
              </string>
            </textSegment>
          </text>
          <text name="B_20" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="10.06250" y="1.31250" width="0.75000"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[11]]>
              </string>
            </textSegment>
          </text>
        </frame>
        <text name="B_28" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="10.81250" y="1.31250" width="0.75000"
           height="0.25000"/>
          <visualSettings linePattern="solid"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[12]]>
            </string>
          </textSegment>
        </text>
        <field name="F_5" source="CF_TOTAL" minWidowLines="1"
         formatMask="(NNNGNNNGNNNGNN0D00)" spacing="0" alignment="start">
          <font face="Tahoma" size="8"/>
          <geometryInfo x="10.81250" y="1.56372" width="0.68750"
           height="0.12378"/>
          <generalLayout verticalElasticity="expand"/>
        </field>
      </frame>
    </body>
    <margin>
      <rectangle name="B_30">
        <geometryInfo x="10.00000" y="0.12500" width="1.18750"
         height="0.37500"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="10.00000" y="0.12500"/>
          <point x="1.18750" y="0.37500"/>
        </points>
      </rectangle>
      <text name="B_23" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.12500" y="0.06250" width="1.31250" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[ÖcÖwZôv‡bi bvg   t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_24" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.12500" y="0.25000" width="0.61462" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[wVKvbv t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_25" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.12500" y="0.43750" width="0.37500" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[web t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_26" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.12500" y="0.81250" width="2.50000" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[‡NvwlZ mnM Abyhvqx cÖ_g mieiv‡ni ZvwiL t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_27" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="6.00000" y="0.18750" width="1.50000" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[RvZxq ivR¯^ †evW©, XvKv|]]>
          </string>
        </textSegment>
      </text>
      <text name="B_37" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="4.81250" y="0.37500" width="4.18750" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[DcKiY-Drcv` m¤úK©  ev mnM ]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[(]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="Tahoma" size="10"/>
          <string>
          <![CDATA[Input-Output Coefficient)]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[ ]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[ †NvlYv]]>
          </string>
        </textSegment>
      </text>
      <text name="B_29" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="10.00000" y="0.18750" width="1.25000"
         height="0.25000"/>
        <textSegment>
          <font face="SutonnyMJ" size="14" bold="yes"/>
          <string>
          <![CDATA[g~mK-4.3]]>
          </string>
        </textSegment>
      </text>
      <text name="B_38" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="6.12500" y="0.56250" width="1.31250" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(wewa-21 `ªóe¨)]]>
          </string>
        </textSegment>
      </text>
      <field name="F_14" source="CF_company_name" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="1.18750" y="0.06250" width="2.56250" height="0.18750"
        />
      </field>
      <field name="F_13" source="CF_address" minWidowLines="1" spacing="0"
       alignment="start">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="1.18750" y="0.25000" width="3.81250" height="0.18750"
        />
      </field>
      <field name="F_12" source="CF_vat" minWidowLines="1" spacing="0"
       alignment="start">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="1.18750" y="0.43750" width="3.25000" height="0.18750"
        />
      </field>
      <text name="B_56" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.87500" y="0.00000" width="1.68750" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[  MYcÖRvZš¿x evsjv‡`k miKvi, ]]>
          </string>
        </textSegment>
      </text>
      <field name="F_4" source="ISSUE_DATE" minWidowLines="1" spacing="0"
       alignment="start">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="1.18750" y="0.62500" width="1.62500" height="0.18750"
        />
      </field>
      <text name="B_31" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.12500" y="7.04163" width="9.18750" height="1.33337"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[we‡kl `ªóe¨]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[1)	 †h‡Kvb cY¨  cÖ_g mieiv‡ni b~¨bZg 15 w`b c~‡e© AbjvB‡b g~mK Kw¤úDUvi wm‡÷‡g ev mswkøó wefvMxq Kg©KZ©vi `ß‡i DcKiY-Drcv` mnM †Nvlbv `vwLj Kwi‡Z nB‡e|
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[2)	 cY¨g~j¨ DcKiY/ KvuPvgvj ev g~j¨ ms‡hvR‡bi Lv‡Zi cwigvY ev g~j¨ 7.5% Gi †ewk cwieZ©b nB‡j bZzb †Nvlbv `vwLj Kwi‡Z nB‡e|
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[3)	cY¨ µ‡qi ¯^c‡ÿ cÖvgvwYK `wjj wnmv‡e wej Ae Gw›Uª ev Pvjvb c‡Îi Kwc mshy³ Kwi‡Z nB‡e|
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[[4|wbewÜZ e¨emvqx KZ©…K cY¨ mieiv‡ni ‡¶‡Î Kjvg (10) G ''me©‡gvU g~j¨ ms‡hvR‡bi cwigvY" kã¸wj D‡jøLc~e©K Kjvg (11) G me©‡gvU gyj¨ GKwU msL¨vq D‡jøL Kiv
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[     hvB‡e| A_©vr, G‡¶‡Î g~j¨ ms‡hvR‡bi LvZ c…_Kfv‡e D‡jøL Kwi‡Z nB‡e bv|] ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_32" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="5.06250" y="6.31250" width="2.95837" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[cÖwZôvb KZ…©c‡ÿi `vwqZ¡cÖvß e¨w³i bvg t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_34" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="5.81250" y="6.56250" width="2.17712" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[c`ex t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_35" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="6.68750" y="6.75000" width="1.30212" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[mvÿit]]>
          </string>
        </textSegment>
      </text>
      <text name="B_45" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="7.68750" y="7.00000" width="0.29163" height="0.20837"
        />
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[mxj t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_46" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.12500" y="0.62500" width="2.50000" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[`vwL‡ji ZvwiL t]]>
          </string>
        </textSegment>
      </text>
    </margin>
  </section>
  </layout>
  <programUnits>
    <function name="cf_1formula" returnType="number">
      <textSource>
      <![CDATA[function CF_1Formula return Number is

tt number ;
begin
  tt := 1;
  return(tt);
  
end;]]>
      </textSource>
    </function>
    <function name="cf_exp_nameformula" returnType="character">
      <textSource>
      <![CDATA[function CF_exp_nameFormula return Char is
v_name varchar2(100);
begin
  select EXP_NAME into v_name
  from VAT_EXP_MASTER
  where exp_code = :exp_code
  and company_id = :G_COMPANY_ID;
  return(v_name);
exception 
	when no_data_found then
	return(null);
end;]]>
      </textSource>
    </function>
    <function name="cf_rm_nameformula" returnType="character">
      <textSource>
      <![CDATA[function CF_rm_nameFormula return Char is
v_name varchar2(100);
begin
  select product_NAME into v_name
  from PROD_INFO
  where product_id=:rmpmexp_code;
  return(v_name);
exception 
	when no_data_found then
	return(null);
end;]]>
      </textSource>
    </function>
    <function name="cf_company_nameformula" returnType="character">
      <textSource>
      <![CDATA[function CF_company_nameFormula return Char is
v_name varchar2(150);
begin
  select company_name into v_name 
  from company
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_name);
exception
	when no_data_found then
	null;
	
end;]]>
      </textSource>
    </function>
    <function name="cf_addressformula" returnType="character">
      <textSource>
      <![CDATA[function CF_addressFormula return Char is
v_name varchar2(150);
begin
  select address into v_name 
  from company
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_name);
exception
	when no_data_found then
	null;
	
end;]]>
      </textSource>
    </function>
    <function name="cf_vatformula" returnType="character">
      <textSource>
      <![CDATA[function CF_vatFormula return Char is
v_name varchar2(150);
begin
  select vat_reg_nos into v_name 
  from company
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_name);
exception
	when no_data_found then
	null;
	
end;]]>
      </textSource>
    </function>
    <function name="cf_telformula" returnType="character">
      <textSource>
      <![CDATA[function CF_telFormula return Char is
v_name varchar2(150);
begin
  select tel_no into v_name 
  from company
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_name);
exception
	when no_data_found then
	null;
	
end;]]>
      </textSource>
    </function>
    <function name="cf_faxformula" returnType="character">
      <textSource>
      <![CDATA[function CF_faxFormula return Char is
v_name varchar2(150);
begin
  select fax_no into v_name 
  from company
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_name);
exception
	when no_data_found then
	null;
	
end;]]>
      </textSource>
    </function>
    <function name="cf_muformula" returnType="character">
      <textSource>
      <![CDATA[function CF_muFormula return Char is
v_name varchar2(100);
begin
  select mu into v_name
  from PROD_INFO
  where product_id=:rmpmexp_code;
  return(v_name);
exception 
	when no_data_found then
	return(null);
end;]]>
      </textSource>
    </function>
    <function name="issue_dateformula" returnType="date">
      <textSource>
      <![CDATA[function ISSUE_DATEFormula return Date is
V_DATE DATE;
begin
  SELECT MAX(ENTRY_DATE) INTO V_DATE
  FROM VAT_FORMULATION
  WHERE VAT_FORMULA_SLNO=:p_sl_no;
  RETURN V_DATE;
end;]]>
      </textSource>
    </function>
    <function name="cf_totalformula" returnType="number">
      <textSource>
      <![CDATA[function CF_TOTALFormula return Number is
V_NUM NUMBER;
begin
 V_NUM:=:SumEXP_PRICEPerReport+:CS_7;
 RETURN V_NUM; 
end;]]>
      </textSource>
    </function>
  </programUnits>
  <reportPrivate defaultReportType="tabBrkLeft" versionFlags2="0"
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
