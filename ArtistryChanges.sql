UPDATE Policies
SET LandmarksTourismPercent = 25
WHERE Type = 'POLICY_FLOURISHING_OF_ARTS';

UPDATE Policies
SET
	IlliteracyFlatReduction = 0,
	HappinessPerXGreatWorks = 3
WHERE Type = 'POLICY_ETHICS';

DELETE FROM Policy_GreatWorkYieldChanges
WHERE PolicyType IN (SELECT Type FROM Policies WHERE PolicyBranchType = 'POLICY_BRANCH_AESTHETICS');

INSERT INTO Policy_GreatWorkYieldChanges
	(PolicyType, YieldType, Yield)
VALUES
	('POLICY_CULTURAL_CENTERS', 'YIELD_CULTURE', 1),
	('POLICY_CULTURAL_CENTERS', 'YIELD_FAITH', 1),
	('POLICY_FINE_ARTS', 'YIELD_SCIENCE', 1),
	('POLICY_FINE_ARTS', 'YIELD_CULTURE', 1),
	('POLICY_FLOURISHING_OF_ARTS', 'YIELD_GOLD', 1),
	('POLICY_FLOURISHING_OF_ARTS', 'YIELD_CULTURE', 1);

UPDATE Policy_BuildingClassYieldChanges
SET YieldChange = 2
WHERE PolicyType = 'POLICY_FLOURISHING_OF_ARTS';

DELETE FROM Policy_GreatPersonExpendedYield
WHERE PolicyType = 'POLICY_ARTISTIC_GENIUS';

INSERT INTO Policy_YieldGPExpend
	(PolicyType, YieldType, Yield)
VALUES
	('POLICY_ARTISTIC_GENIUS', 'YIELD_GOLD', 50);

DELETE FROM Policy_ImprovementYieldChanges
WHERE PolicyType = 'POLICY_AESTHETICS_FINISHER';

INSERT INTO Policy_ImprovementYieldChanges
	(PolicyType, ImprovementType, YieldType, Yield)
VALUES
	('POLICY_AESTHETICS_FINISHER', 'IMPROVEMENT_LANDMARK', 'YIELD_SCIENCE', 3),
	('POLICY_AESTHETICS_FINISHER', 'IMPROVEMENT_LANDMARK', 'YIELD_CULTURE', 3);

DELETE FROM Policy_BuildingClassYieldChanges
WHERE PolicyType IN (SELECT Type FROM Policies WHERE PolicyBranchType = 'POLICY_BRANCH_AESTHETICS')
AND BuildingClassType IN ('BUILDINGCLASS_WRITERS_GUILD', 'BUILDINGCLASS_ARTISTS_GUILD', 'BUILDINGCLASS_MUSICIANS_GUILD');

INSERT INTO Policy_CityYieldChanges
	(PolicyType, YieldType, Yield)
SELECT
	Type, 'YIELD_SCIENCE', 1
FROM Policies
WHERE PolicyBranchType = 'POLICY_BRANCH_AESTHETICS';

