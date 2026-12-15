-- Correct URLs reported by issue #3 (2026-12-14).
-- The seed snapshot is regenerated for fresh installs and CI, but deployed
-- databases have already applied 0002. Update only the known stale values.
-- Do not insert, delete, unpublish, or alter votes, reports, or moderation data.

UPDATE apis
   SET docs_url = 'https://www.bibleget.io/how-it-works/developers/',
       updated_at = strftime('%Y-%m-%dT%H:%M:%SZ', 'now')
 WHERE slug = 'bibleget-io'
   AND docs_url = 'https://www.bibleget.io/api-documentation/';

UPDATE apis
   SET docs_url = 'https://litcal.johnromanodorazio.com/dist/',
       updated_at = strftime('%Y-%m-%dT%H:%M:%SZ', 'now')
 WHERE slug = 'litcal-api'
   AND docs_url = 'https://litcal.johnromanodorazio.com/swagger.php';

-- The public copy contains the original author's commits; it is not a
-- verified transfer of ownership, maintained upstream, or licensed release.
-- Guard each URL independently so a moderator's different URL is preserved.
UPDATE apis
   SET homepage_url = CASE WHEN homepage_url = 'https://github.com/edsonbittencourt/matosSoaresBibliaApi'
                           THEN 'https://github.com/pepaulo/matosSoaresBibliaApi' ELSE homepage_url END,
       repo_url = CASE WHEN repo_url = 'https://github.com/edsonbittencourt/matosSoaresBibliaApi'
                       THEN 'https://github.com/pepaulo/matosSoaresBibliaApi' ELSE repo_url END,
       updated_at = strftime('%Y-%m-%dT%H:%M:%SZ', 'now')
 WHERE slug = 'matos-soares-biblia-api'
   AND (homepage_url = 'https://github.com/edsonbittencourt/matosSoaresBibliaApi' OR repo_url = 'https://github.com/edsonbittencourt/matosSoaresBibliaApi');

-- Qualify the old description and remove the open-source claim only when the
-- listing now points to the public copy and still has its original description
-- and no recorded license.
UPDATE apis
   SET description = 'Verse-level access to Fr. Matos Soares'' Portuguese translation of the Sixto-Clementine Vulgate. The original repository is no longer publicly accessible; this public copy preserves the original Flask API and CSV data for self-hosting. No current hosted API or explicit reuse license has been verified.',
       open_source = 0,
       updated_at = strftime('%Y-%m-%dT%H:%M:%SZ', 'now')
 WHERE slug = 'matos-soares-biblia-api'
   AND homepage_url = 'https://github.com/pepaulo/matosSoaresBibliaApi'
   AND repo_url = 'https://github.com/pepaulo/matosSoaresBibliaApi'
   AND description = 'Verse-level access to the Portuguese translation of the Sixto-Clementine Vulgate made by Fr. Matos Soares — a standard Catholic Portuguese text that is hard to find in machine-readable form anywhere else. Small, focused, and open source.'
   AND license IS NULL;

-- Magisterium (429), Divinum Officium (403), and eCatholic (403) are not
-- confirmed dead URLs. No data change or unpublishing is justified.
