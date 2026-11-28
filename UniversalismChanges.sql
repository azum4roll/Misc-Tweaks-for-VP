UPDATE Beliefs
SET HappinessPerCity = 0
WHERE Type = 'BELIEF_RELIGIOUS_UNITY';

DELETE FROM Belief_YieldPerOtherReligionFollower
WHERE BeliefType = 'BELIEF_RELIGIOUS_UNITY';

INSERT INTO Belief_YieldPerOtherReligionFollower
	(BeliefType, YieldType, Yield)
VALUES
	('BELIEF_RELIGIOUS_UNITY', 'YIELD_PRODUCTION', 5),
	('BELIEF_RELIGIOUS_UNITY', 'YIELD_SCIENCE', 5);

INSERT INTO Belief_YieldChangePerXForeignFollowers
	(BeliefType, YieldType, ForeignFollowers)
VALUES
	('BELIEF_RELIGIOUS_UNITY', 'YIELD_GOLD', 10),
	('BELIEF_RELIGIOUS_UNITY', 'YIELD_FAITH', 10);

-- Text
UPDATE Language_en_US
SET Text = '+1 [ICON_PRODUCTION] Production and [ICON_RESEARCH] Science in Holy City for every 5 followers of other Religions in owned Cities. +1 [ICON_GOLD] Gold and [ICON_PEACE] Faith in Holy City for every 10 followers of this [ICON_RELIGION] Religion in Foreign Cities.'
WHERE Tag = 'TXT_KEY_BELIEF_RELIGIOUS_UNITY';
