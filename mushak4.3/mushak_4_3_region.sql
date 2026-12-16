-- ============================================================================
-- Oracle APEX - PL/SQL Dynamic Content Region: MUSHAK-4.3 (মূসক-৪.৩)
-- Input-Output Coefficient Declaration / উপকরণ-উৎপাদ সম্পর্ক বা সহগ ঘোষণা
-- Source queries & layout migrated from mushak43_1_APEX.xml / mushak43_1_APEX.jsp
--
-- Required APEX Items:
--   :G_COMPANY_ID  -> Application Item (Company ID)
--   :P_SL_NO       -> Page Item holding VAT_FORMULATION.VAT_FORMULA_SLNO
--                     (replace :P_SL_NO with your page item, e.g. :P70_SL_NO)
--
-- Setup:
--   1. Create a "PL/SQL Dynamic Content" region and paste this block as Source.
--   2. Paste mushak_4_3_inline_css.css into Page -> CSS -> Inline.
-- ============================================================================
DECLARE
    v_company_id     NUMBER        := TO_NUMBER(:G_COMPANY_ID);
    v_sl_no          VARCHAR2(100) := :P_SL_NO;

    -- Company Info (CF_company_name, CF_address, CF_vat)
    v_company_name   company.company_name%TYPE;
    v_company_addr   company.address%TYPE;
    v_vat_reg_nos    company.vat_reg_nos%TYPE;

    -- Submission Date (ISSUE_DATEFormula)
    v_issue_date     DATE;

    -- Product Header Info (G_PRODUCT_NAME)
    v_product_name   VARCHAR2(300);
    v_hscode         VARCHAR2(100);
    v_pack_size      VARCHAR2(100);

    -- Formulation Detail Collection (G_PRODUCT_NAME1)
    TYPE t_line_rec IS RECORD (
        rm_name           VARCHAR2(300),
        required_qty_disp NUMBER,
        rm_mu             VARCHAR2(50),
        price             NUMBER,
        wastage_qty       NUMBER,
        wastage_per       NUMBER,
        exp_name          VARCHAR2(300),
        exp_price         NUMBER
    );
    TYPE t_line_tab IS TABLE OF t_line_rec INDEX BY PLS_INTEGER;
    l_lines          t_line_tab;

    v_idx            PLS_INTEGER := 0;
    v_span           PLS_INTEGER := 1;
    v_sum_price      NUMBER := 0;  -- CS_7
    v_sum_exp_price  NUMBER := 0;  -- SumEXP_PRICEPerReport
    v_cf_total       NUMBER := 0;  -- CF_TOTAL = SumEXP_PRICEPerReport + CS_7

    FUNCTION e(p_str IN VARCHAR2) RETURN VARCHAR2 IS
    BEGIN
        RETURN apex_escape.html(p_str);
    END;

    -- 6-decimal format (NNNGNNNGNNNGNN0D000000) for PRICE, WASTAGE_QTY, EXP_PRICE & Totals
    FUNCTION fmt_6(p_val IN NUMBER) RETURN VARCHAR2 IS
    BEGIN
        IF p_val IS NULL THEN
            RETURN '';
        END IF;
        RETURN TO_CHAR(p_val, 'FM999,999,999,990.000000');
    END;

    -- 2-decimal format (NNNGNNNGNNNGNN0D00) for WASTAGE_PER & CF_TOTAL
    FUNCTION fmt_2(p_val IN NUMBER) RETURN VARCHAR2 IS
    BEGIN
        IF p_val IS NULL THEN
            RETURN '';
        END IF;
        RETURN TO_CHAR(p_val, 'FM999,999,999,990.00');
    END;

    -- Clean quantity format (no trailing zeros) for REQUIRED_QTY_DISP
    FUNCTION fmt_qty(p_val IN NUMBER) RETURN VARCHAR2 IS
    BEGIN
        IF p_val IS NULL THEN
            RETURN '';
        END IF;
        IF p_val = TRUNC(p_val) THEN
            RETURN TO_CHAR(p_val, 'FM999,999,999,990');
        ELSE
            RETURN RTRIM(TO_CHAR(p_val, 'FM999,999,999,990.999999'), '.');
        END IF;
    END;

    FUNCTION fmt_qty_unit(p_qty_str IN VARCHAR2, p_unit IN VARCHAR2) RETURN VARCHAR2 IS
    BEGIN
        IF p_qty_str IS NULL AND p_unit IS NULL THEN
            RETURN '&nbsp;';
        END IF;
        RETURN '<span class="m43-qty-wrap">'
            || '<span class="m43-qty-val">' || NVL(p_qty_str, '') || '</span>'
            || '<span class="m43-qty-unit">' || e(p_unit) || '</span>'
            || '</span>';
    END;
