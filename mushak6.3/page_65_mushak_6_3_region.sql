-- ============================================================================
-- Oracle APEX Page 65 - PL/SQL Dynamic Content Region: MUSHAK-6.3 (মূসক-৬.৩)
-- Source queries & layout migrated from MUSHAK_63MRP.jsp / mushak63.jpg
--
-- Required APEX Items:
--   :G_COMPANY_ID  -> Application Item (Company ID)
--   :P65_INV_NO    -> Page 65 Item holding INVOICE_M.ID
--
-- Setup (Page 65):
--   1. Create a "PL/SQL Dynamic Content" region and paste this block as Source.
--   2. Paste page_65_inline_css.css into Page 65 -> CSS -> Inline.
-- ============================================================================
DECLARE
    v_company_id     NUMBER        := TO_NUMBER(:G_COMPANY_ID);
    v_inv_id         VARCHAR2(100) := :P65_INV_NO;

    -- Company Info (Q_COMPANY)
    v_company_name   company.company_name%TYPE;
    v_company_addr   company.address%TYPE;
    v_vat_reg_nos    company.vat_reg_nos%TYPE;

    -- Duplicate Copy Flag (CF_1Formula)
    v_print_no       NUMBER := 0;
    v_dup_copy       VARCHAR2(30);

    -- Invoice / Buyer Header Info (populated from first row of main cursor)
    v_party_name     VARCHAR2(300);
    v_iden_no        VARCHAR2(200);
    v_party_address  VARCHAR2(500);
    v_place          VARCHAR2(300);
    v_narration      VARCHAR2(100);
    v_delivery_date  DATE;
    v_pl_time        DATE;
    v_car_no         VARCHAR2(150);

    -- Line Item Collection & Totals
    TYPE t_item_rec IS RECORD (
        product_name    VARCHAR2(400),
        uom             VARCHAR2(100),
        inv_qty         NUMBER,
        tot_trade_price NUMBER,
        tot_amount_t    NUMBER,
        sd_per          NUMBER,
        ssd             NUMBER,
        vat_per         NUMBER,
        tot_vat_price   NUMBER,
        incl_vat_amt    NUMBER
    );
    TYPE t_item_tab IS TABLE OF t_item_rec INDEX BY PLS_INTEGER;
    l_items          t_item_tab;

    v_idx            PLS_INTEGER := 0;
    v_sum_qty        NUMBER := 0;
    v_sum_amt        NUMBER := 0;
    v_sum_sd         NUMBER := 0;
    v_sum_vat        NUMBER := 0;
    v_sum_incl       NUMBER := 0;
    v_filler_px      PLS_INTEGER := 0;
    v_print_ts       VARCHAR2(40);

    -- Authorized Signatory (from MUSHAK_63MRP.jsp boilerplate)
    c_auth_name      CONSTANT VARCHAR2(100) := 'Sonjoy Sutro Dhar';
    c_auth_desig     CONSTANT VARCHAR2(150) := 'Assistant Manager, Factory Operation & QA';

    FUNCTION e(p_str IN VARCHAR2) RETURN VARCHAR2 IS
    BEGIN
        RETURN apex_escape.html(p_str);
    END;

    FUNCTION fmt_amt(p_val IN NUMBER) RETURN VARCHAR2 IS
    BEGIN
        RETURN TO_CHAR(NVL(p_val, 0), 'FM999,999,999,990.00');
    END;

    FUNCTION fmt_qty(p_val IN NUMBER) RETURN VARCHAR2 IS
    BEGIN
        IF NVL(p_val, 0) = TRUNC(NVL(p_val, 0)) THEN
            RETURN TO_CHAR(NVL(p_val, 0), 'FM999999999990');
        ELSE
            RETURN TO_CHAR(NVL(p_val, 0), 'FM999999999990.99');
        END IF;
    END;
