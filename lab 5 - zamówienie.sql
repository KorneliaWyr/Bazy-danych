CREATE TABLE `ORDER` (
  `ORDER_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `ORDER_DATE` date NOT NULL,
  `ORDER_NUMBER` varchar(45) DEFAULT NULL,
  `ORDER_STATUS` int unsigned NOT NULL,
  `EMPLOYEE_ID` int unsigned NOT NULL,
  `CLIENT_ID` int unsigned NOT NULL,
  PRIMARY KEY (`ORDER_ID`),
  KEY `fk_zamowienie_status_zamowienia1_idx` (`ORDER_STATUS`),
  KEY `fk_zamowienie_pracownik1_idx` (`EMPLOYEE_ID`),
  KEY `fk_zamowienie_klient1_idx` (`CLIENT_ID`),
  CONSTRAINT `fk_zamowienie_klient1` FOREIGN KEY (`CLIENT_ID`) REFERENCES `CLIENT` (`CLIENT_ID`),
  CONSTRAINT `fk_zamowienie_pracownik1` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `EMPLOYEE` (`EMPLOYEE_NAME`),
  CONSTRAINT `fk_zamowienie_status_zamowienia1` FOREIGN KEY (`ORDER_STATUS`) REFERENCES `ORDER_STATUS` (`STATUS_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=392 DEFAULT CHARSET=utf8;

select * from `ORDER`;

select *
from `ORDER`
where `ORDER_STATUS` = 5;

select `ORDER_ID`, `ORDER_STATUS`
from `ORDER`
where `CLIENT_ID` IN (1, 3, 5);

select *
from `ORDER`
where month(`ORDER_DATE`) = 6 and 7;

