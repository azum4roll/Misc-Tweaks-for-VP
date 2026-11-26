-- Nerf Bushido
UPDATE UnitPromotions SET StrongerDamaged = 0, FightWellDamaged = 1 WHERE RankList = 'BUSHIDO';

-- Remove extra engineer slot
UPDATE Buildings SET SpecialistCount = 1 WHERE Type = 'BUILDING_TATARA';

-- Remove free iron node
DELETE FROM Building_ResourcePlotsToPlace WHERE BuildingType = 'BUILDING_TATARA';

-- Add free iron on building instead
INSERT INTO Building_ResourceQuantity
	(BuildingType, ResourceType, Quantity)
VALUES
	('BUILDING_TATARA', 'RESOURCE_IRON', 1);

-- Nerf yields from combat
UPDATE Building_YieldFromCombatExperienceTimes100 SET Yield = 100 WHERE BuildingType = 'BUILDING_TATARA';

UPDATE Language_en_US
SET Text = '+20% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Units at or below 50% HP[ENDCOLOR].[NEWLINE]Eliminate combat penalties for attacking or defending against Melee Attacks while [ICON_POSITIVE_TEXT]Wounded[ENDCOLOR].[NEWLINE]Heal 10 HP after defeating an Enemy Unit.'
WHERE Tag = 'TXT_KEY_PROMOTION_RIGHTEOUSNESS_HELP';

UPDATE Language_en_US
SET Text = '+15% [ICON_STRENGTH] Combat Strength when attacking.[NEWLINE]Eliminate combat penalties for attacking or defending against Melee Attacks while [ICON_POSITIVE_TEXT]Wounded[ENDCOLOR].[NEWLINE]Heal 10 HP after defeating an Enemy Unit.'
WHERE Tag = 'TXT_KEY_PROMOTION_COURAGE_HELP';

UPDATE Language_en_US
SET Text = '+5 HP when [COLOR_POSITIVE_TEXT]Healing[ENDCOLOR] for Units [COLOR_POSITIVE_TEXT]adjacent to this tile[ENDCOLOR].[NEWLINE]Eliminate combat penalties for attacking or defending against Melee Attacks while [ICON_POSITIVE_TEXT]Wounded[ENDCOLOR].[NEWLINE]Heal 10 HP after defeating an Enemy Unit.'
WHERE Tag = 'TXT_KEY_PROMOTION_BENEVOLENCE_HELP';

UPDATE Language_en_US
SET Text = '+20% [ICON_STRENGTH] Combat Strength when attacking [COLOR_POSITIVE_TEXT]Units above 50% HP[ENDCOLOR].[NEWLINE]Eliminate combat penalties for attacking or defending against Melee Attacks while [ICON_POSITIVE_TEXT]Wounded[ENDCOLOR].[NEWLINE]Heal 10 HP after defeating an Enemy Unit.'
WHERE Tag = 'TXT_KEY_PROMOTION_RESPECT_HELP';

UPDATE Language_en_US
SET Text = '+50% Experience gained from Combat.[NEWLINE]Eliminate combat penalties for attacking or defending against Melee Attacks while [ICON_POSITIVE_TEXT]Wounded[ENDCOLOR].[NEWLINE]Heal 10 HP after defeating an Enemy Unit.'
WHERE Tag = 'TXT_KEY_PROMOTION_SINCERITY_HELP';

UPDATE Language_en_US
SET Text = '+15% [ICON_STRENGTH] Combat Strength [COLOR_POSITIVE_TEXT]Outside of Friendly Territory[ENDCOLOR].[NEWLINE]Eliminate combat penalties for attacking or defending against Melee Attacks while [ICON_POSITIVE_TEXT]Wounded[ENDCOLOR].[NEWLINE]Heal 10 HP after defeating an Enemy Unit.'
WHERE Tag = 'TXT_KEY_PROMOTION_HONOR_HELP';

UPDATE Language_en_US
SET Text = '+15% [ICON_STRENGTH] Combat Strength [COLOR_POSITIVE_TEXT]Inside Friendly Territory[ENDCOLOR].[NEWLINE]Eliminate combat penalties for attacking or defending against Melee Attacks while [ICON_POSITIVE_TEXT]Wounded[ENDCOLOR].[NEWLINE]Heal 10 HP after defeating an Enemy Unit.'
WHERE Tag = 'TXT_KEY_PROMOTION_LOYALTY_HELP';

UPDATE Language_en_US
SET Text = '+15% [ICON_STRENGTH] Combat Strength when defending.[NEWLINE]Eliminate combat penalties for attacking or defending against Melee Attacks while [ICON_POSITIVE_TEXT]Wounded[ENDCOLOR].[NEWLINE]Heal 10 HP after defeating an Enemy Unit.'
WHERE Tag = 'TXT_KEY_PROMOTION_SELF_CONTROL_HELP';
