-- Give back plunder without war
UPDATE Traits SET CanPlunderWithoutWar = 1 WHERE Type = 'TRAIT_GATEWAY_AFRICA';

-- Revert yield buff
UPDATE Trait_YieldChangesPerTradePartner SET Yield = 1 WHERE TraitType = 'TRAIT_GATEWAY_AFRICA';

-- Remove free Navigator I from Corsair (but keeping Razzia buff)
DELETE FROM Unit_FreePromotions WHERE UnitType = 'UNIT_CORSAIR' AND PromotionType = 'PROMOTION_NAVIGATOR_1';

UPDATE Language_en_US
SET Text = '+1 to All Yields in [ICON_CAPITAL] Capital per unique [ICON_INTERNATIONAL_TRADE] Trade Route partner, scaling with Era. Distance does not reduce [ICON_INTERNATIONAL_TRADE] Trade Route Yields to or from Moroccan Cities. Can plunder [ICON_INTERNATIONAL_TRADE] Trade Routes between foreign Cities without declaring war.'
WHERE Tag = 'TXT_KEY_TRAIT_GATEWAY_AFRICA';
