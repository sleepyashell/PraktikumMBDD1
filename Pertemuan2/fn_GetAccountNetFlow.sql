-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE FUNCTION fn_GetAccountNetFlow(p_account_id CHAR(36))
RETURNS DECIMAL(18,2)
DETERMINISTIC
BEGIN
    DECLARE v_total_masuk  DECIMAL(18,2) DEFAULT 0;
    DECLARE v_total_keluar DECIMAL(18,2) DEFAULT 0;

    SELECT COALESCE(SUM(amount), 0)
    INTO v_total_masuk
    FROM transactions
    WHERE account_id = p_account_id
      AND transaction_type_id = 1;

    SELECT COALESCE(SUM(amount), 0)
    INTO v_total_keluar
    FROM transactions
    WHERE account_id = p_account_id
      AND transaction_type_id = 3;

    RETURN v_total_masuk - v_total_keluar;
END //

DELIMITER ;

SELECT fn_GetAccountNetFlow('f9341b55-2686-40af-9e1b-2986672efd92') AS net_flow;