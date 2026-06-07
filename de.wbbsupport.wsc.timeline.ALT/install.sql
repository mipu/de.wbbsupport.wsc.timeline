DROP TABLE IF EXISTS `wcf1_timeline`;
DROP TABLE IF EXISTS `wcf1_timeline_category`;

CREATE TABLE `wcf1_timeline_category` (
	`categoryID` INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
	`categoryName` VARCHAR(255) NOT NULL,
	`displayMode` VARCHAR(10) NOT NULL DEFAULT 'icon',
	`position` INT(10) UNSIGNED NOT NULL DEFAULT 0,
	PRIMARY KEY (`categoryID`),
	KEY `position` (`position`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `wcf1_timeline` (
	`timelineID` INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
	`categoryID` INT(10) UNSIGNED NOT NULL,
	`title` VARCHAR(255) NOT NULL,
	`content` MEDIUMTEXT,
	`iconName` VARCHAR(255),
	`iconColor` VARCHAR(255),
	`badgeColor` VARCHAR(255),
	`date` INT(10) UNSIGNED NOT NULL,
	`isHighlight` TINYINT(1) UNSIGNED NOT NULL DEFAULT 0,
	`hasEmbeddedObjects` TINYINT(1) UNSIGNED NOT NULL DEFAULT 0,
	PRIMARY KEY (`timelineID`),
	KEY `categoryID` (`categoryID`),
	KEY `date` (`date`),
	FOREIGN KEY (`categoryID`) REFERENCES `wcf1_timeline_category` (`categoryID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
