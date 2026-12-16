-- ============================================================================
-- Oracle APEX Page 67 - PL/SQL Dynamic Content Region: MUSHAK-4.3 (New Format)
-- Input-Output Coefficient Declaration [See Rule 21]
-- Based on Mushak43New reference images using existing Mushak-4.3 query sources
--
-- Required APEX Items:
--   :G_COMPANY_ID  -> Application Item (Company ID)
--   :P67_SL_NO     -> Page 67 Item holding VAT_FORMULATION.VAT_FORMULA_SLNO
--
-- Static Application File:
--   bd_govt_logo.png (Shared Components -> Static Application Files)
--
-- Setup (Page 67):
--   1. Create a "PL/SQL Dynamic Content" region and paste this block as Source.
--   2. Paste page_67_inline_css.css into Page 67 -> CSS -> Inline.
-- ============================================================================
DECLARE
    v_company_id     NUMBER        := TO_NUMBER(:G_COMPANY_ID);
    v_sl_no          VARCHAR2(100) := :P67_SL_NO;

    -- Company Info (PART - 1)
    v_company_name   company.company_name%TYPE;
    v_company_addr   company.address%TYPE;
    v_vat_reg_nos    company.vat_reg_nos%TYPE;

    -- Submission / First Delivery Date
    v_issue_date     DATE;

    -- Output Product Info (PART - 2)
    v_product_code   VARCHAR2(100);
    v_product_name   VARCHAR2(300);
    v_hscode         VARCHAR2(100);
    v_pack_size      VARCHAR2(100);
    v_retail_price   NUMBER;

    -- Authorized Declarant (PART - 4) - update defaults or populate from DB table if available
    c_decl_name      CONSTANT VARCHAR2(150) := '';
    c_decl_desig     CONSTANT VARCHAR2(150) := '';
    c_decl_mobile    CONSTANT VARCHAR2(50)  := '';
    c_decl_nid       CONSTANT VARCHAR2(50)  := '';
    c_decl_email     CONSTANT VARCHAR2(150) := '';

    -- Sub-form 3a: Raw Materials Collection
    TYPE t_rm_rec IS RECORD (
        rm_code           VARCHAR2(100),
        rm_name           VARCHAR2(300),
        required_qty_disp NUMBER,
        rm_mu             VARCHAR2(50),
        price             NUMBER,
        wastage_qty       NUMBER,
        wastage_per       NUMBER
    );
    TYPE t_rm_tab IS TABLE OF t_rm_rec INDEX BY PLS_INTEGER;
    l_rm             t_rm_tab;
    v_rm_cnt         PLS_INTEGER := 0;

    -- Sub-form 3b: Value Additions Collection
    TYPE t_va_rec IS RECORD (
        exp_name          VARCHAR2(300),
        exp_price         NUMBER
    );
    TYPE t_va_tab IS TABLE OF t_va_rec INDEX BY PLS_INTEGER;
    l_va             t_va_tab;
    v_va_cnt         PLS_INTEGER := 0;

    v_row_cnt        PLS_INTEGER := 0;
    v_sum_price      NUMBER := 0;
    v_sum_exp_price  NUMBER := 0;
    v_unit_price     NUMBER := 0;

    FUNCTION e(p_str IN VARCHAR2) RETURN VARCHAR2 IS
    BEGIN
        RETURN apex_escape.html(p_str);
    END;

    -- 4-decimal format matching NBR Online Mushak-4.3 (e.g. 2,095.6300 / 0.0345)
    FUNCTION fmt_4(p_val IN NUMBER) RETURN VARCHAR2 IS
    BEGIN
        IF p_val IS NULL THEN
            RETURN '';
        END IF;
        RETURN TO_CHAR(p_val, 'FM999,999,999,990.0000');
    END;
