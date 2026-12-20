-- Tighten retail team policy evaluation and index high-traffic foreign keys.
DROP POLICY IF EXISTS retail_team_members_manage ON public.retail_team_members;
DROP POLICY IF EXISTS retail_team_members_select ON public.retail_team_members;
CREATE POLICY retail_team_members_select ON public.retail_team_members
  FOR SELECT TO authenticated
  USING ((SELECT private.is_org_member(organization_id)));
CREATE POLICY retail_team_members_insert ON public.retail_team_members
  FOR INSERT TO authenticated
  WITH CHECK (
    (SELECT private.has_org_role(organization_id, ARRAY['owner','admin','manager']::public.member_role[]))
    AND created_by = (SELECT auth.uid())
  );
CREATE POLICY retail_team_members_update ON public.retail_team_members
  FOR UPDATE TO authenticated
  USING ((SELECT private.has_org_role(organization_id, ARRAY['owner','admin','manager']::public.member_role[])))
  WITH CHECK (
    (SELECT private.has_org_role(organization_id, ARRAY['owner','admin','manager']::public.member_role[]))
    AND created_by = (SELECT auth.uid())
  );
CREATE POLICY retail_team_members_delete ON public.retail_team_members
  FOR DELETE TO authenticated
  USING ((SELECT private.has_org_role(organization_id, ARRAY['owner','admin','manager']::public.member_role[])));

CREATE INDEX IF NOT EXISTS retail_customer_interactions_created_by_idx ON public.retail_customer_interactions (created_by);
CREATE INDEX IF NOT EXISTS retail_customer_interactions_customer_org_idx ON public.retail_customer_interactions (customer_id, organization_id);
CREATE INDEX IF NOT EXISTS retail_customers_created_by_idx ON public.retail_customers (created_by);
CREATE INDEX IF NOT EXISTS retail_expenses_created_by_idx ON public.retail_expenses (created_by);
CREATE INDEX IF NOT EXISTS retail_expenses_location_idx ON public.retail_expenses (location_id);
CREATE INDEX IF NOT EXISTS retail_learning_assessment_attempts_assessment_idx ON public.retail_learning_assessment_attempts (assessment_id);
CREATE INDEX IF NOT EXISTS retail_learning_chapter_progress_chapter_idx ON public.retail_learning_chapter_progress (chapter_id);
CREATE INDEX IF NOT EXISTS retail_purchase_order_items_product_idx ON public.retail_purchase_order_items (product_id);
CREATE INDEX IF NOT EXISTS retail_purchase_order_items_order_idx ON public.retail_purchase_order_items (purchase_order_id);
CREATE INDEX IF NOT EXISTS retail_purchase_orders_created_by_idx ON public.retail_purchase_orders (created_by);
CREATE INDEX IF NOT EXISTS retail_purchase_orders_location_idx ON public.retail_purchase_orders (location_id);
CREATE INDEX IF NOT EXISTS retail_purchase_orders_supplier_idx ON public.retail_purchase_orders (supplier_id);
CREATE INDEX IF NOT EXISTS retail_suppliers_created_by_idx ON public.retail_suppliers (created_by);
CREATE INDEX IF NOT EXISTS retail_tasks_created_by_idx ON public.retail_tasks (created_by);
CREATE INDEX IF NOT EXISTS retail_tasks_location_idx ON public.retail_tasks (location_id);
CREATE INDEX IF NOT EXISTS retail_team_members_created_by_idx ON public.retail_team_members (created_by);
