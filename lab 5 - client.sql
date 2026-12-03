CREATE TABLE `CLIENT` (
  `CLIENT_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `IS_COMPANY` tinyint NOT NULL DEFAULT '0',
  `TAX_IDENTIFIER` varchar(15) DEFAULT NULL,
  `FULL_NAME` varchar(255) NOT NULL,
  `SHORT_NAME` varchar(45) NOT NULL,
  PRIMARY KEY (`CLIENT_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8;

select *
from `CLIENT`
where `SHORT_NAME` like '%eco'
and `IS_COMPANY` = 1;

select *
from `CLIENT`
where `TAX_IDENTIFIER` is not null
order by `SHORT_NAME` asc;