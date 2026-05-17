-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE TRIGGER tr_EnsureMinimumBalance
BEFORE INSERT ON transactions
FOR EACH ROW
BEGIN
    DECLARE v_saldo_akun    DECIMAL(18,2);
    DECLARE v_saldo_setelah DECIMAL(18,2);

    IF NEW.transaction_type_id IN (2, 3) THEN
        SELECT balance
        INTO v_saldo_akun
        FROM accounts
        WHERE account_id = NEW.account_id;

        SET v_saldo_setelah = v_saldo_akun - NEW.amount;

        IF v_saldo_setelah < 1000.00 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Transaksi dibatalkan: saldo akun setelah transaksi kurang dari 1000.00.';
        END IF;
    END IF;
END //

DELIMITER ;

INSERT INTO transactions (account_id, transaction_type_id, amount, description, reference_account)
VALUES ('f9341b55-2686-40af-9e1b-2986672efd92', 3, 8500.00, 'Tes', NULL);