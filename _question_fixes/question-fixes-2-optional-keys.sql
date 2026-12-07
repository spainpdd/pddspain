-- НЕОБЯЗАТЕЛЬНО: смена ключа ответа у вопросов со средней уверенностью (см. QUESTION_FIXES_REPORT_2.md — решай сам).
-- Файл независим от question-fixes-2.sql; можно применить целиком или не применять.
-- БЕЗОПАСНОСТЬ: каждое обновление выполняется ТОЛЬКО если в базе всё ещё стоит прежний текст/ключ (из выгрузки 2026-10-13). Повторный запуск безопасен.
-- Применить: Supabase → SQL Editor → вставить весь файл → Run. После запуска выполните проверку в конце (ожидается 0 строк).

begin;

-- ключ ответа lordokami|773: b → a
update public.questions set correct = 'a', updated_at = now() where source = 'lordokami' and source_ref = '773' and correct = 'b';

-- ключ ответа lordokami|814: a → b
update public.questions set correct = 'b', updated_at = now() where source = 'lordokami' and source_ref = '814' and correct = 'a';

-- ключ ответа lordokami|791: c → a
update public.questions set correct = 'a', updated_at = now() where source = 'lordokami' and source_ref = '791' and correct = 'c';

-- ключ ответа dgt-simulador|67b3f1235429: b → a
update public.questions set correct = 'a', updated_at = now() where source = 'dgt-simulador' and source_ref = '67b3f1235429' and correct = 'b';

-- ключ ответа lordokami|765: a → b
update public.questions set correct = 'b', updated_at = now() where source = 'lordokami' and source_ref = '765' and correct = 'a';

-- ключ ответа lordokami|1539: b → a
update public.questions set correct = 'a', updated_at = now() where source = 'lordokami' and source_ref = '1539' and correct = 'b';

-- ключ ответа lordokami|2531: a → b
update public.questions set correct = 'b', updated_at = now() where source = 'lordokami' and source_ref = '2531' and correct = 'a';

-- lordokami|773 [es] explanation
update public.question_translations set explanation = $q$En las intersecciones y en sus proximidades está prohibido adelantar (art. 87.1 c RGC). Las excepciones (glorieta, adelantamiento por la derecha del art. 82.2, vía con prioridad y señal expresa, vehículos de dos ruedas) no se aprecian en este cruce.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '773')
   and explanation = $q$En esta intersección se puede adelantar si las circunstancias del tráfico lo permiten, ya que no hay una prohibición expresa.$q$;
-- lordokami|773 [en] explanation
update public.question_translations set explanation = $q$Overtaking is prohibited at intersections and in their vicinity (Art. 87.1 c RGC). The exceptions (roundabout, overtaking on the right under Art. 82.2, a priority road with an express sign, two-wheeled vehicles) are not apparent at this crossing.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '773')
   and explanation = $q$At this intersection, overtaking is allowed if traffic conditions permit it, since there is no express prohibition.$q$;
-- lordokami|773 [ru] explanation
update public.question_translations set explanation = $q$На перекрёстках и вблизи них обгон запрещён (ст. 87.1 c RGC). Исключения (круговое движение, обгон справа по ст. 82.2, дорога с приоритетом и соответствующим знаком, двухколёсные ТС) на этом перекрёстке не просматриваются.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '773')
   and explanation = $q$На этом перекрёстке обгон возможен, если это позволяют обстоятельства движения, поскольку явного запрета нет.$q$;
-- lordokami|773 [hy] explanation
update public.question_translations set explanation = $q$Խաչմերուկներում և դրանց մոտակայքում առաջ անցնելն արգելվում է (RGC, 87.1 c հոդված). Բացառությունները (շրջանաձև խաչմերուկ, առաջանցում աջից՝ 82.2 հոդվածով, առաջնահերթ ճանապարհ՝ հատուկ նշանով, երկանիվ տրանսպորտային միջոցներ) այս խաչմերուկում չեն երևում:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '773')
   and explanation = $q$Այս խաչմերուկում կարելի է առաջ անցնել, եթե երթևեկության հանգամանքները թույլ են տալիս, քանի որ հստակ արգելք չկա:$q$;
