-- ============================================================================
-- Database Package: PKG_MUSHAK_9_1
-- Contains all SQL queries, formulas, and helpers for Mushak-9.1 (মূসক-৯.১)
-- Source: MUSHAK_91_U.xml / MUSHAK_91_U.jsp
--
-- Compile this package in your Oracle APEX schema (SQL Workshop).
-- Called from APEX Page 60 PL/SQL Dynamic Content region.
-- ============================================================================
CREATE OR REPLACE PACKAGE pkg_mushak_9_1 AS

    TYPE t_mushak_9_1_rec IS RECORD (
        -- Part 1 & 2: Company & Period Info
        company_name   VARCHAR2(500),
        address        VARCHAR2(1000),
        vat_reg_nos    VARCHAR2(200),
        m_month        VARCHAR2(50),
        y_year         VARCHAR2(10),
        submit_date    VARCHAR2(20),

        -- Part 3: Supply - Output Tax (Notes 1 - 9)
        v1             NUMBER,
        v2             NUMBER,
        v3             NUMBER,
        v4             NUMBER,
        v4a            NUMBER,
        v4b            NUMBER,
        v5             NUMBER,
        v5a            NUMBER,
        v5b            NUMBER,
        v6new          NUMBER,
        v6anew         NUMBER,
        v6bnew         NUMBER,
        v7new          NUMBER,
        v7anew         NUMBER,
        v7bnew         NUMBER,
        v8new          NUMBER,
        v8anew         NUMBER,
        v8bnew         NUMBER,
        v9new          NUMBER,
        v9anew         NUMBER,
        v9bnew         NUMBER,

        -- Part 4: Purchase - Input Tax (Notes 10 - 23)
        v10new         NUMBER,
        v11new         NUMBER,
        v12new         NUMBER,
        v13new         NUMBER,
        v14new         NUMBER,
        v14anew        NUMBER,
        v15new         NUMBER,
        v15anew        NUMBER,
        v16new         NUMBER,
        v16anew        NUMBER,
        v17new         NUMBER,
        v17anew        NUMBER,
        v18new         NUMBER,
        v19new         NUMBER,
        v18anew        NUMBER,
        v20new         NUMBER,
        v21new         NUMBER,
        v22new         NUMBER,
        v22_ni         NUMBER,
        v23new         NUMBER,
        v23anew        NUMBER,

        -- Part 5: Increasing Adjustments (Notes 24 - 28)
        v13            NUMBER,
        v14            NUMBER,
        v15            NUMBER,
        v16            NUMBER,
        v17            NUMBER,
        remarks_27     VARCHAR2(300),

        -- Part 6: Decreasing Adjustments (Notes 29 - 33)
        v18            NUMBER,
        v31            NUMBER,
        v31_a          NUMBER,
        v19            NUMBER,
        v22            NUMBER,
        remarks_33     VARCHAR2(300),

        -- Part 7: Net Tax Calculation (Notes 34 - 53)
        v23            NUMBER,
        v36            NUMBER,
        v37            NUMBER,
        v38            NUMBER,
        v25            NUMBER,
        v26            NUMBER,
        v27            NUMBER,
        v28            NUMBER,
        v42            NUMBER,
        v43            NUMBER,
        v44            NUMBER,
        v45            NUMBER,
        v46            NUMBER,
        v47            NUMBER,
        v48            NUMBER,
        v49            NUMBER,
        v50            NUMBER,
        v51            NUMBER,
        v24            NUMBER,
        v29            NUMBER,

        -- Part 8: Old Account Current Balance (Notes 54 - 57)
        v52            NUMBER,
        v53            NUMBER,
        v54            NUMBER,
        v55            NUMBER,

        -- Part 9: Treasury Deposit Schedule (Notes 58 - 64)
        v58new         NUMBER,
        v59new         NUMBER,
        cf_203         NUMBER,
        cf_204         NUMBER,
        cf_205         NUMBER,
        cf_206         NUMBER,
        cf_207         NUMBER,

        -- Part 10 & 11: Closing Balance & Refund (Notes 65 - 68)
        v62            NUMBER,
        v63            NUMBER,
        v_67nwe        NUMBER,
        v_68new        NUMBER,

        -- Part 12: Declaration (EMP_INFO)
        emp_name       VARCHAR2(200),
        emp_desig      VARCHAR2(200),
        emp_phone      VARCHAR2(200),
        emp_nid        VARCHAR2(200),
        emp_email      VARCHAR2(200)
    );

    FUNCTION parse_date(p_str IN VARCHAR2) RETURN DATE;

    FUNCTION fmt(
        p_val          IN NUMBER,
        p_zero_if_null IN BOOLEAN DEFAULT FALSE,
        p_with_comma   IN BOOLEAN DEFAULT TRUE,
        p_decimals     IN BOOLEAN DEFAULT TRUE
    ) RETURN VARCHAR2;

    PROCEDURE get_report_data(
        p_company_id IN  NUMBER,
        p_date1      IN  VARCHAR2,
        p_date2      IN  VARCHAR2,
        p_data       OUT t_mushak_9_1_rec
    );

