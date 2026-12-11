<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %> 
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<%@ page contentType="text/html;charset=ISO-8859-1" %>
<!--
<rw:report id="report"> 
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="vat_statement" DTDVersion="9.0.2.0.10">
  <xmlSettings xmlTag="VAT_STATEMENT" xmlPrologType="text">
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
     label="P Unit" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_FROM_DATE" datatype="date" width="40"
     label="P From Date" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_TO_DATE" datatype="date" width="40"
     label="P To Date" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="G_COMPANY_ID" datatype="number" defaultWidth="0"
     defaultHeight="0"/>
    <dataSource name="Q_1">
      <select>
      <![CDATA[SELECT INV_DATE,
         INV_NO,
         DIST_ID,
         DIST_NAME,
         ADDRESS,
         VAT_REG_NO,
         SUM (EX_VAT) EX_VAT,
         SUM (sd) SD,
         SUM (VAT) VAT,
         SUM (QTY) QTY
    FROM (SELECT A.INV_DATE,
                 A.INV_NO,
                 C.DIST_ID,
                 C.DIST_NAME,
                 C.BRAND_NAME_OTHERS ADDRESS,
                 C.BRAND_NAME_W VAT_REG_NO,
                 B.TOT_AMOUNT_T EX_VAT,
                 B.TOT_VAT_PRICE VAT,
                 B.SD sd,
                 NVL (B.INV_QTY, 0) + NVL (B.DISCOUNT_QTY, 0) QTY
            FROM INVOICE_M A, INVOICE_D B, DISTRIBUTOR C
           WHERE     A.ID = B.INV_ID
                 AND A.DIST_ID = C.DIST_ID
                 AND A.COMPANY_ID = :G_COMPANY_ID
                 AND A.UNIT = B.UNIT
                 AND A.INV_DATE BETWEEN :P_FROM_DATE AND :P_TO_DATE
                 AND A.UNIT = :P_UNIT)
GROUP BY INV_DATE,
         INV_NO,
         DIST_ID,
         DIST_NAME,
         ADDRESS,
         VAT_REG_NO
ORDER BY INV_DATE, INV_NO]]>
      </select>
      <displayInfo x="1.65002" y="0.94788" width="0.69995" height="0.19995"/>
      <group name="G_INV_DATE">
        <displayInfo x="1.34070" y="1.50159" width="1.31873" height="2.48145"
        />
        <dataItem name="VAT_REG_NO" datatype="vchar2" columnOrder="30"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Vat Reg No">
          <dataDescriptor expression="VAT_REG_NO"
           descriptiveExpression="VAT_REG_NO" order="6" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="SD" oracleDatatype="number" columnOrder="28"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Sum Sd">
          <xmlSettings xmlTag="SUM_SD_"/>
          <dataDescriptor expression="SUM ( sd )" descriptiveExpression="SD"
           order="8" oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="QTY" oracleDatatype="number" columnOrder="26"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Qty">
          <dataDescriptor expression="SUM ( QTY )" descriptiveExpression="QTY"
           order="10" oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <summary name="CS_sl_no" source="INV_NO1" function="count" width="20"
         precision="10" reset="report" compute="report" defaultWidth="120000"
         defaultHeight="10000" columnFlags="8" defaultLabel="Cs Sl No">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <dataItem name="INV_DATE" datatype="date" oracleDatatype="date"
         columnOrder="11" width="9" defaultWidth="90000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Inv Date">
          <dataDescriptor expression="INV_DATE"
           descriptiveExpression="INV_DATE" order="1" oracleDatatype="date"
           width="9"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="INV_NO1" datatype="vchar2" columnOrder="12" width="20"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Inv No">
          <xmlSettings xmlTag="INV_NO"/>
          <dataDescriptor expression="INV_NO" descriptiveExpression="INV_NO"
           order="2" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DIST_ID1" oracleDatatype="number" columnOrder="13"
         width="22" defaultWidth="70000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Dist Id">
          <xmlSettings xmlTag="DIST_ID"/>
          <dataDescriptor expression="DIST_ID" descriptiveExpression="DIST_ID"
           order="3" oracleDatatype="number" width="22" precision="10"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DIST_NAME1" datatype="vchar2" columnOrder="14"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Dist Name">
          <xmlSettings xmlTag="DIST_NAME"/>
          <dataDescriptor expression="DIST_NAME"
           descriptiveExpression="DIST_NAME" order="4" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="ADDRESS1" datatype="vchar2" columnOrder="15"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Address">
          <xmlSettings xmlTag="ADDRESS"/>
          <dataDescriptor expression="ADDRESS" descriptiveExpression="ADDRESS"
           order="5" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="EX_VAT" oracleDatatype="number" columnOrder="16"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Ex Vat">
          <dataDescriptor expression="SUM ( EX_VAT )"
           descriptiveExpression="EX_VAT" order="7" oracleDatatype="number"
           width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="VAT" oracleDatatype="number" columnOrder="17"
         width="22" defaultWidth="90000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Sum Nvl B Tot Vat Price 0">
          <xmlSettings xmlTag="SUM_NVL_B_TOT_VAT_PRICE_0"/>
          <dataDescriptor expression="SUM ( VAT )" descriptiveExpression="VAT"
           order="9" oracleDatatype="number" width="22" precision="38"/>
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
      <displayInfo x="3.54163" y="0.78125" width="1.69800" height="0.28125"/>
    </formula>
    <formula name="CF_address" source="cf_addressformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.54163" y="1.17712" width="1.48962" height="0.26038"/>
    </formula>
    <formula name="CF_brand" source="cf_brandformula" datatype="character"
     width="80" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.51038" y="1.60413" width="1.46875" height="0.27087"/>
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
    <summary name="CS_1" source="SD" function="sum" width="20" precision="18"
     reset="report" compute="report" defaultWidth="0" defaultHeight="0"
     columnFlags="8">
      <displayInfo x="3.14587" y="0.29163" width="0.79993" height="0.19995"/>
    </summary>
    <summary name="CS_SD" source="SD" function="sum" width="20" precision="18"
     scale="2" reset="report" compute="report" defaultWidth="0"
     defaultHeight="0" columnFlags="8">
      <displayInfo x="4.50000" y="0.31250" width="0.79993" height="0.19995"/>
    </summary>
  </data>
  <layout>
  <section name="main">
    <body width="8.18750" height="9.43750">
      <location x="0.18750"/>
      <frame name="M_G_INV_DATE_GRPFR">
        <geometryInfo x="0.00000" y="0.00000" width="8.18750" height="0.75000"
        />
        <generalLayout verticalElasticity="variable"/>
        <visualSettings linePattern="solid"/>
        <repeatingFrame name="R_G_INV_DATE" source="G_INV_DATE"
         printDirection="down" minWidowRecords="1" columnMode="no">
          <geometryInfo x="0.00000" y="0.37500" width="8.18750"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
          <visualSettings linePattern="solid"/>
          <field name="F_INV_DATE" source="INV_DATE" minWidowLines="1"
           spacing="0" alignment="center">
            <font face="Arial" size="7"/>
            <geometryInfo x="0.37500" y="0.37500" width="0.68750"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_INV_NO" source="INV_NO1" minWidowLines="1"
           spacing="0" alignment="center">
            <font face="Arial" size="7"/>
            <geometryInfo x="1.06250" y="0.37500" width="1.31250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_DIST_NAME" source="DIST_NAME1" minWidowLines="1"
           spacing="0" alignment="start">
            <font face="Arial" size="7"/>
            <geometryInfo x="2.43750" y="0.37500" width="1.43750"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_ADDRESS" source="VAT_REG_NO" minWidowLines="1"
           spacing="0" alignment="center">
            <font face="Arial" size="7"/>
            <geometryInfo x="3.87500" y="0.37500" width="0.87500"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_EX_VAT" source="EX_VAT" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Arial" size="7"/>
            <geometryInfo x="5.56250" y="0.37500" width="0.81250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_VAT" source="VAT" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Arial" size="7"/>
            <geometryInfo x="7.18750" y="0.37500" width="0.93750"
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
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Arial" size="7"/>
            <geometryInfo x="4.75000" y="0.37500" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_9" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="0.37500" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.37500" y="0.37500"/>
              <point x="0.37500" y="0.56250"/>
            </points>
          </line>
          <line name="B_10" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="1.06250" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="1.06250" y="0.37500"/>
              <point x="1.06250" y="0.56250"/>
            </points>
          </line>
          <line name="B_12" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="2.37500" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="2.37500" y="0.37500"/>
              <point x="2.37500" y="0.56250"/>
            </points>
          </line>
          <line name="B_13" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="3.87500" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="3.87500" y="0.37500"/>
              <point x="3.87500" y="0.56250"/>
            </points>
          </line>
          <line name="B_14" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="5.56250" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="5.56250" y="0.37500"/>
              <point x="5.56250" y="0.56250"/>
            </points>
          </line>
          <line name="B_15" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="6.43750" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="6.43750" y="0.37500"/>
              <point x="6.43750" y="0.56250"/>
            </points>
          </line>
          <line name="B_5" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="7.18750" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="7.18750" y="0.37500"/>
              <point x="7.18750" y="0.56250"/>
            </points>
          </line>
          <field name="F_VAT1" source="SD" minWidowLines="1"
           formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
            <font face="Arial" size="7"/>
            <geometryInfo x="6.43750" y="0.37500" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_11" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="7.18750" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="7.18750" y="0.37500"/>
              <point x="7.18750" y="0.56250"/>
            </points>
          </line>
          <line name="B_18" arrow="none" stretchWithFrame="R_G_INV_DATE">
            <geometryInfo x="4.75000" y="0.37500" width="0.00000"
             height="0.18750"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.75000" y="0.37500"/>
              <point x="4.75000" y="0.56250"/>
            </points>
          </line>
        </repeatingFrame>
        <frame name="M_G_INV_DATE_FTR">
          <geometryInfo x="0.00000" y="0.56250" width="8.18750"
           height="0.18750"/>
          <advancedLayout printObjectOnPage="lastPage"
           basePrintingOn="anchoringObject"/>
          <visualSettings linePattern="solid"/>
          <field name="F_SumEX_VATPerReport" source="SumEX_VATPerReport"
           minWidowLines="1" formatMask="NNNNNNNNNNN0D00" spacing="0"
           alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="5.56250" y="0.56250" width="0.81250"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <field name="F_SumVATPerReport" source="SumVATPerReport"
           minWidowLines="1" formatMask="NNNNNNNNNNN0D00" spacing="0"
           alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="7.18750" y="0.56250" width="0.93750"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <text name="B_Total" minWidowLines="1">
            <textSettings justify="end" spacing="0"/>
            <geometryInfo x="3.87500" y="0.56250" width="0.56250"
             height="0.18750"/>
            <textSegment>
              <font face="Tahoma" size="7"/>
              <string>
              <![CDATA[Total:]]>
              </string>
            </textSegment>
          </text>
          <field name="F_SumEX_VATPerReport1" source="SUM_QTY_PER_RPT"
           minWidowLines="1" formatMask="NNNNNNNNNNN0D00" spacing="0"
           alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="4.75000" y="0.56250" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_6" arrow="none">
            <geometryInfo x="5.56250" y="0.56250" width="0.00000"
             height="0.18750"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="anchoringObject"/>
            <visualSettings linePattern="transparent"
             lineBackgroundColor="black"/>
            <points>
              <point x="5.56250" y="0.56250"/>
              <point x="5.56250" y="0.75000"/>
            </points>
          </line>
          <line name="B_8" arrow="none">
            <geometryInfo x="4.75000" y="0.56250" width="0.00000"
             height="0.18750"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="anchoringObject"/>
            <visualSettings linePattern="transparent"
             lineBackgroundColor="black"/>
            <points>
              <point x="4.75000" y="0.75000"/>
              <point x="4.75000" y="0.56250"/>
            </points>
          </line>
          <line name="B_16" arrow="none">
            <geometryInfo x="6.43750" y="0.56250" width="0.00000"
             height="0.18750"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="anchoringObject"/>
            <visualSettings linePattern="transparent"
             lineBackgroundColor="black"/>
            <points>
              <point x="6.43750" y="0.75000"/>
              <point x="6.43750" y="0.56250"/>
            </points>
          </line>
          <field name="F_SumVATPerReport1" source="CS_SD" minWidowLines="1"
           formatMask="NNNNNNNNNNN0D00" spacing="0" alignment="end">
            <font face="Tahoma" size="7"/>
            <geometryInfo x="6.43750" y="0.56250" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
          </field>
          <line name="B_17" arrow="none">
            <geometryInfo x="7.18750" y="0.56250" width="0.00000"
             height="0.18750"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="anchoringObject"/>
            <visualSettings linePattern="transparent"
             lineBackgroundColor="black"/>
            <points>
              <point x="7.18750" y="0.75000"/>
              <point x="7.18750" y="0.56250"/>
            </points>
          </line>
        </frame>
        <frame name="M_G_INV_DATE_HDR">
          <geometryInfo x="0.00000" y="0.00000" width="8.18262"
           height="0.37500"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="anchoringObject"/>
          <visualSettings linePattern="solid"/>
          <text name="B_INV_DATE" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.37500" y="0.00000" width="0.68750"
             height="0.37500"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Inv Date]]>
              </string>
            </textSegment>
          </text>
          <text name="B_INV_NO" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="1.06250" y="0.00000" width="1.31250"
             height="0.37500"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Invoice
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[ No]]>
              </string>
            </textSegment>
          </text>
          <text name="B_DIST_NAME" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="2.37500" y="0.00000" width="1.50000"
             height="0.37500"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Party Name]]>
              </string>
            </textSegment>
          </text>
          <text name="B_ADDRESS" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="3.87500" y="0.00000" width="0.87500"
             height="0.37500"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[BIN]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="5.56250" y="0.00000" width="0.87500"
             height="0.37500"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Sales 
]]>
              </string>
            </textSegment>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Value]]>
              </string>
            </textSegment>
          </text>
          <text name="B_VAT" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.37500" y="0.00000" width="0.76550"
             height="0.37500"/>
            <textSegment>
              <font face="Tahoma" size="9" bold="yes"/>
              <string>
              <![CDATA[VAT]]>
              </string>
            </textSegment>
          </text>
          <text name="B_INV_DATE1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.00000" y="0.00000" width="0.37500"
             height="0.37500"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Sl No.]]>
              </string>
            </textSegment>
          </text>
          <text name="B_EX_VAT1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="4.75000" y="0.00000" width="0.81250"
             height="0.37500"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="8" bold="yes"/>
              <string>
              <![CDATA[Quantity]]>
              </string>
            </textSegment>
          </text>
          <text name="B_VAT1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.43750" y="0.00000" width="0.76550"
             height="0.37500"/>
            <visualSettings linePattern="solid"/>
            <textSegment>
              <font face="Tahoma" size="9" bold="yes"/>
              <string>
              <![CDATA[SD]]>
              </string>
            </textSegment>
          </text>
        </frame>
      </frame>
    </body>
    <margin>
      <text name="B_PAGENUM1" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="7.27026" y="10.56250" width="0.94470"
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
        <geometryInfo x="0.31250" y="10.57434" width="0.74780"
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
        <geometryInfo x="1.08203" y="10.57605" width="1.60547"
         height="0.14551"/>
      </field>
      <text name="B_3" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="5.12500" y="0.18750" width="3.12500" height="0.31250"
        />
        <textSegment>
          <font face="Tahoma" size="12" bold="yes"/>
          <string>
          <![CDATA[Sales Statement (All Customer)]]>
          </string>
        </textSegment>
      </text>
      <text name="B_2" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="6.77026" y="0.51355" width="0.75000" height="0.13538"
        />
        <textSegment>
          <font face="Tahoma" size="10"/>
          <string>
          <![CDATA[From Date :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_From_Date1" source="P_FROM_DATE" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="7.58276" y="0.51355" width="0.72974" height="0.18750"
        />
      </field>
      <text name="B_1" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="6.95776" y="0.70105" width="0.56250" height="0.13538"
        />
        <textSegment>
          <font face="Tahoma" size="10"/>
          <string>
          <![CDATA[To Date :]]>
          </string>
        </textSegment>
      </text>
      <field name="F_To_Date1" source="P_TO_DATE" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="7.58276" y="0.70105" width="0.72974" height="0.18750"
        />
      </field>
      <field name="F_depot_name1" source="CF_address" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Tahoma" size="8"/>
        <geometryInfo x="0.20154" y="0.33301" width="5.23596" height="0.17773"
        />
        <visualSettings lineForegroundColor="green"/>
      </field>
      <field name="F_CompanyName1" source="CF_company_name" minWidowLines="1"
       spacing="0" alignment="start">
        <font face="Arial" size="12" bold="yes"/>
        <geometryInfo x="0.18750" y="0.12500" width="3.87500" height="0.18750"
        />
        <visualSettings lineBackgroundColor="black"/>
      </field>
      <field name="F_brand1" source="CF_brand" minWidowLines="1"
       spacing="single" alignment="start">
        <font face="Tahoma" size="8"/>
        <geometryInfo x="0.87500" y="0.53125" width="1.56250" height="0.21875"
        />
      </field>
      <text name="B_7" minWidowLines="1">
        <textSettings spacing="single"/>
        <geometryInfo x="0.18750" y="0.51074" width="0.68750" height="0.23926"
        />
        <textSegment>
          <font face="Tahoma" size="8"/>
          <string>
          <![CDATA[BIN Number:]]>
          </string>
        </textSegment>
      </text>
    </margin>
  </section>
  </layout>
  <parameterForm>
  <field name="PF_P_UNIT" source="P_UNIT" pageNumber="1" minWidowLines="1"
   spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="0.78430" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_P_FROM_DATE" source="P_FROM_DATE" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.11755" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_P_TO_DATE" source="P_TO_DATE" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.45081" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_COM_ID" source="G_COMPANY_ID" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.48962" y="1.83643" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <text name="PB_3" pageNumber="1" minWidowLines="1">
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
  <text name="PB_4" pageNumber="1" minWidowLines="1">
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
  <text name="PB_P_UNIT" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="0.82629" width="0.40601" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[P Unit]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_P_FROM_DATE" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="1.16992" width="0.77051" height="0.14929"/>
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
    <geometryInfo x="0.24316" y="1.50317" width="0.64551" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[P To Date]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.25366" y="1.95129" width="1.06921" height="0.14929"/>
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
v_address    varchar(200);
begin
  select ADDRESS into v_address
  from COMPANY
  WHERE COM_ID = :G_COMPANY_ID;
  return(v_address);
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
