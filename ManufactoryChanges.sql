DELETE FROM Improvement_ResourceExtractionIncrease
WHERE ImprovementType = 'IMPROVEMENT_MANUFACTORY';

-- Text
UPDATE Language_en_US
SET Text = 'Unit will be consumed.[NEWLINE][NEWLINE]Will connect Resources on this tile to the trade network, and provide +50% quantity if connecting a Strategic Resource. Manufactories will improve a Great Engineer''s Hurry Production ability by [COLOR_POSITIVE_TEXT]10%[ENDCOLOR].'
WHERE Tag = 'TXT_KEY_BUILD_CONSUMED_HELP_MANUFACTORY';

UPDATE Language_en_US
SET Text = 'Provides +50% quantity of any Strategic Resource it connects. For [ICON_MONOPOLY] Monopoly calculations, additional copies count towards ownership (numerator) while not counting towards the total number available in the world (denominator).'
WHERE Tag = 'TXT_KEY_CIV5_IMPROVEMENTS_MANUFACTORY_HELP';

UPDATE Language_en_US
SET Text = '[COLOR_CYAN]Special Improvement: Manufactory[ENDCOLOR][NEWLINE]You can expend a Great Engineer to create a Manufactory. [COLOR_YELLOW]When placed on a resource, the Manufactory connects it and, if it is a Strategic Resource, also provides +50% quantity.[ENDCOLOR] While worked, it grants huge amounts of [ICON_PRODUCTION] Production.[NEWLINE][NEWLINE][COLOR_CYAN]Special Ability: {TXT_KEY_MISSION_HURRY_PRODUCTION}[ENDCOLOR][NEWLINE]You can expend a Great Engineer to hurry production on the City''s current effort. [COLOR_YELLOW]The amount of Production is equal to ' || (SELECT BaseProductionTurnsToCount FROM Units WHERE Type = 'UNIT_ENGINEER') || ' turns of the best City''s average recent output. Every owned Manufactory you''ve created and own increases it by ' || (SELECT Amount FROM Unit_ScalingFromOwnedImprovements WHERE ImprovementType = 'IMPROVEMENT_MANUFACTORY' AND UnitType = 'UNIT_ENGINEER') || '%.[ENDCOLOR]'
WHERE Tag = 'TXT_KEY_SPECIALISTSANDGP_GREATENGINEER_HEADING3_BODY';

UPDATE Language_en_US
SET Text = 'Great Engineers can construct the special Manufactory improvement. It provides +50% of any Strategic Resource connected by it and, when worked, it provides a lot of [ICON_PRODUCTION] Production for a city. The Great Engineer can also hurry the production of a unit, building or Wonder in a city, increased by 10% per Manufactory created and owned. The Great Engineer is expended when used in either of these ways.'
WHERE Tag = 'TXT_KEY_UNIT_GREAT_ENGINEER_STRATEGY';
