-- Nama	: Syuraih Umar Khotthob
-- NIM	: 24060124130092
-- Lab	: D1

USE bankdb;

DELIMITER //

CREATE TRIGGER tr_CheckMinimumLoanAmount_BeforeInsert
BEFORE INSERT ON loans
FOR EACH ROW
BEGIN
    IF NEW.loan_amount < 100.00 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Penambahan pinjaman dibatalkan: loan_amount minimal 100.00.';
    END IF;
END //

DELIMITER ;

INSERT INTO loans (customer_id, loan_amount, interest_rate, loan_terms_months, start_date, end_date, status)
VALUES ('0bedb8d0-0c5a-48a9-bae1-5b1fbecf4a10', 50.00, 5, 12, '2024-01-01', '2025-01-01', 'active');