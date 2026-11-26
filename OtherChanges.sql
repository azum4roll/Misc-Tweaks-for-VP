----------------------------------------------------
-- Inquisitor strength
----------------------------------------------------
UPDATE Defines SET Value = 75 WHERE Name = 'INQUISITION_EFFECTIVENESS';

----------------------------------------------------
-- Gurdwara
----------------------------------------------------
UPDATE Buildings
SET
	BuildingDefenseModifier = 0,
	AlwaysHeal = 0,
	DistressFlatReduction = 0,
	BoredomFlatReduction = 1
WHERE Type = 'BUILDING_GURDWARA';

INSERT INTO Building_YieldChangesPerCityStrengthTimes100
	(BuildingType, YieldType, Yield)
VALUES
	('BUILDING_GURDWARA', 'YIELD_SCIENCE', 5);

---------------------------------------------------------------------------------------------------------------
-- Restore espionage spy ranks (only for Bletchley Park)
---------------------------------------------------------------------------------------------------------------
UPDATE Defines SET Value = 10 WHERE Name = 'ESPIONAGE_NP_PER_SPY_RANK';

UPDATE CityEventChoices SET CityDefenseModifierBase = 20, CityDefenseModifier = 10 WHERE Type = 'ESPIONAGE_EVENT_CHOICE_COUNTERSPY_DEFENSE';

UPDATE Buildings SET GlobalSpySecurityModifier = 10, SpyRankChange = 1, InstantSpyRankChange = 1 WHERE Type = 'BUILDING_BLETCHLEY_PARK';