-- lordokami|814 [es] explanation
update public.question_translations set explanation = $q$Al adelantar a vehículos de tracción animal hay que guardar una separación lateral de al menos 1,5 metros en todos los casos, tanto dentro como fuera de poblado (art. 85.4 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '814')
   and explanation = $q$Al adelantar a vehículos de tracción animal, la separación lateral no debe ser inferior a 1,5 metros cuando el adelantamiento se realice fuera de poblado.$q$;
-- lordokami|814 [en] explanation
update public.question_translations set explanation = $q$When overtaking animal-drawn vehicles, a lateral clearance of at least 1.5 metres must be kept in all cases, both inside and outside built-up areas (Art. 85.4 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '814')
   and explanation = $q$When overtaking animal-drawn vehicles, the lateral separation must not be less than 1.5 metres when the overtaking manoeuvre is carried out outside a built-up area.$q$;
-- lordokami|814 [ru] explanation
update public.question_translations set explanation = $q$При обгоне гужевого транспорта необходимо соблюдать боковой интервал не менее 1,5 метра во всех случаях, как в населённом пункте, так и за его пределами (ст. 85.4 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '814')
   and explanation = $q$При обгоне гужевого транспорта боковой интервал не должен быть менее 1,5 метра, если обгон выполняется за пределами населённого пункта.$q$;
-- lordokami|814 [hy] explanation
update public.question_translations set explanation = $q$Կենդանական քարշ ունեցող տրանսպորտային միջոցներին առաջ անցնելիս պետք է պահպանել առնվազն 1,5 մետր կողային հեռավորություն բոլոր դեպքերում՝ ինչպես բնակավայրում, այնպես էլ դրանից դուրս (RGC, 85.4 հոդված).$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '814')
   and explanation = $q$Կենդանակշիռ տրանսպորտային միջոցներին առաջ անցնելիս կողային հեռավորությունը չպետք է լինի 1,5 մետրից պակաս, երբ առաջ անցումը կատարվում է բնակավայրից դուրս:$q$;
-- lordokami|791 [es] explanation
update public.question_translations set explanation = $q$Según el art. 20 RGC, la tasa máxima es de 0,3 g/l durante los dos años siguientes a la obtención del permiso; la antigüedad del A2 no se computa para vehículos que exigen el permiso B, por lo que el plazo de dos años empieza al obtener el B.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '791')
   and explanation = $q$Un conductor novel, aunque obtenga un nuevo permiso, mantiene la tasa máxima de alcohol de 0,3 gramos por litro en sangre durante el primer año.$q$;
-- lordokami|791 [en] explanation
update public.question_translations set explanation = $q$Under Art. 20 RGC the maximum is 0.3 g/l during the two years after obtaining the licence; the seniority of the A2 is not counted for vehicles that require a B licence, so the two-year period starts when the B licence is obtained.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '791')
   and explanation = $q$A novice driver, even if they obtain a new licence, keeps the maximum alcohol level of 0.3 grams per litre of blood during the first year.$q$;
-- lordokami|791 [ru] explanation
update public.question_translations set explanation = $q$Согласно ст. 20 RGC максимум составляет 0,3 г/л в течение двух лет после получения прав; стаж категории A2 не учитывается для транспортных средств, требующих категорию B, поэтому двухлетний срок отсчитывается с момента получения B.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '791')
   and explanation = $q$Начинающий водитель, даже получив новые права, сохраняет максимально допустимый уровень алкоголя 0,3 грамма на литр крови в течение первого года.$q$;
-- lordokami|791 [hy] explanation
update public.question_translations set explanation = $q$RGC-ի 20-րդ հոդվածի համաձայն՝ առավելագույն թույլատրելի մակարդակը 0,3 գ/լ է վարորդական իրավունք ստանալուց հետո երկու տարվա ընթացքում. A2 կարգի ստաժը չի հաշվվում այն տրանսպորտային միջոցների համար, որոնց համար պահանջվում է B կարգ, ուստի երկու տարվա ժամկետը սկսվում է B կարգը ստանալու պահից։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '791')
   and explanation = $q$Սկսնակ վարորդը, նույնիսկ եթե ստանում է նոր իրավունք, առաջին տարվա ընթացքում պահպանում է ալկոհոլի 0,3 գրամ մեկ լիտր արյան մեջ առավելագույն մակարդակը:$q$;
