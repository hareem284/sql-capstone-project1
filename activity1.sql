CREATE TABLE IF NOT EXISTS SALESMAN(
SALESMAN_ID TEXT PRIMARY KEY,
NAME TEXT,
CITY TEXT,
COMISSION TEXT
);
INSERT INTO SALESMAN(SALESMAN_ID,NAME,CITY,COMISSION)
VALUES
  ("5001","James Hoog","New York","0.15"),
  ("5002","Nail Knite","Paris","0.13"),
  ("5005","Pit Alex","London","0.11"),
  ("5006","Mc Lyon","Paris","0.14"),
  ("5007","Paul Adam","Rome","0.13"),
  ("5003","Lauson Hen","San Jose","0.12");


CREATE TABLE IF NOT EXISTS CUSTOMER(
CUSTOMER_ID TEXT,
C_NAME TEXT PRIMARY KEY,
CITY TEXT,
GRADE TEXT,
SALESMAN_ID TEXT
);

INSERT INTO CUSTOMER(CUSTOMER_ID,C_NAME,CITY,GRADE,SALESMAN_ID)
VALUES
  ("5001","James Hoog","New York","0.15","5001"),
  ("3002","nick rimando","New York","100","5001"),
  ("3007","brad davis","New York","200","5001"),
  ("3005","graham zusi","california","200","5002"),
  ("3008","julian green","London","300","5002"),
  ("3004","fabian johnson","Paris","300","5006"),
  ("3009","geoff cameron","berlin","100","5003"),
  ("3003","jozy altidor","moscow","200","5007"),
  ("3001","brad guzan","London","","5005");

CREATE TABLE IF NOT EXISTS ORDERS(
ORD_NO TEXT PRIMARY KEY,
PURCH_AMT INTEGER,
ORD_DATE TEXT,
CUSTOMER_ID TEXT,
SALESMAN_ID TEXT
);
INSERT INTO ORDERS(ORD_NO,PURCH_AMT,ORD_DATE,CUSTOMER_ID,SALESMAN_ID)VALUES
  ("70001","150.5","2012-10-05","3005","5002"),
  ("70009","270.65","2012-09-10","3001","5001"),
  ("70002","65.26","2012-10-05","3002","5003"),
  ("70004","110.5","2012-08-17","3009","5007"),
  ("70007","948.5","2012-09-10","3005","5005"),
  ("70005","2400.6","2012-07-27","3007","5006");

SELECT * FROM ORDERS;
SELECT * FROM SALESMAN;
SELECT * FROM CUSTOMER;

-- Queries

-- Matching customers and salesmen by city
---------------------------------------------------------------------------------------------------------------------
SELECT CUSTOMER.C_NAME AS "CUSTOMER NAME",
SALESMAN.NAME AS "SALESMAN",
SALESMAN.CITY AS "CITY" FROM CUSTOMER
JOIN SALESMAN ON CUSTOMER.CITY=SALESMAN.CITY;
---------------------------------------------------------------------------------------------------------------------

/*LINKING CUSTOMERS TO THEIR SALESMAN*/
---------------------------------------------------------------------------------------------------------------------

SELECT CUSTOMER.C_NAME AS "CUSTOMER NAME",
SALESMAN.NAME AS "SALESMAN"
FROM CUSTOMER
JOIN SALESMAN ON CUSTOMER.SALESMAN_ID=SALESMAN.SALESMAN_ID;
--------------------------------------------------------------------------------------------------------------------

-- Fetching orders where customer's city does not match salesman's city
/*
SELECT Orders.ord_no, Customer.cust_name, Orders.customer_id, Orders.Salesman_id
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id
JOIN Salesman ON Orders.Salesman_id = Salesman.Salesman_id
WHERE Customer.city <> Salesman.city;*/