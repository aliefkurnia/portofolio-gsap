-- Education — run once in Supabase SQL Editor
-- (https://supabase.com/dashboard → your project → SQL Editor → New query)
-- Creates the table + policies, then seeds it from the CV. Run it a single
-- time; re-running would insert the seed rows again.

CREATE TABLE IF NOT EXISTS education (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  institution TEXT NOT NULL,
  qualification TEXT NOT NULL,
  date_range TEXT,
  location TEXT,
  points JSONB DEFAULT '[]'::jsonb,
  icon_url TEXT,
  icon_bg TEXT DEFAULT '#ffffff',
  sort_order INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

ALTER TABLE education ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public read education" ON education FOR SELECT USING (true);
CREATE POLICY "Allow all education" ON education FOR ALL USING (true) WITH CHECK (true);

-- Seed (from the CV's Education & Training section)
INSERT INTO education (institution, qualification, date_range, location, points, icon_url, sort_order) VALUES
(
  'Institut Teknologi PLN',
  'Bachelor''s Degree in Informatics Engineering',
  '2018 - 2022',
  'Jakarta, Indonesia',
  '["Thesis: an automated irrigation system using Arduino, soil-moisture sensors, and Sugeno fuzzy logic.","Creative Director of the Student Executive Board (BEM), 2019 - 2020."]'::jsonb,
  NULL,
  0
),
(
  'Code Development Indonesia (CODE.ID)',
  '.NET Developer Bootcamp',
  'Nov 2022 - Apr 2023',
  'Bogor, Indonesia',
  '["Built the master-data module of the Hotel Realta project and integrated it with the other sub-modules.","Implemented MVC with C#, SQL Server, and Entity Framework, and built responsive interfaces with Blazor and Bootstrap."]'::jsonb,
  'https://idgqcdvzracfvmznjwzm.supabase.co/storage/v1/object/public/portfolio-assets/company/codeid.png',
  1
),
(
  'Digital Talent Scholarship — Ministry of Communication and Informatics',
  'Machine Learning Developer Certificate',
  '2022',
  'Remote',
  '[]'::jsonb,
  'https://idgqcdvzracfvmznjwzm.supabase.co/storage/v1/object/public/portfolio-assets/company/digitalent.png',
  2
);
