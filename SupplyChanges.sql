UPDATE Buildings
SET CitySupplyFlat = 0
WHERE Type = 'BUILDING_LAMASSU_GATE'
OR BuildingClass = 'BUILDINGCLASS_LIGHTHOUSE';

UPDATE Buildings
SET CitySupplyFlat = 1
WHERE BuildingClass IN (
	'BUILDINGCLASS_CASTLE',
	'BUILDINGCLASS_BASTION_FORT',
	'BUILDINGCLASS_ARSENAL'
);

UPDATE Buildings
SET CitySupplyFlat = 2
WHERE BuildingClass IN (
	'BUILDINGCLASS_MILITARY_BASE',
	'BUILDINGCLASS_SEAPORT'
);

UPDATE Buildings
SET CitySupplyFlat = 4
WHERE BuildingClass = 'BUILDINGCLASS_HEROIC_EPIC';

UPDATE Buildings
SET CitySupplyFlat = 4
WHERE BuildingClass = 'BUILDINGCLASS_IRONWORKS';

UPDATE Buildings
SET CitySupplyFlat = 6
WHERE BuildingClass = 'BUILDINGCLASS_GENERAL_POST_OFFICE';

UPDATE Buildings
SET CitySupplyFlat = 3
WHERE Type = 'BUILDING_ROYAL_LIBRARY';

UPDATE Policies
SET ExtraSupplyFlat = 15
WHERE Type = 'POLICY_UNITED_FRONT';

UPDATE Buildings
SET
	CitySupplyFlat = 0,
	CitySupplyFlatGlobal = 1
WHERE Type = 'BUILDING_PENTAGON';

UPDATE Buildings
SET CitySupplyModifier = 100
WHERE Type = 'BUILDING_MOTHERLAND_CALLS';

UPDATE Buildings
SET
	CitySupplyFlat = 0,
	CitySupplyModifier = 5,
	CitySupplyModifierGlobal = 10
WHERE Type = 'BUILDING_ARSENALE_DI_VENEZIA';

UPDATE HandicapInfos
SET
	UnitSupplyPerCity = 0,
	AIUnitSupplyPerCity = 0,
	CityStateUnitSupplyPerCity = 0
WHERE ID >= 0;

-- Text
UPDATE Language_en_US
SET Text = 'This National Wonder gives all land units built in this City (past and future) the [COLOR_POSITIVE_TEXT]Morale[ENDCOLOR] promotion, increasing their combat strength by +10%. +1 [ICON_PRODUCTION] Production in the City for every 5 [ICON_CITIZEN] Citizens. Provides [ICON_SILVER_FIST] Military Supply and creates a free Great Writer upon completion. The City must have a Barracks before it can construct the Heroic Epic.'
WHERE Tag = 'TXT_KEY_BUILDING_HEROIC_EPIC_STRATEGY';

UPDATE Language_en_US
SET Text = 'One of three mutually exclusive buildings that Venice can build in its capital after it has completed {TXT_KEY_BUILDING_PIAZZA_SAN_MARCO}. This building boosts [ICON_PRODUCTION] Production and Internal [ICON_INTERNATIONAL_TRADE] Trade Routes; increases [ICON_STRENGTH] City Strength and [ICON_SILVER_FIST] Military Supply from population; and buffs the [ICON_STRENGTH] Combat Strength and [ICON_MOVES] Movement of all naval units.'
WHERE Tag = 'TXT_KEY_BUILDING_ARSENALE_DI_VENEZIA_STRATEGY';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]United Front[ENDCOLOR]: +15 [ICON_SILVER_FIST] Military Supply. While at war, your resting point for [ICON_INFLUENCE] Influence with allied City-States is increased by 100, and Militaristic City-State unit gift rates triple.'
WHERE Tag = 'TXT_KEY_POLICY_UNITED_FRONT_HELP';
