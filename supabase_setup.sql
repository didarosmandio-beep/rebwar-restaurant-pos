-- =========================================================================
-- Rebwar Restaurant & Kebab POS — Supabase PostgreSQL + Realtime Setup
-- Paste this entire script into Supabase -> SQL Editor -> New Query -> Run
-- =========================================================================

-- 1. Create the unified real-time POS store table
CREATE TABLE IF NOT EXISTS public.rebwar_pos_store (
  collection TEXT NOT NULL,
  doc_id TEXT NOT NULL,
  payload JSONB NOT NULL DEFAULT '{}'::jsonb,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (collection, doc_id)
);

-- 2. Enable Row Level Security (RLS) & allow POS terminals to read/write
ALTER TABLE public.rebwar_pos_store ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow Rebwar POS terminals full access" ON public.rebwar_pos_store;
CREATE POLICY "Allow Rebwar POS terminals full access"
  ON public.rebwar_pos_store
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- 3. Enable Supabase Realtime replication on this table (CRITICAL for instant sync)
ALTER TABLE public.rebwar_pos_store REPLICA IDENTITY FULL;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_publication_tables
    WHERE pubname = 'supabase_realtime'
      AND schemaname = 'public'
      AND tablename = 'rebwar_pos_store'
  ) THEN
    ALTER PUBLICATION supabase_realtime ADD TABLE public.rebwar_pos_store;
  END IF;
END $$;
