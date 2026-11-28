----------------------------------------------------
-- Combat Strength
----------------------------------------------------

UPDATE Units SET Combat = 50 WHERE Type = 'UNIT_IRONCLAD';
UPDATE Units SET Combat = 53 WHERE Type = 'UNIT_AMAZONAS';
UPDATE Units SET Combat = 55 WHERE Type = 'UNIT_MONITOR';
UPDATE Units SET Combat = 60 WHERE Type = 'UNIT_DESTROYER';
UPDATE Units SET Combat = 72 WHERE Type = 'UNIT_FLEET_DESTROYER';
UPDATE Units SET Combat = 86 WHERE Type = 'UNIT_SENSOR_COMBAT_SHIP';

UPDATE Units SET Combat = 50, RangedCombat = 50 WHERE Type = 'UNIT_CRUISER';
UPDATE Units SET Combat = 50, RangedCombat = 50 WHERE Type = 'UNIT_CD_KAIMILOA';
UPDATE Units SET Combat = 62, RangedCombat = 60 WHERE Type = 'UNIT_DREADNOUGHT';
UPDATE Units SET Combat = 67, RangedCombat = 65 WHERE Type = 'UNIT_MIKASA';
UPDATE Units SET Combat = 74, RangedCombat = 65 WHERE Type = 'UNIT_CD_TROLLE'; -- Kystforsvarsskib
UPDATE Units SET Combat = 85, RangedCombat = 70 WHERE Type = 'UNIT_BATTLESHIP';
UPDATE Units SET Combat = 105, RangedCombat = 80 WHERE Type = 'UNIT_MISSILE_CRUISER';

UPDATE Units SET Combat = 40, RangedCombat = 70, Moves = 5 WHERE Type = 'UNIT_SUBMARINE';
UPDATE Units SET Combat = 54, RangedCombat = 85 WHERE Type = 'UNIT_ATTACK_SUBMARINE';
UPDATE Units SET Combat = 70, RangedCombat = 105 WHERE Type = 'UNIT_NUCLEAR_SUBMARINE';

UPDATE Units SET Combat = 70, RangedCombat = 30 WHERE Type = 'UNIT_CARRIER';
UPDATE Units SET Combat = 120, RangedCombat = 60 WHERE Type = 'UNIT_SUPERCARRIER';

----------------------------------------------------
-- Heavy Fire
----------------------------------------------------

INSERT INTO UnitPromotions
	(Type, Description, Help, Sound, LostWithUpgrade, CannotBeChosen, PortraitIndex, IconAtlas, PediaType, PediaEntry)
VALUES
	('PROMOTION_HEAVY_FIRE', 'TXT_KEY_PROMOTION_HEAVY_FIRE', 'TXT_KEY_PROMOTION_HEAVY_FIRE_HELP', 'AS2D_IF_LEVELUP', 1, 1, 28, 'PROMOTION_ATLAS_VP_06', 'PEDIA_NAVAL', 'TXT_KEY_PROMOTION_HEAVY_FIRE');

INSERT INTO UnitPromotions_UnitCombatMods
	(PromotionType, UnitCombatType, Attack)
VALUES
	('PROMOTION_HEAVY_FIRE', 'UNITCOMBAT_NAVALMELEE', 50);

INSERT INTO Language_en_US
	(Tag, Text)
VALUES
	('TXT_KEY_PROMOTION_HEAVY_FIRE', 'Heavy Fire'),
	('TXT_KEY_PROMOTION_HEAVY_FIRE_HELP', '+50% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Naval Melee Units[ENDCOLOR].');

----------------------------------------------------
-- Promotions
----------------------------------------------------

-- tweak Depth Charges values
UPDATE UnitPromotions_UnitClasses
SET Attack = 0, Defense = 0, Modifier = 33
WHERE PromotionType = 'PROMOTION_ANTI_SUBMARINE_I';

UPDATE UnitPromotions_UnitClasses
SET Attack = 0, Defense = 0, Modifier = 66
WHERE PromotionType = 'PROMOTION_ANTI_SUBMARINE_II';

UPDATE Language_en_US
SET Text = '+33% [ICON_STRENGTH] Combat Strength VS [COLOR_POSITIVE_TEXT]Submarine Units[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_ANTI_SUBMARINE_I_HELP';

UPDATE Language_en_US
SET Text = '+66% [ICON_STRENGTH] Combat Strength VS [COLOR_POSITIVE_TEXT]Submarine Units[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_ANTI_SUBMARINE_II_HELP';

DELETE FROM Unit_FreePromotions
WHERE UnitType IN (SELECT Type FROM Units WHERE Class = 'UNITCLASS_MISSILE_CRUISER')
AND PromotionType = 'PROMOTION_ARMOR_PLATING_1';

INSERT INTO Unit_FreePromotions
	(UnitType, PromotionType)
SELECT
	Type, 'PROMOTION_HEAVY_FIRE'
FROM Units
WHERE Class IN (
	'UNITCLASS_DREADNOUGHT',
	'UNITCLASS_BATTLESHIP',
	'UNITCLASS_MISSILE_CRUISER'
);

----------------------------------------------------
-- Naval Ranged promotion rework
----------------------------------------------------

