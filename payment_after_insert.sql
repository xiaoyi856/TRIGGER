USE sql_invoicing;
DELIMITER $$
CREATE TRIGGER payments_after_insert
	AFTER INSERT ON payments
    FOR EACH ROW
BEGIN 
	UPDATE invoices i
    SET payment_total = payment_total + NEW.amount
    WHERE i.invoice_id = invoice_id;
    
    INSERT INTO paymens_audit
    VALUES (NEW.client_id,NEW_date,NEW.amount,'insert',NOW());

END $$

DELIMITER ;