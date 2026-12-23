--Create table Client
Create table Client(
client_id int identity (1,1) primary key,
client_name varchar(30) NOT NULL,
email varchar(30) NOT NULL,
phone varchar(15) NOT NULL,
address varchar(30)NOT NULL
)
select * from Client
--Create table Accounts
Create table Accounts(
account_id int identity (1,1) primary key,
account_name varchar(30) NOT NULL,
client_id int foreign key references Client(client_id),
subscription_date DATE NOT NULL
)
select * from Accounts
--Create table Services
Create table Services(
service_id int identity (1,1) primary key,
service_name varchar(50) NOT NULL,
service_desc varchar(100) NOT NULL
)
select * from Services
--Create table Subscritions
Create table Subscriptions(
subscription_id int identity (1,1) primary key,
service_id int foreign key references Services(service_id),
account_id int foreign key references Accounts(account_id),
subscription_date DATE NOT NULL,
amount decimal(10,2) NOT NULL,
status varchar(1) CHECK (status in ('P', 'N')) NOT NULL
)
select * from subscriptions
--Create table Billing
Create table Billing(
billing_id int identity (1,1) primary key,
subscription_id int foreign key references Subscriptions(subscription_id),
blling_date DATE NOT NULL
)

--Create table Cybersecurity incidents
Create table Cybersecurity_Incidents(
incident_id int identity (1,1) primary key,
account_id int foreign key references Accounts(account_id),
incident_date DATE NOT NULL,
incident_type varchar(20) NOT NULL,
incident_description varchar(100) NOT NULL,
status BIT
)
select * from Cybersecurity_Incidents
--Importing test data to each table 
INSERT INTO Client VALUES ('Tech Corp', 'contact@techcorp.com','555-1234','123 Tech Lane')
INSERT INTO Accounts VALUES ('Main Account',1,'2024-01-15')
INSERT INTO Services VALUES ('CLOSTOR', 'Secure Cloud Storage')
INSERT INTO Subscriptions VALUES (1, 1, '2024-02-15', 100.00, 'P') 
INSERT INTO Billing VALUES (1, '2024-02-15')
INSERT INTO Cybersecurity_Incidents VALUES (1, '2024-02-20', 'DDOS Attack', 'Mitigated DDosAttack', '1') 

--populating table client
INSERT INTO Client (client_name, email, phone, address) VALUES
('Alpha Solutions', 'info@alphasolutions.com', '555-5678', '456 Alpha Road'),
('Beta Industries', 'support@betaind.com', '555-9012', '789 Beta Street'),
('Gamma Enterprises', 'contact@gammaent.com', '555-3456', '321 Gamma Blvd'),
('Delta Systems', 'hello@deltasys.com', '555-7890', '654 Delta Avenue'),
('Epsilon Tech', 'info@epsilontech.com', '555-2345', '987 Epsilon Court'),
('Zeta Innovations', 'contact@zetainnov.com', '555-6789', '159 Zeta Parkway');

--populating table Accounts
INSERT INTO Accounts (account_name, client_id, subscription_date) VALUES
('Tech Backup', 1, '2024-01-20'),
('Alpha Main', 2, '2024-02-01'),
('Beta Main', 3, '2024-03-05'),
('Beta Secondary', 3, '2024-03-10'),
('Gamma HQ', 4, '2024-04-10'),
('Delta Core', 5, '2024-05-12'),
('Epsilon Main', 6, '2024-06-18'),
('Zeta Central', 7, '2024-07-22');

--populating table Services
INSERT INTO Services (service_name, service_desc) VALUES
('VaultSafe', 'Encrypted Data Vault'),
('NetShield', 'Network Security Service'),
('SafeMail', 'Secure Email Hosting'),
('DataGuard', 'Database Protection Service'),
('CyberWatch', '24/7 Cybersecurity Monitoring'),
('FileLock', 'File Encryption and Backup');

--populating table Subscriptions
INSERT INTO Subscriptions (service_id, account_id, subscription_date, amount, status) VALUES
(2, 1, '2024-02-20', 150.00, 'P'),  
(3, 2, '2024-03-01', 200.00, 'P'),  
(4, 3, '2024-03-05', 120.00, 'P'),  
(5, 4, '2024-04-10', 180.00, 'N'),  
(3, 5, '2024-04-15', 220.00, 'P'),  
(1, 5, '2024-04-20', 140.00, 'N'),  
(6, 6, '2024-06-25', 220.00, 'P'),  
(7, 7, '2024-07-30', 140.00, 'P');  

