# Lange nødder

Fjollet musikspil: fire herrer, otte ben, otte toner. Klik på et ben – *doing!* – og bjælderne klinger, mens nødderne dingler. Spil en sang fejlfrit i "Forsøg med hjælp", skriv dit navn og kom på top 20.

Spil: https://charley82.github.io/lange-noedder/

## Fælles top 20

Uden opsætning gemmes tavlen i hver spillers egen browser. Sådan får alle én fælles tavle:

1. Opret et gratis projekt på https://supabase.com (region: Frankfurt eller Stockholm).
2. Åbn **SQL Editor**, indsæt indholdet af `supabase/setup.sql`, og tryk **Run**.
3. Gå til **Project Settings > API** og kopiér **Project URL** og **anon public**-nøglen.
4. Indsæt de to værdier i `config.js` og commit. GitHub Pages opdaterer selv efter et minut.

`anon`-nøglen må gerne ligge offentligt: databasen tillader kun at *tilføje* nye sejre (navn 1–24 tegn og en af spillets sange) og at læse top-listen og totalen – ikke at rette eller slette.

Ryd tavlen: kør `truncate public.ln_wins;` i SQL Editor. Fjern et enkelt navn: `delete from public.ln_wins where lower(btrim(name)) = 'navn';`
