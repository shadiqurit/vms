<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %> 
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<%@ page contentType="text/html;charset=ISO-8859-1" %>
<!--
<rw:report id="report"> 
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="MUSHAK_91" DTDVersion="9.0.2.0.10">
  <xmlSettings xmlTag="MUSHAK_91" xmlPrologType="text">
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
    <userParameter name="P_date1" datatype="date" precision="10"
     inputMask="DD-MM-RR" label="P Date1" defaultWidth="0" defaultHeight="0">
      <listOfValues restrictToList="no">
        <selectStatement hideFirstColumn="no">
        <![CDATA[select sysdate from dual]]>
        </selectStatement>
      </listOfValues>
    </userParameter>
    <userParameter name="P_date2" datatype="date" precision="10"
     inputMask="DD-MM-RR" label="P Date2" defaultWidth="0" defaultHeight="0">
      <listOfValues restrictToList="no">
        <selectStatement hideFirstColumn="no">
        <![CDATA[select sysdate from dual]]>
        </selectStatement>
      </listOfValues>
    </userParameter>
    <userParameter name="G_COMPANY_ID" datatype="number" width="10"
     defaultWidth="0" defaultHeight="0"/>
    <dataSource name="Q_1">
      <select>
      <![CDATA[SELECT ALL COMPANY.COMPANY_NAME, COMPANY.ADDRESS, COMPANY.VAT_REG_NOS
FROM COMPANY 
where com_id = :g_company_id]]>
      </select>
      <displayInfo x="0.83337" y="0.09375" width="0.69995" height="0.19995"/>
      <group name="G_COMPANY_NAME">
        <displayInfo x="0.40564" y="0.89783" width="1.55676" height="1.11426"
        />
        <dataItem name="COMPANY_NAME" datatype="vchar2" columnOrder="46"
         width="60" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Company Name">
          <dataDescriptor expression="COMPANY.COMPANY_NAME"
           descriptiveExpression="COMPANY_NAME" order="1" width="60"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="ADDRESS" datatype="vchar2" columnOrder="47"
         width="100" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Address">
          <dataDescriptor expression="COMPANY.ADDRESS"
           descriptiveExpression="ADDRESS" order="2" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="VAT_REG_NOS" datatype="vchar2" columnOrder="48"
         width="25" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Vat Reg Nos">
          <dataDescriptor expression="COMPANY.VAT_REG_NOS"
           descriptiveExpression="VAT_REG_NOS" order="3" width="25"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <formula name="V1" source="v1formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V1" breakOrder="none">
      <displayInfo x="8.56262" y="1.02087" width="1.34375" height="0.19995"/>
    </formula>
    <formula name="V7" source="v7formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V7" valueIfNull="0" breakOrder="none">
      <displayInfo x="10.44788" y="1.02075" width="0.97925" height="0.19995"/>
    </formula>
    <formula name="V2" source="v2formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V2" breakOrder="none">
      <displayInfo x="8.59375" y="1.38538" width="1.30212" height="0.22925"/>
    </formula>
    <formula name="V3" source="v3formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V3" breakOrder="none">
      <displayInfo x="8.63538" y="1.75000" width="1.25000" height="0.19995"/>
    </formula>
    <formula name="V4" source="v4formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V4" breakOrder="none">
      <displayInfo x="8.65625" y="2.07288" width="1.26038" height="0.19995"/>
    </formula>
    <formula name="V5" source="v5formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V5" breakOrder="none">
      <displayInfo x="8.71875" y="2.93750" width="1.25000" height="0.19995"/>
    </formula>
    <formula name="V8" source="v8formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V8" valueIfNull="0" breakOrder="none">
      <displayInfo x="10.55212" y="1.38538" width="0.91663" height="0.19995"/>
    </formula>
    <formula name="V9" source="v9formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V9" valueIfNull="0" breakOrder="none">
      <displayInfo x="10.64587" y="1.70837" width="0.87280" height="0.19995"/>
    </formula>
    <formula name="V10" source="v10formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V10" valueIfNull="0" breakOrder="none">
      <displayInfo x="10.63538" y="2.18750" width="0.96875" height="0.19995"/>
    </formula>
    <formula name="V11" source="v11formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V11" valueIfNull="0" breakOrder="none">
      <displayInfo x="10.69800" y="3.15637" width="0.90405" height="0.19995"/>
    </formula>
    <formula name="V4A" source="v4aformula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V4a" breakOrder="none">
      <displayInfo x="8.71875" y="2.37488" width="1.16675" height="0.19995"/>
    </formula>
    <formula name="V4B" source="v4bformula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V4b" breakOrder="none">
      <displayInfo x="8.75000" y="2.68750" width="1.15625" height="0.19995"/>
    </formula>
    <formula name="V5A" source="v5aformula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V5a" breakOrder="none">
      <displayInfo x="8.81201" y="3.26038" width="1.12549" height="0.19995"/>
    </formula>
    <formula name="V9A" source="v9aformula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V9a" valueIfNull="0" breakOrder="none">
      <displayInfo x="11.90625" y="1.72913" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V9B" source="v9bformula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V9b" breakOrder="none">
      <displayInfo x="12.90637" y="1.71875" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V6" source="v6formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V6" breakOrder="none">
      <displayInfo x="8.87500" y="3.89575" width="1.05212" height="0.19995"/>
    </formula>
    <formula name="V10A" source="v10aformula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V10a" valueIfNull="0" breakOrder="none">
      <displayInfo x="11.80212" y="2.17712" width="0.92700" height="0.19995"/>
    </formula>
    <formula name="V10B" source="v10bformula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V10b" breakOrder="none">
      <displayInfo x="12.86450" y="2.19788" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V11A" source="v11aformula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V11a" valueIfNull="0" breakOrder="none">
      <displayInfo x="11.76050" y="3.15637" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V11B" source="v11bformula" datatype="number" width="20"
     precision="10" defaultWidth="120000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V11b" breakOrder="none">
      <displayInfo x="12.69788" y="3.16675" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V12" source="v12formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V12" valueIfNull="0" breakOrder="none">
      <displayInfo x="10.80212" y="3.90625" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V13" source="v13formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V13" valueIfNull="0" breakOrder="none">
      <displayInfo x="6.82288" y="1.07288" width="0.96875" height="0.22925"/>
    </formula>
    <formula name="V14" source="v14formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V14" valueIfNull="0" breakOrder="none">
      <displayInfo x="6.85413" y="1.43750" width="0.92493" height="0.19995"/>
    </formula>
    <formula name="V15" source="v15formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V15" valueIfNull="0" breakOrder="none">
      <displayInfo x="6.85413" y="1.81250" width="1.00000" height="0.19995"/>
    </formula>
    <formula name="V16" source="v16formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V16" valueIfNull="0" breakOrder="none">
      <displayInfo x="6.98962" y="2.22913" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V17" source="v17formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V17" valueIfNull="0" breakOrder="none">
      <displayInfo x="6.97913" y="2.54163" width="0.84167" height="0.19995"/>
    </formula>
    <formula name="V18" source="v18formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V18" valueIfNull="0" breakOrder="none">
      <displayInfo x="5.63538" y="1.11462" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V19" source="v19formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V19" valueIfNull="0" breakOrder="none">
      <displayInfo x="5.66663" y="1.59375" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V20" source="v20formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V20" valueIfNull="0" breakOrder="none">
      <displayInfo x="5.66663" y="1.94788" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V33" source="v21formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V21" valueIfNull="0" breakOrder="none">
      <displayInfo x="5.75000" y="2.28125" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V22" source="v22formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V22" valueIfNull="0" breakOrder="none">
      <displayInfo x="5.73962" y="2.62500" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V23" source="v23formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V23" breakOrder="none">
      <displayInfo x="3.84375" y="1.17725" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V24" source="v24formula" datatype="number" width="22"
     precision="20" defaultWidth="90000" defaultHeight="10000"
     columnFlags="48" defaultLabel="V24" valueIfNull="0" breakOrder="none">
      <displayInfo x="3.84326" y="1.56250" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V25" source="v25formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="3.87500" y="1.98962" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V26" source="v26formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="3.90625" y="2.34375" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V27" source="v27formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="3.94800" y="2.71875" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V28" source="v28formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="4.02087" y="3.11462" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V29" source="v29formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="4.05212" y="3.45837" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V30" source="v30formula" datatype="number" width="20"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="4.09387" y="3.70837" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V5B" source="v5bformula" datatype="number" width="20"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="8.87500" y="3.48962" width="1.06250" height="0.20825"/>
    </formula>
    <formula name="V7NEW" source="v7newformula" datatype="number" width="20"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="9.22913" y="4.18750" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V7ANEW" source="v7anewformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="9.29163" y="4.42712" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V7BNEW" source="v7bnewformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="9.39587" y="4.69788" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V8NEW" source="v8newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="9.42712" y="4.97913" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V8ANEW" source="v8anewformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="9.70837" y="5.25000" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V8BNEW" source="v8bnewformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="10.10413" y="5.58337" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V6NEW" source="v6newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="8.38538" y="4.34375" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V6ANEW" source="v6anewformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="8.43750" y="4.61462" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V6BNEW" source="v6bnewformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="8.59375" y="4.94788" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V9NEW" source="v9newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="6.03125" y="4.44788" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V9ANEW" source="v9anewformula" datatype="number" width="20"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="6.20837" y="4.72913" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V9BNEW" source="v9bnewformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="6.52087" y="4.96875" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V10NEW" source="v10newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="1.18750" y="2.82288" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V11NEW" source="v11newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="1.32288" y="3.08337" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V12NEW" source="cf_1formula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="1.52087" y="3.48962" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V13NEW" source="v13newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="1.70837" y="3.77087" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V14NEW" source="v14newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="1.97913" y="4.03125" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V15NEW" source="v15newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="2.43750" y="4.30212" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V16NEW" source="v16newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="3.02087" y="4.59375" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V17NEW" source="v17newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="3.30212" y="4.91663" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V18NEW" source="v18newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="3.91663" y="5.19788" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V19NEW" source="v19newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="4.48962" y="5.50000" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V20NEW" source="v20newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="5.17712" y="5.77087" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V21NEW" source="v21newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="5.89587" y="6.08337" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V22NEW" source="v22newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="6.55212" y="6.31250" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V23NEW" source="v23newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="6.88538" y="6.56250" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V14ANEW" source="v14anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.01038" y="4.00000" width="0.90625" height="0.19995"/>
    </formula>
    <formula name="V15ANEW" source="v15anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.36462" y="4.28125" width="1.28125" height="0.23962"/>
    </formula>
    <formula name="V16ANEW" source="v16anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.91663" y="4.59375" width="1.08337" height="0.20837"/>
    </formula>
    <formula name="V17ANEW" source="v17anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="4.23962" y="4.91663" width="1.55200" height="0.19995"/>
    </formula>
    <formula name="V18ANEW" source="v18anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="4.92712" y="5.18750" width="1.40625" height="0.23962"/>
    </formula>
    <formula name="V19ANEW" source="v19anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.46875" y="5.50000" width="1.53125" height="0.20837"/>
    </formula>
    <formula name="V20ANEW" source="v20anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="6.11462" y="5.75000" width="1.54163" height="0.20837"/>
    </formula>
    <formula name="V21ANEW" source="v21anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="6.86462" y="6.06250" width="1.51038" height="0.21875"/>
    </formula>
    <formula name="V22ANEW" source="v22anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="7.42712" y="6.32288" width="1.10413" height="0.19995"/>
    </formula>
    <formula name="V23ANEW" source="v23anewformula" datatype="number"
     width="20" precision="18" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="7.91663" y="6.58337" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="v31" source="v31formula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="5.97913" y="2.88538" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V52" source="v52formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="0.68750" y="3.58337" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V53" source="v53formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="0.83337" y="3.96875" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V54" source="v54formula" datatype="number" width="20"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="1.29163" y="4.31250" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="v55" source="v55formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="1.08337" y="4.64587" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V56" source="v56formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="1.58337" y="4.91663" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V57" source="v57formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="2.29163" y="5.21875" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V58" source="v58formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="2.64587" y="5.46875" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V59" source="v59formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="0.92712" y="5.16663" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V60" source="v60formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="1.31250" y="5.52087" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V61" source="v61formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="2.27087" y="5.71875" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V36" source="v36formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="2.75000" y="1.20837" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V37" source="v37formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="2.82288" y="1.57288" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V38" source="v38formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="2.95837" y="1.90625" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="m_month" source="m_monthformula" datatype="character"
     width="20" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.97913" y="0.59375" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="y_year" source="y_yearformula" datatype="character"
     width="20" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.15625" y="0.65625" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V31_A" source="v31_aformula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="11.57288" y="4.56250" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V22_NI" source="v22_niformula" datatype="number" width="20"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="5.79163" y="6.32300" width="0.79993" height="0.20837"/>
    </formula>
    <formula name="REMARKS_27" source="remarksformula" datatype="character"
     width="300" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="7.16663" y="2.97913" width="1.11462" height="0.19995"/>
    </formula>
    <formula name="REMARKS_33" source="cf_remarks_33formula"
     datatype="character" width="302" precision="300" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="7.23962" y="3.28125" width="1.08325" height="0.19995"/>
    </formula>
    <formula name="V62" source="v62formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="0.09375" y="4.42700" width="0.84375" height="0.20837"/>
    </formula>
    <formula name="V63" source="v63formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="0.13538" y="4.75000" width="0.84375" height="0.19995"/>
    </formula>
    <formula name="V50" source="v50formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="4.98962" y="3.60413" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V51" source="v51formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" valueIfNull="00" breakOrder="none">
      <displayInfo x="5.04248" y="3.85425" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V49" source="v49formula" datatype="number" width="20"
     precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" valueIfNull="00" breakOrder="none">
      <displayInfo x="4.97974" y="3.37549" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V58NEW" source="v58newformula" datatype="number" width="20"
     precision="18" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="2.60413" y="2.43750" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V59NEW" source="v59newformula" datatype="number" width="20"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="2.83337" y="2.71875" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V_67NWE" source="v_67nweformula" datatype="number"
     width="20" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.05249" y="2.97913" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V_68NEW" source="v_68newformula" datatype="number"
     width="20" precision="18" scale="2" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.17725" y="3.23962" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_emp" source="cf_empformula" datatype="character"
     width="100" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="6.90625" y="0.07288" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_email" source="cf_emailformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="6.92712" y="0.38538" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_desig" source="cf_desigformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="6.98962" y="0.66663" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_phone" source="cf_phoneformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.81250" y="0.07288" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_nid" source="cf_nidformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="5.81250" y="0.33337" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_203" source="cf_203formula" datatype="number" width="20"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="2.42712" y="0.18750" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_204" source="cf_1formula0007" datatype="number"
     width="22" precision="20" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="3.57288" y="0.11462" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_205" source="cf_205formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="2.53125" y="0.47913" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_206" source="cf_206formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="2.47913" y="0.82288" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="CF_207" source="cf_207formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="1.41675" y="0.43750" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V44" source="v44formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="4.91711" y="3.05212" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V42" source="v42formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0.00" breakOrder="none">
      <displayInfo x="4.89587" y="2.65674" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V43" source="v43formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="4.86462" y="2.31250" width="0.79993" height="0.23962"/>
    </formula>
    <formula name="V45" source="v45formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="4.90625" y="1.94788" width="0.79993" height="0.19995"/>
    </formula>
    <formula name="V46" source="v46formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="6.12500" y="3.37500" width="0.79993" height="0.21875"/>
    </formula>
    <formula name="V47" source="v47formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="6.11462" y="3.64587" width="0.83325" height="0.29163"/>
    </formula>
    <formula name="V48" source="v48formula" datatype="number" width="22"
     precision="20" defaultWidth="0" defaultHeight="0" columnFlags="16"
     valueIfNull="0" breakOrder="none">
      <displayInfo x="6.20837" y="3.98962" width="0.79993" height="0.19995"/>
    </formula>
  </data>
  <layout>
  <section name="main" width="9.00000" orientation="portrait">
    <body width="8.93750" height="9.50000">
      <location x="0.00000" y="1.18750"/>
      <text name="B_10" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="0.00000" width="7.62500" height="0.25000"
        />
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray92"/>
        <textSegment>
          <font face="SutonnyMJ" size="15" bold="yes"/>
          <string>
          <![CDATA[Ask-1t Ki`vZvi Z_¨]]>
          </string>
        </textSegment>
      </text>
      <text name="B_9" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="0.50000" width="1.66663" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(2) Ki`vZvi bvg]]>
          </string>
        </textSegment>
      </text>
      <repeatingFrame name="R_2" source="G_COMPANY_NAME" printDirection="down"
       minWidowRecords="1" columnMode="no">
        <geometryInfo x="3.93750" y="0.25000" width="4.12500" height="1.25000"
        />
        <field name="F_2" source="COMPANY_NAME" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10" bold="yes"/>
          <geometryInfo x="4.00000" y="0.50000" width="4.06250"
           height="0.25000"/>
        </field>
        <field name="F_1" source="VAT_REG_NOS" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="4.00000" y="0.25000" width="4.06250"
           height="0.25000"/>
        </field>
        <line name="B_144" arrow="none">
          <geometryInfo x="8.06250" y="0.25000" width="0.00000"
           height="1.25000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="8.06250" y="0.25000"/>
            <point x="8.06250" y="1.50000"/>
          </points>
        </line>
        <line name="B_145" arrow="none">
          <geometryInfo x="3.93750" y="0.25000" width="0.00000"
           height="1.25000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="3.93750" y="0.25000"/>
            <point x="3.93750" y="1.50000"/>
          </points>
        </line>
        <field name="F_90" source="ADDRESS" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="4.00000" y="0.75000" width="4.06250"
           height="0.25000"/>
        </field>
        <text name="B_70" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="4.00000" y="1.00000" width="3.93750"
           height="0.22913"/>
          <textSegment>
            <font face="Tahoma" size="10"/>
            <string>
            <![CDATA[Private Limited ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_83" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="4.00000" y="1.25000" width="3.93750"
           height="0.22913"/>
          <textSegment>
            <font face="Tahoma" size="10"/>
            <string>
            <![CDATA[Manufacturing, Retail/Wholesale Trading, Imports & Export ]]>
            </string>
          </textSegment>
        </text>
      </repeatingFrame>
      <text name="B_11" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="1.56250" width="7.62500" height="0.25000"
        />
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray88"/>
        <textSegment>
          <font face="SutonnyMJ" size="15" bold="yes"/>
          <string>
          <![CDATA[Ask-2t `vwLjcÎ Rgvi Z_¨]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_4">
        <geometryInfo x="0.43750" y="1.81250" width="7.62500" height="0.25000"
        />
        <visualSettings linePattern="solid"/>
        <text name="B_15" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.56250" y="1.81250" width="1.66663"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[(1) Ki †gqv`]]>
            </string>
          </textSegment>
        </text>
        <line name="B_13" arrow="none">
          <geometryInfo x="0.43750" y="1.81250" width="7.50000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="1.81250"/>
            <point x="7.93750" y="1.81250"/>
          </points>
        </line>
        <line name="B_12" arrow="none">
          <geometryInfo x="3.37500" y="1.81250" width="0.00000"
           height="0.25000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="3.37500" y="1.81250"/>
            <point x="3.37500" y="2.06250"/>
          </points>
        </line>
        <frame name="M_5">
          <geometryInfo x="3.93750" y="1.81250" width="4.12500"
           height="0.25000"/>
          <visualSettings linePattern="solid"/>
          <text name="B_16" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="4.25000" y="1.81250" width="0.43750"
             height="0.22913"/>
            <textSegment>
              <font face="SutonnyMJ" size="12"/>
              <string>
              <![CDATA[gvm]]>
              </string>
            </textSegment>
          </text>
          <text name="B_17" minWidowLines="1">
            <textSettings spacing="0"/>
            <geometryInfo x="6.12500" y="1.81250" width="0.43750"
             height="0.22913"/>
            <textSegment>
              <font face="SutonnyMJ" size="12"/>
              <string>
              <![CDATA[eQi]]>
              </string>
            </textSegment>
          </text>
          <line name="B_18" arrow="none">
            <geometryInfo x="3.93750" y="1.81250" width="0.00000"
             height="0.25000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="3.93750" y="1.81250"/>
              <point x="3.93750" y="2.06250"/>
            </points>
          </line>
          <field name="F_93" source="m_month" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="Tahoma" size="10" bold="yes"/>
            <geometryInfo x="4.68750" y="1.81250" width="0.81250"
             height="0.25000"/>
          </field>
          <field name="F_94" source="y_year" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="Tahoma" size="10" bold="yes"/>
            <geometryInfo x="6.43750" y="1.81250" width="0.93750"
             height="0.25000"/>
          </field>
        </frame>
      </frame>
      <line name="B_29" arrow="none">
        <geometryInfo x="3.37500" y="2.06250" width="0.00000" height="1.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.37500" y="2.06250"/>
          <point x="3.37500" y="3.50000"/>
        </points>
      </line>
      <line name="B_28" arrow="none">
        <geometryInfo x="3.93750" y="2.06250" width="0.00000" height="1.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.93750" y="2.06250"/>
          <point x="3.93750" y="3.50000"/>
        </points>
      </line>
      <line name="B_276" arrow="none">
        <geometryInfo x="0.43750" y="3.50000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="3.50000"/>
          <point x="8.06250" y="3.50000"/>
        </points>
      </line>
      <text name="B_146" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="2.12500" width="2.37500" height="0.43750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(2) `vwLjc‡Îi cÖKvi
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[ [AbyMÖn Kwiqv cÖ‡hvR¨wU‡Z wUK w`b]]]>
          </string>
        </textSegment>
      </text>
      <text name="B_415" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.68750" y="2.06250" width="0.07288" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_416" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="4.25000" y="2.06250" width="1.66663" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(K) g~j `vwLjcÎ (aviv 64) ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_417" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="4.25000" y="2.43750" width="2.37500" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(M) ms‡kvwaZ `vwLjcÎ (aviv 66)]]>
          </string>
        </textSegment>
      </text>
      <text name="B_418" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="4.25000" y="2.62500" width="2.93750" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[N]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[) c~Y© AwZwi³ ev weKí `vwLjcÎ (aviv 67)]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_6">
        <geometryInfo x="7.50000" y="2.06250" width="0.50000" height="0.12500"
        />
        <visualSettings linePattern="solid"/>
      </frame>
      <frame name="M_7">
        <geometryInfo x="7.50000" y="2.25000" width="0.50000" height="0.12500"
        />
        <visualSettings linePattern="solid"/>
      </frame>
      <frame name="M_38">
        <geometryInfo x="7.50000" y="2.43750" width="0.50000" height="0.12500"
        />
        <visualSettings linePattern="solid"/>
      </frame>
      <frame name="M_8">
        <geometryInfo x="7.50000" y="2.62500" width="0.50000" height="0.12500"
        />
        <visualSettings linePattern="solid"/>
      </frame>
      <frame name="M_9">
        <geometryInfo x="0.43750" y="2.81250" width="7.62500" height="0.43750"
        />
        <visualSettings linePattern="solid"/>
        <text name="B_22" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.56250" y="2.81250" width="2.62500"
           height="0.37500"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[(3) weMZ Ki‡gqv‡` †Kvb Kvh©µg
]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[m¤úvw`Z nBqv‡Q wK?
]]>
            </string>
          </textSegment>
        </text>
        <frame name="M_10">
          <geometryInfo x="4.68750" y="2.87500" width="0.37500"
           height="0.18750"/>
          <visualSettings linePattern="solid"/>
          <line name="B_278" arrow="none">
            <geometryInfo x="4.75000" y="2.93750" width="0.06250"
             height="0.06250"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.75000" y="2.93750"/>
              <point x="4.81250" y="3.00000"/>
            </points>
          </line>
          <line name="B_382" arrow="none">
            <geometryInfo x="4.68750" y="2.93750" width="0.06250"
             height="0.00000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="4.68750" y="2.93750"/>
              <point x="4.75000" y="2.93750"/>
            </points>
          </line>
        </frame>
        <text name="B_23" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.12500" y="2.87500" width="0.31250"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[nu¨v]]>
            </string>
          </textSegment>
        </text>
        <frame name="M_11">
          <geometryInfo x="6.62500" y="2.87500" width="0.37500"
           height="0.18750"/>
          <visualSettings linePattern="solid"/>
        </frame>
        <text name="B_24" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="7.12500" y="2.87500" width="0.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[bv]]>
            </string>
          </textSegment>
        </text>
        <text name="B_25" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="4.25000" y="3.06250" width="3.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[[hw` bv nq Zvnv nB‡j Ask-1,2 Ges 12 c~iY Kiæb]]]>
            </string>
          </textSegment>
        </text>
        <line name="B_26" arrow="none">
          <geometryInfo x="3.37500" y="2.87500" width="0.00000"
           height="0.37500"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="3.37500" y="2.87500"/>
            <point x="3.37500" y="3.25000"/>
          </points>
        </line>
        <text name="B_219" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="3.68750" y="2.87500" width="0.07288"
           height="0.26038"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[t]]>
            </string>
          </textSegment>
        </text>
        <line name="B_381" arrow="none">
          <geometryInfo x="4.81250" y="2.81250" width="0.12500"
           height="0.18750"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="4.81250" y="3.00000"/>
            <point x="4.93750" y="2.81250"/>
          </points>
        </line>
      </frame>
      <text name="B_220" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.68750" y="3.25000" width="0.07288" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_30" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="3.56250" width="7.62500" height="0.25000"
        />
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray92"/>
        <textSegment>
          <font face="SutonnyMJ" size="15" bold="yes"/>
          <string>
          <![CDATA[Ask-3t mieivn cÖ`vb-cÖ‡`q Ki]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_1">
        <geometryInfo x="0.43750" y="3.81250" width="7.62500" height="0.18750"
        />
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
        <text name="B_38" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.37500" y="3.81250" width="0.56250"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[‡bvU]]>
            </string>
          </textSegment>
        </text>
        <text name="B_41" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.93750" y="3.81250" width="1.31250"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[g~j¨ (K) ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_43" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="6.31250" y="3.81250" width="1.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[g~mK (M)  ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_45" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.25000" y="3.81250" width="1.06250"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[GmwW (L)]]>
            </string>
          </textSegment>
        </text>
        <text name="B_31" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="0.50000" y="3.81250" width="2.87500"
           height="0.18750"/>
          <visualSettings fillPattern="transparent"
           fillBackgroundColor="gray12"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[mieiv‡ni cÖK„wZ
]]>
            </string>
          </textSegment>
        </text>
        <line name="B_221" arrow="none">
          <geometryInfo x="1.81250" y="4.00000" width="6.25000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.81250" y="4.00000"/>
            <point x="8.06250" y="4.00000"/>
          </points>
        </line>
        <line name="B_223" arrow="none">
          <geometryInfo x="0.43750" y="3.81250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="3.81250"/>
            <point x="8.06250" y="3.81250"/>
          </points>
        </line>
        <text name="B_442" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.62500" y="3.81250" width="0.43750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[mvedg©&]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[ ]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <frame name="M_16">
        <geometryInfo x="0.43750" y="4.00000" width="1.37500" height="0.50000"
        />
        <visualSettings linePattern="solid"/>
      </frame>
      <line name="B_36" arrow="none">
        <geometryInfo x="0.43750" y="4.50000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="4.50000"/>
          <point x="8.06250" y="4.50000"/>
        </points>
      </line>
      <text name="B_56" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.62500" y="4.50000" width="0.18750" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[3]]>
          </string>
        </textSegment>
      </text>
      <text name="B_422" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="4.56250" width="0.50000" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <text name="B_46" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="4.50000" width="1.62500" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Ae¨nwZcÖvß cY¨/‡mev]]>
          </string>
        </textSegment>
      </text>
      <line name="B_47" arrow="none">
        <geometryInfo x="0.43750" y="4.75000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="4.75000"/>
          <point x="8.06250" y="4.75000"/>
        </points>
      </line>
      <text name="B_57" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.62500" y="4.75000" width="0.07288" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[4]]>
          </string>
        </textSegment>
      </text>
      <field name="F_9" source="V4B" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="5.25000" y="4.75000" width="1.00000" height="0.25000"
        />
      </field>
      <line name="B_54" arrow="none">
        <geometryInfo x="0.43750" y="5.00000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="5.00000"/>
          <point x="8.06250" y="5.00000"/>
        </points>
      </line>
      <text name="B_249" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="5.00000" width="1.56250" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[m‡e©v”P LyPiv g~j¨wfwËK cY¨]]>
          </string>
        </textSegment>
      </text>
      <text name="B_251" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="5.25000" width="1.56250" height="0.31250"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[mywbw`©ó Ki wfwËK cY¨/‡mev]]>
          </string>
        </textSegment>
      </text>
      <text name="B_52" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.62500" y="5.00000" width="0.18750" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[5]]>
          </string>
        </textSegment>
      </text>
      <text name="B_424" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="5.00000" width="0.50000" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <field name="F_76" source="V5B" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="5.25000" y="5.00000" width="1.00000" height="0.25000"
        />
      </field>
      <line name="B_256" arrow="none">
        <geometryInfo x="0.43750" y="5.25000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="5.25000"/>
          <point x="8.06250" y="5.25000"/>
        </points>
      </line>
      <text name="B_254" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.62500" y="5.25000" width="0.18750" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[6]]>
          </string>
        </textSegment>
      </text>
      <text name="B_425" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="5.25000" width="0.50000" height="0.22217"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[M]]>
          </string>
        </textSegment>
      </text>
      <field name="F_86" source="V6BNEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="5.25000" y="5.25000" width="1.00000" height="0.25000"
        />
      </field>
      <line name="B_257" arrow="none">
        <geometryInfo x="0.43750" y="5.50000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="5.50000"/>
          <point x="8.06250" y="5.50000"/>
        </points>
      </line>
      <text name="B_252" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="5.50000" width="2.75000" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Av`k© Kinvi e¨ZxZ wfbœ Kinvi wfwËK cY¨/‡mev]]>
          </string>
        </textSegment>
      </text>
      <text name="B_253" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="5.75000" width="2.75000" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[LyPiv/cvBKvix / e¨emvqx wfwËK mieivn]]>
          </string>
        </textSegment>
      </text>
      <text name="B_255" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.62500" y="5.50000" width="0.18750" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[7]]>
          </string>
        </textSegment>
      </text>
      <text name="B_426" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="5.50000" width="0.50000" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <field name="F_80" source="V7BNEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="5.25000" y="5.50000" width="1.00000" height="0.25000"
        />
      </field>
      <line name="B_258" arrow="none">
        <geometryInfo x="0.43750" y="5.75000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="5.75000"/>
          <point x="8.06250" y="5.75000"/>
        </points>
      </line>
      <text name="B_58" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.62500" y="5.75000" width="0.18750" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[8]]>
          </string>
        </textSegment>
      </text>
      <text name="B_427" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="5.75000" width="0.50000" height="0.22217"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[L]]>
          </string>
        </textSegment>
      </text>
      <field name="F_10" source="V8BNEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="5.25000" y="5.75000" width="1.00000" height="0.25000"
        />
      </field>
      <field name="F_11" source="V4A" minWidowLines="1"
       formatMask="NNNNNNNNNNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="6.31250" y="4.75000" width="1.18750" height="0.25000"
        />
      </field>
      <field name="F_78" source="V5A" minWidowLines="1" spacing="0"
       alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="6.31250" y="5.00000" width="1.18750" height="0.25000"
        />
      </field>
      <field name="F_87" source="V6ANEW" minWidowLines="1" spacing="0"
       alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="6.31250" y="5.25000" width="1.18750" height="0.25000"
        />
      </field>
      <field name="F_81" source="V7ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="6.31250" y="5.50000" width="1.18750" height="0.25000"
        />
      </field>
      <field name="F_84" source="V8ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="6.31250" y="5.75000" width="1.18750" height="0.25000"
        />
      </field>
      <text name="B_423" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="4.75000" width="0.50000" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <text name="B_49" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="4.75000" width="1.56250" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Av`k© nv‡ii cY¨/‡mev]]>
          </string>
        </textSegment>
      </text>
      <text name="B_32" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="4.06250" width="1.09375" height="0.50000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[k~b¨nvi wewkó cY¨/‡mev]]>
          </string>
        </textSegment>
      </text>
      <text name="B_35" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="1.93750" y="4.00000" width="0.90625" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[mivmwi ißvwb]]>
          </string>
        </textSegment>
      </text>
      <text name="B_53" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.62500" y="4.00000" width="0.07288" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[1]]>
          </string>
        </textSegment>
      </text>
      <field name="F_4" source="V1" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="3.93750" y="4.00000" width="1.25000" height="0.25000"
        />
      </field>
      <line name="B_37" arrow="none">
        <geometryInfo x="1.81250" y="4.25000" width="6.25000" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="1.81250" y="4.25000"/>
          <point x="8.06250" y="4.25000"/>
        </points>
      </line>
      <text name="B_55" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.62500" y="4.25000" width="0.07288" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[2]]>
          </string>
        </textSegment>
      </text>
      <text name="B_33" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="1.93750" y="4.25000" width="0.81250" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[cÖ”Qbœ ißvwb
]]>
          </string>
        </textSegment>
      </text>
      <text name="B_421" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="4.31250" width="0.50000" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <field name="F_5" source="V2" minWidowLines="1" spacing="0"
       alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="3.93750" y="4.25000" width="1.25000" height="0.25000"
        />
      </field>
      <field name="F_6" source="V3" minWidowLines="1" spacing="0"
       alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="3.93750" y="4.50000" width="1.25000" height="0.25000"
        />
      </field>
      <field name="F_7" source="V4" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="3.93750" y="4.75000" width="1.25000" height="0.25000"
        />
      </field>
      <field name="F_77" source="V5" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="3.93750" y="5.00000" width="1.25000" height="0.25000"
        />
      </field>
      <field name="F_85" source="V6NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="3.93750" y="5.25000" width="1.25000" height="0.25000"
        />
      </field>
      <field name="F_79" source="V7NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="3.93750" y="5.50000" width="1.25000" height="0.25000"
        />
      </field>
      <field name="F_8" source="V8NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="9"/>
        <geometryInfo x="3.93750" y="5.75000" width="1.25000" height="0.25000"
        />
      </field>
      <frame name="M_36">
        <geometryInfo x="0.43750" y="6.00000" width="7.62500" height="0.25000"
        />
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
        <line name="B_51" arrow="none">
          <geometryInfo x="0.43750" y="6.00000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="6.00000"/>
            <point x="8.06250" y="6.00000"/>
          </points>
        </line>
        <text name="B_48" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="6.00000" width="2.81250"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[‡gvU weµqg~j¨ I †gvU cÖ‡`q Ki]]>
            </string>
          </textSegment>
        </text>
        <line name="B_50" arrow="none">
          <geometryInfo x="0.43750" y="6.25000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="6.25000"/>
            <point x="8.06250" y="6.25000"/>
          </points>
        </line>
        <text name="B_59" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="3.62500" y="6.00000" width="0.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[9]]>
            </string>
          </textSegment>
        </text>
        <field name="F_13" source="V9BNEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="9"/>
          <geometryInfo x="5.25000" y="6.00000" width="1.00000"
           height="0.25000"/>
        </field>
        <field name="F_88" source="V9NEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="9"/>
          <geometryInfo x="3.93750" y="6.00000" width="1.25000"
           height="0.25000"/>
        </field>
        <field name="F_89" source="V9ANEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="9"/>
          <geometryInfo x="6.31250" y="6.00000" width="1.18750"
           height="0.25000"/>
        </field>
      </frame>
      <text name="B_92" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="6.31250" width="7.62500" height="0.31250"
        />
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray88"/>
        <textSegment>
          <font face="SutonnyMJ" size="15" bold="yes"/>
          <string>
          <![CDATA[Ask-4t µq-DcKiY Ki]]>
          </string>
        </textSegment>
      </text>
      <text name="B_73" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="6.62500" width="7.56250" height="0.17712"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[1)Avcbvi mieivnK…Z mKj ]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[cY¨]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[ hw` Av`k© nv‡i nq, †m‡ÿ‡Î †bvU 10-20 c~iY Kiæb|]]>
          </string>
        </textSegment>
      </text>
      <text name="B_127" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="6.81250" width="7.62500" height="0.17712"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[2) Avcbvi mieivnK…Z mKj ]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[cY¨]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[ hw` Av`k© nv‡i bv nq, A_ev aviv 46 G ewY©Z mg‡qi g‡a¨ †iqvZ bv wb‡j †m‡ÿ‡Î †bvU 21-22c~iY Kiæb|]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_2">
        <geometryInfo x="0.43750" y="7.55212" width="7.62500" height="0.18750"
        />
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
        <text name="B_84" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.37500" y="7.55212" width="0.56250"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[‡bvU]]>
            </string>
          </textSegment>
        </text>
        <text name="B_82" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.93750" y="7.55212" width="1.75000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[g~j¨ (K) ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_80" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.68750" y="7.55212" width="1.62500"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[g~mK (L) ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_34" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="0.43750" y="7.55212" width="1.96875"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[µ‡qi cÖK„wZ
]]>
            </string>
          </textSegment>
        </text>
        <line name="B_214" arrow="none">
          <geometryInfo x="0.43750" y="7.73962" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="7.73962"/>
            <point x="8.06250" y="7.73962"/>
          </points>
        </line>
        <line name="B_218" arrow="none">
          <geometryInfo x="0.43750" y="7.55212" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="7.55212"/>
            <point x="8.06250" y="7.55212"/>
          </points>
        </line>
        <text name="B_282" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.37500" y="7.55212" width="0.68750"
           height="0.13538"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[mvedg© bs ]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <text name="B_446" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="6.98962" width="7.62500" height="0.57288"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[3) Avcbvi mieivnK…Z mKj ]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[cY¨]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[ hw` Av`k© nv‡ii Ges Av`k© nvi e¨wZZ Dfq nq ,‡m‡ÿ‡Î Av`k© nv‡ii ]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[cY¨]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[ Drcv`b ev mieiv‡n e¨eüZ 
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[DcKi‡YiRb¨ †bvU 10-20 cyiY Kiæb Ges Av`k© nvi e¨wZZ Ab¨vb¨ nv‡ii Rb¨ †bvU21-22 cyiY Kiæb Ges e¨envi Abyhvqx DcKiY gyj¨ 
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[AvbycvwZK nv‡i cÖ‡hvR¨Zv Abyhvqx †bvU10-22 G cÖ`k©b Kiæb |]]>
          </string>
        </textSegment>
      </text>
      <text name="B_90" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="7.86462" width="1.50000" height="0.31250"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[k~b¨nvi wewkó cY¨/‡mev ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_89" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="7.73962" width="0.90625" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[¯’vbxq µq]]>
          </string>
        </textSegment>
      </text>
      <field name="F_21" source="V10NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="7.73962" width="1.62500" height="0.18750"
        />
      </field>
      <line name="B_86" arrow="none">
        <geometryInfo x="2.37500" y="7.92712" width="5.68750" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="2.37500" y="7.92712"/>
          <point x="8.06250" y="7.92712"/>
        </points>
      </line>
      <text name="B_88" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="7.92712" width="0.90625" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Avg`vwb]]>
          </string>
        </textSegment>
      </text>
      <text name="B_68" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="7.92712" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[11]]>
          </string>
        </textSegment>
      </text>
      <text name="B_430" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="7.95959" width="0.43750" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <text name="B_431" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="8.16931" width="0.43750" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <text name="B_432" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="8.45447" width="0.43750" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <field name="F_20" source="V11NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="7.92712" width="1.62500" height="0.18750"
        />
      </field>
      <field name="F_43" source="V12NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="8.11462" width="1.62500" height="0.18750"
        />
      </field>
      <line name="B_229" arrow="none">
        <geometryInfo x="2.37500" y="8.30212" width="5.68750" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="2.37500" y="8.30212"/>
          <point x="8.06250" y="8.30212"/>
        </points>
      </line>
      <text name="B_230" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="8.30212" width="0.90625" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Avg`vwb]]>
          </string>
        </textSegment>
      </text>
      <text name="B_227" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="8.30212" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[13]]>
          </string>
        </textSegment>
      </text>
      <field name="F_3" source="V13NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="8.30212" width="1.62500" height="0.18750"
        />
        <advancedLayout formatTrigger="f_3formattrigger"/>
      </field>
      <line name="B_87" arrow="none">
        <geometryInfo x="0.43750" y="8.48962" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="8.48962"/>
          <point x="8.06250" y="8.48962"/>
        </points>
      </line>
      <text name="B_93" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="8.48962" width="1.25000" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Av`k© nv‡ii cY¨/‡mev]]>
          </string>
        </textSegment>
      </text>
      <text name="B_77" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="8.48962" width="0.90625" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[¯’vbxq µq]]>
          </string>
        </textSegment>
      </text>
      <text name="B_65" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="8.48962" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[14]]>
          </string>
        </textSegment>
      </text>
      <field name="F_22" source="V14ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="5.62500" y="8.48962" width="1.87500" height="0.18750"
        />
      </field>
      <line name="B_240" arrow="none">
        <geometryInfo x="2.37500" y="8.48962" width="0.00000" height="0.94788"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="2.37500" y="8.48962"/>
          <point x="2.37500" y="9.43750"/>
        </points>
      </line>
      <field name="F_19" source="V14NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="8.48962" width="1.62500" height="0.18750"
        />
      </field>
      <line name="B_76" arrow="none">
        <geometryInfo x="2.37500" y="8.67712" width="5.68750" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="2.37500" y="8.67712"/>
          <point x="8.06250" y="8.67712"/>
        </points>
      </line>
      <field name="F_16" source="V15ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="5.62500" y="8.67712" width="1.87500" height="0.18750"
        />
      </field>
      <field name="F_44" source="V16ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="5.62500" y="8.86462" width="1.87500" height="0.18750"
        />
      </field>
      <field name="F_45" source="V17ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="5.62500" y="9.05212" width="1.87500" height="0.18750"
        />
      </field>
      <field name="F_50" source="V18ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="5.62500" y="9.23962" width="1.87500" height="0.18750"
        />
      </field>
      <text name="B_75" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="8.67712" width="0.90625" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Avg`vwb]]>
          </string>
        </textSegment>
      </text>
      <text name="B_64" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="8.67712" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[15]]>
          </string>
        </textSegment>
      </text>
      <text name="B_433" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="8.67712" width="0.43750" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <field name="F_18" source="V15NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="8.67712" width="1.62500" height="0.18750"
        />
      </field>
      <line name="B_274" arrow="none">
        <geometryInfo x="0.43750" y="8.86462" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="8.86462"/>
          <point x="8.06250" y="8.86462"/>
        </points>
      </line>
      <text name="B_260" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="8.87500" width="1.93750" height="0.43750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Av`k© nvi e¨wZZ Ab¨vb¨ nv‡ii cY¨/‡mev]]>
          </string>
        </textSegment>
      </text>
      <text name="B_272" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="8.86462" width="0.90625" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[¯’vbxq µq]]>
          </string>
        </textSegment>
      </text>
      <text name="B_270" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="8.86462" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[16]]>
          </string>
        </textSegment>
      </text>
      <text name="B_434" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="8.86462" width="0.50000" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <field name="F_47" source="V16NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="8.86462" width="1.62500" height="0.18750"
        />
      </field>
      <line name="B_273" arrow="none">
        <geometryInfo x="2.37500" y="9.05212" width="5.68750" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="2.37500" y="9.05212"/>
          <point x="8.06250" y="9.05212"/>
        </points>
      </line>
      <text name="B_271" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="9.05212" width="0.90625" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Avg`vwb]]>
          </string>
        </textSegment>
      </text>
      <text name="B_435" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="9.05212" width="0.43750" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <text name="B_275" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="9.05212" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[17]]>
          </string>
        </textSegment>
      </text>
      <field name="F_46" source="V17NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="9.05212" width="1.62500" height="0.18750"
        />
      </field>
      <line name="B_283" arrow="none">
        <geometryInfo x="0.43750" y="9.23962" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="9.23962"/>
          <point x="8.06250" y="9.23962"/>
        </points>
      </line>
      <text name="B_262" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="9.23962" width="1.68750" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[ mywbw`©ó Ki wfwËK cY¨/‡mev]]>
          </string>
        </textSegment>
      </text>
      <text name="B_281" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="9.23962" width="0.84375" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[¯’vbxq µq]]>
          </string>
        </textSegment>
      </text>
      <text name="B_436" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="9.23962" width="0.43750" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[M]]>
          </string>
        </textSegment>
      </text>
      <text name="B_269" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="9.23962" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[18]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_3">
        <geometryInfo x="0.43750" y="10.75000" width="7.62500"
         height="0.25000"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
      </frame>
      <field name="F_51" source="V19NEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="3.93750" y="9.23962" width="1.62500" height="0.18750"
        />
      </field>
      <line name="B_477" arrow="none">
        <geometryInfo x="0.43750" y="9.42712" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="9.42712"/>
          <point x="8.06250" y="9.42712"/>
        </points>
      </line>
      <line name="B_246" arrow="none">
        <geometryInfo x="0.43750" y="8.86462" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="8.86462"/>
          <point x="8.06250" y="8.86462"/>
        </points>
      </line>
      <line name="B_460" arrow="none">
        <geometryInfo x="0.43750" y="8.48962" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="8.48962"/>
          <point x="8.06250" y="8.48962"/>
        </points>
      </line>
      <line name="B_233" arrow="none">
        <geometryInfo x="0.43750" y="8.11462" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="8.11462"/>
          <point x="8.06250" y="8.11462"/>
        </points>
      </line>
      <text name="B_232" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="8.17712" width="1.50000" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Ae¨nwZcÖvß  cY¨/‡mev ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_231" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="2.43750" y="8.11462" width="0.90625" height="0.16663"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[¯’vbxq µq]]>
          </string>
        </textSegment>
      </text>
      <text name="B_228" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="8.11462" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[12]]>
          </string>
        </textSegment>
      </text>
      <text name="B_69" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.61462" y="7.73962" width="0.20837" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[10]]>
          </string>
        </textSegment>
      </text>
      <text name="B_429" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="7.76172" width="0.43750" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <line name="B_462" arrow="none">
        <geometryInfo x="8.06250" y="7.56250" width="0.00000" height="1.87500"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="8.06250" y="7.56250"/>
          <point x="8.06250" y="9.43750"/>
        </points>
      </line>
      <line name="B_244" arrow="none">
        <geometryInfo x="7.56250" y="7.75000" width="0.00000" height="1.68750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="7.56250" y="7.75000"/>
          <point x="7.56250" y="9.43750"/>
        </points>
      </line>
      <rectangle name="B_239">
        <geometryInfo x="0.43750" y="6.62500" width="7.62500" height="0.93750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="6.62500"/>
          <point x="7.62500" y="0.93750"/>
        </points>
      </rectangle>
      <line name="B_241" arrow="none">
        <geometryInfo x="3.37500" y="7.56250" width="0.00000" height="1.87500"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.37500" y="7.56250"/>
          <point x="3.37500" y="9.43750"/>
        </points>
      </line>
      <frame name="M_28">
        <geometryInfo x="0.43750" y="9.50000" width="7.62500" height="1.50000"
        />
        <visualSettings fillBackgroundColor="gray60" linePattern="solid"/>
        <text name="B_263" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="9.50000" width="1.81250"
           height="0.43750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[‡iqvZ‡hvM¨ bq Giƒc cY¨/‡mev
]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[(¯’vbxq µq)]]>
            </string>
          </textSegment>
        </text>
        <text name="B_264" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="10.00000" width="2.06250"
           height="0.87500"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[‡iqvZ‡hvM¨ bq Giyc cY¨/‡mev  (†h  mKj Ki`vZv ïay gvÎ Ae¨vnwZcÖvß/ mywbw`©ó Ki/Av`k© nvi e¨ZxZ Ab¨vb¨ nv‡ii cY¨/‡mev mieivn K‡ib) ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_266" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.43750" y="10.75000" width="1.87500"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="14" bold="yes"/>
            <string>
            <![CDATA[ ‡gvU DcKiY Ki †iqvZ ]]>
            </string>
          </textSegment>
        </text>
        <line name="B_293" arrow="none">
          <geometryInfo x="2.56250" y="9.75000" width="5.50000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="2.56250" y="9.75000"/>
            <point x="8.06250" y="9.75000"/>
          </points>
        </line>
        <field name="F_55" source="V20NEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="4.47913" y="9.50000" width="1.08337"
           height="0.25000"/>
          <advancedLayout formatTrigger="f_55formattrigger"/>
        </field>
        <field name="F_54" source="V21NEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="4.47913" y="9.75000" width="1.08337"
           height="0.25000"/>
        </field>
        <text name="B_292" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="2.56250" y="9.50000" width="1.37500"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[UvY©Ifvi  cÖwZôvb nB‡Z ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_291" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="2.62500" y="9.75000" width="1.31250"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="11"/>
            <string>
            <![CDATA[AwbewÜZ cÖwZôvb nB‡Z]]>
            </string>
          </textSegment>
        </text>
        <line name="B_304" arrow="none">
          <geometryInfo x="0.43750" y="10.00000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="10.00000"/>
            <point x="8.06250" y="10.00000"/>
          </points>
        </line>
        <field name="F_59" source="V22NEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="4.47913" y="10.00000" width="1.08337"
           height="0.25000"/>
        </field>
        <text name="B_302" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="2.87500" y="10.00000" width="0.96875"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[¯’vbxq µq]]>
            </string>
          </textSegment>
        </text>
        <line name="B_287" arrow="none">
          <geometryInfo x="2.56250" y="10.25000" width="5.50000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="2.56250" y="10.25000"/>
            <point x="8.06250" y="10.25000"/>
          </points>
        </line>
        <field name="F_57" source="V22_NI" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="4.47913" y="10.25000" width="1.08337"
           height="0.25000"/>
        </field>
        <text name="B_296" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="2.87500" y="10.25000" width="0.96875"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[Avg`vwb]]>
            </string>
          </textSegment>
        </text>
        <line name="B_297" arrow="none">
          <geometryInfo x="0.43750" y="10.75000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="10.75000"/>
            <point x="8.06250" y="10.75000"/>
          </points>
        </line>
        <line name="B_66" arrow="none">
          <geometryInfo x="0.43750" y="11.00000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="11.00000"/>
            <point x="8.06250" y="11.00000"/>
          </points>
        </line>
        <field name="F_15" source="V23NEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="4.50000" y="10.75000" width="1.06250"
           height="0.25000"/>
        </field>
        <field name="F_12" source="V23ANEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="10.75000" width="1.87500"
           height="0.25000"/>
        </field>
        <text name="B_437" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.56250" y="9.56250" width="0.43750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[K]]>
            </string>
          </textSegment>
        </text>
        <text name="B_438" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.56250" y="9.75000" width="0.43750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[K]]>
            </string>
          </textSegment>
        </text>
        <text name="B_439" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.56250" y="10.00000" width="0.43750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[K]]>
            </string>
          </textSegment>
        </text>
        <text name="B_440" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.56250" y="10.31250" width="0.43750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[K]]>
            </string>
          </textSegment>
        </text>
        <line name="B_81" arrow="none">
          <geometryInfo x="7.56250" y="9.50000" width="0.00000"
           height="1.50000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="7.56250" y="9.50000"/>
            <point x="7.56250" y="11.00000"/>
          </points>
        </line>
        <line name="B_85" arrow="none">
          <geometryInfo x="2.56250" y="9.50000" width="0.00000"
           height="1.50000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="2.56250" y="9.50000"/>
            <point x="2.56250" y="11.00000"/>
          </points>
        </line>
        <line name="B_247" arrow="none">
          <geometryInfo x="5.62500" y="9.50000" width="0.00000"
           height="1.50000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.62500" y="9.50000"/>
            <point x="5.62500" y="11.00000"/>
          </points>
        </line>
        <line name="B_286" arrow="none">
          <geometryInfo x="4.50000" y="9.50000" width="0.00000"
           height="1.50000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="4.50000" y="9.50000"/>
            <point x="4.50000" y="11.00000"/>
          </points>
        </line>
        <text name="B_280" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="4.14587" y="9.50000" width="0.16663"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[19]]>
            </string>
          </textSegment>
        </text>
        <text name="B_290" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="4.14587" y="9.81250" width="0.16663"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[20]]>
            </string>
          </textSegment>
        </text>
        <text name="B_289" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="4.14587" y="10.00000" width="0.16663"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[21]]>
            </string>
          </textSegment>
        </text>
        <text name="B_411" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="4.14587" y="10.75000" width="0.22913"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[23]]>
            </string>
          </textSegment>
        </text>
        <text name="B_444" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="4.14587" y="10.25000" width="0.16663"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[22]]>
            </string>
          </textSegment>
        </text>
        <line name="B_67" arrow="none">
          <geometryInfo x="3.93750" y="9.50000" width="0.00000"
           height="1.50000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="3.93750" y="9.50000"/>
            <point x="3.93750" y="11.00000"/>
          </points>
        </line>
      </frame>
      <text name="B_91" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="11.06250" width="7.62500"
         height="0.31250"/>
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray92"/>
        <textSegment>
          <font face="SutonnyMJ" size="15" bold="yes"/>
          <string>
          <![CDATA[Ask-5t e„w×Kvix mgš^q]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="14" bold="yes"/>
          <string>
          <![CDATA[ ]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="14" bold="yes"/>
          <string>
          <![CDATA[(g~j¨ ms‡hvRb Ki)]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="15" bold="yes"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_17">
        <geometryInfo x="0.43750" y="11.37500" width="7.62500"
         height="0.18750"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
      </frame>
      <text name="B_112" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.62500" y="11.37500" width="1.68750"
         height="0.19788"/>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[mgš^q NUbv]]>
          </string>
        </textSegment>
      </text>
      <line name="B_108" arrow="none">
        <geometryInfo x="1.93750" y="12.06250" width="6.12500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="1.93750" y="12.06250"/>
          <point x="8.06250" y="12.06250"/>
        </points>
      </line>
      <frame name="M_18">
        <geometryInfo x="0.43750" y="12.68750" width="7.62500"
         height="0.25000"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
      </frame>
      <frame name="M_27">
        <geometryInfo x="0.43750" y="11.37500" width="7.62500"
         height="1.56250"/>
        <visualSettings fillBackgroundColor="r25g75b50" linePattern="solid"/>
        <line name="B_107" arrow="none">
          <geometryInfo x="0.43750" y="11.81250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="11.81250"/>
            <point x="8.06250" y="11.81250"/>
          </points>
        </line>
        <text name="B_106" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="11.37500" width="0.33337"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[‡bvU ]]>
            </string>
          </textSegment>
        </text>
        <line name="B_105" arrow="none">
          <geometryInfo x="5.62500" y="11.37500" width="0.00000"
           height="1.56250"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.62500" y="11.37500"/>
            <point x="5.62500" y="12.93750"/>
          </points>
        </line>
        <text name="B_104" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="6.43750" y="11.37500" width="0.93750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[cwigvY]]>
            </string>
          </textSegment>
        </text>
        <line name="B_102" arrow="none">
          <geometryInfo x="1.87500" y="12.31250" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.87500" y="12.31250"/>
            <point x="8.00000" y="12.31250"/>
          </points>
        </line>
        <line name="B_101" arrow="none">
          <geometryInfo x="0.43750" y="12.68750" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="12.68750"/>
            <point x="8.06250" y="12.68750"/>
          </points>
        </line>
        <line name="B_99" arrow="none">
          <geometryInfo x="0.50000" y="12.31250" width="7.50000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.50000" y="12.31250"/>
            <point x="8.00000" y="12.31250"/>
          </points>
        </line>
        <field name="F_29" source="V13" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="11.56250" width="1.87500"
           height="0.25000"/>
        </field>
        <field name="F_28" source="V14" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="11.81250" width="1.87500"
           height="0.25000"/>
        </field>
        <field name="F_27" source="V15" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="12.06250" width="1.87500"
           height="0.25000"/>
        </field>
        <field name="F_26" source="V16" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="12.31250" width="1.87500"
           height="0.37500"/>
        </field>
        <field name="F_25" source="V17" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="12.68750" width="1.87500"
           height="0.25000"/>
        </field>
        <line name="B_114" arrow="none">
          <geometryInfo x="5.25000" y="11.37500" width="0.00000"
           height="1.56250"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.25000" y="11.37500"/>
            <point x="5.25000" y="12.93750"/>
          </points>
        </line>
        <line name="B_96" arrow="none">
          <geometryInfo x="0.43750" y="12.06250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="12.06250"/>
            <point x="8.06250" y="12.06250"/>
          </points>
        </line>
        <line name="B_98" arrow="none">
          <geometryInfo x="0.43750" y="12.31250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="12.31250"/>
            <point x="8.06250" y="12.31250"/>
          </points>
        </line>
        <text name="B_103" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.43750" y="11.81250" width="4.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[  e¨vswKs P¨v‡b‡j g~j¨ cwi‡kvwaZ nq bvB Ggb mieiv‡ni Rb¨]]>
            </string>
          </textSegment>
        </text>
        <text name="B_109" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.43750" y="12.31250" width="4.87500"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[  Ab¨‡Kv‡bv mgš^q NUbvi Rb¨ (wb‡P eY©bv Kiyb)
]]>
            </string>
          </textSegment>
        </text>
        <text name="B_95" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="11.56250" width="0.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[24]]>
            </string>
          </textSegment>
        </text>
        <text name="B_94" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="11.81250" width="0.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[25]]>
            </string>
          </textSegment>
        </text>
        <text name="B_79" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="12.06250" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[26]]>
            </string>
          </textSegment>
        </text>
        <text name="B_78" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="12.31250" width="0.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[27]]>
            </string>
          </textSegment>
        </text>
        <text name="B_113" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.43750" y="11.56250" width="2.75000"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[  mieivn MÖnxZv KZ…©K Dr‡m KZ©‡bi Rb¨
]]>
            </string>
          </textSegment>
        </text>
        <text name="B_110" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="12.06250" width="3.31250"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[  ‡WweU †bv‡Ui Rb¨
]]>
            </string>
          </textSegment>
        </text>
        <text name="B_97" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="12.68750" width="4.75000"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[‡gvU ]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[ e„w×Kvix mgš^q ]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[(24+25+26+27)]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[
]]>
            </string>
          </textSegment>
        </text>
        <line name="B_207" arrow="none">
          <geometryInfo x="0.43750" y="12.93750" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="12.93750"/>
            <point x="8.06250" y="12.93750"/>
          </points>
        </line>
        <line name="B_212" arrow="none">
          <geometryInfo x="0.43750" y="11.56250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="11.56250"/>
            <point x="8.06250" y="11.56250"/>
          </points>
        </line>
        <line name="B_441" arrow="none">
          <geometryInfo x="7.56250" y="11.50000" width="0.00000"
           height="1.43750"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="7.56250" y="11.50000"/>
            <point x="7.56250" y="12.93750"/>
          </points>
        </line>
        <text name="B_443" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.56250" y="11.62500" width="0.50000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[N]]>
            </string>
          </textSegment>
        </text>
        <text name="B_62" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="12.68750" width="0.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[28]]>
            </string>
          </textSegment>
        </text>
        <rectangle name="B_267">
          <geometryInfo x="0.43750" y="12.50000" width="4.81250"
           height="0.18750"/>
          <visualSettings fillBackgroundColor="r88g100b50" linePattern="solid"
           lineForegroundColor="gray88"/>
          <points>
            <point x="0.43750" y="12.50000"/>
            <point x="4.81250" y="0.18750"/>
          </points>
        </rectangle>
        <field name="F_91" source="REMARKS_27" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="0.50000" y="12.50000" width="4.75000"
           height="0.18750"/>
        </field>
        <text name="B_118" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.43750" y="11.37500" width="0.56250"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[mvedg© bs]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <frame name="M_29">
        <geometryInfo x="0.43750" y="13.18750" width="7.62500"
         height="1.62500"/>
        <visualSettings fillBackgroundColor="r50g75b100" linePattern="solid"
         lineForegroundColor="gray88"/>
        <line name="B_132" arrow="none">
          <geometryInfo x="0.43750" y="13.75000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="13.75000"/>
            <point x="8.06250" y="13.75000"/>
          </points>
        </line>
        <line name="B_130" arrow="none">
          <geometryInfo x="5.62500" y="13.18750" width="0.00000"
           height="1.62500"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.62500" y="13.18750"/>
            <point x="5.62500" y="14.81250"/>
          </points>
        </line>
        <line name="B_128" arrow="none">
          <geometryInfo x="1.93750" y="14.25000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="14.25000"/>
            <point x="8.06250" y="14.25000"/>
          </points>
        </line>
        <field name="F_31" source="V18" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="13.50000" width="1.87500"
           height="0.25000"/>
        </field>
        <field name="F_30" source="v31" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="13.75000" width="1.87500"
           height="0.25000"/>
        </field>
        <field name="F_24" source="V31_A" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="14.00000" width="1.87500"
           height="0.25000"/>
        </field>
        <field name="F_23" source="V19" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="14.25000" width="1.87500"
           height="0.31250"/>
          <advancedLayout formatTrigger="f_23formattrigger"/>
        </field>
        <field name="F_14" source="V22" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.62500" y="14.56250" width="1.87500"
           height="0.25000"/>
        </field>
        <line name="B_123" arrow="none">
          <geometryInfo x="5.25000" y="13.18750" width="0.00000"
           height="1.62500"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.25000" y="13.18750"/>
            <point x="5.25000" y="14.81250"/>
          </points>
        </line>
        <line name="B_122" arrow="none">
          <geometryInfo x="0.43750" y="14.00000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="14.00000"/>
            <point x="8.06250" y="14.00000"/>
          </points>
        </line>
        <line name="B_121" arrow="none">
          <geometryInfo x="0.43750" y="14.25000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="14.25000"/>
            <point x="8.06250" y="14.25000"/>
          </points>
        </line>
        <text name="B_119" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="14.00000" width="4.75000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[‡µwWU]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[ †bvU Bm¨yi Rb¨ ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_117" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="13.50000" width="0.18750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[29]]>
            </string>
          </textSegment>
        </text>
        <text name="B_116" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="13.75000" width="0.25000"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[30]]>
            </string>
          </textSegment>
        </text>
        <text name="B_115" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="14.00000" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[31]]>
            </string>
          </textSegment>
        </text>
        <text name="B_111" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="14.25000" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[32]]>
            </string>
          </textSegment>
        </text>
        <text name="B_100" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="13.50000" width="3.50000"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[cÖ`Ë mieivn nB‡Z Dr‡m KZ©‡bi Rb¨
]]>
            </string>
          </textSegment>
        </text>
        <text name="B_120" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="13.75000" width="3.31250"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[Avg`vwb ch©v‡q cÖ‡`q AvMvg Ki
]]>
            </string>
          </textSegment>
        </text>
        <text name="B_126" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="0.50000" y="13.25000" width="4.81250"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[mgš^q NUbv]]>
            </string>
          </textSegment>
        </text>
        <text name="B_131" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.31250" y="13.25000" width="0.33337"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[‡bvU ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_129" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="6.00000" y="13.25000" width="1.43750"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[cwigvY]]>
            </string>
          </textSegment>
        </text>
        <text name="B_72" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="5.37500" y="14.56250" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[33]]>
            </string>
          </textSegment>
        </text>
        <text name="B_71" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="14.25000" width="4.75000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[Ab¨‡Kv‡bv mgš^q NUbvi Rb¨ (wb‡P eY©bv Kiyb)
]]>
            </string>
          </textSegment>
        </text>
        <line name="B_203" arrow="none">
          <geometryInfo x="0.43750" y="13.25000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="13.25000"/>
            <point x="8.06250" y="13.25000"/>
          </points>
        </line>
        <line name="B_445" arrow="none">
          <geometryInfo x="7.56250" y="13.50000" width="0.00000"
           height="1.31250"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="7.56250" y="13.50000"/>
            <point x="7.56250" y="14.81250"/>
          </points>
        </line>
        <line name="B_447" arrow="none">
          <geometryInfo x="0.43750" y="13.50000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="13.50000"/>
            <point x="8.06250" y="13.50000"/>
          </points>
        </line>
        <line name="B_448" arrow="none">
          <geometryInfo x="0.43750" y="14.75000" width="7.62500"
           height="0.00000"/>
          <points>
            <point x="0.43750" y="14.75000"/>
            <point x="8.06250" y="14.75000"/>
          </points>
        </line>
        <text name="B_449" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.56250" y="13.56250" width="0.50000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[O]]>
            </string>
          </textSegment>
        </text>
        <text name="B_450" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.56250" y="13.81250" width="0.50000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[P]]>
            </string>
          </textSegment>
        </text>
        <field name="F_92" source="REMARKS_33" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="0.50000" y="14.43750" width="4.75000"
           height="0.18750"/>
        </field>
        <text name="B_265" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.43750" y="13.31250" width="0.56250"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[mvedg©& bs]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <text name="B_124" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="5.56250" y="14.81250" width="0.25000"
         height="0.00122"/>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[34]]>
          </string>
        </textSegment>
      </text>
      <text name="B_143" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="14.81250" width="7.62500"
         height="0.25000"/>
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray88"/>
        <textSegment>
          <font face="SutonnyMJ" size="14"/>
          <string>
          <![CDATA[Ask-7 bxU Ki wnmve]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="15" bold="yes"/>
          <string>
          <![CDATA[ ]]>
          </string>
        </textSegment>
      </text>
      <line name="B_125" arrow="none">
        <geometryInfo x="0.43750" y="15.06250" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="15.06250"/>
          <point x="8.06250" y="15.06250"/>
        </points>
      </line>
      <text name="B_142" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="15.06250" width="4.81250"
         height="0.19788"/>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[AvB‡Ug]]>
          </string>
        </textSegment>
      </text>
      <text name="B_139" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="15.31250" width="4.68750"
         height="0.25000"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[eZ©gvb Ki‡gqv‡` cÖ‡`q †gvU g~mK (aviv-45) ]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="11"/>
          <string>
          <![CDATA[(9M-23L+28-33)]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[ ]]>
          </string>
        </textSegment>
      </text>
      <line name="B_140" arrow="none">
        <geometryInfo x="0.43750" y="15.56250" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="15.56250"/>
          <point x="8.06250" y="15.56250"/>
        </points>
      </line>
      <field name="F_33" source="V36" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="15.56250" width="1.62500"
         height="0.37500"/>
      </field>
      <field name="F_60" source="V37" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="15.93750" width="1.62500"
         height="0.37500"/>
      </field>
      <field name="F_61" source="V38" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="16.31250" width="1.62500"
         height="0.37500"/>
      </field>
      <line name="B_151" arrow="none">
        <geometryInfo x="0.43750" y="16.68750" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="16.68750"/>
          <point x="8.06250" y="16.68750"/>
        </points>
      </line>
      <text name="B_157" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="16.68750" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[38]]>
          </string>
        </textSegment>
      </text>
      <text name="B_153" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="16.68750" width="3.62500"
         height="0.19788"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[‡WweU †bvU Bmyi Rb¨ mgš^qK…Z m¤ú~iK ïé]]>
          </string>
        </textSegment>
      </text>
      <field name="F_38" source="V25" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="16.68750" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_168" arrow="none">
        <geometryInfo x="0.43750" y="16.93750" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="16.93750"/>
          <point x="8.06250" y="16.93750"/>
        </points>
      </line>
      <text name="B_160" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="16.93750" width="4.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[‡µwWU †bvU Bm~i Rb¨ mgš^qK…Z m¤ú~iK k~é]]>
          </string>
        </textSegment>
      </text>
      <text name="B_156" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="16.93750" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[49]]>
          </string>
        </textSegment>
      </text>
      <field name="F_37" source="V26" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="16.93750" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_169" arrow="none">
        <geometryInfo x="1.93750" y="17.18750" width="6.12500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="1.93750" y="17.18750"/>
          <point x="8.06250" y="17.18750"/>
        </points>
      </line>
      <field name="F_36" source="V27" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="17.18750" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_167" arrow="none">
        <geometryInfo x="1.93750" y="17.43750" width="6.12500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="1.93750" y="17.43750"/>
          <point x="8.06250" y="17.43750"/>
        </points>
      </line>
      <field name="F_35" source="V28" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="17.43750" width="1.62500"
         height="0.31250"/>
      </field>
      <line name="B_166" arrow="none">
        <geometryInfo x="0.43750" y="17.75000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="17.75000"/>
          <point x="8.06250" y="17.75000"/>
        </points>
      </line>
      <text name="B_163" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="17.75000" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[42]]>
          </string>
        </textSegment>
      </text>
      <text name="B_165" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="17.75000" width="3.87500"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Acwi‡kvwaZ m¤ú~iK ïé Gi Rb¨ my` (‡bvU 37 Gi wfwË‡Z)]]>
          </string>
        </textSegment>
      </text>
      <field name="F_34" source="V42" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="17.75000" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_164" arrow="none">
        <geometryInfo x="0.43750" y="18.00000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="18.00000"/>
          <point x="8.06250" y="18.00000"/>
        </points>
      </line>
      <text name="B_299" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="18.00000" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[43]]>
          </string>
        </textSegment>
      </text>
      <text name="B_298" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="18.00000" width="3.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[mgqgZ `vwLjcÎ bv `vwLj Kivi Kvi‡b A_©`Ð I Rwigvbv]]>
          </string>
        </textSegment>
      </text>
      <field name="F_62" source="V43" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="18.00000" width="1.62500"
         height="0.25000"/>
      </field>
      <field name="F_63" source="V44" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="18.25000" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_204" arrow="none">
        <geometryInfo x="0.43750" y="18.25000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="18.25000"/>
          <point x="8.06250" y="18.25000"/>
        </points>
      </line>
      <text name="B_303" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="18.25000" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[44]]>
          </string>
        </textSegment>
      </text>
      <text name="B_300" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="18.25000" width="3.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Ab¨vb¨ A_©`Ð/ Rwigvbv/ my`]]>
          </string>
        </textSegment>
      </text>
      <line name="B_161" arrow="none">
        <geometryInfo x="0.43750" y="17.43750" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="17.43750"/>
          <point x="8.06250" y="17.43750"/>
        </points>
      </line>
      <text name="B_158" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="17.43750" width="4.12500"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Acwi‡kvwaZ g~m‡Ki Gi Rb¨ my` (‡bvU 35 Gi wfwË‡Z)]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="Tahoma" size="10"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
      </text>
      <text name="B_154" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="17.43750" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[41]]>
          </string>
        </textSegment>
      </text>
      <line name="B_162" arrow="none">
        <geometryInfo x="0.43750" y="17.18750" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="17.18750"/>
          <point x="8.06250" y="17.18750"/>
        </points>
      </line>
      <text name="B_155" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="17.18750" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[40]]>
          </string>
        </textSegment>
      </text>
      <text name="B_170" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="17.18750" width="4.56250"
         height="0.19788"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[ißvbx cY¨ Drcv`‡b e¨en~Z KuvPvgv‡ji wecix‡Z cÖ‡`q m¤ú~iK ïé]]>
          </string>
        </textSegment>
      </text>
      <line name="B_206" arrow="none">
        <geometryInfo x="0.43750" y="16.31250" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="16.31250"/>
          <point x="8.06250" y="16.31250"/>
        </points>
      </line>
      <text name="B_150" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="16.31250" width="4.68750"
         height="0.43750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[mgvcbx †Ri Ges g~mK 18.6 Gi †Ri Gi mwnZ mgš^‡qi ci eZ©gvb Ki‡gqv‡` cÖ‡`q †gvU m¤ú~iK ïé [36-(53+57)]]]>
          </string>
        </textSegment>
      </text>
      <text name="B_149" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="16.31250" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[37]]>
          </string>
        </textSegment>
      </text>
      <line name="B_208" arrow="none">
        <geometryInfo x="0.56250" y="15.93750" width="7.50000"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.56250" y="15.93750"/>
          <point x="8.06250" y="15.93750"/>
        </points>
      </line>
      <text name="B_147" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="15.93750" width="4.68750"
         height="0.43750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[eZ©gvb Ki ‡gqv‡` cÖ‡`q ‡gvU m¤ú~iK ïé (mgvcbx †Ri Gi mwnZ mgš^q e¨ZxZ )
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[[9L+38-(39-40)]]]>
          </string>
        </textSegment>
      </text>
      <text name="B_141" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="15.93750" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[36]]>
          </string>
        </textSegment>
      </text>
      <line name="B_209" arrow="none">
        <geometryInfo x="0.43750" y="15.93750" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="15.93750"/>
          <point x="8.06250" y="15.93750"/>
        </points>
      </line>
      <text name="B_148" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="15.56250" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[35]]>
          </string>
        </textSegment>
      </text>
      <text name="B_152" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="15.56250" width="4.68750"
         height="0.43750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[mgvcbx †Ri Ges 18.6 Gi mwnZ mgš^‡qi ci eZ©gvb Ki‡gqv‡` cÖ‡`q †gvU g~mK [34-
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(52+56)]]]>
          </string>
        </textSegment>
      </text>
      <line name="B_61" arrow="none">
        <geometryInfo x="0.43750" y="15.31250" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="15.31250"/>
          <point x="8.06250" y="15.31250"/>
        </points>
      </line>
      <field name="F_32" source="V23" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="15.31250" width="1.62500"
         height="0.25000"/>
      </field>
      <text name="B_137" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="15.31250" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[34]]>
          </string>
        </textSegment>
      </text>
      <text name="B_138" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.25000" y="15.12500" width="0.75000"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[‡bvU ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_135" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="6.00000" y="15.12500" width="2.06250"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[cwigvY]]>
          </string>
        </textSegment>
      </text>
      <line name="B_413" arrow="none">
        <geometryInfo x="0.43750" y="15.06250" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="15.06250"/>
          <point x="8.06250" y="15.06250"/>
        </points>
      </line>
      <line name="B_301" arrow="none">
        <geometryInfo x="6.00000" y="15.06250" width="0.00000"
         height="3.43750"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="6.00000" y="15.06250"/>
          <point x="6.00000" y="18.50000"/>
        </points>
      </line>
      <line name="B_187" arrow="none">
        <geometryInfo x="0.43750" y="18.50000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="18.50000"/>
          <point x="8.06250" y="18.50000"/>
        </points>
      </line>
      <field name="F_64" source="V45" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="18.50000" width="1.62500"
         height="0.18750"/>
      </field>
      <line name="B_216" arrow="none">
        <geometryInfo x="0.43750" y="18.68750" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="18.68750"/>
          <point x="8.06250" y="18.68750"/>
        </points>
      </line>
      <text name="B_310" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.25000" y="19.06250" width="0.75000"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[46]]>
          </string>
        </textSegment>
      </text>
      <text name="B_309" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="19.06250" width="3.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Dbœqb I mviPvR©  ]]>
          </string>
        </textSegment>
      </text>
      <field name="F_65" source="V46" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="19.06250" width="1.62500"
         height="0.18750"/>
      </field>
      <field name="F_66" source="V47" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="19.25000" width="1.62500"
         height="0.25000"/>
      </field>
      <field name="F_67" source="V48" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="19.50000" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_453" arrow="none">
        <geometryInfo x="0.43750" y="19.75000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="19.75000"/>
          <point x="8.06250" y="19.75000"/>
        </points>
      </line>
      <text name="B_74" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="19.81250" width="1.15625"
         height="0.17712"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[cwi‡ek myiÿv mviPvR]]>
          </string>
        </textSegment>
      </text>
      <text name="B_295" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="19.75000" width="0.25000"
         height="0.18750"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[49]]>
          </string>
        </textSegment>
      </text>
      <field name="F_70" source="V49" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="19.75000" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_294" arrow="none">
        <geometryInfo x="0.43750" y="20.00000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="20.00000"/>
          <point x="8.06250" y="20.00000"/>
        </points>
      </line>
      <text name="B_457" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="20.00000" width="0.25000"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[50]]>
          </string>
        </textSegment>
      </text>
      <text name="B_463" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="20.00000" width="3.62500"
         height="0.17712"/>
        <visualSettings fillBackgroundColor="r50g75b50"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[†UªRvwi Rgvi Rb¨ bxU cÖ‡`q g~j¨ ms‡hvRb Ki (35+41+43+44)]]>
          </string>
        </textSegment>
      </text>
      <field name="F_17" source="V50" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="20.00000" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_466" arrow="none">
        <geometryInfo x="0.43750" y="20.25000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="20.25000"/>
          <point x="8.06250" y="20.25000"/>
        </points>
      </line>
      <text name="B_455" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="20.25000" width="0.25000"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[51]]>
          </string>
        </textSegment>
      </text>
      <text name="B_467" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="20.25000" width="2.82288"
         height="0.17712"/>
        <visualSettings fillBackgroundColor="r50g75b50"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[bxU cÖ‡`q m¤ú~iK ïé (†UªRvwi Rgvi Rb¨) (37+42)]]>
          </string>
        </textSegment>
      </text>
      <field name="F_69" source="V51" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="20.25000" width="1.62500"
         height="0.25000"/>
      </field>
      <field name="F_49" source="V24" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="20.50000" width="1.62500"
         height="0.25000"/>
      </field>
      <field name="F_48" source="V29" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Tahoma" size="10"/>
        <geometryInfo x="6.00000" y="20.75000" width="1.62500"
         height="0.25000"/>
      </field>
      <line name="B_452" arrow="none">
        <geometryInfo x="0.43750" y="20.75000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="20.75000"/>
          <point x="8.06250" y="20.75000"/>
        </points>
      </line>
      <text name="B_454" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="20.75000" width="3.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[ ‡kl Ki‡gqv‡`i mgvcbx †Ri (m¤ú~iK ïé)]]>
          </string>
        </textSegment>
      </text>
      <text name="B_451" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="20.75000" width="0.25000"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[53]]>
          </string>
        </textSegment>
      </text>
      <line name="B_480" arrow="none">
        <geometryInfo x="0.43750" y="20.50000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="20.50000"/>
          <point x="8.06250" y="20.50000"/>
        </points>
      </line>
      <text name="B_456" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="20.50000" width="3.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[‡kl Ki‡gqv‡`i mgvcbx †Ri (g~j¨ ms‡hvRb Ki)]]>
          </string>
        </textSegment>
      </text>
      <text name="B_205" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="20.50000" width="0.25000"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[52]]>
          </string>
        </textSegment>
      </text>
      <line name="B_201" arrow="none">
        <geometryInfo x="0.43750" y="19.50000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="19.50000"/>
          <point x="8.06250" y="19.50000"/>
        </points>
      </line>
      <text name="B_314" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="19.56250" width="0.25000"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[48]]>
          </string>
        </textSegment>
      </text>
      <text name="B_313" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="19.56250" width="3.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[¯^v¯’¨ myiÿv mviPvR]]>
          </string>
        </textSegment>
      </text>
      <line name="B_195" arrow="none">
        <geometryInfo x="0.43750" y="19.25000" width="7.62500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="19.25000"/>
          <point x="8.06250" y="19.25000"/>
        </points>
      </line>
      <text name="B_312" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.50000" y="19.25000" width="0.25000"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[47]]>
          </string>
        </textSegment>
      </text>
      <text name="B_311" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="19.31250" width="3.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[Z_¨ cÖhyw³ Dbœqb mviPvR©]]>
          </string>
        </textSegment>
      </text>
      <line name="B_464" arrow="none">
        <geometryInfo x="5.25000" y="19.25000" width="0.00000"
         height="1.75000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="5.25000" y="19.25000"/>
          <point x="5.25000" y="21.00000"/>
        </points>
      </line>
      <line name="B_465" arrow="none">
        <geometryInfo x="6.00000" y="19.25000" width="0.00000"
         height="1.75000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="6.00000" y="19.25000"/>
          <point x="6.00000" y="21.00000"/>
        </points>
      </line>
      <rectangle name="B_277">
        <geometryInfo x="0.43750" y="19.00000" width="7.62500"
         height="2.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="19.00000"/>
          <point x="7.62500" y="2.00000"/>
        </points>
      </rectangle>
      <frame name="M_34">
        <geometryInfo x="0.43750" y="21.25000" width="7.62500"
         height="0.25000"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
      </frame>
      <frame name="M_32">
        <geometryInfo x="0.43750" y="21.00000" width="7.62500"
         height="1.50000"/>
        <visualSettings fillBackgroundColor="r75g75b100" linePattern="solid"
         lineForegroundColor="gray92"/>
        <text name="B_185" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="0.43750" y="21.00000" width="7.62500"
           height="0.25000"/>
          <visualSettings fillPattern="transparent"
           fillBackgroundColor="r50g100b100" linePattern="solid"
           lineForegroundColor="gray92"/>
          <textSegment>
            <font face="SutonnyMJ" size="14"/>
            <string>
            <![CDATA[Ask-8 : cyivZb PjwZ wnmv‡ei mgš^q]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="15" bold="yes"/>
            <string>
            <![CDATA[ ]]>
            </string>
          </textSegment>
        </text>
        <line name="B_182" arrow="none">
          <geometryInfo x="1.93750" y="22.00000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="22.00000"/>
            <point x="8.06250" y="22.00000"/>
          </points>
        </line>
        <line name="B_181" arrow="none">
          <geometryInfo x="0.43750" y="21.75000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="21.75000"/>
            <point x="8.06250" y="21.75000"/>
          </points>
        </line>
        <line name="B_178" arrow="none">
          <geometryInfo x="1.93750" y="22.25000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="22.25000"/>
            <point x="8.06250" y="22.25000"/>
          </points>
        </line>
        <field name="F_41" source="V52" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.00000" y="21.50000" width="1.62500"
           height="0.25000"/>
        </field>
        <field name="F_40" source="V53" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.00000" y="21.75000" width="1.62500"
           height="0.25000"/>
        </field>
        <field name="F_39" source="V54" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.00000" y="22.00000" width="1.62500"
           height="0.25000"/>
        </field>
        <line name="B_177" arrow="none">
          <geometryInfo x="0.43750" y="22.00000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="22.00000"/>
            <point x="8.06250" y="22.00000"/>
          </points>
        </line>
        <line name="B_176" arrow="none">
          <geometryInfo x="0.56250" y="22.25000" width="7.50000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.56250" y="22.25000"/>
            <point x="8.06250" y="22.25000"/>
          </points>
        </line>
        <text name="B_173" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.40625" y="21.50000" width="0.25000"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[54]]>
            </string>
          </textSegment>
        </text>
        <text name="B_172" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.40625" y="21.75000" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[55]]>
            </string>
          </textSegment>
        </text>
        <text name="B_174" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="21.50000" width="2.81250"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[g~mK 18.6 Gi †Ri (g~mK) [wewa 118(5)]           
]]>
            </string>
          </textSegment>
        </text>
        <line name="B_226" arrow="none">
          <geometryInfo x="1.93750" y="21.50000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="21.50000"/>
            <point x="8.06250" y="21.50000"/>
          </points>
        </line>
        <line name="B_224" arrow="none">
          <geometryInfo x="0.50000" y="21.50000" width="7.43750"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.50000" y="21.50000"/>
            <point x="7.93750" y="21.50000"/>
          </points>
        </line>
        <text name="B_159" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.56250" y="21.25000" width="1.68750"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[AvB‡Ug]]>
            </string>
          </textSegment>
        </text>
        <text name="B_184" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.37500" y="21.25000" width="0.37500"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[‡bvU ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_180" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="6.37500" y="21.25000" width="0.93750"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[cwigvY]]>
            </string>
          </textSegment>
        </text>
        <text name="B_186" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="21.75000" width="2.87500"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[g~mK 18.6 Gi †Ri (m¤ú~iK ïé ) [wewa 118(5)] 
]]>
            </string>
          </textSegment>
        </text>
        <text name="B_179" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="22.00000" width="4.06250"
           height="0.37500"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[‡bvU 54 n‡Z nªvmKvix mgš^q (‡bvU 34 Gi m‡e©v”P 10% )     
]]>
            </string>
          </textSegment>
        </text>
        <text name="B_63" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.40625" y="22.00000" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[56]]>
            </string>
          </textSegment>
        </text>
        <line name="B_322" arrow="none">
          <geometryInfo x="1.93750" y="22.25000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="22.25000"/>
            <point x="8.06250" y="22.25000"/>
          </points>
        </line>
        <line name="B_321" arrow="none">
          <geometryInfo x="1.93750" y="22.50000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="22.50000"/>
            <point x="8.06250" y="22.50000"/>
          </points>
        </line>
        <field name="F_68" source="v55" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.00000" y="22.25000" width="1.62500"
           height="0.25000"/>
          <advancedLayout formatTrigger="f_68formattrigger"/>
        </field>
        <line name="B_320" arrow="none">
          <geometryInfo x="0.43750" y="22.25000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="22.25000"/>
            <point x="8.06250" y="22.25000"/>
          </points>
        </line>
        <line name="B_319" arrow="none">
          <geometryInfo x="0.56250" y="22.50000" width="7.50000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.56250" y="22.50000"/>
            <point x="8.06250" y="22.50000"/>
          </points>
        </line>
        <text name="B_316" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="22.25000" width="3.93750"
           height="0.25000"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[‡bvU 55 n‡Z nªvmKvix mgš^q (†bvU 36 Gi m‡e©v”P 10%)   
]]>
            </string>
          </textSegment>
        </text>
        <text name="B_315" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.40625" y="22.25000" width="0.28125"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[57]]>
            </string>
          </textSegment>
        </text>
        <line name="B_329" arrow="none">
          <geometryInfo x="1.93750" y="22.50000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="22.50000"/>
            <point x="8.06250" y="22.50000"/>
          </points>
        </line>
        <line name="B_328" arrow="none">
          <geometryInfo x="0.56250" y="22.50000" width="7.50000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.56250" y="22.50000"/>
            <point x="8.06250" y="22.50000"/>
          </points>
        </line>
        <line name="B_327" arrow="none">
          <geometryInfo x="1.93750" y="22.50000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="22.50000"/>
            <point x="8.06250" y="22.50000"/>
          </points>
        </line>
        <line name="B_325" arrow="none">
          <geometryInfo x="0.43750" y="22.50000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="22.50000"/>
            <point x="8.06250" y="22.50000"/>
          </points>
        </line>
        <line name="B_391" arrow="none">
          <geometryInfo x="5.25000" y="21.25000" width="0.00000"
           height="1.25000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.25000" y="21.25000"/>
            <point x="5.25000" y="22.50000"/>
          </points>
        </line>
        <line name="B_405" arrow="none">
          <geometryInfo x="6.00000" y="21.25000" width="0.00000"
           height="1.25000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="6.00000" y="21.25000"/>
            <point x="6.00000" y="22.50000"/>
          </points>
        </line>
        <line name="B_20" arrow="none">
          <geometryInfo x="7.68750" y="21.50000" width="0.00000"
           height="1.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="7.68750" y="21.50000"/>
            <point x="7.68750" y="22.50000"/>
          </points>
        </line>
        <text name="B_458" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.68750" y="21.56250" width="0.37500"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_468" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.68750" y="21.75000" width="0.37500"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_469" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.68750" y="22.00000" width="0.37500"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_470" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.68750" y="22.25000" width="0.37500"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_175" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.31250" y="21.25000" width="0.62500"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[mvedg© bs ]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <frame name="M_39">
        <geometryInfo x="0.43750" y="22.50000" width="7.62500"
         height="2.31250"/>
        <visualSettings fillBackgroundColor="r75g75b100" linePattern="solid"/>
        <frame name="M_40">
          <geometryInfo x="0.43750" y="22.75000" width="7.62500"
           height="0.25000"/>
          <visualSettings fillPattern="transparent"
           fillBackgroundColor="gray12" linePattern="solid"/>
          <text name="B_331" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.68750" y="22.75000" width="1.68750"
             height="0.19788"/>
            <textSegment>
              <font face="SutonnyMJ" size="12" bold="yes"/>
              <string>
              <![CDATA[AvB‡Ug]]>
              </string>
            </textSegment>
          </text>
          <text name="B_332" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="3.18750" y="22.81250" width="0.37500"
             height="0.16663"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[‡bvU ]]>
              </string>
            </textSegment>
          </text>
          <text name="B_341" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="4.06250" y="22.81250" width="0.80212"
             height="0.17712"/>
            <visualSettings fillBackgroundColor="r75g75b100"
             lineForegroundColor="gray92"/>
            <textSegment>
              <font face="SutonnyMJ" size="12"/>
              <string>
              <![CDATA[A_©‰bwZK †KvW]]>
              </string>
            </textSegment>
          </text>
          <text name="B_343" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.50000" y="22.81250" width="0.93750"
             height="0.16663"/>
            <textSegment>
              <font face="SutonnyMJ" size="0"/>
              <string>
              <![CDATA[cwigvY]]>
              </string>
            </textSegment>
          </text>
          <text name="B_345" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="7.37500" y="22.75000" width="0.62500"
             height="0.18750"/>
            <textSegment>
              <font face="SutonnyMJ" size="12"/>
              <string>
              <![CDATA[mvedg© bs ]]>
              </string>
            </textSegment>
          </text>
          <line name="B_366" arrow="none">
            <geometryInfo x="0.43750" y="23.00000" width="7.62500"
             height="0.00000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.43750" y="23.00000"/>
              <point x="8.06250" y="23.00000"/>
            </points>
          </line>
          <line name="B_367" arrow="none">
            <geometryInfo x="0.43750" y="22.75000" width="7.62500"
             height="0.00000"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.43750" y="22.75000"/>
              <point x="8.06250" y="22.75000"/>
            </points>
          </line>
        </frame>
        <text name="B_225" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="23.00000" width="2.56250"
           height="0.17712"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[eZ©gvb Ki‡gqv‡` cwi‡kvwaZ †gvU g~mK]]>
            </string>
          </textSegment>
        </text>
        <text name="B_333" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="23.25000" width="2.62500"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[eZ©gvb Ki‡gqv‡` cwi‡kvwaZ †gvU m¤ú~iK ïé]]>
            </string>
          </textSegment>
        </text>
        <text name="B_334" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="23.56250" width="0.62500"
           height="0.17712"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[AveMvix ïé]]>
            </string>
          </textSegment>
        </text>
        <text name="B_335" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="23.81250" width="1.25000"
           height="0.17712"/>
          <visualSettings fillBackgroundColor="r75g75b100"
           lineForegroundColor="gray92"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[Dbœqb mviPvR©]]>
            </string>
          </textSegment>
        </text>
        <text name="B_336" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="24.06250" width="1.45837"
           height="0.17712"/>
          <visualSettings fillBackgroundColor="r75g75b100"
           lineForegroundColor="gray92"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[Z_¨ cÖhyw³ Dbœqb mviPvR©]]>
            </string>
          </textSegment>
        </text>
        <text name="B_337" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="24.31250" width="0.97913"
           height="0.17712"/>
          <visualSettings fillBackgroundColor="r75g75b100"
           lineForegroundColor="gray92"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[¯^v¯’¨ myiÿv mviPvR]]>
            </string>
          </textSegment>
        </text>
        <text name="B_338" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="24.56250" width="1.15625"
           height="0.17712"/>
          <visualSettings fillBackgroundColor="r75g75b100"
           lineForegroundColor="gray92"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[cwi‡ek myiÿv mviPvR]]>
            </string>
          </textSegment>
        </text>
        <line name="B_339" arrow="none">
          <geometryInfo x="3.06250" y="22.75000" width="0.00000"
           height="2.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="3.06250" y="22.75000"/>
            <point x="3.06250" y="24.75000"/>
          </points>
        </line>
        <line name="B_340" arrow="none">
          <geometryInfo x="3.62500" y="22.75000" width="0.00000"
           height="2.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="3.62500" y="22.75000"/>
            <point x="3.62500" y="24.75000"/>
          </points>
        </line>
        <line name="B_342" arrow="none">
          <geometryInfo x="5.93750" y="22.75000" width="0.00000"
           height="2.06250"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.93750" y="22.75000"/>
            <point x="5.93750" y="24.81250"/>
          </points>
        </line>
        <line name="B_344" arrow="none">
          <geometryInfo x="7.68750" y="23.00000" width="0.00000"
           height="1.81250"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="7.68750" y="23.00000"/>
            <point x="7.68750" y="24.81250"/>
          </points>
        </line>
        <line name="B_346" arrow="none">
          <geometryInfo x="0.43750" y="23.25000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="23.25000"/>
            <point x="8.06250" y="23.25000"/>
          </points>
        </line>
        <line name="B_347" arrow="none">
          <geometryInfo x="0.43750" y="23.56250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="23.56250"/>
            <point x="8.06250" y="23.56250"/>
          </points>
        </line>
        <line name="B_348" arrow="none">
          <geometryInfo x="0.43750" y="23.81250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="23.81250"/>
            <point x="8.06250" y="23.81250"/>
          </points>
        </line>
        <line name="B_349" arrow="none">
          <geometryInfo x="0.43750" y="24.06250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="24.06250"/>
            <point x="8.06250" y="24.06250"/>
          </points>
        </line>
        <line name="B_350" arrow="none">
          <geometryInfo x="0.43750" y="24.31250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="24.31250"/>
            <point x="8.06250" y="24.31250"/>
          </points>
        </line>
        <line name="B_351" arrow="none">
          <geometryInfo x="0.43750" y="24.56250" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="24.56250"/>
            <point x="8.06250" y="24.56250"/>
          </points>
        </line>
        <text name="B_352" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.15625" y="23.06250" width="0.28125"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[58]]>
            </string>
          </textSegment>
        </text>
        <text name="B_353" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.15625" y="23.31250" width="0.28125"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[59]]>
            </string>
          </textSegment>
        </text>
        <text name="B_354" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.15625" y="23.62500" width="0.28125"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[60]]>
            </string>
          </textSegment>
        </text>
        <text name="B_355" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.15625" y="23.87500" width="0.28125"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[61]]>
            </string>
          </textSegment>
        </text>
        <text name="B_356" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.15625" y="24.12500" width="0.28125"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[62]]>
            </string>
          </textSegment>
        </text>
        <text name="B_357" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.15625" y="24.37500" width="0.28125"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[63]]>
            </string>
          </textSegment>
        </text>
        <text name="B_358" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.15625" y="24.62500" width="0.28125"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[64]]>
            </string>
          </textSegment>
        </text>
        <text name="B_359" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.75000" y="23.02087" width="0.31250"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_360" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.75000" y="23.31250" width="0.31250"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_361" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.75000" y="23.58337" width="0.31250"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_362" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.75000" y="23.87500" width="0.31250"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_363" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.75000" y="24.14587" width="0.31250"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_364" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.75000" y="24.33337" width="0.31250"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_365" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.75000" y="24.62500" width="0.31250"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[Q ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_330" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="0.43750" y="22.50000" width="7.62500"
           height="0.25000"/>
          <visualSettings fillPattern="transparent"
           fillBackgroundColor="r50g100b100" linePattern="solid"/>
          <textSegment>
            <font face="SutonnyMJ" size="15" bold="yes"/>
            <string>
            <![CDATA[Ask-9 : Ki cwi‡kv‡ai Zdwmj (†UªRvix Rgv)]]>
            </string>
          </textSegment>
        </text>
        <text name="B_368" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.78125" y="23.00000" width="1.50000"
           height="0.22913"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[1/1133/0015/0311]]>
            </string>
          </textSegment>
        </text>
        <text name="B_369" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.79688" y="23.25000" width="1.46875"
           height="0.22913"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[1/1133/0020/0711]]>
            </string>
          </textSegment>
        </text>
        <text name="B_370" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.77087" y="23.56250" width="1.52087"
           height="0.22913"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[1/1133/0020/0601]]>
            </string>
          </textSegment>
        </text>
        <text name="B_371" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.77087" y="23.81250" width="1.52087"
           height="0.22913"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[1/1103/0020/2225]]>
            </string>
          </textSegment>
        </text>
        <text name="B_372" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.79175" y="24.06250" width="1.47913"
           height="0.22913"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[1/1103/0020/2214]]>
            </string>
          </textSegment>
        </text>
        <text name="B_373" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.78125" y="24.31250" width="1.50000"
           height="0.22913"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[1/1103/0020/2212]]>
            </string>
          </textSegment>
        </text>
        <text name="B_374" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.75000" y="24.56250" width="1.56250"
           height="0.22913"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[1/1103/0020/2213]]>
            </string>
          </textSegment>
        </text>
        <field name="F_71" source="V58NEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.93750" y="23.00000" width="1.68750"
           height="0.25000"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
        </field>
        <field name="F_72" source="V59NEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.93750" y="23.25000" width="1.68750"
           height="0.31250"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
        </field>
        <field name="F_100" source="CF_203" minWidowLines="1" spacing="0"
         alignment="end">
          <font face="SutonnyMJ" size="12"/>
          <geometryInfo x="5.93750" y="23.56250" width="1.68750"
           height="0.25000"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
        </field>
        <field name="F_101" source="CF_204" minWidowLines="1" spacing="0"
         alignment="end">
          <font face="SutonnyMJ" size="12"/>
          <geometryInfo x="5.93750" y="23.81250" width="1.68750"
           height="0.25000"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
        </field>
        <field name="F_102" source="CF_205" minWidowLines="1" spacing="0"
         alignment="end">
          <font face="SutonnyMJ" size="12"/>
          <geometryInfo x="5.93750" y="24.06250" width="1.68750"
           height="0.25000"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
        </field>
        <field name="F_103" source="CF_206" minWidowLines="1" spacing="0"
         alignment="end">
          <font face="SutonnyMJ" size="12"/>
          <geometryInfo x="5.93750" y="24.31250" width="1.68750"
           height="0.25000"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
        </field>
        <field name="F_104" source="CF_207" minWidowLines="1" spacing="0"
         alignment="end">
          <font face="SutonnyMJ" size="12"/>
          <geometryInfo x="5.93750" y="24.56250" width="1.68750"
           height="0.25000"/>
          <visualSettings fillBackgroundColor="r75g75b100"/>
        </field>
      </frame>
      <text name="B_197" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="24.81250" width="7.62500"
         height="0.18750"/>
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray92"/>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[Ask-10 : mgvcbx †Ri (cieZ©x Ki †gqv‡`i cÖviw¤¢K †Ri )]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_31">
        <geometryInfo x="0.43750" y="25.00000" width="7.62500"
         height="0.25000"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
      </frame>
      <frame name="M_33">
        <geometryInfo x="0.43750" y="25.00000" width="7.62500"
         height="0.75000"/>
        <visualSettings fillBackgroundColor="gray8" linePattern="solid"
         lineForegroundColor="gray92"/>
        <text name="B_407" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="0.43750" y="25.06250" width="4.81250"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[AvB‡Ug]]>
            </string>
          </textSegment>
        </text>
        <text name="B_406" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.87500" y="25.00000" width="0.33337"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[‡bvU ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_189" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="6.00000" y="25.00000" width="2.06250"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[cwigvY]]>
            </string>
          </textSegment>
        </text>
        <line name="B_198" arrow="none">
          <geometryInfo x="1.93750" y="25.25000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="25.25000"/>
            <point x="8.06250" y="25.25000"/>
          </points>
        </line>
        <field name="F_42" source="V62" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.25000" y="25.25000" width="1.75000"
           height="0.25000"/>
          <advancedLayout formatTrigger="f_42formattrigger"/>
        </field>
        <line name="B_196" arrow="none">
          <geometryInfo x="0.43750" y="25.25000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="25.25000"/>
            <point x="8.06250" y="25.25000"/>
          </points>
        </line>
        <text name="B_194" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.87500" y="25.25000" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[65]]>
            </string>
          </textSegment>
        </text>
        <text name="B_193" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="25.25000" width="5.00000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[mgvcbx †Ri (g~j¨ ms‡hvRb Ki) [58-(50+67)+ widv‡Ûi cwigvb hv Aby‡gv`b Kiv nqwb]]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[
]]>
            </string>
          </textSegment>
        </text>
        <line name="B_410" arrow="none">
          <geometryInfo x="1.93750" y="25.50000" width="6.12500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="1.93750" y="25.50000"/>
            <point x="8.06250" y="25.50000"/>
          </points>
        </line>
        <field name="F_75" source="V63" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="6.25000" y="25.50000" width="1.75000"
           height="0.25000"/>
          <visualSettings fillBackgroundColor="green"/>
        </field>
        <line name="B_409" arrow="none">
          <geometryInfo x="0.43750" y="25.50000" width="7.62500"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.43750" y="25.50000"/>
            <point x="8.06250" y="25.50000"/>
          </points>
        </line>
        <text name="B_408" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.87500" y="25.50000" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[66]]>
            </string>
          </textSegment>
        </text>
        <text name="B_200" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="25.50000" width="5.06250"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[mgvcbx †Ri (m¤ú~iK ïé) [59-(51+68)+ widv‡Ûi cwigvb hv Aby‡gv`b Kiv nqwb]]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[
]]>
            </string>
          </textSegment>
        </text>
        <line name="B_199" arrow="none">
          <geometryInfo x="0.56250" y="25.75000" width="7.50000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.56250" y="25.75000"/>
            <point x="8.06250" y="25.75000"/>
          </points>
        </line>
        <line name="B_478" arrow="none">
          <geometryInfo x="5.68750" y="25.00000" width="0.00000"
           height="0.75000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.68750" y="25.00000"/>
            <point x="5.68750" y="25.75000"/>
          </points>
        </line>
        <line name="B_479" arrow="none">
          <geometryInfo x="6.25000" y="25.00000" width="0.00000"
           height="0.75000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="6.25000" y="25.00000"/>
            <point x="6.25000" y="25.75000"/>
          </points>
        </line>
        <line name="B_481" arrow="none">
          <geometryInfo x="0.50000" y="25.00000" width="7.56250"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.50000" y="25.00000"/>
            <point x="8.06250" y="25.00000"/>
          </points>
        </line>
      </frame>
      <text name="B_499" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="25.75000" width="7.62500"
         height="0.18750"/>
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray92"/>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[Ask-11: ‡diZ  ]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_25">
        <geometryInfo x="0.43750" y="25.93750" width="7.62500"
         height="0.31250"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray8"
         linePattern="solid"/>
        <rectangle name="B_497">
          <geometryInfo x="5.75000" y="26.00000" width="0.50000"
           height="0.18750"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="5.75000" y="26.00000"/>
            <point x="0.50000" y="0.18750"/>
          </points>
        </rectangle>
        <rectangle name="B_496">
          <geometryInfo x="6.87500" y="26.00000" width="0.50000"
           height="0.18750"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="6.87500" y="26.00000"/>
            <point x="0.50000" y="0.18750"/>
          </points>
        </rectangle>
        <text name="B_495" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="6.43750" y="26.00000" width="0.23962"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[ n¨uv]]>
            </string>
          </textSegment>
        </text>
        <text name="B_494" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="7.50000" y="26.00000" width="0.23962"
           height="0.19788"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[ bv ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_188" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.18750" y="25.93750" width="0.33337"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[‡bvU ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_323" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="4.25000" y="25.93750" width="0.39587"
           height="0.17712"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[AvB‡Ug]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <frame name="M_24">
        <geometryInfo x="0.43750" y="26.25000" width="7.62500"
         height="0.43750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_190" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.31250" y="26.25000" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[67]]>
            </string>
          </textSegment>
        </text>
        <text name="B_191" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="5.31250" y="26.43750" width="0.25000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[68]]>
            </string>
          </textSegment>
        </text>
        <line name="B_317" arrow="none">
          <geometryInfo x="3.31250" y="26.43750" width="4.75000"
           height="0.00000"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="3.31250" y="26.43750"/>
            <point x="8.06250" y="26.43750"/>
          </points>
        </line>
        <text name="B_326" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.31250" y="26.50000" width="1.87500"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[`vexK…Z ‡di‡Zi cwigvb (m¤úyiK ïé)]]>
            </string>
          </textSegment>
        </text>
        <text name="B_318" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="3.37500" y="26.25000" width="1.81250"
           height="0.31250"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[`vexK…Z ‡di‡Zi cwigvb (f¨vU)]]>
            </string>
          </textSegment>
        </text>
        <text name="B_324" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.50000" y="26.31250" width="2.75000"
           height="0.16663"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[Avwg mgvcbx †R‡i D‡jøwLZ A_© †dir MÖn‡b B”Q‚K| ]]>
            </string>
          </textSegment>
        </text>
        <field name="F_73" source="V_67NWE" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.68750" y="26.25000" width="2.31250"
           height="0.18750"/>
        </field>
        <field name="F_74" source="V_68NEW" minWidowLines="1"
         formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="5.68750" y="26.43750" width="2.31250"
           height="0.25000"/>
        </field>
      </frame>
      <frame name="M_23">
        <geometryInfo x="0.43750" y="26.68750" width="7.62500"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_493" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="0.43750" y="26.68750" width="7.62500"
           height="0.18750"/>
          <visualSettings fillPattern="transparent"
           fillBackgroundColor="r50g100b100" linePattern="solid"
           lineForegroundColor="gray92"/>
          <textSegment>
            <font face="SutonnyMJ" size="0"/>
            <string>
            <![CDATA[Ask-12: †Nvlbv ]]>
            </string>
          </textSegment>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[ ]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <frame name="M_22">
        <geometryInfo x="0.43750" y="26.87500" width="7.62500"
         height="0.43750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_492" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.56250" y="26.87500" width="7.50000"
           height="0.43750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12"/>
            <string>
            <![CDATA[Avwg †Nvlbv Kwi‡ZwQ †h, GB `vwjc‡Î cÖ`Ë Z_¨ m‡ev©Zfv‡e m¤úyY© mZ¨ I wbfz©j| ‡Kvb Am¤úyY© ev AmZ¨ Z‡_¨i Rb¨ gyj¨ ms‡hvRb Ki I m¤úyiK ïé AvBb 2012 A_ev AvcvZZ ejer GmsµvšÍ †h†Kvb AvB‡bi AvIZvq `Ûbxq Aciv‡a Acivax ne| ]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <frame name="M_20">
        <geometryInfo x="0.43750" y="27.31250" width="4.75000"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_305" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="1.81250" y="27.31250" width="0.06250"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[:]]>
            </string>
          </textSegment>
        </text>
        <field name="F_95" source="CF_emp" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="1.87500" y="27.31250" width="3.25000"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
        </field>
      </frame>
      <frame name="M_19">
        <geometryInfo x="0.43750" y="27.50000" width="4.75000"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_288" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="1.81250" y="27.50000" width="0.06250"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[:]]>
            </string>
          </textSegment>
        </text>
        <field name="F_58" source="CF_desig" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="1.87500" y="27.50000" width="3.25000"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
        </field>
      </frame>
      <frame name="M_15">
        <geometryInfo x="0.43750" y="27.68750" width="4.75000"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_285" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="1.81250" y="27.68750" width="0.06250"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[:]]>
            </string>
          </textSegment>
        </text>
        <field name="F_56" source="CF_phone" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="1.87500" y="27.68750" width="3.25000"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
        </field>
      </frame>
      <frame name="M_14">
        <geometryInfo x="0.43750" y="27.87500" width="4.75000"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_284" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="1.81250" y="27.87500" width="0.06250"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[:]]>
            </string>
          </textSegment>
        </text>
        <field name="F_53" source="CF_nid" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="10"/>
          <geometryInfo x="1.87500" y="27.87500" width="3.25000"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
        </field>
      </frame>
      <frame name="M_13">
        <geometryInfo x="0.43750" y="28.06250" width="4.75000"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_376" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="0.56250" y="28.06250" width="1.12500"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[B‡gBj ]]>
            </string>
          </textSegment>
        </text>
        <text name="B_279" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="1.81250" y="28.06250" width="0.06250"
           height="0.18750"/>
          <textSegment>
            <font face="SutonnyMJ" size="12" bold="yes"/>
            <string>
            <![CDATA[:]]>
            </string>
          </textSegment>
        </text>
        <field name="F_52" source="CF_email" minWidowLines="1" spacing="0"
         alignment="start">
          <font face="Tahoma" size="8"/>
          <geometryInfo x="1.87500" y="28.06250" width="3.25000"
           height="0.18750"/>
          <generalLayout verticalElasticity="expand"/>
        </field>
      </frame>
      <text name="B_378" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="27.87500" width="1.25000"
         height="0.19788"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[RvZxq cwiPqcÎ b¤^i]]>
          </string>
        </textSegment>
      </text>
      <text name="B_377" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="27.68750" width="1.12500"
         height="0.19788"/>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[‡gvevBj b¤^i ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_379" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="27.50000" width="1.12500"
         height="0.19788"/>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[c`we ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_380" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="27.31250" width="1.12500"
         height="0.19788"/>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[bvg ]]>
          </string>
        </textSegment>
      </text>
      <rectangle name="B_306">
        <geometryInfo x="5.18750" y="27.31250" width="2.87500"
         height="0.75000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="5.18750" y="27.31250"/>
          <point x="2.87500" y="0.75000"/>
        </points>
      </rectangle>
      <frame name="M_12">
        <geometryInfo x="5.18750" y="28.06250" width="2.87500"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <text name="B_375" minWidowLines="1">
          <textSettings spacing="0"/>
          <geometryInfo x="6.37500" y="28.06250" width="0.68750"
           height="0.12500"/>
          <textSegment>
            <font face="SutonnyMJ" size="10"/>
            <string>
            <![CDATA[¯^vÿi]]>
            </string>
          </textSegment>
        </text>
      </frame>
      <line name="B_171" arrow="none">
        <geometryInfo x="5.18750" y="25.93750" width="0.00000"
         height="0.75000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="5.18750" y="25.93750"/>
          <point x="5.18750" y="26.68750"/>
        </points>
      </line>
      <line name="B_183" arrow="none">
        <geometryInfo x="5.68750" y="25.93750" width="0.00000"
         height="0.75000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="5.68750" y="25.93750"/>
          <point x="5.68750" y="26.68750"/>
        </points>
      </line>
      <line name="B_192" arrow="none">
        <geometryInfo x="3.31250" y="25.93750" width="0.00000"
         height="0.75000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.31250" y="25.93750"/>
          <point x="3.31250" y="26.68750"/>
        </points>
      </line>
      <text name="B_308" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="5.25000" y="18.50000" width="0.75000"
         height="0.18750"/>
        <visualSettings linePattern="solid"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[45]]>
          </string>
        </textSegment>
      </text>
      <text name="B_307" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="18.50000" width="3.18750"
         height="0.16663"/>
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[AveMvix ïé]]>
          </string>
        </textSegment>
      </text>
      <line name="B_412" arrow="none">
        <geometryInfo x="5.25000" y="15.06250" width="0.00000"
         height="3.43750"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="5.25000" y="15.06250"/>
          <point x="5.25000" y="18.50000"/>
        </points>
      </line>
      <rectangle name="B_268">
        <geometryInfo x="0.43750" y="15.06250" width="7.62500"
         height="3.62500"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="15.06250"/>
          <point x="7.62500" y="3.62500"/>
        </points>
      </rectangle>
      <text name="B_134" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="0.43750" y="13.00000" width="7.62500"
         height="0.25000"/>
        <visualSettings fillPattern="transparent"
         fillBackgroundColor="r50g100b100" linePattern="solid"
         lineForegroundColor="gray88"/>
        <textSegment>
          <font face="SutonnyMJ" size="15" bold="yes"/>
          <string>
          <![CDATA[Ask-6t n«vmKvix mgš^q (g~j¨ ms‡hvRb Ki )]]>
          </string>
        </textSegment>
      </text>
      <frame name="M_26">
        <geometryInfo x="0.43750" y="13.25000" width="7.62500"
         height="0.25000"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
      </frame>
      <line name="B_133" arrow="none">
        <geometryInfo x="1.93750" y="14.00000" width="6.12500"
         height="0.00000"/>
        <visualSettings linePattern="solid"/>
        <points>
          <point x="1.93750" y="14.00000"/>
          <point x="8.06250" y="14.00000"/>
        </points>
      </line>
      <frame name="M_37">
        <geometryInfo x="0.43750" y="14.56250" width="7.62500"
         height="0.25000"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray12"/>
      </frame>
      <text name="B_136" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50000" y="14.62500" width="3.38538"
         height="0.26038"/>
        <textSegment>
          <font face="SutonnyMJ" size="12" bold="yes"/>
          <string>
          <![CDATA[‡gvU n«vmKvix mgš^q  (29+30+31+32)]]>
          </string>
        </textSegment>
      </text>
      <line name="B_243" arrow="none">
        <geometryInfo x="5.62500" y="7.56250" width="0.00000" height="1.87500"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="5.62500" y="7.56250"/>
          <point x="5.62500" y="9.43750"/>
        </points>
      </line>
      <line name="B_245" arrow="none">
        <geometryInfo x="2.37500" y="7.56250" width="0.00000" height="0.93750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="2.37500" y="7.56250"/>
          <point x="2.37500" y="8.50000"/>
        </points>
      </line>
      <line name="B_459" arrow="none">
        <geometryInfo x="3.37500" y="7.56250" width="0.00000" height="0.93750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.37500" y="7.56250"/>
          <point x="3.37500" y="8.50000"/>
        </points>
      </line>
      <line name="B_242" arrow="none">
        <geometryInfo x="3.93750" y="7.56250" width="0.00000" height="1.87500"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.93750" y="7.56250"/>
          <point x="3.93750" y="9.43750"/>
        </points>
      </line>
      <text name="B_420" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.56250" y="4.06250" width="0.50000" height="0.12500"
        />
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[K]]>
          </string>
        </textSegment>
      </text>
      <line name="B_39" arrow="none">
        <geometryInfo x="3.37500" y="3.81250" width="0.00000" height="2.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.37500" y="3.81250"/>
          <point x="3.37500" y="6.25000"/>
        </points>
      </line>
      <line name="B_40" arrow="none">
        <geometryInfo x="3.93750" y="3.81250" width="0.00000" height="2.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.93750" y="3.81250"/>
          <point x="3.93750" y="6.25000"/>
        </points>
      </line>
      <line name="B_42" arrow="none">
        <geometryInfo x="5.25000" y="3.81250" width="0.00000" height="2.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="5.25000" y="3.81250"/>
          <point x="5.25000" y="6.25000"/>
        </points>
      </line>
      <line name="B_44" arrow="none">
        <geometryInfo x="6.31250" y="3.81250" width="0.00000" height="2.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="6.31250" y="3.81250"/>
          <point x="6.31250" y="6.25000"/>
        </points>
      </line>
      <line name="B_202" arrow="none">
        <geometryInfo x="7.56250" y="3.81250" width="0.00000" height="2.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="7.56250" y="3.81250"/>
          <point x="7.56250" y="6.25000"/>
        </points>
      </line>
      <text name="B_222" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="3.25000" width="2.68750" height="0.18750"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(4) ‡c‡ki ZvwiL]]>
          </string>
        </textSegment>
      </text>
      <field name="F_DATE" source="CurrentDate" minWidowLines="1"
       formatMask="DD-MM-RR" spacing="0" alignment="start">
        <font face="Tahoma" size="10" bold="yes"/>
        <geometryInfo x="4.50000" y="3.25000" width="2.06250" height="0.25000"
        />
        <advancedLayout printObjectOnPage="firstPage"
         basePrintingOn="anchoringObject"/>
      </field>
      <text name="B_14" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="5.68750" y="1.81250" width="0.18750" height="0.27087"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[/]]>
          </string>
        </textSegment>
      </text>
      <text name="B_248" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="4.25000" y="2.25000" width="2.43750" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(L)  ‡`wi‡Z cÖ`Ë `vwLjcÎ (aviv-65) ]]>
          </string>
        </textSegment>
      </text>
      <line name="B_261" arrow="none">
        <geometryInfo x="0.43750" y="1.50000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="1.50000"/>
          <point x="8.06250" y="1.50000"/>
        </points>
      </line>
      <text name="B_213" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.68750" y="1.75000" width="0.07288" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_8" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="0.25000" width="2.62500" height="0.19788"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(1) e¨emvq mbv³KiY msL¨v (B-web) ]]>
          </string>
        </textSegment>
      </text>
      <line name="B_5" arrow="none">
        <geometryInfo x="0.43750" y="0.50000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="0.50000"/>
          <point x="8.06250" y="0.50000"/>
        </points>
      </line>
      <line name="B_3" arrow="none">
        <geometryInfo x="3.37500" y="0.25000" width="0.00000" height="1.25000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="3.37500" y="0.25000"/>
          <point x="3.37500" y="1.50000"/>
        </points>
      </line>
      <line name="B_60" arrow="none">
        <geometryInfo x="0.43750" y="3.81250" width="0.00000" height="2.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="3.81250"/>
          <point x="0.43750" y="6.25000"/>
        </points>
      </line>
      <text name="B_210" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.68750" y="0.18750" width="0.07288" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_211" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.68750" y="0.43750" width="0.07288" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_19" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.68750" y="0.75000" width="0.07288" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_21" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="0.75000" width="2.43750" height="0.25000"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(3) Ki`vZvi wVKvbv]]>
          </string>
        </textSegment>
      </text>
      <text name="B_27" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="1.00000" width="2.43750" height="0.31250"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(4) e¨emvi cÖK…wZ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_215" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="0.56250" y="1.25000" width="2.43750" height="0.31250"
        />
        <textSegment>
          <font face="SutonnyMJ" size="12"/>
          <string>
          <![CDATA[(5) A_©‰bwZK Kvh©µg Gi cÖK…wZ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_234" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.68750" y="1.00000" width="0.07288" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[t]]>
          </string>
        </textSegment>
      </text>
      <text name="B_235" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="3.68750" y="1.25000" width="0.07288" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[t]]>
          </string>
        </textSegment>
      </text>
      <line name="B_236" arrow="none">
        <geometryInfo x="0.43750" y="0.75000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="0.75000"/>
          <point x="8.06250" y="0.75000"/>
        </points>
      </line>
      <line name="B_237" arrow="none">
        <geometryInfo x="0.43750" y="1.00000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="1.00000"/>
          <point x="8.06250" y="1.00000"/>
        </points>
      </line>
      <line name="B_238" arrow="none">
        <geometryInfo x="0.43750" y="1.25000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="1.25000"/>
          <point x="8.06250" y="1.25000"/>
        </points>
      </line>
      <line name="B_259" arrow="none">
        <geometryInfo x="8.06250" y="3.81250" width="0.00000" height="2.43750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="8.06250" y="3.81250"/>
          <point x="8.06250" y="6.25000"/>
        </points>
      </line>
      <line name="B_250" arrow="none">
        <geometryInfo x="0.43750" y="0.25000" width="7.62500" height="0.00000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="0.25000"/>
          <point x="8.06250" y="0.25000"/>
        </points>
      </line>
      <line name="B_419" arrow="none">
        <geometryInfo x="8.06250" y="1.84033" width="0.00000" height="1.65967"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="8.06250" y="1.84033"/>
          <point x="8.06250" y="3.50000"/>
        </points>
      </line>
      <line name="B_501" arrow="none">
        <geometryInfo x="0.43750" y="0.25000" width="0.00000" height="1.25000"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="0.25000"/>
          <point x="0.43750" y="1.50000"/>
        </points>
      </line>
      <line name="B_502" arrow="none">
        <geometryInfo x="0.43750" y="1.81250" width="0.00000" height="1.68750"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="1.81250"/>
          <point x="0.43750" y="3.50000"/>
        </points>
      </line>
      <line name="B_461" arrow="none">
        <geometryInfo x="0.43750" y="7.56250" width="0.00000" height="1.87500"
        />
        <visualSettings linePattern="solid"/>
        <points>
          <point x="0.43750" y="7.56250"/>
          <point x="0.43750" y="9.43750"/>
        </points>
      </line>
    </body>
    <margin>
      <field name="F_83" source="V7ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Lucida Console" size="12"/>
        <geometryInfo x="0.43750" y="1.12500" width="0.00012" height="0.00012"
        />
      </field>
      <field name="F_82" source="V7ANEW" minWidowLines="1"
       formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
        <font face="Lucida Console" size="12"/>
        <geometryInfo x="0.43750" y="1.12500" width="0.00012" height="0.00012"
        />
      </field>
      <text name="B_PAGENUM1" minWidowLines="1">
        <textSettings justify="right" spacing="0"/>
        <geometryInfo x="6.56250" y="0.25000" width="1.43750" height="0.19788"
        />
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="enclosingObject"/>
        <textSegment>
          <font face="Tahoma" size="8" textColor="gray96"/>
          <string>
          <![CDATA[Page  &<PageNumber>  of &<TotalPages>]]>
          </string>
        </textSegment>
      </text>
      <image name="B_217">
        <geometryInfo x="0.31250" y="0.12500" width="1.18750" height="0.93750"
        />
        <visualSettings fillPattern="transparent" fillBackgroundColor="black"
         linePattern="transparent" lineBackgroundColor="black"/>
        <points>
          <point x="0.00000" y="0.00000"/>
          <point x="1.18750" y="0.93750"/>
          <point x="0.31250" y="0.12500"/>
          <point x="1.18750" y="0.93750"/>
        </points>
        <binaryData encoding="hexidecimal" dataId="image.B_217">
          
74946483 93164B00 3B007F00 00000000 00003300 00660000 990000CC 0000FF00
B20000B2 3300B266 00B29900 B2CC00B2 FF005500 00553300 55660055 990055CC
0055FF00 08000008 33000866 00089900 08CC0008 FF00AA00 00AA3300 AA6600AA
9900AACC 00AAFF00 5D00005D 33005D66 005D9900 5DCC005D FF00FF00 00FF3300
FF6600FF 9900FFCC 00FFFF33 00003300 33330066 33009933 00CC3300 FF33B200
33B23333 B26633B2 9933B2CC 33B2FF33 55003355 33335566 33559933 55CC3355
FF330800 33083333 08663308 993308CC 3308FF33 AA0033AA 3333AA66 33AA9933
AACC33AA FF335D00 335D3333 5D66335D 99335DCC 335DFF33 FF0033FF 3333FF66
33FF9933 FFCC33FF FF660000 66003366 00666600 996600CC 6600FF66 B20066B2
3366B266 66B29966 B2CC66B2 FF665500 66553366 55666655 996655CC 6655FF66
08006608 33660866 66089966 08CC6608 FF66AA00 66AA3366 AA6666AA 9966AACC
66AAFF66 5D00665D 33665D66 665D9966 5DCC665D FF66FF00 66FF3366 FF6666FF
9966FFCC 66FFFF99 00009900 33990066 99009999 00CC9900 FF99B200 99B23399
B26699B2 9999B2CC 99B2FF99 55009955 33995566 99559999 55CC9955 FF990800
99083399 08669908 999908CC 9908FF99 AA0099AA 3399AA66 99AA9999 AACC99AA
FF995D00 995D3399 5D66995D 99995DCC 995DFF99 FF0099FF 3399FF66 99FF9999
FFCC99FF FFCC0000 CC0033CC 0066CC00 99CC00CC CC00FFCC B200CCB2 33CCB266
CCB299CC B2CCCCB2 FFCC5500 CC5533CC 5566CC55 99CC55CC CC55FFCC 0800CC08
33CC0866 CC0899CC 08CCCC08 FFCCAA00 CCAA33CC AA66CCAA 99CCAACC CCAAFFCC
5D00CC5D 33CC5D66 CC5D99CC 5DCCCC5D FFCCFF00 CCFF33CC FF66CCFF 99CCFFCC
CCFFFFFF 0000FF00 33FF0066 FF0099FF 00CCFF00 FFFFB200 FFB233FF B266FFB2
99FFB2CC FFB2FFFF 5500FF55 33FF5566 FF5599FF 55CCFF55 FFFF0800 FF0833FF
0866FF08 99FF08CC FF08FFFF AA00FFAA 33FFAA66 FFAA99FF AACCFFAA FFFF5D00
FF5D33FF 5D66FF5D 99FF5DCC FF5DFFFF FF00FFFF 33FFFF66 FFFF99FF FFCCFFFF
FF000000 00000000 00000000 00129F40 00000000 00C20000 00004B00 3B000080
FF007F90 C1840B0A 1C388031 A2C58C0B 1A3C7801 32A4C984 1B2A5CB8 8133A646
81D6167C D80234A8 C1971F3A 2439BFE3 AA42960D 4ABC1882 926CC88B 23521CA9
C21661CA 93376E1C 8904F6AE C1A70BED 043ABF09 2252A637 82E418C3 1AA4D9A9
0D725D0A 43F0AE3E 8E0DA694 18BCE723 5FA7450A 253B8639 6AD5A61B 32BDAA07
B168D86B 5D06DD69 C458AE5D 9B4FD615 AAA0BF69 5C8E7FAA C4984650 6DD79415
07A55BB7 DDE0E1A5 812FEC8C 35D72E43 95913B1C 0B09FCEE 538C61BE 94180DC0
30EBCA7B 37350C77 F13457D3 8BF2E47C E41272E7 D3177F14 0DBF25FA E6C7154F
740DC876 B05AD2B7 0AEBF85F 05AF549F 2B035F58 CCD7FEBD A0CF5B6E 4A4DDF20
FF7AD0D3 12DB48F6 F965D5A1 B95325DE D0B2347F 9FC51B46 AB3D1774 36E97DBF
258FBF40 8BFC2320 64320608 606D3AF4 08A0EE31 D4388024 870218C0 E1861E58
71A18E02 68C1668D 1A585FC7 880E18B0 E8822A08 41E1812E 98616986 2E28B2A6
8BF8B812 A68B2678 9260893E 1823A985 0658B1E0 80264822 AD8C2EF8 14629C36
78D36589 02F873A2 9C1EA85F 8C845A68 F4A0815E C8326597 421904A3 815639D4
A69C1699 F1E6972E A852AC8A FCD88626 981AB871 ED836E79 81A680D0 A820AB84
1EE8C460 847EE367 E98232A9 A6E29A8A 4928AF81 42D38421 AB162AD7 A6893699
86A3AC8A 48B3E699 2E0A26E4 AC4AA927 62999689 B8EA9F1A B9896AAC 8A99962E
FF88AAA8 52258E6A 9978E88F 7AE37BA0 A9064352 62AD460B 61A180AE BA876E9D
125A18A4 AF1E23E2 A59D124A 1D04A842 1B3B2E90 8608B7A0 914A1BD7 A7BD4649
BDA98136 1A1AE587 CA0BAEA6 A762CA81 6D819A3A F065B3BA 79F06294 0A23CD6D
3B7A18A1 E28692CB 42A98D9E C8A76CBD 323B8C69 AE16291D ABBDA61B ACE1BA32
D94A6ABA E6D3CF2F BA2A086D A79102D3 6C6A890B 8C91A5CE 8AAC9C23 CF03E97A
E4840F7C 43F8BF6E 8C5D2FB4 FC23B331 A60EEC42 BFB5D20C C5EB9DDA 3820FCCE
C25CA173 A5723A13 7CC8478B 77E7C3EE 099DA782 FE29D32F B5F608CF E23AC823
A9462390 A1868812 6CD0A63E 0864A139 4624C013 AC0D3A3F 7DBF87C2 9EB9E0BC
FF90C259 C5E4AF4E 9AE529B5 02AB7466 A94B69E0 7AA82FBA E224308B 4EA5AE3A
C013A9C9 D26C6113 47E7347E 13CD016C 7EF938E1 A3BD864C D57BED0D E6810F1E
DC6FAF4B 4DF56C9F 2B7B68A8 803A2DB5 60B60E8D 66FAD164 7E838AD2 64AE17B6
289F034C 462ECB42 6CFAD0A7 1F968CDD D6382F68 80AE6DF0 3691360A E273CEAA
5CCBE2B7 B399C47A 840643DC F428387E A675F47B 23D32FA5 EF293673 F9688183
C8E1AB81 39026443 691AF886 CE3AE1BF 030E236F 1BF05603 0D08C0C4 0EE38E12
1C306409 18AF8B0E 50BE1014 D0A70F38 02CF0670 B2802480 E8034861 460A3072
8BF020E2 0F28AF85 60D32A19 90940E02 60138B18 812D04C0 56C90F18 0D840610
FF5F10D0 206432A1 91430670 59199894 88107073 8C1A8123 12344268 03689144
06501183 2C712305 B841C21E 10D08C5C D02A0738 91441EF0 5B842C86 0B19D876
440AE3AE 1E0462E3 13608389 22136181 D802EE3A 08BF802E A0309AC8 F4862231
99005823 668E5C14 A105914C 8C48814C 0A3CB146 2881D0CC 4A01DB8C 7C01EF01
09F0C802 91328964 D0270F28 E5CB0AF1 9489A405 A82FC8A1 431A7074 80D835A2
362173C8 14816214 5425EB23 09214864 F1591F60 430A1CD0 5C443422 309C7CA7
4D234990 CB56E217 0860C46B 07094246 0EB0F781 A4832A11 6902C252 837C9A44
F6A605C9 7AC41A71 98186013 841F29AA 490E23A6 9E7442AB 13880D06 2A924919
FFF43546 2ED0E047 5E325B9B 2C56C032 D0160C32 A1431954 122203C8 2ECF3EB0
3D9A1C45 E50749CD C17663FF 8B1D8648 11A9FB40 96A07680 3C71AE32 29EE4D16
F2F184F0 B8601789 54CC7622 331F98F7 EF3F310D 0D48B141 96041620 358811C5
1A234313 9848A810 D0AC0706 515E9F0C 23A81B2A 8247AE54 7AAFA493 68454A21
CA7434DC 8F54AA67 531841C1 A2A14A8A 98296C23 689FC1A2 22131990 43CB1CD0
7C4738C5 FDAE308B EB1231E3 4D74257E 921D12EF 4918A90B 12E17212 4507670D
D8F55C06 55D39985 85664FC8 F3C31E72 B5891456 4B336035 493EB071 850C8962
5141FFC3 6222531A 8CF4082C 4B0A0358 B1231BF4 05CB51FA 23D5D625 589A7DFB
FF20278A 29882653 128BDC6A 2653E992 CEA621D3 86E47CA9 2349F1D1 1670D9A1
15F6A943 A1A98492 F0138C5C 43ED3998 99046AD5 1192CCC7 EB5F89F6 0C4CB1ED
02CCF400 4F88D954 4A8697A0 A4C66305 3136D926 25309274 D2226FD8 8554C273
D99764B8 205D2808 475674DB A114D2EA 294A71CB 52953D8C 6C79625B 6A3ED44A
B61CB775 86043041 BAD3DEB5 FDA83562 2E4B3BE3 48689243 1B1E442F 395AC0CA
5E943D01 5C00640D 4A12D5EE 649BA1EC EDA2653A F1447E45 DB9EDC03 24292973
8438303D 9644246D 4DDA984B 0B23099A 90B07D47 E9CFC868 9715B875 0DA00B08
58CF7EB1 02C07D5D E722FAD3 DE6A4213 B454742F 7BB9225A 8A453D92 5D20780B
FF39FBC6 3B71F1B3 3E61AA05 31168C36 6224985C E9231B89 5CCC4C58 331D7C62
B0398972 EEEA2304 161EF7E0 AF313CCF 7AC5DD05 75A4748F EA48EF3E 043D81D5
D1216F08 B24CF240 BDC67E88 E70B8BB1 D25A08D0 86A61EAF 6BECA9C6 0A425788
94F16303 CC0D0943 D413C00D CE2C6B1D 9D526803 11998CA9 AD456AAC 8426EA34
B3ED734D 55916A87 D2F339AE 0450AA0D 98730948 0053962C 25E82DEC 4C5F5664
B5D9666C 24352BC2 4B0226F2 84C8944B 81B98FC6 0286DBC6 A0B07139 1D0A5566
A16213E5 16F4014B 1A5B92C6 531945B2 E11FFC01 66DA9750 D0A5C4F9 8BDB3B61
341638BA C5E8A757 4D455DF6 077697EC C1380DFB 03415ED2 D3DFCCF9 EC3F4BBE
FF53F696 B2CA4626 F52F5AA2 4CBA3059 C166B027 6F0ED6D7 3CE3BDA0 D03FE13D
898754FA 65118D96 134F0F08 084ED610 1FB0E6BA 28415D92 62EE07B2 8195B87D
9128B244 C2B3D3D8 AC40601F 8C57D7B2 110D0F98 A7BB5BAD 21CE3620 FCC1C4B3
B2115C4F 50620C37 DF6064FD 47F93ED3 13F5189C EC81CE63 68D8D71F F673E836
85AD7BC8 C6C57F55 72AF7450 BC77C861 F246A1CD 0578F765 E73C3CEC 4495DF80
3F316A17 6891C932 D81289FC 560679F9 CB694BB1 EBC72EE6 B2382926 82B6CA97
B1E620BD 79AB8153 7E277596 1F882AB5 B8E4F5BB 232D0466 E3BF9BDA 8C456492
ACED3F43 03A16A85 D93E3419 EE6E90A7 4358A547 163E53F7 1EBC311E ED4C4730
FF1C509F 0C16C85B A911C76E 5F9483C5 83240B49 057377C8 3DF487D0 60192A32
F03CA491 84252661 377AF90F 60E60E30 E6099089 00A0AC0B F0A08BF0 9084F0BF
0E08E085 F0AF0F08 5F04F04F 0AC0EE06 18618218 5F0BF0C1 8318218B 081D0BF0
1D0AC01D 01D0990F 60F900A0 B280A00D 01D06A06 08F60628 0D04284F 05282601
308604C0 AF05F032 8228E18E 181D0D18 048A0844 8428B088 48948A08 F38B48B4
8908E487 48C48318 BC0C4894 81D0AF05 580D0390 13026099 0F386289 080D0AC0
F6029020 8A282089 28990808 0580D012 8018F08F 084F04C0 EE03C067 8DB0DB03
C0878A78 3C0EE0DE 0918118E 08178C08 948368F6 03381D00 D00A0990 5080A078
FF8990AC 00D05383 280D0990 260730B3 83287382 88E48948 318428F9 8258648B
F0538D18 F98758B0 8AF0D48B 08558658 D98FA8C1 89908307 30098B48 AA846870
8AC01088 60E60B88 E60A9039 80280282 784F0578 DB0CB0C8 06B0B80C 80580B80
580DC8FC 8DC8BC86 B0290978 3C0618D3 83883984 28AC0508 298C8876 8990F90E
60338BC0 AA8B08A9 07982904 C0228E38 118BA8DA 8148EA8B F0958D98 348FA8BF
01F82287 A8F98BA8 658E389F 86582B8B 50390AF8 5581D0F9 0990B682 98C28B88
F8805807 84F86185 78CB0AC8 FC8EC8FA 05805B05 80FA0819 B809190B 05B0EC8C
805B0C80 978088B0 87384F88 584C0F60 0C87880A 0EB8A909 09F60F28 C08328AF
FF099023 08305B86 A8B48009 5488F8FF 8B48EF87 A83F8149 FF8EF84F 8638AC09
38960538 4F8DA8FD 8E309905 98A28928 968AC090 8CF85C83 C08C8EC8 C19F19FA
0FA0B194 69369369 C19919A6 99197196 B06D8918 A0802832 8A59AC09 908602E8
4682E8C8 89900C8A 089085F0 990160B5 09906E83 28D18AF8 2F88A844 8049C98E
98249C98 2A8E8994 80491F8A C0390898 CE884805 9AC0B88C B8808909 108F90D7
99F8AF0A 184C03C0 C80B80EC 8F195B07 69C19969 C19EA0FA 02B97698 69369DA9
71958097 8A185F05 38A29CD8 F607790A 0E60E608 60F60B79 4380A869 9830260F
79A48E18 DF8548D1 8A495486 89E48328 F3883984 8AA84487 F8D98288 3481D03C
FF083083 03C02584 38108E60 440CB8F9 0728BD81 79E18518 3C06B0AC 8069D191
695B9369 4B99F9EA 00B9B698 692296B0 7D8018F3 8059A885 59E88968 1C93384A
8448AC02 90D58908 EC9F381F 8B89F381 D9009F38 19939964 9FA8D489 D90A8D48
3189E873 03903D97 39528768 4C9768DE 9839858C 184F0E59 9A9EA9D1 99F9AF95
B90B9DF9 6B963A86 90B0BC8C B04C040A FE842849 8298A2A9 600988D9 9F84C079
8990258B 1AAD9FC9 F393F8EF 8F1A2D92 2AD98748 8D969973 0C800190 A80D0F88
308F906A 01C9F497 E84F8218 DE03F91D 8B3AFA9F F9EF9BF9 43AA69E7 0A69FA9B
19FC8E69 14A0E931 80D0AA8F 281D0F60 960508A6 8F283183 18990D58 990E4888
FF915868 902AD98D 1AB082A8 8583A8ED 9109F399 58990730 260999DA 8A9AD884
E8139859 62802861 84C02908 19CF9F6A 5B94B948 06B9FAAF A9A3ADAA 9F95806B
0DC86B00 4A078E38 D1853857 94E8DE96 A0890338 90806886 0A389086 E8948058
C48B1A3A 8A48DA8B 1A059A08 E68E98BA 83DA4A82 48E79798 3907DA42 86797884
C93C9A28 198E1801 8A78FC8F A06B0769 9A0BAA3B 9E6A6B9C AA67AB69 EF9FA00B
0C69E696 184F8318 288A90D8 80D04396 C9AC0318 058D49C5 0E4AC8AA 08AF8A4A
358BD97D 9758ECA8 9A048748 259E79C5 82605581 28589579 6C986086 0C285087
1AD384F0 DB0619DA 963AC191 BAB3A9A0 EAA6B92B 99699194 B9F704B9 5FABEA58
FF0C8030 AE794F8A 59B09928 E6090992 85EA61BC 9A058558 C980591D A6486D9A
4B7498F8 65A3A85D AD4B3D94 C0CC9B8A 588DBAA0 92E8F60D 99E28488 6188C8FC
8569FAA0 7AA6936B 3B9F6A86 BA699A03 6BF704FA EA0DEAC3 A6BABB9B 49E79528
3EA55913 8ED88583 79960130 E4ACCA39 A9A850AF 0BFCA79A 8A8E487E 84D93183
79E79290 44B15958 8BC02989 88AC056A C0ACFA4F 006B87AE A9F2BA3A 8192FA0F
A73AC199 A05802B9 A2BFF936 94AB469D C830AC18 05899038 A6A0C289 2877950B
A08799DC 921B68B2 F872A68B 71A149A4 94D91797 F8A98228 C4A83099 94A9CD84
A8A29FD8 A09EB9F0 8DB033A0 3BFF987A 5692FADF 943B76BA AB8A083A 769A3A1B
FFAAABEA 9E3A290A FAB490D0 A9080A3C A4C9CB80 980591D0 4F093839 030B1991
E9848A1A A4879A04 9249989A 5A05AE08 C5A29091 BB084798 D9AF0AC0 9EBFCBA0
8F5BCC84 FAFA0FAA EA05B021 C5B0480F AAA805B9 66BC1957 A8AB769D 6B8695FA
5B9D6B16 927BAC04 F086A538 B88B28A8 8F9038A0 A09DA738 2B8DC941 AD4B9891
A81D9CFB 4CB5D978 BBA83798 30160A90 E797E80D 09608905 EA49B808 0DB13A7B
A02C00A3 1CA804B0 58005C3B AA69F2B8 3A07BDDB AF91B913 BFA90ABC 69B807D8
F080FBE7 9DB8F282 98DD8559 FB9BC001 A9904F01 F8288E08 7F8FEBEA 88FBF8AC
FB67C448 64B9F801 A860DD9E 7957984A 5EA0D058 90D95C83 3AF1903B FAA4B048
FF04B05B 0BE05E04 B0C8C5B0 05C5B02B 94B0F0C9 1985CEDB B69E1C96 B55CB3AB
19B8020A 119688EE BF283C9F 1B60A089 D583481D 9A49748F AC9DAE4B 449849ED
98DABDAC 390A812A AC077948 A5AA71A5 F0EE0CB0 6805B068 017B4694 B0BB0BE0
BE0AB0AB 0BE0BB04 B011C15C 58091CE0 C4BAA9C3 FA03BF6A CC8C80DE 0128B08C
88F9059B A091C955 9528A0B9 383C05CA 3A83D95F 8C0B09A3 7C48B0BC 42805AB8
BBF098AC 7C109DB9 BF0B8895 B0BB9903 C059A018 8C8E0C92 B3B9A805 B01C0BE0
1F01F00C 090DBCCA 80B8CA19 05C69C9F 9AAB96B6 6B22CFA0 07B0FAFA 99FA2185
CA4794BB F609C00A 086024B4 F871B7F8 0494D9F4 AC4BECAD 7C43C2D9 40C938B8
FFAACA37 99283980 0BB68CCA 13ACC85B 07BA5BA3 1D90DC0D 6C00F00F 06C0BE01
C0BB0A80 70D21C3D CF19A2B9 DC63AE1C 65C3AB1F AE5C93BB 29FDAE99 64A5B8B5
A798999F 983C8ADA 3BC25A84 967CE2AA 5A2484C0 F8B22859 88603683 68C49CCB
0CCC80C8 0FA05CC6 7A11CF0C 21CACC7C 074D74D1 F084D1C0 AB0BB0BB 01C029C3
7A3691BA 0EB46B2E B96915D1 FA6B0EE0 CCBCAC52 8C88860F 9070AE28 738E3886
02302904 CBDBB8A8 4D902A25 82CB66D4 DA2A8290 23086084 8AFC979A 887C9298
0F921806 BC3AB5C5 B0BB02C0 1F0A0DF7 D54D18D1 F0E0DBB0 5B071CFA A7CD7CD4
5C58007B 25DFF9B1 DB3AE3AD B06EB24C 82876876 C5AAA08C 6D830FB9 C1AACB0B
FFCED903 D0B8D48B 89FCA948 BC0BBC73 0A907ADB BCF60809 779F3801 85C8AC86
FAEDBC8D A1978D1C 01F008D5 4D1F07C0 BE07C0DB DAB0A8C5 B949C7DB 8696ABB8
DDEAA3A4 ABDEA96B 29D82921 8498C287 8804B628 848C4A13 09990097 2A48BB08
6BC9AD8A D02E9DDC C94C05A8 A994E836 84E82689 6AD3D16B B3A669DF 941C5CD9
4D2CDBFD 08DA0DB4 D11D75DF DB5DC7AB F2E5BA36 99A92DDE 089D867B 2086C9B7
9AA8E08B 58130F60 B2D56DC3 CC8A29A9 8947B0F9 31B64893 9D580487 38FBAE09
65BF18EE 0EC8DA90 B0EF95AB ACDA8CAB 01C0AE0C 0D0F00C0 BFD38D69 C93A43A8
8C73A73A 66BFA091 D7ABFA9C 80EE0D38 839C3B7C 9ED8FEDC A8B9A260 4882589D
FF898960 956D249C 1E94B31B 7CA390B0 C65800BA 2A0A0B7B 32B3C068 0B8046EF
3EA5CFEA 48070DAB 0D0D0F0A FD54D6C0 B6E0C04B 0F4CA19F 3E3FA1FA 35CC1CF9
EFA0CC8B 802DDC18 E793680A 09C06A05 98E6030B 068260DC 9B0B0FC2 4912E76D
849E0AE3 C99969DC 99AB814B 5CA44EEE 0AC8E3A4 0D2B9ADB B8005CC4 DA80AB02
8D54DCC0 74DBE00C 0C4DA3AB 7D1BE5AB 8EE7DE95 CA1D0BA1 ABFC8CDC 2F860C98
84A8679D 5BBDA4B8 EA805ADE 83281DA5 AD18B399 399068BF 04C011AF 48F9099D
E28E2863 9028DE0E 3D5FAC4C 36B29CC4 D0900C0A 0D6C07AE C0D09CC4 D41C15C4
8023E61C FA071C22 FFAE0FA0 1C6B97BA 6BE3DD35 8A5959EB 8A3DA8BB 91B7A8F2
FFA8ADF9 8F1E2BCB 2DAFCB48 98A96014 8E38AA86 795084EA 5389D84F 07BA63B4
3AB19AEE EA9F4C5B 020E3AE1 C00F0FBD 64DD0D1C 0A1FBAE7 5FB8C9DE B8CB5F25
C71C79C2 7E02CDAE AB9AFA04 970C3BD1 BDDBA6FC 2302605F C12E5584 585EDD8A
45E299F4 89F8C582 9E0D9848 3C9E3BF8 88D96189 C89EA8DC B691BA98 C78D94D1
C005FF7D CC081F5A E94D68DB B058D19F 09FFCCFC C20EFCCF 0C3BA3BA 2BA57E87
D21C14A4 485F8C1B 97B55948 8C081609 ED18B93C 46D66D12 ED48D89D A88FB7FE
3C065885 8579B28A 9DA909C0 019AF03C 0D5CFF96 6BE1FC4D 5E0ACC0F 0BE05AE1
5F63E6C0 9FDA0DCC FDBDDFDA 0D90D84D ACCE8F21 CA3A27EC 1DB19680 DE040A3C
FFBC88B2 A72D1D04 5BD9A38B C8E69AFA D6F848BA F8EFBC08 2CEAED1F E1083BB3
9B3DA42B B9E37A32 C76961CA BDAE00C0 AFDAFD9C F0016F0E 91B180FE 891C181F
A021487D 0B16CB87 CE6DDEAA 5FA80DB2 7558E5DB 2D8A1D5D 6CA8B193 6F277BF6
F5DB39BF 4F92B738 60D8B156 AC6F543D 7625CCD8 C44F2A5A 459B315A 9C990497
A9CD924D 8E1DA954 B8215267 34C04339 233A1B4C 40A0D019 C4B379DE 3A75F8E1
3AA8A173 E7CD871B 0195245B ACDAB57A 071EB528 40F06C55 7303EA1B BBAEC85D
56B4B869 22C8B15C 606D8669 3EBA546B 8E9EBA70 55FD6586 99EDC4EC 40D8EDE3
8C3926C4 25A33F7E E46C0479 60539F3B 43053D74 D4F2DC4E 4D47D456 86EDC727
FF339591 4BA953BD 13264A13 4E1E1C76 B65A56BB EA16CD3E 071E1335 E9019334
361F6D9E 25408DC6 641C783B FBA09C86 85DBA962 167D686F 90D862D7 43D466A8
186472FC 1D441539 61F745E3 0DDA7214 BF4CFCE3 D87E866F 986E3143 CD873E39
F4CD0054 0CA7AE1A 768164E5 975A0990 52475A2C 5442C758 0975A69D 56D9872E
1360E911 B4487891 2135436C 81B7C4C2 1F54511E 957281A5 419D053C 24259A01
7490924A 0B6134AD 9A74F956 40410591 301A1050 D0566F18 66F18233 1C14C822
D94827F1 D72A9A7C 8CB2D84D 76B4E230 CE27C423 7C4135F9 4326894E 94823B45
6ED0430D 00569CC4 ADCD7AE9 E5819C09 2C75E24D 0B2C24E2 C04B6906 6D957081
FF8725C3 626436EE 17131D44 7151171D 54B4C34B 61A58F4E 173DB153 D24681A7
684829E1 72149F4C 49525996 2DA45607 8B145582 5B4139CC A2FA4131 CC23BC41
3B6D85BE 143E68A3 BE900304 42B0CC40 49C4E391 57F1A7A7 954E7CD4 93CB1724
75A61248 69D50890 60811154 C7474441 D4484744 A494C017 64D5611E 0B69C153
DF3D51F1 53CD3B71 A72B4655 9C933317 388186AE 16398903 07855DC4 82975825
8DC5FACA 5BAC959C 4D21BC13 26026A16 72539201 41864995 60A9225F 1A7C6924
06987D2C E1524961 E590711A 5861D61E 9A43E141 B2D8194C 06C56B9D 81945D13
496954AA 5F116190 FF80AB46 E4711B52 45255042 6231C42D 0730D843 89CD51A1
FF13E602 6E0E78FE 4D5BB4C5 BC4D7EAC FABB413F C410799A AFAED781 ED7499C4
239629DC C2D14648 DDF39FCB 0DF4A617 47561154 47157ACD F6554117 6E87044D
9771E97F EBB586BB D24E3DDD 909193AD 8C564F1D 4ADEC4E2 F6BB2F85 59113260
56826E2D 8CEAD6D4 83CCB270 6C2747D7 4C0C1AEC 13BF5868 E113BFD6 3F3634A6
12AD51D1 9F496D4E 49D51544 1106C898 781551B5 41CD8157 62D34579 59B61B19
24E012FD 177C1971 164CD9F2 FBE8629E 862B4864 31225BEA 7EC6DA7D E3874F1D
76DD2B1E 00B4F231 C4165854 F3D6829D CCF7CC05 7E99BFAF 24CB2A01 EA875800
B0810420 610F51A8 0548E26D 10F0360C 3E81014A 02330E14 1C806401 281F036C
FFA3081A B0A50D24 114B0244 D2E51B88 754A2E51 8A830A20 B58FA075 40051858
0850328E 1BF8D7C2 30788345 6CE32A1E 3CE12E03 A1AF8568 81E60A90 D78F0BE1
B3CD1E21 998A3C42 2E03A8C4 4A22E079 8F3412AF 09A80D01 34814312 5C726413
88E44D78 B3C61688 91610318 A6440600 B0162C00 2D24717C 057C4033 8814E0A1
38388748 74C3E382 24540101 5823491A 20DF0504 248B0B09 82C31E22 CD173C42
A317F10D 872A2117 826881C0 3478C44C 22615B84 5CA7872B A895CF4E 821B85F0
56881070 3C0C1E62 7F15F884 252F59AF 8F16D38E 1C8831A2 2119AB47 1212C51A
88A5CA32 E1B7CB3A 60328DC0 80A50328 0C0F3203 81840CA5 C0090130 C24A10D5
FF860424 EC0B68EE 0D748277 8734F1AC 217873C8 60D30708 30264B2D A845C35E
82F5934C A2A429D9 554A5EE3 C88F5C97 6C37694F 0B541256 8B6C4466 3B094B8D
5CA36D15 74C0AD3A 8901C582 C36D1AB0 54422919 5B0A8A90 D5840420 AB1168F2
491E2261 14C007EB 277819CF 1E81F297 30264017 29A54752 72FD9EE4 256E3778
85CD46A2 1D9AE419 EC29A80E 4268D207 9EF4B6A5 3FF960C0 1EE22E17 14B36139
3831456A D3AF81C8 F0E8053A 5B8D5CE2 8615B024 8A03BA34 5C6EC01E 8E35076D
34691A49 7A84BC95 44496C4D 493AC05E 417D9E2D 7B6939A8 A3432662 0EAB3CD4
A31578CF C98E00B7 99645026 47182740 6CA3A1A8 74364601 8171C578 55158624
FF06A14B C1A88D5E 6453AA84 B8A00711 6B874A51 3A1B4C42 2521A156 D452A456
9F9D94E5 1378F6DD 78B516A6 9C99ED59 78390496 B3F39944 7B6219E1 398BCA10
319145D8 EF14084B 0754D228 12CCD064 05992146 8A24F28D 14F32D26 113DC540
14589BE8 A50D22B9 AB4A66B0 308680E5 484B5B93 597A4259 1130C14F 05292A40
32D4BA8D 256F6515 49944C2E 42260390 196D337A D3CDBA61 9E1DB064 CB1F5824
D0AAA1B0 85DDD58A 3CF80F85 EA253381 14E0A14D AA1D4BEE 40F1A49D FD60030A
B6C750C1 F0C5880F AD2D6B4F 53BA84B4 B9EC27E9 2F78B9C8 F6929DA3 ED61B017
DB4B5438 C817A26D 1FE629E1 4F8160D0 508E1EFD EA1B7B81 DA543071 B6742627
FF03F8B7 4E0A28F8 1BB060A4 7F8BB140 1E539BBD 5D86EB28 11DB027A A3988C44
A42C2F78 4C881881 45AE2662 AA695BEA 59DAF03A 8D2EC449 915B95C8 2ED09C88
5C678122 BC0CDEA2 787A960C 11603889 414C0250 18101E80 A70DAA18 ED3A7091
8F3EEAA5 958A5881 60D3069D 4CF66D2F DA3C0C18 993B8B4C 3D6C69DA 136C4B72
1EBAE4D4 CD04C0DA CF2F21F2 DDA59467 398138CC 23A0F7BC 64B6665B 08855AAE
3011A674 E320348D 74D3AA34 18165584 82831B0F 8060171B 991D3066 9308624C
5232AD12 66D26D2D 39D9C756 C9721A96 C4798D3B FAD6229A 5EB3ED31 FC3BB9C3
409EAB7F 166C540C 283A20C8 12F23D8D 0C570291 1B9C5163 0308D1C0 57870F8B
FFA7480E A344824E 10B77F0C C88ECAE0 F780E421 B841C996 88146224 AF34E6FB
81DCEE46 F26155A7 54456991 F9BA598B E38E14C8 1682304B 6BCE5CB1 7BB5D4FB
20610D35 E56BE1FE 83141634 2E9A2145 0F573F8C CE78A67B 5890CD3F 18B3C10C
0FA417EC 42FE2B61 BE157565 7E49DBD2 57BE9914 94AC2BAB 93B805F3 3F21D2DE
E094032A 2DBF0B3F 03AF9CBC ED64AB3A 27C16626 B6E5868A E7099960 D068E289
9C05A0A1 4B61EA04 124B719F A8C07126 BCB3672A 729E1EE6 7228A139 4C8696A9
D5CCDECA BA516D3F C2F2111D 051F62A2 305E3C07 74F2871C 801B39D9 CE5F0774
085189D8 71620F09 7B624A80 B0A91456 A293287C 016BE20A ABE008BE 2CEE0C80
FF60E1F8 B22C4832 010F74F3 1A12AD1F 65B4B9C9 81FAE1DE E0981AAE E16D333E
4E6AEFB6 7DB4A4D4 8C9DB9BF 02608E91 1E3D3127 6F0FE57E 54D20D8A 2420FBCF
2A580286 C3281B0D 26AA3A6F 090A5C1B 51155506 82B71CE0 D2272030 A23F7582
40B58540 B50268A7 0568A70D 78A78D70 A78D7026 0E50260A 7860CA78 868D7856
8D70D48B 10130568 D78E0C50 4F0CE0C8 68F0CA0C D7011CE0 C21C01C3 1451421C
41CD7086 831CA0CF 0CD78A70 860260D0 4E0C60CD 70568E50 64854085 8A50348A
50640E58 E58804A7 8A781606 48758A58 24875072 C6247507 2C00C750 24872C92
C5407505 40D58578 87036087 0368878F 2413C060 36857806 8578570D 50548060
FFD50A58 278D50D5 80605701 3C36043C D50A50B2 C92C6247 24240624 62C548E5
86045045 68324A70 770E5064 8168A78C 1C914D78 D7094881 894061C6 1451C314
91451CB4 CA4CC4C9 1CA4CE04 74421456 0138810D 4041450C 978E5854 82408587
24640648 94816886 0D707781 0C55C72C 82C62CD3 4B549249 24540A58 334068E2
4134F2C3 60870578 87043463 4548578D 58E5CA50 A5883C87 806403C6 3482492C
C5CD5C24 82485407 78904568 168E5816 816044C2 48160A70 50464C56 015CC40A
1C40CA04 74441487 C94C94CD 7877CE44 01CA4CB0 C41491C5 60438818 C40E4C86
090CE586 2CA50850 10C54844 4260744A 7817C924 78CB5C00 C82C92CA 24240A58
FFE3443C 06406487 8E2C86C0 60068068 068278A5 8D58D582 70C2CE54 56C57026
4F24334A 5098C240 75854072 4548D5CF 3CB58C14 A70268E5 01306400 2C454B50
E6CB44B1 4C10E0C0 1CB4CD44 8744A481 CE4C974A 7CA4461C C04130A7 011C584B
50640554 02CA58B5 827474C5 60D70260 B50D64A2 4E34784D 3CD54B54 548D5836
45780688 70570060 0685706B 4578B3C7 3C194370 76489489 CD5043CF 2C964540
758B6CB6 4B6C444D 78C1442C 10C624B5 875048C0 74A78C7C C48818D0 4D1C5A44
1421431C A4450CBC 4B7C6AC9 7C504E0C 50C14413 8B18C7C6 04268E1C 0B43840A
C904A7C5 44454348 2B488C24 8458758B 5C0CCADC 39C27033 4934634D 58D2C364
FF664A58 A5076C1E 499CA2CA 50548A50 064360F2 CB70060C 3C79CADC 1C41040A
4B047AC9 54524994 D6434865 4260D1CA 78430F74 604D44B7 43AC2F4B 7CD4491C
50C6AC21 4A780F49 40414A78 424648B5 044C6549 04A14F44 42CBA499 CADC3B43
B4B64E3C 1EC57037 863C664D 2CD50764 B844E462 4A508947 84A50EB4 F24F2C06
0A50A947 2C82CA58 3B455C54 0EA474C5 04A7818C 5C4104D6 C48CE045 60438D28
F7421CB0 CF44B446 FC94464C 2F4A0C3F 4D7C31C8 CC130C1C 5607CCC9 4E149484
04E4CA78 40477045 C2406242 B4784458 C3478C1E 4378405A 58540825 92D548A2
C1B4B548 2489C540 D5887859 C878A0DA 2D8D4C6C E50E6487 418CC6C5 CC540044
FF778F0D D78940C1 89C4F4C6 14A1DAC4 874A3DA1 D835A4CB 7405C1D4 FECE0C32
4E4CC9C1 600D4C4C FAC4CCFF 4ADC7244 4DC54240 3252ECA5 0750D052 480CC0C4
70DB2DC3 C2401EC5 785E4D45 825984C0 DD3455C2 4844C60C 9AC50CA7 83D4204D
6415D80C 50CB0C0F CC48C745 FC7ACB74 A555ACA3 D51C3AC8 3DF0CA70 E74F7C11
4F3560C5 6040450C 6DC1FC01 DBAC5C40 0505D00D D3CA24C4 5325C54B 2DFFC884
924248E3 C6B47B4F 2D50D750 44544565 C04402D2 ACD14648 E58E50BF 4B5025D5
04268030 C1058C93 D85CC3D8 75A446FC F5DA1DDC 47A4B148 3DF0C560 21CC1C2A
C7740154 4C2B4C05 A6578C56 5DB4B4D5 65D3CBD4 B2CE54EB 4E2C5782 700CCC64
FF96D624 34048477 840CF55A 70560655 9F464094 025DE0CC 48735868 CFCA7C81
C71D955D 4CA744FC B35014A1 D30457CE 0C714C74 F3535D2A C3240BC3 8DD0588C
285D05B2 DC5CD3C4 5058D94D 1BCA5046 CD2C40D3 2DFFCC64 64853DF0 CA953550
14778168 C482A499 5F55A5D5 1CE4CC74 7AC8A56A C91577C9 3DA15295 83DDC414
CA78C481 60584F0C 714A7867 052452C8 6542D62C A25C5468 D2BC7051 C4DBD52C
A5037856 4A5073C3 25ABD724 04440CA3 D2A4014F 75E44C04 130138E3 D414D70F
AD87C795 B7D79D5F 4E4C2AC5 60260E35 61CA95F3 5A789409 4827C404 C1CD7022
58D4325D 5C285A6D 1CCA6D00 DB4DAD44 4524882D A501940C CA58E3C7 DD45C13D
FFF05DCC 14C64491 4474A781 D494CE04 ACDE4491 CBCCCC50 14A7D835 6FC59551
C8C4438B 040D426D 5844DCE5 867807C0 4C60C344 6480BC56 59846851 A5B6CBD4
3A5C6C52 5C2DA506 78745DDD 52D724BA C6706DC5 849FC27C 315B1D19 567D8C50
856EDA95 6144AC8E 52F4EA58 7C695BEC 084D481D C168E442 55A78104 72C10475
41957704 65D0D1C4 F6500DD0 5B2476DF 4DD54765 1E4B58F6 02C5F45E 05104304
60424C12 5E14CF5B 4C314BE5 13091894 89CD6C5C 4C3F40D5 B7C30661 4FC471EA
3577C314 D702952A 4014C1C7 0415D00C 0B464867 05046260 BCBAC5DD A6CDBD78
4C253AD7 0566DB26 540284B5 08F53BC6 2C548DA4 37C30CF6 CEE5624E 58324D70
FFE04CCC 60CC48B1 8030E045 C5BECACD D1E20661 C4EDA168 14B5DB4C 81CA0CEC
DB185743 65260948 65499CF1 410C3700 25D85954 E58C646A DFFC824D E4B242C5
3B403D86 D0C4765A 9C1E49DD B8D20CF3 5E8D9480 38146858 F26904D4 CA04560C
10C18948 DA579DB7 C895BC5B 1E2FC936 595F4C73 0EF5F044 2414615D 5CC554B5
82D57156 040FDC64 99CEF4E9 DC25F45F FC5F55F5 F2E82C3E C92462C0 BCF2E274
14C91C42 C62C5543 2D378244 E4CF0D8C CD0C93D5 FC67CA75 97D95E85 E2763764
ED214268 E7C94039 D06D70CB AC7505D5 B58044A9 5A74FA44 D5E14846 ED5B243F
5ABD1CCA 2DBB576E 004C5448 CE5EF557 4C344EEC 7585CC65 CE5E165B E4506F36
FF514C16 A3597C61 C97C10E3 14A86B35 C3DA74D4 0C18038F 741E58BD 68602415
D168F0D8 6061490C 16810C45 482E6469 94C3C6DD 52C08EEB D5247240 AD00C766
27523574 45C5A78B 50F14724 38448464 0268676D 1C576560 FAD9ADB5 DE1685E7
5E50C71C C4CD4C49 561D3145 689409C4 5CD54CA0 620427D6 5C9489A4 A7C85444
EF8D0B46 2CA5C46E 00564D72 C74D18D8 D5C5CA58 0B4EEC16 07781FC1 1437CFA6
38432534 89764960 7EC40E3D 955AAE95 DF56ACC9 757AC0B5 6CE7AE3F CD3DB189
40FE4C9C 948D2804 4E64E856 446ED584 77016865 4FBE2840 A503DE06 99CF3C18
E94D7DDD 3CF14340 15DDED33 ED8560C9 4865C750 64015EE5 EF35F445 0E1542BE
FFB3DC8E 3FCC44FD 69ED17EA 0429D09E E75DAEBB E58C1FC9 445C5E04 3CC67817
C86D5D50 A5D0DB0E 88C248E0 65F53856 CC02CE5E 6781EDA4 CC94146B 50940906
FED5E641 DB18C158 A6E865C6 A44FAD0E E2145AC6 E57ED31C C1C0F413 8C402B64
3EBEDE44 D7031C71 4C167D4E 14104524 8DCE2EC9 E5DDC965 6D0045D4 EEC97EC8
574CFFEF FEB9D91C C9C80477 83D427CC 1CEACE66 56026DA7 E7A68752 0651CA7C
30E595B8 67C6F448 155AEB18 43017D51 7ACC08C7 A4560D40 56886086 89AC37C0
1D18416E 4B69D540 7C96554B AC42E0F5 FD536DA0 4FA4A0CB 4CFD5C56 30426D56
8C480309 1857421C C55D16F0 C11761F2 144CE8F6 EC40E6F3 5E3EE744 30E0C85D
FF25481C C1CA1443 87300584 3E26590C AAD654EF CB8515E5 8E750E56 B372CDE1
47AD97E6 70235D8D 007C17B1 FA7C560C D6015260 77D31557 C14D2B6A 3E55651C
60CB7DA1 5AF69565 17A44D3E 160130C1 023F1760 8C214568 C4853FC4 005871C1
B560483F 69EE1415 66DE32E2 405D56DE 548B85EE 4224324D 8D647596 860D4873
8BA5C8E1 F4F5F314 B1C81843 8A04B2F5 AC317D8E 6F6B1E41 F0E6D3EA CCD4C43E
1CE03894 86E68957 AC907C1F 73043853 F7305608 6059ECFC 64445737 5375B50B
ACE9C68E 0F5E5816 0F375162 653B6267 860050D4 0730438C 40F67A04 A0F5ACA0
CE641544 38E3D2AC 2571EE10 66FCD8E2 1FAC57CE 8EDC7FA3 D7CC940D 04556B55
FF877C17 058C6F73 0738D5FE 672140D5 5E634456 0E64778A A5778670 244CFC03
602EC74C 1786005F 730220F1 0B870507 14CAE49D 6C5576EA E87491C3 1F11FACC
695A1EE4 C28F0F60 2E875B55 FF65BD81 01FCC9DC 877AC497 B7F868C4 0738A38C
4859FB87 868A9D9A 464C7749 077166D4 F44CAF71 4D788778 A7B87730 73869F5A
72BE9177 14814268 8CC675B4 794F2062 760AF267 74F75EB8 EA1DB043 5E1C6DAD
00E41459 FC48F40A 8FA38FB7 1B7B8756 0C8FF4CF F6D1F91C 917EDE25 CBCC9075
97C48738 0CFA381B F0B7D480 87B0C69D 2CFE7CD0 464FB755 FC695025 5C71EE7B
75EDABFB 5D8EDDCC C55B0C68 7F744CD5 1CC1CC48 05FC6FAC 71BFA387 38697430
FF7309DF E6F04FFF 68750DD4 3E9AC73E 4970570B 7FB70587 60AD7228 FBFA7FB1
FF5F655D 1C1D4130 25C0AF85 E6EDF1E8 A63F4AB7 DEF915B7 4C1EA950 579188CE
73E8B743 68AFA7FD 5F738A87 6FF15FF4 04F79DFB ADE67C87 A95C1789 7F675A79
D7A777EF 9AF98FAC 708043F6 239B973A C49DEB86 BF21EE3D 7AC88989 B12688D2
458B071E 2B58AFC2 24BB8E1F 3E5C86AF 24A7CD80 27167C48 32F423CA 7C0B22BC
D7E271EC CD74F239 89818601 EE3E903B 7A23861D 0A14305F 6CD8042A 0A0A92BF
4F6ED8F8 3AF43390 CC465FAE 047396A0 E4D18F96 82824A50 79A9A2A7 0D3A2379
1D681E09 87051AEB A9421427 4ABE1D22 B4CB131E AED89F3F EE9CC883 5221B49B
FFC2E234 B8347F14 3D4363A1 8D2AFC69 2254350F 2B5E3AE3 0D8F8BCB 49866A18
34906620 514F359E 48245EA2 B947326C 42F998FF 6849B08D FE8CEBF1 57F94EDC
B31ADEE9 F1535E41 399463AC F934531A 9C444D9A B9BC251D 0192D147 928AF40D
9A37E289 9C492373 B47FD72D 4143A58E C4A9A3EC CA7A0981 A9817326 7269B1CB
4E747932 33EA429A FB5AE3BF 80830EE3 1D8085F0 18206082 0A183022 850A3890
6D3D0218 4F818AC0 A1730713 9013502D 3406381D 8E3BC462 F608250E 03F60A18
68F0E68B 144CB1E3 CB1F9443 0D0431D0 82F9CB1F 2AF0448B 133282B3 2820D462
99CD8202 4320A230 A823C062 9A4E0326 CD026862 32E18842 2822A08B C0293063
FF8C5248 90258B06 28C06997 06081223 8F028876 689E6E99 5F462264 C083462D
46385F04 3C6A23F9 013D4ED8 B4E72998 F0964D15 2AB13464 338AB8D2 EC8F6011
998920AC F80A4435 2678AF43 873A6AF6 EE34CCC9 35A23D42 C966E28C 66284625
8E56B9BF 08956EE9 E9299CA6 AA97699B AEA9262D 30A0A1B5 0E0C1E78 BA289C56
38A9AE30 D0826A46 2F3EF8AC 043ACAB1 868A886C F8BCA985 2A19BF82 377258C6
64361E48 BDA49FB2 9A01E398 B2DA6669 ABEA28DA 2BBFE689 F4EAB8EA 6B994811
3881F647 88A2AAD9 643BD662 9C82BA2A 19FF2820 A46293E0 AB3AF0F9 C29AC8FB
0D858F1E E31021BA 0213C80E 08FE03AC C7B6BEDA 75AABDA2 AB60E384 12AC1275
FFCA6669 A23BB8AE BAE06293 1228A90A 113C4977 28931BAB F1243A94 19346199
D608946D 8BC02B8D A1DBF8CB 82328A9A E94C4A17 30EB77E6 9AAA8972 7BB30AE3
8A27D5C6 C93B2CBE 62AB13BB B36B28BC C0336849 2607BCA6 7DB6E880 D0E93AA1
83623D84 ADD97FAC 417435F0 99AF8233 905D260A 1F7ABAD6 608A727D B572EA87
998A2DBB FC4826B9 9E5B69FE 2BC9E69A FA2892E2 D926C423 A2DAD577 A1F28861
2BA39F99 BC823A94 A1D63A15 5699BCC2 E3FA899B FB94FAA9 7675C8A7 EE893AD4
0A7E30A9 D5FA4973 481968EC 61748493 43C5E1FF 839A46A4 F987293A 66286CDB
93739316 5C6B7ACE 929FFBBB 9E573E3C 3BBB02BE 072AFBE6 CAF7B0E3 7E6C35E1
FFE5E679 BAE7F497 AF98F3DE 83132319 68034C02 60838940 130A1BF8 50EE34F1
C0C70240 7181D870 6D36F131 C9023013 8C047024 0138A1C7 0E70B381 1CC0E803
481D8A0A 60F3831C A7480748 01C56C20 5914C043 88126073 0C188142 1990D482
3A2851C5 0EF03A14 F0C0AF0F 48A2CA0A 23431390 430E0D68 968C4823 491C0CF1
EE306822 471AB09A 8C14F0E2 0518854C 0E617488 2CC0251D 28D0480A 71F18C14
21640B58 85460E23 4F194494 0E0C0816 0138810D 039082A4 1DD8124A 7C232A89
9852A81E 6073881C D17784F8 63A81148 36C02690 7A8E6402 2A1FD8C6 C33261BC
811C53A9 1D58C9C3 1672349F 6CA78232 31290130 E0E09634 C36E05C0 B7CD3662
FF2313C8 85E02909 53C24EA2 5C0B3C82 A40158F3 4D785152 8494C4E7 17386946
3211B38A 9401240D 18314D70 719282AC D7042199 FB496EB0 7A80D061 E2271818
456C0380 99ACA3E1 2560730E 24C04609 E4B12B37 C997440A 23C48894 70691BC8
E74B4ED3 BC8C9436 E303D85C C66E037A 920D36EB 17F9F0C0 6A033A84 C8168217
21298130 D0968290 D3E426F8 A9816441 958AD4D8 20114939 C842327C 8C8426E4
23A94050 5A42BF9E 2C94224F 29025F66 62149BCC D6A01BA8 63D56C01 1F972DF7
E511B896 4A2AA058 98DC29EA 435A2C47 661574AC CC64640B F8F6C696 62928E5C
F06D3089 D0C01E23 15A4D41A 2F479A85 438A7573 92140BE7 554AD358 0E23B8AA
FFF4792C 1B8924CF 82149DAC 5D16A943 DA265D4A 709CAA45 366430CA 665B4205
FCA175E7 E06F5A5D 4CAE0457 AA859768 239916DC 0AF5DC81 8D9BEE59 2BA8D736
2398A35C BC616928 D750C2B5 DE97C4E4 65019AB7 D0AEA47D 80DCACAB 1DEA15D6
4A66F1B9 458BA75F E92BD366 4396B494 F76C557B F2D7D672 B58B24BC 2745EA92
CB46D352 BDB5BCE3 6DCAFC41 B62657BA F0E8E37D 8A7051CA B63B8D9D F8667B3B
B4DEE6B5 74A075A2 287D5A62 54BAD63C A5C515E0 731B2CC2 F2561EA0 5589E517
2BEB57FA 97FAA37D 94EA13BA 69CEFE43 1EBED5E9 23658A65 C8D237B8 95CDBFED
77A8BFC0 16A17F96 A51A6B07 5B16D603 53D1BE5D 06A0897A AF47D268 9882264B
FFEE418B 7B553E27 70C3BD10 79715BA2 EFDE6779 A5D56EE7 4D4AA16B 0AE519B6
DD11BA83 3BAC4A03 35DCB094 BFAE8F89 D1E403C8 9CBCA5AF 6C736CA4 DA075638
C25E15E6 614A67D3 EA671FB7 165C6E89 5C89DA27 4011A126 EAE893AC B1631707
16CDED08 6727AA46 D9FA607D BA5EEA66 97BAC6E5 1AE6F388 0DB2725F 5C5CCE2B
773DB306 E2EF550B E76337F4 1BCF3E8B 653FFB58 DCD6F9B0 DBF566E1 9D6AD5D4
F2281CC8 6EFDED89 BA39D64B 2AD0D754 AD226DBC F569B267 56C06671 3E631C44
E3435970 C616DB28 150A7E54 66F659C0 DD357405 7D38EC42 7275B2A5 627C61BC
064D46B4 D5CC1C46 36319CD8 D2CE16F5 CCA61433 AB3B16C8 5B8737CE FDE5F859
FF0B3B6B 337B99C7 BDF1205B 1D614947 F8948555 ABA5636B DDC66FC9 79C0F6D0
E72FF917 EBDA0711 DD9D56E1 81CDD7E0 7FA93FA8 866CE429 7BF2D20B EB18C146
E3F20BED E25A7E33 FFA3F502 388DFD57 6157B093 C79C01A5 8D9C4DE6 5386B186
E6E0E0B1 6D496D4B 7A14E12F 7077972B 5F525B87 FFD1F66F 63754DA0 78BA58B6
D0EE05F0 453BC3F5 F6D893BA FD1A3859 7E754137 3BB0D14D A7E7690B 42579EF2
DCABF479 38032BE9 42161D92 B14CF1A1 CDAA19E6 8796B1EC 0438B8D1 7C617C0B
171CC4ED 70B0D9BD D7568FBD 7EA95DA8 B05B3E69 621B6A7A A8A6497B 1D4BC944
A3E378D6 36092695 4A80F0FA 789CC12F B8B9612D C86D0B3E 55EAC502 F22B4D40
90D98B5C 74AC6F70 604C00B3 002B009E 00F9000A 000A000A 00B60015 005A00E2
002D00CA 000A000A 000A00B6 000A009B 000A000A 00B6000A 009B002B 00EE000A
000A00B6 000A00C7 000A00B6 004B00E2 000A000A 00B600CB 00C7004B 00E200A0
000100CA 005E000D 002B009E 000A000A 000A0015 005A00E2 00C7000A 000A0015
005A00E2 004B00E2 00C7000A 00150015 005A00E2 004B00E2 00D000F9 000A000A
000A00B6 0015005A 00E2002D 00CA000A 000A000A 00B6000A 009B000A 000A00B6
000A009B 000A000A 00B6000A 009B002B 00EE000A 000A00B6 000A00C7 000A00B6
004B00E2 000A000A 00B6000A 00C7000A 00B6004B 00E200A0 0001000A 000A00B6
00C700E6 004B00E2 00A00001 000A000A 00B600CB 003F00C7 004B00E2 00A00001
00CA005E 000D002B 009E00F9 000A000A 000A00B6 0015005A 00E2002D 00CA000A
000A000A 00B6000A 009B000A 000A00B6 000A009B 002B00EE 000A000A 00B6000A
00C7000A 00B6004B 00E2000A 000A00B6 00CB00C7 004B00E2 00A00001 00CA005E
000D002B 009E00F9 000A000A 000A00B6 0015005A 00E2002D 00CA000A 000A000A
00B6000A 009B000A 000A00B6 000A009B 002B00EE 000A000A 00B6000A 00C7000A
00B6004B 00E2000A 000A00B6 00E300E6 00500084 00A00001 000A000A 00B600CB
00C7004B 00E200A0 000100CA 005E000D 002B009E 000A000A 000A0015 005A00E2
00C7000A 000A0015 005A00E2 004B00E2 00C7000A 00150015 005A00E2 004B00E2
00D000F9 000A000A 000A00B6 0015005A 00E2002D 00CA000A 000A000A 00B6000A
009B000A 000A00B6 000A009B 002B00EE 000A000A 00B6000A 00C7000A 00B6004B
00E2000A 000A00B6 00C700E6 004B00E2 00A00001 000A000A 00B600CB 00C7004B
00E200A0 000100CA 005E000D 002B009E 00F9000A 000A000A 00B60015 005A00E2
002D00CA 000A000A 000A00B6 000A009B 000A000A 00B6000A 009B002B 00EE000A
000A00B6 000A00C7 000A00B6 004B00E2 000A000A 00B600C7 00E6004B 00E200A0
0001000A 000A00B6 00CB00C7 004B00E2 00A00001 00CA005E 000D002B 009E00C7
000A000A 0015005A 00E2004B 00E200C7 000A000A 0015005A 00E2004B 00E20056
007B004A 001B0011 00C100C1 00360036 00360036 00360036 00360036 00360036
00360036 00360036 00360036 00360036 00CA00CA 00150036 00C100CA 00CA00CA
00060018 003A000B 00CA00CA 00150036 00C100CA 00CA00CA 00060018 003A000B
00CA00CA 00150036 00C100CA 00CA00CA 00060018 003A000B 00CA00CA 00CA00CA
00CA00CA 00CA0015 003600C1 00CA00CA 00CA0006 0018003A 000B00CA 00CA0015
003600C1 00CA00CA 00CA0006 0018003A 000B00CA 00CA0015 003600C1 00CA00CA
00CA0006 0018003A 000B00CA 00CA00CA 00CA00CA 00CA00CA 00060018 003A000B
00CA0015 003600C1 00150036 00C100CA 00CA0006 0018003A 000B00CA 00CA00CA
00060018 003A000B 00CA00CA 00CA00CA 00CA00CA 00CA0015 003600C1 00CA00CA
00CA0006 0018003A 000B00CA 00CA00CA 00060018 003A000B 00CA0015 003600C1
00CA00CA 00060018 003A000B 00CA00CA 00CA00CA 00CA00CA 00150036 00C100CA
00CA00CA 00060018 003A000B 00CA0015 003600C1 00CA00CA 00CA0006 0018003A
000B00CA 00CA00CA 00CA0000 00100010 00100010 00100010 00100010 00200020
00200020 00200020 00200030 00300030 00300030 00300030 00400040 00400040
00400040 00400050 00500050 00500050 00500050 00600060 00600060 00600060
00600070 00700070 00700070 00700070 00800080 00800080 00800080 00800090
00900090 00900090 00900090 00A000A0 00A000A0 00A000A0 00A000B0 00B000B0
00B000B0 00B000B0 00C000C0 00C000C0 00C000C0 00C000D0 00D000D0 00D000D0
00D000D0 00E000E0 00E000E0 00E000E0 00E000F0 00F000F0 00F000F0 00F000F0
00010001 00010001 00010001 00010011 00110011 00110011 00110011 00210021
00210021 00210021 00210031 00310031 00310031 00310031 00510051 00510051
00510051 00510051 00510051 00510061 00610061 00610061 00610061 00610061
00610061 00610061 00610061 00610061 00710071 00710071 00710071 00710071
00710081 00810081 00810081 00810081 00810081 00710071 00910091 00910091
00910091 00910071 007100A1 00A100A1 00A100A1 00A100A1 00A10071 00710061
00510051 00510051 00C100C1 00C100C1 00C100C1 00C100C1 00C100C1 00C100D1
00D100D1 00D100D1 00D100D1 00D100D1 00D100D1 00D100D1 00D100D1 00D100D1
00E100E1 00E100E1 00E100E1 00E100E1 00E100F1 00F100F1 00F100F1 00F100F1
00F100F1 00E100E1 00020002 00020002 00020002 000200E1 00E10012 00120012
00120012 00120012 00E100E1 00D100C1 00C100C1 00C10032 00320032 00320032
00320032 00320032 00320032 00420042 00420042 00420042 00420042 00420042
00420042 00420042 00420042 00420052 00520052 00520052 00520052 00520052
00620062 00620062 00620062 00620062 00620052 00520072 00720072 00720072
00720072 00520052 00820082 00820082 00820082 00820052 00520042 00320032
00320032 00920092 00920092 00920092 00920092 00920092 00920092 00920092
00920092 00920092 00920092 00920092 009200B2 00B200B2 00B200B2 00B200B2
00B200B2 00B200B2 00C200C2 00C200C2 00C200C2 00C200C2 00C200C2 00C200C2
00C200C2 00C200C2 00C200D2 00D200D2 00D200D2 00D200D2 00D200D2 00E200E2
00E200E2 00E200E2 00E200E2 00E200D2 00D200F2 00F200F2 00F200F2 00F200F2
00D200D2 00030003 00030003 00030003 000300D2 00D200C2 00B200B2 00B200B2
00230023 00230023 00230023 00230023 00230023 00230033 00330033 00330033
00330033 00330033 00330033 00330033 00330033 00330033 00430043 00430043
00430043 00430043 00430053 00530053 00530053 00530053 00530053 00430043
00630063 00630063 00630063 00630043 00430073 00730073 00730073 00730073
00430043 00330023 00230023 00230093 00930093 00930093 00930093 00930093
00930093 00A300A3 00A300A3 00A300A3 00A300A3 00A300A3 00A300A3 00A300A3
00A300A3 00A300B3 00B300B3 00B300B3 00B300B3 00B300B3 00C300C3 00C300C3
00C300C3 00C300C3 00C300B3 00B300D3 00D300D3 00D300D3 00D300D3 00B300B3
00E300E3 00E300E3 00E300E3 00E300B3 00B300A3 00930093 00930093 00040004
00040004 00040004 00040004 00040004 00040004 00040004 00040004 00040004
00040004 00040004 00040024 00240024 00240024 00240024 00340034 00340034
00340034 00340034 00440044 00440044 00440044 00440044 00440054 00540054
00540054 00540054 00440044 00340024 00240024 00240074 00740074 00740074
00740074 00740074 00740074 00840084 00840084 00840084 00840084 00840084
00840084 00940094 00940094 00940094 00940094 009400A4 00A400A4 00A400A4
00A400A4 00A40094 009400B4 00B400B4 00B400B4 00B400B4 00940094 00840074
00740074 007400D4 00D400D4 00D400D4 00D400D4 00D400D4 00D400D4 00E400E4
00E400E4 00E400E4 00E400E4 00E400E4 00E400E4 00F400F4 00F400F4 00F400F4
00F400F4 00F40005 00050005 00050005 00050005 00F400F4 00E400D4 00D400D4
00D40035 00350035 00350035 00350035 00350035 00350035 00350035 00350035
00350035 00350035 00350035 00350035 00550055 00550055 00550055 00550055
00550055 00550065 00650065 00650065 00650065 00650065 00650065 00650065
00650065 00650065 00750075 00750075 00750075 00750075 00750085 00850085
00850085 00850085 00850085 00750075 00950095 00950095 00950095 00950075
007500A5 00A500A5 00A500A5 00A500A5 00A50075 00750065 00550055 00550055
00E500E5 00E500E5 00E500E5 00E500E5 00E500E5 00E500F5 00F500F5 00F500F5
00F500F5 00F500F5 00F500F5 00F50006 00060006 00060006 00060006 00060006
00160016 00160016 00160016 00160006 000600F5 00E500E5 00E500E5 00360036
00360036 00360036 00360036 00360036 00360046 00460046 00460046 00460046
00460046 00460046 00460056 00560056 00560056 00560056 00560056 00660066
00660066 00660066 00660056 00560076 00760076 00760076 00760076 00560056
00460036 00360036 003600B6 00B600B6 00B600B6 00B600B6 00B600B6 00B600B6
00B600B6 00B600B6 00B600B6 00B600B6 00B600B6 00B600B6 00E600E6 00E600E6
00E600E6 00E600E6 00E600E6 00E600F6 00F600F6 00F600F6 00F600F6 00F600F6
00F600F6 00F60007 00070007 00070007 00070007 00070007 00170017 00170017
00170017 00170007 00070027 00270027 00270027 00270027 00070007 00F600E6
00E600E6 00E60057 00570057 00570057 00570057 00570057 00570057 00670067
00670067 00670067 00670067 00670067 00670067 00770077 00770077 00770077
00770077 00770087 00870087 00870087 00870087 00770077 00970097 00970097
00970097 00970077 00770067 00570057 00570057 00B700B7 00B700B7 00B700B7
00B700B7 00B700B7 00B700B7 00B700B7 00B700B7 00B70041 00410010 00100000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000071 00810091 00910091 009100A1 00510000 00510051 005100E1
00F10002 00020002 00020012 00C10000 00C100C1 00C10052 00620072 00720072
00720082 00320000 00320032 00320092 00920092 00920092 00D200E2 00F200F2
00F200F2 000300B2 000000B2 00B200B2 00430053 00630063 00630063 00730023
00000023 00230023 00B300C3 00D300D3 00D300D3 00E30093 00000093 00930093
00040004 00040004 00040044 00540000 00240024 00240094 00A400A4 00A400A4
00A400A4 00B40074 00000074 00740074 00F40005 00D40000 00D400D4 00D40035
00350035 00350035 00750085 00950095 00950095 00A50055 00000055 00550055
00060016 00E50000 00E500E5 00E50056 00660066 00660076 00360000 00360036
003600B6 00B600B6 00B600B6 00070017 00170017 00170027 00E60000 00E600E6
00E60077 00870087 00870087 00970057 00000057 00570057 00B700B7 00B700B7
00000010 00100010 00A00010 001000C1 00100010 005000C0 00F00050 00500010
00100050 00C000F0 00500050 00100010 005000C0 00F00050 00500010 00100050
00C000F0 00500050 00100010 006000D0 00010060 00600010 00100060 00D00001
00600060 00100010 005000C0 00F00050 00500010 00100070 00E00011 00700070
00100010 006000D0 00010060 00600010 00100050 00C000F0 00500050 00100010
005000C0 00F00050 00500010 00100070 00E00011 00700070 00100010 004000B0
00E00040 00400010 00100050 00C000F0 00500050 00100010 006000D0 00010060
00600010 00100060 00D00001 00600060 00100010 006000D0 00010060 00600010
00100050 00C000F0 00500050 001000A0 00E00021 00410041 002200E0 00E000A0
00A000B2 008000E0 00800081 008000A1 000200A1 00A200A1 00C20023 00C200F3
00C20030 00800090 00B000B0 00210011 00410041 00110011 00700090 00900041
00310061 00610031 00310090 00900070 00900090 00110021 00110011 00900090
00700090 00900091 00910071 00710071 00900090 00300030 00300030 003000A0
00E00021 00410041 002200E0 00E000A0 00A000B2 008000E0 00800081 008000A1
000200A1 00A200A1 00C20023 00C200F3 00C20030 00800090 00B000B0 00210011
00410041 00110011 00700090 00900041 00310061 00610031 00310090 00900070
00900090 00110021 00110011 00900090 00700090 00900091 00710071 00710090
00900030 00300030 00300030 00A000E0 00210041 00410022 00E000E0 00A000A0
00B20080 00E00080 00810080 00A10002 00A100A2 00A100C2 002300C2 00F300C2
00300080 009000B0 00B00021 00110041 00410011 00110070 00900090 00410031
00610061 00310031 00900090 00700090 00900011 00210011 00110090 00900070
00900090 00910071 00710071 00900090 00300030 00300030 00300030 007000B0
00F00070 00700011 00210061 00A10021 00210070 007000C1 00D10012 005200D1
00D10070 00700030 00A000E0 00210041 00410081 00E000E0 00A000A0 00120080
00E00080 00A10080 00C10022 00C100E2 00C10003 00630003 00040003 00300080
009000B0 00B00081 007100A1 00A10071 00710070 00900090 00410031 00610061
00310031 00900090 00700090 00900011 00210011 00110090 00900070 00900090
00410021 00210021 00900090 00300030 00300030 003000A0 00E00021 00410041
008100E0 00E000A0 00A00012 008000E0 008000A1 008000C1 002200C1 00E200C1
00030063 00030004 00030030 00800090 00B000B0 00810071 00A100A1 00710071
00700090 00900041 00310061 00610031 00310090 00900070 00900090 00110021
00110011 00900090 00700090 00900041 00210021 00210090 00900030 00300030
00300030 00A000E0 00210041 00410081 00E000E0 00A000A0 00120080 00E00080
00A10080 00C10022 00C100E2 00C10003 00630003 00040003 00300080 009000B0
00B00081 007100A1 00A10071 00710070 00900090 00410031 00610061 00310031
00900090 00700090 00900011 00210011 00110090 00900070 00900090 00410021
00210021 00900090 00300030 00300030 00300030 008000C0 00010080 00800021
00310071 00C10031 00310080
        </binaryData>
      </image>
      <roundedRectangle name="B_7">
        <geometryInfo x="6.87500" y="0.50000" width="1.12500" height="0.31250"
        />
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray8"
         linePattern="solid"/>
        <points>
          <point x="6.87500" y="0.50000"/>
          <point x="1.12500" y="0.31250"/>
          <point x="0.13794" y="0.13794"/>
        </points>
      </roundedRectangle>
      <text name="B_6" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="7.00000" y="0.50000" width="0.96875" height="0.26038"
        />
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[g~mK-9.1]]>
          </string>
        </textSegment>
      </text>
      <text name="B_4" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="2.43750" y="0.68750" width="3.06250" height="0.25000"
        />
        <visualSettings lineForegroundColor="gray92"/>
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[g~j¨ ms‡hvRb Ki `vwLjcÎ]]>
          </string>
        </textSegment>
      </text>
      <text name="B_2" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="2.43750" y="0.93750" width="3.06250" height="0.26038"
        />
        <visualSettings lineForegroundColor="gray92"/>
        <textSegment>
          <font face="SutonnyMJ" size="10"/>
          <string>
          <![CDATA[[wewa 47 Gi Dc-wewa (1) `ªóe¨]]]>
          </string>
        </textSegment>
      </text>
      <text name="B_1" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="2.43750" y="0.12500" width="3.06250" height="0.56250"
        />
        <visualSettings lineForegroundColor="gray92"/>
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[MYcÖRvZš¿x evsjv‡`k miKvi, 
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="0"/>
          <string>
          <![CDATA[RvZxq ivR¯^ †evW©, XvKv|]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="SutonnyMJ" size="16"/>
          <string>
          <![CDATA[
]]>
          </string>
        </textSegment>
      </text>
    </margin>
  </section>
  </layout>
  <parameterForm>
  <field name="PF_P_date1" source="P_date1" pageNumber="1" minWidowLines="1"
   spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="0.78430" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_P_date2" source="P_date2" pageNumber="1" minWidowLines="1"
   spacing="0">
    <font size="0"/>
    <geometryInfo x="1.50000" y="1.11755" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <field name="PF_COM_ID" source="G_COMPANY_ID" pageNumber="1"
   minWidowLines="1" spacing="0">
    <font size="0"/>
    <geometryInfo x="1.48950" y="1.49255" width="2.00000" height="0.26428"/>
    <visualSettings lineWidth="1" linePattern="solid"/>
  </field>
  <text name="PB_2" pageNumber="1" minWidowLines="1">
    <textSettings justify="center" spacing="single"/>
    <geometryInfo x="0.86816" y="0.49304" width="2.29138" height="0.18042"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="10" bold="yes"/>
      <string>
      <![CDATA[VAT - 19]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_P_date1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="0.82629" width="0.84021" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[From Date :]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_P_date2" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.24316" y="1.15955" width="0.92346" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[To Date :]]>
      </string>
    </textSegment>
  </text>
  <text name="PB_1" pageNumber="1" minWidowLines="1">
    <textSettings spacing="single"/>
    <geometryInfo x="0.27441" y="1.58667" width="0.92346" height="0.14929"/>
    <visualSettings lineWidth="1"/>
    <textSegment>
      <font face="MS Sans Serif" size="8" bold="yes"/>
      <string>
      <![CDATA[COM ID :]]>
      </string>
    </textSegment>
  </text>
  </parameterForm>
  <programUnits>
    <function name="v1formula" returnType="number">
      <textSource>
      <![CDATA[function V1Formula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.INV_QTY,0)*nvl(b.TOT_TRADE_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and B.VAT_TYPE=1
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v7formula" returnType="number">
      <textSource>
      <![CDATA[function V7Formula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_P a, goods_rec_d_P b, prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='O'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a, goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='O'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v2formula" returnType="number">
      <textSource>
      <![CDATA[function V2Formula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.INV_QTY,0)*nvl(b.TOT_TRADE_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and B.VAT_TYPE=2
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v3formula" returnType="number">
      <textSource>
      <![CDATA[function V3Formula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.INV_QTY,0)*nvl(b.TOT_TRADE_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and b.INV_TYPE='X'
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v4formula" returnType="number">
      <textSource>
      <![CDATA[function V4Formula return Number is
v_sv number(16,4);

begin
  
  select SUM(B.TOT_AMOUNT) --sum(nvl(b.INV_QTY,0)*nvl(b.TOT_TRADE_PRICE,0)) 
  into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and b.INV_TYPE='N'
  and a.company_id = :g_company_id
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;

]]>
      </textSource>
    </function>
    <function name="v5formula" returnType="number">
      <textSource>
      <![CDATA[function V5Formula return Number is
v_sv number(20,4);

begin
  
  select sum(nvl(b.INV_QTY,0)*nvl(b.TOT_TRADE_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and b.INV_TYPE='H'
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v8formula" returnType="number">
      <textSource>
      <![CDATA[function V8Formula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='EI'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='EI'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v9formula" returnType="number">
      <textSource>
      <![CDATA[function V9Formula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID = b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE in ('SL','SS')
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE in ('SL','SS')
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;

]]>
      </textSource>
    </function>
    <function name="v10formula" returnType="number">
      <textSource>
      <![CDATA[function V10Formula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m a,goods_rec_d b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='SI'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='SI'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v11formula" returnType="number">
      <textSource>
      <![CDATA[function V11Formula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b, prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='FA'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m a, goods_rec_d b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and a.company_id = :g_company_id
  and b.product_id=c.product_id
  and a.REC_TYPE='FA'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v4aformula" returnType="number">
      <textSource>
      <![CDATA[function V4AFormula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.TOT_VAT_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and b.INV_TYPE='N'
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v4bformula" returnType="number">
      <textSource>
      <![CDATA[function V4BFormula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.SD,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and A.INV_TYPE='N'  
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v5aformula" returnType="number">
      <textSource>
      <![CDATA[function V5AFormula return Number is
v_sv number(20,4);

begin
  
  select sum(nvl(b.TOT_VAT_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and A.INV_TYPE='H'
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v9aformula" returnType="number">
      <textSource>
      <![CDATA[function V9AFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE in ('SL','SS')
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_fg a, goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE in ('SL','SS')
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;

]]>
      </textSource>
    </function>
    <function name="v9bformula" returnType="number">
      <textSource>
      <![CDATA[function V9BFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE ='ZL'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE ='ZI'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;

]]>
      </textSource>
    </function>
    <function name="v6formula" returnType="number">
      <textSource>
      <![CDATA[function V6Formula return Number is
begin
  RETURN NVL(:V4A,0)+NVL(:V4B,0)+NVL(:V5A,0);
end;]]>
      </textSource>
    </function>
    <function name="v10aformula" returnType="number">
      <textSource>
      <![CDATA[function V10AFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='SI'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='SI'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v10bformula" returnType="number">
      <textSource>
      <![CDATA[function V10BFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and a.company_id = :g_company_id
  and b.product_id=c.product_id
  and a.REC_TYPE='ZI'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='ZI'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v11aformula" returnType="number">
      <textSource>
      <![CDATA[function V11AFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='FA'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='FA'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v11bformula" returnType="number">
      <textSource>
      <![CDATA[function V11BFormula return Number is
v_sv number(20,2);

begin
 select sum(nvl(b.PO_OTH,0)) into v_sv
  from goods_rec_m_p a, goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.company_id = :g_company_id
  and a.REC_TYPE='FA'
  and a.rec_date between :p_date1 and :p_date2;
  RETURN v_sv;
  
  
end;]]>
      </textSource>
    </function>
    <function name="v12formula" returnType="number">
      <textSource>
      <![CDATA[function V12Formula return Number is
begin
  RETURN NVL(:V9A,0)+NVL(:V10A,0)+NVL(:V11A,0);
end;]]>
      </textSource>
    </function>
    <function name="v13formula" returnType="number">
      <textSource>
      <![CDATA[FUNCTION v13formula
   RETURN NUMBER
IS
   v_tax   NUMBER (20, 6);
   v_flag number;
   
BEGIN
     SELECT SUM (dd.vat)
     INTO v_tax
     FROM VDS_APP DD
    WHERE DD.VDS_date BETWEEN :p_date1 AND :p_date2
    and COMPANY_ID = :g_company_id;
   RETURN v_tax;
END;]]>
      </textSource>
    </function>
    <function name="v14formula" returnType="number">
      <textSource>
      <![CDATA[function V14Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID='25'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="v15formula" returnType="number">
      <textSource>
      <![CDATA[FUNCTION V15Formula
   RETURN NUMBER
IS
   V3   NUMBER (22, 6);
BEGIN
   SELECT SUM (VAT2)
     INTO v3
     FROM (SELECT SUM (NVL (b.VAT2, 0)) VAT2
             --
             FROM GOODS_DISTRIBUTION_M_P a, GOODS_DISTRIBUTION_D_P b
            WHERE     a.DISTRIBUTION_NO = b.DISTRIBUTION_NO
                  AND a.COMPANY_ID = :G_COMPANY_ID
                  AND STATUS = 'P'
                  AND a.DELIVERY_DATE BETWEEN :P_date1 AND :P_date2
           UNION ALL
           SELECT SUM (NVL (b.VAT2, 0)) VAT2
             -- INTO v3
             FROM GOODS_DISTRIBUTION_M_FG a, GOODS_DISTRIBUTION_D_FG b
            WHERE     a.DISTRIBUTION_NO = b.DISTRIBUTION_NO
                  AND a.COMPANY_ID = :G_COMPANY_ID
                  AND STATUS = 'P'
                  AND a.DELIVERY_DATE BETWEEN :P_date1 AND :P_date2);

   RETURN V3;
END;]]>
      </textSource>
    </function>
    <function name="v16formula" returnType="number">
      <textSource>
      <![CDATA[function V16Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID='27'
	and a.COMPANY_ID = :G_COMPANY_ID
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="v17formula" returnType="number">
      <textSource>
      <![CDATA[function V17Formula return Number is
begin
  RETURN NVL(:V13,0)+NVL(:V14,0)+NVL(:V15,0)+NVL(:V16,0);
end;]]>
      </textSource>
    </function>
    <function name="v18formula" returnType="number">
      <textSource>
      <![CDATA[function V18Formula return Number is
V_TAX NUMBER(20,6);
begin
  SELECT  SUM(TAX_CERTIFICATE_D.vat) INTO V_TAX
	FROM TAX_CERTIFICATE_M, TAX_CERTIFICATE_D
	WHERE TAX_CERTIFICATE_M.TCM_ID=TAX_CERTIFICATE_D.TCM_ID
	AND TAX_CERTIFICATE_M.COMPANY_ID = :G_COMPANY_ID
	AND TAX_CERTIFICATE_M.TCM_DATE BETWEEN  :p_date1 AND :p_date2;
	RETURN V_TAX;

end;
  
  /*select sum(nvl(b.STAX,0)) into v_sv
  from sales.invoice_m a,sales.invoice_d b
  where a.inv_no=b.inv_no
  and A.INV_TYPE='N'
  and a.delivery_date between :p_date1 and :p_date2;
  return(v_sv);
end;
V_TAX NUMBER(20,6);
begin
  SELECT  SUM(TAX_CERTIFICATE_D.TAX) INTO V_TAX
	FROM RAW04.TAX_CERTIFICATE_M,RAW04.TAX_CERTIFICATE_D
	WHERE TAX_CERTIFICATE_M.TCM_ID=TAX_CERTIFICATE_D.TCM_ID
	AND TAX_CERTIFICATE_M.TCM_DATE BETWEEN  :p_date1 AND :p_date2;
	RETURN V_TAX;
end;*/]]>
      </textSource>
    </function>
    <function name="v19formula" returnType="number">
      <textSource>
      <![CDATA[function V19Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID='32'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="v20formula" returnType="number">
      <textSource>
      <![CDATA[function V20Formula return Number is
/*V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  sales.VAT_PAYMENT_M a, sales.VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID='20'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;*/
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.REBATE,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  ---and a.REC_TYPE='SI'
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.RBT_AMOUNT,0)) into v_sv1
  from goods_rec_m a,goods_rec_d b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
 --- and a.REC_TYPE='SI'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v21formula" returnType="number">
      <textSource>
      <![CDATA[function V21Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='33'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="v22formula" returnType="number">
      <textSource>
      <![CDATA[function V22Formula return Number is
begin
  RETURN NVL(:V18,0)+NVL(:V31,0)+NVL(:V31_A,0)+NVL(:V19,0);
end;]]>
      </textSource>
    </function>
    <function name="v23formula" returnType="number">
      <textSource>
      <![CDATA[function V23Formula return Number is
begin
  RETURN (NVL(:V9ANEW,0)-NVL(:V23ANEW,0)+NVL(:V17,0)-NVL(:V22,0));
end;

]]>
      </textSource>
    </function>
    <function name="v24formula" returnType="number">
      <textSource>
      <![CDATA[function V24Formula return Number is
AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID ='52';

RETURN(AMT);
END;


















/*V4A number(20,2);
V4B number(20,2);
V5A number(20,2);
V9A number(20,2);
V10A number(20,2);
V11A number(20,2);
V13 number(20,2);
V1416 number(20,2);
V15  number(20,2);
V18 number(20,2);
V19 number(20,2);
V2021 number(20,2);
V6 number(20,2);
V12 number(20,2);
V17  number(20,2);
V22  number(20,2);
V25  number(20,2);
V01 number(20,2);
begin
  select sum(nvl(b.TOT_VAT_PRICE,0)) into V4A
  from sales.invoice_m a,sales.invoice_d b,sales.product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and A.INV_TYPE='N'
  and a.delivery_date < :p_date1 ;

  select sum(nvl(b.TOT_VAT_PRICE,0)) into V4B
  from sales.invoice_m a,sales.invoice_d b,sales.product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and A.INV_TYPE='N'
  and a.delivery_date < :p_date1 ;

  select sum(nvl(b.TOT_VAT_PRICE,0)) into V5A
  from sales.invoice_m a,sales.invoice_d b,sales.product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and A.INV_TYPE='F'
  and a.delivery_date < :p_date1 ;
  V6:=NVL(V4A,0)+NVL(V4B,0)+NVL(V5A,0);
  
  select sum(nvl(b.VAT,0)) into V9A
  from raw04.goods_rec_m a,raw04.goods_rec_d b,raw04.prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='SL'
  and a.rec_date < :p_date1 ;
  
  select sum(nvl(b.VAT,0)) into V10A
  from raw04.goods_rec_m a,raw04.goods_rec_d b,raw04.prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='SI'
  and a.rec_date < :p_date1 ;
  
  select sum(nvl(b.VAT,0)) into V11A
  from raw04.goods_rec_m a,raw04.goods_rec_d b,raw04.prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='FA'
  and a.rec_date < :p_date1 ;
  
  V12:=NVL(V9A,0)+NVL(V10A,0)+NVL(V11A,0);
  
  SELECT  SUM(TAX_CERTIFICATE_D.TAX) INTO V13
	FROM RAW04.TAX_CERTIFICATE_M,RAW04.TAX_CERTIFICATE_D
	WHERE TAX_CERTIFICATE_M.TCM_ID=TAX_CERTIFICATE_D.TCM_ID
	AND TAX_CERTIFICATE_M.TCM_DATE < :p_date1 ;
	
	select sum(nvl(b.AMOUNT,0)) into V1416
  from  sales.VAT_PAYMENT_M a, sales.VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID IN ('14','16')
  and a.vp_date < :p_date1 ;
  
  select sum(NVL(b.VAT2,0)) into V15
  from RAW04.GOODS_DISTRIBUTION_M a, RAW04.GOODS_DISTRIBUTION_D b
  where a.DISTRIBUTION_NO=b.DISTRIBUTION_NO
  and a.DELIVERY_DATE < :p_date1 ;
  
  
  V17:=NVL(V13,0)+NVL(V1416,0)+NVL(15,0);
  
  select sum(nvl(b.STAX,0)) into V18
  from sales.invoice_m a,sales.invoice_d b,sales.product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and A.INV_TYPE='N'
  and a.delivery_date < :p_date2;
  
  
  
  select sum(nvl(b.vat1,0)) into V19
  from sales.return_m a,sales.return_d b
  where a.return_no=b.return_no
  and a.return_date < :p_date2;
  
  select sum(nvl(b.AMOUNT,0)) into V2021
  from  sales.VAT_PAYMENT_M a, sales.VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID IN ('201')
  and a.vp_date < :p_date1 ;
  
  
  
  V22:=NVL(V18,0)+NVL(V19,0)+NVL(2021,0);
  
  
  select sum(nvl(b.AMOUNT,0)) into V25
  from  sales.VAT_PAYMENT_M a, sales.VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID='25'
  and a.vp_date < :p_date1 ;
  
  
  select sum(nvl(b.AMOUNT,0)) into V01
  from  sales.VAT_PAYMENT_M a, sales.VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID ='01'
  and a.vp_date < :p_date1 ;
  
  RETURN -NVL(V01,0)+NVL(V25,0);
  
  --NVL(V6,0)-NVL(V12,0)+NVL(V17,0)-NVL(V22,0)
  
 	
 	
 
end;
*/]]>
      </textSource>
    </function>
    <function name="v25formula" returnType="number">
      <textSource>
      <![CDATA[function V25Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.sd,0)) into v2
  from  GOODS_DISTRIBUTION_M a, GOODS_DISTRIBUTION_D b
 	where  a.DISTRIBUTION_NO=b.DISTRIBUTION_NO
 	and a.COMPANY_ID = :G_COMPANY_ID
	--and b.VAT_PT_ID='25'
  and a.DELIVERY_DATE BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="v26formula" returnType="number">
      <textSource>
      <![CDATA[function V26Formula return Number is
v_sv number(20,2);

begin
 select sum(nvl(b.VAT,0)) into v_sv
  from RETURN_M a,RETURN_D b
  where a.rtn_id =b.rtn_id
  and a.COMPANY_ID = :G_COMPANY_ID
 -- and a.REC_TYPE='SL'
  and a.RETURN_DATE between :p_date1 and :p_date2;
  RETURN v_sv;
  
  
end;]]>
      </textSource>
    </function>
    <function name="v27formula" returnType="number">
      <textSource>
      <![CDATA[function V27Formula return Number is
V2 NUMBER(20,6);
begin
  
  RETURN 0;
end;]]>
      </textSource>
    </function>
    <function name="v28formula" returnType="number">
      <textSource>
      <![CDATA[function V28Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	  and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='41'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="v29formula" returnType="number">
      <textSource>
      <![CDATA[function V29Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	  and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='53'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
    <function name="v30formula" returnType="number">
      <textSource>
      <![CDATA[function V30Formula return Number is
begin
  RETURN NVL(:V23,0)-NVL(:V25,0)-NVL(:V26,0)-NVL(:V27,0);
end;]]>
      </textSource>
    </function>
    <function name="v5bformula" returnType="number">
      <textSource>
      <![CDATA[function V5BFormula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.SD,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and A.INV_TYPE='H'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v7newformula" returnType="number">
      <textSource>
      <![CDATA[function V7NEWFormula return Number is
v_sv number(20,4);

begin
  
  SELECT SUM (NVL (b.INV_QTY, 0) * NVL (b.TOT_TRADE_PRICE, 0))
  INTO v_sv
  FROM invoice_m a, invoice_d b, product_info c
 WHERE     a.inv_no = b.inv_no
       AND b.product_id = c.product_id
       AND b.INV_TYPE = 'O'
       AND a.COMPANY_ID = :G_COMPANY_ID
       AND a.status = 'P'
       AND a.INV_DATE BETWEEN :p_date1 AND :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v7anewformula" returnType="number">
      <textSource>
      <![CDATA[function V7ANEWFormula return Number is
v_sv number(20,4);

begin
  
  select sum(nvl(b.TOT_VAT_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and b.inv_type = 'O'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v7bnewformula" returnType="number">
      <textSource>
      <![CDATA[function V7BNEWFormula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.SD,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and B.VAT_TYPE=7
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v8newformula" returnType="number">
      <textSource>
      <![CDATA[function V8NEWFormula return Number is
v_sv number(20,4);

begin
  
  select sum(nvl(b.INV_QTY,0)*nvl(b.TOT_TRADE_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and B.VAT_TYPE=8
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v8anewformula" returnType="number">
      <textSource>
      <![CDATA[function V8ANEWFormula return Number is
v_sv number(20,4);

begin
  
 select sum(nvl(b.TOT_VAT_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and B.VAT_TYPE=8
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v8bnewformula" returnType="number">
      <textSource>
      <![CDATA[function V8BNEWFormula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.SD,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and B.VAT_TYPE=8
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v6newformula" returnType="number">
      <textSource>
      <![CDATA[function V6NEWFormula return Number is
v_sv number(20,4);

begin
  
  select sum(nvl(b.INV_QTY,0)*nvl(b.TOT_TRADE_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and B.VAT_TYPE=6
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v6anewformula" returnType="number">
      <textSource>
      <![CDATA[function V6ANEWFormula return Number is
v_sv number(20,4);

begin
  
  select sum(nvl(b.TOT_VAT_PRICE,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and B.VAT_TYPE=6
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v6bnewformula" returnType="number">
      <textSource>
      <![CDATA[function V6BNEWFormula return Number is
v_sv number(16,4);

begin
  
  select sum(nvl(b.SD,0)) into v_sv
  from invoice_m a,invoice_d b,product_info c
  where a.inv_no=b.inv_no
  and b.product_id=c.product_id
  and B.VAT_TYPE=6
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.INV_DATE between :p_date1 and :p_date2;
  return(v_sv);
end;]]>
      </textSource>
    </function>
    <function name="v9newformula" returnType="number">
      <textSource>
      <![CDATA[function V9NEWFormula return Number is
begin
  RETURN(NVL(:V1,0)+NVL(:V2,0)+NVL(:V3,0)+NVL(:V4,0)+NVL(:V5,0)+NVL(:V6NEW,0)+NVL(:V7NEW,0)+NVL(:V8NEW,0));
end;]]>
      </textSource>
    </function>
    <function name="v9anewformula" returnType="number">
      <textSource>
      <![CDATA[function V9ANEWFormula return Number is
begin
  RETURN(NVL(:V4A,0)+NVL(:V5A,0)+NVL(:V6ANEW,0)+NVL(:V7ANEW,0)+NVL(:V8ANEW,0));
end;]]>
      </textSource>
    </function>
    <function name="v9bnewformula" returnType="number">
      <textSource>
      <![CDATA[function V9BNEWFormula return Number is
begin
  RETURN(NVL(:V4B,0)+NVL(:V5B,0)+NVL(:V6BNEW,0)+NVL(:V7BNEW,0)+NVL(:V8BNEW,0));
end;]]>
      </textSource>
    </function>
    <function name="v10newformula" returnType="number">
      <textSource>
      <![CDATA[function V10NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE='ZL'
    and a.COMPANY_ID = :G_COMPANY_ID
  and status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.ASS_VALUE,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='ZL'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.rec_date between :p_date1 and :p_date2;
  
    
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v11newformula" returnType="number">
      <textSource>
      <![CDATA[function V11NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE='ZI'
    and a.COMPANY_ID = :G_COMPANY_ID
    and status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.ASS_VALUE,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='ZI'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  

  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="cf_1formula" returnType="number">
      <textSource>
      <![CDATA[function CF_1Formula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
v_sv2 number(16,2);
begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='EL'
    and a.COMPANY_ID = :G_COMPANY_ID
  and status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.ASS_VALUE,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='EL'
    and a.COMPANY_ID = :G_COMPANY_ID
   and a.status = 'P'
  and a.rec_date between :p_date1 and :p_date2;
  

  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0);  
  
end;]]>
      </textSource>
    </function>
    <function name="v13newformula" returnType="number">
      <textSource>
      <![CDATA[function V13NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='EI'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.REBATE_MONTH  between :p_date1 and :p_date2;
  
  select sum(nvl(b.ASS_VALUE,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_FG b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='EI'
    and a.COMPANY_ID = :G_COMPANY_ID
   and a.status = 'P'
 
  and a.rec_date between :p_date1 and :p_date2;
  

  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0);  
end;]]>
      </textSource>
    </function>
    <function name="v14newformula" returnType="number">
      <textSource>
      <![CDATA[function V14NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;
v_rbt NUMBER;

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='SL'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and nvl(rebate_flag,0) = 0
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='SL'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P' 
  and nvl(rebate_flag,0) = 0
  and a.rec_date between :p_date1 and :p_date2;
  
	select sum(RB.AMOUNT) into v_rbt
		from rebate_app rb
	where rb.company_id = :G_COMPANY_ID
	and rb.REC_TYPE='SL'
		and rebate_date between :p_date1 and :p_date2;
  
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0) + NVL(v_rbt,0) ;
  
  
end;]]>
      </textSource>
    </function>
    <function name="v15newformula" returnType="number">
      <textSource>
      <![CDATA[function V15NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;
v_rbt NUMBER;

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='SI'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and nvl(rebate_flag,0) = 0
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='SI'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P' 
  and nvl(rebate_flag,0) = 0
  and a.rec_date between :p_date1 and :p_date2;
  
	select sum(RB.AMOUNT) into v_rbt
		from rebate_app rb
	where rb.company_id = :G_COMPANY_ID
	and rb.REC_TYPE='SI'
		and rebate_date between :p_date1 and :p_date2;
  
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0) + NVL(v_rbt,0) ;
  
  
end;]]>
      </textSource>
    </function>
    <function name="v16newformula" returnType="number">
      <textSource>
      <![CDATA[function V16NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;
v_rbt NUMBER;

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='OL'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and nvl(rebate_flag,0) = 0
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='OL'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P' 
  and nvl(rebate_flag,0) = 0
  and a.rec_date between :p_date1 and :p_date2;
  
	select sum(RB.AMOUNT) into v_rbt
		from rebate_app rb
	where rb.company_id = :G_COMPANY_ID
	and rb.REC_TYPE='OL'
		and rebate_date between :p_date1 and :p_date2;
  
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0) + NVL(v_rbt,0) ;
  
  
end;]]>
      </textSource>
    </function>
    <function name="v17newformula" returnType="number">
      <textSource>
      <![CDATA[function V17NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;
v_rbt NUMBER;

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='OI'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and nvl(rebate_flag,0) = 0
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='OI'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P' 
  and nvl(rebate_flag,0) = 0
  and a.rec_date between :p_date1 and :p_date2;
  
	select sum(RB.AMOUNT) into v_rbt
		from rebate_app rb
	where rb.company_id = :G_COMPANY_ID
	and rb.REC_TYPE='OI'
		and rebate_date between :p_date1 and :p_date2;
  
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0) + NVL(v_rbt,0) ;
  
  
end;]]>
      </textSource>
    </function>
    <function name="v18newformula" returnType="number">
      <textSource>
      <![CDATA[function V18NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='TR'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='TR'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v19newformula" returnType="number">
      <textSource>
      <![CDATA[function V19NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;

begin
  select sum(nvl(b.value,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE='FR'
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.value,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='FR'
    and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.rec_date between :p_date1 and :p_date2;
  

  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0);  
  
  
end;]]>
      </textSource>
    </function>
    <function name="v20newformula" returnType="number">
      <textSource>
      <![CDATA[function V20NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;

begin
  select sum(nvl(b.value,0)) + SUM(NVL(B.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE='NR'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.ASS_VALUE,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='NR'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  

  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0);  
  
  
end;]]>
      </textSource>
    </function>
    <function name="v21newformula" returnType="number">
      <textSource>
      <![CDATA[function V21NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) + SUM(NVL(B.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='NM'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.ASS_VALUE,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='NM'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+ NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v22newformula" returnType="number">
      <textSource>
      <![CDATA[function V22NEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) + SUM(NVL(B.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='NL'
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.ASS_VALUE,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='NL'
and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="f_3formattrigger">
      <textSource>
      <![CDATA[function F_3FormatTrigger return boolean is
begin
  
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="v23newformula" returnType="number">
      <textSource>
      <![CDATA[function V23NEWFormula return Number is
begin
  RETURN(NVL(:V10NEW,0)+NVL(:V11NEW,0)+NVL(:V12NEW,0)+NVL(:V13NEW,0)+NVL(:V14NEW,0)+NVL(:V15NEW,0)+NVL(:V16NEW,0)+NVL(:V17NEW,0)+NVL(:V18NEW,0)+NVL(:V19NEW,0)+NVL(:V20NEW,0)+NVL(:V21NEW,0)+NVL(:V22NEW,0));
end;]]>
      </textSource>
    </function>
    <function name="v14anewformula" returnType="number">
      <textSource>
      <![CDATA[function V14ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
v_sv2 number(16,2);
v_rbt number;
begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE = 'SL'
  and a.COMPANY_ID = :G_COMPANY_ID
  and nvl(rebate_flag,0) = 0
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('SL','SS')
  and a.COMPANY_ID = :G_COMPANY_ID
  and nvl(rebate_flag,0) = 0
  and a.status = 'P' 
  and a.rec_date between :p_date1 and :p_date2;
  
    --and nvl(rebate_flag,0) = 0

select sum(RB.vat) into v_rbt
		from rebate_app rb
	where rb.company_id = :G_COMPANY_ID
	and rb.REC_TYPE='SL'
		and rebate_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0) + nvl(v_rbt,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v15anewformula" returnType="number">
      <textSource>
      <![CDATA[function V15ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
v_sv2 number(16,2);
v_rbt number;
begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE = 'SI'
  and a.COMPANY_ID = :G_COMPANY_ID
  and nvl(rebate_flag,0) = 0
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('SI')
  and a.COMPANY_ID = :G_COMPANY_ID
  and nvl(rebate_flag,0) = 0
  and a.status = 'P' 
  and a.rec_date between :p_date1 and :p_date2;
  
    --and nvl(rebate_flag,0) = 0

select sum(RB.vat) into v_rbt
		from rebate_app rb
	where rb.company_id = :G_COMPANY_ID
	and rb.REC_TYPE='SI'
		and rebate_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0) + nvl(v_rbt,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v16anewformula" returnType="number">
      <textSource>
      <![CDATA[function V16ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
v_sv2 number(16,2);
v_rbt number;
begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE = 'OL'
  and a.COMPANY_ID = :G_COMPANY_ID
  and nvl(rebate_flag,0) = 0
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('OL')
  and a.COMPANY_ID = :G_COMPANY_ID
  and nvl(rebate_flag,0) = 0
  and a.status = 'P' 
  and a.rec_date between :p_date1 and :p_date2;
  


select sum(RB.vat) into v_rbt
		from rebate_app rb
	where rb.company_id = :G_COMPANY_ID
	and rb.REC_TYPE='OL'
		and rebate_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0) + nvl(v_rbt,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v17anewformula" returnType="number">
      <textSource>
      <![CDATA[function V17ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
v_sv2 number(16,2);
v_rbt number;
begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE = 'OI'
  and a.COMPANY_ID = :G_COMPANY_ID
  and nvl(rebate_flag,0) = 0
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('OI')
  and a.COMPANY_ID = :G_COMPANY_ID
  and nvl(rebate_flag,0) = 0
  and a.status = 'P' 
  and a.rec_date between :p_date1 and :p_date2;
  


select sum(RB.vat) into v_rbt
		from rebate_app rb
	where rb.company_id = :G_COMPANY_ID
	and rb.REC_TYPE='OI'
		and rebate_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0) + nvl(v_rbt,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v18anewformula" returnType="number">
      <textSource>
      <![CDATA[function V18ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
V_SV2 NUMBER;

begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE ='FR'
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('FR')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0)+NVL(v_sv2,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v19anewformula" returnType="number">
      <textSource>
      <![CDATA[function V19ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE in ('NR')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('NR')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v20anewformula" returnType="number">
      <textSource>
      <![CDATA[function V20ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE in ('NM')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('NM')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v21anewformula" returnType="number">
      <textSource>
      <![CDATA[function V21ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE in ('NL')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_FG a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('NL')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v22anewformula" returnType="number">
      <textSource>
      <![CDATA[function V22ANEWFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and b.REC_TYPE in ('NI')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  select sum(nvl(b.VAT,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.REC_TYPE in ('NI')
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v23anewformula" returnType="number">
      <textSource>
      <![CDATA[function V23ANEWFormula return Number is
begin
  RETURN(NVL(:V14ANEW,0)+NVL(:V15ANEW,0)+NVL(:V16ANEW,0)+NVL(:V17ANEW,0)+NVL(:V18ANEW,0));
end;]]>
      </textSource>
    </function>
    <function name="v31formula" returnType="number">
      <textSource>
      <![CDATA[function v31Formula return Number is
v_sv number(16,2);
v_sv1 number(16,2);
begin
  select sum(nvl(b.ATV,0)) into v_sv
  from goods_rec_m_p a, goods_rec_d_p b, prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.COMPANY_ID = :G_COMPANY_ID
  and a.status = 'P'
  and a.REC_TYPE in ('SI','OI','NI', 'MANUFACTURED')
  and a.rec_date between :p_date1 and :p_date2;
  
     SELECT SUM (NVL(b.atv, 0))
     INTO v_sv1
     FROM goods_rec_m_fg a, goods_rec_d_fg b, PRODUCT_INFO c
     WHERE     a.REC_BATCH_ID = b.REC_BATCH_ID
          AND b.product_id = c.product_id
          and a.status = 'P'
          and a.COMPANY_ID = :G_COMPANY_ID
          AND a.REC_TYPE IN ('SI', 'OI', 'NI', 'MANUFACTURED')
          AND a.rec_date BETWEEN :p_date1 AND :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="v52formula" returnType="number">
      <textSource>
      <![CDATA[function V52Formula return Number is

AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID ='54';

RETURN(AMT);
END;]]>
      </textSource>
    </function>
    <function name="v53formula" returnType="number">
      <textSource>
      <![CDATA[function V53Formula return Number is
AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = '55';

RETURN(AMT);
END;
]]>
      </textSource>
    </function>
    <function name="v54formula" returnType="number">
      <textSource>
      <![CDATA[function V54Formula return Number is
BEGIN
	return null;
/*RETURN (:V23*10)/100;*/
END;

/*AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = '56';

RETURN(AMT);
END;*/]]>
      </textSource>
    </function>
    <function name="v55formula" returnType="number">
      <textSource>
      <![CDATA[function v55Formula return Number is
BEGIN
	return null;
	
/*RETURN (:V37*10)/100;*/
END;
/*
AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = '57';

RETURN(AMT);
END;*/]]>
      </textSource>
    </function>
    <function name="v56formula" returnType="number">
      <textSource>
      <![CDATA[function V56Formula return Number is
AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = 205;

RETURN(AMT);
END;]]>
      </textSource>
    </function>
    <function name="v57formula" returnType="number">
      <textSource>
      <![CDATA[function V57Formula return Number is
AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = 206;

RETURN(AMT);
END;]]>
      </textSource>
    </function>
    <function name="v58formula" returnType="number">
      <textSource>
      <![CDATA[function V58Formula return Number is
AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = 207;

RETURN(AMT);
END;]]>
      </textSource>
    </function>
    <function name="v59formula" returnType="number">
      <textSource>
      <![CDATA[function V59Formula return Number is
AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = 208;

RETURN(AMT);
END;]]>
      </textSource>
    </function>
    <function name="v60formula" returnType="number">
      <textSource>
      <![CDATA[function V60Formula return Number is
AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = 209;

RETURN(AMT);
END;]]>
      </textSource>
    </function>
    <function name="v61formula" returnType="number">
      <textSource>
      <![CDATA[function V61Formula return Number is

AMT NUMBER(18,2);
BEGIN

SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.vp_no = vat_payment_d.vp_no
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID = 210;

RETURN(AMT);
END;]]>
      </textSource>
    </function>
    <function name="v36formula" returnType="number">
      <textSource>
      <![CDATA[function V36Formula return Number is
begin
  RETURN (nvl(:v23,0)-(nvl(:v24,0)+nvl(:v54,0)));
end;]]>
      </textSource>
    </function>
    <function name="v37formula" returnType="number">
      <textSource>
      <![CDATA[function V37Formula return Number is
begin
  RETURN NVL(:V9BNEW,0)+NVL(:V25,0)-NVL(:V26,0)-NVL(:V27,0);
end;]]>
      </textSource>
    </function>
    <function name="v38formula" returnType="number">
      <textSource>
      <![CDATA[function V38Formula return Number is
begin
  RETURN(NVL(:V37,0)-NVL(:V29,0));
end;]]>
      </textSource>
    </function>
    <function name="m_monthformula" returnType="character">
      <textSource>
      <![CDATA[function m_monthFormula return Char is
v_mm varchar2(20);
begin
	return to_char(:p_date1,'Month');
  
end;]]>
      </textSource>
    </function>
    <function name="y_yearformula" returnType="character">
      <textSource>
      <![CDATA[function y_yearFormula return Char is
begin
  return to_char(:p_date1,'YYYY');
end;]]>
      </textSource>
    </function>
    <function name="v31_aformula" returnType="number">
      <textSource>
      <![CDATA[function V31_AFormula return Number is
V5 NUMBER(20,6);
begin
  select sum(nvl(b.vat1,0)) into v5
  from return_m a,return_d b
  where a.RTN_ID =b.RTN_ID
  AND a.status ='P'
  AND a.company_id = :g_company_id
  and a.return_date BETWEEN :P_date1 AND :P_DATE2;
  RETURN V5;
end;]]>
      </textSource>
    </function>
    <function name="v22_niformula" returnType="number">
      <textSource>
      <![CDATA[function V22_NIFormula return Number is
v_sv number(16,2);
v_sv1 number(16,2);

begin
  select sum(nvl(b.value,0)) + SUM(NVL(B.VAT,0)) into v_sv
  from goods_rec_m_p a,goods_rec_d_p b,prod_info c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and b.product_id=c.product_id
  and a.COMPANY_ID = :G_COMPANY_ID
  and b.REC_TYPE='NI'
  and a.status = 'P'
  and a.REBATE_MONTH between :p_date1 and :p_date2;
  
  select sum(nvl(b.ASS_VALUE,0)) into v_sv1
  from goods_rec_m_fg a,goods_rec_d_fg b,PRODUCT_INFO c
  where a.REC_BATCH_ID=b.REC_BATCH_ID
  and a.COMPANY_ID = :G_COMPANY_ID
  and b.product_id=c.product_id
  and a.REC_TYPE='NI'
  and a.status = 'P'
  and a.rec_date between :p_date1 and :p_date2;
  
  RETURN NVL(v_sv,0)+NVL(v_sv1,0);
  
  
end;]]>
      </textSource>
    </function>
    <function name="f_55formattrigger">
      <textSource>
      <![CDATA[function F_55FormatTrigger return boolean is
begin
  
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="remarksformula" returnType="character">
      <textSource>
      <![CDATA[function REMARKSFormula return Char is
V2 VARCHAR2(300);
begin
  select REMARKS into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	and a.COMPANY_ID = :G_COMPANY_ID
	and		b.VAT_PT_ID='27'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
  EXCEPTION
	WHEN NO_DATA_FOUND
THEN RETURN NULL;
end;]]>
      </textSource>
    </function>
    <function name="cf_remarks_33formula" returnType="character">
      <textSource>
      <![CDATA[function CF_REMARKS_33Formula return Char is
V2 VARCHAR2(300);
begin
  select REMARKS into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	and a.COMPANY_ID = :G_COMPANY_ID
	and		b.VAT_PT_ID='33'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
EXCEPTION
	WHEN NO_DATA_FOUND
THEN RETURN NULL;
end;]]>
      </textSource>
    </function>
    <function name="v62formula" returnType="number">
      <textSource>
      <![CDATA[function V62Formula return Number is

begin
  RETURN NVL(:V58NEW,0)-(NVL(:V50,0)+NVL(:V_67NWE,0));
end;]]>
      </textSource>
    </function>
    <function name="v63formula" returnType="number">
      <textSource>
      <![CDATA[function V63Formula return Number is
V2 NUMBER(20,6);
begin
  RETURN NVL(:V59NEW,0)-(NVL(:V51,0)+NVL(:V_68NEW,0));
end;]]>
      </textSource>
    </function>
    <function name="f_23formattrigger">
      <textSource>
      <![CDATA[function F_23FormatTrigger return boolean is
begin
  
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="v50formula" returnType="number">
      <textSource>
      <![CDATA[function V50Formula return Number is
begin
  RETURN NVL(:V36,0)+NVL(:V28,0)+NVL(:V43,0)+NVL(:V44,0);
end;]]>
      </textSource>
    </function>
    <function name="v51formula" returnType="number">
      <textSource>
      <![CDATA[function V51Formula return Number is
begin
  RETURN NVL(:V38,0)+ NVL(:V29,0);
end;]]>
      </textSource>
    </function>
    <function name="v49formula" returnType="number">
      <textSource>
      <![CDATA[function V49Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='49'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
    <function name="f_42formattrigger">
      <textSource>
      <![CDATA[function F_42FormatTrigger return boolean is
begin
  
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_68formattrigger">
      <textSource>
      <![CDATA[function F_68FormatTrigger return boolean is
begin
  
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="v58newformula" returnType="number">
      <textSource>
      <![CDATA[function V58NEWFormula return Number is

AMT NUMBER(18,2);
BEGIN
	
SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.ID = vat_payment_d.VP_ID
 and vat_payment_m.COMPANY_ID = :G_COMPANY_ID
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
        AND STATUS = 'P'
        and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
        AND vat_payment_d.VAT_PT_ID ='201';
       
		RETURN AMT;
		END;]]>
      </textSource>
    </function>
    <function name="v59newformula" returnType="number">
      <textSource>
      <![CDATA[function V59NEWFormula return Number is

AMT NUMBER(18,2);
BEGIN


SELECT  SUM(vat_payment_d.amount) INTO AMT
  FROM vat_payment_m, vat_payment_d, vat_payment_issue
 WHERE vat_payment_m.id = vat_payment_d.vp_id
   and vat_payment_m.COMPANY_ID = :G_COMPANY_ID
        AND vat_payment_issue.vat_pt_id = vat_payment_d.vat_pt_id
		and vat_payment_m.vp_date BETWEEN :p_date1 and :p_date2
		AND vat_payment_d.VAT_PT_ID ='202';

RETURN(AMT);
END;]]>
      </textSource>
    </function>
    <function name="v_67nweformula" returnType="number">
      <textSource>
      <![CDATA[function V_67NWEFormula return Number is
begin
  RETURN (0);
end;]]>
      </textSource>
    </function>
    <function name="v_68newformula" returnType="number">
      <textSource>
      <![CDATA[function V_68NEWFormula return Number is
begin
  RETURN 0;
end;]]>
      </textSource>
    </function>
    <function name="cf_empformula" returnType="character">
      <textSource>
      <![CDATA[function CF_empFormula return char is
v_name varchar2(200);
begin
 select emp_name into v_name from emp_info;
 return v_name;
exception
	when no_data_found then null;
end;]]>
      </textSource>
    </function>
    <function name="cf_emailformula" returnType="character">
      <textSource>
      <![CDATA[function CF_emailFormula return char is
v_name varchar2(200);
begin
 select email_no into v_name from emp_info;
 return v_name;
exception
	when no_data_found then null;
end;]]>
      </textSource>
    </function>
    <function name="cf_desigformula" returnType="character">
      <textSource>
      <![CDATA[function CF_desigFormula return char is
v_name varchar2(200);
begin
 select EMP_DESIG into v_name from emp_info;
 return v_name;
exception
	when others then null;
end;]]>
      </textSource>
    </function>
    <function name="cf_phoneformula" returnType="character">
      <textSource>
      <![CDATA[function CF_phoneFormula return char is
v_name varchar2(200);
begin
 select phone_no into v_name from emp_info;
 return v_name;
exception
	when no_data_found then null;
end;]]>
      </textSource>
    </function>
    <function name="cf_nidformula" returnType="character">
      <textSource>
      <![CDATA[function CF_nidFormula return char is
v_name varchar2(200);
begin
 select nid_no into v_name from emp_info;
 return v_name;
exception
	when OTHERS then 
	null;
end;]]>
      </textSource>
    </function>
    <function name="cf_203formula" returnType="number">
      <textSource>
      <![CDATA[function CF_203Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.id=b.vp_id
 	 and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='203'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="cf_1formula0007" returnType="number">
      <textSource>
      <![CDATA[function CF_1FORMULA0007 return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	 and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='204'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="cf_205formula" returnType="number">
      <textSource>
      <![CDATA[function CF_205Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID='205'
	 and a.COMPANY_ID = :G_COMPANY_ID
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="cf_206formula" returnType="number">
      <textSource>
      <![CDATA[function CF_206Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID='206'
	 and a.COMPANY_ID = :G_COMPANY_ID
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="cf_207formula" returnType="number">
      <textSource>
      <![CDATA[function CF_207Formula return Number is
V2 NUMBER(20,6);
begin
  select sum(nvl(b.AMOUNT,0)) into v2
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 		 and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='207'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V2;
end;]]>
      </textSource>
    </function>
    <function name="v44formula" returnType="number">
      <textSource>
      <![CDATA[function V44Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 		 and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='44'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
    <function name="v42formula" returnType="number">
      <textSource>
      <![CDATA[function V42Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 		 and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='42'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
    <function name="v43formula" returnType="number">
      <textSource>
      <![CDATA[function V43Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
	and b.VAT_PT_ID='43'
		 and a.COMPANY_ID = :G_COMPANY_ID
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
    <function name="v45formula" returnType="number">
      <textSource>
      <![CDATA[function V45Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='45'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
    <function name="v46formula" returnType="number">
      <textSource>
      <![CDATA[function V46Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='46'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
    <function name="v47formula" returnType="number">
      <textSource>
      <![CDATA[function V47Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='47'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
    <function name="v48formula" returnType="number">
      <textSource>
      <![CDATA[function V48Formula return Number is
v_sv number(20,2);

begin
select sum(nvl(b.AMOUNT,0)) into v_sv
  from  VAT_PAYMENT_M a, VAT_PAYMENT_d b
 	where  a.vp_no=b.vp_no
 	and a.COMPANY_ID = :G_COMPANY_ID
	and b.VAT_PT_ID='48'
  and a.vp_date BETWEEN :P_date1 AND :P_date2;
  RETURN V_sv;
  
end;]]>
      </textSource>
    </function>
  </programUnits>
  <reportPrivate defaultReportType="formLike" versionFlags2="0"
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
