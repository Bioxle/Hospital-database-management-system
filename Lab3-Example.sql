create database lab3_example;

use lab3_example;


create table Patient(
    IID int not null,
    CIN varchar(50),
    Name varchar(50),
    Sex varchar(50),
    Birth varchar(50),
    Blood_group varchar(50),
    Phone varchar(50),
    primary key (IID)
);

create table clinical_activity(
    CAID int not null,
    Time time,
    Date date,
    primary key (CAID)
);

create table Appointment(
    CAID int not null,
    Reason varchar(50),
    Status varchar(50),
    primary key (CAID),
    foreign key (CAID) references clinical_activity(CAID)
);

create table departments(
    DEP_ID int not null,
    Name varchar(50),
    Specialty varchar(50),
    primary key (DEP_ID)
);

create table hospital(
    HID int not null,
    Name varchar(50),
    City varchar(50),
    Region varchar(50),
    primary key (HID)
);

alter table clinical_activity
    add column (has_iid int not null),
    add column (occurs_dep_id int not null),
    add foreign key (occurs_dep_id) references departments(DEP_ID),
    add foreign key (has_iid) references Patient(IID);


alter table departments
    add column (belongs_hid int not null),
    add foreign key (belongs_hid) references hospital(HID);


insert into patient
    values (1, 'AB123', 'Douaa Bouayadi', 'female', 16/09/2006, 'A', '012345678'),
	   (2, 'AA123', 'Amine Abdellaoui', 'male', 20/11/2006, 'AB', '011111111');

insert into hospital
    values (1, 'UM6P Hospital', 'Benguerir', 'Marrakech-Safi'),
    (2, 'Sheikh Zaid', 'Rabat', 'Rabat-Salé-Kénitra'),
    (3, 'Akdital', 'Casablanca', 'Casablanca-Settat');

insert into departments
    values (1, 'Ophthalmology', 'Eye care', 1),
           (2, 'Pulmonology', 'Respiratory System', 3),
           (3, 'Oncology', 'Cancer treatment', 2),
           (4, 'Radiology', 'Medical imaging', 1);

insert into clinical_activity
values (1, '15:00:00', '2025-11-18', 2, 4),
    (2, '16:30:00', '2025-11-20', 2, 2),
    (3, '12:00:00', '2025-12-10', 1, 1);

insert into Appointment
values (1, 'Chest scan', 'Scheduled'),
       (2, 'Lung treatment', 'Scheduled'),
       (3, 'Eye treatment', 'Scheduled');


SELECT Name
FROM Patient
WHERE IID IN (
    SELECT has_iid
    FROM clinical_activity
    WHERE occurs_dep_id IN (
        SELECT dep_id
        FROM departments
        WHERE belongs_hid IN (
            SELECT hid
            FROM hospital
            WHERE City = 'Benguerir'
        )
    )
);
