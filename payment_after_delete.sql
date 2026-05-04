USE sql_invoicing;
DELIMITER $$
DROP trigger if exists payment_after_delete;
CREATE TRIGGER payment_after_delete
	AFTER DELETE on paymentS
    FOR EACH ROW
BEGIN
	UPDATE invoices i
    SET i.payment_total = i.payment_total - OLD.amount
    WHERE i.invoice_id = OLD.invoice_id;
    
     INSERT INTO paymens_audit
    VALUES (OLD.client_id,OLD.date,OLD.amount,'delete',NOW());

END$$

DELIMITER ;