--populating table Billing
INSERT INTO Billing (subscription_id, blling_date) VALUES
(2, '2024-02-20'),
(2, '2024-03-20'),  
(3, '2024-03-01'),
(4, '2024-03-05'),
(5, '2024-04-10'),
(6, '2024-04-15'),
(7, '2024-04-20'),
(8, '2024-06-25'),
(9, '2024-07-30');

--populating table Cybersecurity incidents
INSERT INTO Cybersecurity_Incidents (account_id, incident_date, incident_type, incident_description, status) VALUES
(1, '2024-03-01', 'Malware', 'Cleaned infected systems', 1),
(2, '2024-03-05', 'Phishing', 'Blocked phishing attempt', 1),
(3, '2024-03-15', 'Unauthorized Access', 'Blocked intrusion attempt', 1),
(4, '2024-04-20', 'Data Breach', 'Sensitive data exposed', 0),
(5, '2024-05-10', 'Malware', 'Removed ransomware', 1),
(5, '2024-05-15', 'DDOS Attack', 'Mitigated DDOS Attack', 1),
(6, '2024-06-30', 'Phishing', 'Blocked phishing attempt', 1),
(7, '2024-07-10', 'Malware', 'Cleaned infected systems', 1);


--Creating views

--View 1 Clients and their accounts
create view vw_clientAccounts
AS
Select c.client_name as "Client Name",
a.account_name as "Account Name"
from Client c
JOIN Accounts a 
ON c.client_id = a.client_id
--the purpose of this view is to display the client alongside their account and in windows form
--application it will be used to retrieve and display the list of clients and their account information in
--the user interface

--View 2 Accounts and their services
create view vw_accountServices
AS
select a.account_name as "Account Name",
s.service_id as "Service ID",
s.service_name as "Service Name",
s.service_desc as "Service Description"
from Accounts a
JOIN Subscriptions 
ON a.account_id = Subscriptions.account_id
JOIN Services s 
ON s.service_id = subscriptions.service_id
--The purpse of this view is to show the account along with the service they are subscribed to.
--In windows form interface It will be used to show which account is linked to which service.


--View 3 view to display Billing Information for all subscriptions
create view vw_subscriptionBilling
AS
Select s.subscription_id  as "Subscription ID",
b.billing_id as "Billing ID",
b.blling_date as "Billing Date"
from Subscriptions s
JOIN Billing b 
ON s.subscription_id = b.subscription_id
--The purpose of this view is to show the billing information for for each subscription
--In the Windows form inteface it can be used to show billing records linked to the subscriptions


--View 4 view to display all cybersecurity incidents associated with accounts
create view vw_accountIncidents
AS
Select a.account_id as "Account ID",
a.account_name as "Account name",
c.incident_id as "Incident ID",
c.incident_date as "Incident Date",
c.incident_type as "Incident Type",
c.incident_description as "Incident Description",
status as "Status"
from Accounts a 
JOIN Cybersecurity_Incidents c
on a.account_id = c.account_id
--The purpose of this view is to display the cybersecurity incident details with their associated account

--Check views to make sure they are working correctly
select * from vw_accountIncidents
select * from vw_accountServices
select * from vw_clientAccounts
select * from vw_subscriptionBilling

--Creating Stored procedures

--Procedure1 enter a client
CREATE PROCEDURE usp_enterClient
	@client_name varchar(30),
	@client_email varchar(30),
	@client_phone varchar(30),
	@client_address varchar(30)

AS
BEGIN
	Insert into Client (client_name, email, phone, address)
	VALUES	(@client_name, @client_email, @client_phone, @client_address)
END;


--Execute procedure to add client
EXEC usp_enterClient
    @client_name   = 'John Smith',
    @client_email  = 'john.smith@email.com',
    @client_phone  = '0211234567',
    @client_address = '123 Main Street';
	select * from Client
--The purpose of this procedure is to insert a client into the client table
--In windows form application, this procedure will allow the user to easily enter client details in a form and 
--when submitted, it will insert all the data into the client table
-
--Procedure2 Update an account
CREATE PROCEDURE usp_updateAccount
	@account_id INT,
	@account_name varchar(30) = NULL,
	@subscription_date DATE = NULL

