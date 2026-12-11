-- ============================================================================
-- Oracle APEX PL/SQL Dynamic Content Report: MUSHAK-9.1 (মূসক-৯.১)
-- VAT Return Form [Rule 47, Sub-rule (1)]
-- Source Queries & Formulas migrated from: MUSHAK_91_U.xml / MUSHAK_91_U.jsp
-- Layout matched to 3-page official Mushak-9.1 design (A4 Portrait)
--
-- HOW TO USE IN ORACLE APEX:
--   1. Compile this procedure in your Oracle APEX schema (SQL Workshop).
--   2. Create a "PL/SQL Dynamic Content" region on your APEX page.
--   3. Paste the following call into the region's PL/SQL Code source:
--
--      prc_mushak_9_1_report(
--          p_company_id => :G_COMPANY_ID,
--          p_date1      => :P_DATE1,
--          p_date2      => :P_DATE2
--      );
--
--   (Using a stored procedure avoids APEX's 32KB region source limit and
--    improves compile/runtime performance.)
-- ============================================================================
CREATE OR REPLACE PROCEDURE prc_mushak_9_1_report (
    p_company_id IN NUMBER,
    p_date1      IN VARCHAR2,
    p_date2      IN VARCHAR2
) IS
    -- ------------------------------------------------------------------------
    -- Parameters
    -- ------------------------------------------------------------------------
    l_company_id     NUMBER := p_company_id;
    l_date1          DATE;
    l_date2          DATE;

    -- ------------------------------------------------------------------------
    -- Part 1 & Part 2: Company & Return Period Info (Q_1, m_month, y_year)
    -- ------------------------------------------------------------------------
    l_company_name   VARCHAR2(500);
    l_address        VARCHAR2(1000);
    l_vat_reg_nos    VARCHAR2(200);
    l_month          VARCHAR2(50);
    l_year           VARCHAR2(10);
    l_submit_date    VARCHAR2(20) := TO_CHAR(SYSDATE, 'DD-MM-RR');

    -- ------------------------------------------------------------------------
    -- Part 3: Supply - Output Tax (Notes 1 - 9)
    -- ------------------------------------------------------------------------
    l_v1             NUMBER; -- Note 1 Value
    l_v2             NUMBER; -- Note 2 Value
    l_v3             NUMBER; -- Note 3 Value
    l_v4             NUMBER; -- Note 4 Value
    l_v4a            NUMBER; -- Note 4 VAT
    l_v4b            NUMBER; -- Note 4 SD
    l_v5             NUMBER; -- Note 5 Value
    l_v5a            NUMBER; -- Note 5 VAT
    l_v5b            NUMBER; -- Note 5 SD
    l_v6new          NUMBER; -- Note 6 Value
    l_v6anew         NUMBER; -- Note 6 VAT
    l_v6bnew         NUMBER; -- Note 6 SD
    l_v7new          NUMBER; -- Note 7 Value
    l_v7anew         NUMBER; -- Note 7 VAT
    l_v7bnew         NUMBER; -- Note 7 SD
    l_v8new          NUMBER; -- Note 8 Value
    l_v8anew         NUMBER; -- Note 8 VAT
    l_v8bnew         NUMBER; -- Note 8 SD
    l_v9new          NUMBER; -- Note 9 Total Value
    l_v9anew         NUMBER; -- Note 9 Total VAT
    l_v9bnew         NUMBER; -- Note 9 Total SD

    -- ------------------------------------------------------------------------
    -- Part 4: Purchase - Input Tax (Notes 10 - 23)
    -- ------------------------------------------------------------------------
    l_v10new         NUMBER; -- Note 10 Value (ZL)
    l_v11new         NUMBER; -- Note 11 Value (ZI)
    l_v12new         NUMBER; -- Note 12 Value (EL)
    l_v13new         NUMBER; -- Note 13 Value (EI)
    l_v14new         NUMBER; -- Note 14 Value (SL)
    l_v14anew        NUMBER; -- Note 14 VAT   (SL)
    l_v15new         NUMBER; -- Note 15 Value (SI)
    l_v15anew        NUMBER; -- Note 15 VAT   (SI)
    l_v16new         NUMBER; -- Note 16 Value (OL)
    l_v16anew        NUMBER; -- Note 16 VAT   (OL)
    l_v17new         NUMBER; -- Note 17 Value (OI)
    l_v17anew        NUMBER; -- Note 17 VAT   (OI)
    l_v18new         NUMBER; -- Internal TR value (included in V23NEW per XML)
    l_v19new         NUMBER; -- Note 18 Value (FR)
    l_v18anew        NUMBER; -- Note 18 VAT   (FR)
    l_v20new         NUMBER; -- Note 19 Value (NR)
    l_v21new         NUMBER; -- Note 20 Value (NM)
    l_v22new         NUMBER; -- Note 21 Value (NL)
    l_v22_ni         NUMBER; -- Note 22 Value (NI)
    l_v23new         NUMBER; -- Note 23 Total Value
    l_v23anew        NUMBER; -- Note 23 Total VAT

    -- ------------------------------------------------------------------------
    -- Part 5: Increasing Adjustments (Notes 24 - 28)
    -- ------------------------------------------------------------------------
    l_v13            NUMBER; -- Note 24 VDS
    l_v14            NUMBER; -- Note 25 Non-banking payment (VAT_PT_ID='25')
    l_v15            NUMBER; -- Note 26 Debit Note
    l_v16            NUMBER; -- Note 27 Other Increasing (VAT_PT_ID='27')
    l_v17            NUMBER; -- Note 28 Total Increasing
    l_remarks_27     VARCHAR2(300);

    -- ------------------------------------------------------------------------
    -- Part 6: Decreasing Adjustments (Notes 29 - 33)
    -- ------------------------------------------------------------------------
    l_v18            NUMBER; -- Note 29 VDS on Supply
    l_v31            NUMBER; -- Note 30 Advance Tax (ATV) at Import
    l_v31_a          NUMBER; -- Note 31 Credit Note Issued
    l_v19            NUMBER; -- Note 32 Other Decreasing (VAT_PT_ID='32')
    l_v22            NUMBER; -- Note 33 Total Decreasing
    l_remarks_33     VARCHAR2(300);

    -- ------------------------------------------------------------------------
    -- Part 7: Net Tax Calculation (Notes 34 - 53)
    -- ------------------------------------------------------------------------
    l_v23            NUMBER; -- Note 34
    l_v36            NUMBER; -- Note 35
    l_v37            NUMBER; -- Note 36
    l_v38            NUMBER; -- Note 37
    l_v25            NUMBER; -- Note 38 SD Debit Note
    l_v26            NUMBER; -- Note 39 SD Credit Note
    l_v27            NUMBER; -- Note 40 SD on Export Raw Material (0)
    l_v28            NUMBER; -- Note 41 Interest on Unpaid VAT (VAT_PT_ID='41')
    l_v42            NUMBER; -- Note 42 Interest on Unpaid SD  (VAT_PT_ID='42')
    l_v43            NUMBER; -- Note 43 Fine/Penalty Late Return (VAT_PT_ID='43')
    l_v44            NUMBER; -- Note 44 Other Fine/Penalty/Int   (VAT_PT_ID='44')
    l_v45            NUMBER; -- Note 45 Excise Duty              (VAT_PT_ID='45')
    l_v46            NUMBER; -- Note 46 Development Surcharge    (VAT_PT_ID='46')
    l_v47            NUMBER; -- Note 47 IT Dev Surcharge         (VAT_PT_ID='47')
    l_v48            NUMBER; -- Note 48 Health Safety Surcharge  (VAT_PT_ID='48')
    l_v49            NUMBER; -- Note 49 Env Safety Surcharge     (VAT_PT_ID='49')
    l_v50            NUMBER; -- Note 50 Net Payable VAT for Treasury
    l_v51            NUMBER; -- Note 51 Net Payable SD for Treasury
    l_v24            NUMBER; -- Note 52 Last Period Closing Bal VAT (VAT_PT_ID='52')
    l_v29            NUMBER; -- Note 53 Last Period Closing Bal SD  (VAT_PT_ID='53')

    -- ------------------------------------------------------------------------
    -- Part 8: Adjustment for Old Account Current Balance (Notes 54 - 57)
    -- ------------------------------------------------------------------------
    l_v52            NUMBER; -- Note 54 Mushak 18.6 Balance VAT (VAT_PT_ID='54')
    l_v53            NUMBER; -- Note 55 Mushak 18.6 Balance SD  (VAT_PT_ID='55')
    l_v54            NUMBER; -- Note 56 Decreasing Adj from 54  (NULL per XML)
    l_v55            NUMBER; -- Note 57 Decreasing Adj from 55  (NULL per XML)

    -- ------------------------------------------------------------------------
    -- Part 9: Accounts Code Wise Payment Schedule (Notes 58 - 64)
    -- ------------------------------------------------------------------------
    l_v58new         NUMBER; -- Note 58 VAT Paid        (VAT_PT_ID='201')
    l_v59new         NUMBER; -- Note 59 SD Paid         (VAT_PT_ID='202')
    l_cf_203         NUMBER; -- Note 60 Excise Duty     (VAT_PT_ID='203')
    l_cf_204         NUMBER; -- Note 61 Dev Surcharge   (VAT_PT_ID='204')
    l_cf_205         NUMBER; -- Note 62 IT Dev Surchg   (VAT_PT_ID='205')
    l_cf_206         NUMBER; -- Note 63 Health Surchg   (VAT_PT_ID='206')
    l_cf_207         NUMBER; -- Note 64 Env Surcharge   (VAT_PT_ID='207')

    -- ------------------------------------------------------------------------
    -- Part 10 & Part 11: Closing Balance & Refund (Notes 65 - 68)
    -- ------------------------------------------------------------------------
    l_v_67nwe        NUMBER := 0; -- Note 67 Refund VAT
    l_v_68new        NUMBER := 0; -- Note 68 Refund SD
    l_v62            NUMBER;      -- Note 65 Closing Balance VAT
    l_v63            NUMBER;      -- Note 66 Closing Balance SD

    -- ------------------------------------------------------------------------
    -- Part 12: Declaration (Employee Info)
    -- ------------------------------------------------------------------------
    l_emp_name       VARCHAR2(200);
    l_emp_desig      VARCHAR2(200);
    l_emp_phone      VARCHAR2(200);
    l_emp_nid        VARCHAR2(200);
    l_emp_email      VARCHAR2(200);

    -- Temp variables for multi-table queries
    l_sv             NUMBER;
    l_sv1            NUMBER;
    l_rbt            NUMBER;

    -- ------------------------------------------------------------------------
    -- Helper: Flexible Date Parser for APEX VARCHAR2 date items
    -- ------------------------------------------------------------------------
    FUNCTION parse_date(p_str IN VARCHAR2) RETURN DATE IS
    BEGIN
        IF p_str IS NULL THEN
            RETURN NULL;
        END IF;
        BEGIN
            RETURN TO_DATE(p_str, 'DD-MON-YYYY');
        EXCEPTION WHEN OTHERS THEN NULL; END;
        BEGIN
            RETURN TO_DATE(p_str, 'DD-MM-YYYY');
        EXCEPTION WHEN OTHERS THEN NULL; END;
        BEGIN
            RETURN TO_DATE(p_str, 'YYYY-MM-DD');
        EXCEPTION WHEN OTHERS THEN NULL; END;
        BEGIN
            RETURN TO_DATE(p_str, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN NULL; END;
        BEGIN
            RETURN TO_DATE(p_str, 'MM/DD/YYYY');
        EXCEPTION WHEN OTHERS THEN NULL; END;
        RETURN TO_DATE(p_str);
    END parse_date;

    -- ------------------------------------------------------------------------
    -- Helper: Number Formatter (blank when NULL, or 0.00 when p_zero_if_null)
    -- ------------------------------------------------------------------------
    FUNCTION fmt(
        p_val          IN NUMBER,
        p_zero_if_null IN BOOLEAN DEFAULT FALSE,
        p_with_comma   IN BOOLEAN DEFAULT TRUE,
        p_decimals     IN BOOLEAN DEFAULT TRUE
    ) RETURN VARCHAR2 IS
        l_num NUMBER := CASE WHEN p_zero_if_null THEN NVL(p_val, 0) ELSE p_val END;
    BEGIN
        IF l_num IS NULL THEN
            RETURN '&nbsp;';
        END IF;
        IF p_with_comma AND p_decimals THEN
            RETURN TRIM(TO_CHAR(l_num, 'FM999,999,999,990.00'));
        ELSIF NOT p_with_comma AND p_decimals THEN
            RETURN TRIM(TO_CHAR(l_num, 'FM999999999990.00'));
        ELSE
            RETURN TRIM(TO_CHAR(l_num, 'FM999,999,999,990'));
        END IF;
    END fmt;

    -- ------------------------------------------------------------------------
    -- Helper: Render Official Page Header (Repeated on Pages 1, 2, and 3)
    -- Note: Replace the inline SVG with <img src="#APP_FILES#bd_govt_logo.png">
    --       if you have uploaded the official emblem in APEX Static Files.
    -- ------------------------------------------------------------------------
    PROCEDURE render_header(p_page_no IN PLS_INTEGER, p_total_pages IN PLS_INTEGER) IS
    BEGIN
        sys.htp.p('
        <div class="m91-header">
            <div class="m91-logo-box">
                <svg viewBox="0 0 120 120" width="76" height="76" xmlns="http://www.w3.org/2000/svg" aria-label="Government of Bangladesh">
                    <circle cx="60" cy="60" r="56" fill="#006a4e" stroke="#222" stroke-width="1.5"/>
                    <circle cx="60" cy="60" r="41" fill="#f42a41" stroke="#fff" stroke-width="2"/>
                    <circle cx="60" cy="60" r="53" fill="none" stroke="#fff" stroke-width="1" stroke-dasharray="2,2"/>
                    <path d="M60 27 L67 45 L85 45 L70 55 L76 73 L60 62 L44 73 L50 55 L35 45 L53 45 Z" fill="#f9d616" opacity="0.9"/>
                    <text x="60" y="16" text-anchor="middle" fill="#ffffff" font-size="7.5" font-weight="bold">গণপ্রজাতন্ত্রী বাংলাদেশ</text>
                    <text x="60" y="110" text-anchor="middle" fill="#ffffff" font-size="8.5" font-weight="bold">সরকার</text>
                </svg>
            </div>
            <div class="m91-title-box">
                <div class="m91-govt">গণপ্রজাতন্ত্রী বাংলাদেশ সরকার,</div>
                <div class="m91-nbr">জাতীয় রাজস্ব বোর্ড, ঢাকা।</div>
                <div class="m91-form-title">মূল্য সংযোজন কর দাখিলপত্র</div>
                <div class="m91-rule">[বিধি ৪৭ এর উপ-বিধি (১) দ্রষ্টব্য]</div>
            </div>
            <div class="m91-meta-box">
                <div class="m91-page-no">Page ' || p_page_no || ' of ' || p_total_pages || '</div>
                <div class="m91-pill">মূসক-৯.১</div>
            </div>
        </div>');
    END render_header;

BEGIN
    -- ========================================================================
    -- 1. INITIALIZE PARAMETERS
    -- ========================================================================
    l_date1 := parse_date(p_date1);
    l_date2 := parse_date(p_date2);
    l_month := TRIM(TO_CHAR(l_date1, 'Month'));
    l_year  := TO_CHAR(l_date1, 'YYYY');

    -- ========================================================================
    -- 2. PART 1: COMPANY INFO (Q_1)
    -- ========================================================================
    BEGIN
        SELECT company_name, address, vat_reg_nos
          INTO l_company_name, l_address, l_vat_reg_nos
          FROM company
         WHERE com_id = l_company_id
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN NULL;
    END;

    -- ========================================================================
    -- 3. PART 3: SUPPLY - OUTPUT TAX (Notes 1 - 9)
    -- ========================================================================
    -- Note 1 (V1)
    SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0))
      INTO l_v1
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND b.vat_type   = 1
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    -- Note 2 (V2)
    SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0))
      INTO l_v2
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND a.company_id = l_company_id
       AND b.vat_type   = 2
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    -- Note 3 (V3)
    SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0))
      INTO l_v3
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND a.company_id = l_company_id
       AND b.inv_type   = 'X'
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    -- Note 4 (V4, V4A, V4B)
    SELECT SUM(b.tot_amount)
      INTO l_v4
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND b.inv_type   = 'N'
       AND a.company_id = l_company_id
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.tot_vat_price, 0))
      INTO l_v4a
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND a.company_id = l_company_id
       AND b.inv_type   = 'N'
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.sd, 0))
      INTO l_v4b
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND a.company_id = l_company_id
       AND a.inv_type   = 'N'
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    -- Note 5 (V5, V5A, V5B)
    SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0))
      INTO l_v5
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND a.company_id = l_company_id
       AND b.inv_type   = 'H'
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.tot_vat_price, 0))
      INTO l_v5a
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND a.company_id = l_company_id
       AND a.inv_type   = 'H'
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.sd, 0))
      INTO l_v5b
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND a.inv_type   = 'H'
       AND a.company_id = l_company_id
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    -- Note 6 (V6NEW, V6ANEW, V6BNEW)
    SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0)),
           SUM(NVL(b.tot_vat_price, 0)),
           SUM(NVL(b.sd, 0))
      INTO l_v6new, l_v6anew, l_v6bnew
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND b.vat_type   = 6
       AND a.company_id = l_company_id
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    -- Note 7 (V7NEW, V7ANEW, V7BNEW)
    SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0)),
           SUM(NVL(b.tot_vat_price, 0))
      INTO l_v7new, l_v7anew
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND b.inv_type   = 'O'
       AND a.company_id = l_company_id
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.sd, 0))
      INTO l_v7bnew
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND b.vat_type   = 7
       AND a.company_id = l_company_id
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    -- Note 8 (V8NEW, V8ANEW, V8BNEW)
    SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0)),
           SUM(NVL(b.tot_vat_price, 0)),
           SUM(NVL(b.sd, 0))
      INTO l_v8new, l_v8anew, l_v8bnew
      FROM invoice_m a, invoice_d b, product_info c
     WHERE a.inv_no     = b.inv_no
       AND b.product_id = c.product_id
       AND b.vat_type   = 8
       AND a.company_id = l_company_id
       AND a.status     = 'P'
       AND a.inv_date BETWEEN l_date1 AND l_date2;

    -- Note 9 Totals (V9NEW, V9ANEW, V9BNEW)
    l_v9new  := NVL(l_v1, 0) + NVL(l_v2, 0) + NVL(l_v3, 0) + NVL(l_v4, 0)
              + NVL(l_v5, 0) + NVL(l_v6new, 0) + NVL(l_v7new, 0) + NVL(l_v8new, 0);
    l_v9anew := NVL(l_v4a, 0) + NVL(l_v5a, 0) + NVL(l_v6anew, 0)
              + NVL(l_v7anew, 0) + NVL(l_v8anew, 0);
    l_v9bnew := NVL(l_v4b, 0) + NVL(l_v5b, 0) + NVL(l_v6bnew, 0)
              + NVL(l_v7bnew, 0) + NVL(l_v8bnew, 0);

    -- ========================================================================
    -- 4. PART 4: PURCHASE - INPUT TAX (Notes 10 - 23)
    -- ========================================================================
    -- Note 10 (V10NEW - ZL)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND b.rec_type     = 'ZL'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'ZL'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v10new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 11 (V11NEW - ZI)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND b.rec_type     = 'ZI'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'ZI'
       AND a.company_id   = l_company_id
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v11new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 12 (V12NEW / CF_1Formula - EL)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'EL'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'EL'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v12new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 13 (V13NEW - EI)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'EI'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'EI'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v13new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 14 Value (V14NEW - SL)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'SL'
       AND a.company_id      = l_company_id
       AND a.status          = 'P'
       AND NVL(rebate_flag,0)= 0
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'SL'
       AND a.company_id      = l_company_id
       AND a.status          = 'P'
       AND NVL(rebate_flag,0)= 0
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(rb.amount) INTO l_rbt
      FROM rebate_app rb
     WHERE rb.company_id = l_company_id
       AND rb.rec_type   = 'SL'
       AND rebate_date BETWEEN l_date1 AND l_date2;
    l_v14new := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

    -- Note 14 VAT (V14ANEW - SL/SS)
    SELECT SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'SL'
       AND a.company_id      = l_company_id
       AND NVL(rebate_flag,0)= 0
       AND a.status          = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.vat, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type       IN ('SL', 'SS')
       AND a.company_id      = l_company_id
       AND NVL(rebate_flag,0)= 0
       AND a.status          = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(rb.vat) INTO l_rbt
      FROM rebate_app rb
     WHERE rb.company_id = l_company_id
       AND rb.rec_type   = 'SL'
       AND rebate_date BETWEEN l_date1 AND l_date2;
    l_v14anew := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

    -- Note 15 Value (V15NEW - SI)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'SI'
       AND a.company_id      = l_company_id
       AND a.status          = 'P'
       AND NVL(rebate_flag,0)= 0
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'SI'
       AND a.company_id      = l_company_id
       AND a.status          = 'P'
       AND NVL(rebate_flag,0)= 0
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(rb.amount) INTO l_rbt
      FROM rebate_app rb
     WHERE rb.company_id = l_company_id
       AND rb.rec_type   = 'SI'
       AND rebate_date BETWEEN l_date1 AND l_date2;
    l_v15new := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

    -- Note 15 VAT (V15ANEW - SI)
    SELECT SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'SI'
       AND a.company_id      = l_company_id
       AND NVL(rebate_flag,0)= 0
       AND a.status          = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.vat, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type       IN ('SI')
       AND a.company_id      = l_company_id
       AND NVL(rebate_flag,0)= 0
       AND a.status          = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(rb.vat) INTO l_rbt
      FROM rebate_app rb
     WHERE rb.company_id = l_company_id
       AND rb.rec_type   = 'SI'
       AND rebate_date BETWEEN l_date1 AND l_date2;
    l_v15anew := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

    -- Note 16 Value (V16NEW - OL)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'OL'
       AND a.company_id      = l_company_id
       AND a.status          = 'P'
       AND NVL(rebate_flag,0)= 0
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'OL'
       AND a.company_id      = l_company_id
       AND a.status          = 'P'
       AND NVL(rebate_flag,0)= 0
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(rb.amount) INTO l_rbt
      FROM rebate_app rb
     WHERE rb.company_id = l_company_id
       AND rb.rec_type   = 'OL'
       AND rebate_date BETWEEN l_date1 AND l_date2;
    l_v16new := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

    -- Note 16 VAT (V16ANEW - OL)
    SELECT SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'OL'
       AND a.company_id      = l_company_id
       AND NVL(rebate_flag,0)= 0
       AND a.status          = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.vat, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type       IN ('OL')
       AND a.company_id      = l_company_id
       AND NVL(rebate_flag,0)= 0
       AND a.status          = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(rb.vat) INTO l_rbt
      FROM rebate_app rb
     WHERE rb.company_id = l_company_id
       AND rb.rec_type   = 'OL'
       AND rebate_date BETWEEN l_date1 AND l_date2;
    l_v16anew := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

    -- Note 17 Value (V17NEW - OI)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'OI'
       AND a.company_id      = l_company_id
       AND a.status          = 'P'
       AND NVL(rebate_flag,0)= 0
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'OI'
       AND a.company_id      = l_company_id
       AND a.status          = 'P'
       AND NVL(rebate_flag,0)= 0
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(rb.amount) INTO l_rbt
      FROM rebate_app rb
     WHERE rb.company_id = l_company_id
       AND rb.rec_type   = 'OI'
       AND rebate_date BETWEEN l_date1 AND l_date2;
    l_v17new := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

    -- Note 17 VAT (V17ANEW - OI)
    SELECT SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type        = 'OI'
       AND a.company_id      = l_company_id
       AND NVL(rebate_flag,0)= 0
       AND a.status          = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.vat, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id    = b.rec_batch_id
       AND b.product_id      = c.product_id
       AND a.rec_type       IN ('OI')
       AND a.company_id      = l_company_id
       AND NVL(rebate_flag,0)= 0
       AND a.status          = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(rb.vat) INTO l_rbt
      FROM rebate_app rb
     WHERE rb.company_id = l_company_id
       AND rb.rec_type   = 'OI'
       AND rebate_date BETWEEN l_date1 AND l_date2;
    l_v17anew := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

    -- Internal V18NEW (TR - included in V23NEW total per XML)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'TR'
       AND a.company_id   = l_company_id
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'TR'
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v18new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 18 Value (V19NEW - FR) & VAT (V18ANEW - FR)
    SELECT SUM(NVL(b.value, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND b.rec_type     = 'FR'
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'FR'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v19new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    SELECT SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND b.rec_type     = 'FR'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.vat, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type    IN ('FR')
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;
    l_v18anew := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 19 Value (V20NEW - NR)
    SELECT SUM(NVL(b.value, 0)) + SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND b.rec_type     = 'NR'
       AND a.company_id   = l_company_id
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'NR'
       AND a.company_id   = l_company_id
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v20new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 20 Value (V21NEW - NM)
    SELECT SUM(NVL(b.value, 0)) + SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'NM'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'NM'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;
    l_v21new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 21 Value (V22NEW - NL)
    SELECT SUM(NVL(b.value, 0)) + SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'NL'
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'NL'
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;
    l_v22new := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 22 Value (V22_NI - NI)
    SELECT SUM(NVL(b.value, 0)) + SUM(NVL(b.vat, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.company_id   = l_company_id
       AND b.rec_type     = 'NI'
       AND a.status       = 'P'
       AND a.rebate_month BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND a.company_id   = l_company_id
       AND b.product_id   = c.product_id
       AND a.rec_type     = 'NI'
       AND a.status       = 'P'
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v22_ni := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 23 Totals (V23NEW, V23ANEW)
    l_v23new  := NVL(l_v10new, 0) + NVL(l_v11new, 0) + NVL(l_v12new, 0)
               + NVL(l_v13new, 0) + NVL(l_v14new, 0) + NVL(l_v15new, 0)
               + NVL(l_v16new, 0) + NVL(l_v17new, 0) + NVL(l_v18new, 0)
               + NVL(l_v19new, 0) + NVL(l_v20new, 0) + NVL(l_v21new, 0)
               + NVL(l_v22new, 0);
    l_v23anew := NVL(l_v14anew, 0) + NVL(l_v15anew, 0) + NVL(l_v16anew, 0)
               + NVL(l_v17anew, 0) + NVL(l_v18anew, 0);

    -- ========================================================================
    -- 5. PART 5: INCREASING ADJUSTMENTS (Notes 24 - 28)
    -- ========================================================================
    -- Note 24 (V13)
    SELECT SUM(dd.vat) INTO l_v13
      FROM vds_app dd
     WHERE dd.vds_date BETWEEN l_date1 AND l_date2
       AND company_id = l_company_id;

    -- Note 25 (V14)
    SELECT SUM(NVL(b.amount, 0)) INTO l_v14
      FROM vat_payment_m a, vat_payment_d b
     WHERE a.vp_no     = b.vp_no
       AND b.vat_pt_id = '25'
       AND a.vp_date BETWEEN l_date1 AND l_date2;

    -- Note 26 (V15)
    SELECT SUM(vat2) INTO l_v15
      FROM (
            SELECT SUM(NVL(b.vat2, 0)) vat2
              FROM goods_distribution_m_p a, goods_distribution_d_p b
             WHERE a.distribution_no = b.distribution_no
               AND a.company_id      = l_company_id
               AND status            = 'P'
               AND a.delivery_date BETWEEN l_date1 AND l_date2
            UNION ALL
            SELECT SUM(NVL(b.vat2, 0)) vat2
              FROM goods_distribution_m_fg a, goods_distribution_d_fg b
             WHERE a.distribution_no = b.distribution_no
               AND a.company_id      = l_company_id
               AND status            = 'P'
               AND a.delivery_date BETWEEN l_date1 AND l_date2
           );

    -- Note 27 (V16 & REMARKS_27)
    SELECT SUM(NVL(b.amount, 0)) INTO l_v16
      FROM vat_payment_m a, vat_payment_d b
     WHERE a.vp_no      = b.vp_no
       AND b.vat_pt_id  = '27'
       AND a.company_id = l_company_id
       AND a.vp_date BETWEEN l_date1 AND l_date2;

    BEGIN
        SELECT remarks INTO l_remarks_27
          FROM vat_payment_m a, vat_payment_d b
         WHERE a.vp_no      = b.vp_no
           AND a.company_id = l_company_id
           AND b.vat_pt_id  = '27'
           AND a.vp_date BETWEEN l_date1 AND l_date2
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN l_remarks_27 := NULL;
    END;

    -- Note 28 Total (V17)
    l_v17 := NVL(l_v13, 0) + NVL(l_v14, 0) + NVL(l_v15, 0) + NVL(l_v16, 0);

    -- ========================================================================
    -- 6. PART 6: DECREASING ADJUSTMENTS (Notes 29 - 33)
    -- ========================================================================
    -- Note 29 (V18)
    SELECT SUM(tax_certificate_d.vat) INTO l_v18
      FROM tax_certificate_m, tax_certificate_d
     WHERE tax_certificate_m.tcm_id     = tax_certificate_d.tcm_id
       AND tax_certificate_m.company_id = l_company_id
       AND tax_certificate_m.tcm_date BETWEEN l_date1 AND l_date2;

    -- Note 30 (v31 - Advance Tax at Import)
    SELECT SUM(NVL(b.atv, 0)) INTO l_sv
      FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.company_id   = l_company_id
       AND a.status       = 'P'
       AND a.rec_type    IN ('SI', 'OI', 'NI', 'MANUFACTURED')
       AND a.rec_date BETWEEN l_date1 AND l_date2;

    SELECT SUM(NVL(b.atv, 0)) INTO l_sv1
      FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
     WHERE a.rec_batch_id = b.rec_batch_id
       AND b.product_id   = c.product_id
       AND a.status       = 'P'
       AND a.company_id   = l_company_id
       AND a.rec_type    IN ('SI', 'OI', 'NI', 'MANUFACTURED')
       AND a.rec_date BETWEEN l_date1 AND l_date2;
    l_v31 := NVL(l_sv, 0) + NVL(l_sv1, 0);

    -- Note 31 (V31_A - Credit Note)
    SELECT SUM(NVL(b.vat1, 0)) INTO l_v31_a
      FROM return_m a, return_d b
     WHERE a.rtn_id     = b.rtn_id
       AND a.status     = 'P'
       AND a.company_id = l_company_id
       AND a.return_date BETWEEN l_date1 AND l_date2;

    -- Note 32 (V19 & REMARKS_33)
    SELECT SUM(NVL(b.amount, 0)) INTO l_v19
      FROM vat_payment_m a, vat_payment_d b
     WHERE a.vp_no     = b.vp_no
       AND b.vat_pt_id = '32'
       AND a.vp_date BETWEEN l_date1 AND l_date2;

    BEGIN
        SELECT remarks INTO l_remarks_33
          FROM vat_payment_m a, vat_payment_d b
         WHERE a.vp_no      = b.vp_no
           AND a.company_id = l_company_id
           AND b.vat_pt_id  = '33'
           AND a.vp_date BETWEEN l_date1 AND l_date2
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN l_remarks_33 := NULL;
    END;

    -- Note 33 Total (V22)
    l_v22 := NVL(l_v18, 0) + NVL(l_v31, 0) + NVL(l_v31_a, 0) + NVL(l_v19, 0);

    -- ========================================================================
    -- 7. PART 7 & PART 8: NET TAX CALCULATION & OLD ACCOUNT CURRENT BALANCE
    -- ========================================================================
    -- Note 38 (V25)
    SELECT SUM(NVL(b.sd, 0)) INTO l_v25
      FROM goods_distribution_m a, goods_distribution_d b
     WHERE a.distribution_no = b.distribution_no
       AND a.company_id      = l_company_id
       AND a.delivery_date BETWEEN l_date1 AND l_date2;

    -- Note 39 (V26)
    SELECT SUM(NVL(b.vat, 0)) INTO l_v26
      FROM return_m a, return_d b
     WHERE a.rtn_id     = b.rtn_id
       AND a.company_id = l_company_id
       AND a.return_date BETWEEN l_date1 AND l_date2;

    -- Note 40 (V27)
    l_v27 := 0;

    -- Notes 41 - 49 (VAT_PT_ID = '41'..'49')
    SELECT SUM(CASE WHEN b.vat_pt_id = '41' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '42' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '43' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '44' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '45' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '46' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '47' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '48' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '49' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '53' THEN NVL(b.amount, 0) END)
      INTO l_v28, l_v42, l_v43, l_v44, l_v45, l_v46, l_v47, l_v48, l_v49, l_v29
      FROM vat_payment_m a, vat_payment_d b
     WHERE a.vp_no      = b.vp_no
       AND a.company_id = l_company_id
       AND b.vat_pt_id IN ('41','42','43','44','45','46','47','48','49','53')
       AND a.vp_date BETWEEN l_date1 AND l_date2;

    -- Note 52 (V24), Note 54 (V52), Note 55 (V53)
    SELECT SUM(CASE WHEN d.vat_pt_id = '52' THEN d.amount END),
           SUM(CASE WHEN d.vat_pt_id = '54' THEN d.amount END),
           SUM(CASE WHEN d.vat_pt_id = '55' THEN d.amount END)
      INTO l_v24, l_v52, l_v53
      FROM vat_payment_m m, vat_payment_d d, vat_payment_issue i
     WHERE m.vp_no       = d.vp_no
       AND i.vat_pt_id   = d.vat_pt_id
       AND d.vat_pt_id  IN ('52', '54', '55')
       AND m.vp_date BETWEEN l_date1 AND l_date2;

    -- Note 56 (V54) & Note 57 (V55) - NULL per XML
    l_v54 := NULL;
    l_v55 := NULL;

    -- Derived Net Tax Formulas (Notes 34, 35, 36, 37, 50, 51)
    l_v23 := NVL(l_v9anew, 0) - NVL(l_v23anew, 0) + NVL(l_v17, 0) - NVL(l_v22, 0);
    l_v36 := NVL(l_v23, 0) - (NVL(l_v24, 0) + NVL(l_v54, 0));
    l_v37 := NVL(l_v9bnew, 0) + NVL(l_v25, 0) - NVL(l_v26, 0) - NVL(l_v27, 0);
    l_v38 := NVL(l_v37, 0) - NVL(l_v29, 0);
    l_v50 := NVL(l_v36, 0) + NVL(l_v28, 0) + NVL(l_v43, 0) + NVL(l_v44, 0);
    l_v51 := NVL(l_v38, 0) + NVL(l_v29, 0);

    -- ========================================================================
    -- 8. PART 9: TREASURY DEPOSIT SCHEDULE (Notes 58 - 64)
    -- ========================================================================
    -- Note 58 (V58NEW - VAT_PT_ID='201', STATUS='P')
    SELECT SUM(d.amount) INTO l_v58new
      FROM vat_payment_m m, vat_payment_d d, vat_payment_issue i
     WHERE m.id         = d.vp_id
       AND m.company_id = l_company_id
       AND i.vat_pt_id  = d.vat_pt_id
       AND status       = 'P'
       AND m.vp_date BETWEEN l_date1 AND l_date2
       AND d.vat_pt_id  = '201';

    -- Note 59 (V59NEW - VAT_PT_ID='202')
    SELECT SUM(d.amount) INTO l_v59new
      FROM vat_payment_m m, vat_payment_d d, vat_payment_issue i
     WHERE m.id         = d.vp_id
       AND m.company_id = l_company_id
       AND i.vat_pt_id  = d.vat_pt_id
       AND m.vp_date BETWEEN l_date1 AND l_date2
       AND d.vat_pt_id  = '202';

    -- Note 60 (CF_203 - VAT_PT_ID='203', joined on m.id = d.vp_id)
    SELECT SUM(NVL(b.amount, 0)) INTO l_cf_203
      FROM vat_payment_m a, vat_payment_d b
     WHERE a.id         = b.vp_id
       AND a.company_id = l_company_id
       AND b.vat_pt_id  = '203'
       AND a.vp_date BETWEEN l_date1 AND l_date2;

    -- Notes 61 - 64 (CF_204..CF_207, joined on a.vp_no = b.vp_no)
    SELECT SUM(CASE WHEN b.vat_pt_id = '204' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '205' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '206' THEN NVL(b.amount, 0) END),
           SUM(CASE WHEN b.vat_pt_id = '207' THEN NVL(b.amount, 0) END)
      INTO l_cf_204, l_cf_205, l_cf_206, l_cf_207
      FROM vat_payment_m a, vat_payment_d b
     WHERE a.vp_no      = b.vp_no
       AND a.company_id = l_company_id
       AND b.vat_pt_id IN ('204', '205', '206', '207')
       AND a.vp_date BETWEEN l_date1 AND l_date2;

    -- ========================================================================
    -- 9. PART 10 & PART 11: CLOSING BALANCE & REFUND (Notes 65 - 68)
    -- ========================================================================
    l_v_67nwe := 0;
    l_v_68new := 0;
    l_v62     := NVL(l_v58new, 0) - (NVL(l_v50, 0) + NVL(l_v_67nwe, 0));
    l_v63     := NVL(l_v59new, 0) - (NVL(l_v51, 0) + NVL(l_v_68new, 0));

    -- ========================================================================
    -- 10. PART 12: DECLARATION (EMP_INFO)
    -- ========================================================================
    BEGIN
        SELECT emp_name, emp_desig, phone_no, nid_no, email_no
          INTO l_emp_name, l_emp_desig, l_emp_phone, l_emp_nid, l_emp_email
          FROM emp_info
         WHERE ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN NULL;
    END;

    -- ========================================================================
    -- 11. RENDER CSS & REPORT HTML (3 A4 PAGES MATCHING OFFICIAL DESIGN)
    -- ========================================================================
    sys.htp.p('
    <style>
        @import url("https://fonts.googleapis.com/css2?family=Noto+Sans+Bengali:wght@400;600;700&display=swap");

        .m91-toolbar {
            width: 210mm;
            margin: 0 auto 10px auto;
            text-align: right;
        }
        .m91-btn-print {
            background: #006a4e;
            color: #fff;
            border: none;
            padding: 8px 18px;
            font-size: 13px;
            font-weight: 600;
            border-radius: 4px;
            cursor: pointer;
        }
        .m91-btn-print:hover { background: #00523c; }

        .m91-wrapper {
            font-family: "SolaimanLipi", "Kalpurush", "Noto Sans Bengali", "Nikosh", Arial, sans-serif;
            color: #000;
            font-size: 12px;
            line-height: 1.35;
        }

        .m91-page {
            width: 210mm;
            min-height: 292mm;
            margin: 0 auto 18px auto;
            padding: 8mm 10mm 10mm 10mm;
            background: #fff;
            box-sizing: border-box;
            box-shadow: 0 2px 10px rgba(0,0,0,0.14);
            border: 1px solid #d9d9d9;
            page-break-after: always;
            break-after: page;
        }
        .m91-page:last-child {
            page-break-after: auto;
            break-after: auto;
        }

        /* Header */
        .m91-header {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 8px;
        }
        .m91-logo-box {
            width: 90px;
            text-align: left;
            padding-top: 2px;
        }
        .m91-title-box {
            flex: 1;
            text-align: center;
        }
        .m91-govt { font-size: 17px; font-weight: 600; }
        .m91-nbr  { font-size: 13px; margin-bottom: 5px; }
        .m91-form-title { font-size: 15px; font-weight: 700; }
        .m91-rule { font-size: 11px; }

        .m91-meta-box {
            width: 115px;
            text-align: right;
        }
        .m91-page-no {
            font-size: 11px;
            margin-bottom: 6px;
            font-family: Arial, sans-serif;
        }
        .m91-pill {
            display: inline-block;
            background: #e6e6e6;
            border: 1px solid #555;
            border-radius: 12px;
            padding: 4px 16px;
            font-size: 15px;
            font-weight: 700;
            text-align: center;
        }

        /* Tables */
        .m91-tbl {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 6px;
            table-layout: fixed;
        }
        .m91-tbl th,
        .m91-tbl td {
            border: 1px solid #555;
            padding: 3px 6px;
            vertical-align: middle;
            word-wrap: break-word;
        }
        .m91-sec-hdr {
            background: #66ffff !important;
            text-align: center;
            font-weight: 700;
            font-size: 13.5px;
            padding: 4px 6px !important;
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
        }
        .m91-col-hdr {
            background: #e2e2e2 !important;
            text-align: center;
            font-weight: 700;
            font-size: 12px;
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
        }
        .m91-tot-row td {
            background: #e2e2e2 !important;
            font-weight: 700;
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
        }
        .m91-c { text-align: center; }
        .m91-r { text-align: right; font-family: Arial, sans-serif; font-size: 12px; }
        .m91-l { text-align: left; }
        .m91-bold { font-weight: 700; }
        .m91-colon { text-align: center; font-weight: 700; width: 34px; }

        /* Checkboxes */
        .m91-chk {
            display: inline-block;
            width: 44px;
            height: 13px;
            border: 1px solid #555;
            vertical-align: middle;
            text-align: center;
            line-height: 12px;
            background: #fff;
        }
        .m91-chk-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 2px 0;
        }

        /* Part 4 instruction box */
        .m91-inst-box {
            border-left: 1px solid #555;
            border-right: 1px solid #555;
            border-bottom: 1px solid #555;
            padding: 5px 7px;
            font-size: 11.5px;
            font-weight: 700;
            line-height: 1.45;
            margin-bottom: 6px;
        }

        .m91-remarks {
            font-size: 11px;
            color: #222;
            padding-left: 4px;
        }

        @media print {
            @page { size: A4 portrait; margin: 5mm; }
            body * { visibility: hidden; }
            .m91-wrapper, .m91-wrapper * { visibility: visible; }
            .m91-wrapper { position: absolute; left: 0; top: 0; width: 100%; }
            .m91-toolbar { display: none !important; }
            .m91-page {
                width: 100%;
                min-height: auto;
                margin: 0;
                padding: 4mm 6mm;
                box-shadow: none;
                border: none;
            }
        }
    </style>');

    -- Print Button
    sys.htp.p('
    <div class="m91-toolbar">
        <button type="button" class="m91-btn-print" onclick="window.print();">Print / Save PDF (মূসক-৯.১)</button>
    </div>');

    sys.htp.p('<div class="m91-wrapper">');

    -- ========================================================================
    -- PAGE 1 OF 3 (Part 1, Part 2, Part 3, Part 4 Notes 10-18)
    -- ========================================================================
    sys.htp.p('<div class="m91-page">');
    render_header(1, 3);

    -- অংশ-১ঃ করদাতার তথ্য
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="3" class="m91-sec-hdr">অংশ-১ঃ করদাতার তথ্য</td></tr>
        <tr>
            <td style="width:38%;">(১) ব্যবসায় সনাক্তকরণ সংখ্যা (ই-বিন)</td>
            <td class="m91-colon">ঃ</td>
            <td>' || apex_escape.html(l_vat_reg_nos) || '</td>
        </tr>
        <tr>
            <td>(২) করদাতার নাম</td>
            <td class="m91-colon">ঃ</td>
            <td class="m91-bold">' || apex_escape.html(l_company_name) || '</td>
        </tr>
        <tr>
            <td>(৩) করদাতার ঠিকানা</td>
            <td class="m91-colon">ঃ</td>
            <td>' || apex_escape.html(l_address) || '</td>
        </tr>
        <tr>
            <td>(৪) ব্যবসার প্রকৃতি</td>
            <td class="m91-colon">ঃ</td>
            <td>Private Limited</td>
        </tr>
        <tr>
            <td>(৫) অর্থনৈতিক কার্যক্রম এর প্রকৃতি</td>
            <td class="m91-colon">ঃ</td>
            <td>Manufacturing, Retail/Wholesale Trading, Imports &amp; Export</td>
        </tr>
    </table>');

    -- অংশ-২ঃ দাখিলপত্র জমার তথ্য
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="3" class="m91-sec-hdr">অংশ-২ঃ দাখিলপত্র জমার তথ্য</td></tr>
        <tr>
            <td style="width:38%;">(১) কর মেয়াদ</td>
            <td class="m91-colon">ঃ</td>
            <td>
                <span style="display:inline-block;width:55px;">মাস</span>
                <span class="m91-bold" style="display:inline-block;width:110px;">' || apex_escape.html(l_month) || '</span>
                <span style="display:inline-block;width:25px;text-align:center;">/</span>
                <span style="display:inline-block;width:45px;">বছর</span>
                <span class="m91-bold">' || apex_escape.html(l_year) || '</span>
            </td>
        </tr>
        <tr>
            <td style="vertical-align:top;">(২) দাখিলপত্রের প্রকার<br>[অনুগ্রহ করিয়া প্রযোজ্যটিতে টিক দিন]</td>
            <td class="m91-colon" style="vertical-align:top;">ঃ</td>
            <td>
                <div class="m91-chk-row"><span>(ক) মূল দাখিলপত্র (ধারা ৬৪)</span><span class="m91-chk"></span></div>
                <div class="m91-chk-row"><span>(খ) দেরিতে প্রদত্ত দাখিলপত্র (ধারা-৬৫)</span><span class="m91-chk"></span></div>
                <div class="m91-chk-row"><span>(গ) সংশোধিত দাখিলপত্র (ধারা ৬৬)</span><span class="m91-chk"></span></div>
                <div class="m91-chk-row"><span>(ঘ) পূর্ণ অতিরিক্ত বা বিকল্প দাখিলপত্র (ধারা ৬৭)</span><span class="m91-chk"></span></div>
            </td>
        </tr>
        <tr>
            <td>(৩) বিগত করমেয়াদে কোন কার্যক্রম</td>
            <td class="m91-colon">ঃ</td>
            <td>
                <div style="text-align:center;margin-bottom:2px;">
                    <span class="m91-chk" style="margin-right:8px;">&#10003;</span>
                    <span style="margin-right:90px;">হ্যাঁ</span>
                    <span class="m91-chk" style="margin-right:8px;"></span>
                    <span>না</span>
                </div>
                <div style="text-align:center;font-size:11.5px;">[যদি না হয় তাহা হইলে অংশ-১,২ এবং ১২ পূরণ করুন]</div>
            </td>
        </tr>
        <tr>
            <td>(৪) পেশের তারিখ</td>
            <td class="m91-colon">ঃ</td>
            <td class="m91-bold" style="padding-left:45px;">' || l_submit_date || '</td>
        </tr>
    </table>');

    -- অংশ-৩ঃ সরবরাহ প্রদান-প্রদেয় কর
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="7" class="m91-sec-hdr">অংশ-৩ঃ সরবরাহ প্রদান-প্রদেয় কর</td></tr>
        <tr class="m91-col-hdr">
            <td colspan="2" style="width:39%;">সরবরাহের প্রকৃতি</td>
            <td style="width:7%;">নোট</td>
            <td style="width:17%;">মূল্য (ক)</td>
            <td style="width:14%;">এসডি (খ)</td>
            <td style="width:16%;">মূসক (গ)</td>
            <td style="width:7%;">সাবফর্ম</td>
        </tr>
        <tr>
            <td rowspan="2" style="width:19%;">শূন্যহার বিশিষ্ট<br>পণ্য/সেবা</td>
            <td style="width:20%;">সরাসরি রপ্তানি</td>
            <td class="m91-c">১</td>
            <td class="m91-r">' || fmt(l_v1, FALSE, TRUE, FALSE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td>প্রচ্ছন্ন রপ্তানি</td>
            <td class="m91-c">২</td>
            <td class="m91-r">' || fmt(l_v2, FALSE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td colspan="2">অব্যহতিপ্রাপ্ত পণ্য/সেবা</td>
            <td class="m91-c">৩</td>
            <td class="m91-r">' || fmt(l_v3, FALSE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td colspan="2">আদর্শ হারের পণ্য/সেবা</td>
            <td class="m91-c">৪</td>
            <td class="m91-r">' || fmt(l_v4, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v4b, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v4a, FALSE) || '</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td colspan="2">সর্বোচ্চ খুচরা মূল্যভিত্তিক পণ্য</td>
            <td class="m91-c">৫</td>
            <td class="m91-r">' || fmt(l_v5, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v5b, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v5a, FALSE) || '</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td colspan="2">সুনির্দিষ্ট কর ভিত্তিক পণ্য/সেবা</td>
            <td class="m91-c">৬</td>
            <td class="m91-r">' || fmt(l_v6new, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v6bnew, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v6anew, FALSE) || '</td>
            <td class="m91-c">গ</td>
        </tr>
        <tr>
            <td colspan="2">আদর্শ করহার ব্যতীত ভিন্ন করহার ভিত্তিক পণ্য/সেবা</td>
            <td class="m91-c">৭</td>
            <td class="m91-r">' || fmt(l_v7new, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v7bnew, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v7anew, FALSE) || '</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td colspan="2">খুচরা/পাইকারী / ব্যবসায়ী ভিত্তিক সরবরাহ</td>
            <td class="m91-c">৮</td>
            <td class="m91-r">' || fmt(l_v8new, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v8bnew, FALSE) || '</td>
            <td class="m91-r">' || fmt(l_v8anew, FALSE) || '</td>
            <td class="m91-c">খ</td>
        </tr>
        <tr class="m91-tot-row">
            <td colspan="2">মোট বিক্রয়মূল্য ও মোট প্রদেয় কর</td>
            <td class="m91-c">৯</td>
            <td class="m91-r">' || fmt(l_v9new, TRUE) || '</td>
            <td class="m91-r">' || fmt(l_v9bnew, TRUE) || '</td>
            <td class="m91-r">' || fmt(l_v9anew, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
    </table>');

    -- অংশ-৪ঃ ক্রয়-উপকরণ কর (Header + Instructions + Notes 10-18)
    sys.htp.p('
    <table class="m91-tbl" style="margin-bottom:0;">
        <tr><td class="m91-sec-hdr">অংশ-৪ঃ ক্রয়-উপকরণ কর</td></tr>
    </table>
    <div class="m91-inst-box">
        ১) আপনার সরবরাহকৃত সকল পণ্য যদি আদর্শ হারে হয়, সেক্ষেত্রে নোট ১০-২০ পূরণ করুন।<br>
        ২) আপনার সরবরাহকৃত সকল পণ্য যদি আদর্শ হারে না হয়, অথবা ধারা ৪৬ এ বর্ণিত সময়ের মধ্যে রেয়াত না নিলে সেক্ষেত্রে নোট ২১-২২ পূরণ করুন।<br>
        ৩) আপনার সরবরাহকৃত সকল পণ্য যদি আদর্শ হারের এবং আদর্শ হার ব্যতিত উভয় হয়, সেক্ষেত্রে আদর্শ হারের পণ্য উৎপাদন বা সরবরাহে ব্যবহৃত উপকরণের জন্য নোট ১০-২০ পূরণ করুন এবং আদর্শ হার ব্যতিত অন্যান্য হারের জন্য নোট ২১-২২ পূরণ করুন এবং ব্যবহার অনুযায়ী উপকরণ মূল্য উল্লেখ করুন।
    </div>
    <table class="m91-tbl">
        <tr class="m91-col-hdr">
            <td colspan="2" style="width:39%;">ক্রয়ের প্রকৃতি</td>
            <td style="width:7%;">নোট</td>
            <td style="width:22%;">মূল্য (ক)</td>
            <td style="width:24%;">মূসক (খ)</td>
            <td style="width:8%;">সাবফর্ম নং</td>
        </tr>
        <tr>
            <td rowspan="2" style="width:25%;">শূন্যহার বিশিষ্ট পণ্য/সেবা</td>
            <td style="width:14%;">স্থানীয় ক্রয়</td>
            <td class="m91-c">১০</td>
            <td class="m91-r">' || fmt(l_v10new, TRUE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td>আমদানি</td>
            <td class="m91-c">১১</td>
            <td class="m91-r">' || fmt(l_v11new, TRUE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td rowspan="2">অব্যহতিপ্রাপ্ত পণ্য/সেবা</td>
            <td>স্থানীয় ক্রয়</td>
            <td class="m91-c">১২</td>
            <td class="m91-r">' || fmt(l_v12new, TRUE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td>আমদানি</td>
            <td class="m91-c">১৩</td>
            <td class="m91-r">' || fmt(l_v13new, TRUE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td rowspan="2">আদর্শ হারের পণ্য/সেবা</td>
            <td>স্থানীয় ক্রয়</td>
            <td class="m91-c">১৪</td>
            <td class="m91-r">' || fmt(l_v14new, TRUE) || '</td>
            <td class="m91-r">' || fmt(l_v14anew, TRUE) || '</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td>আমদানি</td>
            <td class="m91-c">১৫</td>
            <td class="m91-r">' || fmt(l_v15new, TRUE) || '</td>
            <td class="m91-r">' || fmt(l_v15anew, TRUE) || '</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td rowspan="2">আদর্শ হার ব্যতিত অন্যান্য হারের পণ্য/সেবা</td>
            <td>স্থানীয় ক্রয়</td>
            <td class="m91-c">১৬</td>
            <td class="m91-r">' || fmt(l_v16new, TRUE) || '</td>
            <td class="m91-r">' || fmt(l_v16anew, TRUE) || '</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td>আমদানি</td>
            <td class="m91-c">১৭</td>
            <td class="m91-r">' || fmt(l_v17new, TRUE) || '</td>
            <td class="m91-r">' || fmt(l_v17anew, TRUE) || '</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td>সুনির্দিষ্ট কর ভিত্তিক পণ্য/সেবা</td>
            <td>স্থানীয় ক্রয়</td>
            <td class="m91-c">১৮</td>
            <td class="m91-r">' || fmt(l_v19new, TRUE) || '</td>
            <td class="m91-r">' || fmt(l_v18anew, TRUE) || '</td>
            <td class="m91-c">গ</td>
        </tr>
    </table>');

    sys.htp.p('</div>'); -- End Page 1

    -- ========================================================================
    -- PAGE 2 OF 3 (Part 4 Notes 19-23, Part 5, Part 6, Part 7 Notes 34-45)
    -- ========================================================================
    sys.htp.p('<div class="m91-page">');
    render_header(2, 3);

    -- Part 4 Continuation (Notes 19-23)
    sys.htp.p('
    <table class="m91-tbl">
        <tr>
            <td rowspan="2" style="width:27%;">রেয়াতযোগ্য নয় এরূপ পণ্য/সেবা<br>(স্থানীয় ক্রয়)</td>
            <td style="width:19%;">টার্নওভার প্রতিষ্ঠান হইতে</td>
            <td class="m91-c" style="width:7%;">১৯</td>
            <td class="m91-r" style="width:16%;">' || fmt(l_v20new, TRUE) || '</td>
            <td class="m91-r" style="width:24%;">&nbsp;</td>
            <td class="m91-c" style="width:7%;">ক</td>
        </tr>
        <tr>
            <td>অনিবন্ধিত প্রতিষ্ঠান হইতে</td>
            <td class="m91-c">২০</td>
            <td class="m91-r">' || fmt(l_v21new, TRUE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td rowspan="2">রেয়াতযোগ্য নয় এরূপ পণ্য/সেবা (যে সকল করদাতা শুধু মাত্র অব্যহতিপ্রাপ্ত/ সুনির্দিষ্ট কর/আদর্শ হার ব্যতীত অন্যান্য হারের পণ্য/সেবা সরবরাহ করেন)</td>
            <td class="m91-c">স্থানীয় ক্রয়</td>
            <td class="m91-c">২১</td>
            <td class="m91-r">' || fmt(l_v22new, TRUE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td class="m91-c">আমদানি</td>
            <td class="m91-c">২২</td>
            <td class="m91-r">' || fmt(l_v22_ni, TRUE) || '</td>
            <td class="m91-r">&nbsp;</td>
            <td class="m91-c">ক</td>
        </tr>
        <tr>
            <td colspan="2" class="m91-bold" style="font-size:13px;">মোট উপকরণ কর রেয়াত</td>
            <td class="m91-c">২৩</td>
            <td class="m91-r">' || fmt(l_v23new, TRUE) || '</td>
            <td class="m91-r">' || fmt(l_v23anew, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
    </table>');

    -- অংশ-৫ঃ বৃদ্ধিকারী সমন্বয় (মূল্য সংযোজন কর)
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="4" class="m91-sec-hdr">অংশ-৫ঃ বৃদ্ধিকারী সমন্বয় (মূল্য সংযোজন কর)</td></tr>
        <tr class="m91-col-hdr">
            <td style="width:63%;text-align:left;">সমন্বয় ঘটনা</td>
            <td style="width:7%;">নোট</td>
            <td style="width:23%;">পরিমাণ</td>
            <td style="width:7%;">সাবফর্ম নং</td>
        </tr>
        <tr>
            <td>সরবরাহ গ্রহীতা কর্তৃক উৎসে কর্তনের জন্য</td>
            <td class="m91-c">২৪</td>
            <td class="m91-r">' || fmt(l_v13, TRUE) || '</td>
            <td class="m91-c">ঘ</td>
        </tr>
        <tr>
            <td>ব্যাংকিং চ্যানেলে মূল্য পরিশোধিত হয় নাই এমন সরবরাহের জন্য</td>
            <td class="m91-c">২৫</td>
            <td class="m91-r">' || fmt(l_v14, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
        <tr>
            <td>ডেবিট নোটের জন্য</td>
            <td class="m91-c">২৬</td>
            <td class="m91-r">' || fmt(l_v15, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
        <tr>
            <td>অন্যকোনো সমন্বয় ঘটনার জন্য (নিচে বর্ণনা করুন)'
                || CASE WHEN l_remarks_27 IS NOT NULL THEN '<div class="m91-remarks">' || apex_escape.html(l_remarks_27) || '</div>' END || '
            </td>
            <td class="m91-c">২৭</td>
            <td class="m91-r">' || fmt(l_v16, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
        <tr class="m91-tot-row">
            <td>মোট বৃদ্ধিকারী সমন্বয় (২৪+২৫+২৬+২৭)</td>
            <td class="m91-c">২৮</td>
            <td class="m91-r">' || fmt(l_v17, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
    </table>');

    -- অংশ-৬ঃ হ্রাসকারী সমন্বয় (মূল্য সংযোজন কর)
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="4" class="m91-sec-hdr">অংশ-৬ঃ হ্রাসকারী সমন্বয় (মূল্য সংযোজন কর )</td></tr>
        <tr class="m91-col-hdr">
            <td style="width:63%;">সমন্বয় ঘটনা</td>
            <td style="width:7%;">নোট</td>
            <td style="width:23%;">পরিমাণ</td>
            <td style="width:7%;">সাবফর্ম নং</td>
        </tr>
        <tr>
            <td>প্রদত্ত সরবরাহ হইতে উৎসে কর্তনের জন্য</td>
            <td class="m91-c">২৯</td>
            <td class="m91-r">' || fmt(l_v18, TRUE) || '</td>
            <td class="m91-c">ঙ</td>
        </tr>
        <tr>
            <td>আমদানি পর্যায়ে প্রদেয় আগাম কর</td>
            <td class="m91-c">৩০</td>
            <td class="m91-r">' || fmt(l_v31, TRUE) || '</td>
            <td class="m91-c">চ</td>
        </tr>
        <tr>
            <td>ক্রেডিট নোট ইস্যুর জন্য</td>
            <td class="m91-c">৩১</td>
            <td class="m91-r">' || fmt(l_v31_a, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
        <tr>
            <td>অন্যকোনো সমন্বয় ঘটনার জন্য (নিচে বর্ণনা করুন)'
                || CASE WHEN l_remarks_33 IS NOT NULL THEN '<div class="m91-remarks">' || apex_escape.html(l_remarks_33) || '</div>' END || '
            </td>
            <td class="m91-c">৩২</td>
            <td class="m91-r">' || fmt(l_v19, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
        <tr class="m91-tot-row">
            <td>মোট হ্রাসকারী সমন্বয় (২৯+৩০+৩১+৩২)</td>
            <td class="m91-c">৩৩</td>
            <td class="m91-r">' || fmt(l_v22, TRUE) || '</td>
            <td class="m91-c">&nbsp;</td>
        </tr>
    </table>');

    -- অংশ-৭ঃ নীট কর হিসাব (Notes 34 - 45)
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="3" class="m91-sec-hdr">অংশ-৭ নীট কর হিসাব</td></tr>
        <tr class="m91-bold m91-c">
            <td style="width:63%;">আইটেম</td>
            <td style="width:10%;">নোট</td>
            <td style="width:27%;">পরিমাণ</td>
        </tr>
        <tr>
            <td>বর্তমান করমেয়াদে প্রদেয় মোট মূসক (ধারা-৪৫) (৯গ-২৩খ+২৮-৩৩)</td>
            <td class="m91-c">৩৪</td>
            <td class="m91-r">' || fmt(l_v23, TRUE) || '</td>
        </tr>
        <tr>
            <td>সমাপনী জের এবং ১৮.৬ এর সহিত সমন্বয়ের পর বর্তমান করমেয়াদে প্রদেয় মোট মূসক [৩৪-(৫২+৫৬)]</td>
            <td class="m91-c">৩৫</td>
            <td class="m91-r">' || fmt(l_v36, TRUE) || '</td>
        </tr>
        <tr>
            <td>বর্তমান কর মেয়াদে প্রদেয় মোট সম্পূরক শুল্ক (সমাপনী জের এর সহিত সমন্বয় ব্যতীত ) [৯খ+৩৮-(৩৯-৪০)]</td>
            <td class="m91-c">৩৬</td>
            <td class="m91-r">' || fmt(l_v37, TRUE) || '</td>
        </tr>
        <tr>
            <td>সমাপনী জের এবং মূসক ১৮.৬ এর জের এর সহিত সমন্বয়ের পর বর্তমান করমেয়াদে প্রদেয় মোট সম্পূরক শুল্ক [৩৬-(৫৩+৫৭)]</td>
            <td class="m91-c">৩৭</td>
            <td class="m91-r">' || fmt(l_v38, TRUE) || '</td>
        </tr>
        <tr>
            <td>ডেবিট নোট ইস্যুর জন্য সমন্বয়কৃত সম্পূরক শুল্ক</td>
            <td class="m91-c">৩৮</td>
            <td class="m91-r">' || fmt(l_v25, TRUE) || '</td>
        </tr>
        <tr>
            <td>ক্রেডিট নোট ইস্যুর জন্য সমন্বয়কৃত সম্পূরক শুল্ক</td>
            <td class="m91-c">৩৯</td>
            <td class="m91-r">' || fmt(l_v26, TRUE) || '</td>
        </tr>
        <tr>
            <td>রপ্তানী পণ্য উৎপাদনে ব্যবহৃত কাঁচামালের বিপরীতে প্রদেয় সম্পূরক শুল্ক</td>
            <td class="m91-c">৪০</td>
            <td class="m91-r">' || fmt(l_v27, TRUE) || '</td>
        </tr>
        <tr>
            <td>অপরিশোধিত মূসকের এর জন্য সুদ (নোট ৩৫ এর ভিত্তিতে)</td>
            <td class="m91-c">৪১</td>
            <td class="m91-r">' || fmt(l_v28, TRUE) || '</td>
        </tr>
        <tr>
            <td>অপরিশোধিত সম্পূরক শুল্ক এর জন্য সুদ (নোট ৩৭ এর ভিত্তিতে)</td>
            <td class="m91-c">৪২</td>
            <td class="m91-r">' || fmt(l_v42, TRUE) || '</td>
        </tr>
        <tr>
            <td>সময়মত দাখিলপত্র না দাখিল করার কারনে অর্থদণ্ড ও জরিমানা</td>
            <td class="m91-c">৪৩</td>
            <td class="m91-r">' || fmt(l_v43, TRUE) || '</td>
        </tr>
        <tr>
            <td>অন্যান্য অর্থদণ্ড/ জরিমানা/ সুদ</td>
            <td class="m91-c">৪৪</td>
            <td class="m91-r">' || fmt(l_v44, TRUE) || '</td>
        </tr>
        <tr>
            <td>আবগারী শুল্ক</td>
            <td class="m91-c">৪৫</td>
            <td class="m91-r">' || fmt(l_v45, TRUE) || '</td>
        </tr>
    </table>');

    sys.htp.p('</div>'); -- End Page 2

    -- ========================================================================
    -- PAGE 3 OF 3 (Part 7 Notes 46-53, Part 8, Part 9, Part 10, Part 11, Part 12)
    -- ========================================================================
    sys.htp.p('<div class="m91-page">');
    render_header(3, 3);

    -- Part 7 Continuation (Notes 46 - 53)
    sys.htp.p('
    <table class="m91-tbl">
        <tr>
            <td style="width:63%;">উন্নয়ন ও সারচার্জ</td>
            <td class="m91-c" style="width:10%;">৪৬</td>
            <td class="m91-r" style="width:27%;">' || fmt(l_v46, TRUE) || '</td>
        </tr>
        <tr>
            <td>তথ্য প্রযুক্তি উন্নয়ন সারচার্জ</td>
            <td class="m91-c">৪৭</td>
            <td class="m91-r">' || fmt(l_v47, TRUE) || '</td>
        </tr>
        <tr>
            <td>স্বাস্থ্য সুরক্ষা সারচার্জ</td>
            <td class="m91-c">৪৮</td>
            <td class="m91-r">' || fmt(l_v48, TRUE) || '</td>
        </tr>
        <tr>
            <td>পরিবেশ সুরক্ষা সারচার্জ</td>
            <td class="m91-c">৪৯</td>
            <td class="m91-r">' || fmt(l_v49, TRUE) || '</td>
        </tr>
        <tr>
            <td>ট্রেজারি জমার জন্য নীট প্রদেয় মূল্য সংযোজন কর (৩৫+৪১+৪৩+৪৪)</td>
            <td class="m91-c">৫০</td>
            <td class="m91-r">' || fmt(l_v50, TRUE) || '</td>
        </tr>
        <tr>
            <td>নীট প্রদেয় সম্পূরক শুল্ক (ট্রেজারী জমার জন্য) (৩৭+৪২)</td>
            <td class="m91-c">৫১</td>
            <td class="m91-r">' || fmt(l_v51, TRUE) || '</td>
        </tr>
        <tr>
            <td>শেষ করমেয়াদের সমাপনী জের (মূল্য সংযোজন কর)</td>
            <td class="m91-c">৫২</td>
            <td class="m91-r">' || fmt(l_v24, TRUE) || '</td>
        </tr>
        <tr>
            <td>শেষ করমেয়াদের সমাপনী জের (সম্পূরক শুল্ক)</td>
            <td class="m91-c">৫৩</td>
            <td class="m91-r">' || fmt(l_v29, TRUE) || '</td>
        </tr>
    </table>');

    -- অংশ-৮ : পুরাতন চলতি হিসাবের সমন্বয় (Notes 54 - 57)
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="4" class="m91-sec-hdr">অংশ-৮ : পুরাতন চলতি হিসাবের সমন্বয়</td></tr>
        <tr class="m91-col-hdr">
            <td style="width:63%;text-align:left;">আইটেম</td>
            <td style="width:7%;">নোট</td>
            <td style="width:23%;">পরিমাণ</td>
            <td style="width:7%;">সাবফর্ম নং</td>
        </tr>
        <tr>
            <td>মূসক ১৮.৬ এর জের (মূসক) [বিধি ১১৮(৫)]</td>
            <td class="m91-c">৫৪</td>
            <td class="m91-r">' || fmt(l_v52, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>মূসক ১৮.৬ এর জের (সম্পূরক শুল্ক ) [বিধি ১১৮(৫)]</td>
            <td class="m91-c">৫৫</td>
            <td class="m91-r">' || fmt(l_v53, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>নোট ৫৪ হতে হ্রাসকারী সমন্বয় (নোট ৩৪ এর সর্বোচ্চ ১০% )</td>
            <td class="m91-c">৫৬</td>
            <td class="m91-r">' || fmt(l_v54, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>নোট ৫৫ হতে হ্রাসকারী সমন্বয় (নোট ৩৬ এর সর্বোচ্চ ১০%)</td>
            <td class="m91-c">৫৭</td>
            <td class="m91-r">' || fmt(l_v55, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
    </table>');

    -- অংশ-৯ : কর পরিশোধের তফসিল (ট্রেজারী জমা) (Notes 58 - 64)
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="5" class="m91-sec-hdr">অংশ-৯ : কর পরিশোধের তফসিল (ট্রেজারী জমা)</td></tr>
        <tr class="m91-col-hdr">
            <td style="width:35%;">আইটেম</td>
            <td style="width:7%;">নোট</td>
            <td style="width:27%;">অর্থনৈতিক কোড</td>
            <td style="width:24%;">পরিমাণ</td>
            <td style="width:7%;">সাবফর্ম নং</td>
        </tr>
        <tr>
            <td>বর্তমান করমেয়াদে পরিশোধিত মোট মূসক</td>
            <td class="m91-c">৫৮</td>
            <td class="m91-c">১/১১৩৩/০০১৫/০৩১১</td>
            <td class="m91-r">' || fmt(l_v58new, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>বর্তমান করমেয়াদে পরিশোধিত মোট সম্পূরক শুল্ক</td>
            <td class="m91-c">৫৯</td>
            <td class="m91-c">১/১১৩৩/০০২০/০৭১১</td>
            <td class="m91-r">' || fmt(l_v59new, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>আবগারী শুল্ক</td>
            <td class="m91-c">৬০</td>
            <td class="m91-c">১/১১৩৩/০০২০/০৬০১</td>
            <td class="m91-r">' || fmt(l_cf_203, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>উন্নয়ন সারচার্জ</td>
            <td class="m91-c">৬১</td>
            <td class="m91-c">১/১১০৩/০০২০/২২২৫</td>
            <td class="m91-r">' || fmt(l_cf_204, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>তথ্য প্রযুক্তি উন্নয়ন সারচার্জ</td>
            <td class="m91-c">৬২</td>
            <td class="m91-c">১/১১০৩/০০২০/২২১৪</td>
            <td class="m91-r">' || fmt(l_cf_205, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>স্বাস্থ্য সুরক্ষা সারচার্জ</td>
            <td class="m91-c">৬৩</td>
            <td class="m91-c">১/১১০৩/০০২০/২২১২</td>
            <td class="m91-r">' || fmt(l_cf_206, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
        <tr>
            <td>পরিবেশ সুরক্ষা সারচার্জ</td>
            <td class="m91-c">৬৪</td>
            <td class="m91-c">১/১১০৩/০০২০/২২১৩</td>
            <td class="m91-r">' || fmt(l_cf_207, FALSE) || '</td>
            <td class="m91-c">ছ</td>
        </tr>
    </table>');

    -- অংশ-১০ : সমাপনী জের (পরবর্তী কর মেয়াদের প্রারম্ভিক জের) (Notes 65 - 66)
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="3" class="m91-sec-hdr">অংশ-১০ : সমাপনী জের (পরবর্তী কর মেয়াদের প্রারম্ভিক জের )</td></tr>
        <tr class="m91-col-hdr">
            <td style="width:69%;">আইটেম</td>
            <td style="width:7%;">নোট</td>
            <td style="width:24%;">পরিমাণ</td>
        </tr>
        <tr>
            <td class="m91-bold">সমাপনী জের (মূল্য সংযোজন কর) [৫৮-(৫০+৬৭)+ রিফান্ডের পরিমান যা অনুমোদন করা হয়নি]</td>
            <td class="m91-c">৬৫</td>
            <td class="m91-r">' || fmt(l_v62, TRUE) || '</td>
        </tr>
        <tr>
            <td class="m91-bold">সমাপনী জের (সম্পূরক শুল্ক) [৫৯-(৫১+৬৮)+ রিফান্ডের পরিমান যা অনুমোদন করা হয়নি]</td>
            <td class="m91-c">৬৬</td>
            <td class="m91-r">' || fmt(l_v63, TRUE) || '</td>
        </tr>
    </table>');

    -- অংশ-১১: ফেরত (Notes 67 - 68)
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="4" class="m91-sec-hdr">অংশ-১১: ফেরত</td></tr>
        <tr class="m91-col-hdr">
            <td colspan="2" style="width:62%;text-align:right;padding-right:40px;">আইটেম</td>
            <td style="width:7%;">নোট</td>
            <td style="width:31%;background:#fff !important;font-weight:400;">
                <span class="m91-chk" style="margin-right:8px;"></span>
                <span style="margin-right:28px;">হ্যাঁ</span>
                <span class="m91-chk" style="margin-right:8px;"></span>
                <span>না</span>
            </td>
        </tr>
        <tr>
            <td rowspan="2" style="width:37%;">আমি সমাপনী জেরে উল্লেখিত অর্থ ফেরৎ গ্রহনে ইচ্ছুক।</td>
            <td style="width:25%;text-align:right;">দাবীকৃত ফেরতের পরিমান (ভ্যাট)</td>
            <td class="m91-c">৬৭</td>
            <td class="m91-r">' || fmt(l_v_67nwe, TRUE) || '</td>
        </tr>
        <tr>
            <td style="text-align:right;">দাবীকৃত ফেরতের পরিমান (সম্পূরক শুল্ক)</td>
            <td class="m91-c">৬৮</td>
            <td class="m91-r">' || fmt(l_v_68new, TRUE) || '</td>
        </tr>
    </table>');

    -- অংশ-১২: ঘোষণা
    sys.htp.p('
    <table class="m91-tbl">
        <tr><td colspan="3" class="m91-sec-hdr">অংশ-১২: ঘোষণা</td></tr>
        <tr>
            <td colspan="3" style="padding:5px 7px;line-height:1.45;">
                আমি ঘোষণা করিতেছি যে, এই দালিপত্রে প্রদত্ত তথ্য সর্বোতভাবে সম্পূর্ণ সত্য ও নির্ভুল। কোন অসম্পূর্ণ বা অসত্য তথ্যের জন্য মূল্য সংযোজন কর ও সম্পূরক শুল্ক আইন ২০১২ অথবা আপাতত বলবৎ এসংক্রান্ত যেকোন আইনের আওতায় দন্ডনীয় অপরাধে অপরাধী হব।
            </td>
        </tr>
        <tr>
            <td style="width:18%;">নাম</td>
            <td style="width:45%;">: ' || apex_escape.html(l_emp_name) || '</td>
            <td rowspan="4" style="width:37%;">&nbsp;</td>
        </tr>
        <tr>
            <td>পদবি</td>
            <td>: ' || apex_escape.html(l_emp_desig) || '</td>
        </tr>
        <tr>
            <td>মোবাইল নম্বর</td>
            <td>: ' || apex_escape.html(l_emp_phone) || '</td>
        </tr>
        <tr>
            <td>জাতীয় পরিচয়পত্র নম্বর</td>
            <td>: ' || apex_escape.html(l_emp_nid) || '</td>
        </tr>
        <tr>
            <td>ইমেইল</td>
            <td>: ' || apex_escape.html(l_emp_email) || '</td>
            <td class="m91-c">স্বাক্ষর</td>
        </tr>
    </table>');

    sys.htp.p('</div>'); -- End Page 3
    sys.htp.p('</div>'); -- End Wrapper
END prc_mushak_9_1_report;
/
