DELETE FROM Improvement_ResourceType_Yields
WHERE ResourceType = 'RESOURCE_BANANA' AND YieldType = 'YIELD_SCIENCE';

-- Tobacco buff (-2g, +1p1c)
DELETE FROM Improvement_ResourceType_Yields
WHERE ResourceType = 'RESOURCE_TOBACCO';

INSERT INTO Improvement_ResourceType_Yields
	(ImprovementType, ResourceType, YieldType, Yield)
VALUES
	('IMPROVEMENT_PLANTATION', 'RESOURCE_TOBACCO', 'YIELD_PRODUCTION', 1),
	('IMPROVEMENT_PLANTATION', 'RESOURCE_TOBACCO', 'YIELD_GOLD', 2);

DELETE FROM Building_ResourceYieldChanges
WHERE BuildingType IN (SELECT Type FROM Buildings WHERE BuildingClass = 'BUILDINGCLASS_MINT')
AND ResourceType = 'RESOURCE_TOBACCO';

CREATE TEMP TABLE Helper (
	YieldType TEXT,
	Yield INTEGER
);

INSERT INTO Helper
VALUES
	('YIELD_GOLD', 2),
	('YIELD_CULTURE', 1);

INSERT INTO Building_ResourceYieldChanges
	(BuildingType, ResourceType, YieldType, Yield)
SELECT
	a.Type, 'RESOURCE_TOBACCO', b.YieldType, b.Yield
FROM Buildings a, Helper b
WHERE a.BuildingClass = 'BUILDINGCLASS_MINT';

DROP TABLE Helper;
