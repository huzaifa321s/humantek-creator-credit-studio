-- ============================================================
-- MIGRATION: 20261208000001_update_packages_and_service_credit_rates.sql
-- 1. Update 3 packages to $300 (150 CR), $500 (250 CR), $750 (375 CR)
--    at flat 0.5 credits per $1 ($2.00 per credit).
-- 2. Scale all 39 catalog services & 4 add-ons by 0.20 (80% reduction)
--    so purchasing power per package remains balanced.
-- 3. Existing customer wallets and historical orders/projects remain untouched.
-- ============================================================

-- 1. Update Packages
UPDATE public.packages
SET price_usd = 300, credits = 150, max_level = 1, standard_limit = 2, elite_limit = 0
WHERE id = 'creator-forge';

UPDATE public.packages
SET price_usd = 500, credits = 250, max_level = 2, standard_limit = NULL, elite_limit = 2
WHERE id = 'studio-momentum';

UPDATE public.packages
SET price_usd = 750, credits = 375, max_level = 2, standard_limit = NULL, elite_limit = NULL
WHERE id = 'signature-collective';

-- 2. Update Additions (80% reduction)
UPDATE public.additions SET credits = 4  WHERE name = 'Extra revision round';
UPDATE public.additions SET credits = 3  WHERE name = 'Additional size / platform';
UPDATE public.additions SET credits = 5  WHERE name = 'Additional concept';
UPDATE public.additions SET credits = 10 WHERE name = 'Rush delivery request';

-- 3. Update Services Catalog (80% reduction across all priced services)
UPDATE public.services SET price_tier1 = 6,   price_tier2 = 18,  price_tier3 = 36  WHERE id = 'logo';
UPDATE public.services SET price_tier1 = 10,  price_tier2 = 17,  price_tier3 = 27  WHERE id = 'animated-logo';
UPDATE public.services SET price_tier1 = 6,   price_tier2 = 14,  price_tier3 = 28  WHERE id = 'banner';
UPDATE public.services SET price_tier1 = 16,  price_tier2 = 27,  price_tier3 = 36  WHERE id = 'animated-banner';
UPDATE public.services SET price_tier1 = 5,   price_tier2 = 13,  price_tier3 = 26  WHERE id = 'emote';
UPDATE public.services SET price_tier1 = 10,  price_tier2 = 26,  price_tier3 = 51  WHERE id = 'animated-emote';
UPDATE public.services SET price_tier1 = 3,   price_tier2 = 5,   price_tier3 = 6   WHERE id = 'alert';
UPDATE public.services SET price_tier1 = 4,   price_tier2 = 6,   price_tier3 = 10  WHERE id = 'animated-alert';
UPDATE public.services SET price_tier1 = 8,   price_tier2 = 17,  price_tier3 = 24  WHERE id = 'overlays';
UPDATE public.services SET price_tier1 = 16,  price_tier2 = 27,  price_tier3 = 38  WHERE id = 'animated-overlays';
UPDATE public.services SET price_tier1 = 8,   price_tier2 = 15,  price_tier3 = 20  WHERE id = 'static-screen';
UPDATE public.services SET price_tier1 = 14,  price_tier2 = 44,  price_tier3 = 88  WHERE id = 'animated-screen';
UPDATE public.services SET price_tier1 = 20,  price_tier2 = 56,  price_tier3 = 120 WHERE id = '3d-screen';
UPDATE public.services SET price_tier1 = 4,   price_tier2 = 10,  price_tier3 = 20  WHERE id = 'sub-badge';
UPDATE public.services SET price_tier1 = 5,   price_tier2 = 12,  price_tier3 = 24  WHERE id = 'panel';
UPDATE public.services SET price_tier1 = 2,   price_tier2 = 3,   price_tier3 = 3   WHERE id = 'channel-point';
UPDATE public.services SET price_tier1 = 4,   price_tier2 = 7,   price_tier3 = 11  WHERE id = 'animated-channel-point';
UPDATE public.services SET price_tier1 = 10,  price_tier2 = 21,  price_tier3 = 32  WHERE id = 'lower-third';
UPDATE public.services SET price_tier1 = 28,  price_tier2 = 48,  price_tier3 = 76  WHERE id = 'pngtuber';
UPDATE public.services SET price_tier1 = 52,  price_tier2 = 128, price_tier3 = 256 WHERE id = 'vtuber-2d';
UPDATE public.services SET price_tier1 = 114, price_tier2 = 234, price_tier3 = 360 WHERE id = 'vtuber-3d';
UPDATE public.services SET price_tier1 = 20,  price_tier2 = 29,  price_tier3 = 36  WHERE id = 'toggle';
UPDATE public.services SET price_tier1 = 8,   price_tier2 = 22,  price_tier3 = 44  WHERE id = 'illustration';
UPDATE public.services SET price_tier1 = 16,  price_tier2 = 30,  price_tier3 = 48  WHERE id = 'stream-avatar';
UPDATE public.services SET price_tier1 = 0,   price_tier2 = 0,   price_tier3 = 0, quote_only = true WHERE id = 'character-art';
UPDATE public.services SET price_tier1 = 44,  price_tier2 = 72,  price_tier3 = 104 WHERE id = 'oc-sheet';
UPDATE public.services SET price_tier1 = 4,   price_tier2 = 7,   price_tier3 = 11  WHERE id = 'thumbnail';
UPDATE public.services SET price_tier1 = 24,  price_tier2 = 44,  price_tier3 = 72  WHERE id = 'montage';
UPDATE public.services SET price_tier1 = 18,  price_tier2 = 32,  price_tier3 = 52  WHERE id = 'intro';
UPDATE public.services SET price_tier1 = 18,  price_tier2 = 32,  price_tier3 = 52  WHERE id = 'outro';
UPDATE public.services SET price_tier1 = 12,  price_tier2 = 20,  price_tier3 = 30  WHERE id = 'intermission';
UPDATE public.services SET price_tier1 = 36,  price_tier2 = 64,  price_tier3 = 104 WHERE id = 'channel-trailer';
UPDATE public.services SET price_tier1 = 16,  price_tier2 = 32,  price_tier3 = 56  WHERE id = 'merch';
UPDATE public.services SET price_tier1 = 180, price_tier2 = 260, price_tier3 = 360 WHERE id = '3d-model';
UPDATE public.services SET price_tier1 = 32,  price_tier2 = 48,  price_tier3 = 80  WHERE id = 'reels-4';
UPDATE public.services SET price_tier1 = 64,  price_tier2 = 96,  price_tier3 = 160 WHERE id = 'reels-8';
UPDATE public.services SET price_tier1 = 96,  price_tier2 = 144, price_tier3 = 240 WHERE id = 'reels-12';
UPDATE public.services SET price_tier1 = 128, price_tier2 = 192, price_tier3 = 320 WHERE id = 'reels-16';
UPDATE public.services SET price_tier1 = 0,   price_tier2 = 0,   price_tier3 = 0, quote_only = true WHERE id = 'custom';
