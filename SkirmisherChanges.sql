------------------------------
-- Mongolia Changes
------------------------------
INSERT INTO UnitPromotions
	(Type, Description, Help, PediaType, PediaEntry, Sound, CannotBeChosen, OrderPriority, FlagPromoOrder, IconAtlas, PortraitIndex)
VALUES
	('PROMOTION_MONGOL_TERROR', 'TXT_KEY_PROMOTION_MONGOL_TERROR', 'TXT_KEY_PROMOTION_MONGOL_TERROR_HELP', 'PEDIA_ATTRIBUTES', 'TXT_KEY_PROMOTION_MONGOL_TERROR', 'AS2D_IF_LEVELUP', 1, 788, 788, 'PROMOTION_ATLAS_VP_02', 63);

DELETE FROM Trait_FreePromotionUnitClass
WHERE TraitType = 'TRAIT_TERROR';

INSERT INTO Trait_FreePromotionUnitClass
	(TraitType, UnitClassType, PromotionType)
SELECT
	'TRAIT_TERROR', Type, 'PROMOTION_MONGOL_TERROR'
FROM UnitClasses
WHERE DefaultUnit IN (
	SELECT Type FROM Units WHERE IsMounted = 1
);

INSERT INTO Trait_FreePromotionUnitClass
	(TraitType, UnitClassType, PromotionType)
SELECT
	'TRAIT_TERROR', Type, 'PROMOTION_ENVELOPMENT'
FROM UnitClasses
WHERE DefaultUnit IN (
	SELECT Type FROM Units WHERE IsMounted = 1
);

UPDATE UnitPromotions SET MovesChange = 1 WHERE Type = 'PROMOTION_MONGOL_TERROR';

UPDATE Language_en_US
SET Text = 'Mounted Ranged Units gain +1 [ICON_MOVES] Movement and the [COLOR_POSITIVE_TEXT]Envelopment[ENDCOLOR] Promotion. When you [ICON_PIRATE] Bully a City-State, gain an instant boost of [ICON_PRODUCTION] Production and [ICON_RESEARCH] Science in the [ICON_CAPITAL] Capital equal to 25% of the [ICON_GOLD] Gold received.'
WHERE Tag = 'TXT_KEY_TRAIT_TERROR';

INSERT INTO Language_en_US
	(Tag, Text)
VALUES
	('TXT_KEY_PROMOTION_MONGOL_TERROR', 'Mongol Terror'),
	('TXT_KEY_PROMOTION_MONGOL_TERROR_HELP', '+1 [ICON_MOVES] Movement.');

------------------------------
-- Skirmisher Line Changes
------------------------------
INSERT INTO UnitPromotions
	(Type, Description, Help, Sound, RangedDefenseMod, ExtraAttacks, LostWithUpgrade, CannotBeChosen, PortraitIndex, IconAtlas, PediaType, PediaEntry)
VALUES
	('PROMOTION_SKIRMISHER_DOCTRINE_2', 'TXT_KEY_PROMOTION_SKIRMISHER_DOCTRINE_2', 'TXT_KEY_PROMOTION_SKIRMISHER_DOCTRINE_2_HELP', 'AS2D_IF_LEVELUP', 50, 1, 1, 1, 44, 'PROMOTION_ATLAS_VP_06', 'PEDIA_RANGED', 'TXT_KEY_PROMOTION_SKIRMISHER_DOCTRINE_2');

INSERT INTO Language_en_US
	(Tag, Text)
VALUES
	('TXT_KEY_PROMOTION_SKIRMISHER_DOCTRINE_2', 'Skirmisher Doctrine'),
	('TXT_KEY_PROMOTION_SKIRMISHER_DOCTRINE_2_HELP', '+1 [ICON_WAR] Attack.[NEWLINE]+50% [ICON_STRENGTH] Combat Strength when defending against [COLOR_POSITIVE_TEXT]Ranged Attacks[ENDCOLOR].');

DELETE FROM Unit_FreePromotions WHERE PromotionType = 'PROMOTION_SKIRMISHER_DOCTRINE';

-- Too strong with this
DELETE FROM Unit_FreePromotions WHERE UnitType = 'UNIT_INDIAN_WARELEPHANT' AND PromotionType = 'PROMOTION_STALWART';

INSERT INTO Unit_FreePromotions
	(UnitType, PromotionType)
SELECT
	Type, 'PROMOTION_SKIRMISHER_DOCTRINE_2'
