-- Migration: Create receipt_commentaries table
-- Feature: 011-ai-insights
-- Description: Stores AI-generated commentary on uploaded receipts with OCR data

CREATE TABLE receipt_commentaries (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  receipt_image_url TEXT NOT NULL,
  ocr_extracted_data JSONB NOT NULL, -- Stores OcrExtractedData as JSON
  ai_commentary TEXT NOT NULL CHECK (char_length(ai_commentary) >= 10 AND char_length(ai_commentary) <= 500),
  emoji_used TEXT,
  rating_badge TEXT CHECK (rating_badge IN ('Justified', 'Questionable', 'Wasteful')),
  generated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  is_deleted BOOLEAN NOT NULL DEFAULT false,
  deleted_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- RLS Policies
ALTER TABLE receipt_commentaries ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own receipts"
  ON receipt_commentaries FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own receipts"
  ON receipt_commentaries FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own receipts"
  ON receipt_commentaries FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own receipts"
  ON receipt_commentaries FOR DELETE
  USING (auth.uid() = user_id);

-- Indexes
CREATE INDEX idx_receipt_commentaries_user_id ON receipt_commentaries(user_id);
CREATE INDEX idx_receipt_commentaries_generated_at ON receipt_commentaries(generated_at DESC);

-- Updated_at trigger
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_receipt_commentaries_updated_at
  BEFORE UPDATE ON receipt_commentaries
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
