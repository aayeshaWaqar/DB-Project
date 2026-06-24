//VIEW 1: Guest Booking Details
CREATE VIEW view_guest_booking AS
SELECT 
    g.GUEST_ID, g.FIRST_NAME, g.LAST_NAME, 
    b.BOOKING_ID, b.BOOKING_DATE, b.ARRIVAL_DATE, b.DEPARTURE_DATE,
    r.ROOM_NO, 
    rt.ROOM_TYPE, rt.ROOM_DESC
FROM 
    GUEST g
JOIN 
    BOOKING_GUEST bg ON g.GUEST_ID = bg.GUEST_ID
JOIN 
    BOOKING b ON bg.BOOKING_ID = b.BOOKING_ID
JOIN 
    ROOM r ON b.ROOM_NO = r.ROOM_NO
JOIN 
    ROOMTYPE rt ON r.ROOM_TYPE = rt.ROOM_TYPE;



//VIEW 2: Employee Role Salary Overview
CREATE VIEW EmployeeRoleSalaryOverview AS
SELECT 
    e.EMPLOYEE_ID,
    e.FIRST_NAME AS Employee_First_Name,
    e.LAST_NAME AS Employee_Last_Name,
    e.GENDER AS Employee_Gender,
    e.PHONE_NO AS Employee_Phone,
    e.EMAIL AS Employee_Email,
    e.SALARY AS Employee_Salary,
    r.ROLE_TITLE,
    r.ROLE_DESC
FROM 
    EMPLOYEE e
JOIN 
    EMPLOYEE_ROLE er ON e.EMPLOYEE_ID = er.EMPLOYEE_ID
JOIN 
    ROLE r ON er.ROLE_ID = r.ROLE_ID;