-- dgt-simulador|67b3f1235429 [es] explanation
update public.question_translations set explanation = $q$No. El art. 87.1 b) RGC (y el art. 37 LSV) prohíbe adelantar en los pasos para peatones señalizados y en sus proximidades, sin excepciones; reducir la velocidad no levanta la prohibición.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'dgt-simulador' and source_ref = '67b3f1235429')
   and explanation = $q$Sí, se puede adelantar en los pasos para peatones y sus proximidades, pero a velocidad reducida, para poder detener el vehículo en caso de peligro de atropello.$q$;
-- dgt-simulador|67b3f1235429 [en] explanation
update public.question_translations set explanation = $q$No. Art. 87.1 b) RGC (and Art. 37 LSV) prohibits overtaking at marked pedestrian crossings and in their vicinity, with no exceptions; reducing speed does not lift the ban.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'dgt-simulador' and source_ref = '67b3f1235429')
   and explanation = $q$Yes, you may overtake at pedestrian crossings and in their vicinity, but at reduced speed, so you can stop the vehicle if there is a risk of hitting a pedestrian.$q$;
-- dgt-simulador|67b3f1235429 [ru] explanation
update public.question_translations set explanation = $q$Нет. Ст. 87.1 b) RGC (и ст. 37 LSV) запрещает обгон на обозначенных пешеходных переходах и вблизи них без исключений; снижение скорости запрет не снимает.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'dgt-simulador' and source_ref = '67b3f1235429')
   and explanation = $q$Да, обгон на пешеходных переходах и вблизи них разрешён, но на пониженной скорости, чтобы иметь возможность остановить транспортное средство в случае опасности наезда.$q$;
-- dgt-simulador|67b3f1235429 [hy] explanation
update public.question_translations set explanation = $q$Ոչ։ RGC-ի 87.1 b) հոդվածը (և LSV-ի 37-րդ հոդվածը) արգելում է առաջ անցնել նշված հետիոտնային անցումների վրա և դրանց մերձակայքում՝ առանց բացառությունների. արագությունը նվազեցնելը արգելքը չի վերացնում։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'dgt-simulador' and source_ref = '67b3f1235429')
   and explanation = $q$Այո, հետիոտնային անցումների և դրանց մերձակայքում կարելի է առաջ անցնել, բայց նվազեցված արագությամբ, որպեսզի հնարավոր լինի կանգնեցնել տրանսպորտային միջոցը մեքենայով զարնվելու վտանգի դեպքում:$q$;
-- lordokami|765 [es] explanation
update public.question_translations set explanation = $q$Esta señal (R-404, calzada para automóviles) reserva la calzada exclusivamente a la circulación de automóviles, por lo que no puede circular por ella cualquier vehículo.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '765')
   and explanation = $q$Según la señalización de esta vía, puede circular por ella cualquier tipo de vehículo.$q$;
-- lordokami|765 [en] explanation
update public.question_translations set explanation = $q$This sign (R-404, carriageway for cars) reserves the carriageway exclusively for cars, so not just any vehicle may use it.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '765')
   and explanation = $q$According to this road's signage, any type of vehicle may use it.$q$;
-- lordokami|765 [ru] explanation
update public.question_translations set explanation = $q$Этот знак (R-404, проезжая часть для автомобилей) закрепляет проезжую часть исключительно за автомобилями, поэтому по ней может двигаться не любое транспортное средство.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '765')
   and explanation = $q$Согласно сигнализации на этой дороге, по ней может двигаться транспортное средство любого типа.$q$;
-- lordokami|765 [hy] explanation
update public.question_translations set explanation = $q$Այս նշանը (R-404՝ ավտոմեքենաների համար նախատեսված երթևեկելի մաս) երթևեկելի մասը վերապահում է բացառապես ավտոմեքենաներին, ուստի դրանով չի կարող շարժվել ցանկացած տրանսպորտային միջոց:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '765')
   and explanation = $q$Այս ճանապարհի նշանակման համաձայն, դրանով կարող է շարժվել ցանկացած տեսակի տրանսպորտային միջոց:$q$;
-- lordokami|1539 [es] explanation
update public.question_translations set explanation = $q$Desde el 1 de octubre de 2026 (Real Decreto 518/2026), el art. 118.4 RGC obliga a los conductores de motocicletas a utilizar el chaleco reflectante de alta visibilidad, que forma parte de la dotación obligatoria, cuando salgan del vehículo y ocupen la calzada o el arcén de una vía interurbana (por ejemplo, en caso de avería). Los conductores profesionales deben llevarlo puesto en todo tipo de vías.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1539')
   and explanation = $q$Si se conduce una motocicleta, no es obligatorio llevar puesto un chaleco reflectante, aunque es recomendable.$q$;
