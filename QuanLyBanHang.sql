create database QuanLyBanHang;
use QuanLyBanhang;
create table Customer(
cID int auto_increment primary key,
cName varchar(50) not null,
cAge int check(cAge >= 0)
);
create table `Order`(
oID int auto_increment primary key,
cID int,
oDate date,
oTotalPrice DECIMAL(12,2) CHECK (oTotalPrice >= 0),
FOREIGN KEY (cID) REFERENCES Customer(cID)
);
CREATE TABLE OrderDetail (
    oID INT,
    pID INT,
    odQTY INT CHECK (odQTY > 0),
    PRIMARY KEY (oID, pID),
    FOREIGN KEY (oID) REFERENCES `Order`(oID),
    FOREIGN KEY (pID) REFERENCES Product(pID)
);
CREATE TABLE Product (
    pID INT PRIMARY KEY AUTO_INCREMENT,
    pName VARCHAR(100) NOT NULL,
    pPrice DECIMAL(10,2) CHECK (pPrice >= 0)
);