-- rebalance Targeting and Bombardment
DELETE FROM UnitPromotions_Domains WHERE PromotionType IN (SELECT Type FROM UnitPromotions WHERE RankList = 'TARGETING');
UPDATE UnitPromotions SET AttackMod = 10 WHERE RankList = 'TARGETING';
UPDATE UnitPromotions SET AttackBelowEqual50HealthMod = 8 WHERE Type = 'PROMOTION_TARGETING_1';
UPDATE UnitPromotions SET AttackBelowEqual50HealthMod = 10 WHERE Type = 'PROMOTION_TARGETING_2';
UPDATE UnitPromotions SET AttackBelowEqual50HealthMod = 12 WHERE Type = 'PROMOTION_TARGETING_3';

UPDATE Language_en_US
SET Text = '+10% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]+8% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Units at or below 50% HP[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_TARGETING_1_HELP';

UPDATE Language_en_US
SET Text = '+10% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]+10% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Units at or below 50% HP[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_TARGETING_2_HELP';

UPDATE Language_en_US
SET Text = '+10% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]+12% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Units at or below 50% HP[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_TARGETING_3_HELP';

UPDATE UnitPromotions SET RangedAttackModifier = 0, AttackMod = 10 WHERE RankList = 'BOMBARDMENT';
UPDATE UnitPromotions SET CityAttack = 25 WHERE Type = 'PROMOTION_BOMBARDMENT_1';
UPDATE UnitPromotions SET CityAttack = 30 WHERE Type = 'PROMOTION_BOMBARDMENT_2';
UPDATE UnitPromotions SET CityAttack = 35 WHERE Type = 'PROMOTION_BOMBARDMENT_3';

UPDATE Language_en_US
SET Text = '+10% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]+25% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Cities[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_BOMBARDMENT_1_HELP';

UPDATE Language_en_US
SET Text = '+10% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]+30% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Cities[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_BOMBARDMENT_2_HELP';

UPDATE Language_en_US
SET Text = '+10% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]+35% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Cities[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_BOMBARDMENT_3_HELP';

-- remove Logistics, Sentry, Mobility
DELETE FROM UnitPromotions_UnitCombats
WHERE PromotionType IN ('PROMOTION_LOGISTICS', 'PROMOTION_SENTRY', 'PROMOTION_MOBILITY')
AND UnitCombatType = 'UNITCOMBAT_NAVALRANGED';

UPDATE UnitPromotions SET PromotionPrereqOr2 = NULL, PromotionPrereqOr4 = NULL WHERE Type = 'PROMOTION_LOGISTICS';
UPDATE UnitPromotions SET PromotionPrereqOr3 = NULL, PromotionPrereqOr4 = NULL WHERE Type = 'PROMOTION_SENTRY';
UPDATE UnitPromotions SET PromotionPrereqOr3 = NULL, PromotionPrereqOr4 = NULL WHERE Type = 'PROMOTION_MOBILITY';

-- add Navigator
INSERT INTO UnitPromotions_UnitCombats
	(PromotionType, UnitCombatType)
VALUES
	('PROMOTION_NAVIGATOR_1', 'UNITCOMBAT_NAVALRANGED'),
	('PROMOTION_NAVIGATOR_2', 'UNITCOMBAT_NAVALRANGED');

UPDATE UnitPromotions SET PromotionPrereqOr3 = 'PROMOTION_TARGETING_1', PromotionPrereqOr4 = 'PROMOTION_BOMBARDMENT_1' WHERE Type = 'PROMOTION_NAVIGATOR_1';

-- Targeting 1 -> Splash
UPDATE UnitPromotions SET PromotionPrereqOr2 = 'PROMOTION_TARGETING_1' WHERE Type = 'PROMOTION_SPLASH_1';

-- Bombardment 1 -> Shrapnel Rounds
UPDATE UnitPromotions SET PromotionPrereqOr1 = 'PROMOTION_BOMBARDMENT_1' WHERE Type = 'PROMOTION_SHRAPNEL_ROUNDS_1';
UPDATE UnitPromotions SET AttackMod = 10 WHERE RankList = 'SHRAPNEL_ROUNDS';
UPDATE UnitPromotions_Domains SET Attack = 15 WHERE PromotionType = 'PROMOTION_SHRAPNEL_ROUNDS_1';
UPDATE UnitPromotions_Domains SET Attack = 20 WHERE PromotionType = 'PROMOTION_SHRAPNEL_ROUNDS_2';

UPDATE Language_en_US
SET Text = '+10% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]+15% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Land Units[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_SHRAPNEL_ROUNDS_1_HELP';

UPDATE Language_en_US
SET Text = '+10% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]+20% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Land Units[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_SHRAPNEL_ROUNDS_2_HELP';

-- Targeting 1 / Bombardment 1 -> Indomitable
UPDATE UnitPromotions SET PromotionPrereqOr1 = 'PROMOTION_TARGETING_1', PromotionPrereqOr3 = 'PROMOTION_BOMBARDMENT_1' WHERE Type = 'PROMOTION_INDOMITABLE';

-- Targeting 3 / Bombardment 3 -> Broadside
UPDATE UnitPromotions SET PromotionPrereqOr2 = 'PROMOTION_TARGETING_3' WHERE Type = 'PROMOTION_BROADSIDE';
UPDATE UnitPromotions SET CityAttack = 50 WHERE Type = 'PROMOTION_BROADSIDE';

UPDATE Language_en_US
SET Text = '+50% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Cities[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_PROMOTION_BROADSIDE_HELP';
