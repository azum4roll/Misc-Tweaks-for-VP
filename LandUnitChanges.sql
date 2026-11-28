----------------------------------------------------
-- Earlier Pikeman
----------------------------------------------------
UPDATE Units
SET
	PrereqTech = 'TECH_METAL_CASTING',
	Cost = 110,
	FaithCost = 250
WHERE Class = 'UNITCLASS_PIKEMAN';

UPDATE Units SET Combat = 17 WHERE Type = 'UNIT_PIKEMAN';
UPDATE Units SET Combat = 20 WHERE Type = 'UNIT_FCOMPANY';
UPDATE Units SET Combat = 19 WHERE Type = 'UNIT_POLYNESIAN_MAORI_WARRIOR';
UPDATE Units SET Combat = 18, Cost = 100, FaithCost = 200 WHERE Type = 'UNIT_GOEDENDAG';

UPDATE Language_en_US
SET Text = 'The Berserker is the Danish unique unit, replacing the Pikeman. It can cross rivers and attack while embarked with no penalty, and has a [ICON_STRENGTH] Combat Strength bonus against wounded units. It is also faster, allowing it to catch up to wounded units to deal the final strike.'
WHERE Tag = 'TXT_KEY_CIV5_DENMARK_BERSERKER_STRATEGY';

----------------------------------------------------
-- Composite Bowman unlocks at Engineering
----------------------------------------------------
UPDATE Units SET PrereqTech = 'TECH_ENGINEERING' WHERE Class = 'UNITCLASS_COMPOSITE_BOWMAN' AND PrereqTech = 'TECH_CURRENCY';