END pkg_mushak_9_1;
/

CREATE OR REPLACE PACKAGE BODY pkg_mushak_9_1 AS

    FUNCTION parse_date(p_str IN VARCHAR2) RETURN DATE IS
    BEGIN
        IF p_str IS NULL THEN
            RETURN NULL;
        END IF;
        BEGIN RETURN TO_DATE(p_str, 'DD-MON-YYYY'); EXCEPTION WHEN OTHERS THEN NULL; END;
        BEGIN RETURN TO_DATE(p_str, 'DD-MM-YYYY');  EXCEPTION WHEN OTHERS THEN NULL; END;
        BEGIN RETURN TO_DATE(p_str, 'YYYY-MM-DD');  EXCEPTION WHEN OTHERS THEN NULL; END;
        BEGIN RETURN TO_DATE(p_str, 'DD/MM/YYYY');  EXCEPTION WHEN OTHERS THEN NULL; END;
        BEGIN RETURN TO_DATE(p_str, 'MM/DD/YYYY');  EXCEPTION WHEN OTHERS THEN NULL; END;
        RETURN TO_DATE(p_str);
    END parse_date;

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

    PROCEDURE get_report_data(
        p_company_id IN  NUMBER,
        p_date1      IN  VARCHAR2,
        p_date2      IN  VARCHAR2,
        p_data       OUT t_mushak_9_1_rec
    ) IS
        l_date1 DATE := parse_date(p_date1);
        l_date2 DATE := parse_date(p_date2);
        l_sv    NUMBER;
        l_sv1   NUMBER;
        l_rbt   NUMBER;
    BEGIN
        p_data.m_month     := TRIM(TO_CHAR(l_date1, 'Month'));
        p_data.y_year      := TO_CHAR(l_date1, 'YYYY');
        p_data.submit_date := TO_CHAR(SYSDATE, 'DD-MM-RR');

        -- ====================================================================
        -- PART 1: COMPANY INFO (Q_1)
        -- ====================================================================
        BEGIN
            SELECT company_name, address, vat_reg_nos
              INTO p_data.company_name, p_data.address, p_data.vat_reg_nos
              FROM company
             WHERE com_id = p_company_id
               AND ROWNUM = 1;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN NULL;
        END;

        -- ====================================================================
        -- PART 3: SUPPLY - OUTPUT TAX (Notes 1 - 9)
        -- ====================================================================
        -- Note 1 (V1)
        SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0))
          INTO p_data.v1
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND b.vat_type   = 1
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        -- Note 2 (V2)
        SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0))
          INTO p_data.v2
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND a.company_id = p_company_id
           AND b.vat_type   = 2
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        -- Note 3 (V3)
        SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0))
          INTO p_data.v3
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND a.company_id = p_company_id
           AND b.inv_type   = 'X'
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        -- Note 4 (V4, V4A, V4B)
        SELECT SUM(b.tot_amount),
               SUM(NVL(b.tot_vat_price, 0))
          INTO p_data.v4, p_data.v4a
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND b.inv_type   = 'N'
           AND a.company_id = p_company_id
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.sd, 0))
          INTO p_data.v4b
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND a.company_id = p_company_id
           AND a.inv_type   = 'N'
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        -- Note 5 (V5, V5A, V5B)
        SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0))
          INTO p_data.v5
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND a.company_id = p_company_id
           AND b.inv_type   = 'H'
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.tot_vat_price, 0)),
               SUM(NVL(b.sd, 0))
          INTO p_data.v5a, p_data.v5b
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND a.company_id = p_company_id
           AND a.inv_type   = 'H'
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        -- Note 6 (V6NEW, V6ANEW, V6BNEW)
        SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0)),
               SUM(NVL(b.tot_vat_price, 0)),
               SUM(NVL(b.sd, 0))
          INTO p_data.v6new, p_data.v6anew, p_data.v6bnew
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND b.vat_type   = 6
           AND a.company_id = p_company_id
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        -- Note 7 (V7NEW, V7ANEW, V7BNEW)
        SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0)),
               SUM(NVL(b.tot_vat_price, 0))
          INTO p_data.v7new, p_data.v7anew
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND b.inv_type   = 'O'
           AND a.company_id = p_company_id
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.sd, 0))
          INTO p_data.v7bnew
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND b.vat_type   = 7
           AND a.company_id = p_company_id
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        -- Note 8 (V8NEW, V8ANEW, V8BNEW)
        SELECT SUM(NVL(b.inv_qty, 0) * NVL(b.tot_trade_price, 0)),
               SUM(NVL(b.tot_vat_price, 0)),
               SUM(NVL(b.sd, 0))
          INTO p_data.v8new, p_data.v8anew, p_data.v8bnew
          FROM invoice_m a, invoice_d b, product_info c
         WHERE a.inv_no     = b.inv_no
           AND b.product_id = c.product_id
           AND b.vat_type   = 8
           AND a.company_id = p_company_id
           AND a.status     = 'P'
           AND a.inv_date BETWEEN l_date1 AND l_date2;

        -- Note 9 Totals (V9NEW, V9ANEW, V9BNEW)
        p_data.v9new  := NVL(p_data.v1, 0) + NVL(p_data.v2, 0) + NVL(p_data.v3, 0) + NVL(p_data.v4, 0)
                       + NVL(p_data.v5, 0) + NVL(p_data.v6new, 0) + NVL(p_data.v7new, 0) + NVL(p_data.v8new, 0);
        p_data.v9anew := NVL(p_data.v4a, 0) + NVL(p_data.v5a, 0) + NVL(p_data.v6anew, 0)
                       + NVL(p_data.v7anew, 0) + NVL(p_data.v8anew, 0);
        p_data.v9bnew := NVL(p_data.v4b, 0) + NVL(p_data.v5b, 0) + NVL(p_data.v6bnew, 0)
                       + NVL(p_data.v7bnew, 0) + NVL(p_data.v8bnew, 0);

        -- ====================================================================
        -- PART 4: PURCHASE - INPUT TAX (Notes 10 - 23)
        -- ====================================================================
        -- Note 10 (V10NEW - ZL)
        SELECT SUM(NVL(b.value, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND b.rec_type     = 'ZL'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'ZL'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v10new := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 11 (V11NEW - ZI)
        SELECT SUM(NVL(b.value, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND b.rec_type     = 'ZI'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'ZI'
           AND a.company_id   = p_company_id
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v11new := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 12 (V12NEW - EL)
        SELECT SUM(NVL(b.value, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'EL'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'EL'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v12new := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 13 (V13NEW - EI)
        SELECT SUM(NVL(b.value, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'EI'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'EI'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v13new := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 14 Value (V14NEW - SL) & VAT (V14ANEW - SL/SS)
        SELECT SUM(NVL(b.value, 0)), SUM(NVL(b.vat, 0))
          INTO l_sv, p_data.v14anew
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type         = 'SL'
           AND a.company_id       = p_company_id
           AND a.status           = 'P'
           AND NVL(rebate_flag,0) = 0
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type         = 'SL'
           AND a.company_id       = p_company_id
           AND a.status           = 'P'
           AND NVL(rebate_flag,0) = 0
           AND a.rec_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(rb.amount) INTO l_rbt
          FROM rebate_app rb
         WHERE rb.company_id = p_company_id
           AND rb.rec_type   = 'SL'
           AND rebate_date BETWEEN l_date1 AND l_date2;
        p_data.v14new := NVL(l_sv, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

        SELECT SUM(NVL(b.vat, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type        IN ('SL', 'SS')
           AND a.company_id       = p_company_id
           AND NVL(rebate_flag,0) = 0
           AND a.status           = 'P'
           AND a.rec_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(rb.vat) INTO l_rbt
          FROM rebate_app rb
         WHERE rb.company_id = p_company_id
           AND rb.rec_type   = 'SL'
           AND rebate_date BETWEEN l_date1 AND l_date2;
        p_data.v14anew := NVL(p_data.v14anew, 0) + NVL(l_sv1, 0) + NVL(l_rbt, 0);

        -- Note 15 Value (V15NEW - SI) & VAT (V15ANEW - SI)
        SELECT SUM(NVL(b.value, 0)), SUM(NVL(b.vat, 0))
          INTO l_sv, p_data.v15anew
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type         = 'SI'
           AND a.company_id       = p_company_id
           AND a.status           = 'P'
           AND NVL(rebate_flag,0) = 0
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.value, 0)), SUM(NVL(b.vat, 0))
          INTO l_sv1, l_rbt
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type         = 'SI'
           AND a.company_id       = p_company_id
           AND a.status           = 'P'
           AND NVL(rebate_flag,0) = 0
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v15new  := NVL(l_sv, 0) + NVL(l_sv1, 0);
        p_data.v15anew := NVL(p_data.v15anew, 0) + NVL(l_rbt, 0);

        SELECT SUM(rb.amount), SUM(rb.vat) INTO l_sv, l_sv1
          FROM rebate_app rb
         WHERE rb.company_id = p_company_id
           AND rb.rec_type   = 'SI'
           AND rebate_date BETWEEN l_date1 AND l_date2;
        p_data.v15new  := p_data.v15new  + NVL(l_sv, 0);
        p_data.v15anew := p_data.v15anew + NVL(l_sv1, 0);

        -- Note 16 Value (V16NEW - OL) & VAT (V16ANEW - OL)
        SELECT SUM(NVL(b.value, 0)), SUM(NVL(b.vat, 0))
          INTO l_sv, p_data.v16anew
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type         = 'OL'
           AND a.company_id       = p_company_id
           AND a.status           = 'P'
           AND NVL(rebate_flag,0) = 0
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.value, 0)), SUM(NVL(b.vat, 0))
          INTO l_sv1, l_rbt
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type         = 'OL'
           AND a.company_id       = p_company_id
           AND a.status           = 'P'
           AND NVL(rebate_flag,0) = 0
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v16new  := NVL(l_sv, 0) + NVL(l_sv1, 0);
        p_data.v16anew := NVL(p_data.v16anew, 0) + NVL(l_rbt, 0);

        SELECT SUM(rb.amount), SUM(rb.vat) INTO l_sv, l_sv1
          FROM rebate_app rb
         WHERE rb.company_id = p_company_id
           AND rb.rec_type   = 'OL'
           AND rebate_date BETWEEN l_date1 AND l_date2;
        p_data.v16new  := p_data.v16new  + NVL(l_sv, 0);
        p_data.v16anew := p_data.v16anew + NVL(l_sv1, 0);

        -- Note 17 Value (V17NEW - OI) & VAT (V17ANEW - OI)
        SELECT SUM(NVL(b.value, 0)), SUM(NVL(b.vat, 0))
          INTO l_sv, p_data.v17anew
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type         = 'OI'
           AND a.company_id       = p_company_id
           AND a.status           = 'P'
           AND NVL(rebate_flag,0) = 0
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.value, 0)), SUM(NVL(b.vat, 0))
          INTO l_sv1, l_rbt
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id     = b.rec_batch_id
           AND b.product_id       = c.product_id
           AND a.rec_type         = 'OI'
           AND a.company_id       = p_company_id
           AND a.status           = 'P'
           AND NVL(rebate_flag,0) = 0
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v17new  := NVL(l_sv, 0) + NVL(l_sv1, 0);
        p_data.v17anew := NVL(p_data.v17anew, 0) + NVL(l_rbt, 0);

        SELECT SUM(rb.amount), SUM(rb.vat) INTO l_sv, l_sv1
          FROM rebate_app rb
         WHERE rb.company_id = p_company_id
           AND rb.rec_type   = 'OI'
           AND rebate_date BETWEEN l_date1 AND l_date2;
        p_data.v17new  := p_data.v17new  + NVL(l_sv, 0);
        p_data.v17anew := p_data.v17anew + NVL(l_sv1, 0);

        -- Internal V18NEW (TR - included in V23NEW per XML)
        SELECT SUM(NVL(b.value, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'TR'
           AND a.company_id   = p_company_id
           AND a.rec_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'TR'
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v18new := NVL(l_sv, 0) + NVL(l_sv1, 0);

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
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v19new := NVL(l_sv, 0) + NVL(l_sv1, 0);

        SELECT SUM(NVL(b.vat, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND b.rec_type     = 'FR'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.vat, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type    IN ('FR')
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;
        p_data.v18anew := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 19 Value (V20NEW - NR)
        SELECT SUM(NVL(b.value, 0)) + SUM(NVL(b.vat, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND b.rec_type     = 'NR'
           AND a.company_id   = p_company_id
           AND a.rec_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'NR'
           AND a.company_id   = p_company_id
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v20new := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 20 Value (V21NEW - NM)
        SELECT SUM(NVL(b.value, 0)) + SUM(NVL(b.vat, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'NM'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'NM'
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;
        p_data.v21new := NVL(l_sv, 0) + NVL(l_sv1, 0);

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
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;
        p_data.v22new := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 22 Value (V22_NI - NI)
        SELECT SUM(NVL(b.value, 0)) + SUM(NVL(b.vat, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.company_id   = p_company_id
           AND b.rec_type     = 'NI'
           AND a.status       = 'P'
           AND a.rebate_month BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.ass_value, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND a.company_id   = p_company_id
           AND b.product_id   = c.product_id
           AND a.rec_type     = 'NI'
           AND a.status       = 'P'
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v22_ni := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 23 Totals (V23NEW, V23ANEW)
        p_data.v23new  := NVL(p_data.v10new, 0) + NVL(p_data.v11new, 0) + NVL(p_data.v12new, 0)
                        + NVL(p_data.v13new, 0) + NVL(p_data.v14new, 0) + NVL(p_data.v15new, 0)
                        + NVL(p_data.v16new, 0) + NVL(p_data.v17new, 0) + NVL(p_data.v18new, 0)
                        + NVL(p_data.v19new, 0) + NVL(p_data.v20new, 0) + NVL(p_data.v21new, 0)
                        + NVL(p_data.v22new, 0);
        p_data.v23anew := NVL(p_data.v14anew, 0) + NVL(p_data.v15anew, 0) + NVL(p_data.v16anew, 0)
                        + NVL(p_data.v17anew, 0) + NVL(p_data.v18anew, 0);

        -- ====================================================================
        -- PART 5: INCREASING ADJUSTMENTS (Notes 24 - 28)
        -- ====================================================================
        -- Note 24 (V13)
        SELECT SUM(dd.vat) INTO p_data.v13
          FROM vds_app dd
         WHERE dd.vds_date BETWEEN l_date1 AND l_date2
           AND company_id = p_company_id;

        -- Note 25 (V14)
        SELECT SUM(NVL(b.amount, 0)) INTO p_data.v14
          FROM vat_payment_m a, vat_payment_d b
         WHERE a.vp_no     = b.vp_no
           AND b.vat_pt_id = '25'
           AND a.vp_date BETWEEN l_date1 AND l_date2;

        -- Note 26 (V15)
        SELECT SUM(vat2) INTO p_data.v15
          FROM (
                SELECT SUM(NVL(b.vat2, 0)) vat2
                  FROM goods_distribution_m_p a, goods_distribution_d_p b
                 WHERE a.distribution_no = b.distribution_no
                   AND a.company_id      = p_company_id
                   AND status            = 'P'
                   AND a.delivery_date BETWEEN l_date1 AND l_date2
                UNION ALL
                SELECT SUM(NVL(b.vat2, 0)) vat2
                  FROM goods_distribution_m_fg a, goods_distribution_d_fg b
                 WHERE a.distribution_no = b.distribution_no
                   AND a.company_id      = p_company_id
                   AND status            = 'P'
                   AND a.delivery_date BETWEEN l_date1 AND l_date2
               );

        -- Note 27 (V16 & REMARKS_27)
        SELECT SUM(NVL(b.amount, 0)) INTO p_data.v16
          FROM vat_payment_m a, vat_payment_d b
         WHERE a.vp_no      = b.vp_no
           AND b.vat_pt_id  = '27'
           AND a.company_id = p_company_id
           AND a.vp_date BETWEEN l_date1 AND l_date2;

        BEGIN
            SELECT remarks INTO p_data.remarks_27
              FROM vat_payment_m a, vat_payment_d b
             WHERE a.vp_no      = b.vp_no
               AND a.company_id = p_company_id
               AND b.vat_pt_id  = '27'
               AND a.vp_date BETWEEN l_date1 AND l_date2
               AND ROWNUM = 1;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN p_data.remarks_27 := NULL;
        END;

        -- Note 28 Total (V17)
        p_data.v17 := NVL(p_data.v13, 0) + NVL(p_data.v14, 0) + NVL(p_data.v15, 0) + NVL(p_data.v16, 0);

        -- ====================================================================
        -- PART 6: DECREASING ADJUSTMENTS (Notes 29 - 33)
        -- ====================================================================
        -- Note 29 (V18)
        SELECT SUM(tax_certificate_d.vat) INTO p_data.v18
          FROM tax_certificate_m, tax_certificate_d
         WHERE tax_certificate_m.tcm_id     = tax_certificate_d.tcm_id
           AND tax_certificate_m.company_id = p_company_id
           AND tax_certificate_m.tcm_date BETWEEN l_date1 AND l_date2;

        -- Note 30 (v31)
        SELECT SUM(NVL(b.atv, 0)) INTO l_sv
          FROM goods_rec_m_p a, goods_rec_d_p b, prod_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.company_id   = p_company_id
           AND a.status       = 'P'
           AND a.rec_type    IN ('SI', 'OI', 'NI', 'MANUFACTURED')
           AND a.rec_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(NVL(b.atv, 0)) INTO l_sv1
          FROM goods_rec_m_fg a, goods_rec_d_fg b, product_info c
         WHERE a.rec_batch_id = b.rec_batch_id
           AND b.product_id   = c.product_id
           AND a.status       = 'P'
           AND a.company_id   = p_company_id
           AND a.rec_type    IN ('SI', 'OI', 'NI', 'MANUFACTURED')
           AND a.rec_date BETWEEN l_date1 AND l_date2;
        p_data.v31 := NVL(l_sv, 0) + NVL(l_sv1, 0);

        -- Note 31 (V31_A)
        SELECT SUM(NVL(b.vat1, 0)) INTO p_data.v31_a
          FROM return_m a, return_d b
         WHERE a.rtn_id     = b.rtn_id
           AND a.status     = 'P'
           AND a.company_id = p_company_id
           AND a.return_date BETWEEN l_date1 AND l_date2;

        -- Note 32 (V19 & REMARKS_33)
        SELECT SUM(NVL(b.amount, 0)) INTO p_data.v19
          FROM vat_payment_m a, vat_payment_d b
         WHERE a.vp_no     = b.vp_no
           AND b.vat_pt_id = '32'
           AND a.vp_date BETWEEN l_date1 AND l_date2;

        BEGIN
            SELECT remarks INTO p_data.remarks_33
              FROM vat_payment_m a, vat_payment_d b
             WHERE a.vp_no      = b.vp_no
               AND a.company_id = p_company_id
               AND b.vat_pt_id  = '33'
               AND a.vp_date BETWEEN l_date1 AND l_date2
               AND ROWNUM = 1;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN p_data.remarks_33 := NULL;
        END;

        -- Note 33 Total (V22)
        p_data.v22 := NVL(p_data.v18, 0) + NVL(p_data.v31, 0) + NVL(p_data.v31_a, 0) + NVL(p_data.v19, 0);

        -- ====================================================================
        -- PART 7 & PART 8: NET TAX & OLD ACCOUNT CURRENT BALANCE (Notes 34-57)
        -- ====================================================================
        -- Note 38 (V25)
        SELECT SUM(NVL(b.sd, 0)) INTO p_data.v25
          FROM goods_distribution_m a, goods_distribution_d b
         WHERE a.distribution_no = b.distribution_no
           AND a.company_id      = p_company_id
           AND a.delivery_date BETWEEN l_date1 AND l_date2;

        -- Note 39 (V26)
        SELECT SUM(NVL(b.vat, 0)) INTO p_data.v26
          FROM return_m a, return_d b
         WHERE a.rtn_id     = b.rtn_id
           AND a.company_id = p_company_id
           AND a.return_date BETWEEN l_date1 AND l_date2;

        -- Note 40 (V27)
        p_data.v27 := 0;

        -- Notes 41 - 49 & Note 53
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
          INTO p_data.v28, p_data.v42, p_data.v43, p_data.v44, p_data.v45,
               p_data.v46, p_data.v47, p_data.v48, p_data.v49, p_data.v29
          FROM vat_payment_m a, vat_payment_d b
         WHERE a.vp_no      = b.vp_no
           AND a.company_id = p_company_id
           AND b.vat_pt_id IN ('41','42','43','44','45','46','47','48','49','53')
           AND a.vp_date BETWEEN l_date1 AND l_date2;

        -- Note 52 (V24), Note 54 (V52), Note 55 (V53)
        SELECT SUM(CASE WHEN d.vat_pt_id = '52' THEN d.amount END),
               SUM(CASE WHEN d.vat_pt_id = '54' THEN d.amount END),
               SUM(CASE WHEN d.vat_pt_id = '55' THEN d.amount END)
          INTO p_data.v24, p_data.v52, p_data.v53
          FROM vat_payment_m m, vat_payment_d d, vat_payment_issue i
         WHERE m.vp_no      = d.vp_no
           AND i.vat_pt_id  = d.vat_pt_id
           AND d.vat_pt_id IN ('52', '54', '55')
           AND m.vp_date BETWEEN l_date1 AND l_date2;

        -- Note 56 (V54) & Note 57 (V55)
        p_data.v54 := NULL;
        p_data.v55 := NULL;

        -- Derived Net Tax Formulas (Notes 34, 35, 36, 37, 50, 51)
        p_data.v23 := NVL(p_data.v9anew, 0) - NVL(p_data.v23anew, 0) + NVL(p_data.v17, 0) - NVL(p_data.v22, 0);
        p_data.v36 := NVL(p_data.v23, 0) - (NVL(p_data.v24, 0) + NVL(p_data.v54, 0));
        p_data.v37 := NVL(p_data.v9bnew, 0) + NVL(p_data.v25, 0) - NVL(p_data.v26, 0) - NVL(p_data.v27, 0);
        p_data.v38 := NVL(p_data.v37, 0) - NVL(p_data.v29, 0);
        p_data.v50 := NVL(p_data.v36, 0) + NVL(p_data.v28, 0) + NVL(p_data.v43, 0) + NVL(p_data.v44, 0);
        p_data.v51 := NVL(p_data.v38, 0) + NVL(p_data.v29, 0);

        -- ====================================================================
        -- PART 9: TREASURY DEPOSIT SCHEDULE (Notes 58 - 64)
        -- ====================================================================
        SELECT SUM(d.amount) INTO p_data.v58new
          FROM vat_payment_m m, vat_payment_d d, vat_payment_issue i
         WHERE m.id         = d.vp_id
           AND m.company_id = p_company_id
           AND i.vat_pt_id  = d.vat_pt_id
           AND status       = 'P'
           AND m.vp_date BETWEEN l_date1 AND l_date2
           AND d.vat_pt_id  = '201';

        SELECT SUM(d.amount) INTO p_data.v59new
          FROM vat_payment_m m, vat_payment_d d, vat_payment_issue i
         WHERE m.id         = d.vp_id
           AND m.company_id = p_company_id
           AND i.vat_pt_id  = d.vat_pt_id
           AND m.vp_date BETWEEN l_date1 AND l_date2
           AND d.vat_pt_id  = '202';

        SELECT SUM(NVL(b.amount, 0)) INTO p_data.cf_203
          FROM vat_payment_m a, vat_payment_d b
         WHERE a.id         = b.vp_id
           AND a.company_id = p_company_id
           AND b.vat_pt_id  = '203'
           AND a.vp_date BETWEEN l_date1 AND l_date2;

        SELECT SUM(CASE WHEN b.vat_pt_id = '204' THEN NVL(b.amount, 0) END),
               SUM(CASE WHEN b.vat_pt_id = '205' THEN NVL(b.amount, 0) END),
               SUM(CASE WHEN b.vat_pt_id = '206' THEN NVL(b.amount, 0) END),
               SUM(CASE WHEN b.vat_pt_id = '207' THEN NVL(b.amount, 0) END)
          INTO p_data.cf_204, p_data.cf_205, p_data.cf_206, p_data.cf_207
          FROM vat_payment_m a, vat_payment_d b
         WHERE a.vp_no      = b.vp_no
           AND a.company_id = p_company_id
           AND b.vat_pt_id IN ('204', '205', '206', '207')
           AND a.vp_date BETWEEN l_date1 AND l_date2;

        -- ====================================================================
        -- PART 10 & PART 11: CLOSING BALANCE & REFUND (Notes 65 - 68)
        -- ====================================================================
        p_data.v_67nwe := 0;
        p_data.v_68new := 0;
        p_data.v62     := NVL(p_data.v58new, 0) - (NVL(p_data.v50, 0) + NVL(p_data.v_67nwe, 0));
        p_data.v63     := NVL(p_data.v59new, 0) - (NVL(p_data.v51, 0) + NVL(p_data.v_68new, 0));

        -- ====================================================================
        -- PART 12: DECLARATION (EMP_INFO)
        -- ====================================================================
        BEGIN
            SELECT emp_name, emp_desig, phone_no, nid_no, email_no
              INTO p_data.emp_name, p_data.emp_desig, p_data.emp_phone,
                   p_data.emp_nid, p_data.emp_email
              FROM emp_info
             WHERE ROWNUM = 1;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN NULL;
        END;
    END get_report_data;

END pkg_mushak_9_1;
/
