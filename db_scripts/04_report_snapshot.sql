--
-- Table structure for table `report_snap_shot`
--

DROP TABLE IF EXISTS `report_snap_shot`;

CREATE TABLE `report_snap_shot` (
  `id` INT(11) NOT NULL,
  `creation_date` DATETIME NOT NULL,
  `template_id` INT(11)  NOT NULL,
  `template_type` CHAR NOT NULL,
  `report_name` VARCHAR(255) NOT NULL,
  `snap_shot` BLOB NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;
  
-- burn in configuration
insert into id_gen (GEN_NAME, GEN_VAL) values ('ReportSnapShot_Gen', 100);