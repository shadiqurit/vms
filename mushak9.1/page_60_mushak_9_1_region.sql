-- Oracle APEX Page 60 - PL/SQL Dynamic Content Region (Under 32KB)
DECLARE
    d pkg_mushak_9_1.t_mushak_9_1_rec;

    FUNCTION f(v NUMBER, z BOOLEAN DEFAULT TRUE, dec BOOLEAN DEFAULT TRUE) RETURN VARCHAR2 IS
    BEGIN
        RETURN pkg_mushak_9_1.fmt(v, z, TRUE, dec);
    END;

    FUNCTION e(s VARCHAR2) RETURN VARCHAR2 IS
    BEGIN
        RETURN apex_escape.html(s);
    END;

    PROCEDURE hdr(p PLS_INTEGER) IS
    BEGIN
        -- Upload bd_govt_logo.png to APEX Shared Components -> Static Application Files
        sys.htp.p('<div class="m91-header"><div class="m91-logo-box"><img src="'||v('APP_FILES')||'bd_govt_logo.png" alt="গণপ্রজাতন্ত্রী বাংলাদেশ সরকার" style="width:78px;height:auto;"></div><div class="m91-title-box"><div class="m91-govt">গণপ্রজাতন্ত্রী বাংলাদেশ সরকার,</div><div class="m91-nbr">জাতীয় রাজস্ব বোর্ড, ঢাকা।</div><div class="m91-form-title">মূল্য সংযোজন কর দাখিলপত্র</div><div class="m91-rule">[বিধি ৪৭ এর উপ-বিধি (১) দ্রষ্টব্য]</div></div><div class="m91-meta-box"><div class="m91-page-no">Page '||p||' of 3</div><div class="m91-pill">মূসক-৯.১</div></div></div>');
    END;
