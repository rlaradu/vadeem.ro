-- vadeem.ro: întrebări pentru 24–30 noiembrie 2026 (3 pe zi), în stilul celor existente.
-- Rulează în Supabase -> SQL Editor. Se poate rula de mai multe ori: o întrebare se adaugă
-- doar dacă ziua și poziția nu există deja. Fără poze (image_url rămâne null = imagine generată);
-- pozele le adaugi din admin. Răspunsurile sunt estimări rotunde: citește-le o dată.

insert into public.daily_questions (publish_date, position, question_text, correct_answer, explanation_text, unit)
select v.d::date, v.p, v.q, v.a, v.e, v.u
from (values
  -- 24 noiembrie
  ('2026-11-24', 1, 'Câte ore ar dura să parcurgi pe jos Transfăgărășanul, de la un capăt la altul?', 18,
   E'- Lungimea drumului Transfăgărășan ................... 90 km\n- Viteza de mers pe jos ................................. ÷ 5 km/oră\n- 90 km ÷ 5 km/oră .................................... = 18 ore', 'ORE'),
  ('2026-11-24', 2, 'Câte zile ar dura să cobori cu caiacul pe tot Oltul, de la izvor până la vărsare?', 21,
   E'- Lungimea râului Olt ................................. 615 km\n- Distanța parcursă cu caiacul pe zi .................. ÷ 30 km\n- 615 km ÷ 30 km pe zi ................................ ≈ 21 de zile', 'ZILE'),
  ('2026-11-24', 3, 'Câte etaje ar avea un bloc la fel de înalt ca Vârful Moldoveanu?', 848,
   E'- Înălțimea Vârfului Moldoveanu ...................... 2.544 metri\n- Înălțimea unui etaj de bloc .......................... ÷ 3 metri\n- 2.544 m ÷ 3 m ........................................ = 848 de etaje', 'ETAJE'),

  -- 25 noiembrie
  ('2026-11-25', 1, 'Câte ore ar dura să traversezi România cu mașina, de la granița de vest la cea de est?', 10,
   E'- Distanța pe șosea, vest - est ....................... 750 km\n- Viteza medie la drum lung ........................... ÷ 75 km/oră\n- 750 km ÷ 75 km/oră .................................. = 10 ore', 'ORE'),
  ('2026-11-25', 2, 'Câte terenuri de fotbal ar încăpea în partea românească a Deltei Dunării?', 500000,
   E'- Suprafața Deltei, partea din România .............. 3.500 km² = 350.000 de hectare\n- Suprafața unui teren de fotbal ..................... ÷ 0,7 hectare\n- 350.000 ha ÷ 0,7 ha .................................. = 500.000 de terenuri', 'TERENURI'),
  ('2026-11-25', 3, 'Câte piscine olimpice de apă se varsă în Marea Neagră prin Dunăre în fiecare minut?', 156,
   E'- Debitul Dunării la vărsare ........................ 6.500 m³ pe secundă\n- Secunde într-un minut ................................ x 60 = 390.000 m³ pe minut\n- Volumul unei piscine olimpice ....................... ÷ 2.500 m³\n- 390.000 m³ ÷ 2.500 m³ ............................ = 156 de piscine', 'PISCINE'),

  -- 26 noiembrie
  ('2026-11-26', 1, 'Câte porții de mămăligă ies dintr-un kilogram de mălai?', 12,
   E'- Mălai pus la fiert ................................. 1 kg\n- Mămăliga rezultată (mălaiul absoarbe apă) ......... x 3 = 3 kg\n- Greutatea unei porții ................................ ÷ 0,25 kg\n- 3 kg ÷ 0,25 kg ........................................ = 12 porții', 'PORȚII'),
  ('2026-11-26', 2, 'Câte sarmale încap într-o oală de 10 litri?', 70,
   E'- Volumul oalei ....................................... 10 litri = 10.000 cm³\n- Cât se umple efectiv ................................ x 70% = 7.000 cm³\n- Volumul unei sarmale ................................ ÷ 100 cm³\n- 7.000 cm³ ÷ 100 cm³ .................................. = 70 de sarmale', 'SARMALE'),
  ('2026-11-26', 3, 'Câte stadioane cât Arena Națională ar umple toți locuitorii Bucureștiului?', 31,
   E'- Locuitorii Bucureștiului ............................ 1.700.000\n- Locurile de pe Arena Națională ...................... ÷ 55.000\n- 1.700.000 ÷ 55.000 .................................. ≈ 31 de stadioane', 'STADIOANE'),

  -- 27 noiembrie
  ('2026-11-27', 1, 'Câți litri de benzină consumă o mașină pe drumul de la București la Brașov?', 13,
   E'- Distanța București - Brașov ........................ 180 km\n- Consumul mașinii ..................................... x 7 litri la 100 km\n- 180 km ÷ 100 = 1,8 sute de km ....................... x 7 litri\n- 1,8 x 7 litri ......................................... ≈ 13 litri', 'LITRI'),
  ('2026-11-27', 2, 'Câți kilometri are traseul Dunării de-a lungul României, de la Baziaș până la Sulina?', 1075,
   E'- Kilometrajul Dunării la intrarea în țară (Baziaș) ..... 1.075\n- Kilometrajul Dunării la vărsare (Sulina) ........... - 0\n- 1.075 - 0 ............................................. = 1.075 de kilometri', 'KILOMETRI'),
  ('2026-11-27', 3, 'Câte secunde ar dura să urci cele 175 de trepte ale Scării Școlarilor din Sighișoara?', 88,
   E'- Numărul de trepte .................................. 175\n- Timpul pentru o treaptă ............................. x 0,5 secunde\n- 175 trepte x 0,5 secunde ........................... ≈ 88 de secunde', 'SECUNDE'),

  -- 28 noiembrie
  ('2026-11-28', 1, 'Câți lei s-ar strânge dacă fiecare locuitor al Capitalei ar da câte un leu?', 1700000,
   E'- Locuitorii Bucureștiului ............................ 1.700.000\n- Suma dată de fiecare ................................ x 1 leu\n- 1.700.000 x 1 leu ..................................... = 1.700.000 de lei', 'LEI'),
  ('2026-11-28', 2, 'Câte minute ar dura drumul cu trenul de la București la Constanța?', 150,
   E'- Distanța București - Constanța ..................... 225 km\n- Viteza medie a trenului ............................. ÷ 90 km/oră\n- 225 km ÷ 90 km/oră = 2,5 ore ......................... x 60 minute\n- 2,5 ore x 60 .......................................... = 150 de minute', 'MINUTE'),
  ('2026-11-28', 3, 'Câte ore ar dura vizita Castelului Peleș dacă ai sta 5 minute în fiecare cameră?', 13,
   E'- Numărul de camere ................................... 160\n- Timpul petrecut într-o cameră ....................... x 5 minute = 800 de minute\n- Transformare în ore (800 ÷ 60) ...................... ≈ 13 ore', 'ORE'),

  -- 29 noiembrie
  ('2026-11-29', 1, 'Câți ani ți-ar lua să strângi 100.000 de lei, dacă pui deoparte câte un leu pe zi?', 274,
   E'- Suma de strâns ..................................... 100.000 de lei\n- Suma pusă deoparte pe zi ........................... ÷ 1 leu = 100.000 de zile\n- Zile într-un an ........................................ ÷ 365\n- 100.000 zile ÷ 365 .................................... ≈ 274 de ani', 'ANI'),
  ('2026-11-29', 2, 'Câte monede de 50 de bani, puse una peste alta, ar atinge înălțimea Palatului Parlamentului?', 42000,
   E'- Înălțimea Palatului Parlamentului .................. 84 m = 84.000 mm\n- Grosimea unei monede de 50 de bani ................. ÷ 2 mm\n- 84.000 mm ÷ 2 mm ...................................... = 42.000 de monede', 'MONEDE'),
  ('2026-11-29', 3, 'Câți pași face un alergător într-un maraton?', 35000,
   E'- Lungimea unui maraton ................................ 42.000 metri\n- Lungimea unui pas de alergare ....................... ÷ 1,2 metri\n- 42.000 m ÷ 1,2 m ....................................... ≈ 35.000 de pași', 'PAȘI'),

  -- 30 noiembrie
  ('2026-11-30', 1, 'Mâine e 1 Decembrie. Câte zile au trecut de la Marea Unire din 1918 până la 1 Decembrie 2026?', 39447,
   E'- Ani între 1 Decembrie 1918 și 1 Decembrie 2026 ...... 108\n- Zile fără anii bisecți (108 x 365) ................... 39.420\n- Ani bisecți în perioadă (din 1920, din 4 în 4 ani, până în 2024) ........ + 27 de zile\n- 39.420 + 27 ........................................... = 39.447 de zile', 'ZILE'),
  ('2026-11-30', 2, 'Câte ore cu soarele pe cer are Bucureștiul în luna decembrie?', 264,
   E'- Ore între răsărit și apus, în medie, în decembrie ... 8,5 ore pe zi\n- Zile în decembrie ...................................... x 31\n- 8,5 ore x 31 zile ..................................... ≈ 264 de ore', 'ORE'),
  ('2026-11-30', 3, 'Câte zile ar dura să mergi pe jos de la Cluj-Napoca la București, mergând 8 ore pe zi?', 11,
   E'- Distanța Cluj-Napoca - București ................... 450 km\n- Km parcurși pe zi (8 ore x 5 km/oră) .................. ÷ 40 km\n- 450 km ÷ 40 km pe zi ................................. ≈ 11 zile', 'ZILE')
) as v(d, p, q, a, e, u)
where not exists (
  select 1 from public.daily_questions x
  where x.publish_date = v.d::date and x.position = v.p
);

-- Verificare: ar trebui să vezi 3 întrebări pe zi, între 24 și 30 noiembrie.
select publish_date, count(*) as intrebari
from public.daily_questions
where publish_date between '2026-11-24' and '2026-11-30'
group by publish_date
order by publish_date;
