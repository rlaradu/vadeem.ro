-- vadeem.ro: întrebări pentru 2–8 decembrie 2026 (3 pe zi), în stilul celor existente.
-- Rulează în Supabase -> SQL Editor. Se poate rula de mai multe ori: o întrebare se adaugă
-- doar dacă ziua și poziția nu există deja. Fără poze (imaginile nu se mai afișează).
-- Răspunsurile sunt estimări rotunde, fără surse: citește-le o dată înainte să le rulezi.

insert into public.daily_questions (publish_date, position, question_text, correct_answer, explanation_text, unit)
select v.d::date, v.p, v.q, v.a, v.e, v.u
from (values
  -- 2 decembrie
  ('2026-12-02', 1, 'Câte boabe are un știulete de porumb fiert, cumpărat de la mare?', 560,
   E'- Rânduri de boabe pe un știulete ...................... 16\n- Boabe pe fiecare rând ................................. x 35\n- 16 rânduri x 35 boabe ................................. = 560 de boabe', 'BOABE'),
  ('2026-12-02', 2, 'Câte apeluri primește 112 într-o singură zi?', 38000,
   E'- Apeluri primite de 112 într-un an ................... 14.000.000\n- Zile într-un an ....................................... ÷ 365\n- 14.000.000 ÷ 365 ...................................... ≈ 38.000 de apeluri pe zi', 'APELURI'),
  ('2026-12-02', 3, 'Câte fire de iarbă sunt pe un teren de fotbal?', 142800000,
   E'- Lungimea x lățimea terenului (105 m x 68 m) ......... = 7.140 m²\n- Fire de iarbă pe un metru pătrat ...................... x 20.000\n- 7.140 m² x 20.000 fire ................................ = 142.800.000 de fire', 'FIRE'),

  -- 3 decembrie
  ('2026-12-03', 1, 'Câte litere are Constituția României?', 75000,
   E'- Articole în Constituție ............................ 156\n- Cuvinte pe articol, în medie ........................ x 80 = 12.500 de cuvinte\n- Litere într-un cuvânt, în medie ..................... x 6\n- 12.500 cuvinte x 6 litere ............................ = 75.000 de litere', 'LITERE'),
  ('2026-12-03', 2, 'Câte ouă face o găină pe parcursul vieții?', 700,
   E'- Ouă pe an, la o găină ouătoare ..................... 280\n- Ani în care ouă bine ................................. x 2,5\n- 280 ouă x 2,5 ani ..................................... = 700 de ouă', 'OUĂ'),
  ('2026-12-03', 3, 'Câte șuruburi are o Dacia?', 3000,
   E'- Piese într-o mașină ................................. 12.000\n- Procent de piese care sunt șuruburi sau prinderi ..... x 25%\n- 12.000 piese x 0,25 ................................... = 3.000 de șuruburi', 'ȘURUBURI'),

  -- 4 decembrie
  ('2026-12-04', 1, 'Câte pahare de vin fiert se vând într-o seară la Târgul de Crăciun din Sibiu?', 2500,
   E'- Tonete care vând vin fiert ............................ 25\n- Pahare vândute de o tonetă într-o seară ............... x 100\n- 25 tonete x 100 pahare ................................ = 2.500 de pahare', 'PAHARE'),
  ('2026-12-04', 2, 'Câte noduri are un covor oltenesc de 2 pe 3 metri?', 240000,
   E'- Suprafața covorului (2 m x 3 m) ..................... 6 m²\n- Noduri pe un metru pătrat, la un covor bun ........... x 40.000\n- 6 m² x 40.000 noduri ................................ = 240.000 de noduri', 'NODURI'),
  ('2026-12-04', 3, 'Câte furnici trăiesc într-un mușuroi din pădure?', 200000,
   E'- Volumul unui mușuroi mare .......................... 250 de litri\n- Furnici pe un litru de mușuroi ....................... x 800\n- 250 litri x 800 furnici .............................. = 200.000 de furnici', 'FURNICI'),

  -- 5 decembrie
  ('2026-12-05', 1, 'Câte boabe de strugure intră într-o sticlă de vin?', 650,
   E'- Struguri necesari pentru o sticlă de 0,75 litri ..... 1.300 de grame\n- Greutatea unei boabe de strugure ...................... ÷ 2 grame\n- 1.300 g ÷ 2 g ......................................... = 650 de boabe', 'BOABE'),
  ('2026-12-05', 2, 'Câte cuvinte are Dicționarul explicativ al limbii române?', 65000,
   E'- Pagini în dicționar ................................ 1.300\n- Cuvinte explicate pe o pagină ........................ x 50\n- 1.300 pagini x 50 cuvinte ............................. = 65.000 de cuvinte', 'CUVINTE'),
  ('2026-12-05', 3, 'Câte grăunțe de sare încap într-o linguriță?', 20000,
   E'- Sare într-o linguriță rasă ........................... 6 grame = 6.000 mg\n- Greutatea unui grăunte de sare ........................ ÷ 0,3 mg\n- 6.000 mg ÷ 0,3 mg ................................... = 20.000 de grăunțe', 'GRĂUNȚE'),

  -- 6 decembrie
  ('2026-12-06', 1, 'Câte ore zboară un pilot de avion într-o carieră întreagă?', 24000,
   E'- Ore de zbor pe an ..................................... 800\n- Ani de carieră ........................................ x 30\n- 800 ore x 30 ani ..................................... = 24.000 de ore', 'ORE'),
  ('2026-12-06', 2, 'Câte cusături are o ie lucrată de mână?', 120000,
   E'- Ore de lucru la o ie ................................. 100\n- Cusături făcute într-o oră ............................ x 1.200\n- 100 ore x 1.200 cusături ............................. = 120.000 de cusături', 'CUSĂTURI'),
  ('2026-12-06', 3, 'Câți litri de lapte de oaie trebuie pentru o roată de cașcaval?', 25,
   E'- Greutatea unei roți de cașcaval ..................... 5 kg\n- Lapte de oaie pentru un kilogram de cașcaval ........ x 5 litri\n- 5 kg x 5 litri ....................................... = 25 de litri', 'LITRI'),

  -- 7 decembrie
  ('2026-12-07', 1, 'Câte borcane de miere dă un stup într-un an?', 50,
   E'- Miere produsă de un stup într-un an ................ 25 kg\n- Miere dintr-un borcan ................................ ÷ 0,5 kg\n- 25 kg ÷ 0,5 kg ....................................... = 50 de borcane', 'BORCANE'),
  ('2026-12-07', 2, 'Câte bilete se joacă la o extragere Loto 6/49?', 1000000,
   E'- Jucători la o extragere ............................. 500.000\n- Bilete jucate de fiecare ............................. x 2\n- 500.000 jucători x 2 bilete .......................... = 1.000.000 de bilete', 'BILETE'),
  ('2026-12-07', 3, 'Câte blocuri de piatră are zidul unei cetăți dacice din Munții Orăștiei?', 16000,
   E'- Lungimea zidului (600 m) x înălțimea (4 m) ......... = 2.400 m² de zid\n- Suprafața feței unui bloc (0,5 m x 0,3 m) ............ ÷ 0,15 m²\n- 2.400 m² ÷ 0,15 m² .................................. = 16.000 de blocuri', 'BLOCURI'),

  -- 8 decembrie
  ('2026-12-08', 1, 'Câte cuburi de zahăr sunt într-un bax cu 6 sticle de suc de 2 litri?', 300,
   E'- Suc în bax (6 sticle x 2 litri) ...................... 12 litri\n- Zahăr într-un litru de suc ........................... x 100 g = 1.200 g\n- Greutatea unui cub de zahăr ........................... ÷ 4 g\n- 1.200 g ÷ 4 g ........................................ = 300 de cuburi', 'CUBURI'),
  ('2026-12-08', 2, 'Câte semințe are un pepene de Dăbuleni?', 400,
   E'- Greutatea unui pepene ................................ 8 kg\n- Semințe la un kilogram de pepene ...................... x 50\n- 8 kg x 50 semințe .................................... = 400 de semințe', 'SEMINȚE'),
  ('2026-12-08', 3, 'Câte cărți sunt pe rafturile unei biblioteci județene?', 300000,
   E'- Suprafața depozitului de cărți ...................... 1.500 m²\n- Cărți pe un metru pătrat de raft ..................... x 200\n- 1.500 m² x 200 cărți ................................ = 300.000 de cărți', 'CĂRȚI')
) as v(d, p, q, a, e, u)
where not exists (
  select 1 from public.daily_questions x
  where x.publish_date = v.d::date and x.position = v.p
);

-- Verificare: ar trebui să vezi 3 întrebări pe zi, între 2 și 8 decembrie.
select publish_date, count(*) as intrebari
from public.daily_questions
where publish_date between '2026-12-02' and '2026-12-08'
group by publish_date
order by publish_date;
