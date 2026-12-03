-- Preserve explicitly customised list rules and URLs on existing sites.
UPDATE sources
SET config = jsonb_set(config, '{itemSelector}', to_jsonb($selector$.ecl-content-item:has(a[href^="/news/"]), .ecl-card .ecl-content-block:has(.ecl-content-block__title a[href^="/news/"])$selector$::text)),
    updated_at = now()
WHERE id = 'web-ec-dpp'
  AND kind = 'web_list'
  AND config->>'url' = 'https://single-market-economy.ec.europa.eu/single-market/digital-product-passport_en'
  AND config->>'itemSelector' = $selector$.ecl-content-item:has(a[href^="/news/"])$selector$;

-- Publisher has been returning HTTP 403 to the configured automated entry point.
-- Do not touch historical articles or a replacement entry point configured by an operator.
UPDATE sources SET enabled = false, updated_at = now()
WHERE id = 'web-rfid-journal'
  AND kind = 'web_list'
  AND enabled
  AND config->>'url' = 'https://www.rfidjournal.com/news/';
