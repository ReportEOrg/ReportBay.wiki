--
-- Table structure for table `id_gen`
--
DROP TABLE IF EXISTS `id_gen`;

CREATE TABLE `id_gen` (
  `GEN_NAME` varchar(80) NOT NULL DEFAULT '',
  `GEN_VAL` int(11) DEFAULT NULL,
  PRIMARY KEY (`GEN_NAME`)
) ENGINE=InnoDB;