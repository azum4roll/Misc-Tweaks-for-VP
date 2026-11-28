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