-- lordokami|1539 [en] explanation
update public.question_translations set explanation = $q$Since 1 October 2026 (Royal Decree 518/2026), Article 118.4 RGC requires motorcycle riders to use the high-visibility reflective vest, which is part of the mandatory equipment, when they leave the vehicle and stand on the carriageway or shoulder of an interurban road (for example, after a breakdown). Professional riders must wear it on all types of roads.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1539')
   and explanation = $q$When riding a motorcycle, it is not compulsory to wear a reflective vest, although it is recommended.$q$;
-- lordokami|1539 [ru] explanation
update public.question_translations set explanation = $q$С 1 октября 2026 года (Real Decreto 518/2026) ст. 118.4 RGC обязывает водителей мотоциклов надевать светоотражающий жилет повышенной видимости, входящий в обязательную комплектацию, когда они выходят из транспортного средства и оказываются на проезжей части или обочине загородной дороги (например, при поломке). Водители-профессионалы обязаны носить его на всех типах дорог.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1539')
   and explanation = $q$При управлении мотоциклом ношение светоотражающего жилета не обязательно, хотя и рекомендуется.$q$;
-- lordokami|1539 [hy] explanation
update public.question_translations set explanation = $q$2026 թվականի հոկտեմբերի 1-ից (Real Decreto 518/2026) RGC-ի 118.4 հոդվածը մոտոցիկլետի վարորդներին պարտավորեցնում է կրել բարձր տեսանելիության լուսանդրադարձնող ժիլետ, որը մտնում է պարտադիր հանդերձանքի մեջ, երբ նրանք դուրս են գալիս տրանսպորտային միջոցից և հայտնվում միջքաղաքային ճանապարհի երթևեկելի մասում կամ եզրագոտում (օրինակ՝ վթարի դեպքում)։ Մասնագիտական վարորդները պարտավոր են այն կրել բոլոր տեսակի ճանապարհներին։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1539')
   and explanation = $q$Եթե մոտոցիկլ եք վարում, պարտադիր չէ կրել անդրադարձնող ժիլետ, թեև դա խորհուրդ է տրվում:$q$;
-- lordokami|2531 [es] explanation
update public.question_translations set explanation = $q$Una autocaravana con MMA de 3.700 kg (superior a 3.500 kg) no se equipara a un turismo: en autopista o autovía, como la de la imagen, su límite es de 90 km/h (art. 48.1 a) RGC); solo en carretera convencional baja a 80 km/h.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2531')
   and explanation = $q$Una autocaravana con una MMA de 3.700 kg (superior a 3.500 kg) deja de equipararse a un turismo y queda sujeta a los límites de velocidad más restrictivos de los vehículos de mayor masa.$q$;
-- lordokami|2531 [en] explanation
update public.question_translations set explanation = $q$A motorhome with a MAM of 3,700 kg (above 3,500 kg) is not treated like a car: on a motorway or dual carriageway such as the one in the image, its limit is 90 km/h (Art. 48.1 a) RGC); only on a conventional road does it drop to 80 km/h.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2531')
   and explanation = $q$A motorhome with a MAM of 3,700 kg (above 3,500 kg) is no longer treated the same as a car and becomes subject to the more restrictive speed limits of heavier vehicles.$q$;
-- lordokami|2531 [ru] explanation
update public.question_translations set explanation = $q$Автодом с максимально допустимой массой 3700 кг (более 3500 кг) не приравнивается к легковому автомобилю: на автомагистрали или скоростной дороге (autovía), как на изображении, его предел — 90 км/ч (ст. 48.1 a) RGC); только на обычной дороге он снижается до 80 км/ч.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2531')
   and explanation = $q$Автодом с максимально допустимой массой 3700 кг (более 3500 кг) больше не приравнивается к легковому автомобилю и подпадает под более строгие ограничения скорости для транспортных средств большей массы.$q$;
