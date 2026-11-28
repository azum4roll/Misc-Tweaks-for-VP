UPDATE Building_YieldModifiers
SET Yield = 10
WHERE BuildingType = 'BUILDING_THRONE_ROOM';

UPDATE Policies
SET
	FreePopulationCapital = 0,
	OneShot = 0
WHERE PolicyBranchType = 'POLICY_BRANCH_TRADITION';

INSERT INTO Policy_CityYieldChanges
	(PolicyType, YieldType, Yield)
VALUES
	('POLICY_ARISTOCRACY', 'YIELD_PRODUCTION', 1);

UPDATE Buildings
SET CitySupplyModifier = 35
WHERE Type = 'BUILDING_ROYAL_GUARDHOUSE';

DELETE FROM Building_BuildingClassYieldChanges
WHERE BuildingClassType IN (
	'BUILDINGCLASS_COUNCIL',
	'BUILDINGCLASS_FORGE',
	'BUILDINGCLASS_SMOKEHOUSE',
	'BUILDINGCLASS_TEMPLE',
	'BUILDINGCLASS_GARDEN'
) AND BuildingType IN (
	'BUILDING_STATE_TREASURY',
	'BUILDING_ROYAL_ASTROLOGER',
	'BUILDING_COURT_CHAPEL',
	'BUILDING_ROYAL_GUARDHOUSE'
);

UPDATE Building_BuildingClassYieldChanges
SET YieldChange = 3
WHERE BuildingType = 'BUILDING_COURT_CHAPEL' AND BuildingClassType = 'BUILDINGCLASS_SHRINE';

INSERT INTO Building_BuildingClassYieldChanges
	(BuildingType, BuildingClassType, YieldType, YieldChange)
VALUES
	('BUILDING_STATE_TREASURY', 'BUILDINGCLASS_COLOSSEUM', 'YIELD_CULTURE', 2),
	('BUILDING_ROYAL_ASTROLOGER', 'BUILDINGCLASS_COUNCIL', 'YIELD_SCIENCE', 1),
	('BUILDING_ROYAL_ASTROLOGER', 'BUILDINGCLASS_LIBRARY', 'YIELD_SCIENCE', 1),
	('BUILDING_COURT_CHAPEL', 'BUILDINGCLASS_SMOKEHOUSE', 'YIELD_CULTURE_LOCAL', 3),
	('BUILDING_COURT_CHAPEL', 'BUILDINGCLASS_WALLS', 'YIELD_CULTURE_LOCAL', 3);

