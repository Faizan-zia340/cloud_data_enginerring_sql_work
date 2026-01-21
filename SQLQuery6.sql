CREATE TABLE sales.activities (
    activity_id INT PRIMARY KEY IDENTITY,
    activity_name VARCHAR (255) NOT NULL,
    activity_date DATE NOT NULL
);

ALTER TABLE sales.activities
ADD description VARCHAR(255);

ALTER TABLE sales.activities
ALTER COLUMN activity_name NVARCHAR(255);


ALTER TABLE sales.activities
DROP COLUMN description;


CREATE TABLE procurement.vendor_groups (
    group_id INT IDENTITY PRIMARY KEY,
    group_name VARCHAR (100) NOT NULL
);


CREATE TABLE sales.activity_log (
    log_id INT PRIMARY KEY IDENTITY(1,1),
    activity_id INT NOT NULL,
    staff_id INT NOT NULL,
    log_description VARCHAR(255),

    FOREIGN KEY (activity_id) REFERENCES sales.activities(activity_id)
);


CREATE TABLE sales.activities (
    activity_id INT PRIMARY KEY IDENTITY,
    activity_name VARCHAR(255) NOT NULL,
    activity_date DATE NOT NULL,
    customer_id INT,

    CONSTRAINT fk_customer_activity
        FOREIGN KEY (customer_id)
        REFERENCES sales.customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
CONSTRAINT fk_customer_activity
    FOREIGN KEY (customer_id)
    REFERENCES sales.customers(customer_id)
    ON DELETE SET NULL;



    CREATE TABLE parent_table (
    parent_id INT PRIMARY KEY,
    parent_name VARCHAR(100)
);

CREATE TABLE child_table (
    child_id INT PRIMARY KEY,
    activity_id INT,      -- foreign key column
    child_name VARCHAR(100),

    CONSTRAINT fk_child_activity
        FOREIGN KEY (activity_id)
        REFERENCES parent_table(parent_id) 

);




CREATE TABLE child_table3 (
    child_id INT PRIMARY KEY,
    activity_id INT,

    CONSTRAINT fk_child3_activity
        FOREIGN KEY (activity_id)
        REFERENCES parent_table(parent_id)
        ON DELETE SET NULL
        ON UPDATE NO ACTION
);



CREATE TABLE child_table2 (
    child_id INT PRIMARY KEY,
    activity_id INT,

    CONSTRAINT fk_child2_activity
        FOREIGN KEY (activity_id)
        REFERENCES parent_table(parent_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