AS
BEGIN

	Set NOCOUNT on;
	update Accounts
	SET
	account_name = COALESCE(@account_name, account_name),
	subscription_date = COALESCE(@subscription_date, subscription_date)
	where account_id = @account_id;
END;

EXEC usp_updateAccount
    @account_id   = 1,
    @account_name = 'UpdatedAccountName';
Select * from Accounts
--The purpose of this procedure is to update the details of an account.
--It will be used in thee windows forms application when the account details need to be updated.
--The user can easily update the details in the form  then submite it and it will alter the details.

--Procedure3 Delete an incident from the ID
CREATE PROCEDURE usp_deleteIncident
	@incident_id INT
AS
BEGIN

	SET NOCOUNT ON;
	DELETE from Cybersecurity_Incidents
	WHERE incident_id = @incident_id
END;
-- Example: Delete a cybersecurity incident using usp_deleteIncident
EXEC usp_deleteIncident
    @incident_id = 5;  
select * from Cybersecurity_Incidents
--This proceudre is used to delete an incident according to its incdentID
--IN the windows form application this proceure will be used when an incident needs
--to be deleted. 
--Triggers

--T1 automaticall update last modified date 
--ADD LastModifiedDate to the accounts table
ALTER TABLE Accounts
ADD LastModifiedDate DATETIME NULL;
--Then run the code
CREATE TRIGGER trg_LastModifiedDate
ON Accounts
AFTER UPDATE
AS
BEGIN 
	UPDATE Accounts
	Set LastModifiedDate = GETDATE() --Set modified date to current date
	From Accounts A INNER JOIN inserted i on A.account_id = i.account_id
END;

--update account to show trigger effect
Update Accounts
SET account_name ='Demoaccount'
where account_id = 1

Select * from Accounts
--The purpose of this trigger is to automatically update the "Lastmodifieddate" field when 
--and account record get updated. In the windows form appication, this trigger will make
--sure the there is always an accurate record when the accounts were last modified

--T2	Preven deletion of a client if they have 1 or more active accounts
CREATE TRIGGER trg_PreventClientDeletion
ON Client
INSTEAD OF DELETE
AS
BEGIN 
	IF EXISTS (
	Select * from Deleted d
	Join Accounts a ON d.client_ID = a.client_id
	)
	BEGIN
	Print('Delete not allowed as there is at least 1 active account associated to the client')
	END
	ELSE 
BEGIN
	Delete c
	FROM Client c
	JOIN deleted d on c.client_id = d.client_id
	END
END;
--The purpose of this is to prevent a client being deleted if they have an acrtive account to 
--keep the refereal integrity. In the windows application, this trigger will help maintain
--data consistency becuase if you try delete a client with an account, the trigger will stop the delete and return a message


--Demonstration of adding a client thats ID does not show up in the acccounts tablem therefore it is allowed to be deleted
--If i chage the "Delete from Client WHERE client_id = 1 then it will give me the error message"
Delete from Client
where client_id = 10

select * from client
select * from Accounts

INSERT INTO Client (client_name, email, phone, address)
VALUES ('Test Client NoAccount', 'noaccount@test.com', '555-0000', '123 Test Lane');





------------------------------------
---------CLIENT PROCEDURES----------
-------------------------------------

select * from Client


-------UPDATE CLIENT-----
CREATE PROCEDURE usp_UpdateClientTable
    @client_id INT,
    @client_name NVARCHAR(100),
    @client_email NVARCHAR(100),
    @client_phone NVARCHAR(20),
    @client_address NVARCHAR(200)
AS
BEGIN
    UPDATE Client
    SET client_name = @client_name,
        email = @client_email,
        phone = @client_phone,
        address = @client_address	
    WHERE client_id = @client_id;
END;
GO


----- DELETE CLIENT-----
CREATE PROCEDURE usp_deleteClientRow
    @client_id INT
AS
BEGIN
    DELETE FROM Client WHERE client_id = @client_id;
END;
GO




------------------------------------
---------ACCOUNT PROCEDURES----------
-------------------------------------
x

-----ADD ACCOUNT-----

