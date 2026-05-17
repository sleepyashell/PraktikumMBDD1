-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE FUNCTION fn_GetActiveLoanCount()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_jumlah_aktif INT;

    SELECT COUNT(*)
    INTO v_jumlah_aktif
    FROM loans
    WHERE status = 'active';

    RETURN v_jumlah_aktif;
END //

DELIMITER ;

SELECT fn_GetActiveLoanCount() AS jumlah_pinjaman_aktif;