FROM Units
WHERE IsMounted = 1 AND "Range" > 0; -- defend against modder stupidity

INSERT INTO Unit_FreePromotions
	(UnitType, PromotionType)
SELECT
	Type, 'PROMOTION_ARMOR_PLATING_1'
FROM Units
WHERE Class IN (
	'UNITCLASS_ANTI_TANK_GUN',
	'UNITCLASS_HELICOPTER_GUNSHIP'
);

-- Horses don't get armor plating
DELETE FROM Unit_FreePromotions
WHERE UnitType = 'UNIT_HASHEMITE_RAIDER' AND PromotionType = 'PROMOTION_ARMOR_PLATING_1';

CREATE TEMP TABLE Unit_Stats (
	UnitType TEXT,
	Combat INTEGER,
	RangedCombat INTEGER,
	Moves INTEGER
);

INSERT INTO Unit_Stats
	(UnitType, Combat, RangedCombat, Moves)
VALUES
	('UNIT_CHARIOT_ARCHER', 6, 6, 4),
	('UNIT_EGYPTIAN_WARCHARIOT', 7, 7, 4),
	('UNIT_CD_CURARE_DART', 6, 8, 2),
	('UNIT_CD_GOLEYO', 9, 5, 3),
	('UNIT_CLINUIT_QAMUTIIK', 6, 5, 3),
--
	('UNIT_MONGOLIAN_KESHIK', 9, 8, 4),
	('UNIT_SCYTHED_CHARIOT', 10, 8, 4),
	('UNIT_HUN_HORSE_ARCHER', 10, 9, 4),
	('UNIT_IA_YUEZHI', 10, 9, 4),
	('UNIT_SAKA', 9, 10, 4),
	('UNIT_JAVELIN_RIDER', 9, 10, 4),
--
	('UNIT_HEAVY_SKIRMISHER', 16, 13, 4),
	('UNIT_ARABIAN_CAMELARCHER', 18, 14, 4),
	('UNIT_PANCERNY', 18, 14, 4),
	('UNIT_CD_STRADIOTI', 17, 14, 4),
	('UNIT_MANCHU_NIRU', 16, 15, 4),
--
	('UNIT_CUIRASSIER', 21, 18, 4),
	('UNIT_AUSTRIAN_HUSSAR', 23, 19, 4),
	('UNIT_SWEDISH_HAKKAPELIITTA', 22, 20, 4),
	('UNIT_OROMO_CAVALRY', 23, 20, 4),
	('UNIT_INDIAN_WARELEPHANT', 26, 22, 3),
	('UNIT_CD_BOLAS_RIDER', 23, 20, 4),
	('UNIT_JFD_DEATHS_HEAD', 23, 19, 4),
	('UNIT_JAR_NAABAAHII', 21, 20, 5),
--
	('UNIT_CAVALRY', 31, 25, 4),
	('UNIT_BERBER_CAVALRY', 32, 26, 4),
	('UNIT_SHOSHONE_COMANCHE_RIDERS', 32, 26, 4),
	('UNIT_RUSSIAN_COSSACK', 33, 28, 4),
	('UNIT_CL_AFGHANISTAN_ZAMBURAK', 29, 24, 4),
	('UNIT_BLU_KRONII_KRONIICOPTER', 34, 25, 4),
--
	('UNIT_ANTI_TANK_GUN', 41, 34, 5),
	('UNIT_HASHEMITE_RAIDER', 51, 37, 5),
	('UNIT_TETRARCH', 38, 32, 5),
--
	('UNIT_HELICOPTER_GUNSHIP', 59, 50, 6);

UPDATE Units
SET
	Combat = (SELECT Combat FROM Unit_Stats WHERE UnitType = Type),
	RangedCombat = (SELECT RangedCombat FROM Unit_Stats WHERE UnitType = Type),
	Moves = (SELECT Moves FROM Unit_Stats WHERE UnitType = Type)
WHERE Type IN (SELECT UnitType FROM Unit_Stats);

DROP TABLE Unit_Stats;

-- No Logistics for Skirmishers
UPDATE UnitPromotions SET MinimumRangeRequired = 2 WHERE Type = 'PROMOTION_LOGISTICS';

-- Accuracy III leads to Parthian Tactics instead
UPDATE UnitPromotions SET PromotionPrereqOr2 = 'PROMOTION_ACCURACY_3' WHERE Type = 'PROMOTION_SKIRMISHER_MOBILITY';
