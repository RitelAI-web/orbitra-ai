update public.retail_course_chapters c
set simulation = jsonb_set(
  c.simulation,
  '{decision_cards}',
  (
    select coalesce(jsonb_agg(
      jsonb_set(card.value, '{options}',
        (
          select coalesce(jsonb_agg(
            case
              when lower(trim(coalesce(opt.value->>'feedback','')))='undefined'
                or nullif(trim(coalesce(opt.value->>'feedback','')), '') is null
              then jsonb_set(opt.value, '{feedback}',
                to_jsonb(case when coalesce((opt.value->>'correct')::boolean,false)
                  then 'Alasan: pilihan ini menjaga urutan keputusan dan bukti pada skenario. Lampirkan sumber, PIC, serta hasil verifikasi sebelum menutup kasus.'
                  else 'Mengapa belum tepat: tindakan ini belum menyelesaikan akar masalah atau belum didukung bukti cukup. Batasi dampak, periksa sumber resmi, dan catat tindak lanjut.'
                end), true)
              else opt.value
            end order by opt.ordinality
          ), '[]'::jsonb)
          from jsonb_array_elements(coalesce(card.value->'options','[]'::jsonb)) with ordinality as opt(value,ordinality)
        ), true
      ) order by card.ordinality
    ), '[]'::jsonb)
    from jsonb_array_elements(coalesce(c.simulation->'decision_cards','[]'::jsonb)) with ordinality as card(value,ordinality)
  ),
  true
),
updated_at=now()
where c.document_id='32af8aef-2512-4a6b-9225-5899a3f28995'
and exists (
  select 1
  from jsonb_array_elements(coalesce(c.simulation->'decision_cards','[]'::jsonb)) card
  cross join lateral jsonb_array_elements(coalesce(card->'options','[]'::jsonb)) opt
  where lower(trim(coalesce(opt->>'feedback','')))='undefined'
     or nullif(trim(coalesce(opt->>'feedback','')),'') is null
);