-- Text
UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Tradition[ENDCOLOR] concentrates in the [COLOR_CYAN]early game[ENDCOLOR] on [ICON_FOOD] to grow a core set of Cities with improved yields from Buildings and an impressive [ICON_CAPITAL] Capital. Supports and rewards generating [ICON_GREAT_PEOPLE] Great People [COLOR_CYAN]throughout the game[ENDCOLOR].[NEWLINE][NEWLINE][COLOR_POSITIVE_TEXT]Adopting Tradition grants:[ENDCOLOR][NEWLINE][ICON_BULLET]+3 [ICON_FOOD] Food, +2 [ICON_CITIZEN] Population, and +2 [ICON_HAPPINESS_1] Happiness in the [ICON_CAPITAL] Capital.[NEWLINE][ICON_BULLET]+1 [ICON_CULTURE] Culture in the [ICON_CAPITAL] Capital for every 2 [ICON_CITIZEN] Citizens.[NEWLINE][NEWLINE][COLOR_POSITIVE_TEXT]Each Tradition policy unlocked grants:[ENDCOLOR][NEWLINE][ICON_BULLET]+1 [ICON_FOOD] Food in all Cities.[NEWLINE][ICON_BULLET]+1 [ICON_RESEARCH] Science in your [ICON_CAPITAL] Capital.[NEWLINE][NEWLINE][COLOR_POSITIVE_TEXT]Adopting all Policies in Tradition grants:[ENDCOLOR][NEWLINE][ICON_BULLET]Unlocks building the [COLOR_POSITIVE_TEXT]University of Sankore[ENDCOLOR].[NEWLINE][ICON_BULLET]+1 [ICON_FOOD] Food and [ICON_PRODUCTION] Production from all Great Person Improvements and [ICON_RES_ARTIFACTS] Landmarks.[NEWLINE][ICON_BULLET][COLOR_POSITIVE_TEXT]{TXT_KEY_BUILDING_THRONE_ROOM}[ENDCOLOR] built in [ICON_CAPITAL] Capital (+10% to all Yields, +1 City tile working range, 1 [ICON_GW_MUSIC] Great Work of Music slot, 1 [ICON_MUSICIAN] Musician Slot).[NEWLINE][ICON_BULLET]Allows for the purchase of [ICON_GREAT_ENGINEER] Great Engineers with [ICON_PEACE] Faith starting in the Industrial Era.'
WHERE Tag = 'TXT_KEY_POLICY_BRANCH_TRADITION_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Justice[ENDCOLOR][NEWLINE][ICON_BULLET]+1 [ICON_PRODUCTION] Production in all Cities.[NEWLINE][ICON_BULLET]Cities with a garrison gain +25% [ICON_RANGE_STRENGTH] Ranged Combat Strength.[NEWLINE][ICON_BULLET][COLOR_POSITIVE_TEXT]{TXT_KEY_BUILDING_ROYAL_GUARDHOUSE}[ENDCOLOR] built in [ICON_CAPITAL] Capital (+3 [ICON_PRODUCTION] Production, +2 [ICON_STRENGTH] Defense, +50 Hit Points, +35% [ICON_SILVER_FIST] Military Supply from [ICON_CITIZEN] Population in the Capital, 1 [ICON_ENGINEER] Engineer Slot).'
WHERE Tag = 'TXT_KEY_POLICY_ARISTOCRACY_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Sovereignty[ENDCOLOR][NEWLINE][ICON_BULLET][COLOR_POSITIVE_TEXT]{TXT_KEY_BUILDING_COURT_CHAPEL}[ENDCOLOR] built in [ICON_CAPITAL] Capital (+3 [ICON_PEACE] Faith, +100% [ICON_CULTURE_LOCAL] Border Growth Points, +3 [ICON_CULTURE_LOCAL] Border Growth Points to all Shrines, Smokehouses, and Walls, 1 [ICON_GREAT_WORK] Great Work of Art or Artifact slot, 1 [ICON_ARTIST] Artist Slot).'
WHERE Tag = 'TXT_KEY_POLICY_OLIGARCHY_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Splendor[ENDCOLOR][NEWLINE][ICON_BULLET]Expending a [ICON_GREAT_PEOPLE] Great Person grants 50 [ICON_CULTURE] Culture, scaling with Era.[NEWLINE][ICON_BULLET][COLOR_POSITIVE_TEXT]{TXT_KEY_BUILDING_STATE_TREASURY}[ENDCOLOR] built in [ICON_CAPITAL] Capital (+4 [ICON_GOLD] Gold, +2 [ICON_CULTURE] Culture to all Monuments, Arenas, and Baths, 1 [ICON_MERCHANT] Merchant Slot).'
WHERE Tag = 'TXT_KEY_POLICY_LANDED_ELITE_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Ceremony[ENDCOLOR][NEWLINE][ICON_BULLET]+1 [ICON_HAPPINESS_1] Happiness from National Wonders with Building requirements.[NEWLINE][ICON_BULLET]+25% [ICON_PRODUCTION] Production toward National Wonders with Building requirements.[NEWLINE][ICON_BULLET][COLOR_POSITIVE_TEXT]{TXT_KEY_BUILDING_ROYAL_ASTROLOGER}[ENDCOLOR] built in [ICON_CAPITAL] Capital (+3 [ICON_RESEARCH] Science, +1 [ICON_RESEARCH] Science to all Councils, Herbalists, and Libraries, 1 [ICON_SCIENTIST] Scientist Slot).'
WHERE Tag = 'TXT_KEY_POLICY_LEGALISM_HELP';
