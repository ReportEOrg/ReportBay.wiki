--
-- Table structure for table `database_type`
--
DROP TABLE IF EXISTS `database_type`;

CREATE TABLE `database_type` (
  `id` int(11) NOT NULL,
  `name` varchar(45) NOT NULL,
  `family` varchar(45) NOT NULL,
  `url_pattern` varchar(45) NOT NULL,
  `driver_name` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

-- burn in configuration
INSERT INTO `database_type` VALUES (1,'MySQL 5.1','MySQL','jdbc:mysql://%s:%s/%s','com.mysql.jdbc.Driver');
INSERT INTO `id_gen` VALUES ('DbType_Gen',100);

--
-- Table structure for table `datasource`
--
DROP TABLE IF EXISTS `datasource`;

CREATE TABLE `datasource` (
  `id` int(11) NOT NULL,
  `name` varchar(45) NOT NULL,
  `description` text DEFAULT NULL,
  `db_type` int(11) NOT NULL,
  `hostname` varchar(45) NOT NULL,
  `port` varchar(45) NOT NULL,
  `username` varchar(45) NOT NULL,
  `password` varchar(45) DEFAULT NULL,
  `schema_name` varchar(45) NOT NULL,
  `url` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`),
  KEY `db_type_idx` (`db_type`),
  CONSTRAINT `FK_db_type` FOREIGN KEY (`db_type`) REFERENCES `database_type` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

-- burn in configuration
INSERT INTO `id_gen` VALUES ('Datasource_Gen',100);