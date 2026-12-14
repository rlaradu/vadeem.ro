-- vadeem.ro: întrebări pentru 10–16 decembrie 2026 (3 pe zi), în stilul celor existente.
-- Rulează în Supabase -> SQL Editor. Se poate rula de mai multe ori: o întrebare se adaugă
-- doar dacă ziua și poziția nu există deja. Fără poze (imaginile nu se mai afișează).
-- Răspunsurile sunt estimări rotunde, fără surse: citește-le o dată înainte să le rulezi.

insert into public.daily_questions (publish_date, position, question_text, correct_answer, explanation_text, unit)
select v.d::date, v.p, v.q, v.a, v.e, v.u
from (values
  -- 10 decembrie
  ('2026-12-10', 1, 'Câte avioane aterizează într-o zi pe Aeroportul Otopeni?', 147,
   E'- Pasageri pe Otopeni într-un an ...................... 16.000.000\n- Doar cei care sosesc (jumătate) ...................... ÷ 2 = 8.000.000\n- Zile într-un an ........................................ ÷ 365 ≈ 22.000 de pasageri pe zi\n- Pasageri într-un avion ................................ ÷ 150\n- 22.000 ÷ 150 ........................................... ≈ 147 de avioane', 'AVIOANE'),
  ('2026-12-10', 2, 'Câte mesaje trimiți pe WhatsApp într-un an?', 14600,
   E'- Mesaje trimise într-o zi obișnuită ................... 40\n- Zile într-un an ........................................ x 365\n- 40 mesaje x 365 zile ................................... = 14.600 de mesaje', 'MESAJE'),
  ('2026-12-10', 3, 'Câte pietre de pavaj are Piața Mare din Sibiu?', 1300000,
   E'- Suprafața Pieței Mari (142 m x 93 m) ................ ≈ 13.000 m²\n- Pietre pe un metru pătrat (10 cm x 10 cm) ............ x 100\n- 13.000 m² x 100 pietre ................................ = 1.300.000 de pietre', 'PIETRE'),

  -- 11 decembrie
  ('2026-12-11', 1, 'Câți ani de salariu minim costă un apartament cu 2 camere în Cluj-Napoca?', 26,
   E'- Prețul unui apartament cu 2 camere în Cluj .......... 160.000 € = 800.000 lei\n- Salariul minim net pe un an (2.600 lei x 12) ........ ÷ 31.200 lei\n- 800.000 lei ÷ 31.200 lei .............................. ≈ 26 de ani', 'ANI'),
  ('2026-12-11', 2, 'Câți urși bruni trăiesc în Carpații României?', 8000,
   E'- Păduri în Carpații României ........................... 48.000 km²\n- Suprafața de care are nevoie un urs ................... ÷ 6 km²\n- 48.000 km² ÷ 6 km² .................................... = 8.000 de urși', 'URȘI'),
  ('2026-12-11', 3, 'Câți călători urcă într-o zi în trenurile CFR?', 132000,
   E'- Trenuri de călători pe zi ............................. 1.100\n- Călători într-un tren, în medie ....................... x 120\n- 1.100 trenuri x 120 călători .......................... = 132.000 de călători', 'CĂLĂTORI'),

  -- 12 decembrie
  ('2026-12-12', 1, 'Câți copii se nasc în România într-o singură zi?', 400,
   E'- Copii născuți într-un an .............................. 146.000\n- Zile într-un an ........................................ ÷ 365\n- 146.000 ÷ 365 .......................................... = 400 de copii', 'COPII'),
  ('2026-12-12', 2, 'Câte cuvinte spune un comentator sportiv într-un meci de fotbal?', 9900,
   E'- Minute de meci, cu tot cu prelungiri ................. 95\n- Cât din timp vorbește comentatorul ................... x 70% ≈ 66 de minute\n- Cuvinte rostite pe minut .............................. x 150\n- 66 minute x 150 cuvinte ............................... = 9.900 de cuvinte', 'CUVINTE'),
  ('2026-12-12', 3, 'Câte sticle de jumătate de litru ar umple Lacul Sfânta Ana?', 1140000000,
   E'- Suprafața lacului ...................................... 190.000 m²\n- Adâncimea medie ........................................ x 3 m = 570.000 m³\n- Litri într-un metru cub ................................ x 1.000 = 570.000.000 de litri\n- Litri într-o sticlă .................................... ÷ 0,5\n- 570.000.000 ÷ 0,5 ...................................... = 1.140.000.000 de sticle', 'STICLE'),

  -- 13 decembrie
  ('2026-12-13', 1, 'Câți kilometri coboară pe schiuri, într-o zi, un schior la Poiana Brașov?', 20,
   E'- Coborâri pe pârtie într-o zi de schi ................. 10\n- Lungimea unei pârtii, în medie ........................ x 2 km\n- 10 coborâri x 2 km ..................................... = 20 de kilometri', 'KILOMETRI'),
  ('2026-12-13', 2, 'Câte mașini, bară la bară, ar încăpea pe Autostrada Soarelui, pe un singur sens?', 81200,
   E'- Lungimea Autostrăzii Soarelui ......................... 203 km = 203.000 m\n- Loc ocupat de o mașină în coloană ..................... ÷ 5 m = 40.600 de mașini pe bandă\n- Benzi pe un sens ....................................... x 2\n- 40.600 mașini x 2 benzi ................................ = 81.200 de mașini', 'MAȘINI'),
  ('2026-12-13', 3, 'Câți lei încap într-un ghiozdan umplut cu bancnote de 100 de lei?', 1670000,
   E'- Volumul unui ghiozdan .................................. 20 litri = 20.000 cm³\n- Volumul unei bancnote (15 cm x 8 cm x 0,01 cm) ........ ÷ 1,2 cm³ ≈ 16.700 de bancnote\n- Valoarea unei bancnote ................................. x 100 lei\n- 16.700 bancnote x 100 lei .............................. = 1.670.000 de lei', 'LEI'),

  -- 14 decembrie
  ('2026-12-14', 1, 'Câte ore îți ia să citești toate operele obligatorii la Bacalaureatul de română?', 73,
   E'- Romane de citit (5 romane x 350 de pagini) ........... 1.750 de pagini\n- Basm, nuvele, teatru și poezii ......................... + 450 = 2.200 de pagini\n- Timp pentru o pagină ................................... x 2 minute = 4.400 de minute\n- 4.400 minute ÷ 60 ...................................... ≈ 73 de ore', 'ORE'),
  ('2026-12-14', 2, 'Câte selfie-uri se fac într-o zi la Castelul Bran?', 15000,
   E'- Vizitatori la Castelul Bran într-un an ............... 900.000\n- Zile într-un an ........................................ ÷ 365 ≈ 2.500 de vizitatori pe zi\n- Selfie-uri făcute de un vizitator ...................... x 6\n- 2.500 vizitatori x 6 selfie-uri ........................ = 15.000 de selfie-uri', 'SELFIE-URI'),
  ('2026-12-14', 3, 'Câte colete livrează FAN Courier într-o singură zi?', 420000,
   E'- Curieri FAN Courier pe teren ........................... 6.000\n- Colete livrate de un curier într-o zi .................. x 70\n- 6.000 curieri x 70 colete .............................. = 420.000 de colete', 'COLETE'),

  -- 15 decembrie
  ('2026-12-15', 1, 'Câte locuri are sala mare a Ateneului Român?', 800,
   E'- Rânduri de scaune la parter ............................ 25\n- Scaune pe un rând ...................................... x 24 = 600 de locuri\n- Locuri la balcon și în loje ............................ + 200\n- 600 + 200 .............................................. = 800 de locuri', 'LOCURI'),
  ('2026-12-15', 2, 'Câte ore s-a antrenat Nadia Comăneci până la primul 10 din istoria gimnasticii?', 12000,
   E'- Ani de antrenament (de la 6 la 14 ani) ............... 8\n- Zile de antrenament pe an .............................. x 300\n- Ore de antrenament pe zi ............................... x 5\n- 8 ani x 300 zile x 5 ore ............................... = 12.000 de ore', 'ORE'),
  ('2026-12-15', 3, 'Câte cafele se vând într-o zi în toate benzinăriile Petrom?', 137500,
   E'- Benzinării Petrom și OMV în România .................. 550\n- Cafele vândute de o benzinărie într-o zi ............... x 250\n- 550 benzinării x 250 cafele ............................ = 137.500 de cafele', 'CAFELE'),

  -- 16 decembrie
  ('2026-12-16', 1, 'Câți turiști intră într-o zi în Salina Turda?', 2000,
   E'- Turiști în Salina Turda într-un an ................... 730.000\n- Zile într-un an ........................................ ÷ 365\n- 730.000 ÷ 365 .......................................... = 2.000 de turiști', 'TURIȘTI'),
  ('2026-12-16', 2, 'De câte ori se învârte roata unei biciclete pe toată Transalpina?', 70500,
   E'- Lungimea Transalpinei .................................. 148 km = 148.000 m\n- Circumferința unei roți de bicicletă ................... ÷ 2,1 m\n- 148.000 m ÷ 2,1 m ...................................... ≈ 70.500 de rotații', 'ROTAȚII'),
  ('2026-12-16', 3, 'Câte pagini citesc profesorii corectori la o sesiune de Bacalaureat?', 3120000,
   E'- Candidați la o sesiune de Bacalaureat ................ 130.000\n- Probe scrise ........................................... x 3 = 390.000 de lucrări\n- Pagini într-o lucrare .................................. x 4 = 1.560.000 de pagini\n- Profesori care corectează fiecare lucrare .............. x 2\n- 1.560.000 pagini x 2 ................................... = 3.120.000 de pagini', 'PAGINI')
) as v(d, p, q, a, e, u)
where not exists (
  select 1 from public.daily_questions x
  where x.publish_date = v.d::date and x.position = v.p
);

-- Verificare: ar trebui să vezi 3 întrebări pe zi, între 10 și 16 decembrie.
select publish_date, count(*) as intrebari
from public.daily_questions
where publish_date between '2026-12-10' and '2026-12-16'
group by publish_date
order by publish_date;
