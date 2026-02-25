-- Migration: Create monthly_insights table
-- Feature: 011-ai-insights
-- Description: Stores AI-generated personalized financial observations

-- Create enum for insight types
CREATE TYPE insight_type AS ENUM ('savings_opportunity', 'positive_pattern');

CREATE TABLE monthly_insights (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  insight_type insight_type NOT NULL,
  title TEXT NOT NULL CHECK (char_length(title) >= 10 AND char_length(title) <= 100),
  description TEXT NOT NULL CHECK (char_length(description) >= 20 AND char_length(description) <= 500),
  calculated_impact DECIMAL(10,2) NOT NULL CHECK (calculated_impact >= 0),
  icon TEXT NOT NULL,
  accent_color TEXT NOT NULL CHECK (accent_color ~ '^#[0-9A-Fa-f]{6,8}$'),
  generated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- RLS Policies
ALTER TABLE monthly_insights ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own insights"
  ON monthly_insights FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own insights"
  ON monthly_insights FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own insights"
  ON monthly_insights FOR DELETE
  USING (auth.uid() = user_id);

-- Indexes
CREATE INDEX idx_monthly_insights_user_id ON monthly_insights(user_id);
CREATE INDEX idx_monthly_insights_generated_at ON monthly_insights(generated_at DESC);
CREATE INDEX idx_monthly_insights_type ON monthly_insights(user_id, insight_type);
