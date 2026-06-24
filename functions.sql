//CREATE FUNCTION Statements


//Calculate Total Bill Amount
CREATE OR REPLACE FUNCTION calculate_total_bill (p_invoice_no IN NUMBER) 
RETURN NUMBER IS
    total_amount NUMBER;
BEGIN
    SELECT ROOM_CHARGE + ROOM_SERVICE + RESTAURANT_CHARGES + BAR_CHARGES + MISC_CHARGES 
    INTO total_amount
    FROM BILL
    WHERE INVOICE_NO = p_invoice_no;
    RETURN total_amount;
END;



//Get Guest's Full Name
CREATE OR REPLACE FUNCTION get_guest_full_name (p_guest_id IN NUMBER) 
RETURN VARCHAR2 IS
    full_name VARCHAR2(50);
BEGIN
    SELECT FIRST_NAME || ' ' || LAST_NAME 
    INTO full_name
    FROM GUEST
    WHERE GUEST_ID = p_guest_id;
    RETURN full_name;
END;