BEGIN
    IF v_sl_no IS NULL THEN
        sys.htp.p('<div class="m43n-empty">Please select a Formulation Serial No. to view Mushak-4.3.</div>');
    ELSE

    -- 1. Company Details (PART - 1)
    BEGIN
        SELECT company_name, address, vat_reg_nos
          INTO v_company_name, v_company_addr, v_vat_reg_nos
          FROM company
         WHERE com_id = v_company_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            NULL;
    END;

    -- 2. Submission Date (ISSUE_DATEFormula)
    BEGIN
        SELECT MAX(entry_date)
          INTO v_issue_date
          FROM vat_formulation
         WHERE vat_formula_slno = v_sl_no;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_issue_date := NULL;
    END;

    -- 3. Existing Main Formulation Query (Q_1 + prod_info & vat_exp_master lookups)
    FOR r IN (
        SELECT v.product_code,
               p.product_name,
               p.hscode,
               p.uom                                                        AS pack_size,
               v.retail_price,
               vd.rmpmexp_code,
               vd.required_qty                                              AS required_qty_disp,
               vd.price,
               vd.wastage_qty,
               vd.wastage_per,
               vd.exp_code,
               vd.exp_price,
               (SELECT MAX(pi.product_name)
                  FROM prod_info pi
                 WHERE pi.product_id = vd.rmpmexp_code)                     AS rm_name,
               (SELECT MAX(pi.mu)
                  FROM prod_info pi
                 WHERE pi.product_id = vd.rmpmexp_code)                     AS rm_mu,
               (SELECT MAX(em.exp_name)
                  FROM vat_exp_master em
                 WHERE em.exp_code   = vd.exp_code
                   AND em.company_id = v_company_id)                        AS exp_name
          FROM vat_formulation            v,
               rmpmexp_vat_formula_master vd,
               product_info               p
         WHERE v.company_id       = v_company_id
           AND v.vat_formula_slno = vd.vat_formula_slno
           AND v.product_code     = p.product_id
           AND v.vat_formula_slno = v_sl_no
         ORDER BY vd.slno
    ) LOOP
        v_row_cnt := v_row_cnt + 1;

        IF v_row_cnt = 1 THEN
            v_product_code := r.product_code;
            v_product_name := r.product_name;
            v_hscode       := r.hscode;
            v_pack_size    := r.pack_size;
            v_retail_price := r.retail_price;
        END IF;

        -- Collect Raw Materials / Input lines (Sub-form 3a)
        IF r.rmpmexp_code IS NOT NULL OR r.rm_name IS NOT NULL OR r.price IS NOT NULL THEN
            v_rm_cnt := v_rm_cnt + 1;
            l_rm(v_rm_cnt).rm_code           := r.rmpmexp_code;
            l_rm(v_rm_cnt).rm_name           := r.rm_name;
            l_rm(v_rm_cnt).required_qty_disp := r.required_qty_disp;
            l_rm(v_rm_cnt).rm_mu             := r.rm_mu;
            l_rm(v_rm_cnt).price             := r.price;
            l_rm(v_rm_cnt).wastage_qty       := r.wastage_qty;
            l_rm(v_rm_cnt).wastage_per       := r.wastage_per;
            v_sum_price := v_sum_price + NVL(r.price, 0);
        END IF;

        -- Collect Value Addition lines (Sub-form 3b)
        IF r.exp_code IS NOT NULL OR r.exp_name IS NOT NULL OR r.exp_price IS NOT NULL THEN
            v_va_cnt := v_va_cnt + 1;
            l_va(v_va_cnt).exp_name  := r.exp_name;
            l_va(v_va_cnt).exp_price := r.exp_price;
            v_sum_exp_price := v_sum_exp_price + NVL(r.exp_price, 0);
        END IF;
    END LOOP;

    IF v_row_cnt = 0 THEN
        sys.htp.p('<div class="m43n-empty">No data found for Formulation Serial No.: ' || e(v_sl_no) || '</div>');
    ELSE

    v_unit_price := v_sum_price + v_sum_exp_price;

    -- Print Toolbar + Clean Iframe Print Helper
    sys.htp.p('<div class="m43n-toolbar"><button type="button" class="m43n-btn-print" onclick="m43nPrint();">Print / Save PDF (Mushak-4.3)</button></div>');
    sys.htp.p('<script>
function m43nPrint(autoClose){
  function donePrint(){
    if(!autoClose) return;
    setTimeout(function(){
      try{
        if(window.opener && !window.opener.closed){
          window.close();
        }
      }catch(ex){}
    },250);
  }
  var w=document.querySelector(".m43n-wrapper");
  if(!w){window.onafterprint=donePrint;window.print();return;}
  var s="";
  [].forEach.call(document.querySelectorAll("style"),function(el){
    if(el.textContent.indexOf(".m43n-wrapper")>-1) s+="\n"+el.textContent;
  });
  if(!s){
    [].forEach.call(document.styleSheets,function(t){
      try{
        var r=t.cssRules||[];
        for(var i=0;i<r.length;i++){
          if(r[i].cssText&&r[i].cssText.indexOf(".m43n-wrapper")>-1){
            s+="\n"+[].map.call(r,function(x){return x.cssText;}).join("\n");
            break;
          }
        }
      }catch(ex){}
    });
  }
  if(!s){window.print();return;}
  var c=w.cloneNode(true), oi=w.querySelectorAll("img"), ci=c.querySelectorAll("img");
  for(var i=0;i<oi.length;i++){
    var u=oi[i].src;
    try{
      if(oi[i].complete && oi[i].naturalWidth>0){
        var v=document.createElement("canvas");
        v.width=oi[i].naturalWidth; v.height=oi[i].naturalHeight;
        v.getContext("2d").drawImage(oi[i],0,0);
        u=v.toDataURL("image/png");
      }
    }catch(ex){}
    ci[i].setAttribute("src",u);
  }
  var f=document.createElement("iframe");
  f.style.cssText="position:fixed;left:-10000px;top:0;width:196mm;height:283mm;border:0;";
  document.body.appendChild(f);
  var d=f.contentDocument||f.contentWindow.document;
  d.open();
  d.write("<!DOCTYPE html><html lang=\"en\"><head><meta charset=\"utf-8\"><style>html,body{margin:0;padding:0;background:#fff;}"+s+"</style></head><body>"+c.outerHTML+"</body></html>");
  d.close();
  var ok=0;
  function go(){
    if(ok) return; ok=1;
    f.contentWindow.onafterprint=function(){
      setTimeout(function(){ if(f.parentNode) f.remove(); },300);
      donePrint();
    };
    f.contentWindow.focus();
    f.contentWindow.print();
    setTimeout(function(){if(f.parentNode)f.remove();},60000);
  }
  var im=[].slice.call(d.querySelectorAll("img")), n=im.length;
  function rdy(){ setTimeout(go,180); }
  if(!n) rdy();
  else{
    im.forEach(function(x){
      if(x.complete){ if(--n<=0) rdy(); }
      else { x.onload=x.onerror=function(){ if(--n<=0) rdy(); }; }
    });
    setTimeout(rdy,1500);
  }
}
</script>');

    sys.htp.p('<div class="m43n-wrapper">');

    -- ========================================================================
    -- PAGE 1 (A4 PORTRAIT): Header + PART 1 + PART 2
    -- ========================================================================
    sys.htp.p('<div class="m43n-page-portrait">');

    -- Header (Govt Logo + Title + Mushak-4.3 Box)
    sys.htp.p('<div class="m43n-header">'
        || '<div class="m43n-logo-box"><img src="' || v('APP_FILES') || 'bd_govt_logo.png" alt="Government of the People''s Republic of Bangladesh"></div>'
        || '<div class="m43n-title-box">'
        ||   '<div class="m43n-govt">Government of the People''s Republic of Bangladesh</div>'
        ||   '<div class="m43n-nbr">National Board of Revenue</div>'
        ||   '<div class="m43n-form-title">Mushak-4.3 Input-Output Coefficient Declaration</div>'
        ||   '<div class="m43n-rule">[See Rule 21]</div>'
        || '</div>'
        || '<div class="m43n-meta-box"><div class="m43n-form-box">Mushak-4.3</div></div>'
        || '</div>');

    -- PART - 1: TAXPAYER'S INFORMATION
    sys.htp.p('<table class="m43n-tbl">'
        || '<tr><td colspan="3" class="m43n-sec-hdr">PART - 1: TAXPAYER''S INFORMATION</td></tr>'
        || '<tr><td class="m43n-lbl">Name of the Entity</td><td class="m43n-colon">:</td><td class="m43n-val">' || e(v_company_name) || '</td></tr>'
        || '<tr><td class="m43n-lbl">Address</td><td class="m43n-colon">:</td><td class="m43n-val">' || e(v_company_addr) || '</td></tr>'
        || '<tr><td class="m43n-lbl">BIN</td><td class="m43n-colon">:</td><td class="m43n-val">' || e(v_vat_reg_nos) || '</td></tr>'
        || '<tr><td class="m43n-lbl">Date of Submission</td><td class="m43n-colon">:</td><td class="m43n-val">' || TO_CHAR(v_issue_date, 'DD/MM/YYYY') || '</td></tr>'
        || '</table>');

    -- PART - 2: INFORMATION ON OUTPUT
    sys.htp.p('<table class="m43n-tbl">'
        || '<tr><td colspan="3" class="m43n-sec-hdr">PART - 2: INFORMATION ON OUTPUT <span class="m43n-req">*</span></td></tr>'
        || '<tr><td class="m43n-lbl">a. Date of First Delivery of Goods/<br>Services as per Declared Coefficient <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || TO_CHAR(v_issue_date, 'DD/MM/YYYY') || '</td></tr>'
        || '<tr><td class="m43n-lbl">b. HS Code of Goods <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || e(v_hscode) || '</td></tr>'
        || '<tr><td class="m43n-lbl">c. Description of Goods <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || e(v_product_name) || '</td></tr>'
        || '<tr><td class="m43n-lbl">d. Commercial Description (including<br>Brand Name if applicable)</td><td class="m43n-colon">:</td><td class="m43n-val">' || e(v_product_name) || '</td></tr>'
        || '<tr><td class="m43n-lbl">e. Item Code (if applicable)</td><td class="m43n-colon">:</td><td class="m43n-val">' || e(v_product_code) || '</td></tr>'
        || '<tr><td class="m43n-lbl">f. Unit of Supplies <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || e(v_pack_size) || '</td></tr>'
        || '<tr><td class="m43n-lbl">g. Unit Price (BDT) <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val-num">' || fmt_4(v_unit_price) || '</td></tr>'
        || '<tr><td class="m43n-lbl">h. MRP (BDT) (if applicable)</td><td class="m43n-colon">:</td><td class="m43n-val-num">' || CASE WHEN NVL(v_retail_price, 0) > 0 THEN fmt_4(v_retail_price) ELSE '' END || '</td></tr>'
        || '</table>');

    sys.htp.p('</div>'); -- End Page 1 (Portrait)

    -- ========================================================================
    -- PAGE 2 (A4 PORTRAIT): PART 3 Summary + PART 4 Declaration + Special Notes
    -- ========================================================================
    sys.htp.p('<div class="m43n-page-portrait">');

    -- PART - 3: INFORMATION ON INPUT (RAW MATERIALS AND SERVICES)
    sys.htp.p('<table class="m43n-tbl">'
        || '<tr><td colspan="3" class="m43n-sec-hdr">PART - 3: INFORMATION ON INPUT (RAW MATERIALS AND SERVICES) <span class="m43n-req">*</span></td></tr>'
        || '<tr><td colspan="3">a. Please click <a href="#m43n-raw-materials" class="m43n-link">here</a> to fill in the table of &ldquo;Details of Raw Materials&rdquo; <span class="m43n-req">*</span></td></tr>'
        || '<tr><td class="m43n-lbl">Total Raw Materials Price</td><td class="m43n-colon">:</td><td class="m43n-val-num">' || fmt_4(v_sum_price) || '</td></tr>'
        || '<tr><td colspan="3">b. Please click <a href="#m43n-value-additions" class="m43n-link">here</a> to fill in the table of &ldquo;Areas of Value Additions&rdquo; <span class="m43n-req">*</span></td></tr>'
        || '<tr><td class="m43n-lbl">Total Value Addition Amount</td><td class="m43n-colon">:</td><td class="m43n-val-num">' || fmt_4(v_sum_exp_price) || '</td></tr>'
        || '</table>');

    -- PART - 4 : DECLARATION
    sys.htp.p('<table class="m43n-tbl">'
        || '<tr><td colspan="3" class="m43n-sec-hdr">PART - 4 : DECLARATION <span class="m43n-req">*</span></td></tr>'
        || '<tr><td class="m43n-lbl">Name <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || e(c_decl_name) || '</td></tr>'
        || '<tr><td class="m43n-lbl">Designation <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || e(c_decl_desig) || '</td></tr>'
        || '<tr><td class="m43n-lbl">Mobile Number <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || e(c_decl_mobile) || '</td></tr>'
        || '<tr><td class="m43n-lbl">National ID/Passport Number <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || e(c_decl_nid) || '</td></tr>'
        || '<tr><td class="m43n-lbl">Email <span class="m43n-req">*</span></td><td class="m43n-colon">:</td><td class="m43n-val">' || e(c_decl_email) || '</td></tr>'
        || '<tr><td colspan="3" class="m43n-decl-cell">'
        ||   '<div class="m43n-decl-flex">'
        ||     '<span class="m43n-chk-box">&#10005;</span>'
        ||     '<span class="m43n-decl-text"><span class="m43n-req">*</span> I hereby declare that all information provided in this form are complete, true &amp; accurate. In case of any untrue/ incomplete statement, I may be subjected to penal action under The Value Added Tax and Supplementary Duty Act, 2012 or any other applicable Act prevailing at present.</span>'
        ||   '</div>'
        || '</td></tr>'
        || '</table>');

    -- Special Notes
    sys.htp.p('<div class="m43n-notes-box">'
        || '<div class="m43n-notes-title">Special Notes:</div>'
        || '<table class="m43n-notes-tbl">'
        ||   '<tr><td class="m43n-note-num">1.</td><td class="m43n-note-txt">Within 15 working days prior to the first delivery of any product or service, the declaration of materials-production co-declaration must be submitted online to the VAT computer system or to the office of the concerned departmental officer.</td></tr>'
        ||   '<tr><td class="m43n-note-num">2.</td><td class="m43n-note-txt">If the price of the product or the total material / raw material changes by more than 7.5%, a new declaration has to be submitted.</td></tr>'
        ||   '<tr><td class="m43n-note-num">3.</td><td class="m43n-note-txt">A copy of the bill of entry or invoice should be attached as an authentic document in support of the purchase of materials.</td></tr>'
        || '</table>'
        || '</div>');

    sys.htp.p('</div>'); -- End Page 2 (Portrait)

    -- ========================================================================
    -- SUB-FORMS (A4 LANDSCAPE): PART 3a Raw Materials + PART 3b Value Additions
    -- ========================================================================
    sys.htp.p('<div class="m43n-page-landscape">');

    -- Sub-form of PART - 3: a. Details of Raw Materials
    sys.htp.p('<div id="m43n-raw-materials" class="m43n-sub-title">Sub-form of PART - 3: a. Details of Raw Materials <span class="m43n-req">*</span></div>');
    sys.htp.p('<table class="m43n-sub-tbl">'
        || '<colgroup>'
        ||   '<col style="width:9.5%;">'   -- Goods/ Service Code
        ||   '<col style="width:14.0%;">'  -- Description of Goods/Service
        ||   '<col style="width:14.0%;">'  -- Description (including Brand Name)
        ||   '<col style="width:8.5%;">'   -- Quantity including Wastage
        ||   '<col style="width:9.5%;">'   -- Unit of Supplies
        ||   '<col style="width:11.0%;">'  -- Purchase Price
        ||   '<col style="width:9.5%;">'   -- Quantity of Wastage
        ||   '<col style="width:9.5%;">'   -- Wastage Percentage (%)
        ||   '<col style="width:14.5%;">'  -- Notes
        || '</colgroup>'
        || '<thead><tr>'
        ||   '<th>Goods/ Service<br>Code <span class="m43n-req">*</span></th>'
        ||   '<th>Description of<br>Goods/Service<br><span class="m43n-req">*</span></th>'
        ||   '<th>Description<br>(including<br>Brand Name if<br>applicable)</th>'
        ||   '<th>Quantity<br>including<br>Wastage <span class="m43n-req">*</span></th>'
        ||   '<th>Unit of<br>Supplies <span class="m43n-req">*</span></th>'
        ||   '<th>Purchase Price <span class="m43n-req">*</span></th>'
        ||   '<th>Quantity of<br>Wastage <span class="m43n-req">*</span></th>'
        ||   '<th>Wastage<br>Percentage<br>(%) <span class="m43n-req">*</span></th>'
        ||   '<th>Notes</th>'
        || '</tr></thead><tbody>');

    FOR i IN 1 .. v_rm_cnt LOOP
        sys.htp.p('<tr>'
            || '<td class="m43n-l">' || NVL(e(l_rm(i).rm_code), '&nbsp;') || '</td>'
            || '<td class="m43n-l">' || NVL(e(l_rm(i).rm_name), '&nbsp;') || '</td>'
            || '<td class="m43n-l">' || NVL(e(l_rm(i).rm_name), '&nbsp;') || '</td>'
            || '<td class="m43n-r">' || NVL(fmt_4(l_rm(i).required_qty_disp), '&nbsp;') || '</td>'
            || '<td class="m43n-c">' || NVL(e(l_rm(i).rm_mu), '&nbsp;') || '</td>'
            || '<td class="m43n-r">' || NVL(fmt_4(l_rm(i).price), '&nbsp;') || '</td>'
            || '<td class="m43n-r">' || fmt_4(NVL(l_rm(i).wastage_qty, 0)) || '</td>'
            || '<td class="m43n-r">' || fmt_4(NVL(l_rm(i).wastage_per, 0)) || '</td>'
            || '<td class="m43n-l">&nbsp;</td>'
            || '</tr>');
    END LOOP;

    -- Raw Materials Total Row
    sys.htp.p('<tr class="m43n-sub-tot">'
        || '<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>'
        || '<td class="m43n-c">Total</td>'
        || '<td class="m43n-r">' || fmt_4(v_sum_price) || '</td>'
        || '<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>'
        || '</tr></tbody></table>');

    -- Sub-form of PART - 3: b. Areas of Value Additions
    sys.htp.p('<div id="m43n-value-additions" class="m43n-sub-title m43n-sub-spacer">Sub-form of PART - 3: b. Areas of Value Additions <span class="m43n-req">*</span></div>');
    sys.htp.p('<table class="m43n-sub-tbl">'
        || '<colgroup>'
        ||   '<col style="width:33.3%;">'  -- Value Addition Items
        ||   '<col style="width:33.3%;">'  -- Value
        ||   '<col style="width:33.4%;">'  -- Notes
        || '</colgroup>'
        || '<thead><tr>'
        ||   '<th>Value Addition Items <span class="m43n-req">*</span></th>'
        ||   '<th>Value <span class="m43n-req">*</span></th>'
        ||   '<th>Notes</th>'
        || '</tr></thead><tbody>');

    FOR i IN 1 .. v_va_cnt LOOP
        sys.htp.p('<tr>'
            || '<td class="m43n-l">' || NVL(e(l_va(i).exp_name), '&nbsp;') || '</td>'
            || '<td class="m43n-r">' || NVL(fmt_4(l_va(i).exp_price), '&nbsp;') || '</td>'
            || '<td class="m43n-l">&nbsp;</td>'
            || '</tr>');
    END LOOP;

    -- Value Additions Total Row
    sys.htp.p('<tr class="m43n-sub-tot">'
        || '<td class="m43n-c">Total</td>'
        || '<td class="m43n-r">' || fmt_4(v_sum_exp_price) || '</td>'
        || '<td>&nbsp;</td>'
        || '</tr></tbody></table>');

    sys.htp.p('</div>'); -- End Landscape Sub-forms
    sys.htp.p('</div>'); -- End Wrapper

    sys.htp.p('<script>'
        || '(function(){'
        ||   'var autoPrint=' || CASE WHEN UPPER(NVL(:REQUEST, '')) = 'PRINT' THEN 'true' ELSE 'false' END
        ||   ' || (window.location.hash==="#autoprint");'
        ||   'if(!autoPrint || window._m43nAutoPrinted) return;'
        ||   'window._m43nAutoPrinted=true;'
        ||   'function runPrint(){ if(typeof m43nPrint==="function") m43nPrint(true); }'
        ||   'if(document.readyState==="complete"){setTimeout(runPrint,300);}'
        ||   'else{window.addEventListener("load",function(){setTimeout(runPrint,300);});}'
        || '})();'
        || '</script>');

    END IF; -- v_row_cnt > 0
    END IF; -- v_sl_no IS NOT NULL
END;
