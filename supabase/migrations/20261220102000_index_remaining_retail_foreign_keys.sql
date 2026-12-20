-- Cover the remaining foreign keys reported by the Supabase performance advisor.
CREATE INDEX IF NOT EXISTS retail_knowledge_documents_reviewed_by_idx
  ON public.retail_knowledge_documents (reviewed_by);
CREATE INDEX IF NOT EXISTS retail_learning_progress_mission_idx
  ON public.retail_learning_progress (mission_id);
CREATE INDEX IF NOT EXISTS retail_marketing_campaigns_created_by_idx
  ON public.retail_marketing_campaigns (created_by);