BEGIN
    IF v_inv_id IS NULL THEN
        sys.htp.p('<div class="m63-empty">Please select an Invoice / Challan to view মূসক-৬.৩.</div>');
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

    -- 2. Duplicate Copy Check (CF_1Formula)
    BEGIN
        SELECT NVL(p_no, 0)
          INTO v_print_no
          FROM invoice_m
         WHERE id = v_inv_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_print_no := 0;
    END;
    IF v_print_no > 1 THEN
        v_dup_copy := '(Duplicate Copy)';
    END IF;

    -- 3. Main Invoice & Product Lines Query (from MUSHAK_63MRP.jsp)
    FOR r IN (
        SELECT d.dist_name                                             AS party_name,
               d.brand_name_w                                          AS iden_no,
               RTRIM(LTRIM(d.address))                                 AS party_address,
               a.place,
               a.inv_no                                                AS narration,
               a.delivery_date,
               a.pl_time,
               a.car_no,
               c.product_name,
               c.uom,
               NVL(b.inv_qty, 0)                                       AS inv_qty,
               NVL(b.tot_trade_price, 0)                               AS tot_trade_price,
               NVL(b.tot_amount_t, 0)                                  AS tot_amount_t,
               NVL(b.sd_per, 0)                                        AS sd_per,
               NVL(b.sd, 0)                                            AS ssd,
               NVL(b.unit_vat, 0)                                      AS vat_per,
               NVL(b.tot_vat_price, 0)                                 AS tot_vat_price,
               NVL(b.incl_vat_amt, 0)                                  AS incl_vat_amt
          FROM invoice_m    a,
               invoice_d    b,
               product_info c,
               distributor  d
         WHERE a.id         = b.inv_id
           AND b.product_id = c.product_id
           AND a.dist_id    = d.dist_id
           AND a.id         = v_inv_id
           AND a.company_id = v_company_id
    ) LOOP
        v_idx := v_idx + 1;

        IF v_idx = 1 THEN
            v_party_name    := r.party_name;
            v_iden_no       := r.iden_no;
            v_party_address := r.party_address;
            v_place         := r.place;
            v_narration     := r.narration;
            v_delivery_date := r.delivery_date;
            v_pl_time       := r.pl_time;
            v_car_no        := r.car_no;
        END IF;

        l_items(v_idx).product_name    := r.product_name;
        l_items(v_idx).uom             := r.uom;
        l_items(v_idx).inv_qty         := r.inv_qty;
        l_items(v_idx).tot_trade_price := r.tot_trade_price;
        l_items(v_idx).tot_amount_t    := r.tot_amount_t;
        l_items(v_idx).sd_per          := r.sd_per;
        l_items(v_idx).ssd             := r.ssd;
        l_items(v_idx).vat_per         := r.vat_per;
        l_items(v_idx).tot_vat_price   := r.tot_vat_price;
        l_items(v_idx).incl_vat_amt    := r.incl_vat_amt;

        v_sum_qty  := v_sum_qty  + r.inv_qty;
        v_sum_amt  := v_sum_amt  + r.tot_amount_t;
        v_sum_sd   := v_sum_sd   + r.ssd;
        v_sum_vat  := v_sum_vat  + r.tot_vat_price;
        v_sum_incl := v_sum_incl + r.incl_vat_amt;
    END LOOP;

    IF v_idx = 0 THEN
        sys.htp.p('<div class="m63-empty">No data found for Invoice ID: ' || e(v_inv_id) || '</div>');
        RETURN;
    END IF;

    v_print_ts := TO_CHAR(SYSDATE, 'DD-MON-RR HH:MI AM');

    -- Dynamic filler height so short invoices keep the official full-page challan box
    v_filler_px := GREATEST(0, 340 - (v_idx * 44));

    -- Print Toolbar + Auto-Fit Numeric Columns + Clean Iframe Print Helper
    sys.htp.p('<div class="m63-toolbar"><button type="button" class="m63-btn-print" onclick="m63Print();">Print / Save PDF (মূসক-৬.৩)</button></div>');
    sys.htp.p('<script>
function m63FitTable(root){
  var scope=root||document;
  var tbl=scope.querySelector(".m63-tbl");
  if(!tbl) return;
  var page=scope.querySelector(".m63-page");
  var maxW=page?page.clientWidth:tbl.parentElement.clientWidth;
  // Reset any prior inline sizing
  var nums=tbl.querySelectorAll("tbody td.m63-num, tbody tr.m63-total-row td:not(.m63-tot-lbl)");
  [].forEach.call(nums,function(td){td.style.fontSize="";});
  // If table still exceeds page width due to very large totals, scale numeric cells down cleanly
  var fs=10.5;
  while(tbl.scrollWidth>maxW+1 && fs>7.5){
    fs-=0.5;
    [].forEach.call(nums,function(td){td.style.fontSize=fs+"px";});
  }
  // Per-cell safety check so no single cell ever overflows its own column
  var win=(scope.defaultView||window);
  [].forEach.call(nums,function(td){
    var cur=parseFloat(win.getComputedStyle(td).fontSize)||10.5;
    while(td.scrollWidth>td.clientWidth+1 && cur>7){
      cur-=0.5;
      td.style.fontSize=cur+"px";
    }
  });
}
function m63Print(autoClose){
  function donePrint(){
    if(!autoClose) return;
    setTimeout(function(){
      window.close();
      setTimeout(function(){
        if(!window.closed){
          if(window.history.length>1) window.history.back();
        }
      },200);
    },150);
  }
  var w=document.querySelector(".m63-wrapper");
  if(!w){window.onafterprint=donePrint;window.print();return;}
  var s="";
  [].forEach.call(document.querySelectorAll("style"),function(el){
    if(el.textContent.indexOf(".m63-wrapper")>-1) s+="\n"+el.textContent;
  });
  if(!s){
    [].forEach.call(document.styleSheets,function(t){
      try{
        var r=t.cssRules||[];
        for(var i=0;i<r.length;i++){
          if(r[i].cssText&&r[i].cssText.indexOf(".m63-wrapper")>-1){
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
  f.style.cssText="position:fixed;left:-10000px;top:0;width:196mm;height:285mm;border:0;";
  document.body.appendChild(f);
  var d=f.contentDocument||f.contentWindow.document;
  d.open();
  d.write("<!DOCTYPE html><html lang=\"bn\"><head><meta charset=\"utf-8\"><style>html,body{margin:0;padding:0;background:#fff;}"+s+"</style></head><body>"+c.outerHTML+"</body></html>");
  d.close();
  var ok=0;
  function go(){
    if(ok)return; ok=1;
    try{ m63FitTable(d); }catch(ex){}
    f.contentWindow.onafterprint=function(){
      if(f.parentNode) f.remove();
      donePrint();
    };
    f.contentWindow.focus();
    f.contentWindow.print();
    setTimeout(function(){if(f.parentNode)f.remove();},60000);
  }
  var im=[].slice.call(d.querySelectorAll("img")), n=im.length;
  function rdy(){
    if(d.fonts&&d.fonts.ready) d.fonts.ready.then(function(){setTimeout(go,150);});
    else setTimeout(go,250);
  }
  if(!n) rdy();
  else{
    im.forEach(function(x){
      if(x.complete){ if(--n<=0) rdy(); }
      else { x.onload=x.onerror=function(){ if(--n<=0) rdy(); }; }
    });
    setTimeout(rdy,1500);
  }
}
window.addEventListener("resize",function(){m63FitTable(document);});
</script>');

    -- Start Report Wrapper, Page, and Outer Repeating-Header Shell
    sys.htp.p('<div class="m63-wrapper"><div class="m63-page"><table class="m63-shell">');

    -- Repeating Page Header (Logo + Govt/NBR/Title + মূসক-৬.৩ repeats on every printed page)
    sys.htp.p('<thead><tr><td><div class="m63-header">'
        || '<div class="m63-logo-box"><img src="' || v('APP_FILES') || 'bd_govt_logo.png" alt="গণপ্রজাতন্ত্রী বাংলাদেশ সরকার"></div>'
        || '<div class="m63-title-box">'
        ||   '<div class="m63-govt">গণপ্রজাতন্ত্রী বাংলাদেশ সরকার</div>'
        ||   '<div class="m63-nbr">জাতীয় রাজস্ব বোর্ড</div>'
        ||   '<div class="m63-form-title">কর চালানপত্র</div>'
        ||   '<div class="m63-rule">[বিধি ৪০ এর উপবিধি (১) এর দফা (গ) ও দফা (চ) দ্রষ্টব্য]</div>'
        || '</div>'
        || '<div class="m63-meta-box"><div class="m63-form-box">মূসক-৬.৩</div></div>'
        || '</div></td></tr></thead><tbody><tr><td>');

    -- Registered Person (Company) Info
    sys.htp.p('<table class="m63-company-block">'
        || '<tr><td class="m63-company-lbl">নিবন্ধিত ব্যক্তির নাম</td><td class="m63-colon">:</td><td class="m63-val">' || e(v_company_name) || '</td></tr>'
        || '<tr><td class="m63-company-lbl">নিবন্ধিত ব্যক্তির বিআইএন</td><td class="m63-colon">:</td><td class="m63-val">' || e(v_vat_reg_nos) || '</td></tr>'
        || '<tr><td class="m63-company-lbl">নিবন্ধিত ব্যক্তির ঠিকানা</td><td class="m63-colon">:</td><td class="m63-val">' || e(v_company_addr) || '</td></tr>'
        || '</table>');

    -- Buyer & Challan Metadata Grid
    sys.htp.p('<table class="m63-meta-grid"><tr>'
        || '<td class="m63-buyer-col">'
        ||   '<div class="m63-info-line"><span class="m63-inline-lbl">ক্রেতার নাম</span><span class="m63-inline-colon">:</span><span class="m63-val">' || e(v_party_name) || '</span></div>'
        ||   '<div class="m63-info-line">ক্রেতার বিআইএন (প্রযোজ্য ক্ষেত্রে) <span style="font-weight:600;">:</span> <span class="m63-val">' || e(v_iden_no) || '</span></div>'
        ||   '<div class="m63-info-line"><span class="m63-inline-lbl">ক্রেতার ঠিকানা</span><span class="m63-inline-colon">:</span><span class="m63-val">' || e(v_party_address) || '</span></div>'
        ||   '<div class="m63-info-line m63-info-gap">সরবরাহের গন্তব্যস্থল <span style="font-weight:600;">:</span> <span class="m63-val">' || e(v_place) || '</span></div>'
        ||   '<div class="m63-info-line m63-info-gap">যানবাহনের প্রকৃতি ও নম্বর <span style="font-weight:600;">:</span> <span class="m63-val">' || e(v_car_no) || '</span></div>'
        || '</td>'
        || '<td class="m63-challan-col">'
        ||   '<table class="m63-challan-tbl">'
        ||     '<tr><td class="m63-challan-lbl">চালানপত্র নম্বর</td><td class="m63-colon">:</td><td class="m63-val m63-nowrap">' || e(v_narration) || '</td></tr>'
        ||     CASE WHEN v_dup_copy IS NOT NULL THEN '<tr><td colspan="3" class="m63-dup-badge">' || e(v_dup_copy) || '</td></tr>' ELSE '<tr><td colspan="3" style="height:12px;"></td></tr>' END
        ||     '<tr><td class="m63-challan-lbl">ইস্যুর তারিখ</td><td class="m63-colon">:</td><td class="m63-val m63-nowrap">' || TO_CHAR(v_delivery_date, 'DD-MON-RR') || '</td></tr>'
        ||     '<tr><td class="m63-challan-lbl">ইস্যুর সময়</td><td class="m63-colon">:</td><td class="m63-val m63-nowrap">' || TO_CHAR(v_pl_time, 'HH:MI AM') || '</td></tr>'
        ||   '</table>'
        || '</td>'
        || '</tr></table>');

    -- Main 11-Column Table
    sys.htp.p('<table class="m63-tbl">'
        || '<colgroup>'
        ||   '<col style="width:3.8%;">'
        ||   '<col style="width:16.5%;">'
        ||   '<col style="width:8.0%;">'
        ||   '<col style="width:7.0%;">'
        ||   '<col style="width:8.5%;">'
        ||   '<col style="width:11.2%;">'
        ||   '<col style="width:5.5%;">'
        ||   '<col style="width:9.5%;">'
        ||   '<col style="width:7.5%;">'
        ||   '<col style="width:11.0%;">'
        ||   '<col style="width:11.5%;">'
        || '</colgroup>'
        || '<thead>'
        ||   '<tr>'
        ||     '<th>ক্রমিক</th>'
        ||     '<th>পণ্য/সেবার বর্ণনা (প্রযোজ্য ক্ষেত্রে ব্র্যান্ড নাম সহ)</th>'
        ||     '<th>সরবরাহের একক</th>'
        ||     '<th>পরিমাণ</th>'
        ||     '<th>একক মূল্য* ১<br>(টাকায়)</th>'
        ||     '<th>মোট মূল্য<br>(টাকায়)</th>'
        ||     '<th>সম্পূরক শুল্কের হার</th>'
        ||     '<th>সম্পূরক শুল্কের পরিমাণ<br>(টাকায়)</th>'
        ||     '<th>মূল্য সংযোজন করের হার /সুনির্দিষ্ট কর</th>'
        ||     '<th>মূল্য সংযোজন কর/<br>সুনির্দিষ্ট কর এর পরিমাণ<br>(টাকায়)</th>'
        ||     '<th>সকল প্রকার শুল্ক ও করসহ মূল্য</th>'
        ||   '</tr>'
        ||   '<tr class="m63-col-nums">'
        ||     '<th>১</th><th>২</th><th>৩</th><th>৪</th><th>৫</th><th>৬</th><th>৭</th><th>৮</th><th>৯</th><th>১০</th><th>১১</th>'
        ||   '</tr>'
        || '</thead><tbody>');

    -- Product Rows
    FOR i IN 1 .. v_idx LOOP
        sys.htp.p('<tr>'
            || '<td class="m63-c">' || i || '</td>'
            || '<td class="m63-l">' || e(l_items(i).product_name) || '</td>'
            || '<td class="m63-c">' || e(l_items(i).uom) || '</td>'
            || '<td class="m63-c m63-num">' || fmt_qty(l_items(i).inv_qty) || '</td>'
            || '<td class="m63-r m63-num">' || fmt_amt(l_items(i).tot_trade_price) || '</td>'
            || '<td class="m63-r m63-num">' || fmt_amt(l_items(i).tot_amount_t) || '</td>'
            || '<td class="m63-r m63-num">' || fmt_amt(l_items(i).sd_per) || '</td>'
            || '<td class="m63-r m63-num">' || fmt_amt(l_items(i).ssd) || '</td>'
            || '<td class="m63-c m63-num">' || fmt_amt(l_items(i).vat_per) || '</td>'
            || '<td class="m63-r m63-num">' || fmt_amt(l_items(i).tot_vat_price) || '</td>'
            || '<td class="m63-r m63-num">' || fmt_amt(l_items(i).incl_vat_amt) || '</td>'
            || '</tr>');
    END LOOP;

    -- Blank Filler Row to maintain full-page vertical column dividers
    IF v_filler_px > 0 THEN
        sys.htp.p('<tr class="m63-filler" style="height:' || v_filler_px || 'px;">'
            || '<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>'
            || '<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>'
            || '</tr>');
    END IF;

    -- Grand Total Row (সর্বমোট)
    sys.htp.p('<tr class="m63-total-row">'
        || '<td>&nbsp;</td>'
        || '<td>&nbsp;</td>'
        || '<td class="m63-tot-lbl">সর্বমোট</td>'
        || '<td class="m63-c">' || fmt_qty(v_sum_qty) || '</td>'
        || '<td>&nbsp;</td>'
        || '<td class="m63-r">' || fmt_amt(v_sum_amt) || '</td>'
        || '<td>&nbsp;</td>'
        || '<td class="m63-r">' || fmt_amt(v_sum_sd) || '</td>'
        || '<td>&nbsp;</td>'
        || '<td class="m63-r">' || fmt_amt(v_sum_vat) || '</td>'
        || '<td class="m63-r">' || fmt_amt(v_sum_incl) || '</td>'
        || '</tr>');

    sys.htp.p('</tbody></table>');

    -- Footer / Authorized Person & Print Info
    sys.htp.p('<div class="m63-footer-area">'
        || '<div class="m63-auth-title">প্রতিষ্ঠানের কর্তৃপক্ষের দায়িত্বপ্রাপ্ত ব্যক্তির-</div>'
        || '<table class="m63-auth-tbl">'
        ||   '<tr><td class="m63-auth-lbl">নাম</td><td class="m63-colon">:</td><td class="m63-auth-val">' || e(c_auth_name) || '</td></tr>'
        ||   '<tr><td class="m63-auth-lbl">পদবী</td><td class="m63-colon">:</td><td class="m63-auth-val">' || e(c_auth_desig) || '</td></tr>'
        || '</table>'
        || '<div class="m63-sig-row">'
        ||   '<div>স্বাক্ষর :</div>'
        ||   '<div class="m63-seal-box">সিল :</div>'
        || '</div>'
        || '<div class="m63-footnote">*১ সকল প্রকার কর ব্যতীত মূল্য”;</div>'
        || '<div class="m63-bottom-bar">'
        ||   '<div class="m63-page-num">Page 1 of 1</div>'
        ||   '<div class="m63-print-time">প্রিন্টিং সময়ঃ <span class="m63-print-time-val">' || v_print_ts || '</span></div>'
        || '</div>'
        || '</div>');

    sys.htp.p('</td></tr></tbody></table></div></div><script>'
        || 'if(typeof m63FitTable==="function"){m63FitTable(document);setTimeout(function(){m63FitTable(document);},200);}'
        || '(function(){'
        ||   'var autoPrint=' || CASE WHEN UPPER(NVL(:REQUEST, '')) = 'PRINT' THEN 'true' ELSE 'false' END
        ||   ' || (window.location.hash==="#autoprint");'
        ||   'if(!autoPrint || window._m63AutoPrinted) return;'
        ||   'window._m63AutoPrinted=true;'
        ||   'function runPrint(){'
        ||     'if(typeof m63FitTable==="function") m63FitTable(document);'
        ||     'if(typeof m63Print==="function") m63Print(true);'
        ||   '}'
        ||   'if(document.readyState==="complete"){setTimeout(runPrint,300);}'
        ||   'else{window.addEventListener("load",function(){setTimeout(runPrint,300);});}'
        || '})();'
        || '</script>');
END;
