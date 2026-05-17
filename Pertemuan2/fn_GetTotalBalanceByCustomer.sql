-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE FUNCTION fn_GetTotalBalanceByCustomer(p_customer_id CHAR(36))
RETURNS DECIMAL(18,2)
DETERMINISTIC
BEGIN
    DECLARE v_total_saldo DECIMAL(18,2);

    SELECT SUM(balance)
    INTO v_total_saldo
    FROM accounts
    WHERE customer_id = p_customer_id;

    IF v_total_saldo IS NULL THEN
        SET v_total_saldo = 0;
    END IF;

    RETURN v_total_saldo;
END //

DELIMITER ;

SELECT fn_GetTotalBalanceByCustomer('1ea5ec60-3f36-4896-af24-13ee03bf06d9') AS total_saldo;