CREATE PROCEDURE usp_addAccount
    @account_name VARCHAR(30),
    @client_id INT,
    @subscription_date DATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Accounts (account_name, client_id, subscription_date)
    VALUES (@account_name, @client_id, @subscription_date);
END;
GO
select * from Accounts	

-----DELETE ACCOUNT-----
CREATE PROCEDURE usp_deleteAccount
    @account_id INT
AS
BEGIN
    DELETE FROM Accounts WHERE account_id = @account_id
END;
GO

select * from Services

------------------------------------
---------SERVICE PROCEDURES----------
-------------------------------------

Select * from Services

-----ADD SERVICE-----
Create Procedure usp_addService
	@service_name varchar(20),
	@service_desc varchar(300)
AS
BEGIN
	SET NOCOUNT ON	
	Insert into Services(service_name, service_desc)
	VALUES(@service_name, @service_desc)
END
GO

-----UPDATE SERVICE-----
create procedure usp_updateServices
@service_id INT,
@service_name varchar(30),
@service_desc varchar(300)

AS
BEGIN
	Update Services
	SET service_name = @service_name,
	service_desc = @service_desc
	WHERE service_id = @service_id
END;
GO

-----DELETE SERVICE-----
create procedure usp_deleteService
    @service_id INT
AS
BEGIN
    DELETE FROM Services WHERE service_id = @service_id
END;
GO


-----GET SERVICE FOR EACH ACCOUNT-----
CREATE PROCEDURE usp_getServiceByAccount
    @account_id INT
AS
BEGIN
    SELECT 
        s.subscription_id,      -- needed for delete
        srv.service_name,
        s.subscription_date,
        s.amount,
        s.status
    FROM Subscriptions s
    INNER JOIN Services srv 
        ON s.service_id = srv.service_id
    WHERE s.account_id = @account_id
    ORDER BY s.subscription_date DESC
END


------------------------------------
---------SUBSCRIPTION PROCEDURES----
-------------------------------------

-----ADD SUBSCRIPTION-----
CREATE PROCEDURE usp_addSubscription
    @account_id INT,
    @service_id INT,
    @subscription_date DATE,
    @amount DECIMAL(10,2),
    @status VARCHAR(1)
AS
BEGIN
    INSERT INTO Subscriptions (account_id, service_id, subscription_date, amount, status)
    VALUES (@account_id, @service_id, @subscription_date, @amount, @status)
END
	
-----DELETE SUBSCRIPTION-----


CREATE PROCEDURE usp_deleteSubscriptions
    @subscription_id INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Delete billing first
    DELETE FROM Billing
    WHERE subscription_id = @subscription_id;

    -- Now delete subscription
    DELETE FROM Subscriptions
    WHERE subscription_id = @subscription_id;
END

CREATE PROCEDURE usp_addSubs
    @account_id INT,
    @service_id INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Subscriptions (account_id, service_id)
    VALUES (@account_id, @service_id);
END;

select * from subscriptions

select * from Cybersecurity_Incidents

------------------------------------
---------INCDIDENT PROCEDURES----
-------------------------------------

select * from Cybersecurity_Incidents
-----ADD INCIDENT-----
CREATE PROCEDURE usp_addIncidents
	@account_id INT,
	@incident_date DATETIME,
	@incident_type varchar(20),
	@incident_description varchar(200)
	
AS 
BEGIN
	SET NOCOUNT ON
	INSERT INTO Cybersecurity_Incidents(account_id, incident_date, incident_type, incident_description,)
	VALUES(@account_id, @incident_date, @incident_type, @incident_description)
END;

-----UPDATE INCIDENT-----
CREATE PROCEDURE usp_updateCyberIncident
@incident_id INT,
@account_ID INT,
@incident_date DATETIME = NULL,
@incident_type varchar(20),
@incident_desc varchar(200)
AS
BEGIN
	Update Cybersecurity_Incidents
	SET
	account_id = @account_ID,
	incident_date = @incident_date,
	incident_type = @incident_type,
	incident_description = @incident_desc
	WHERE incident_id = @incident_id
END;
GO


-----DELETE INCIDENT------
Create Procedure usp_deleteIncident
	@incident_id INT
AS
BEGIN
	SET NOCOUNT ON
	Delete From Cybersecurity_Incidents
	WHERE incident_id = @incident_id
END