-- lordokami|2531 [hy] explanation
update public.question_translations set explanation = $q$3700 կգ ԱԹԶ ունեցող ավտոտնակառքը (3500 կգ-ից ավելի) չի հավասարեցվում մարդատար ավտոմեքենային. նկարում երևացող ավտոմայրուղում կամ արագընթաց ճանապարհում նրա սահմանաչափը 90 կմ/ժ է (RGC, 48.1 a) հոդված), իսկ միայն սովորական ճանապարհին է այն իջնում 80 կմ/ժ-ի։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2531')
   and explanation = $q$3700 կգ ԱԹԶ ունեցող ավտոտնակառքը (3500 կգ-ից ավելի) այլևս չի հավասարեցվում մարդատար ավտոմեքենային և ենթակա է ավելի մեծ զանգված ունեցող տրանսպորտային միջոցների ավելի խիստ արագության սահմանափակումներին:$q$;

commit;

-- ПРОВЕРКА: должен вернуться 0 строк. Если строки есть — это поля, которые не обновились (в базе уже другой текст).
with expected(src, ref, lang, col, val) as (values
  ($q$lordokami$q$, $q$773$q$, $q$es$q$, $q$explanation$q$, $q$En las intersecciones y en sus proximidades está prohibido adelantar (art. 87.1 c RGC). Las excepciones (glorieta, adelantamiento por la derecha del art. 82.2, vía con prioridad y señal expresa, vehículos de dos ruedas) no se aprecian en este cruce.$q$),
  ($q$lordokami$q$, $q$773$q$, $q$en$q$, $q$explanation$q$, $q$Overtaking is prohibited at intersections and in their vicinity (Art. 87.1 c RGC). The exceptions (roundabout, overtaking on the right under Art. 82.2, a priority road with an express sign, two-wheeled vehicles) are not apparent at this crossing.$q$),
  ($q$lordokami$q$, $q$773$q$, $q$ru$q$, $q$explanation$q$, $q$На перекрёстках и вблизи них обгон запрещён (ст. 87.1 c RGC). Исключения (круговое движение, обгон справа по ст. 82.2, дорога с приоритетом и соответствующим знаком, двухколёсные ТС) на этом перекрёстке не просматриваются.$q$),
  ($q$lordokami$q$, $q$773$q$, $q$hy$q$, $q$explanation$q$, $q$Խաչմերուկներում և դրանց մոտակայքում առաջ անցնելն արգելվում է (RGC, 87.1 c հոդված). Բացառությունները (շրջանաձև խաչմերուկ, առաջանցում աջից՝ 82.2 հոդվածով, առաջնահերթ ճանապարհ՝ հատուկ նշանով, երկանիվ տրանսպորտային միջոցներ) այս խաչմերուկում չեն երևում:$q$),
  ($q$lordokami$q$, $q$814$q$, $q$es$q$, $q$explanation$q$, $q$Al adelantar a vehículos de tracción animal hay que guardar una separación lateral de al menos 1,5 metros en todos los casos, tanto dentro como fuera de poblado (art. 85.4 RGC).$q$),
  ($q$lordokami$q$, $q$814$q$, $q$en$q$, $q$explanation$q$, $q$When overtaking animal-drawn vehicles, a lateral clearance of at least 1.5 metres must be kept in all cases, both inside and outside built-up areas (Art. 85.4 RGC).$q$),
  ($q$lordokami$q$, $q$814$q$, $q$ru$q$, $q$explanation$q$, $q$При обгоне гужевого транспорта необходимо соблюдать боковой интервал не менее 1,5 метра во всех случаях, как в населённом пункте, так и за его пределами (ст. 85.4 RGC).$q$),
  ($q$lordokami$q$, $q$814$q$, $q$hy$q$, $q$explanation$q$, $q$Կենդանական քարշ ունեցող տրանսպորտային միջոցներին առաջ անցնելիս պետք է պահպանել առնվազն 1,5 մետր կողային հեռավորություն բոլոր դեպքերում՝ ինչպես բնակավայրում, այնպես էլ դրանից դուրս (RGC, 85.4 հոդված).$q$),
  ($q$lordokami$q$, $q$791$q$, $q$es$q$, $q$explanation$q$, $q$Según el art. 20 RGC, la tasa máxima es de 0,3 g/l durante los dos años siguientes a la obtención del permiso; la antigüedad del A2 no se computa para vehículos que exigen el permiso B, por lo que el plazo de dos años empieza al obtener el B.$q$),
  ($q$lordokami$q$, $q$791$q$, $q$en$q$, $q$explanation$q$, $q$Under Art. 20 RGC the maximum is 0.3 g/l during the two years after obtaining the licence; the seniority of the A2 is not counted for vehicles that require a B licence, so the two-year period starts when the B licence is obtained.$q$),
  ($q$lordokami$q$, $q$791$q$, $q$ru$q$, $q$explanation$q$, $q$Согласно ст. 20 RGC максимум составляет 0,3 г/л в течение двух лет после получения прав; стаж категории A2 не учитывается для транспортных средств, требующих категорию B, поэтому двухлетний срок отсчитывается с момента получения B.$q$),
  ($q$lordokami$q$, $q$791$q$, $q$hy$q$, $q$explanation$q$, $q$RGC-ի 20-րդ հոդվածի համաձայն՝ առավելագույն թույլատրելի մակարդակը 0,3 գ/լ է վարորդական իրավունք ստանալուց հետո երկու տարվա ընթացքում. A2 կարգի ստաժը չի հաշվվում այն տրանսպորտային միջոցների համար, որոնց համար պահանջվում է B կարգ, ուստի երկու տարվա ժամկետը սկսվում է B կարգը ստանալու պահից։$q$),
  ($q$dgt-simulador$q$, $q$67b3f1235429$q$, $q$es$q$, $q$explanation$q$, $q$No. El art. 87.1 b) RGC (y el art. 37 LSV) prohíbe adelantar en los pasos para peatones señalizados y en sus proximidades, sin excepciones; reducir la velocidad no levanta la prohibición.$q$),
  ($q$dgt-simulador$q$, $q$67b3f1235429$q$, $q$en$q$, $q$explanation$q$, $q$No. Art. 87.1 b) RGC (and Art. 37 LSV) prohibits overtaking at marked pedestrian crossings and in their vicinity, with no exceptions; reducing speed does not lift the ban.$q$),
  ($q$dgt-simulador$q$, $q$67b3f1235429$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Ст. 87.1 b) RGC (и ст. 37 LSV) запрещает обгон на обозначенных пешеходных переходах и вблизи них без исключений; снижение скорости запрет не снимает.$q$),
  ($q$dgt-simulador$q$, $q$67b3f1235429$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ RGC-ի 87.1 b) հոդվածը (և LSV-ի 37-րդ հոդվածը) արգելում է առաջ անցնել նշված հետիոտնային անցումների վրա և դրանց մերձակայքում՝ առանց բացառությունների. արագությունը նվազեցնելը արգելքը չի վերացնում։$q$),
  ($q$lordokami$q$, $q$765$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal (R-404, calzada para automóviles) reserva la calzada exclusivamente a la circulación de automóviles, por lo que no puede circular por ella cualquier vehículo.$q$),
  ($q$lordokami$q$, $q$765$q$, $q$en$q$, $q$explanation$q$, $q$This sign (R-404, carriageway for cars) reserves the carriageway exclusively for cars, so not just any vehicle may use it.$q$),
  ($q$lordokami$q$, $q$765$q$, $q$ru$q$, $q$explanation$q$, $q$Этот знак (R-404, проезжая часть для автомобилей) закрепляет проезжую часть исключительно за автомобилями, поэтому по ней может двигаться не любое транспортное средство.$q$),
  ($q$lordokami$q$, $q$765$q$, $q$hy$q$, $q$explanation$q$, $q$Այս նշանը (R-404՝ ավտոմեքենաների համար նախատեսված երթևեկելի մաս) երթևեկելի մասը վերապահում է բացառապես ավտոմեքենաներին, ուստի դրանով չի կարող շարժվել ցանկացած տրանսպորտային միջոց:$q$),
  ($q$lordokami$q$, $q$1539$q$, $q$es$q$, $q$explanation$q$, $q$Desde el 1 de octubre de 2026 (Real Decreto 518/2026), el art. 118.4 RGC obliga a los conductores de motocicletas a utilizar el chaleco reflectante de alta visibilidad, que forma parte de la dotación obligatoria, cuando salgan del vehículo y ocupen la calzada o el arcén de una vía interurbana (por ejemplo, en caso de avería). Los conductores profesionales deben llevarlo puesto en todo tipo de vías.$q$),
  ($q$lordokami$q$, $q$1539$q$, $q$en$q$, $q$explanation$q$, $q$Since 1 October 2026 (Royal Decree 518/2026), Article 118.4 RGC requires motorcycle riders to use the high-visibility reflective vest, which is part of the mandatory equipment, when they leave the vehicle and stand on the carriageway or shoulder of an interurban road (for example, after a breakdown). Professional riders must wear it on all types of roads.$q$),
  ($q$lordokami$q$, $q$1539$q$, $q$ru$q$, $q$explanation$q$, $q$С 1 октября 2026 года (Real Decreto 518/2026) ст. 118.4 RGC обязывает водителей мотоциклов надевать светоотражающий жилет повышенной видимости, входящий в обязательную комплектацию, когда они выходят из транспортного средства и оказываются на проезжей части или обочине загородной дороги (например, при поломке). Водители-профессионалы обязаны носить его на всех типах дорог.$q$),
  ($q$lordokami$q$, $q$1539$q$, $q$hy$q$, $q$explanation$q$, $q$2026 թվականի հոկտեմբերի 1-ից (Real Decreto 518/2026) RGC-ի 118.4 հոդվածը մոտոցիկլետի վարորդներին պարտավորեցնում է կրել բարձր տեսանելիության լուսանդրադարձնող ժիլետ, որը մտնում է պարտադիր հանդերձանքի մեջ, երբ նրանք դուրս են գալիս տրանսպորտային միջոցից և հայտնվում միջքաղաքային ճանապարհի երթևեկելի մասում կամ եզրագոտում (օրինակ՝ վթարի դեպքում)։ Մասնագիտական վարորդները պարտավոր են այն կրել բոլոր տեսակի ճանապարհներին։$q$),
  ($q$lordokami$q$, $q$2531$q$, $q$es$q$, $q$explanation$q$, $q$Una autocaravana con MMA de 3.700 kg (superior a 3.500 kg) no se equipara a un turismo: en autopista o autovía, como la de la imagen, su límite es de 90 km/h (art. 48.1 a) RGC); solo en carretera convencional baja a 80 km/h.$q$),
  ($q$lordokami$q$, $q$2531$q$, $q$en$q$, $q$explanation$q$, $q$A motorhome with a MAM of 3,700 kg (above 3,500 kg) is not treated like a car: on a motorway or dual carriageway such as the one in the image, its limit is 90 km/h (Art. 48.1 a) RGC); only on a conventional road does it drop to 80 km/h.$q$),
  ($q$lordokami$q$, $q$2531$q$, $q$ru$q$, $q$explanation$q$, $q$Автодом с максимально допустимой массой 3700 кг (более 3500 кг) не приравнивается к легковому автомобилю: на автомагистрали или скоростной дороге (autovía), как на изображении, его предел — 90 км/ч (ст. 48.1 a) RGC); только на обычной дороге он снижается до 80 км/ч.$q$),
  ($q$lordokami$q$, $q$2531$q$, $q$hy$q$, $q$explanation$q$, $q$3700 կգ ԱԹԶ ունեցող ավտոտնակառքը (3500 կգ-ից ավելի) չի հավասարեցվում մարդատար ավտոմեքենային. նկարում երևացող ավտոմայրուղում կամ արագընթաց ճանապարհում նրա սահմանաչափը 90 կմ/ժ է (RGC, 48.1 a) հոդված), իսկ միայն սովորական ճանապարհին է այն իջնում 80 կմ/ժ-ի։$q$)
), got as (
  select e.src, e.ref, e.lang, e.col, e.val,
         case e.col when 'text' then t.text when 'option_a' then t.option_a when 'option_b' then t.option_b
                    when 'option_c' then t.option_c when 'explanation' then t.explanation end as cur
    from expected e
    join public.questions q on q.source = e.src and q.source_ref = e.ref
    join public.question_translations t on t.question_id = q.id and t.lang = e.lang
)
select src || '|' || ref as question, lang, col as field, 'не обновлено' as problem from got where cur is distinct from val
union all
select q.source || '|' || q.source_ref, '-', 'correct', 'ключ не обновлён'
  from (values ($q$lordokami$q$, $q$773$q$, $q$a$q$),
  ($q$lordokami$q$, $q$814$q$, $q$b$q$),
  ($q$lordokami$q$, $q$791$q$, $q$a$q$),
  ($q$dgt-simulador$q$, $q$67b3f1235429$q$, $q$a$q$),
  ($q$lordokami$q$, $q$765$q$, $q$b$q$),
  ($q$lordokami$q$, $q$1539$q$, $q$a$q$),
  ($q$lordokami$q$, $q$2531$q$, $q$b$q$)) k(src, ref, correct)
  join public.questions q on q.source = k.src and q.source_ref = k.ref where q.correct <> k.correct;
