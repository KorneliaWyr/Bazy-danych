CREATE TABLE `EMPLOYEE` (
  `EMPLOYEE_NAME` int unsigned NOT NULL AUTO_INCREMENT,
  `FIRST_NAME` varchar(45) NOT NULL,
  `LAST_NAME` varchar(45) NOT NULL,
  `pensja` decimal(7,2) DEFAULT NULL,
  `BIRTH_DATE` date NOT NULL,
  `DATE_OF_EMPLOYMENT` date NOT NULL,
  `DEPARTMENT_ID` int unsigned NOT NULL,
  `JOB_POSITION_ID` int NOT NULL,
  PRIMARY KEY (`EMPLOYEE_NAME`),
  KEY `fk_pracownik_dzial1_idx` (`DEPARTMENT_ID`),
  KEY `fk_EMPLOYEE_JOB_POSITION1_idx` (`JOB_POSITION_ID`),
  CONSTRAINT `fk_EMPLOYEE_JOB_POSITION1` FOREIGN KEY (`JOB_POSITION_ID`) REFERENCES `JOB_POSITION` (`JOB_POSITION_ID`),
  CONSTRAINT `fk_pracownik_dzial1` FOREIGN KEY (`DEPARTMENT_ID`) REFERENCES `DEPARTMENT` (`DEPARTMENT_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8 COMMENT='		';

select *
from `EMPLOYEE`
where `FIRST_NAME` = 'Agnieszka'
AND `pensja` = 3900;

select *
from `EMPLOYEE`
where `pensja` between 5000 and 7000;

select *
from `EMPLOYEE`
order by `BIRTH_DATE` ASC
limit 5;

select distinct `FIRST_NAME`
from `EMPLOYEE`;

select concat(`FIRST_NAME`,' ', `LAST_NAME`) As 'imię - nazwisko'
from `EMPLOYEE`
where `LAST_NAME` LIKE 'Ko%';

select `LAST_NAME`, `pensja`
from `EMPLOYEE`
where `DATE_OF_EMPLOYMENT` between 2010 and 2014;