-- Text
UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Artistry[ENDCOLOR] generates extra yields from [ICON_GREAT_WORK] Great Works and [ICON_WONDER] Wonders. It accelerates the generation of cultural [ICON_GREAT_PEOPLE] Great People and longer, stronger [ICON_GOLDEN_AGE] Golden Ages. It also unlocks new [COLOR_POSITIVE_TEXT]Historic Events[ENDCOLOR] to attain higher tiers of [ICON_TOURISM] Cultural Influence.[NEWLINE][NEWLINE][COLOR_POSITIVE_TEXT]Adopting Artistry grants:[ENDCOLOR][NEWLINE][ICON_BULLET]Earn Great [ICON_GREAT_WRITER] Writers, [ICON_GREAT_ARTIST] Artists, and [ICON_GREAT_MUSICIAN] Musicians 25% faster.[NEWLINE][ICON_BULLET]+10% [ICON_CULTURE] Culture during [ICON_GOLDEN_AGE] Golden Ages.[NEWLINE][ICON_BULLET]+100% [ICON_PRODUCTION] Production towards all Guilds.[NEWLINE][NEWLINE][COLOR_POSITIVE_TEXT]Each Artistry policy unlocked grants:[ENDCOLOR][NEWLINE][ICON_BULLET]+1 [ICON_RESEARCH] Science in every City.[NEWLINE][ICON_BULLET]20% of Excess [ICON_HAPPINESS_1] Happiness produced in each City is added as progress toward a [ICON_GOLDEN_AGE] Golden Age.[NEWLINE][NEWLINE][COLOR_POSITIVE_TEXT]Adopting all policies in Artistry grants:[ENDCOLOR][NEWLINE][ICON_BULLET]Unlocks building the [COLOR_POSITIVE_TEXT]Louvre[ENDCOLOR].[NEWLINE][ICON_BULLET]Completing an [ICON_RES_ARTIFACTS] Archaeological Dig or starting a [ICON_GOLDEN_AGE] Golden Age triggers (or strengthens an existing) [COLOR_POSITIVE_TEXT]Historic Event[ENDCOLOR].[NEWLINE][ICON_BULLET]Allows you to see [ICON_RES_HIDDEN_ARTIFACTS] Hidden Antiquity Sites.[NEWLINE][ICON_BULLET]+3 [ICON_RESEARCH] Science and [ICON_CULTURE] Culture from [ICON_RES_ARTIFACTS] Landmarks.[NEWLINE][ICON_BULLET]Allows for the purchase of [ICON_GREAT_MUSICIAN] Great Musicians with [ICON_PEACE] Faith starting in the Industrial Era.'
WHERE Tag = 'TXT_KEY_POLICY_BRANCH_AESTHETICS_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Humanism[ENDCOLOR][NEWLINE][ICON_BULLET]+1 [ICON_CULTURE] Culture and [ICON_PEACE] Faith from [ICON_GREAT_WORK] Great Works.[NEWLINE][ICON_BULLET]-25% [ICON_GOLDEN_AGE] Golden Age Points needed to trigger a [ICON_GOLDEN_AGE] Golden Age.[NEWLINE][ICON_BULLET]+2 [ICON_HAPPINESS_1] Happiness from all Guilds.'
WHERE Tag = 'TXT_KEY_POLICY_CULTURAL_CENTERS_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Refinement[ENDCOLOR][NEWLINE][ICON_BULLET]+1 [ICON_RESEARCH] Science and [ICON_CULTURE] Culture from [ICON_GREAT_WORK] Great Works.[NEWLINE][ICON_BULLET]1 Specialist in all Cities does not produce [ICON_HAPPINESS_3] Unhappiness from Urbanization.[NEWLINE][ICON_BULLET]+1 [ICON_CULTURE] Culture from Specialists.'
WHERE Tag = 'TXT_KEY_POLICY_FINE_ARTS_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Heritage[ENDCOLOR][NEWLINE][ICON_BULLET]+1 [ICON_GOLD] Gold and [ICON_CULTURE] Culture from [ICON_GREAT_WORK] Great Works.[NEWLINE][ICON_BULLET]+2 [ICON_PRODUCTION] Production and [ICON_CULTURE] Culture from Theaters, Galleries, and Opera Houses.[NEWLINE][ICON_BULLET]25% of the [ICON_CULTURE] Culture from [ICON_WONDER] World Wonders and Tiles is added to the [ICON_TOURISM] Tourism output of the City.'
WHERE Tag = 'TXT_KEY_POLICY_FLOURISHING_OF_ARTS_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]National Treasure[ENDCOLOR][NEWLINE][ICON_BULLET]A [ICON_GREAT_PEOPLE] Great Person of your choice appears near your [ICON_CAPITAL] Capital.[NEWLINE][ICON_BULLET]Expending a [ICON_GREAT_PEOPLE] Great Person grants 50 [ICON_GOLD] Gold, scaling with Era.[NEWLINE][ICON_BULLET]Gain 250 [ICON_GOLD] Gold when you construct [ICON_WONDER] World Wonders, scaling with Era.'
WHERE Tag = 'TXT_KEY_POLICY_ARTISTIC_GENIUS_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_POSITIVE_TEXT]Cultural Exchange[ENDCOLOR][NEWLINE][ICON_BULLET]+1 [ICON_HAPPINESS_1] Happiness for every 3 [ICON_GREAT_WORK] Great Works in a City.[NEWLINE][ICON_BULLET]+50% to all [ICON_TOURISM]/[ICON_CULTURE] Theming Bonuses on Empire.[NEWLINE][ICON_BULLET]+10% [ICON_TOURISM] Tourism modifier for [COLOR_POSITIVE_TEXT]Open Borders[ENDCOLOR] with other Civilizations.'
WHERE Tag = 'TXT_KEY_POLICY_ETHICS_HELP';