BEGIN
    -- Call Database Procedure (all SQL queries & formulas live in PKG_MUSHAK_9_1)
    pkg_mushak_9_1.get_report_data(
        p_company_id => TO_NUMBER(:G_COMPANY_ID),
        p_date1      => :P60_FROM_DATE,
        p_date2      => :P60_TO_DATE,
        p_data       => d
    );

    sys.htp.p('<div class="m91-toolbar"><button type="button" class="m91-btn-print" onclick="m91Print();">Print / Save PDF (মূসক-৯.১)</button></div><script>function m91Print(){var w=document.querySelector(".m91-wrapper");if(!w){window.print();return;}var s="";[].forEach.call(document.querySelectorAll("style"),function(e){if(e.textContent.indexOf(".m91-wrapper")>-1)s+="\n"+e.textContent;});if(!s){[].forEach.call(document.styleSheets,function(t){try{var r=t.cssRules||[];for(var i=0;i<r.length;i++)if(r[i].cssText&&r[i].cssText.indexOf(".m91-wrapper")>-1){s+="\n"+[].map.call(r,function(x){return x.cssText;}).join("\n");break;}}catch(e){}});}if(!s){window.print();return;}var c=w.cloneNode(true),oi=w.querySelectorAll("img"),ci=c.querySelectorAll("img");for(var i=0;i<oi.length;i++){var u=oi[i].src;try{if(oi[i].complete&&oi[i].naturalWidth>0){var v=document.createElement("canvas");v.width=oi[i].naturalWidth;v.height=oi[i].naturalHeight;v.getContext("2d").drawImage(oi[i],0,0);u=v.toDataURL("image/png");}}catch(e){}ci[i].setAttribute("src",u);}var f=document.createElement("iframe");f.style.cssText="position:fixed;left:-10000px;top:0;width:196mm;height:285mm;border:0;";document.body.appendChild(f);var d=f.contentDocument||f.contentWindow.document;d.open();d.write("<!DOCTYPE html><html lang=\"bn\"><head><meta charset=\"utf-8\"><style>html,body{margin:0;padding:0;background:#fff;}"+s+"</style></head><body>"+c.outerHTML+"</body></html>");d.close();var ok=0;function go(){if(ok)return;ok=1;f.contentWindow.onafterprint=function(){f.remove();};f.contentWindow.focus();f.contentWindow.print();setTimeout(function(){if(f.parentNode)f.remove();},60000);}var im=[].slice.call(d.querySelectorAll("img")),n=im.length;function rdy(){if(d.fonts&&d.fonts.ready)d.fonts.ready.then(function(){setTimeout(go,150);});else setTimeout(go,250);}if(!n)rdy();else{im.forEach(function(x){if(x.complete){if(--n<=0)rdy();}else{x.onload=x.onerror=function(){if(--n<=0)rdy();};}});setTimeout(rdy,1500);}}</script><div class="m91-wrapper">');

    -- PAGE 1 OF 3
    sys.htp.p('<div class="m91-page">');
    hdr(1);

    -- অংশ-১: করদাতার তথ্য
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="3" class="m91-sec-hdr">অংশ-১: করদাতার তথ্য</td></tr>
<tr><td style="width:38%;">(১) ব্যবসায় সনাক্তকরণ সংখ্যা (ই-বিন)</td><td class="m91-colon">:</td><td>'||e(d.vat_reg_nos)||'</td></tr>
<tr><td>(২) করদাতার নাম</td><td class="m91-colon">:</td><td class="m91-bold">'||e(d.company_name)||'</td></tr>
<tr><td>(৩) করদাতার ঠিকানা</td><td class="m91-colon">:</td><td>'||e(d.address)||'</td></tr>
<tr><td>(৪) ব্যবসার প্রকৃতি</td><td class="m91-colon">:</td><td>Private Limited</td></tr>
<tr><td>(৫) অর্থনৈতিক কার্যক্রম এর প্রকৃতি</td><td class="m91-colon">:</td><td>Manufacturing, Retail/Wholesale Trading, Imports &amp; Export</td></tr>
</table>');

    -- অংশ-২: দাখিলপত্র জমার তথ্য
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="3" class="m91-sec-hdr">অংশ-২: দাখিলপত্র জমার তথ্য</td></tr>
<tr><td style="width:38%;">(১) কর মেয়াদ</td><td class="m91-colon">:</td><td><span style="display:inline-block;width:55px;">মাস</span><span class="m91-bold" style="display:inline-block;width:110px;">'||e(d.m_month)||'</span><span style="display:inline-block;width:25px;text-align:center;">/</span><span style="display:inline-block;width:45px;">বছর</span><span class="m91-bold">'||e(d.y_year)||'</span></td></tr>
<tr><td style="vertical-align:top;">(২) দাখিলপত্রের প্রকার<br>[অনুগ্রহ করিয়া প্রযোজ্যটিতে টিক দিন]</td><td class="m91-colon" style="vertical-align:top;">:</td><td><div class="m91-chk-row"><span>(ক) মূল দাখিলপত্র (ধারা ৬৪)</span><span class="m91-chk"></span></div><div class="m91-chk-row"><span>(খ) দেরিতে প্রদত্ত দাখিলপত্র (ধারা-৬৫)</span><span class="m91-chk"></span></div><div class="m91-chk-row"><span>(গ) সংশোধিত দাখিলপত্র (ধারা ৬৬)</span><span class="m91-chk"></span></div><div class="m91-chk-row"><span>(ঘ) পূর্ণ অতিরিক্ত বা বিকল্প দাখিলপত্র (ধারা ৬৭)</span><span class="m91-chk"></span></div></td></tr>
<tr><td>(৩) বিগত করমেয়াদে কোন কার্যক্রম</td><td class="m91-colon">:</td><td><div style="text-align:center;margin-bottom:2px;"><span class="m91-chk" style="margin-right:8px;">&#10003;</span><span style="margin-right:90px;">হ্যাঁ</span><span class="m91-chk" style="margin-right:8px;"></span><span>না</span></div><div style="text-align:center;font-size:11.5px;">[যদি না হয় তাহা হইলে অংশ-১,২ এবং ১২ পূরণ করুন]</div></td></tr>
<tr><td>(৪) পেশের তারিখ</td><td class="m91-colon">:</td><td class="m91-bold" style="padding-left:45px;">'||d.submit_date||'</td></tr>
</table>');

    -- অংশ-৩: সরবরাহ প্রদান-প্রদেয় কর
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="7" class="m91-sec-hdr">অংশ-৩: সরবরাহ প্রদান-প্রদেয় কর</td></tr>
<tr class="m91-col-hdr"><td colspan="2" style="width:39%;">সরবরাহের প্রকৃতি</td><td style="width:7%;">নোট</td><td style="width:17%;">মূল্য (ক)</td><td style="width:14%;">এসডি (খ)</td><td style="width:16%;">মূসক (গ)</td><td style="width:7%;">সাবফর্ম</td></tr>
<tr><td rowspan="2" style="width:19%;">শূন্যহার বিশিষ্ট<br>পণ্য/সেবা</td><td style="width:20%;">সরাসরি রপ্তানি</td><td class="m91-c">১</td><td class="m91-r">'||f(d.v1,FALSE,FALSE)||'</td><td class="m91-r">&nbsp;</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td>প্রচ্ছন্ন রপ্তানি</td><td class="m91-c">২</td><td class="m91-r">'||f(d.v2,FALSE)||'</td><td class="m91-r">&nbsp;</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td colspan="2">অব্যহতিপ্রাপ্ত পণ্য/সেবা</td><td class="m91-c">৩</td><td class="m91-r">'||f(d.v3,FALSE)||'</td><td class="m91-r">&nbsp;</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td colspan="2">আদর্শ হারের পণ্য/সেবা</td><td class="m91-c">৪</td><td class="m91-r">'||f(d.v4,FALSE)||'</td><td class="m91-r">'||f(d.v4b,FALSE)||'</td><td class="m91-r">'||f(d.v4a,FALSE)||'</td><td class="m91-c">ক</td></tr>
<tr><td colspan="2">সর্বোচ্চ খুচরা মূল্যভিত্তিক পণ্য</td><td class="m91-c">৫</td><td class="m91-r">'||f(d.v5,FALSE)||'</td><td class="m91-r">'||f(d.v5b,FALSE)||'</td><td class="m91-r">'||f(d.v5a,FALSE)||'</td><td class="m91-c">ক</td></tr>
<tr><td colspan="2">সুনির্দিষ্ট কর ভিত্তিক পণ্য/সেবা</td><td class="m91-c">৬</td><td class="m91-r">'||f(d.v6new,FALSE)||'</td><td class="m91-r">'||f(d.v6bnew,FALSE)||'</td><td class="m91-r">'||f(d.v6anew,FALSE)||'</td><td class="m91-c">গ</td></tr>
<tr><td colspan="2">আদর্শ করহার ব্যতীত ভিন্ন করহার ভিত্তিক পণ্য/সেবা</td><td class="m91-c">৭</td><td class="m91-r">'||f(d.v7new,FALSE)||'</td><td class="m91-r">'||f(d.v7bnew,FALSE)||'</td><td class="m91-r">'||f(d.v7anew,FALSE)||'</td><td class="m91-c">ক</td></tr>
<tr><td colspan="2">খুচরা/পাইকারী / ব্যবসায়ী ভিত্তিক সরবরাহ</td><td class="m91-c">৮</td><td class="m91-r">'||f(d.v8new,FALSE)||'</td><td class="m91-r">'||f(d.v8bnew,FALSE)||'</td><td class="m91-r">'||f(d.v8anew,FALSE)||'</td><td class="m91-c">খ</td></tr>
<tr class="m91-tot-row"><td colspan="2">মোট বিক্রয়মূল্য ও মোট প্রদেয় কর</td><td class="m91-c">৯</td><td class="m91-r">'||f(d.v9new)||'</td><td class="m91-r">'||f(d.v9bnew)||'</td><td class="m91-r">'||f(d.v9anew)||'</td><td class="m91-c">&nbsp;</td></tr>
</table>');

    -- অংশ-৪: ক্রয়-উপকরণ কর (Notes 10 - 18)
    sys.htp.p('<table class="m91-tbl" style="margin-bottom:0;"><tr><td class="m91-sec-hdr">অংশ-৪: ক্রয়-উপকরণ কর</td></tr></table>
<div class="m91-inst-box">১) আপনার সরবরাহকৃত সকল পণ্য যদি আদর্শ হারে হয়, সেক্ষেত্রে নোট ১০-২০ পূরণ করুন।<br>২) আপনার সরবরাহকৃত সকল পণ্য যদি আদর্শ হারে না হয়, অথবা ধারা ৪৬ এ বর্ণিত সময়ের মধ্যে রেয়াত না নিলে সেক্ষেত্রে নোট ২১-২২ পূরণ করুন।<br>৩) আপনার সরবরাহকৃত সকল পণ্য যদি আদর্শ হারের এবং আদর্শ হার ব্যতিত উভয় হয়, সেক্ষেত্রে আদর্শ হারের পণ্য উৎপাদন বা সরবরাহে ব্যবহৃত উপকরণের জন্য নোট ১০-২০ পূরণ করুন এবং আদর্শ হার ব্যতিত অন্যান্য হারের জন্য নোট ২১-২২ পূরণ করুন এবং ব্যবহার অনুযায়ী উপকরণ মূল্য উল্লেখ করুন।</div>
<table class="m91-tbl">
<tr class="m91-col-hdr"><td colspan="2" style="width:39%;">ক্রয়ের প্রকৃতি</td><td style="width:7%;">নোট</td><td style="width:22%;">মূল্য (ক)</td><td style="width:24%;">মূসক (খ)</td><td style="width:8%;">সাবফর্ম নং</td></tr>
<tr><td rowspan="2" style="width:25%;">শূন্যহার বিশিষ্ট পণ্য/সেবা</td><td style="width:14%;">স্থানীয় ক্রয়</td><td class="m91-c">১০</td><td class="m91-r">'||f(d.v10new)||'</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td>আমদানি</td><td class="m91-c">১১</td><td class="m91-r">'||f(d.v11new)||'</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td rowspan="2">অব্যহতিপ্রাপ্ত পণ্য/সেবা</td><td>স্থানীয় ক্রয়</td><td class="m91-c">১২</td><td class="m91-r">'||f(d.v12new)||'</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td>আমদানি</td><td class="m91-c">১৩</td><td class="m91-r">'||f(d.v13new)||'</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td rowspan="2">আদর্শ হারের পণ্য/সেবা</td><td>স্থানীয় ক্রয়</td><td class="m91-c">১৪</td><td class="m91-r">'||f(d.v14new)||'</td><td class="m91-r">'||f(d.v14anew)||'</td><td class="m91-c">ক</td></tr>
<tr><td>আমদানি</td><td class="m91-c">১৫</td><td class="m91-r">'||f(d.v15new)||'</td><td class="m91-r">'||f(d.v15anew)||'</td><td class="m91-c">ক</td></tr>
<tr><td rowspan="2">আদর্শ হার ব্যতিত অন্যান্য হারের পণ্য/সেবা</td><td>স্থানীয় ক্রয়</td><td class="m91-c">১৬</td><td class="m91-r">'||f(d.v16new)||'</td><td class="m91-r">'||f(d.v16anew)||'</td><td class="m91-c">ক</td></tr>
<tr><td>আমদানি</td><td class="m91-c">১৭</td><td class="m91-r">'||f(d.v17new)||'</td><td class="m91-r">'||f(d.v17anew)||'</td><td class="m91-c">ক</td></tr>
<tr><td>সুনির্দিষ্ট কর ভিত্তিক পণ্য/সেবা</td><td>স্থানীয় ক্রয়</td><td class="m91-c">১৮</td><td class="m91-r">'||f(d.v19new)||'</td><td class="m91-r">'||f(d.v18anew)||'</td><td class="m91-c">গ</td></tr>
</table></div>');

    -- PAGE 2 OF 3
    sys.htp.p('<div class="m91-page">');
    hdr(2);

    -- Part 4 Continuation (Notes 19 - 23)
    sys.htp.p('<table class="m91-tbl">
<tr><td rowspan="2" style="width:27%;">রেয়াতযোগ্য নয় এরূপ পণ্য/সেবা<br>(স্থানীয় ক্রয়)</td><td style="width:19%;">টার্নওভার প্রতিষ্ঠান হইতে</td><td class="m91-c" style="width:7%;">১৯</td><td class="m91-r" style="width:16%;">'||f(d.v20new)||'</td><td class="m91-r" style="width:24%;">&nbsp;</td><td class="m91-c" style="width:7%;">ক</td></tr>
<tr><td>অনিবন্ধিত প্রতিষ্ঠান হইতে</td><td class="m91-c">২০</td><td class="m91-r">'||f(d.v21new)||'</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td rowspan="2">রেয়াতযোগ্য নয় এরূপ পণ্য/সেবা (যে সকল করদাতা শুধু মাত্র অব্যহতিপ্রাপ্ত/ সুনির্দিষ্ট কর/আদর্শ হার ব্যতীত অন্যান্য হারের পণ্য/সেবা সরবরাহ করেন)</td><td class="m91-c">স্থানীয় ক্রয়</td><td class="m91-c">২১</td><td class="m91-r">'||f(d.v22new)||'</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td class="m91-c">আমদানি</td><td class="m91-c">২২</td><td class="m91-r">'||f(d.v22_ni)||'</td><td class="m91-r">&nbsp;</td><td class="m91-c">ক</td></tr>
<tr><td colspan="2" class="m91-bold" style="font-size:13px;">মোট উপকরণ কর রেয়াত</td><td class="m91-c">২৩</td><td class="m91-r">'||f(d.v23new)||'</td><td class="m91-r">'||f(d.v23anew)||'</td><td class="m91-c">&nbsp;</td></tr>
</table>');

    -- অংশ-৫: বৃদ্ধিকারী সমন্বয় (Notes 24 - 28)
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="4" class="m91-sec-hdr">অংশ-৫: বৃদ্ধিকারী সমন্বয় (মূল্য সংযোজন কর)</td></tr>
<tr class="m91-col-hdr"><td style="width:63%;text-align:left;">সমন্বয় ঘটনা</td><td style="width:7%;">নোট</td><td style="width:23%;">পরিমাণ</td><td style="width:7%;">সাবফর্ম নং</td></tr>
<tr><td>সরবরাহ গ্রহীতা কর্তৃক উৎসে কর্তনের জন্য</td><td class="m91-c">২৪</td><td class="m91-r">'||f(d.v13)||'</td><td class="m91-c">ঘ</td></tr>
<tr><td>ব্যাংকিং চ্যানেলে মূল্য পরিশোধিত হয় নাই এমন সরবরাহের জন্য</td><td class="m91-c">২৫</td><td class="m91-r">'||f(d.v14)||'</td><td class="m91-c">&nbsp;</td></tr>
<tr><td>ডেবিট নোটের জন্য</td><td class="m91-c">২৬</td><td class="m91-r">'||f(d.v15)||'</td><td class="m91-c">&nbsp;</td></tr>
<tr><td>অন্যকোনো সমন্বয় ঘটনার জন্য (নিচে বর্ণনা করুন)'||CASE WHEN d.remarks_27 IS NOT NULL THEN '<div class="m91-remarks">'||e(d.remarks_27)||'</div>' END||'</td><td class="m91-c">২৭</td><td class="m91-r">'||f(d.v16)||'</td><td class="m91-c">&nbsp;</td></tr>
<tr class="m91-tot-row"><td>মোট বৃদ্ধিকারী সমন্বয় (২৪+২৫+২৬+২৭)</td><td class="m91-c">২৮</td><td class="m91-r">'||f(d.v17)||'</td><td class="m91-c">&nbsp;</td></tr>
</table>');

    -- অংশ-৬: হ্রাসকারী সমন্বয় (Notes 29 - 33)
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="4" class="m91-sec-hdr">অংশ-৬: হ্রাসকারী সমন্বয় (মূল্য সংযোজন কর )</td></tr>
<tr class="m91-col-hdr"><td style="width:63%;">সমন্বয় ঘটনা</td><td style="width:7%;">নোট</td><td style="width:23%;">পরিমাণ</td><td style="width:7%;">সাবফর্ম নং</td></tr>
<tr><td>প্রদত্ত সরবরাহ হইতে উৎসে কর্তনের জন্য</td><td class="m91-c">২৯</td><td class="m91-r">'||f(d.v18)||'</td><td class="m91-c">ঙ</td></tr>
<tr><td>আমদানি পর্যায়ে প্রদেয় আগাম কর</td><td class="m91-c">৩০</td><td class="m91-r">'||f(d.v31)||'</td><td class="m91-c">চ</td></tr>
<tr><td>ক্রেডিট নোট ইস্যুর জন্য</td><td class="m91-c">৩১</td><td class="m91-r">'||f(d.v31_a)||'</td><td class="m91-c">&nbsp;</td></tr>
<tr><td>অন্যকোনো সমন্বয় ঘটনার জন্য (নিচে বর্ণনা করুন)'||CASE WHEN d.remarks_33 IS NOT NULL THEN '<div class="m91-remarks">'||e(d.remarks_33)||'</div>' END||'</td><td class="m91-c">৩২</td><td class="m91-r">'||f(d.v19)||'</td><td class="m91-c">&nbsp;</td></tr>
<tr class="m91-tot-row"><td>মোট হ্রাসকারী সমন্বয় (২৯+৩০+৩১+৩২)</td><td class="m91-c">৩৩</td><td class="m91-r">'||f(d.v22)||'</td><td class="m91-c">&nbsp;</td></tr>
</table>');

    -- অংশ-৭: নীট কর হিসাব (Notes 34 - 45)
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="3" class="m91-sec-hdr">অংশ-৭ নীট কর হিসাব</td></tr>
<tr class="m91-bold m91-c"><td style="width:63%;">আইটেম</td><td style="width:10%;">নোট</td><td style="width:27%;">পরিমাণ</td></tr>
<tr><td>বর্তমান করমেয়াদে প্রদেয় মোট মূসক (ধারা-৪৫) (৯গ-২৩খ+২৮-৩৩)</td><td class="m91-c">৩৪</td><td class="m91-r">'||f(d.v23)||'</td></tr>
<tr><td>সমাপনী জের এবং ১৮.৬ এর সহিত সমন্বয়ের পর বর্তমান করমেয়াদে প্রদেয় মোট মূসক [৩৪-(৫২+৫৬)]</td><td class="m91-c">৩৫</td><td class="m91-r">'||f(d.v36)||'</td></tr>
<tr><td>বর্তমান কর মেয়াদে প্রদেয় মোট সম্পূরক শুল্ক (সমাপনী জের এর সহিত সমন্বয় ব্যতীত ) [৯খ+৩৮-(৩৯-৪০)]</td><td class="m91-c">৩৬</td><td class="m91-r">'||f(d.v37)||'</td></tr>
<tr><td>সমাপনী জের এবং মূসক ১৮.৬ এর জের এর সহিত সমন্বয়ের পর বর্তমান করমেয়াদে প্রদেয় মোট সম্পূরক শুল্ক [৩৬-(৫৩+৫৭)]</td><td class="m91-c">৩৭</td><td class="m91-r">'||f(d.v38)||'</td></tr>
<tr><td>ডেবিট নোট ইস্যুর জন্য সমন্বয়কৃত সম্পূরক শুল্ক</td><td class="m91-c">৩৮</td><td class="m91-r">'||f(d.v25)||'</td></tr>
<tr><td>ক্রেডিট নোট ইস্যুর জন্য সমন্বয়কৃত সম্পূরক শুল্ক</td><td class="m91-c">৩৯</td><td class="m91-r">'||f(d.v26)||'</td></tr>
<tr><td>রপ্তানী পণ্য উৎপাদনে ব্যবহৃত কাঁচামালের বিপরীতে প্রদেয় সম্পূরক শুল্ক</td><td class="m91-c">৪০</td><td class="m91-r">'||f(d.v27)||'</td></tr>
<tr><td>অপরিশোধিত মূসকের এর জন্য সুদ (নোট ৩৫ এর ভিত্তিতে)</td><td class="m91-c">৪১</td><td class="m91-r">'||f(d.v28)||'</td></tr>
<tr><td>অপরিশোধিত সম্পূরক শুল্ক এর জন্য সুদ (নোট ৩৭ এর ভিত্তিতে)</td><td class="m91-c">৪২</td><td class="m91-r">'||f(d.v42)||'</td></tr>
<tr><td>সময়মত দাখিলপত্র না দাখিল করার কারনে অর্থদণ্ড ও জরিমানা</td><td class="m91-c">৪৩</td><td class="m91-r">'||f(d.v43)||'</td></tr>
<tr><td>অন্যান্য অর্থদণ্ড/ জরিমানা/ সুদ</td><td class="m91-c">৪৪</td><td class="m91-r">'||f(d.v44)||'</td></tr>
<tr><td>আবগারী শুল্ক</td><td class="m91-c">৪৫</td><td class="m91-r">'||f(d.v45)||'</td></tr>
</table></div>');

    -- PAGE 3 OF 3
    sys.htp.p('<div class="m91-page">');
    hdr(3);

    -- Part 7 Continuation (Notes 46 - 53)
    sys.htp.p('<table class="m91-tbl">
<tr><td style="width:63%;">উন্নয়ন ও সারচার্জ</td><td class="m91-c" style="width:10%;">৪৬</td><td class="m91-r" style="width:27%;">'||f(d.v46)||'</td></tr>
<tr><td>তথ্য প্রযুক্তি উন্নয়ন সারচার্জ</td><td class="m91-c">৪৭</td><td class="m91-r">'||f(d.v47)||'</td></tr>
<tr><td>স্বাস্থ্য সুরক্ষা সারচার্জ</td><td class="m91-c">৪৮</td><td class="m91-r">'||f(d.v48)||'</td></tr>
<tr><td>পরিবেশ সুরক্ষা সারচার্জ</td><td class="m91-c">৪৯</td><td class="m91-r">'||f(d.v49)||'</td></tr>
<tr><td>ট্রেজারি জমার জন্য নীট প্রদেয় মূল্য সংযোজন কর (৩৫+৪১+৪৩+৪৪)</td><td class="m91-c">৫০</td><td class="m91-r">'||f(d.v50)||'</td></tr>
<tr><td>নীট প্রদেয় সম্পূরক শুল্ক (ট্রেজারী জমার জন্য) (৩৭+৪২)</td><td class="m91-c">৫১</td><td class="m91-r">'||f(d.v51)||'</td></tr>
<tr><td>শেষ করমেয়াদের সমাপনী জের (মূল্য সংযোজন কর)</td><td class="m91-c">৫২</td><td class="m91-r">'||f(d.v24)||'</td></tr>
<tr><td>শেষ করমেয়াদের সমাপনী জের (সম্পূরক শুল্ক)</td><td class="m91-c">৫৩</td><td class="m91-r">'||f(d.v29)||'</td></tr>
</table>');

    -- অংশ-৮ : পুরাতন চলতি হিসাবের সমন্বয় (Notes 54 - 57)
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="4" class="m91-sec-hdr">অংশ-৮ : পুরাতন চলতি হিসাবের সমন্বয়</td></tr>
<tr class="m91-col-hdr"><td style="width:63%;text-align:left;">আইটেম</td><td style="width:7%;">নোট</td><td style="width:23%;">পরিমাণ</td><td style="width:7%;">সাবফর্ম নং</td></tr>
<tr><td>মূসক ১৮.৬ এর জের (মূসক) [বিধি ১১৮(৫)]</td><td class="m91-c">৫৪</td><td class="m91-r">'||f(d.v52,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>মূসক ১৮.৬ এর জের (সম্পূরক শুল্ক ) [বিধি ১১৮(৫)]</td><td class="m91-c">৫৫</td><td class="m91-r">'||f(d.v53,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>নোট ৫৪ হতে হ্রাসকারী সমন্বয় (নোট ৩৪ এর সর্বোচ্চ ১০% )</td><td class="m91-c">৫৬</td><td class="m91-r">'||f(d.v54,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>নোট ৫৫ হতে হ্রাসকারী সমন্বয় (নোট ৩৬ এর সর্বোচ্চ ১০%)</td><td class="m91-c">৫৭</td><td class="m91-r">'||f(d.v55,FALSE)||'</td><td class="m91-c">ছ</td></tr>
</table>');

    -- অংশ-৯ : কর পরিশোধের তফসিল (ট্রেজারী জমা) (Notes 58 - 64)
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="5" class="m91-sec-hdr">অংশ-৯ : কর পরিশোধের তফসিল (ট্রেজারী জমা)</td></tr>
<tr class="m91-col-hdr"><td style="width:35%;">আইটেম</td><td style="width:7%;">নোট</td><td style="width:27%;">অর্থনৈতিক কোড</td><td style="width:24%;">পরিমাণ</td><td style="width:7%;">সাবফর্ম নং</td></tr>
<tr><td>বর্তমান করমেয়াদে পরিশোধিত মোট মূসক</td><td class="m91-c">৫৮</td><td class="m91-c">১/১১৩৩/০০১৫/০৩১১</td><td class="m91-r">'||f(d.v58new,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>বর্তমান করমেয়াদে পরিশোধিত মোট সম্পূরক শুল্ক</td><td class="m91-c">৫৯</td><td class="m91-c">১/১১৩৩/০০২০/০৭১১</td><td class="m91-r">'||f(d.v59new,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>আবগারী শুল্ক</td><td class="m91-c">৬০</td><td class="m91-c">১/১১৩৩/০০২০/০৬০১</td><td class="m91-r">'||f(d.cf_203,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>উন্নয়ন সারচার্জ</td><td class="m91-c">৬১</td><td class="m91-c">১/১১০৩/০০২০/২২২৫</td><td class="m91-r">'||f(d.cf_204,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>তথ্য প্রযুক্তি উন্নয়ন সারচার্জ</td><td class="m91-c">৬২</td><td class="m91-c">১/১১০৩/০০২০/২২১৪</td><td class="m91-r">'||f(d.cf_205,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>স্বাস্থ্য সুরক্ষা সারচার্জ</td><td class="m91-c">৬৩</td><td class="m91-c">১/১১০৩/০০২০/২২১২</td><td class="m91-r">'||f(d.cf_206,FALSE)||'</td><td class="m91-c">ছ</td></tr>
<tr><td>পরিবেশ সুরক্ষা সারচার্জ</td><td class="m91-c">৬৪</td><td class="m91-c">১/১১০৩/০০২০/২২১৩</td><td class="m91-r">'||f(d.cf_207,FALSE)||'</td><td class="m91-c">ছ</td></tr>
</table>');

    -- অংশ-১০ : সমাপনী জের (Notes 65 - 66)
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="3" class="m91-sec-hdr">অংশ-১০ : সমাপনী জের (পরবর্তী কর মেয়াদের প্রারম্ভিক জের )</td></tr>
<tr class="m91-col-hdr"><td style="width:69%;">আইটেম</td><td style="width:7%;">নোট</td><td style="width:24%;">পরিমাণ</td></tr>
<tr><td class="m91-bold">সমাপনী জের (মূল্য সংযোজন কর) [৫৮-(৫০+৬৭)+ রিফান্ডের পরিমান যা অনুমোদন করা হয়নি]</td><td class="m91-c">৬৫</td><td class="m91-r">'||f(d.v62)||'</td></tr>
<tr><td class="m91-bold">সমাপনী জের (সম্পূরক শুল্ক) [৫৯-(৫১+৬৮)+ রিফান্ডের পরিমান যা অনুমোদন করা হয়নি]</td><td class="m91-c">৬৬</td><td class="m91-r">'||f(d.v63)||'</td></tr>
</table>');

    -- অংশ-১১: ফেরত (Notes 67 - 68)
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="4" class="m91-sec-hdr">অংশ-১১: ফেরত</td></tr>
<tr class="m91-col-hdr"><td colspan="2" style="width:62%;text-align:right;padding-right:40px;">আইটেম</td><td style="width:7%;">নোট</td><td style="width:31%;background:#fff !important;font-weight:400;"><span class="m91-chk" style="margin-right:8px;"></span><span style="margin-right:28px;">হ্যাঁ</span><span class="m91-chk" style="margin-right:8px;"></span><span>না</span></td></tr>
<tr><td rowspan="2" style="width:37%;">আমি সমাপনী জেরে উল্লেখিত অর্থ ফেরৎ গ্রহনে ইচ্ছুক।</td><td style="width:25%;text-align:right;">দাবীকৃত ফেরতের পরিমান (ভ্যাট)</td><td class="m91-c">৬৭</td><td class="m91-r">'||f(d.v_67nwe)||'</td></tr>
<tr><td style="text-align:right;">দাবীকৃত ফেরতের পরিমান (সম্পূরক শুল্ক)</td><td class="m91-c">৬৮</td><td class="m91-r">'||f(d.v_68new)||'</td></tr>
</table>');

    -- অংশ-১২: ঘোষণা
    sys.htp.p('<table class="m91-tbl">
<tr><td colspan="3" class="m91-sec-hdr">অংশ-১২: ঘোষণা</td></tr>
<tr><td colspan="3" style="padding:5px 7px;line-height:1.45;">আমি ঘোষণা করিতেছি যে, এই দালিপত্রে প্রদত্ত তথ্য সর্বোতভাবে সম্পূর্ণ সত্য ও নির্ভুল। কোন অসম্পূর্ণ বা অসত্য তথ্যের জন্য মূল্য সংযোজন কর ও সম্পূরক শুল্ক আইন ২০১২ অথবা আপাতত বলবৎ এসংক্রান্ত যেকোন আইনের আওতায় দন্ডনীয় অপরাধে অপরাধী হব।</td></tr>
<tr><td style="width:18%;">নাম</td><td style="width:45%;">: '||e(d.emp_name)||'</td><td rowspan="4" style="width:37%;">&nbsp;</td></tr>
<tr><td>পদবি</td><td>: '||e(d.emp_desig)||'</td></tr>
<tr><td>মোবাইল নম্বর</td><td>: '||e(d.emp_phone)||'</td></tr>
<tr><td>জাতীয় পরিচয়পত্র নম্বর</td><td>: '||e(d.emp_nid)||'</td></tr>
<tr><td>ইমেইল</td><td>: '||e(d.emp_email)||'</td><td class="m91-c">স্বাক্ষর</td></tr>
</table></div></div>');
END;