BEGIN
    IF v_sl_no IS NULL THEN
        sys.htp.p('<div class="m43-empty">Please select a Formulation Serial No. to view মূসক-৪.৩.</div>');
        RETURN;
    END IF;

    -- 1. Company Details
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

    -- 3. Main Formulation Query (Q_1 + CF_rm_name, CF_mu, CF_exp_name)
    FOR r IN (
        SELECT p.product_name,
               p.hscode,
               p.uom                                                        AS pack_size,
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
        v_idx := v_idx + 1;

        IF v_idx = 1 THEN
            v_product_name := r.product_name;
            v_hscode       := r.hscode;
            v_pack_size    := r.pack_size;
        END IF;

        l_lines(v_idx).rm_name           := r.rm_name;
        l_lines(v_idx).required_qty_disp := r.required_qty_disp;
        l_lines(v_idx).rm_mu             := r.rm_mu;
        l_lines(v_idx).price             := r.price;
        l_lines(v_idx).wastage_qty       := r.wastage_qty;
        l_lines(v_idx).wastage_per       := r.wastage_per;
        l_lines(v_idx).exp_name          := r.exp_name;
        l_lines(v_idx).exp_price         := r.exp_price;

        v_sum_price     := v_sum_price     + NVL(r.price, 0);
        v_sum_exp_price := v_sum_exp_price + NVL(r.exp_price, 0);
    END LOOP;

    IF v_idx = 0 THEN
        sys.htp.p('<div class="m43-empty">No data found for Formulation Serial No.: ' || e(v_sl_no) || '</div>');
        RETURN;
    END IF;

    v_cf_total := v_sum_price + v_sum_exp_price;
    v_span     := LEAST(v_idx, 5);

    -- Print Toolbar + Clean A4 Landscape Iframe Print Helper
    sys.htp.p('<div class="m43-toolbar"><button type="button" class="m43-btn-print" onclick="m43Print();">Print / Save PDF (মূসক-৪.৩)</button></div>');
    sys.htp.p('<script>
function m43Print(autoClose){
  function donePrint(){
    if(!autoClose) return;
    setTimeout(function(){
      window.close();
      setTimeout(function(){
        if(!window.closed && window.history.length>1) window.history.back();
      },200);
    },150);
  }
  var w=document.querySelector(".m43-wrapper");
  if(!w){window.onafterprint=donePrint;window.print();return;}
  var s="";
  [].forEach.call(document.querySelectorAll("style"),function(el){
    if(el.textContent.indexOf(".m43-wrapper")>-1) s+="\n"+el.textContent;
  });
  if(!s){
    [].forEach.call(document.styleSheets,function(t){
      try{
        var r=t.cssRules||[];
        for(var i=0;i<r.length;i++){
          if(r[i].cssText&&r[i].cssText.indexOf(".m43-wrapper")>-1){
            s+="\n"+[].map.call(r,function(x){return x.cssText;}).join("\n");
            break;
          }
        }
      }catch(ex){}
    });
  }
  if(!s){window.print();return;}
  var c=w.cloneNode(true);
  var f=document.createElement("iframe");
  f.style.cssText="position:fixed;left:-10000px;top:0;width:281mm;height:194mm;border:0;";
  document.body.appendChild(f);
  var d=f.contentDocument||f.contentWindow.document;
  d.open();
  d.write("<!DOCTYPE html><html lang=\"bn\"><head><meta charset=\"utf-8\"><style>html,body{margin:0;padding:0;background:#fff;}"+s+"</style></head><body>"+c.outerHTML+"</body></html>");
  d.close();
  var ok=0;
  function go(){
    if(ok) return; ok=1;
    f.contentWindow.onafterprint=function(){
      if(f.parentNode) f.remove();
      donePrint();
    };
    f.contentWindow.focus();
    f.contentWindow.print();
    setTimeout(function(){if(f.parentNode)f.remove();},60000);
  }
  if(d.fonts&&d.fonts.ready) d.fonts.ready.then(function(){setTimeout(go,150);});
  else setTimeout(go,250);
}
</script>');

    -- Start Report Wrapper, A4 Landscape Page, and Outer Repeating-Header Shell
    sys.htp.p('<div class="m43-wrapper"><div class="m43-page"><table class="m43-shell">');

    -- Repeating Page Header (Company Info + Govt/NBR/Title + মূসক-৪.৩ Box)
    sys.htp.p('<thead><tr><td>'
        || '<table class="m43-header-tbl"><tr>'
        || '<td class="m43-hdr-left">'
        ||   '<table class="m43-info-tbl">'
        ||     '<tr><td class="m43-info-lbl">প্রতিষ্ঠানের নাম</td><td class="m43-info-colon">:</td><td class="m43-info-val">' || e(v_company_name) || '</td></tr>'
        ||     '<tr><td class="m43-info-lbl">ঠিকানা</td><td class="m43-info-colon">:</td><td class="m43-info-val">' || e(v_company_addr) || '</td></tr>'
        ||     '<tr><td class="m43-info-lbl">বিন</td><td class="m43-info-colon">:</td><td class="m43-info-val">' || e(v_vat_reg_nos) || '</td></tr>'
        ||     '<tr><td class="m43-info-lbl">দাখিলের তারিখ</td><td class="m43-info-colon">:</td><td class="m43-info-val">' || TO_CHAR(v_issue_date, 'DD-MON-RR') || '</td></tr>'
        ||   '</table>'
        ||   '<div class="m43-first-supply">ঘোষিত সহগ অনুযায়ী প্রথম সরবরাহের তারিখ :</div>'
        || '</td>'
        || '<td class="m43-hdr-center">'
        ||   '<div class="m43-govt">গণপ্রজাতন্ত্রী বাংলাদেশ সরকার,</div>'
        ||   '<div class="m43-nbr">জাতীয় রাজস্ব বোর্ড, ঢাকা।</div>'
        ||   '<div class="m43-form-title">উপকরণ-উৎপাদ সম্পর্ক বা সহগ (Input-Output Coefficient) ঘোষণা</div>'
        ||   '<div class="m43-rule">(বিধি-২১ দ্রষ্টব্য)</div>'
        || '</td>'
        || '<td class="m43-hdr-right">'
        ||   '<div class="m43-form-box">মূসক-৪.৩</div>'
        || '</td>'
        || '</tr></table>'
        || '</td></tr></thead><tbody><tr><td>');

    -- Main 12-Column Table
    sys.htp.p('<table class="m43-tbl">'
        || '<colgroup>'
        ||   '<col style="width:3.2%;">'   -- ১. ক্রমিক সংখ্যা
        ||   '<col style="width:5.3%;">'   -- ২. পণ্যের এইচ এস কোড
        ||   '<col style="width:8.8%;">'   -- ৩. সরবরাহতব্য পণ্যের বর্ণনা
        ||   '<col style="width:4.9%;">'   -- ৪. সরবরাহ/বিক্রয়ের একক
        ||   '<col style="width:18.8%;">'  -- ৫. বিবরণ
        ||   '<col style="width:7.5%;">'   -- ৬. অপচয়সহ পরিমাণ
        ||   '<col style="width:7.5%;">'   -- ৭. ক্রয় মূল্য
        ||   '<col style="width:7.5%;">'   -- ৮. অপচয়ের পরিমাণ
        ||   '<col style="width:5.0%;">'   -- ৯. শতকরা হার
        ||   '<col style="width:18.5%;">'  -- ১০. মূল্য সংযোজনের খাত
        ||   '<col style="width:6.8%;">'   -- ১১. মূল্য
        ||   '<col style="width:6.2%;">'   -- ১২. মন্তব্য
        || '</colgroup>'
        || '<thead>'
        ||   '<tr>'
        ||     '<th rowspan="2">ক্রমিক<br>সংখ্যা</th>'
        ||     '<th rowspan="2">পণ্যের<br>এইচ এস<br>কোড</th>'
        ||     '<th rowspan="2">সরবরাহতব্য<br>পণ্যের বর্ণনা<br>(প্রযোজ্যক্ষেত্রে<br>ব্র্যান্ড নামসহ)</th>'
        ||     '<th rowspan="2">সরবরাহ<br>/বিক্রয়ের<br>একক</th>'
        ||     '<th colspan="5">একক পণ্য সরবরাহে ব্যবহার্য যাবতীয় উপকরণের/কাঁচামালের ও প্যাকিং সামগ্রীর<br>বিবরণ, পরিমাণ ও ক্রয়মূল্য (উপকরণভিত্তিক অপচয়ের শতকরা হারসহ)</th>'
        ||     '<th colspan="2">মূল্য সংযোজনের বিবরণ</th>'
        ||     '<th rowspan="2">মন্তব্য</th>'
        ||   '</tr>'
        ||   '<tr>'
        ||     '<th>বিবরণ</th>'
        ||     '<th>অপচয়সহ<br>পরিমাণ</th>'
        ||     '<th>ক্রয় মূল্য</th>'
        ||     '<th>অপচয়ের<br>পরিমাণ</th>'
        ||     '<th>শতকরা হার</th>'
        ||     '<th>মূল্য সংযোজনের খাত</th>'
        ||     '<th>মূল্য</th>'
        ||   '</tr>'
        ||   '<tr class="m43-col-nums">'
        ||     '<th>১</th><th>২</th><th>৩</th><th>৪</th><th>৫</th><th>৬</th><th>৭</th><th>৮</th><th>৯</th><th>১০</th><th>১১</th><th>১২</th>'
        ||   '</tr>'
        || '</thead><tbody>');

    -- Detail Rows (G_PRODUCT_NAME1)
    FOR i IN 1 .. v_idx LOOP
        sys.htp.p('<tr class="m43-data-row'
            || CASE WHEN i = 1     THEN ' m43-first-row' ELSE '' END
            || CASE WHEN i = v_idx THEN ' m43-last-row'  ELSE '' END
            || '">');

        -- Columns 1..4: span first v_span rows so wrapped product name stays compact without breaking multi-page print
        IF i = 1 THEN
            sys.htp.p('<td class="m43-c" rowspan="' || v_span || '">1</td>'
                || '<td class="m43-c" rowspan="' || v_span || '">' || NVL(e(v_hscode), '&nbsp;') || '</td>'
                || '<td class="m43-prod-cell" rowspan="' || v_span || '">' || e(v_product_name) || '</td>'
                || '<td class="m43-c" rowspan="' || v_span || '">' || NVL(e(v_pack_size), '&nbsp;') || '</td>');
        ELSIF i > v_span THEN
            sys.htp.p('<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>');
        END IF;

        -- Columns 5..11: Raw Material / Packaging & Value Addition Lines
        sys.htp.p('<td class="m43-l">' || NVL(e(l_lines(i).rm_name), '&nbsp;') || '</td>'
            || '<td class="m43-r m43-num">' || fmt_qty_unit(fmt_qty(l_lines(i).required_qty_disp), l_lines(i).rm_mu) || '</td>'
            || '<td class="m43-r m43-num">' || NVL(fmt_6(l_lines(i).price), '&nbsp;') || '</td>'
            || '<td class="m43-r m43-num">' || fmt_qty_unit(fmt_6(l_lines(i).wastage_qty), l_lines(i).rm_mu) || '</td>'
            || '<td class="m43-r m43-num">' || NVL(fmt_2(l_lines(i).wastage_per), '&nbsp;') || '</td>'
            || '<td class="m43-l">' || NVL(e(l_lines(i).exp_name), '&nbsp;') || '</td>'
            || '<td class="m43-r m43-num">' || NVL(fmt_6(l_lines(i).exp_price), '&nbsp;') || '</td>');

        -- Column 12: Remarks / Total Price (CF_TOTAL)
        IF i = 1 THEN
            sys.htp.p('<td class="m43-l m43-num" rowspan="' || v_span || '">' || fmt_2(v_cf_total) || '</td>');
        ELSIF i > v_span THEN
            sys.htp.p('<td>&nbsp;</td>');
        END IF;

        sys.htp.p('</tr>');
    END LOOP;

    -- Grand Total Row (aligned under Col 3, Col 7, Col 11)
    sys.htp.p('<tr class="m43-total-row">'
        || '<td>&nbsp;</td>'
        || '<td>&nbsp;</td>'
        || '<td class="m43-c">Total:</td>'
        || '<td>&nbsp;</td>'
        || '<td>&nbsp;</td>'
        || '<td>&nbsp;</td>'
        || '<td class="m43-r m43-tot-val">' || fmt_6(v_sum_price) || '</td>'
        || '<td>&nbsp;</td>'
        || '<td>&nbsp;</td>'
        || '<td>&nbsp;</td>'
        || '<td class="m43-r m43-tot-val">' || fmt_6(v_sum_exp_price) || '</td>'
        || '<td>&nbsp;</td>'
        || '</tr>');

    sys.htp.p('</tbody></table>');

    -- Footer: Signatory Block & Special Notes (বিশেষ দ্রষ্টব্য)
    sys.htp.p('<div class="m43-footer-area">'
        || '<div class="m43-sign-wrap">'
        ||   '<table class="m43-sign-tbl">'
        ||     '<tr><td class="m43-sign-lbl">প্রতিষ্ঠান কর্তৃপক্ষের দায়িত্বপ্রাপ্ত ব্যক্তির নাম :</td></tr>'
        ||     '<tr><td class="m43-sign-lbl">পদবী :</td></tr>'
        ||     '<tr><td class="m43-sign-lbl">স্বাক্ষর :</td></tr>'
        ||     '<tr><td class="m43-sign-lbl">সীল :</td></tr>'
        ||   '</table>'
        || '</div>'
        || '<div class="m43-notes-title">বিশেষ দ্রষ্টব্য</div>'
        || '<ol class="m43-notes-list">'
        ||   '<li>১) যেকোন পণ্য প্রথম সরবরাহের ন্যূনতম ১৫ দিন পূর্বে অনলাইনে মূসক কম্পিউটার সিস্টেমে বা সংশ্লিষ্ট বিভাগীয় কর্মকর্তার দপ্তরে উপকরণ-উৎপাদ সহগ ঘোষণা দাখিল করিতে হইবে।</li>'
        ||   '<li>২) পণ্যমূল্য উপকরণ/ কাঁচামাল বা মূল্য সংযোজনের খাতের পরিমাণ বা মূল্য ৭.৫% এর বেশি পরিবর্তন হইলে নতুন ঘোষণা দাখিল করিতে হইবে।</li>'
        ||   '<li>৩) পণ্য ক্রয়ের স্বপক্ষে প্রামাণিক দলিল হিসাবে বিল অব এন্ট্রি বা চালান পত্রের কপি সংযুক্ত করিতে হইবে।</li>'
        ||   '<li>[৪। নিবন্ধিত ব্যবসায়ী কর্তৃক পণ্য সরবরাহের ক্ষেত্রে কলাম (১০) এ &ldquo;সর্বমোট মূল্য সংযোজনের পরিমাণ&rdquo; শব্দগুলি উল্লেখপূর্বক কলাম (১১) এ সর্বমোট মূল্য একটি সংখ্যায় উল্লেখ করা যাইবে। অর্থাৎ, এক্ষেত্রে মূল্য সংযোজনের খাত পৃথকভাবে উল্লেখ করিতে হইবে না।]</li>'
        || '</ol>'
        || '</div>');

    sys.htp.p('</td></tr></tbody></table></div></div><script>'
        || '(function(){'
        ||   'var autoPrint=' || CASE WHEN UPPER(NVL(:REQUEST, '')) = 'PRINT' THEN 'true' ELSE 'false' END
        ||   ' || (window.location.hash==="#autoprint");'
        ||   'if(!autoPrint || window._m43AutoPrinted) return;'
        ||   'window._m43AutoPrinted=true;'
        ||   'function runPrint(){ if(typeof m43Print==="function") m43Print(true); }'
        ||   'if(document.readyState==="complete"){setTimeout(runPrint,300);}'
        ||   'else{window.addEventListener("load",function(){setTimeout(runPrint,300);});}'
        || '})();'
        || '</script>');
END;
