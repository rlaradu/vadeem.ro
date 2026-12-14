-- vadeem.ro: întrebări pentru 17–30 decembrie 2026 (3 pe zi), în stilul celor existente.
-- Rulează în Supabase -> SQL Editor. Se poate rula de mai multe ori: o întrebare se adaugă
-- doar dacă ziua și poziția nu există deja. Fără poze (imaginile nu se mai afișează).
-- Răspunsurile sunt estimări rotunde, fără surse: citește-le o dată înainte să le rulezi.

insert into public.daily_questions (publish_date, position, question_text, correct_answer, explanation_text, unit)
select v.d::date, v.p, v.q, v.a, v.e, v.u
from (values
  -- 17 decembrie
  ('2026-12-17', 1, 'Câte zile de concediu de odihnă ai în toată cariera?', 800,
   E'- Zile de concediu pe an, minimul legal ............... 20\n- Ani de muncă până la pensie ........................... x 40\n- 20 zile x 40 ani ....................................... = 800 de zile', 'ZILE'),
  ('2026-12-17', 2, 'Câte puncte a marcat Gheorghe Mureșan în NBA?', 3020,
   E'- Meciuri jucate în NBA .................................. 307\n- Puncte pe meci, în medie ............................... x 9,8\n- 307 meciuri x 9,8 puncte ............................... ≈ 3.000 de puncte\n- Totalul oficial din carieră ............................ 3.020 de puncte', 'PUNCTE'),
  ('2026-12-17', 3, 'Câte apartamente ar putea alimenta cu curent hidrocentrala Porțile de Fier I?', 2600000,
   E'- Curent produs într-un an ............................... 5.200.000.000 kWh\n- Consumul unui apartament pe an ......................... ÷ 2.000 kWh\n- 5.200.000.000 ÷ 2.000 .................................. = 2.600.000 de apartamente', 'APARTAMENTE'),

  -- 18 decembrie
  ('2026-12-18', 1, 'Câte goluri a marcat Gheorghe Hagi pentru echipa națională?', 35,
   E'- Meciuri jucate la națională ............................ 125\n- Goluri pe meci, în medie ............................... x 0,28\n- 125 meciuri x 0,28 ..................................... = 35 de goluri', 'GOLURI'),
  ('2026-12-18', 2, 'Câte zile a domnit Ștefan cel Mare?', 17248,
   E'- Domnia (aprilie 1457 – iulie 1504) ................... 47 de ani și 81 de zile\n- 47 ani x 365 zile ...................................... = 17.155 de zile\n- Zile din anii bisecți .................................. + 12\n- Zilele din aprilie până în iulie 1504 .................. + 81\n- 17.155 + 12 + 81 ....................................... = 17.248 de zile', 'ZILE'),
  ('2026-12-18', 3, 'Câți lei se strâng în dar la o nuntă cu 200 de invitați?', 150000,
   E'- Invitați la nuntă ...................................... 200 = 100 de perechi\n- Darul unei perechi ..................................... x 1.500 lei\n- 100 perechi x 1.500 lei ................................ = 150.000 de lei', 'LEI'),

  -- 19 decembrie
  ('2026-12-19', 1, 'De câte ori face plinul într-un an un șofer de Dacia Logan?', 18,
   E'- Kilometri parcurși într-un an .......................... 15.000\n- Consum ................................................. x 6 litri la 100 km = 900 de litri\n- Litri într-un rezervor plin ............................ ÷ 50\n- 900 litri ÷ 50 litri ................................... = 18 plinuri', 'PLINURI'),
  ('2026-12-19', 2, 'Câte cuvinte are „Amintiri din copilărie”?', 33000,
   E'- Pagini, într-o ediție obișnuită ........................ 110\n- Cuvinte pe o pagină .................................... x 300\n- 110 pagini x 300 cuvinte ............................... = 33.000 de cuvinte', 'CUVINTE'),
  ('2026-12-19', 3, 'Câte buletine de vot se tipăresc pentru un tur de alegeri prezidențiale?', 19800000,
   E'- Alegători pe listele din țară .......................... 18.000.000\n- Buletine de rezervă .................................... + 10% = 1.800.000\n- 18.000.000 + 1.800.000 ................................. = 19.800.000 de buletine', 'BULETINE'),

  -- 20 decembrie
  ('2026-12-20', 1, 'Câte kilograme de carne ies dintr-un porc tăiat de Ignat?', 105,
   E'- Greutatea porcului ..................................... 150 kg\n- Cât rămâne după tăiere și curățare ..................... x 70%\n- 150 kg x 0,7 ........................................... = 105 kilograme', 'KILOGRAME'),
  ('2026-12-20', 2, 'Câte meciuri a antrenat Mircea Lucescu în toată cariera?', 2115,
   E'- Sezoane ca antrenor (din 1979 până azi) ................ 45\n- Meciuri oficiale într-un sezon (campionat, cupe) ........ x 47\n- 45 sezoane x 47 meciuri ................................ = 2.115 meciuri', 'MECIURI'),
  ('2026-12-20', 3, 'Câte locuințe sunt în România?', 9600000,
   E'- Gospodării (familii și oameni care stau singuri) ....... 7.500.000\n- Locuințe goale sau de vacanță .......................... + 2.100.000\n- 7.500.000 + 2.100.000 .................................. = 9.600.000 de locuințe', 'LOCUINȚE'),

  -- 21 decembrie
  ('2026-12-21', 1, 'Câte minute durează ziua cea mai scurtă a anului, la București?', 528,
   E'- Răsăritul, pe 21 decembrie ............................. 7:50\n- Apusul ................................................. 16:38\n- De la răsărit la apus .................................. 8 ore și 48 de minute\n- 8 x 60 + 48 ............................................ = 528 de minute', 'MINUTE'),
  ('2026-12-21', 2, 'Câți kilometri înoată David Popovici la antrenamente într-un an?', 2880,
   E'- Kilometri înotați într-o săptămână ..................... 60\n- Săptămâni de antrenament pe an ......................... x 48\n- 60 km x 48 săptămâni ................................... = 2.880 de kilometri', 'KILOMETRI'),
  ('2026-12-21', 3, 'Câte articole are Wikipedia în limba română?', 522000,
   E'- Articole noi într-o zi, în medie ....................... 60\n- Zile de la lansare (2003) până azi ..................... x 8.700\n- 60 articole x 8.700 zile ............................... = 522.000 de articole', 'ARTICOLE'),

  -- 22 decembrie
  ('2026-12-22', 1, 'Câte cuvinte are imnul național, în cele 4 strofe oficiale?', 112,
   E'- Strofe oficiale ........................................ 4\n- Versuri într-o strofă .................................. x 4 = 16 versuri\n- Cuvinte într-un vers, în medie ......................... x 7\n- 16 versuri x 7 cuvinte ................................. = 112 cuvinte', 'CUVINTE'),
  ('2026-12-22', 2, 'Câți medici sunt în România?', 59000,
   E'- Populația României ..................................... 19.000.000\n- Locuitori la un medic .................................. ÷ 320\n- 19.000.000 ÷ 320 ....................................... ≈ 59.000 de medici', 'MEDICI'),
  ('2026-12-22', 3, 'Câți spectatori a avut în cinematografe filmul „Nea Mărin miliardar”?', 13200000,
   E'- Populația României în 1979 ............................. 22.000.000\n- Cât din populație a văzut filmul la cinema ............. x 60%\n- 22.000.000 x 0,6 ....................................... = 13.200.000 de spectatori', 'SPECTATORI'),

  -- 23 decembrie
  ('2026-12-23', 1, 'Câți ani ți-ar lua să vizitezi toate mănăstirile din țară, câte una pe weekend?', 12,
   E'- Mănăstiri și schituri în România ....................... 630\n- Weekenduri într-un an .................................. ÷ 52\n- 630 ÷ 52 ............................................... ≈ 12 ani', 'ANI'),
  ('2026-12-23', 2, 'Câte pagini a scris Mihail Sadoveanu în toată viața?', 30000,
   E'- Cărți publicate ........................................ 120\n- Pagini într-o carte, în medie .......................... x 250\n- 120 cărți x 250 pagini ................................. = 30.000 de pagini', 'PAGINI'),
  ('2026-12-23', 3, 'Câte oi sunt în România?', 10000000,
   E'- Crescători de oi ....................................... 100.000\n- Oi la un crescător, în medie ........................... x 100\n- 100.000 crescători x 100 oi ............................ = 10.000.000 de oi', 'OI'),

  -- 24 decembrie
  ('2026-12-24', 1, 'Câte colinde cântă un grup de colindători în Ajunul Crăciunului?', 90,
   E'- Case colindate într-o seară ............................ 30\n- Colinde cântate la o casă .............................. x 3\n- 30 case x 3 colinde .................................... = 90 de colinde', 'COLINDE'),
  ('2026-12-24', 2, 'Câți metri de fir de lână are un pulover tricotat de bunica?', 1000,
   E'- Lână folosită pentru un pulover ........................ 500 g\n- Metri de fir într-un gram de lână ...................... x 2\n- 500 g x 2 metri ........................................ = 1.000 de metri', 'METRI'),
  ('2026-12-24', 3, 'Câte numere de înmatriculare diferite se pot face pentru un singur județ?', 1740000,
   E'- Numere de la 01 la 99 .................................. 99\n- Combinații de 3 litere (26 x 26 x 26) .................. x 17.576\n- 99 x 17.576 ............................................ ≈ 1.740.000 de numere', 'NUMERE'),

  -- 25 decembrie
  ('2026-12-25', 1, 'Câte pahare de lapte dă o vacă într-o zi?', 80,
   E'- Lapte muls de la o vacă într-o zi ...................... 20 litri\n- Lapte într-un pahar .................................... ÷ 0,25 litri\n- 20 litri ÷ 0,25 litri .................................. = 80 de pahare', 'PAHARE'),
  ('2026-12-25', 2, 'Câte nuci face un nuc bătrân într-un an?', 3300,
   E'- Nuci culese de pe un nuc bătrân ........................ 40 kg = 40.000 g\n- Greutatea unei nuci cu coajă ........................... ÷ 12 g\n- 40.000 g ÷ 12 g ........................................ ≈ 3.300 de nuci', 'NUCI'),
  ('2026-12-25', 3, 'Câți brazi de Crăciun sunt împodobiți în casele din țară?', 4500000,
   E'- Gospodării în România .................................. 7.500.000\n- Gospodării care împodobesc un brad ..................... x 60%\n- 7.500.000 x 0,6 ........................................ = 4.500.000 de brazi', 'BRAZI'),

  -- 26 decembrie
  ('2026-12-26', 1, 'Câte zile a stat Dumitru Prunariu în spațiu?', 8,
   E'- Lansarea cu Soiuz 40 ................................... 14 mai 1981\n- Întoarcerea pe Pământ .................................. 22 mai 1981\n- 22 - 14 ............................................... ≈ 8 zile', 'ZILE'),
  ('2026-12-26', 2, 'Câte ore petrece un elev la școală, din clasa pregătitoare până în a XII-a?', 12155,
   E'- Ani de școală (pregătitoare – a XII-a) ................. 13\n- Zile de școală într-un an .............................. x 170 = 2.210 zile\n- Ore de curs pe zi, în medie ............................ x 5,5\n- 2.210 zile x 5,5 ore ................................... ≈ 12.155 de ore', 'ORE'),
  ('2026-12-26', 3, 'Câte bilete se vând la o ediție TIFF?', 125000,
   E'- Filme proiectate la o ediție ........................... 200\n- Proiecții pentru fiecare film .......................... x 2,5 = 500 de proiecții\n- Spectatori la o proiecție, în medie .................... x 250\n- 500 proiecții x 250 spectatori ......................... = 125.000 de bilete', 'BILETE'),

  -- 27 decembrie
  ('2026-12-27', 1, 'Câte ore de film a regizat Sergiu Nicolaescu?', 88,
   E'- Filme regizate ......................................... 50\n- Durata unui film ....................................... x 105 minute = 5.250 de minute\n- 5.250 minute ÷ 60 ...................................... ≈ 88 de ore', 'ORE'),
  ('2026-12-27', 2, 'Câți studenți sunt în București?', 178000,
   E'- Studenți în toată România .............................. 540.000\n- Cât din ei studiază în București ....................... x 33%\n- 540.000 x 0,33 ......................................... ≈ 178.000 de studenți', 'STUDENȚI'),
  ('2026-12-27', 3, 'Câte ambalaje se returnează într-o zi la aparatele RetuRO?', 15000000,
   E'- Gospodării în România .................................. 7.500.000\n- Ambalaje returnate de o gospodărie într-o zi ........... x 2\n- 7.500.000 x 2 .......................................... = 15.000.000 de ambalaje', 'AMBALAJE'),

  -- 28 decembrie
  ('2026-12-28', 1, 'Câți cozonaci coace o bunică în toată viața?', 400,
   E'- Ani în care coace cozonaci ............................. 50\n- Sărbători pe an (Crăciun și Paște) ..................... x 2\n- Cozonaci la o sărbătoare ............................... x 4\n- 50 ani x 2 x 4 ......................................... = 400 de cozonaci', 'COZONACI'),
  ('2026-12-28', 2, 'Câte biserici sunt în România?', 22000,
   E'- Comune (2.860) x 6 biserici ............................ 17.160\n- Orașe și municipii (320) x 15 biserici ................. + 4.800\n- 17.160 + 4.800 ......................................... ≈ 22.000 de biserici', 'BISERICI'),
  ('2026-12-28', 3, 'Câți copaci sunt în pădurile României?', 3450000000,
   E'- Suprafața pădurilor .................................... 6.900.000 de hectare\n- Copaci pe un hectar, în medie .......................... x 500\n- 6.900.000 ha x 500 copaci .............................. = 3.450.000.000 de copaci', 'COPACI'),

  -- 29 decembrie
  ('2026-12-29', 1, 'Câte ore ți-ar lua să înoți de la Constanța la Mangalia?', 15,
   E'- Distanța pe mare, Constanța – Mangalia ................. 45 km\n- Viteza unui înotător bun ............................... ÷ 3 km/oră\n- 45 km ÷ 3 km/oră ....................................... = 15 ore', 'ORE'),
  ('2026-12-29', 2, 'Câte sate are România?', 12900,
   E'- Comune în România ...................................... 2.860\n- Sate într-o comună, în medie ........................... x 4,5\n- 2.860 x 4,5 ............................................ ≈ 12.900 de sate', 'SATE'),
  ('2026-12-29', 3, 'Câte pensii plătește statul în fiecare lună?', 4940000,
   E'- Populația României ..................................... 19.000.000\n- Cât din populație primește pensie ...................... x 26%\n- 19.000.000 x 0,26 ...................................... = 4.940.000 de pensii', 'PENSII'),

  -- 30 decembrie
  ('2026-12-30', 1, 'Câte kilograme de gunoi aruncă un om într-un an?', 274,
   E'- Gunoi aruncat de un om într-o zi ....................... 0,75 kg\n- Zile într-un an ........................................ x 365\n- 0,75 kg x 365 .......................................... ≈ 274 de kilograme', 'KILOGRAME'),
  ('2026-12-30', 2, 'Pe 1 ianuarie se împlinesc 20 de ani de când România e în Uniunea Europeană. Câte zile vor fi trecut atunci?', 7305,
   E'- Ani de la 1 ianuarie 2007 la 1 ianuarie 2027 ........... 20\n- 20 ani x 365 zile ...................................... = 7.300 de zile\n- Ani bisecți (2008, 2012, 2016, 2020, 2024) ............. + 5 zile\n- 7.300 + 5 .............................................. = 7.305 zile', 'ZILE'),
  ('2026-12-30', 3, 'Câte sticle de șampanie se deschid în România la miezul nopții de Revelion?', 3000000,
   E'- Gospodării în România .................................. 7.500.000\n- Gospodării care deschid o sticlă la miezul nopții ...... x 40%\n- 7.500.000 x 0,4 ........................................ = 3.000.000 de sticle', 'STICLE')
) as v(d, p, q, a, e, u)
where not exists (
  select 1 from public.daily_questions x
  where x.publish_date = v.d::date and x.position = v.p
);

-- Verificare: ar trebui să vezi 3 întrebări pe zi, între 17 și 30 decembrie.
select publish_date, count(*) as intrebari
from public.daily_questions
where publish_date between '2026-12-17' and '2026-12-30'
group by publish_date
order by publish_date;
