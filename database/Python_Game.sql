CREATE TABLE `Locations` (
  `ID` integer PRIMARY KEY,
  `name` varchar(16),
  `description` varchar(255),
  `enemyBucket` int
);

CREATE TABLE `Location_Paths` (
  `Location_ID` int,
  `Destination_ID` int,
  PRIMARY KEY (`Location_ID`, `Destination_ID`)
);

CREATE TABLE `Enemies` (
  `ID` int PRIMARY KEY,
  `name` varchar(16),
  `description` varchar(256),
  `Strength` int NOT NULL,
  `Cunning` int NOT NULL,
  `Insight` int NOT NULL,
  `hit_points` int NOT NULL
);

CREATE TABLE `abilites` (
  `ID` int PRIMARY KEY,
  `name` varchar(255),
  `description` varchar(255),
  `cost` int,
  `damage` int
);

CREATE TABLE `abilityTargets` (
  `abilityID` int,
  `targetID` int,
  PRIMARY KEY (`abilityID`, `targetID`)
);

CREATE TABLE `target_types` (
  `ID` int PRIMARY KEY,
  `name` varchar(255)
);

CREATE TABLE `enemy_abilities` (
  `Enemy_ID` int,
  `abilities_ID` int,
  PRIMARY KEY (`Enemy_ID`, `abilities_ID`)
);

CREATE TABLE `effects` (
  `ID` int PRIMARY KEY,
  `effect` varchar(255)
);

CREATE TABLE `ability_effects` (
  `Ability_ID` int,
  `Effects_ID` int,
  PRIMARY KEY (`Ability_ID`, `Effects_ID`)
);

CREATE TABLE `Items` (
  `ID` int PRIMARY KEY,
  `name` varchar(255),
  `description` varchar(255),
  `rarity_ID` int NOT NULL,
  `item_type_ID` int NOT NULL
);

CREATE TABLE `Weapons` (
  `Weapon_ID` int PRIMARY KEY,
  `Min_Damage` int,
  `Max_Damage` int
);

CREATE TABLE `Armour` (
  `Armour_ID` int PRIMARY KEY,
  `Armour_Value` int
);

CREATE TABLE `Attributes` (
  `ID` int PRIMARY KEY,
  `name` varchar(255)
);

CREATE TABLE `Item_Bonuses` (
  `Item_ID` int,
  `attribute_id` int,
  `bonus` int,
  PRIMARY KEY (`attribute_id`, `Item_ID`)
);

CREATE TABLE `rarity` (
  `ID` int PRIMARY KEY,
  `name` varchar(255)
);

CREATE TABLE `Character` (
  `ID` int PRIMARY KEY,
  `name` varchar(255),
  `strength` int NOT NULL,
  `Cunning` int NOT NULL,
  `Insight` int NOT NULL,
  `Hit_Points` int NOT NULL
);

CREATE TABLE `Chracter_abilities` (
  `Character_ID` int,
  `Ability_ID` int,
  PRIMARY KEY (`Ability_ID`, `Character_ID`)
);

CREATE TABLE `Character_Inventory` (
  `Character_ID` int,
  `Item_ID` int,
  `quantity` int,
  PRIMARY KEY (`Character_ID`, `Item_ID`)
);

CREATE TABLE `bucketEnemyContents` (
  `bucketID` int,
  `enemyID` int,
  `weight` float,
  PRIMARY KEY (`enemyID`, `bucketID`)
);

CREATE TABLE `buckets` (
  `ID` int PRIMARY KEY,
  `name` varchar(255),
  `description` varchar(255)
);

CREATE TABLE `lootBuckets` (
  `ID` int PRIMARY KEY,
  `name` varchar(255),
  `description` varchar(255)
);

CREATE TABLE `lootBucketContents` (
  `lootBucketID` int,
  `itemID` int,
  `weight` int NOT NULL,
  PRIMARY KEY (`itemID`, `lootBucketID`)
);

CREATE TABLE `enemyLootBuckets` (
  `enemyID` int,
  `bucketID` int,
  PRIMARY KEY (`enemyID`, `bucketID`)
);

CREATE TABLE `characterEquipment` (
  `Character_ID` int,
  `Item_ID` int NOT NULL,
  `Equipment_Slot_ID` int,
  PRIMARY KEY (`Character_ID`, `Equipment_Slot_ID`)
);

CREATE TABLE `Equipment_Slots` (
  `ID` int PRIMARY KEY,
  `name` varchar(255)
);

CREATE TABLE `itemEffects` (
  `itemID` int,
  `effectsID` int,
  PRIMARY KEY (`itemID`, `effectsID`)
);

CREATE TABLE `itemTargets` (
  `Item_ID` int,
  `Target_ID` int,
  PRIMARY KEY (`Item_ID`, `Target_ID`)
);

