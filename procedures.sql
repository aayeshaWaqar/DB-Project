//CREATE PROCEDURE Statements


//Add a New Booking
CREATE OR REPLACE PROCEDURE add_new_booking (
    p_room_no IN NUMBER,
    p_booking_date IN DATE,
    p_booking_time IN VARCHAR2,
    p_arrival_date IN DATE,
    p_departure_date IN DATE,
    p_est_arrival_time IN VARCHAR2,
    p_est_departure_time IN VARCHAR2,
    p_num_adults IN NUMBER,
    p_num_children IN NUMBER
) AS
BEGIN
    INSERT INTO BOOKING (BOOKING_ID, ROOM_NO, BOOKING_DATE, BOOKING_TIME, ARRIVAL_DATE, DEPARTURE_DATE, EST_ARRIVAL_TIME, EST_DEPARTURE_TIME, NUM_ADULTS, NUM_OF_CHILDREN)
    VALUES (booking_seq.NEXTVAL, p_room_no, p_booking_date, p_booking_time, p_arrival_date, p_departure_date, p_est_arrival_time, p_est_departure_time, p_num_adults, p_num_children);
    COMMIT;
END;


//Update Room Charges
CREATE OR REPLACE PROCEDURE update_room_charge (
    p_invoice_no IN NUMBER,
    p_new_charge IN NUMBER
) AS
BEGIN
    UPDATE BILL
    SET ROOM_CHARGE = p_new_charge
    WHERE INVOICE_NO = p_invoice_no;
    COMMIT;
END;