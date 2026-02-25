-- Migration: Create ai_usage_metrics table
-- Feature: 011-ai-insights
-- Description: Tracks API call usage for monitoring, billing, and analytics

-- Create enum for feature types
CREATE TYPE feature_type AS ENUM ('can_afford', 'receipt_judge', 'monthly_insights');

CREATE TABLE ai_usage_metrics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  feature_type feature_type NOT NULL,
  api_call_count INT NOT NULL CHECK (api_call_count >= 1),
  tokens_used INT NOT NULL CHECK (tokens_used >= 0),
  response_time_ms INT NOT NULL CHECK (response_time_ms >= 0 AND response_time_ms < 60000),
  success_status BOOLEAN NOT NULL,
  error_type TEXT CHECK (error_type IN ('network', 'timeout', 'rate_limit', 'content_safety', 'quota_exceeded', 'invalid_request', 'auth_failed')),
  timestamp TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- RLS Policies
ALTER TABLE ai_usage_metrics ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own metrics"
  ON ai_usage_metrics FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own metrics"
  ON ai_usage_metrics FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own metrics"
  ON ai_usage_metrics FOR DELETE
  USING (auth.uid() = user_id);

-- Indexes
CREATE INDEX idx_ai_usage_user_id ON ai_usage_metrics(user_id);
CREATE INDEX idx_ai_usage_timestamp ON ai_usage_metrics(timestamp DESC);
CREATE INDEX idx_ai_usage_feature_type ON ai_usage_metrics(user_id, feature_type);
CREATE INDEX idx_ai_usage_success ON ai_usage_metrics(user_id, success_status);