CREATE TABLE `Item_Types` (
  `ID` int PRIMARY KEY,
  `name` varchar(255),
  `usable` boolean,
  `equippable` boolean,
  `stackable` boolean
);

ALTER TABLE `Locations` ADD FOREIGN KEY (`enemyBucket`) REFERENCES `buckets` (`ID`);

ALTER TABLE `Location_Paths` ADD FOREIGN KEY (`Location_ID`) REFERENCES `Locations` (`ID`);

ALTER TABLE `Location_Paths` ADD FOREIGN KEY (`Destination_ID`) REFERENCES `Locations` (`ID`);

ALTER TABLE `abilityTargets` ADD FOREIGN KEY (`abilityID`) REFERENCES `abilites` (`ID`);

ALTER TABLE `abilityTargets` ADD FOREIGN KEY (`targetID`) REFERENCES `target_types` (`ID`);

ALTER TABLE `enemy_abilities` ADD FOREIGN KEY (`Enemy_ID`) REFERENCES `Enemies` (`ID`);

ALTER TABLE `enemy_abilities` ADD FOREIGN KEY (`abilities_ID`) REFERENCES `abilites` (`ID`);

ALTER TABLE `ability_effects` ADD FOREIGN KEY (`Ability_ID`) REFERENCES `abilites` (`ID`);

ALTER TABLE `ability_effects` ADD FOREIGN KEY (`Effects_ID`) REFERENCES `effects` (`ID`);

ALTER TABLE `Items` ADD FOREIGN KEY (`rarity_ID`) REFERENCES `rarity` (`ID`);

ALTER TABLE `Items` ADD FOREIGN KEY (`item_type_ID`) REFERENCES `Item_Types` (`ID`);

ALTER TABLE `Weapons` ADD FOREIGN KEY (`Weapon_ID`) REFERENCES `Items` (`ID`);

ALTER TABLE `Armour` ADD FOREIGN KEY (`Armour_ID`) REFERENCES `Items` (`ID`);

ALTER TABLE `Item_Bonuses` ADD FOREIGN KEY (`Item_ID`) REFERENCES `Items` (`ID`);

ALTER TABLE `Item_Bonuses` ADD FOREIGN KEY (`attribute_id`) REFERENCES `Attributes` (`ID`);

ALTER TABLE `Chracter_abilities` ADD FOREIGN KEY (`Character_ID`) REFERENCES `Character` (`ID`);

ALTER TABLE `Chracter_abilities` ADD FOREIGN KEY (`Ability_ID`) REFERENCES `abilites` (`ID`);

ALTER TABLE `Character_Inventory` ADD FOREIGN KEY (`Character_ID`) REFERENCES `Character` (`ID`);

ALTER TABLE `Character_Inventory` ADD FOREIGN KEY (`Item_ID`) REFERENCES `Items` (`ID`);

ALTER TABLE `bucketEnemyContents` ADD FOREIGN KEY (`bucketID`) REFERENCES `buckets` (`ID`);

ALTER TABLE `bucketEnemyContents` ADD FOREIGN KEY (`enemyID`) REFERENCES `Enemies` (`ID`);

ALTER TABLE `lootBucketContents` ADD FOREIGN KEY (`lootBucketID`) REFERENCES `lootBuckets` (`ID`);

ALTER TABLE `lootBucketContents` ADD FOREIGN KEY (`itemID`) REFERENCES `Items` (`ID`);

ALTER TABLE `enemyLootBuckets` ADD FOREIGN KEY (`enemyID`) REFERENCES `Enemies` (`ID`);

ALTER TABLE `enemyLootBuckets` ADD FOREIGN KEY (`bucketID`) REFERENCES `lootBuckets` (`ID`);

ALTER TABLE `characterEquipment` ADD FOREIGN KEY (`Character_ID`) REFERENCES `Character` (`ID`);

ALTER TABLE `characterEquipment` ADD FOREIGN KEY (`Item_ID`) REFERENCES `Items` (`ID`);

ALTER TABLE `characterEquipment` ADD FOREIGN KEY (`Equipment_Slot_ID`) REFERENCES `Equipment_Slots` (`ID`);

ALTER TABLE `itemEffects` ADD FOREIGN KEY (`itemID`) REFERENCES `Items` (`ID`);

ALTER TABLE `itemEffects` ADD FOREIGN KEY (`effectsID`) REFERENCES `effects` (`ID`);

ALTER TABLE `itemTargets` ADD FOREIGN KEY (`Item_ID`) REFERENCES `Items` (`ID`);

ALTER TABLE `itemTargets` ADD FOREIGN KEY (`Target_ID`) REFERENCES `target_types` (`ID`);
