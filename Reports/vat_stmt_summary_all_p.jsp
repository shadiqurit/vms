<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %> 
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<%@ page contentType="text/html;charset=ISO-8859-1" %>
<!--
<rw:report id="report"> 
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="vat_stmt_summary_all_p" DTDVersion="9.0.2.0.10">
  <xmlSettings xmlTag="VAT_STMT_SUMMARY_ALL_P" xmlPrologType="text">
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
    <userParameter name="P_UNIT" datatype="number" precision="10"
     initialValue="10" label="P Unit" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_FROM_DATE" datatype="date" width="40"
     label="P From Date" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_TO_DATE" datatype="date" width="40"
     label="P To Date" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="G_COMPANY_ID" datatype="number" width="30"
     defaultWidth="0" defaultHeight="0"/>
    <dataSource name="Q_1">
      <select>
      <![CDATA[SELECT PRODUCT_ID,
         PRODUCT_NAME,
         SUM (EX_VAT) EX_VAT,
         SUM (sd),
         SUM (VAT) VAT,
         SUM (QTY) QTY,
         SUM (NVL (EX_VAT, 0)) + SUM (NVL (sd, 0)) + SUM (NVL (VAT, 0)) TOTAL,
         RATEN
    FROM (SELECT A.INV_DATE,
                 A.NARRATION INV_NO,
                 C.DIST_ID,
                 C.DIST_NAME,
                 C.BRAND_NAME_OTHERS ADDRESS,
                 C.BRAND_NAME_W VAT_REG_NO,
                 D.PRODUCT_ID,
                 D.PRODUCT_NAME,
                 B.TOT_AMOUNT_T EX_VAT,
                 B.TOT_VAT_PRICE VAT,
                 B.SD sd,
                 NVL (B.INV_QTY, 0) + NVL (B.DISCOUNT_QTY, 0) QTY,
                 D.PRICE_GROUP_A RATEN
            FROM INVOICE_M A,
                 INVOICE_D B,
                 DISTRIBUTOR C,
                 PRODUCT_INFO D
           WHERE     A.ID = B.INV_ID
                 AND A.DIST_ID = C.DIST_ID
                 AND A.UNIT = B.UNIT
                 AND A.COMPANY_ID = :G_COMPANY_ID
                 AND B.PRODUCT_ID = D.PRODUCT_ID
                 AND A.INV_DATE BETWEEN :P_FROM_DATE AND :P_TO_DATE
                 AND A.UNIT = :P_UNIT)
GROUP BY PRODUCT_ID, PRODUCT_NAME, RATEN
ORDER BY TO_NUMBER (PRODUCT_ID) ASC]]>
      </select>
      <displayInfo x="1.65002" y="0.94788" width="0.70410" height="0.19995"/>
      <group name="G_INV_DATE">
        <displayInfo x="1.34070" y="1.50159" width="1.31873" height="3.33594"
        />
        <dataItem name="RATEN" oracleDatatype="number" columnOrder="31"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Raten">
          <dataDescriptor expression="RATEN" descriptiveExpression="RATEN"
           order="8" oracleDatatype="number" width="22" scale="9"
           precision="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PRODUCT_ID" datatype="vchar2" columnOrder="26"
         width="20" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Product Id">
          <dataDescriptor expression="PRODUCT_ID"
           descriptiveExpression="PRODUCT_ID" order="1" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="PRODUCT_NAME" datatype="vchar2" columnOrder="27"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Product Name">
          <dataDescriptor expression="PRODUCT_NAME"
           descriptiveExpression="PRODUCT_NAME" order="2" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="TOTAL" oracleDatatype="number" columnOrder="25"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Total">
          <dataDescriptor
           expression="SUM ( NVL ( EX_VAT , 0 ) ) + SUM ( NVL ( sd , 0 ) ) + SUM ( NVL ( VAT , 0 ) )"
           descriptiveExpression="TOTAL" order="7" oracleDatatype="number"
           width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="sum_sd_" oracleDatatype="number" columnOrder="23"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Sum Sd">
          <dataDescriptor expression="SUM ( sd )"
           descriptiveExpression="SUM(SD)" order="4" oracleDatatype="number"
           width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="QTY" oracleDatatype="number" columnOrder="21"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Qty">
          <dataDescriptor expression="SUM ( QTY )" descriptiveExpression="QTY"
           order="6" oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <summary name="CS_sl_no" source="PRODUCT_ID" function="count"
         width="20" precision="10" reset="report" compute="report"
         defaultWidth="120000" defaultHeight="10000" columnFlags="8"
         defaultLabel="Cs Sl No">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <dataItem name="EX_VAT" oracleDatatype="number" columnOrder="11"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Ex Vat">
          <dataDescriptor expression="SUM ( EX_VAT )"
           descriptiveExpression="EX_VAT" order="3" oracleDatatype="number"
           width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="VAT" oracleDatatype="number" columnOrder="12"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Sum Nvl B Tot Vat Price 0">
          <xmlSettings xmlTag="SUM_NVL_B_TOT_VAT_PRICE_0"/>
          <dataDescriptor expression="SUM ( VAT )" descriptiveExpression="VAT"
           order="5" oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <summary name="SumEX_VATPerReport" source="EX_VAT" function="sum"
     width="22" precision="38" reset="report" compute="report"
     defaultWidth="90000" defaultHeight="10000" columnFlags="552"
     defaultLabel="Total:">
      <displayInfo x="0.00000" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="SumVATPerReport" source="VAT" function="sum" width="22"
     precision="38" reset="report" compute="report" defaultWidth="90000"
     defaultHeight="10000" columnFlags="552" defaultLabel="Total:">
      <displayInfo x="0.79993" y="0.00000" width="0.79993" height="0.19995"/>
    </summary>
    <formula name="CF_company_name" source="cf_company_nameformula"
     datatype="character" width="80" precision="10" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="5.81238" y="0.76038" width="1.69800" height="0.28125"/>
    </formula>
    <formula name="CF_address" source="cf_addressformula" datatype="character"
     width="100" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.81238" y="1.15625" width="1.48962" height="0.26038"/>
    </formula>
    <formula name="CF_brand" source="cf_brandformula" datatype="character"
     width="80" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.78113" y="1.58325" width="1.46875" height="0.27087"/>
    </formula>
    <formula name="UNIT_NAME" source="unit_nameformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.81250" y="1.97913" width="0.79993" height="0.19995"/>
    </formula>
    <summary name="SUM_QTY_PER_RPT" source="QTY" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="1.80212" y="0.10413" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_1" source="sum_sd_" function="sum" width="20"
     precision="18" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="2.98962" y="0.67712" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_TTL_TTL" source="TOTAL" function="sum" width="20"
     precision="10" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="0.35413" y="0.75000" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_2" source="sum_sd_" function="sum" width="20"
     precision="18" scale="2" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="3.68750" y="2.97913" width="0.79993" height="0.19995"/>
    </summary>
  </data>
  <layout>
  <section name="main">
    <body width="8.37500" height="9.56250">
      <location x="0.06250"/>
      <frame name="M_G_INV_DATE_GRPFR">
        <geometryInfo x="0.00000" y="0.00000" width="8.37500" height="0.75000"
        />
        <generalLayout verticalElasticity="variable"/>
        <visualSettings linePattern="solid"/>
        <repeatingFrame name="R_G_INV_DATE" source="G_INV_DATE"
         printDirection="down" minWidowRecords="1" columnMode="no">
          <geometryInfo x="0.00000" y="0.37500" width="8.37500"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
          <visualSettings linePattern="solid"/>
          <field name="F_total" source="TOTAL" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Arial" size="7"/>
            <geometryInfo x="7.56250" y="0.37500" width="0.72729"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_PRODUCT_NAME" source="PRODUCT_NAME" minWidowLines="1"
           spacing="0" alignment="start">
            <font face="Arial" size="7"/>
            <geometryInfo x="1.18750" y="0.37500" width="2.31250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_EX_VAT" source="EX_VAT" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Arial" size="7"/>
            <geometryInfo x="5.00000" y="0.37500" width="0.91663"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_VAT" source="VAT" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Arial" size="7"/>
            <geometryInfo x="6.68750" y="0.37500" width="0.79541"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_sl_no" source="CS_sl_no" minWidowLines="1"
           spacing="0" alignment="center">
            <font face="Arial" size="7"/>
            <geometryInfo x="0.00000" y="0.37500" width="0.37500"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_EX_VAT1" source="QTY" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="center">
            <font face="Arial" size="7"/>
            <geometryInfo x="3.50000" y="0.37500" width="1.00000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_14" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="0.37500" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.37500" y="0.37500"/>
              <point x="0.37500" y="0.56250"/>
            </points>
          </line>
          <line name="B_15" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="5.00000" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="5.00000" y="0.37500"/>
              <point x="5.00000" y="0.56250"/>
            </points>
          </line>
          <line name="B_16" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="7.56250" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="7.56250" y="0.37500"/>
              <point x="7.56250" y="0.56250"/>
            </points>
          </line>
          <line name="B_6" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="6.00000" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.00000" y="0.37500"/>
              <point x="6.00000" y="0.56250"/>
            </points>
          </line>
          <line name="B_20" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="8.37500" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="8.37500" y="0.37500"/>
              <point x="8.37500" y="0.56250"/>
            </points>
          </line>
          <field name="F_product_ID" source="PRODUCT_ID" minWidowLines="1"
           spacing="0" alignment="center">
            <font face="Arial" size="7"/>
            <geometryInfo x="0.37500" y="0.37500" width="0.81250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_8" arrow="none">
            <geometryInfo x="0.37500" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.37500" y="0.37500"/>
              <point x="0.37500" y="0.56250"/>
            </points>
          </line>
          <line name="B_21" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="4.50000" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.50000" y="0.37500"/>
              <point x="4.50000" y="0.56250"/>
            </points>
          </line>
          <field name="F_EX_VAT2" source="RATEN" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="center">
            <font face="Arial" size="7"/>
            <geometryInfo x="4.50000" y="0.37500" width="0.50000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_EX_VAT3" source="sum_sd_" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Arial" size="7"/>
            <geometryInfo x="6.00000" y="0.37500" width="0.68750"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_19" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="6.68750" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.68750" y="0.37500"/>
              <point x="6.68750" y="0.56250"/>
            </points>
          </line>
        </repeatingFrame>
        <frame name="M_G_INV_DATE_FTR">
          <geometryInfo x="0.12500" y="0.56250" width="8.25000"
           height="0.18750"/>
          <advancedLayout printObjectOnPage="lastPage"
           basePrintingOn="anchoringObject"/>
          <field name="F_SumEX_VATPerReport" source="SumEX_VATPerReport"
           minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D00" spacing="0"
           alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="5.00000" y="0.56250" width="0.91663"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_SumVATPerReport" source="SumVATPerReport"
           minWidowLines="1" formatMask="NNNGNNNGNNNGNN0D00" spacing="0"
           alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="6.68750" y="0.56250" width="0.79541"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <text name="B_Total" minWidowLines="1">
            <textSettings justify="end" spacing="0"/>
            <geometryInfo x="2.50000" y="0.56250" width="0.56250"
             height="0.18750"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Total:]]>
              </string>
            </textSegment>
          </text>
          <field name="F_SumEX_VATPerReport1" source="SUM_QTY_PER_RPT"
           minWidowLines="1" formatMask="NNNGNNNGNNNGNN0" spacing="0"
           alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="3.50000" y="0.56250" width="1.00000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_11" arrow="none">
            <geometryInfo x="3.50000" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="3.50000" y="0.56250"/>
              <point x="3.50000" y="0.75000"/>
            </points>
          </line>
          <line name="B_12" arrow="none">
            <geometryInfo x="5.00000" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="5.00000" y="0.56250"/>
              <point x="5.00000" y="0.75000"/>
            </points>
          </line>
          <field name="F_TTL_TTL" source="CS_TTL_TTL" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="7.56250" y="0.56250" width="0.81250"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
          </field>
          <line name="B_9" arrow="none">
            <geometryInfo x="4.50000" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.50000" y="0.56250"/>
              <point x="4.50000" y="0.75000"/>
            </points>
          </line>
          <line name="B_13" arrow="none">
            <geometryInfo x="6.00000" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.00000" y="0.56250"/>
              <point x="6.00000" y="0.75000"/>
            </points>
          </line>
          <line name="B_17" arrow="none">
            <geometryInfo x="7.56250" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="7.56250" y="0.56250"/>
              <point x="7.56250" y="0.75000"/>
            </points>
          </line>
          <field name="F_SumEX_VATPerReport2" source="CS_2" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="6.00000" y="0.56250" width="0.66663"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_18" arrow="none">
            <geometryInfo x="6.68750" y="0.56250" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.68750" y="0.56250"/>
              <point x="6.68750" y="0.75000"/>
            </points>
          </line>
        </frame>
        <frame name="M_G_INV_DATE_HDR">
          <geometryInfo x="0.00000" y="0.00000" width="8.37500"
           height="0.37500"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="anchoringObject"/>
          <visualSettings linePattern="solid"/>
          <text name="B_INV_NO" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.56250" y="0.00000" width="0.81250"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Total]]>
              </string>
            </textSegment>
          </text>
          <text name="B_DIST_NAME" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="1.18750" y="0.00000" width="2.31250"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Product
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Name]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="5.00000" y="0.00000" width="1.00000"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Amount]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="3.50000" y="0.00000" width="1.00000"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Quantity]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT3" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.68750" y="0.00000" width="0.87500"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[VAT]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT5" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.00000" y="0.00000" width="0.37500"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[SL
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[No]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT6" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.37500" y="0.00000" width="0.81250"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Product
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[ID]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT4" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="4.50000" y="0.00000" width="0.50000"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Rate]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT2" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.00000" y="0.00000" width="0.68750"
             height="0.37500"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray8" linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[SD]]>
              </string>
            </textSegment>
          </text>
        </frame>
        <line name="B_5" arrow="none" stretchWithFrame="M_G_INV_DATE_GRPFR">
          <geometryInfo x="3.50000" y="0.37500" width="0.00000"
           height="0.35742"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="3.50000" y="0.37500"/>
            <point x="3.50000" y="0.73242"/>
          </points>
        </line>
        <line name="B_10" arrow="none" stretchWithFrame="M_G_INV_DATE_GRPFR">
          <geometryInfo x="1.18750" y="0.37500" width="0.00000"
           height="0.37500"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.18750" y="0.37500"/>
            <point x="1.18750" y="0.75000"/>
          </points>
        </line>
        <line name="B_22" arrow="none" stretchWithFrame="M_G_INV_DATE_GRPFR">
          <geometryInfo x="1.18750" y="0.37500" width="0.00000"
           height="0.37500"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.18750" y="0.37500"/>
            <point x="1.18750" y="0.75000"/>
          </points>
        </line>
      </frame>
    </body>
    <margin>
      <text name="B_PAGENUM1" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="7.08276" y="10.62500" width="0.94470"
         height="0.20105"/>
        <textSegment>
          <font face="Tahoma" size="8"/>
          <string>
          <![CDATA[Page &<PageNumber> of &<TotalPages>]]>
          </string>
        </textSegment>
      </text>
      <text name="B_4" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="10.63684" width="0.74780"
         height="0.16663"/>
        <textSegment>
          <font face="Tahoma" size="8"/>
          <string>
          <![CDATA[Printing Date :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_1" source="CurrentDate" minWidowLines="1"
       formatMask="DD/MM/YYYY  hh:mi:ss am" spacing="0" alignment="start">
        <font face="Tahoma" size="8"/>
        <geometryInfo x="1.20703" y="10.63855" width="1.60547"
         height="0.14551"/>
      </field>
      <text name="B_3" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="3.00000" y="0.75000" width="3.25000" height="0.25000"
        />
        <textSegment>
          <font face="Tahoma" size="11" bold="yes"/>
          <string>
          <![CDATA[Sales Statement Summary (All Product)]]>
          </string>
        </textSegment>
      </text>
      <text name="B_2" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="6.83276" y="0.57605" width="0.75000" height="0.13538"
        />
        <textSegment>
          <font face="Tahoma" size="8"/>
          <string>
          <![CDATA[From Date :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_From_Date1" source="P_FROM_DATE" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Tahoma" size="8"/>
        <geometryInfo x="7.58276" y="0.57605" width="0.72974" height="0.18750"
        />
      </field>
      <text name="B_1" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="6.95776" y="0.76355" width="0.56250" height="0.13538"
        />
        <textSegment>
          <font face="Tahoma" size="8"/>
          <string>
          <![CDATA[To Date :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_To_Date1" source="P_TO_DATE" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Tahoma" size="8"/>
        <geometryInfo x="7.56250" y="0.76355" width="0.77026" height="0.18750"
        />
      </field>
      <field name="F_depot_name1" source="CF_address" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Tahoma" size="8"/>
        <geometryInfo x="0.26086" y="0.52051" width="3.36414" height="0.17773"
        />
        <visualSettings lineForegroundColor="green"/>
      </field>
      <field name="F_CompanyName1" source="CF_company_name" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Arial" size="13" bold="yes"/>
        <geometryInfo x="0.25000" y="0.25000" width="3.00000" height="0.18750"
        />
        <visualSettings lineBackgroundColor="black"/>
      </field>
      <field name="F_brand1" source="CF_brand" minWidowLines="1"
       spacing="single" alignment="start">
        <font face="Tahoma" size="8"/>
        <geometryInfo x="0.93750" y="0.71875" width="1.56250" height="0.21875"
        />
      </field>
      <text name="B_7" minWidowLines="1">
        <textSettings spacing="single"/>
        <geometryInfo x="0.25000" y="0.69824" width="0.87500" height="0.23926"
        />
        <textSegment>
          <font face="Tahoma" size="8"/>
          <string>
          <![CDATA[BIN Number :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_CompanyName2" source="UNIT_NAME" minWidowLines="1"
       spacing="0" alignment="end">
        <font face="Arial" size="10" bold="yes"/>
        <geometryInfo x="4.12500" y="0.25000" width="4.18750" height="0.18750"
        />
        <visualSettings lineBackgroundColor="black"/>
      </field>
    </margin>
  </section>
  </layout>
  <parameterForm>
  <field name="PF_P_UNIT1" source="P_UNIT" pageNumber="1" minWidowLines="1"
   spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.20972" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_P_FROM_DATE1" source="P_FROM_DATE" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.54297" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_P_TO_DATE1" source="P_TO_DATE" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.87622" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_COMPANY" source="G_COMPANY_ID" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.51038" y="0.83643" width="2.00000" height="0.26428"/>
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
  <text name="PB_P_UNIT1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="1.25171" width="0.40601" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[P Unit]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_P_FROM_DATE1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="1.58496" width="0.77051" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[P From Date]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_P_TO_DATE1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="1.91821" width="0.64551" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[P To Date]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_3" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.23303" y="0.88696" width="0.67334" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[COM ID]]>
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
v_address    varchar(100);
begin
  select ADDRESS into v_address
  from COMPANY
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_address)
  ;
Exception
	when no_data_found then
	null;
end;]]>
      </textSource>
    </function>
    <function name="cf_brandformula" returnType="character">
      <textSource>
      <![CDATA[function CF_brandFormula return Char is
   v_brand    varchar(30);
begin
  select VAT_REG_NOS into v_brand
  from COMPANY
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_brand);
Exception
	when no_data_found then
	null;
end;]]>
      </textSource>
    </function>
    <function name="unit_nameformula" returnType="character">
      <textSource>
      <![CDATA[function UNIT_NAMEFormula return Char is
V_UNIT_NAME VARCHAR2(200);
begin
  SELECT PROJECT_NAME INTO V_UNIT_NAME
  FROM CM_PROJECT
  WHERE PROJECT_ID=:P_UNIT
  AND COMPANY_ID = :G_COMPANY_ID;
  RETURN  V_UNIT_NAME;
EXCEPTION
	WHEN NO_DATA_FOUND THEN 
	RETURN 'All Units';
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
