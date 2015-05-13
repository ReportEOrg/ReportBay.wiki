--
-- Table structure for table `report_template`
--

DROP TABLE IF EXISTS `report_template`;

CREATE TABLE `report_template` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` char(1) NOT NULL COMMENT '\"S\" simple ' /* comment truncated */ /*"C" custom - complex and composite template*/,
  `report_display_name` varchar(255) NOT NULL,
  `template_type` char(1) NOT NULL COMMENT '\n\ncartesian chart\n\"B\" bar chart\n\"C\" column chart\n\"L\" line chart\n\"A\" area chart\n\npie chart\n\"P\" pie chart',
  `model_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_report_template_model_idx` (`model_id` ASC),
  CONSTRAINT `fk_report_template_model` FOREIGN KEY (`model_id`) REFERENCES `model` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB;

-- burn in configuration
INSERT INTO `id_gen` VALUES ('ReportTemplate_Gen',100);


--
-- Table structure for table `cartesian_chart_template`
--

DROP TABLE IF EXISTS `cartesian_chart_template`;

CREATE TABLE `cartesian_chart_template`(
  `id` int(11) NOT NULL,
  `title` varchar(255) NULL,
  `legend_ind` tinyint(1) NULL COMMENT 'indicator to show/hide legend',
  `x_axis_ind` tinyint(1) NULL COMMENT 'indicator to show/hide x-axis title',
  `y_axis_ind` tinyint(1) NULL COMMENT 'indicator to show/hide y-axis title',
  `data_label_ind` tinyint(1) NULL COMMENT 'indicator to show/hide data label for series',
  `x_axis_title` varchar(45) NULL,
  `y_axis_title` varchar(45) NULL,
  `model_data_label_field` varchar(45) NULL,
  `model_data_value_field` varchar(45) NULL, 
  `model_series_grp_field` varchar(45) NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_cartesian_chart_template_report_template` FOREIGN KEY (`id`) REFERENCES `report_template` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB;


--
-- Table structure for table `template_series`
--

DROP TABLE IF EXISTS `template_series`;

CREATE TABLE `template_series`(
  `id` int(11) NOT NULL,
  `name` varchar(45) NOT NULL,
  `model_field` varchar(45) NOT NULL,
  `cart_chart_tmpt_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_template_series_cartesian_chart_template_idx` (`cart_chart_tmpt_id` ASC),
  CONSTRAINT `fk_template_series_cartesian_chart_template` FOREIGN KEY (`cart_chart_tmpt_id`) REFERENCES `cartesian_chart_template` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB;

-- burn in configuration
INSERT INTO `id_gen` VALUES ('ReportTemplateSeries_Gen',100);


--
-- Table structure for table `pie_chart_template`
--

DROP TABLE IF EXISTS `pie_chart_template`;

CREATE TABLE `pie_chart_template`(
  `id` int(11) NOT NULL,
  `title` varchar(255) NULL,
  `legend_ind` tinyint(1) NULL COMMENT 'indicator to show/hide legend',
  `data_label_ind` tinyint(1) NULL COMMENT 'indicator to show/hide data label',
  `category_name` varchar(45) NULL,
  `model_category_field` varchar(45) NOT NULL,
  `model_data_field` varchar(45) NOT NULL,
  `data_type_format` char(1) NULL COMMENT 'data type format for pie\nP: percent\nV: value',
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_pie_chart_template_report_template` FOREIGN KEY (`id`) REFERENCES `report_template` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB;

--
-- Table structure for table `report_query`
--

DROP TABLE IF EXISTS `report_query`;

CREATE TABLE `report_query` (
  `id` INT NOT NULL,
  `query` TEXT NOT NULL,
  `datasource_id` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_report_query_datasource_idx` (`datasource_id` ASC),
  CONSTRAINT `fk_report_query_report_template` FOREIGN KEY (`id`) REFERENCES `report_template` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_report_query_datasource` FOREIGN KEY (`datasource_id`) REFERENCES `datasource` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) COMMENT = 'finalized report query for give report template' ENGINE=InnoDB;



--
-- Table structure for table `crosstab_report_template`
--

DROP TABLE IF EXISTS `crosstab_report_template`;

CREATE TABLE `crosstab_report_template` (
  `id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_xtab_template_report_template` FOREIGN KEY (`id`) REFERENCES `report_template` (`id`)
) ENGINE=InnoDB;


--
-- Table structure for table `crosstab_template_details`
--

DROP TABLE IF EXISTS `crosstab_template_details`;

CREATE TABLE `crosstab_template_details` (
  `crosstab_template_id` int(11) NOT NULL,
  `attribute_display_name` varchar(255) DEFAULT NULL,
  `attribute_display_sequence` int(11) DEFAULT NULL,
  `field_type` varchar(255) NOT NULL,
  `group_or_aggregate` varchar(255) DEFAULT NULL,
  `model_attribute_name` varchar(255) NOT NULL,
  `sql_function` varchar(255) NOT NULL,
  `sql_type` varchar(255) DEFAULT NULL,
  KEY `fk_xtab_template_details` (`crosstab_template_id`),
  CONSTRAINT `fk_xtab_template_details_xtab_template` FOREIGN KEY (`crosstab_template_id`) REFERENCES `crosstab_report_template` (`id`)
) ENGINE=InnoDB;

