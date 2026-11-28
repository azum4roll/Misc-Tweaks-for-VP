UPDATE Buildings
SET SpecialistType = NULL, SpecialistCount = 0, GreatPeopleRateChange = 0
WHERE BuildingClass = 'BUILDINGCLASS_CIRCUS_MAXIMUS';

DELETE FROM Building_WLTKDYieldMod
WHERE BuildingType IN (SELECT Type FROM Buildings WHERE BuildingClass = 'BUILDINGCLASS_GRAND_TEMPLE')
AND YieldType = 'YIELD_CULTURE';

INSERT INTO Building_WLTKDYieldMod
	(BuildingType, YieldType, Yield)
SELECT
	Type, 'YIELD_CULTURE', 10
FROM Buildings
WHERE BuildingClass = 'BUILDINGCLASS_CIRCUS_MAXIMUS';

UPDATE Buildings
SET SpecialistCount = 0
WHERE BuildingClass IN ('BUILDINGCLASS_NATIONAL_COLLEGE', 'BUILDINGCLASS_MASTER_SHIPWRIGHT');

-- Text
UPDATE Language_en_US
SET Text = 'The Master Shipwright is a good long term investment for a Coastal City that will be producing the rump of your Naval forces. It however has a dual role, boosting the value of Engineers in the City by providing additional Great Person Points. This means whichever City you put this in will be encouraged to focus on Engineers, possibly at the expense of other Specialists, so pick carefully!'
WHERE Tag = 'TXT_KEY_BUILDING_MASTER_SHIPWRIGHT_STRATEGY';
