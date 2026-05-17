-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE FUNCTION fn_GetCustomerFinancialSummary(p_customer_id CHAR(36))
RETURNS DECIMAL(18,2)
DETERMINISTIC
BEGIN
    DECLARE v_total_saldo    DECIMAL(18,2) DEFAULT 0;
    DECLARE v_total_pinjaman DECIMAL(18,2) DEFAULT 0;

    SELECT COALESCE(SUM(balance), 0)
    INTO v_total_saldo
    FROM accounts
    WHERE customer_id = p_customer_id;

    SELECT COALESCE(SUM(loan_amount), 0)
    INTO v_total_pinjaman
    FROM loans
    WHERE customer_id = p_customer_id;

    RETURN v_total_saldo + v_total_pinjaman;
END //

DELIMITER ;

SELECT fn_GetCustomerFinancialSummary('1ea5ec60-3f36-4896-af24-13ee03bf06d9') AS ringkasan_finansial;