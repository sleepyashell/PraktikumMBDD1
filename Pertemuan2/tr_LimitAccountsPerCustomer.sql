-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE TRIGGER tr_LimitAccountsPerCustomer
BEFORE INSERT ON accounts
FOR EACH ROW
BEGIN
    DECLARE v_jumlah_akun INT;

    SELECT COUNT(*)
    INTO v_jumlah_akun
    FROM accounts
    WHERE customer_id = NEW.customer_id;

    IF v_jumlah_akun >= 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Penambahan akun dibatalkan: customer sudah memiliki 3 akun.';
    END IF;
END //

DELIMITER ;

INSERT INTO accounts (customer_id, account_number, account_type, balance)
VALUES ('9d78736f-df51-4622-9cb1-c4db88dca2d0', '3333333333', 'credit', 2000.00);