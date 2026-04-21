-- ============================================================
-- ProductOS — Supabase Table Setup
-- Run this in your Supabase SQL Editor (Dashboard → SQL Editor)
-- ============================================================

-- 1. Create the products table
CREATE TABLE IF NOT EXISTS products (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name        TEXT NOT NULL,
  count       INTEGER NOT NULL DEFAULT 0,
  assigned_to TEXT NOT NULL,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Enable Row Level Security (RLS)
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- 3. Allow public read & write (for demo / public app)
--    ⚠️ For production, restrict these to authenticated users.
CREATE POLICY "Allow public select"
  ON products FOR SELECT
  USING (true);

CREATE POLICY "Allow public insert"
  ON products FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Allow public update"
  ON products FOR UPDATE
  USING (true);

CREATE POLICY "Allow public delete"
  ON products FOR DELETE
  USING (true);

-- 4. (Optional) Seed some sample data to get started
INSERT INTO products (name, count, assigned_to) VALUES
  ('Wireless Keyboard', 24, 'Alice Johnson'),
  ('USB-C Hub', 15, 'Bob Smith'),
  ('Noise-Cancelling Headphones', 8, 'Alice Johnson'),
  ('Standing Desk Mat', 30, 'Carol Lee');
