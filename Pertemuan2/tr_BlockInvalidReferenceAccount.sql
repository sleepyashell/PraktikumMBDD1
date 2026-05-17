-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE TRIGGER tr_BlockInvalidReferenceAccount
BEFORE INSERT ON transactions
FOR EACH ROW
BEGIN
    DECLARE v_jumlah_akun_tujuan INT;

    IF NEW.transaction_type_id = 2 THEN
        SELECT COUNT(*)
        INTO v_jumlah_akun_tujuan
        FROM accounts
        WHERE account_id = NEW.reference_account;

        IF v_jumlah_akun_tujuan = 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Transaksi dibatalkan: akun tujuan tidak ditemukan.';
        END IF;
    END IF;
END //

DELIMITER ;

INSERT INTO transactions (account_id, transaction_type_id, amount, description, reference_account)
VALUES ('f9341b55-2686-40af-9e1b-2986672efd92', 2, 100.00, 'Tes', 'akun-tujuan-yang-ga-ada');