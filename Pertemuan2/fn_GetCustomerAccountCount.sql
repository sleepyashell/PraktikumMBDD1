-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE FUNCTION fn_GetCustomerAccountCount(p_customer_id CHAR(36))
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_jumlah_akun INT;

    SELECT COUNT(*)
    INTO v_jumlah_akun
    FROM accounts
    WHERE customer_id = p_customer_id;

    RETURN v_jumlah_akun;
END //

DELIMITER ;

SELECT fn_GetCustomerAccountCount('1ea5ec60-3f36-4896-af24-13ee03bf06d9') AS jumlah_akun;