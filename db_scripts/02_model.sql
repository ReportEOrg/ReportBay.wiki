--
-- Table structure for table `model`
--

DROP TABLE IF EXISTS `model`;

CREATE TABLE `model` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `table_name` varchar(45) DEFAULT NULL,
  `datasource_id` int(11) NOT NULL,
  `type` varchar(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`),
  KEY `FK_datasource_id_idx` (`datasource_id`),
  CONSTRAINT `FK_datasource_id` FOREIGN KEY (`datasource_id`) REFERENCES `datasource` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB ;

-- burn in configuration
INSERT INTO `id_gen` VALUES ('Model_Gen',100);


--
-- Table structure for table `model_query`
--
DROP TABLE IF EXISTS `model_query`;

CREATE TABLE `model_query` (
  `model_id` int(11) NOT NULL,
  `value` text NOT NULL,
  `join_query` text,
  PRIMARY KEY (`model_id`),
  CONSTRAINT `model_id` FOREIGN KEY (`model_id`) REFERENCES `model` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;



--
-- Table structure for table `attribute_mapping`
--

DROP TABLE IF EXISTS `attribute_mapping`;

CREATE TABLE `attribute_mapping` (
  `id` int(11) NOT NULL,
  `alias` varchar(45) NOT NULL,
  `referenced_column` varchar(45) NOT NULL,
  `type_name` varchar(45) NOT NULL,
  `order` int(11) NOT NULL,
  `model_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `alias_model_id_UNIQUE` (`alias`,`model_id`),
  KEY `FK_model_id` (`model_id`),
  CONSTRAINT `FK_model_id` FOREIGN KEY (`model_id`) REFERENCES `model` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

-- burn in configuration
INSERT INTO `id_gen` VALUES ('AttrMapping_Gen',100);