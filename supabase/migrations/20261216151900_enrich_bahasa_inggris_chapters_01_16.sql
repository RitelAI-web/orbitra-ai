with plan(chapter_number,focus,scenario,deliverable,criterion,s1,s2,s3,s4,s5) as (values
(1,'service sequence','a tourist asks for an item that is unavailable','a six-turn service dialogue','every stock statement is verified','Open with a courteous greeting','Ask one focused discovery question','Check stock and policy before speaking','Offer a realistic alternative','Confirm the next action and close'),
(2,'needs discovery','a shopper needs a travel charger but has not stated device model or budget','a needs-discovery question map','open questions precede recommendation','Invite the customer to describe intended use','Clarify device and compatibility constraints','Confirm budget and practical limits','Paraphrase the need in plain English','Ask for confirmation before searching'),
(3,'evidence-based product copy','a listing contains unsupported claims about a lunch container','a 45-word product description and claim log','each factual claim maps to approved product data','Separate feature from customer benefit','Identify claims requiring evidence','Select only verified specifications','Write concise channel-appropriate copy','Add limitations and care instructions'),
(4,'language accuracy','a cashier confuses quantities, decimals, dates and similar-sounding product terms','a pronunciation and number-readback drill','the spoken amount matches the POS record','Identify terms likely to be misheard','Practise stress on product vocabulary','Read prices and quantities aloud','Use read-back to confirm dates and amounts','Record corrections and repeat the drill'),
(5,'document control','a shelf label conflicts with the current product master','a corrected bilingual shelf label','SKU, unit, price and date match the approved source','Identify the document audience and purpose','Retrieve the approved product record','Draft concise bilingual information','Check units, price and effective date','Route the label for approval'),
(6,'supplier correspondence','a supplier quotation omits lead time and minimum order quantity','a structured clarification email','all commercial questions are explicit and traceable','State the purchase context and reference','List missing price and specification details','Ask about MOQ, lead time and validity','Request written confirmation and attachments','Set a response deadline and follow-up owner'),
(7,'incident reporting','a shift records a stock discrepancy without evidence or chronology','a neutral incident report','facts, estimates and actions are clearly separated','Record time, location and reporter role','Describe observed facts without blame','Attach count and system references','State containment and escalation actions','Assign owner and follow-up deadline'),
(8,'spoken briefing','a shift team misunderstands a promotion change','a 90-second shift briefing with read-back','staff can repeat eligibility and exclusions accurately','State the operational change','Explain who is affected and when','Give the action sequence','Ask a team member to read back conditions','Record questions and unresolved points'),
(9,'data presentation','weekly conversion falls while traffic rises','a one-slide English performance update','metric, comparison period and caveat are explicit','Name the KPI and its definition','State baseline and comparison period','Describe the observed change without causal claims','Offer a testable recommendation','Name owner, measure and review date'),
(10,'ethical negotiation','a supplier requests a larger order in exchange for an unverified discount','a negotiation brief and conditional counteroffer','concessions are linked to verified terms','Separate target from minimum acceptable terms','Identify evidence needed for the offer','Ask clarifying commercial questions','Trade concessions conditionally','Summarise agreed terms in writing'),
(11,'service recovery','a customer complains about a price mismatch at checkout','an apology, fact-check and resolution script','the response follows policy and does not promise unauthorised compensation','Listen and acknowledge the concern','Repeat the issue neutrally','Check shelf, POS and promotion records','Explain approved resolution options','Confirm outcome and escalation route'),
(12,'digital collaboration','a branch team receives conflicting instructions in chat','a concise action message with version control','one owner, deadline and source of truth are visible','Identify the decision and channel','Link the current approved document','Write action, owner and deadline','Request acknowledgement from recipients','Archive superseded instructions'),
(13,'transaction language','an overseas customer asks about tax, change and receipt details','a checkout role-play with amount read-back','currency, quantity and total are repeated accurately','Confirm item and quantity','State unit price and applicable terms','Read the total and payment method','Confirm amount received and change','Offer receipt and close politely'),
(14,'inclusive communication','a customer misunderstands promotion exclusions','a plain-language explanation and comprehension check','all conditions remain accurate without stereotyping','Ask the customer''s preferred explanation format','Replace idioms with plain language','Explain dates and exclusions in order','Invite questions without pressure','Ask the customer to summarise key conditions'),
(15,'privacy-aware writing','a receipt image containing personal data is shared in a public chat','a redacted incident message and escalation note','no unnecessary personal data is repeated','Identify exposed data categories','Stop further sharing and use approved escalation','Redact identifiers from the working example','Write a neutral notification to the owner','Record containment without duplicating sensitive data'),
(16,'portfolio consistency','a store prepares customer, supplier and staff documents for one launch','a linked portfolio with source register','facts, dates and product names remain consistent across artifacts','Choose one coherent retail scenario','Build a verified source and assumption register','Draft customer-facing and supplier artifacts','Review consistency, tone and privacy','Present revisions and reflect on feedback')
), target as (
 select ch.id,ch.chapter_number,ch.title,p.focus,p.scenario,p.deliverable,p.criterion,p.s1,p.s2,p.s3,p.s4,p.s5
 from public.retail_course_chapters ch join plan p using(chapter_number)
 where ch.document_id='1b829a04-5166-4984-88f2-3428ab88298a'
)
update public.retail_course_chapters ch
set
 content = ch.content || E'\n\n## Applied English practice: ' || t.focus || E'\n\nUse this chapter in a realistic branch situation: ' || t.scenario || E'. First identify the audience, purpose and facts already verified. Draft the communication in clear, courteous English. Mark every unknown detail as a question rather than filling it with an assumption. Read the draft aloud, check names, numbers, dates and commercial conditions against the approved source, then revise for clarity.\n\n**Required artefact:** ' || t.deliverable || E'.\n\n**Quality check:** ' || t.criterion || E'. A strong submission shows the source of each factual statement, distinguishes confirmed information from uncertainty, and names the next action and responsible role. Use synthetic details in classroom practice; never copy real customer identifiers into a public exercise.',
 learning_objectives = coalesce(ch.learning_objectives,'[]'::jsonb) || jsonb_build_array('Produce and quality-check ' || t.deliverable || ' for the chapter focus: ' || t.focus || '.'),
 exercises = coalesce(ch.exercises,'[]'::jsonb) || jsonb_build_array(jsonb_build_object(
   'type','applied_english_artifact',
   'prompt','Scenario: ' || t.scenario || '. Create ' || t.deliverable || '. Explain which facts you verified, which remain unknown, and how your wording protects customer or business trust.',
   'answer','Model response: create ' || t.deliverable || ' using the chapter scenario. Include a clear purpose, audience-appropriate wording, verified facts only, one explicit next action, and a responsible role. Where a fact is missing, write a clarification question instead of inventing it.',
   'explanation','Review against this chapter criterion: ' || t.criterion || '. Award credit for accuracy, audience fit, clarity, evidence discipline, and an actionable close; alternative wording is acceptable when it preserves the facts and conditions.'
 )),
 simulation = coalesce(ch.simulation,'{}'::jsonb) || jsonb_build_object(
   'title', t.focus || ' — Branch Practice Lab',
   'description', 'A role-based English practice lab using the scenario: ' || t.scenario || '. Learners prepare ' || t.deliverable || ', distinguish verified facts from assumptions, and revise after peer feedback. Success requires: ' || t.criterion || '.',
   'inputs', jsonb_build_array('scenario brief: ' || t.scenario,'approved synthetic product or policy record','audience and channel card','fact-versus-assumption checklist'),
   'outputs', jsonb_build_array(t.deliverable,'verification notes','revision log','peer feedback against: ' || t.criterion)
 ),
 visualization = jsonb_build_object(
   'type','process_flow',
   'title',t.focus || ' — communication workflow',
   'caption','Five practical checkpoints for the chapter-specific English task.',
   'steps',jsonb_build_array(t.s1,t.s2,t.s3,t.s4,t.s5),
   'key_terms',jsonb_build_array(t.focus,'verified information','audience fit','clear action','revision'),
   'case_title',t.scenario
 ),
 updated_at=now()
from target t
where ch.id=t.id
  and ch.content not like '%## Applied English practice:%';
