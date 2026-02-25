# Supabase Migrations for AI Insights Feature

This directory contains SQL migrations for the **011-ai-insights** feature.

## Migration Files

1. `20260225000001_create_receipt_commentaries.sql` - Receipt commentary storage
2. `20260225000002_create_monthly_insights.sql` - Monthly financial insights
3. `20260225000003_create_ai_usage_metrics.sql` - API usage tracking

## How to Apply Migrations

### Option 1: Supabase Studio (Web Dashboard)

1. Go to your Supabase project dashboard
2. Navigate to **SQL Editor**
3. Copy and paste each migration file's contents in order
4. Click **Run** for each migration

### Option 2: Supabase CLI

If you have the Supabase CLI installed:

```bash
# Install Supabase CLI (if not installed)
npm install -g supabase

# Link to your project (first time only)
supabase link --project-ref YOUR_PROJECT_REF

# Push migrations to remote database
supabase db push
```

### Option 3: Programmatic (Supabase Management API)

The migrations can also be applied programmatically using the Supabase Management API.

## Tables Created

### 1. receipt_commentaries
- Stores AI-generated commentary on uploaded receipts
- OCR extracted data stored as JSONB
- RLS enabled (users can only access their own data)

### 2. monthly_insights
- Stores AI-generated personalized financial observations
- Includes custom enum type: `insight_type`
- RLS enabled (users can only access their own data)

### 3. ai_usage_metrics
- Tracks API call usage for monitoring and billing
- Includes custom enum type: `feature_type`
- RLS enabled (users can only access their own data)

## RLS Security

All tables have Row Level Security (RLS) enabled with policies that ensure:
- Users can only SELECT their own data (WHERE auth.uid() = user_id)
- Users can only INSERT data with their own user_id
- Users can only UPDATE their own data

## Indexes

Optimized indexes created for:
- User ID lookups (all tables)
- Timestamp-based queries (DESC order)
- Feature type filtering (ai_usage_metrics)
- Success status filtering (ai_usage_metrics)

## Rollback

To rollback these migrations, run the following SQL:

```sql
-- Drop tables (in reverse order due to dependencies)
DROP TABLE IF EXISTS ai_usage_metrics CASCADE;
DROP TABLE IF EXISTS monthly_insights CASCADE;
DROP TABLE IF EXISTS receipt_commentaries CASCADE;

-- Drop enums
DROP TYPE IF EXISTS feature_type;
DROP TYPE IF EXISTS insight_type;

-- Drop trigger function
DROP FUNCTION IF EXISTS update_updated_at_column() CASCADE;
```

## Next Steps

After applying these migrations:
1. Verify tables exist in Supabase Studio
2. Test RLS policies with sample queries
3. Update Flutter app to use the new tables
