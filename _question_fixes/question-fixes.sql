-- Исправления вопросов после сверки с действующими правилами (RGC/LSV, RD 518/2026) и картинками.
-- Изменения: пояснения, опечатки, устаревшие нормы; ключ ответа меняется у 3 вопросов: lordokami|59, 1267, 1693.
-- БЕЗОПАСНОСТЬ: каждое обновление выполняется ТОЛЬКО если в базе всё ещё стоит прежний текст (из выгрузки 2026-10-13).
-- Если вы правили вопрос в админке после этой даты, обновление пропустится — это покажет проверка в конце файла.
-- Применить: Supabase → SQL Editor → вставить весь файл → Run. Повторный запуск безопасен.

begin;

-- ключ ответа lordokami|1267: a → b
update public.questions set correct = 'b', updated_at = now() where source = 'lordokami' and source_ref = '1267' and correct = 'a';

-- ключ ответа lordokami|1693: a → b
update public.questions set correct = 'b', updated_at = now() where source = 'lordokami' and source_ref = '1693' and correct = 'a';

-- ключ ответа lordokami|59: b → c
update public.questions set correct = 'c', updated_at = now() where source = 'lordokami' and source_ref = '59' and correct = 'b';

-- lordokami|1091 [es]
update public.question_translations set text = $q$La tasa máxima de alcohol para los conductores de autobús es de...$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1091')
   and text = $q$La tasa máxima de alcohol para un conductores de autobús es de...$q$;
-- lordokami|1101 [es]
update public.question_translations set explanation = $q$Sí. Con un permiso B de más de 3 años de antigüedad se pueden conducir, solo en territorio nacional, las motocicletas que autoriza el permiso A1 (hasta 125 cm³, 11 kW y 0,1 kW/kg), incluidas las que llevan sidecar dentro de esos límites (Art. 4 RGCOND).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1101')
   and explanation = $q$Sí, el titular de un permiso de la clase B puede conducir motocicletas con sidecar cuando dicho permiso tenga una antigüedad superior a 3 años, exclusivamente en territorio nacional.$q$;
-- lordokami|1101 [en]
update public.question_translations set explanation = $q$Yes. With a category B licence held for more than 3 years you may drive, only within national territory, the motorcycles covered by the A1 licence (up to 125 cm³, 11 kW and 0.1 kW/kg), including those with a sidecar within these limits (Art. 4 RGCOND).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1101')
   and explanation = $q$Yes, the holder of a category B licence may drive motorcycles with a sidecar when that licence is more than 3 years old, exclusively within national territory.$q$;
-- lordokami|1101 [ru]
update public.question_translations set explanation = $q$Да. С удостоверением категории B стажем более 3 лет можно управлять, только на территории страны, мотоциклами, которые разрешает категория A1 (до 125 см³, 11 кВт и 0,1 кВт/кг), в том числе мотоциклами с коляской в этих пределах (ст. 4 RGCOND).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1101')
   and explanation = $q$Да, владелец удостоверения категории B может управлять мотоциклом с коляской, если стаж этого удостоверения превышает 3 года, исключительно на территории страны.$q$;
-- lordokami|1101 [hy]
update public.question_translations set explanation = $q$Այո: 3 տարուց ավելի հնություն ունեցող B կարգի իրավունքով կարելի է, միայն երկրի տարածքում, վարել այն մոտոցիկլետները, որոնք թույլատրում է A1 կարգը (մինչև 125 սմ³, 11 կՎտ և 0,1 կՎտ/կգ), այդ թվում՝ այդ սահմաններում գտնվող կողային կցասայլակով մոտոցիկլետները (RGCOND-ի 4-րդ հոդված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1101')
   and explanation = $q$Այո, B կարգի իրավունքի տերը կարող է վարել կցասայլակով մոտոցիկլ, երբ այդ իրավունքն ունի 3 տարուց ավելի հնություն, բացառապես ազգային տարածքում:$q$;
-- lordokami|1143 [es]
update public.question_translations set option_c = $q$En la parte más alta posible del vehículo inmovilizado, garantizando su máxima visibilidad.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1143')
   and option_c = $q$En la parte más alta posible del vehículo inmovilizado garantizado su máxima visibilidad.$q$;
-- lordokami|1157 [es]
update public.question_translations set option_b = $q$Sí, pero debo encender la luz de emergencia.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1157')
   and option_b = $q$Sí., pero debo encender la luz de emergencia.$q$;
-- lordokami|1185 [es]
update public.question_translations set text = $q$En vías interurbanas, ¿están exentos los ciclistas de llevar casco en condiciones extremas de calor?$q$, option_a = $q$Sí.$q$, option_b = $q$Sí, y también en rampas ascendentes prolongadas.$q$, option_c = $q$No, deben llevarlo siempre.$q$, explanation = $q$No. Desde el 1 de octubre de 2026 (RD 518/2026) se han suprimido las exenciones: el casco es obligatorio para los ciclistas en vías interurbanas, y en todo tipo de vías para los menores de 16 años y para quienes circulan en bicicleta por su actividad profesional (Art. 118.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1185')
   and text = $q$Los ciclistas están exentos de llevar casco cuando circulen...$q$ and option_a = $q$por vías interurbanas.$q$ and option_b = $q$por pendientes descendentes.$q$ and option_c = $q$en condiciones extremas de calor.$q$ and explanation = $q$Los ciclistas están exentos de llevar casco cuando circulen en condiciones extremas de calor.$q$;
-- lordokami|1185 [en]
update public.question_translations set text = $q$On interurban roads, are cyclists exempt from wearing a helmet in extreme heat?$q$, option_a = $q$Yes.$q$, option_b = $q$Yes, and also on long uphill gradients.$q$, option_c = $q$No, they must always wear it.$q$, explanation = $q$No. Since 1 October 2026 (RD 518/2026) the exemptions have been abolished: a helmet is compulsory for cyclists on interurban roads, and on all roads for under-16s and for those who cycle as part of their work (Art. 118.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1185')
   and text = $q$Cyclists are exempt from wearing a helmet when riding...$q$ and option_a = $q$on interurban roads.$q$ and option_b = $q$downhill.$q$ and option_c = $q$in extreme heat.$q$ and explanation = $q$Cyclists are exempt from wearing a helmet when riding in extreme heat conditions.$q$;
-- lordokami|1185 [ru]
update public.question_translations set text = $q$Освобождаются ли велосипедисты на загородных дорогах от обязательного шлема в условиях экстремальной жары?$q$, option_a = $q$Да.$q$, option_b = $q$Да, а также на длительных подъёмах.$q$, option_c = $q$Нет, шлем обязателен всегда.$q$, explanation = $q$Нет. С 1 октября 2026 года (RD 518/2026) исключения отменены: шлем обязателен для велосипедистов на загородных дорогах, а на любых дорогах — для лиц младше 16 лет и для тех, кто ездит на велосипеде в рамках профессиональной деятельности (ст. 118.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1185')
   and text = $q$Велосипедисты освобождаются от обязательного использования шлема при движении...$q$ and option_a = $q$по загородным дорогам.$q$ and option_b = $q$по спускам.$q$ and option_c = $q$в условиях экстремальной жары.$q$ and explanation = $q$Велосипедисты освобождаются от использования шлема при движении в условиях экстремальной жары.$q$;
-- lordokami|1185 [hy]
update public.question_translations set text = $q$Միջքաղաքային ճանապարհներին հեծանվորդներն ազատվա՞ծ են սաղավարտ կրելուց չափազանց շոգ պայմաններում:$q$, option_a = $q$Այո:$q$, option_b = $q$Այո, ինչպես նաև երկար վերելքներին:$q$, option_c = $q$Ոչ, այն պետք է կրել միշտ:$q$, explanation = $q$Ոչ: 2026 թվականի հոկտեմբերի 1-ից (RD 518/2026) բացառությունները վերացվել են. սաղավարտը պարտադիր է հեծանվորդների համար միջքաղաքային ճանապարհներին, իսկ բոլոր ճանապարհներին՝ 16 տարեկանից փոքրերի և մասնագիտական գործունեության ընթացքում հեծանիվ վարողների համար (RGC-ի 118.2 հոդված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1185')
   and text = $q$Հեծանվորդներն ազատված են սաղավարտ կրելուց, երբ երթևեկում են...$q$ and option_a = $q$միջքաղաքային ճանապարհներով:$q$ and option_b = $q$վայրէջք թեքությամբ:$q$ and option_c = $q$չափազանց շոգ պայմաններում:$q$ and explanation = $q$Հեծանվորդները ազատված են սաղավարտ կրելուց, երբ շարժվում են ծայրահեղ շոգ պայմաններում:$q$;
-- lordokami|1230 [es]
update public.question_translations set explanation = $q$Sí. Con niebla densa o lluvia intensa es obligatorio el alumbrado, y el Art. 106.2 RGC permite usar la luz antiniebla delantera o la de corto o largo alcance; aun así, es aconsejable la luz de cruce, porque la de largo alcance se refleja en la niebla o la lluvia y reduce la visibilidad.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1230')
   and explanation = $q$Durante el día, con niebla densa o lluvia intensa, se puede circular con la luz de largo alcance apagada, siendo aconsejable encender la luz de cruce.$q$;
-- lordokami|1230 [en]
update public.question_translations set explanation = $q$Yes. In dense fog or heavy rain lights are compulsory, and Art. 106.2 RGC allows the front fog light or the low or high beams; even so, low beams are advisable, because high beams reflect off the fog or rain and reduce visibility.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1230')
   and explanation = $q$During the day, in dense fog or heavy rain, you may drive with full-beam headlights off, and it is advisable to turn on dipped headlights.$q$;
-- lordokami|1230 [ru]
update public.question_translations set explanation = $q$Да. При густом тумане или сильном дожде освещение обязательно, и ст. 106.2 RGC разрешает использовать передние противотуманные фары, ближний или дальний свет; тем не менее рекомендуется ближний свет, так как дальний отражается от тумана или дождя и ухудшает видимость.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1230')
   and explanation = $q$Днём, при густом тумане или сильном дожде, можно двигаться с выключенным дальним светом, при этом рекомендуется включить ближний свет.$q$;
-- lordokami|1230 [hy]
update public.question_translations set explanation = $q$Այո: Խիտ մառախուղի կամ ուժեղ անձրևի դեպքում լուսավորությունը պարտադիր է, և RGC-ի 106.2 հոդվածը թույլ է տալիս օգտագործել առջևի հակամառախուղային լույսը, կարճ կամ հեռահար լույսը: Այնուամենայնիվ, խորհուրդ է տրվում կարճ լույսը, քանի որ հեռահար լույսն անդրադառնում է մառախուղից կամ անձրևից և վատթարացնում տեսանելիությունը:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1230')
   and explanation = $q$Ցերեկը, խիտ մառախուղի կամ ուժեղ անձրևի ժամանակ, կարելի է շարժվել անջատված հեռահար լույսով, և խորհուրդ է տրվում միացնել կարճ լույսը:$q$;
-- lordokami|124 [es]
update public.question_translations set explanation = $q$Como regla general, la marca longitudinal continua no se puede atravesar ni circular sobre ella (Anexo I RGC, M-2.1 a M-2.3), tampoco para cambiar de dirección ni aunque la calzada sea de sentido único. Solo existen excepciones concretas, como rebasar un vehículo inmovilizado o adelantar a ciclistas sin peligro (Art. 88.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '124')
   and explanation = $q$La marca longitudinal continua central no puede rebasarse en ningún caso, ya que indica una prohibición absoluta de invadir el carril o sentido contrario.$q$;
-- lordokami|124 [en]
update public.question_translations set explanation = $q$As a general rule, a solid longitudinal line may not be crossed or driven on (RGC Annex I, M-2.1 to M-2.3), neither to change direction nor on a one-way road. There are only specific exceptions, such as passing an immobilised vehicle or overtaking cyclists when it is safe (Art. 88.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '124')
   and explanation = $q$The continuous longitudinal centre line may never be crossed, since it indicates an absolute prohibition on entering the opposite lane or direction.$q$;
-- lordokami|124 [ru]
update public.question_translations set explanation = $q$Как общее правило, сплошную продольную линию нельзя пересекать и ехать по ней (Приложение I RGC, M-2.1–M-2.3) — ни для поворота, ни на дороге с односторонним движением. Есть лишь конкретные исключения, например объезд неподвижного транспортного средства или обгон велосипедистов при отсутствии опасности (ст. 88.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '124')
   and explanation = $q$Центральную сплошную продольную линию нельзя пересекать ни при каких обстоятельствах, поскольку она означает абсолютный запрет выезда на полосу встречного движения.$q$;
-- lordokami|124 [hy]
update public.question_translations set explanation = $q$Որպես ընդհանուր կանոն՝ երկայնական անընդհատ գիծը չի կարելի հատել կամ դրա վրայով երթևեկել (RGC-ի I հավելված, M-2.1–M-2.3), ո՛չ ուղղությունը փոխելու համար, ո՛չ էլ միակողմանի երթևեկությամբ ճանապարհին: Կան միայն որոշակի բացառություններ, օրինակ՝ անշարժացված տրանսպորտային միջոցը շրջանցելը կամ հեծանվորդներին առանց վտանգի առաջ անցնելը (RGC-ի 88.2 հոդված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '124')
   and explanation = $q$Կենտրոնական անընդհատ երկայնական գիծը ոչ մի դեպքում չի կարելի գերազանցել, քանի որ այն ցույց է տալիս հակառակ գոտի կամ ուղղություն մտնելու բացարձակ արգելք:$q$;
-- lordokami|1267 [es]
update public.question_translations set explanation = $q$Esta señal (R-106) prohíbe la entrada a todos los vehículos destinados al transporte de mercancías; no se limita a los que transportan mercancías peligrosas.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1267')
   and explanation = $q$Esta señal prohíbe la entrada a camiones y furgones en general, sin limitarse a los que transportan mercancías peligrosas.$q$;
-- lordokami|1267 [en]
update public.question_translations set explanation = $q$This sign (R-106) prohibits entry to all vehicles intended for goods transport, not only those carrying dangerous goods.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1267')
   and explanation = $q$This sign prohibits entry to lorries and vans in general, not just to those carrying dangerous goods.$q$;
-- lordokami|1267 [ru]
update public.question_translations set explanation = $q$Этот знак (R-106) запрещает въезд всем транспортным средствам, предназначенным для перевозки грузов, а не только перевозящим опасные грузы.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1267')
   and explanation = $q$Этот знак запрещает въезд грузовикам и фургонам в целом, не ограничиваясь перевозящими опасные грузы.$q$;
-- lordokami|1267 [hy]
update public.question_translations set explanation = $q$Այս նշանը (R-106) արգելում է մուտքը ապրանքների փոխադրման համար նախատեսված բոլոր մեքենաներին, ոչ միայն վտանգավոր ապրանքներ փոխադրողներին:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1267')
   and explanation = $q$Այս նշանը արգելում է ընդհանուր առմամբ բեռնատարների և ֆուրգոնների մուտքը, առանց սահմանափակվելու վտանգավոր ապրանքներ փոխադրողներով:$q$;
-- lordokami|1291 [es]
update public.question_translations set explanation = $q$No. Aunque las glorietas son intersecciones, el Art. 87.1.c) RGC exceptúa expresamente de la prohibición de adelantar en intersecciones las plazas de circulación giratoria o glorietas.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1291')
   and explanation = $q$En las glorietas no está prohibido adelantar, ya que no se consideran intersecciones a estos efectos.$q$;
-- lordokami|1291 [en]
update public.question_translations set explanation = $q$No. Although roundabouts are intersections, Art. 87.1.c) RGC expressly exempts roundabouts from the ban on overtaking at intersections.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1291')
   and explanation = $q$Overtaking is not prohibited at roundabouts, since they are not considered intersections for this purpose.$q$;
-- lordokami|1291 [ru]
update public.question_translations set explanation = $q$Нет. Хотя кольцевые развязки являются перекрёстками, ст. 87.1.c) RGC прямо исключает их из запрета на обгон на перекрёстках.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1291')
   and explanation = $q$На кольцевых развязках обгон не запрещён, поскольку для этой цели они не считаются перекрёстками.$q$;
-- lordokami|1291 [hy]
update public.question_translations set explanation = $q$Ոչ: Թեև շրջանաձև հանգույցները խաչմերուկներ են, RGC-ի 87.1.c) հոդվածը դրանք հստակորեն բացառում է խաչմերուկներում առաջ անցնելու արգելքից:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1291')
   and explanation = $q$Շրջանաձև հանգույցներում արգելված չէ առաջ անցնել, քանի որ դրանք այս իմաստով խաչմերուկ չեն համարվում:$q$;
-- lordokami|1333 [es]
update public.question_translations set explanation = $q$En un paso estrecho, esta señal (R-5) indica al conductor que la encuentra que tienen prioridad los vehículos que vienen en sentido contrario, por lo que debe cederles el paso (Art. 61.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1333')
   and explanation = $q$En un paso estrecho, esta señal indica que tienen preferencia de paso los vehículos que circulan en sentido contrario, debiendo quien la porta ceder el paso.$q$;
-- lordokami|1333 [en]
update public.question_translations set explanation = $q$At a narrow passage, this sign (R-5) tells the driver who faces it that oncoming vehicles have priority, so they must give way to them (Art. 61.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1333')
   and explanation = $q$At a narrow passage, this sign indicates that vehicles travelling in the opposite direction have priority, so whoever carries this sign must give way.$q$;
-- lordokami|1333 [ru]
update public.question_translations set explanation = $q$На узком участке этот знак (R-5) указывает водителю, перед которым он установлен, что преимущество имеют встречные транспортные средства, поэтому он должен уступить им дорогу (ст. 61.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1333')
   and explanation = $q$На узком участке этот знак указывает, что преимущество проезда имеют транспортные средства, движущиеся во встречном направлении, а тот, кто видит этот знак, обязан уступить дорогу.$q$;
-- lordokami|1333 [hy]
update public.question_translations set explanation = $q$Նեղ անցումում այս նշանը (R-5) ցույց է տալիս իրեն հանդիպած վարորդին, որ առաջնահերթություն ունեն հակառակ ուղղությամբ եկող տրանսպորտային միջոցները, ուստի նա պետք է զիջի նրանց ճանապարհը (RGC-ի 61.2 հոդված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1333')
   and explanation = $q$Նեղ անցումում այս նշանը ցույց է տալիս, որ անցման առավելություն ունեն հակառակ ուղղությամբ շարժվող տրանսպորտային միջոցները, և այն կրողը պետք է զիջի անցումը:$q$;
-- lordokami|1347 [es]
update public.question_translations set explanation = $q$Está prohibido parar en los túneles, pasos inferiores y tramos de vías afectados por la señal «Túnel» (art. 94.1.a RGC). En curvas y cambios de rasante solo está prohibido si son de visibilidad reducida, y en las vías interurbanas no existe una prohibición general.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1347')
   and explanation = $q$Está prohibido parar en los tramos de vía afectados por la señal de túnel, dado el riesgo que supone detenerse en un espacio confinado con tráfico.$q$;
-- lordokami|1347 [en]
update public.question_translations set explanation = $q$Stopping is prohibited in tunnels, underpasses and stretches of road covered by the «Tunnel» sign (Art. 94.1.a RGC). On bends and crests it is only prohibited when visibility is reduced, and there is no general ban on interurban roads.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1347')
   and explanation = $q$Stopping is prohibited on stretches of road covered by the tunnel sign, given the risk of stopping in a confined space with traffic.$q$;
-- lordokami|1347 [ru]
update public.question_translations set explanation = $q$Остановка запрещена в туннелях, подземных проездах и на участках дорог, где действует знак «Туннель» (ст. 94.1.a RGC). На поворотах и переломах профиля она запрещена только при ограниченной видимости, а на загородных дорогах общего запрета нет.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1347')
   and explanation = $q$Запрещено останавливаться на участках дороги, обозначенных знаком туннеля, учитывая риск, который представляет остановка в замкнутом пространстве при наличии движения.$q$;
-- lordokami|1347 [hy]
update public.question_translations set explanation = $q$Արգելվում է կանգնել թունելներում, ստորգետնյա անցումներում և «Թունել» նշանով նշված ճանապարհահատվածներում (RGC, հոդված 94.1.a)։ Ոլորաններում և պրոֆիլի փոփոխության հատվածներում կանգառն արգելված է միայն սահմանափակ տեսանելիության դեպքում, իսկ միջքաղաքային ճանապարհներում ընդհանուր արգելք չկա։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1347')
   and explanation = $q$Արգելված է կանգնել թունելի նշանով նշված ճանապարհի հատվածներում, հաշվի առնելով երթևեկությամբ սահմանափակ տարածքում կանգ առնելու ռիսկը:$q$;
-- lordokami|1441 [es]
update public.question_translations set explanation = $q$Cuando un agente, desde un vehículo policial, indica al conductor que le precede que se detenga, este debe parar en el lado derecho, delante del vehículo policial, en un lugar donde no genere riesgos, y seguir las instrucciones del agente, permaneciendo por seguridad en el interior del vehículo (anexo I, 1.2 RGC). No debe inmovilizarlo de inmediato en cualquier lugar.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1441')
   and explanation = $q$Cuando un agente indica a un conductor que se detenga, este debe señalizar la inmovilización con las luces de emergencia y detener el vehículo de inmediato.$q$;
-- lordokami|1441 [en]
update public.question_translations set explanation = $q$When an officer in a police vehicle signals the driver ahead to stop, that driver must stop on the right-hand side, in front of the police vehicle, at a place where no danger is created, and follow the officer's instructions, staying inside the vehicle for safety (Annex I, 1.2 RGC). The vehicle must not be stopped immediately just anywhere.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1441')
   and explanation = $q$When an officer signals a driver to stop, the driver must signal the stop with hazard warning lights and bring the vehicle to a halt immediately.$q$;
-- lordokami|1441 [ru]
update public.question_translations set explanation = $q$Когда сотрудник из полицейского автомобиля требует от водителя впереди остановиться, тот должен остановиться у правого края, впереди полицейского автомобиля, в месте, где это не создаёт опасности, и выполнять указания сотрудника, оставаясь из соображений безопасности внутри автомобиля (прил. I, п. 1.2 RGC). Останавливаться немедленно где попало нельзя.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1441')
   and explanation = $q$Когда сотрудник указывает водителю остановиться, тот должен обозначить остановку аварийной сигнализацией и немедленно остановить транспортное средство.$q$;
-- lordokami|1441 [hy]
update public.question_translations set explanation = $q$Երբ ոստիկանական մեքենայից աշխատակիցը առջևից գնացող վարորդին ցույց է տալիս կանգնել, վերջինս պետք է կանգնի աջ կողմում՝ ոստիկանական մեքենայի առջև, այնպիսի վայրում, որտեղ վտանգ չի ստեղծում, և հետևի աշխատակցի ցուցումներին՝ անվտանգության նկատառումով մնալով մեքենայի ներսում (RGC, հավելված I, 1.2)։ Չի կարելի կանգ առնել անմիջապես ցանկացած տեղում։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1441')
   and explanation = $q$Երբ գործակալը ցույց է տալիս վարորդին, որ պետք է կանգ առնի, նա պետք է ազդանշանի կանգը վթարային լույսերով և անմիջապես կանգնեցնի տրանսպորտային միջոցը:$q$;
-- lordokami|1501 [es]
update public.question_translations set explanation = $q$La señal triangular con una barrera (P-7) advierte de la proximidad de un paso a nivel con barreras, y el poste con franjas rojas oblicuas es un cartelón de aproximación que indica que el paso se acerca. La cruz de San Andrés, en cambio, señala la situación de un paso a nivel sin barreras.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1501')
   and explanation = $q$Estas señales (aspa de San Andrés doble) anuncian la proximidad de un paso a nivel con barreras, a diferencia de la señal sencilla que indica ausencia de barreras.$q$;
-- lordokami|1501 [en]
update public.question_translations set explanation = $q$The triangular sign showing a barrier (P-7) warns of an approaching level crossing with barriers, and the post with oblique red stripes is an approach countdown marker showing that the crossing is getting closer. The St Andrew's cross, by contrast, marks the location of a level crossing without barriers.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1501')
   and explanation = $q$These signs (double St Andrew's cross) announce the approach of a level crossing with barriers, unlike the single sign, which indicates the absence of barriers.$q$;
-- lordokami|1501 [ru]
update public.question_translations set explanation = $q$Треугольный знак с изображением шлагбаума (P-7) предупреждает о приближении железнодорожного переезда со шлагбаумом, а столбик с красными наклонными полосами — сигнальный знак приближения к переезду. Андреевский крест, напротив, обозначает место переезда без шлагбаума.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1501')
   and explanation = $q$Эти знаки (двойной Андреевский крест) предупреждают о приближении железнодорожного переезда со шлагбаумами, в отличие от одинарного знака, указывающего на отсутствие шлагбаумов.$q$;
-- lordokami|1501 [hy]
update public.question_translations set explanation = $q$Արգելապատնեշի պատկերով եռանկյունաձև նշանը (P-7) զգուշացնում է արգելապատնեշով երկաթուղային գծանցման մոտենալու մասին, իսկ կարմիր թեք շերտերով սյունը մոտեցման ցուցանակ է, որը ցույց է տալիս, որ գծանցումը մոտենում է։ Սուրբ Անդրեասի խաչը, ընդհակառակը, նշում է առանց արգելապատնեշի գծանցման գտնվելու վայրը։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1501')
   and explanation = $q$Այս նշանները (կրկնակի Սուրբ Անդրեասի խաչ) ավետում են պատնեշներով երկաթուղային անցման մոտիկությունը, ի տարբերություն պարզ նշանի, որը ցույց է տալիս պատնեշների բացակայությունը:$q$;
-- lordokami|1517 [es]
update public.question_translations set explanation = $q$Sí. Los vehículos especiales, como el tractor, con M.M.A. no superior a 3.500 kg deben circular por el arcén de su derecha si es transitable y suficiente; si no lo es, por la parte imprescindible de la calzada (art. 36.1 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1517')
   and explanation = $q$Un tractor de menos de 3.500 kg de M.M.A. no circula correctamente por el arcén, ya que debe hacerlo por el carril derecho de la calzada.$q$;
-- lordokami|1517 [en]
update public.question_translations set explanation = $q$Yes. Special vehicles such as tractors with an MAM not exceeding 3,500 kg must travel on the right-hand shoulder if it is passable and wide enough; otherwise, on the essential part of the carriageway (Art. 36.1 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1517')
   and explanation = $q$A tractor with an MAM under 3,500 kg is not driving correctly on the shoulder, since it must use the right-hand lane of the carriageway.$q$;
-- lordokami|1517 [ru]
update public.question_translations set explanation = $q$Да. Специальные транспортные средства, например трактор, с ММА не более 3500 кг должны двигаться по правой обочине, если она проезжая и достаточна; если нет — по минимально необходимой части проезжей части (ст. 36.1 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1517')
   and explanation = $q$Трактор массой менее 3500 кг неправильно двигается по обочине — он должен двигаться по правой полосе проезжей части.$q$;
-- lordokami|1517 [hy]
update public.question_translations set explanation = $q$Այո։ 3500 կգ-ը չգերազանցող առավելագույն թույլատրելի զանգվածով հատուկ տրանսպորտային միջոցները, օրինակ՝ տրակտորը, պետք է երթևեկեն աջ կողմի եզրագոտիով, եթե այն անցանելի է և բավարար, իսկ հակառակ դեպքում՝ երթևեկելի մասի անհրաժեշտ նվազագույն հատվածով (RGC, հոդված 36.1)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1517')
   and explanation = $q$3500 կգ-ից պակաս թույլատրված առավելագույն զանգված ունեցող տրակտորը ճիշտ չի շարժվում գոտեմասով, քանի որ պետք է շարժվի երթևեկելի մասի աջ գոտիով:$q$;
-- lordokami|155865 [es]
update public.question_translations set text = $q$Circula con su turismo por una vía que se cruza con un carril-bici; ¿debe ceder el paso a los ciclistas?$q$, option_a = $q$No. Los ciclistas no tienen prioridad de paso frente a los vehículos de motor.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155865')
   and text = $q$Circula con su turismo por una vía que se cruza con un carril-bici;¿debe ceder el paso a los ciclistas?$q$ and option_a = $q$No.Los ciclistas no tienen prioridad de paso frente a los vehículos de motor.$q$;
-- lordokami|155871 [es]
update public.question_translations set text = $q$¿De qué advierte la señal luminosa de color amarillo auto, visible desde todas las direcciones, que lleva el tractor agrícola en su parte superior?$q$, option_c = $q$De que circula en servicio urgente.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155871')
   and text = $q$De qué advierte la señal luminosa de color amarillo auto, visible desde todas las direcciones, que lleva el tractor agrícola en su parte superior?$q$ and option_c = $q$De que circular en servicio urgente.$q$;
-- lordokami|155872 [es]
update public.question_translations set explanation = $q$Es una señal de transitabilidad en tramo o puerto de montaña: la casilla del turismo no muestra ninguna indicación (ni «cerrado» ni exigencia de cadenas), por lo que no existe restricción alguna para los turismos.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155872')
   and explanation = $q$La señal de uso obligatorio de cadenas afecta a los vehículos que, por sus características, pueden necesitarlas; en muchos casos los turismos ligeros quedan sin restricción específica cuando así lo precisa la señal complementaria, aunque lo habitual es que se exija cadenas u otro dispositivo equivalente para poder continuar.$q$;
-- lordokami|155872 [en]
update public.question_translations set explanation = $q$This is a mountain pass or road section passability sign: the passenger-car box shows no indication (neither «closed» nor a chains requirement), so there is no restriction for passenger cars.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155872')
   and explanation = $q$The mandatory-chains sign applies to vehicles that, given their characteristics, may need them; the supplementary plate specifies the details, but the usual rule is that chains or another equivalent device are required to continue.$q$;
-- lordokami|155872 [ru]
update public.question_translations set explanation = $q$Это знак проходимости участка или горного перевала: в ячейке легкового автомобиля нет никакой отметки (ни «закрыто», ни требования цепей), поэтому для легковых автомобилей ограничений нет.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155872')
   and explanation = $q$Знак об обязательном использовании цепей распространяется на транспортные средства, которым они могут понадобиться по своим характеристикам; во многих случаях лёгкие легковые автомобили не подпадают под конкретное ограничение, если это уточняет дополнительная табличка, хотя обычно для продолжения движения требуются цепи или аналогичное устройство.$q$;
-- lordokami|155872 [hy]
update public.question_translations set explanation = $q$Սա լեռնային հատվածի կամ լեռնանցքի անցանելիության նշան է։ Մարդատար ավտոմեքենայի վանդակում որևէ նշում չկա (ոչ «փակ է», ոչ շղթաների պահանջ), հետևաբար մարդատար ավտոմեքենաների համար որևէ սահմանափակում չկա։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155872')
   and explanation = $q$Շղթաների պարտադիր օգտագործման նշանը վերաբերում է այն տրանսպորտային միջոցներին, որոնց, ըստ իրենց բնութագրերի, կարող են դրանք անհրաժեշտ լինել; շատ դեպքերում թեթև մարդատար ավտոմեքենաները մնում են առանց հատուկ սահմանափակման, երբ դա հստակեցնում է լրացուցիչ նշանը, թեև սովորաբար պահանջվում են շղթաներ կամ համարժեք այլ սարք՝ շարունակելու համար:$q$;
-- lordokami|155883 [es]
update public.question_translations set explanation = $q$No. La señal R-112 prohíbe la entrada a vehículos de motor con remolque que no sea un semirremolque o un remolque de un solo eje, por lo que un turismo con un remolque de un solo eje no está afectado.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155883')
   and explanation = $q$Esta señal de limitación afecta al conjunto vehículo-remolque solo cuando concurren las condiciones que indica; si el remolque es de un solo eje y no se cumplen esas condiciones, no resulta afectado.$q$;
-- lordokami|155883 [en]
update public.question_translations set explanation = $q$No. Sign R-112 prohibits entry to motor vehicles towing a trailer other than a semi-trailer or a single-axle trailer, so a car with a single-axle trailer is not affected.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155883')
   and explanation = $q$This restriction sign only applies to a vehicle-trailer combination when the stated conditions are met; if the trailer has a single axle and those conditions are not met, it is not affected.$q$;
-- lordokami|155883 [ru]
update public.question_translations set explanation = $q$Нет. Знак R-112 запрещает въезд механическим транспортным средствам с прицепом, если это не полуприцеп и не одноосный прицеп, поэтому на легковой автомобиль с одноосным прицепом он не распространяется.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155883')
   and explanation = $q$Этот ограничивающий знак распространяется на состав «транспортное средство — прицеп» только при соблюдении указанных условий; если прицеп одноосный и эти условия не выполняются, ограничение не действует.$q$;
-- lordokami|155883 [hy]
update public.question_translations set explanation = $q$Ոչ։ R-112 նշանն արգելում է մուտքը կցասայլով շարժիչային տրանսպորտային միջոցներին, եթե կցասայլը կիսակցասայլ կամ մեկ առանցքով կցասայլ չէ, հետևաբար մեկ առանցքով կցասայլով մարդատար ավտոմեքենայի վրա այն չի տարածվում։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155883')
   and explanation = $q$Այս սահմանափակման նշանը վերաբերում է տրանսպորտային միջոց-կցասայլակ համակցությանը միայն այն դեպքում, երբ առկա են նշված պայմանները; եթե կցասայլակը մեկ առանցքով է և այդ պայմանները չկատարվում, այն չի ենթարկվում սահմանափակմանը:$q$;
-- lordokami|155893 [es]
update public.question_translations set option_a = $q$Ser eléctricos puros de batería, incluidos con autonomía extendida o eléctricos híbridos enchufables con autonomía mínima de 40 km o pila de combustible.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155893')
   and option_a = $q$Ser eléctricos puros de batería, incluidos con autonomía extendida o eléctricos híbridos enchufables con autonomía mínima de 40kh o pila de combustible.$q$;
-- lordokami|155936 [es]
update public.question_translations set option_b = $q$Eléctricos puros de batería, también los de autonomía extendida, eléctricos híbridos enchufables con autonomía mínima de 40 km, entre otros.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155936')
   and option_b = $q$Eléctricos puros de batería, también los de autonomía extendida, eléctricos híbridos enchufables con autonomía mínima de 40kh, entre otros.$q$;
-- lordokami|155976 [es]
update public.question_translations set option_a = $q$Reducir la velocidad a 60 km/h.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155976')
   and option_a = $q$Reducir la velocidad de 60 km/h.$q$;
-- lordokami|155991 [es]
update public.question_translations set option_c = $q$Mantener el interior del vehículo adecuadamente ventilado.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155991')
   and option_c = $q$Mantenga el interior del vehículo adecuadamente ventilado.$q$;
-- lordokami|155992 [es]
update public.question_translations set text = $q$En general, un conductor que sufre un trastorno depresivo…$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155992')
   and text = $q$En general, un conductor que sufre un trastorno depresivo â¦$q$;
-- lordokami|156 [es]
update public.question_translations set option_a = $q$“EBD o Aviso de frenada de emergencia” y “LDW o Aviso de cambio involuntario de carril”.$q$, option_b = $q$“ISA o Control de velocidad adaptativo” y “RCTA o Alerta de tráfico cruzado”.$q$, option_c = $q$“AEBS o Sistema de frenado de emergencia” y “Hill Holder o Sistema de salida en pendiente”.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '156')
   and option_a = $q$âEBD o Aviso de frenada de emergenciaâ y âLDW o Aviso de cambio involuntario de carrilâ.$q$ and option_b = $q$“ISA o Control de velocidad adaptativo” y “RCTA o Alerta de tráfico cruzado””.$q$ and option_c = $q$âAEBS o Sistema de frenado de emergenciaâ y âHill Holder o Sistema de salida en pendienteâ$q$;
-- lordokami|1566 [es]
update public.question_translations set explanation = $q$La señal R-5 «Prioridad en sentido contrario» prohíbe entrar en el paso estrecho mientras no se pueda atravesar sin obligar a detenerse a quienes circulan en sentido contrario, por lo que la preferencia la tiene el otro turismo. La regla del vehículo con mayor dificultad de maniobra (art. 60 RGC) solo se aplica cuando no hay señalización.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1566')
   and explanation = $q$En un paso estrecho, si no se sabe quién entró primero, tendrá preferencia el vehículo con mayor dificultad de maniobra, en este caso el otro turismo.$q$;
-- lordokami|1566 [en]
update public.question_translations set explanation = $q$Sign R-5 "Priority for oncoming traffic" forbids entering the narrow passage unless you can get through without forcing oncoming vehicles to stop, so the other car has priority. The rule giving priority to the vehicle with greater difficulty manoeuvring (Art. 60 RGC) only applies when there are no signs.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1566')
   and explanation = $q$At a narrow passage, if it is not known who entered first, priority will go to the vehicle with the greater difficulty manoeuvring, in this case the other car.$q$;
-- lordokami|1566 [ru]
update public.question_translations set explanation = $q$Знак R-5 «Преимущество встречного движения» запрещает въезжать на узкий участок, если нельзя проехать его, не вынуждая встречных остановиться, поэтому преимущество у другого легкового автомобиля. Правило о преимуществе транспортного средства, которому манёвр даётся сложнее (ст. 60 RGC), применяется только при отсутствии знаков.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1566')
   and explanation = $q$На узком участке, если неизвестно, кто въехал первым, преимущество имеет транспортное средство, которому манёвр даётся сложнее, в данном случае другой легковой автомобиль.$q$;
-- lordokami|1566 [hy]
update public.question_translations set explanation = $q$R-5 «Հանդիպակաց երթևեկության առաջնահերթություն» նշանն արգելում է մտնել նեղ անցում, եթե հնարավոր չէ այն անցնել առանց հանդիպակաց ուղղությամբ շարժվողներին կանգնեցնելու, ուստի առաջնահերթությունը մյուս մարդատար ավտոմեքենայինն է։ Մանևրելու ավելի մեծ դժվարություն ունեցող տրանսպորտային միջոցի առաջնահերթության կանոնը (RGC, հոդված 60) կիրառվում է միայն նշանների բացակայության դեպքում։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1566')
   and explanation = $q$Նեղ անցումում, եթե հայտնի չէ, թե ով է առաջինը մտել, առավելություն կունենա մանևրի ավելի մեծ դժվարություն ունեցող մեքենան, այս դեպքում՝ մյուս մարդատար մեքենան:$q$;
-- lordokami|1664 [es]
update public.question_translations set explanation = $q$Al adelantar a un ciclomotor, tanto en vía urbana como interurbana, debe ocuparse parte o la totalidad del carril contiguo y guardar una separación lateral de al menos 1,5 metros (art. 85.4 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1664')
   and explanation = $q$Al adelantar a un ciclomotor en vía urbana, debe dejarse una distancia lateral de seguridad suficiente, proporcional a la velocidad, anchura y características de la vía.$q$;
-- lordokami|1664 [en]
update public.question_translations set explanation = $q$When overtaking a moped, on both urban and interurban roads, you must occupy part or all of the adjoining lane and leave a lateral gap of at least 1.5 metres (Art. 85.4 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1664')
   and explanation = $q$When overtaking a moped on an urban road, a sufficient lateral safety distance must be left, proportional to the speed, width and characteristics of the road.$q$;
-- lordokami|1664 [ru]
update public.question_translations set explanation = $q$При обгоне мопеда как в населённом пункте, так и за его пределами нужно частично или полностью занять соседнюю полосу и соблюдать боковой интервал не менее 1,5 метра (ст. 85.4 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1664')
   and explanation = $q$При обгоне мопеда на городской дороге следует оставлять достаточный безопасный боковой интервал, пропорциональный скорости, ширине и характеристикам дороги.$q$;
-- lordokami|1664 [hy]
update public.question_translations set explanation = $q$Մոպեդին առաջանցելիս, ինչպես քաղաքային, այնպես էլ միջքաղաքային ճանապարհին, պետք է մասամբ կամ ամբողջությամբ զբաղեցնել հարակից գոտին և պահպանել առնվազն 1,5 մետր կողային հեռավորություն (RGC, հոդված 85.4)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1664')
   and explanation = $q$Քաղաքային ճանապարհում մոպեդին առաջ անցնելիս պետք է թողնել բավարար անվտանգ կողային հեռավորություն՝ համամասնական արագությանը, լայնությանը և ճանապարհի բնութագրերին:$q$;
-- lordokami|1693 [es]
update public.question_translations set option_b = $q$cuando presentan desgastes irregulares, cortes, grietas o deformaciones, o si el dibujo tiene menos de 1,6 milímetros de profundidad.$q$, explanation = $q$Los neumáticos deben cambiarse cuando presentan desgastes irregulares, cortes, grietas o deformaciones, o cuando la profundidad del dibujo es inferior a 1,6 mm; no existe un plazo fijo de años (Reglamento General de Vehículos, Anexo VII).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1693')
   and option_b = $q$sólo si presentan desgastes irregulares, cortes, grietas o deformaciones.$q$ and explanation = $q$Los neumáticos deben cambiarse cuando presentan desgastes irregulares, cortes, grietas o deformaciones, aunque no hayan cumplido una antigüedad determinada.$q$;
-- lordokami|1693 [en]
update public.question_translations set option_b = $q$when they show irregular wear, cuts, cracks or deformations, or when the tread is less than 1.6 millimetres deep.$q$, explanation = $q$Tyres must be replaced when they show irregular wear, cuts, cracks or deformations, or when the tread depth is below 1.6 mm; there is no fixed age limit in years (General Vehicle Regulations, Annex VII).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1693')
   and option_b = $q$only if they show irregular wear, cuts, cracks or deformations.$q$ and explanation = $q$Tyres must be replaced when they show irregular wear, cuts, cracks or deformations, even if they have not reached a certain age.$q$;
-- lordokami|1693 [ru]
update public.question_translations set option_b = $q$когда на них есть неравномерный износ, порезы, трещины или деформации, либо глубина протектора менее 1,6 миллиметра.$q$, explanation = $q$Шины нужно менять при неравномерном износе, порезах, трещинах или деформациях, а также когда глубина протектора меньше 1,6 мм; фиксированного срока службы в годах правила не устанавливают (Общий регламент по транспортным средствам, приложение VII).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1693')
   and option_b = $q$только если на них есть неравномерный износ, порезы, трещины или деформации.$q$ and explanation = $q$Шины следует заменять при неравномерном износе, порезах, трещинах или деформациях, даже если не истёк определённый срок службы.$q$;
-- lordokami|1693 [hy]
update public.question_translations set option_b = $q$երբ ունեն անհավասարաչափ մաշվածություն, կտրվածքներ, ճաքեր կամ դեֆորմացիաներ, կամ նախշի խորությունը 1,6 միլիմետրից պակաս է:$q$, explanation = $q$Անվադողերը պետք է փոխել անհավասարաչափ մաշվածության, կտրվածքների, ճաքերի կամ դեֆորմացիաների դեպքում, ինչպես նաև երբ նախշի խորությունը 1,6 մմ-ից պակաս է. տարիներով որոշված ֆիքսված ժամկետ նախատեսված չէ (Տրանսպորտային միջոցների ընդհանուր կանոնակարգ, VII հավելված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1693')
   and option_b = $q$միայն եթե ունեն անհավասարաչափ մաշվածություն, կտրվածքներ, ճաքեր կամ դեֆորմացիաներ:$q$ and explanation = $q$Անվադողերը պետք է փոխել, երբ դրանք ունեն անհավասարաչափ մաշվածություն, կտրվածքներ, ճաքեր կամ դեֆորմացիաներ, նույնիսկ եթե չեն լրացել որոշակի տարիքը:$q$;
-- lordokami|1702 [es]
update public.question_translations set explanation = $q$En una carretera convencional como esta, el límite genérico para turismos es de 90 km/h (art. 48 RGC). Desde 2019 no existe incremento de velocidad para adelantar (art. 51 RGC derogado), así que el límite es 90 km/h tanto si se adelanta como si no.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1702')
   and explanation = $q$Si el turismo no pretende adelantar, la velocidad máxima permitida en esta vía es la genérica, de 90 km/h, sin el incremento previsto para el adelantamiento.$q$;
-- lordokami|1702 [en]
update public.question_translations set explanation = $q$On a conventional road like this one, the generic limit for cars is 90 km/h (Art. 48 RGC). Since 2019 there has been no speed increase for overtaking (Art. 51 RGC repealed), so the limit is 90 km/h whether you overtake or not.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1702')
   and explanation = $q$If the car does not intend to overtake, the maximum speed allowed on this road is the generic 90 km/h, without the increase provided for overtaking.$q$;
-- lordokami|1702 [ru]
update public.question_translations set explanation = $q$На обычной дороге, как эта, общий лимит для легковых автомобилей — 90 км/ч (ст. 48 RGC). С 2019 года надбавки к скорости при обгоне нет (ст. 51 RGC отменена), поэтому лимит 90 км/ч и при обгоне, и без него.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1702')
   and explanation = $q$Если легковой автомобиль не намерен совершать обгон, максимально разрешённая скорость на этой дороге — общая, 90 км/ч, без увеличения, предусмотренного для обгона.$q$;
-- lordokami|1702 [hy]
update public.question_translations set explanation = $q$Այսպիսի սովորական ճանապարհին մարդատար ավտոմեքենաների համար ընդհանուր սահմանաչափը 90 կմ/ժ է (RGC, հոդված 48)։ 2019 թվականից առաջանցման համար արագության հավելում չկա (RGC-ի 51-րդ հոդվածն ուժը կորցրել է), ուստի սահմանաչափը 90 կմ/ժ է՝ անկախ առաջանցումից։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1702')
   and explanation = $q$Եթե մարդատար մեքենան մտադիր չէ առաջ անցնել, այս ճանապարհում թույլատրված առավելագույն արագությունը ընդհանուրն է՝ 90 կմ/ժ, առանց առաջ անցման համար նախատեսված ավելացման:$q$;
-- lordokami|1758 [es]
update public.question_translations set explanation = $q$Esta señal prohíbe estacionar durante la segunda quincena del mes (días 16 a 31). Por tanto, se puede estacionar en la primera quincena, desde las 9 h del día 1 hasta las 9 h del día 16.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1758')
   and explanation = $q$Cuando una señal de estacionamiento limita el periodo con dos fechas o franjas horarias, la prohibición rige entre esos momentos indicados (del día 1 a las 9 h hasta el día 16 a las 9 h), no de forma permanente.$q$;
-- lordokami|1758 [en]
update public.question_translations set explanation = $q$This sign prohibits parking during the second half of the month (days 16 to 31). You may therefore park during the first half, from 9 a.m. on the 1st until 9 a.m. on the 16th.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1758')
   and explanation = $q$When a parking sign limits the period with two dates or time bands, the prohibition applies between those indicated moments (from day 1 at 9 a.m. to day 16 at 9 a.m.), not permanently.$q$;
-- lordokami|1758 [ru]
update public.question_translations set explanation = $q$Этот знак запрещает стоянку во второй половине месяца (с 16-го по 31-е число). Следовательно, стоять можно в первой половине месяца: с 9 часов 1-го числа до 9 часов 16-го числа.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1758')
   and explanation = $q$Если знак стоянки ограничивает период двумя датами или временными промежутками, запрет действует именно в указанный промежуток времени (с 9 часов 1-го числа до 9 часов 16-го числа), а не постоянно.$q$;
-- lordokami|1758 [hy]
update public.question_translations set explanation = $q$Այս նշանն արգելում է կայանելը ամսվա երկրորդ կեսին (16-ից 31-ը)։ Հետևաբար կարելի է կայանել ամսվա առաջին կեսին՝ 1-ի ժամը 9-ից մինչև 16-ի ժամը 9-ը։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1758')
   and explanation = $q$Երբ կայանման նշանը սահմանափակում է ժամկետը երկու ամսաթվերով կամ ժամային միջակայքերով, արգելքը գործում է նշված պահերի միջև (1-ից ժամը 9-ից մինչև 16-ը ժամը 9-ը), ոչ թե մշտապես:$q$;
-- lordokami|1769 [es]
update public.question_translations set option_a = $q$Lentamente, pero con la marcha más larga posible.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1769')
   and option_a = $q$Lentamente, pero con la velocidad más larga posible.$q$;
-- lordokami|1769 [hy]
update public.question_translations set explanation = $q$Ճանապարհին ձյան դեպքում պետք է շարժվել դանդաղ, բայց հնարավորինս բարձր փոխանցումով՝ ուժը սահուն փոխանցելու և անիվների սահքից խուսափելու համար։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1769')
   and explanation = $q$Ճանապարհի վրա ձյան դեպքում պետք է շարժվել դանդաղ, բայց օգտագործելով հնարավորինս երկար արագություն՝ հզորությունը մեղմորեն փոխանցելու և անիվների սահքից խուսափելու համար:$q$;
-- lordokami|1841 [es]
update public.question_translations set text = $q$¿Qué significa esta señal?$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1841')
   and text = $q$¿Qué significa está señal?$q$;
-- lordokami|1898 [es]
update public.question_translations set option_c = $q$No, si la conducción es en vías interurbanas.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1898')
   and option_c = $q$No, si la conducción es vías interurbanas.$q$;
-- lordokami|1903 [es]
update public.question_translations set explanation = $q$La señal de velocidad máxima de 10 km/h colocada junto a la de calle residencial prohíbe superar esa velocidad, y en esta zona los peatones tienen prioridad sobre los vehículos. Sin esa señal, el límite genérico en vías de plataforma única sería de 20 km/h (art. 50.1.a RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1903')
   and explanation = $q$Esta señal de zona residencial establece que no puede sobrepasarse una velocidad de 10 km/h y que los peatones tienen prioridad sobre los vehículos.$q$;
-- lordokami|1903 [en]
update public.question_translations set explanation = $q$The 10 km/h speed-limit sign placed with the residential-street sign prohibits exceeding that speed, and in this zone pedestrians have priority over vehicles. Without that sign, the generic limit on single-level streets would be 20 km/h (Art. 50.1.a RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1903')
   and explanation = $q$This residential-zone sign establishes that a speed of 10 km/h must not be exceeded and that pedestrians have priority over vehicles.$q$;
-- lordokami|1903 [ru]
update public.question_translations set explanation = $q$Знак ограничения скорости 10 км/ч, установленный вместе со знаком жилой зоны, запрещает превышать эту скорость, а пешеходы в этой зоне имеют преимущество перед транспортными средствами. Без этого знака общий лимит на улицах с единым уровнем проезжей части и тротуара был бы 20 км/ч (ст. 50.1.a RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1903')
   and explanation = $q$Этот знак жилой зоны устанавливает, что нельзя превышать скорость 10 км/ч и что пешеходы имеют приоритет перед транспортными средствами.$q$;
-- lordokami|1903 [hy]
update public.question_translations set explanation = $q$Բնակելի փողոցի նշանի հետ տեղադրված 10 կմ/ժ առավելագույն արագության նշանն արգելում է գերազանցել այդ արագությունը, իսկ այս գոտում հետիոտներն առաջնահերթություն ունեն տրանսպորտային միջոցների նկատմամբ։ Առանց այդ նշանի՝ երթևեկելի մասի և մայթի միասնական մակերևույթ ունեցող փողոցներում ընդհանուր սահմանաչափը կլիներ 20 կմ/ժ (RGC, հոդված 50.1.a)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1903')
   and explanation = $q$Բնակելի գոտու այս նշանը սահմանում է, որ չի կարելի գերազանցել 10 կմ/ժ արագությունը, և որ հետիոտները առավելություն ունեն տրանսպորտային միջոցների նկատմամբ:$q$;
-- lordokami|1983 [es]
update public.question_translations set explanation = $q$Fuera de autopistas y autovías, la velocidad mínima es la mitad de la genérica de la vía (art. 49.1 RGC). En esta carretera convencional la genérica para turismos es de 90 km/h, por lo que la mínima es de 45 km/h.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1983')
   and explanation = $q$En las vías donde existe velocidad mínima obligatoria (autopistas y autovías) esta se sitúa en 60 km/h; cuando la señal específica indica un valor distinto, prevalece el indicado.$q$;
-- lordokami|1983 [en]
update public.question_translations set explanation = $q$Except on motorways and dual carriageways, the minimum speed is half the road's generic limit (Art. 49.1 RGC). On this conventional road the generic limit for cars is 90 km/h, so the minimum is 45 km/h.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1983')
   and explanation = $q$On roads where a compulsory minimum speed applies (motorways and dual carriageways) it is set at 60 km/h; when a specific sign indicates a different value, that value prevails.$q$;
-- lordokami|1983 [ru]
update public.question_translations set explanation = $q$Вне автомагистралей и скоростных дорог минимальная скорость равна половине общего лимита дороги (ст. 49.1 RGC). На этой обычной дороге общий лимит для легковых автомобилей — 90 км/ч, значит, минимальная скорость — 45 км/ч.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1983')
   and explanation = $q$На дорогах, где существует обязательная минимальная скорость (автомагистрали и скоростные дороги), она составляет 60 км/ч; если специальный знак указывает иное значение, преобладает указанное на знаке.$q$;
-- lordokami|1983 [hy]
update public.question_translations set explanation = $q$Ավտոմայրուղիներից և արագընթաց ճանապարհներից դուրս նվազագույն արագությունը ճանապարհի ընդհանուր սահմանաչափի կեսն է (RGC, հոդված 49.1)։ Այս սովորական ճանապարհին մարդատար ավտոմեքենաների համար ընդհանուր սահմանաչափը 90 կմ/ժ է, ուստի նվազագույնը 45 կմ/ժ է։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1983')
   and explanation = $q$Ճանապարհներում, որտեղ կա պարտադիր նվազագույն արագություն (ավտոմայրուղիներ և արագընթաց ճանապարհներ), այն կազմում է 60 կմ/ժ; երբ հատուկ նշանը ցույց է տալիս այլ արժեք, գերակայում է նշվածը:$q$;
-- lordokami|2198 [es]
update public.question_translations set explanation = $q$En vías urbanas de un único carril por sentido el límite genérico es 30 km/h, pero el Ayuntamiento puede elevarlo hasta 50 km/h con señalización específica (Art. 50 RGC). Como en la imagen hay una señal de 50, la velocidad máxima es 50 km/h.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2198')
   and explanation = $q$En una vía urbana de sentido único con un solo carril, sin otra señalización específica, la velocidad máxima genérica es de 50 km/h.$q$;
-- lordokami|2198 [en]
update public.question_translations set explanation = $q$On urban roads with a single lane per direction the general limit is 30 km/h, but the local council may raise it to 50 km/h with specific signage (Art. 50 RGC). Since the image shows a 50 sign, the maximum speed is 50 km/h.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2198')
   and explanation = $q$On a one-way urban road with a single lane, with no other specific signage, the general maximum speed is 50 km/h.$q$;
-- lordokami|2198 [ru]
update public.question_translations set explanation = $q$На городских дорогах с одной полосой в каждом направлении общий лимит — 30 км/ч, но муниципалитет может повысить его до 50 км/ч специальным знаком (ст. 50 RGC). Поскольку на изображении установлен знак 50, максимальная скорость — 50 км/ч.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2198')
   and explanation = $q$На городской дороге с односторонним движением и одной полосой, при отсутствии иной специальной сигнализации, общая максимальная скорость составляет 50 км/ч.$q$;
-- lordokami|2198 [hy]
update public.question_translations set explanation = $q$Յուրաքանչյուր ուղղությամբ մեկ գոտի ունեցող քաղաքային ճանապարհներում ընդհանուր սահմանաչափը 30 կմ/ժ է, սակայն քաղաքապետարանը կարող է այն բարձրացնել մինչև 50 կմ/ժ՝ հատուկ նշանով (RGC, հոդված 50)։ Քանի որ նկարում տեղադրված է 50-ի նշան, առավելագույն արագությունը 50 կմ/ժ է։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2198')
   and explanation = $q$Մեկ գոտիանի միակողմանի քաղաքային ճանապարհում, հատուկ այլ նշանագրերի բացակայության դեպքում, ընդհանուր առավելագույն արագությունը 50 կմ/ժ է:$q$;
-- lordokami|2299 [es]
update public.question_translations set text = $q$¿Cuál será la velocidad máxima si circulamos con un vehículo mixto adaptable por una carretera convencional?$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2299')
   and text = $q$¿Cuál será la velocidad máxima si circulamos con un vehículo mixto adaptable por una carretera conveniconal?$q$;
-- lordokami|236 [es]
update public.question_translations set option_a = $q$Solamente con el panel de franjas oblicuas rojas y blancas.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '236')
   and option_a = $q$Solamente con el panel de franjas oblicuas rojas y blancas$q$;
-- lordokami|236 [hy]
update public.question_translations set option_a = $q$Միայն կարմիր և սպիտակ շեղ շերտավոր վահանակով։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '236')
   and option_a = $q$Միայն կարմիր և սպիտակ շեղ շերտավոր վահանակով$q$;
-- lordokami|2372 [es]
update public.question_translations set text = $q$Un niño menor de 10 años, ¿podrá viajar en los asientos delanteros de un turismo?$q$, explanation = $q$El criterio es la estatura, no la edad: los menores de 1,35 m o menos deben viajar detrás con un sistema de retención infantil, salvo excepciones (Art. 117 RGC). Si mide más de 1,35 m puede ir delante utilizando el cinturón de seguridad.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2372')
   and text = $q$Un niño menor de 10 años, ¿podrá viajar en los asientos delanteros de en un turismo?$q$ and explanation = $q$Un menor de 10 años puede viajar en los asientos delanteros de un turismo si utiliza el sistema de retención adecuado o si mide más de 1,35 metros.$q$;
-- lordokami|2372 [en]
update public.question_translations set explanation = $q$The criterion is height, not age: minors 1.35 m tall or shorter must travel in the rear with a child restraint system, except in specific cases (Art. 117 RGC). If the child is taller than 1.35 m, they may sit in the front using the seat belt.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2372')
   and explanation = $q$A child under 10 may travel in the front seats of a car if they use the appropriate child restraint system or if they are taller than 1.35 metres.$q$;
-- lordokami|2372 [ru]
update public.question_translations set explanation = $q$Критерий — рост, а не возраст: несовершеннолетние ростом 1,35 м и ниже должны ехать сзади в детском удерживающем устройстве, за исключением особых случаев (ст. 117 RGC). Если рост больше 1,35 м, ребёнок может ехать спереди, пристегнувшись ремнём безопасности.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2372')
   and explanation = $q$Ребёнок младше 10 лет может ехать на переднем сиденье легкового автомобиля, если используется подходящая удерживающая система или если его рост превышает 1,35 метра.$q$;
-- lordokami|2372 [hy]
update public.question_translations set explanation = $q$Չափանիշը հասակն է, ոչ թե տարիքը. 1,35 մ կամ ավելի ցածր հասակ ունեցող անչափահասները պետք է նստեն հետևում՝ մանկական պահող համակարգով, բացառությամբ հատուկ դեպքերի (RGC, հոդված 117)։ Եթե երեխայի հասակը գերազանցում է 1,35 մետրը, նա կարող է նստել առջևում՝ ամրագոտին կապած։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2372')
   and explanation = $q$10 տարեկանից փոքր երեխան կարող է երթևեկել մարդատար ավտոմեքենայի առջևի նստատեղերում, եթե օգտագործում է համապատասխան հեռացման համակարգ կամ եթե նրա հասակը գերազանցում է 1,35 մետրը:$q$;
-- lordokami|2381 [es]
update public.question_translations set explanation = $q$Sí. En poblado, en calzadas con al menos dos carriles para el mismo sentido, se puede utilizar el carril que mejor convenga al destino, aunque la intersección esté todavía lejos, siempre que no se obstaculice a los demás (Art. 33 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2381')
   and explanation = $q$Sí, circula correctamente, ya que puede situarse con antelación en el carril izquierdo cuando prevea cambiar de dirección hacia ese lado en una intersección próxima.$q$;
-- lordokami|2381 [en]
update public.question_translations set explanation = $q$Yes. In built-up areas, on carriageways with at least two lanes in the same direction, drivers may use the lane best suited to their destination, even if the intersection is still far away, provided they do not obstruct others (Art. 33 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2381')
   and explanation = $q$Yes, it is travelling correctly, since it may position itself in the left-hand lane in advance when it foresees changing direction that way at a nearby intersection.$q$;
-- lordokami|2381 [ru]
update public.question_translations set explanation = $q$Да. В населённом пункте на проезжей части, имеющей не менее двух полос в одном направлении, можно занимать полосу, наиболее удобную для направления движения, даже если перекрёсток ещё далеко, при условии, что это не мешает другим (ст. 33 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2381')
   and explanation = $q$Да, движение правильное, так как заблаговременно можно занять левую полосу, если планируется изменить направление в эту сторону на ближайшем перекрёстке.$q$;
-- lordokami|2381 [hy]
update public.question_translations set explanation = $q$Այո։ Բնակավայրում, միևնույն ուղղությամբ առնվազն երկու գոտի ունեցող երթևեկելի մասում, կարելի է օգտվել երթուղուն առավել հարմար գոտուց, նույնիսկ եթե խաչմերուկը դեռ հեռու է, եթե դա խոչընդոտ չի ստեղծում մյուսների համար (RGC, հոդված 33)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2381')
   and explanation = $q$Այո, ճիշտ է շարժվում, քանի որ կարող է նախապես տեղավորվել ձախ գոտում, երբ կանխատեսում է մոտակա խաչմերուկում ուղղությունը փոխել այդ կողմ:$q$;
-- lordokami|2484 [es]
update public.question_translations set explanation = $q$En carretera convencional la velocidad máxima de un turismo con remolque es 80 km/h (Art. 48 RGC) y la mínima es la mitad de la máxima genérica, es decir, 40 km/h (Art. 49 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2484')
   and explanation = $q$Cuando el conjunto turismo-remolque no puede alcanzar los 60 km/h de velocidad mínima genérica, se le exige una velocidad mínima reducida de 40 km/h en autopista o autovía.$q$;
-- lordokami|2484 [en]
update public.question_translations set explanation = $q$On a conventional road the maximum speed for a car towing a trailer is 80 km/h (Art. 48 RGC), and the minimum is half the general maximum, i.e. 40 km/h (Art. 49 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2484')
   and explanation = $q$When a car-trailer combination cannot reach the general minimum speed of 60 km/h, a reduced minimum speed of 40 km/h is required on a motorway or dual carriageway.$q$;
-- lordokami|2484 [ru]
update public.question_translations set explanation = $q$На обычной дороге максимальная скорость легкового автомобиля с прицепом — 80 км/ч (ст. 48 RGC), а минимальная — половина общей максимальной, то есть 40 км/ч (ст. 49 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2484')
   and explanation = $q$Когда состав легковой автомобиль-прицеп не может достичь общей минимальной скорости 60 км/ч, для него устанавливается сниженная минимальная скорость 40 км/ч на автомагистрали или скоростной дороге.$q$;
-- lordokami|2484 [hy]
update public.question_translations set explanation = $q$Սովորական ճանապարհում կցասայլով մարդատար ավտոմեքենայի առավելագույն արագությունը 80 կմ/ժ է (RGC, հոդված 48), իսկ նվազագույնը՝ ընդհանուր առավելագույնի կեսը, այսինքն՝ 40 կմ/ժ (RGC, հոդված 49)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2484')
   and explanation = $q$Երբ մարդատար ավտոմեքենա-կցասայլակ համակցությունը չի կարող հասնել 60 կմ/ժ ընդհանուր նվազագույն արագությանը, նրանից պահանջվում է նվազեցված նվազագույն արագություն՝ 40 կմ/ժ ավտոմայրուղում կամ արագընթաց ճանապարհում:$q$;
-- lordokami|2541 [es]
update public.question_translations set explanation = $q$En esta carretera convencional la velocidad máxima genérica para turismos es de 90 km/h. Se considera anormalmente reducida la velocidad inferior a la mitad de esa genérica, es decir, inferior a 45 km/h (Art. 49.1 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2541')
   and explanation = $q$En una vía con velocidad mínima de 90 km/h, se considera anormalmente reducida la velocidad inferior a 45 km/h, la mitad del límite mínimo establecido.$q$;
-- lordokami|2541 [en]
update public.question_translations set explanation = $q$On this conventional road the generic maximum speed for cars is 90 km/h. A speed below half of that generic limit, i.e. below 45 km/h, is considered abnormally reduced (Art. 49.1 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2541')
   and explanation = $q$On a road with a minimum speed of 90 km/h, a speed below 45 km/h, half the set minimum limit, is considered abnormally low.$q$;
-- lordokami|2541 [ru]
update public.question_translations set explanation = $q$На этой обычной дороге общая максимальная скорость для легковых автомобилей — 90 км/ч. Ненормально низкой считается скорость ниже половины этого общего предела, то есть ниже 45 км/ч (ст. 49.1 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2541')
   and explanation = $q$На дороге с минимальной скоростью 90 км/ч аномально низкой считается скорость ниже 45 км/ч — половины установленного минимального предела.$q$;
-- lordokami|2541 [hy]
update public.question_translations set explanation = $q$Այս սովորական ճանապարհին մարդատար ավտոմեքենաների համար ընդհանուր առավելագույն արագությունը 90 կմ/ժ է։ Աննորմալ ցածր է համարվում այդ ընդհանուր սահմանի կեսից, այսինքն՝ 45 կմ/ժ-ից ցածր արագությունը (RGC, հոդված 49.1)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2541')
   and explanation = $q$90 կմ/ժ նվազագույն արագություն ունեցող ճանապարհում աննորմալ ցածր է համարվում 45 կմ/ժ-ից ցածր արագությունը, ինչը սահմանված նվազագույն սահմանի կեսն է:$q$;
-- lordokami|278 [es]
update public.question_translations set explanation = $q$No. Para girar a la izquierda debe situarse con antelación en el carril de la izquierda, señalizado con flecha de giro a la izquierda; el turismo ocupa el carril central, cuya flecha solo permite seguir recto (Art. 75.1.b RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '278')
   and explanation = $q$El turismo no está bien situado para girar a la izquierda, ya que debería aproximarse al eje o al borde izquierdo de la calzada según el tipo de vía.$q$;
-- lordokami|278 [en]
update public.question_translations set explanation = $q$No. To turn left it must move in good time into the left-hand lane, marked with a left-turn arrow; the car is in the centre lane, whose arrow only allows going straight on (Art. 75.1.b RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '278')
   and explanation = $q$The car is not correctly positioned to turn left, since it should be close to the centre or the left-hand edge of the carriageway depending on the type of road.$q$;
-- lordokami|278 [ru]
update public.question_translations set explanation = $q$Нет. Для поворота налево он должен заблаговременно занять левую полосу, обозначенную стрелкой поворота налево; автомобиль же находится в средней полосе, стрелка которой разрешает только движение прямо (ст. 75.1.b RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '278')
   and explanation = $q$Легковой автомобиль неправильно расположен для поворота налево — ему следовало бы приблизиться к оси или к левому краю проезжей части в зависимости от типа дороги.$q$;
-- lordokami|278 [hy]
update public.question_translations set explanation = $q$Ոչ։ Ձախ շրջվելու համար այն պետք է նախապես զբաղեցնի ձախ գոտին, որը նշված է ձախ շրջադարձի սլաքով։ Մինչդեռ ավտոմեքենան գտնվում է միջին գոտում, որի սլաքը թույլ է տալիս միայն ուղիղ շարժվել (RGC, հոդված 75.1.b)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '278')
   and explanation = $q$Մարդատար ավտոմեքենան ճիշտ տեղադրված չէ ձախ շրջվելու համար, քանի որ պետք է մոտենար ճանապարհի տեսակից կախված երթևեկելի մասի առանցքին կամ ձախ եզրին:$q$;
-- lordokami|293 [es]
update public.question_translations set explanation = $q$No. La señal limita la velocidad a 100 km/h en este tramo y ese límite no puede rebasarse para adelantar: la antigua posibilidad de superar en 20 km/h el límite al adelantar fue suprimida (Art. 51 RGC, derogado).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '293')
   and explanation = $q$En este tramo de autovía no se puede circular a más de 100 km/h para adelantar, ya que no se permite superar la velocidad máxima genérica en esta vía.$q$;
-- lordokami|293 [en]
update public.question_translations set explanation = $q$No. The sign limits speed to 100 km/h on this stretch, and that limit may not be exceeded to overtake: the former allowance of exceeding the limit by 20 km/h when overtaking has been abolished (Art. 51 RGC, repealed).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '293')
   and explanation = $q$On this stretch of dual carriageway you may not travel faster than 100 km/h to overtake, since exceeding the generic maximum speed on this road is not allowed.$q$;
-- lordokami|293 [ru]
update public.question_translations set explanation = $q$Нет. Знак ограничивает скорость на этом участке до 100 км/ч, и превышать это ограничение для обгона нельзя: прежнее разрешение превышать лимит на 20 км/ч при обгоне отменено (ст. 51 RGC утратила силу).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '293')
   and explanation = $q$На этом участке скоростной дороги для обгона нельзя двигаться быстрее 100 км/ч, поскольку превышать общую максимальную скорость на этой дороге не разрешается.$q$;
-- lordokami|293 [hy]
update public.question_translations set explanation = $q$Ոչ։ Նշանն այս հատվածում արագությունը սահմանափակում է 100 կմ/ժ-ով, և այդ սահմանը չի կարելի գերազանցել առաջ անցնելու համար։ Առաջ անցնելիս սահմանը 20 կմ/ժ-ով գերազանցելու նախկին թույլտվությունը վերացված է (RGC, հոդված 51՝ ուժը կորցրած)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '293')
   and explanation = $q$Արագընթաց ճանապարհի այս հատվածում չի կարելի շարժվել 100 կմ/ժ-ից ավելի արագությամբ առաջ անցնելու համար, քանի որ այս ճանապարհում չի թույլատրվում գերազանցել ընդհանուր առավելագույն արագությունը:$q$;
-- lordokami|308 [es]
update public.question_translations set explanation = $q$Prevalece la señal con el brazo: las advertencias hechas con el brazo, si son perceptibles y reglamentarias, anulan cualquier otra indicación óptica que las contradiga (Art. 108.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '308')
   and explanation = $q$Las señales manuales del conductor (brazo) prevalecen sobre su propia señalización luminosa (intermitentes), ya que la primera se considera más fiable e inequívoca en ese momento.$q$;
-- lordokami|308 [en]
update public.question_translations set explanation = $q$The arm signal prevails: warnings given with the arm, if perceptible and made as regulated, cancel any other optical indication that contradicts them (Art. 108.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '308')
   and explanation = $q$A driver's manual signals (arm) take precedence over their own light signals (indicators), since the former is considered more reliable and unambiguous at that moment.$q$;
-- lordokami|308 [ru]
update public.question_translations set explanation = $q$Приоритет имеет сигнал рукой: предупреждения, поданные рукой, если они заметны и выполнены по правилам, отменяют любой противоречащий им световой сигнал (ст. 108.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '308')
   and explanation = $q$Ручные сигналы водителя (рукой) имеют приоритет над его собственной световой сигнализацией (указателями поворота), поскольку первые считаются в данный момент более надёжными и однозначными.$q$;
-- lordokami|308 [hy]
update public.question_translations set explanation = $q$Գերակայում է ձեռքով տրված ազդանշանը։ Ձեռքով արված նախազգուշացումները, եթե տեսանելի են և կատարված են կանոնների համաձայն, չեղարկում են դրանց հակասող ցանկացած այլ լուսային ազդանշան (RGC, հոդված 108.2)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '308')
   and explanation = $q$Վարորդի ձեռքով նշանները (բազուկով) գերակայում են նրա սեփական լուսային ազդանշանման (թարթիչների) նկատմամբ, քանի որ առաջինը այդ պահին համարվում է ավելի հուսալի և միանշանակ:$q$;
-- lordokami|31 [hy]
update public.question_translations set text = $q$Շատ ուժեղ անձրևի ժամանակ երթևեկելիս ճի՞շտ է միացնել հետևի մառախուղային լույսը։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '31')
   and text = $q$Ուժեղ անձրևի ժամանակ ճիշտ է միացնել հետևի մառախուղային լույսը՞$q$;
-- lordokami|35 [es]
update public.question_translations set explanation = $q$El panel complementario con el símbolo de lluvia limita la recomendación a cuando llueve: en esas condiciones se aconseja no superar los 70 km/h. Sin lluvia, esta recomendación no se aplica.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '35')
   and explanation = $q$Esta señal de velocidad recomendada solo tiene sentido, y por tanto solo se aconseja seguirla, cuando las condiciones meteorológicas y ambientales son favorables; en caso contrario debe reducirse más.$q$;
-- lordokami|35 [en]
update public.question_translations set explanation = $q$The additional panel with the rain symbol restricts the recommendation to when it is raining: in those conditions it is advisable not to exceed 70 km/h. When it is not raining, this recommendation does not apply.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '35')
   and explanation = $q$This recommended-speed sign only makes sense, and is therefore only advisable to follow, when weather and road conditions are favourable; otherwise speed should be reduced further.$q$;
-- lordokami|35 [ru]
update public.question_translations set explanation = $q$Дополнительная табличка с символом дождя ограничивает действие рекомендации временем, когда идёт дождь: в этих условиях рекомендуется не превышать 70 км/ч. Без дождя эта рекомендация не действует.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '35')
   and explanation = $q$Этот знак рекомендуемой скорости имеет смысл, и поэтому её рекомендуется соблюдать, только при благоприятных погодных и дорожных условиях; в противном случае скорость следует снизить ещё больше.$q$;
-- lordokami|35 [hy]
update public.question_translations set explanation = $q$Անձրևի խորհրդանիշով լրացուցիչ վահանակը սահմանափակում է առաջարկության գործողությունը անձրևի ժամանակով։ Այդ պայմաններում խորհուրդ է տրվում չգերազանցել 70 կմ/ժ-ը։ Առանց անձրևի այս առաջարկությունը չի գործում։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '35')
   and explanation = $q$Խորհուրդ տրվող արագության այս նշանը իմաստ ունի, և, հետևաբար, դրան հետևել է խորհուրդ տրվում միայն այն ժամանակ, երբ եղանակային և շրջակա միջավայրի պայմանները բարենպաստ են; հակառակ դեպքում արագությունը պետք է ավելի նվազեցվի:$q$;
-- lordokami|351 [es]
update public.question_translations set explanation = $q$La bandera roja mostrada desde el vehículo del agente indica que, a partir del paso de ese vehículo, la calzada queda temporalmente cerrada al tráfico de todos los vehículos y usuarios, salvo los escoltados por los agentes (Anexo I, 1.2.a RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '351')
   and explanation = $q$Un agente que muestra una bandera roja indica que la vía queda temporalmente cerrada al tráfico a partir del punto donde se encuentra.$q$;
-- lordokami|351 [en]
update public.question_translations set explanation = $q$A red flag shown from the officer's vehicle indicates that, once that vehicle has passed, the carriageway is temporarily closed to all vehicles and users, except those escorted by the officers (Annex I, 1.2.a RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '351')
   and explanation = $q$An officer showing a red flag indicates that the road is temporarily closed to traffic from the point where they are standing.$q$;
-- lordokami|351 [ru]
update public.question_translations set explanation = $q$Красный флажок, показываемый с транспортного средства регулировщика, означает, что после проезда этого транспортного средства проезжая часть временно закрыта для всех транспортных средств и участников движения, кроме сопровождаемых полицией (Приложение I, п. 1.2.a RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '351')
   and explanation = $q$Сотрудник, показывающий красный флаг, указывает, что дорога временно закрыта для движения начиная с того места, где он находится.$q$;
-- lordokami|351 [hy]
update public.question_translations set explanation = $q$Գործակալի տրանսպորտային միջոցից ցուցադրվող կարմիր դրոշակը նշանակում է, որ այդ տրանսպորտային միջոցի անցնելուց հետո երթևեկելի մասը ժամանակավորապես փակվում է բոլոր տրանսպորտային միջոցների և ճանապարհից օգտվողների համար, բացառությամբ գործակալների ուղեկցությամբ շարժվողների (RGC, հավելված I, կետ 1.2.a)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '351')
   and explanation = $q$Կարմիր դրոշակ ցույց տվող գործակալը ցույց է տալիս, որ ուղին ժամանակավորապես փակ է երթևեկության համար այն կետից, որտեղ գտնվում է:$q$;
-- lordokami|402 [es]
update public.question_translations set explanation = $q$Fuera de poblado se circula normalmente por el carril derecho, pudiendo usar los demás cuando el tráfico lo aconseje (Art. 31.1 RGC). La limitación al carril derecho y su contiguo solo afecta a conjuntos de más de 7 metros (Art. 31.2), y los límites de la señal no impiden que este conjunto use cualquiera de los tres carriles.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '402')
   and explanation = $q$Un conjunto de turismo con remolque ligero de menos de 7 metros debe circular por el carril de la derecha, aunque puede circular por cualquiera de los tres.$q$;
-- lordokami|402 [en]
update public.question_translations set explanation = $q$Outside built-up areas you normally drive in the right-hand lane and may use the others when traffic makes it advisable (Art. 31.1 RGC). The restriction to the right-hand lane and the one next to it only applies to combinations longer than 7 metres (Art. 31.2), and the limits on the sign do not prevent this combination from using any of the three lanes.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '402')
   and explanation = $q$A car-and-light-trailer combination under 7 metres must normally travel in the right-hand lane, although it may travel in any of the three lanes.$q$;
-- lordokami|402 [ru]
update public.question_translations set explanation = $q$Вне населённых пунктов обычно движутся по правой полосе, но можно занимать и другие, когда это целесообразно по условиям движения (ст. 31.1 RGC). Ограничение правой и соседней с ней полосой касается только составов длиной более 7 метров (ст. 31.2), а ограничения на знаке не мешают этому составу использовать любую из трёх полос.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '402')
   and explanation = $q$Состав из легкового автомобиля с лёгким прицепом длиной менее 7 метров должен двигаться по правой полосе, хотя может двигаться по любой из трёх.$q$;
-- lordokami|402 [hy]
update public.question_translations set explanation = $q$Բնակավայրից դուրս սովորաբար շարժվում են աջ գոտով, բայց կարելի է օգտագործել նաև մյուսները, երբ երթևեկության պայմանները դա թելադրում են (RGC, հոդված 31.1)։ Աջ և դրան հարակից գոտով սահմանափակումը վերաբերում է միայն 7 մետրից երկար համակցություններին (հոդված 31.2), իսկ նշանի սահմանափակումները չեն խանգարում այս համակցությանը օգտագործել երեք գոտիներից ցանկացածը։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '402')
   and explanation = $q$7 մետրից պակաս թեթև կցասայլակով մարդատար մեքենայի համակցությունը պետք է շարժվի աջ գոտով, թեև կարող է շարժվել երեքից ցանկացածով:$q$;
-- lordokami|410 [es]
update public.question_translations set explanation = $q$Sí. En las intersecciones sin señalizar, los vehículos que circulan por raíles, como el tranvía, tienen prioridad de paso sobre los demás usuarios, sea cual sea el lado por el que se aproximen (Art. 57.1.b RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '410')
   and explanation = $q$Sí, debe cederle el paso, ya que los tranvías tienen siempre prioridad de paso sobre el resto de los vehículos, aunque no exista señalización que lo indique.$q$;
-- lordokami|410 [en]
update public.question_translations set explanation = $q$Yes. At intersections without signs, vehicles running on rails, such as trams, have priority over other road users, whichever side they approach from (Art. 57.1.b RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '410')
   and explanation = $q$Yes, you must give way, since trams always have priority of passage over the rest of the vehicles, even where there is no signage indicating it.$q$;
-- lordokami|410 [ru]
update public.question_translations set explanation = $q$Да. На перекрёстках без знаков транспортные средства, движущиеся по рельсам, например трамвай, имеют приоритет перед остальными участниками движения, с какой бы стороны они ни приближались (ст. 57.1.b RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '410')
   and explanation = $q$Да, необходимо уступить дорогу, так как трамваи всегда имеют приоритет перед остальными транспортными средствами, даже если это не обозначено знаками.$q$;
-- lordokami|410 [hy]
update public.question_translations set explanation = $q$Այո։ Առանց նշանների խաչմերուկներում ռելսերով շարժվող տրանսպորտային միջոցները, օրինակ՝ տրամվայը, առաջնահերթություն ունեն ճանապարհի մյուս մասնակիցների նկատմամբ՝ անկախ այն բանից, թե որ կողմից են մոտենում (RGC, հոդված 57.1.b)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '410')
   and explanation = $q$Այո, պետք է անցում տալ, քանի որ տրամվայները միշտ առավելություն ունեն մյուս մեքենաների նկատմամբ, նույնիսկ եթե չկա այն ցույց տվող նշանակում:$q$;
-- lordokami|418 [es]
update public.question_translations set explanation = $q$Son señales de preseñalización situadas en autopista o autovía: el cartel de la izquierda indica la dirección propia (seguir por la A-6 hacia A Coruña) y el de la derecha anuncia, a 500 m, la salida 20 hacia otra carretera (Las Rozas).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '418')
   and explanation = $q$Estas señales de preseñalización, situadas en autopista o autovía, anuncian la salida hacia una carretera convencional cualquiera, en la dirección propia de cada una.$q$;
-- lordokami|418 [en]
update public.question_translations set explanation = $q$These are advance direction signs on a motorway or dual carriageway: the left panel shows the driver's own route (continue on the A-6 towards A Coruña) and the right panel announces exit 20 to another road (Las Rozas) in 500 m.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '418')
   and explanation = $q$These pre-warning signs, located on a motorway or dual carriageway, announce the exit towards any conventional road, in each one's own direction.$q$;
-- lordokami|418 [ru]
update public.question_translations set explanation = $q$Это знаки предварительного указания направлений на автомагистрали или автостраде: левый щит показывает собственное направление (дальше по A-6 на A Coruña), а правый сообщает, что через 500 м будет съезд 20 на другую дорогу (Las Rozas).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '418')
   and explanation = $q$Эти предварительные указатели, установленные на автомагистрали или скоростной дороге, сообщают о съезде на обычную дорогу в соответствующем для каждой из них направлении.$q$;
-- lordokami|418 [hy]
update public.question_translations set explanation = $q$Սրանք մայրուղում կամ արագընթաց ճանապարհում տեղադրված ուղղությունների նախանշման նշաններ են։ Ձախ վահանակը ցույց է տալիս սեփական ուղղությունը (շարունակել A-6-ով դեպի A Coruña), իսկ աջը հայտնում է, որ 500 մ հետո կա 20 համարի ելք դեպի այլ ճանապարհ (Las Rozas)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '418')
   and explanation = $q$Այս նախանշման նշանները, որոնք գտնվում են ավտոմայրուղում կամ արագընթաց ճանապարհում, ավետում են ցանկացած սովորական ճանապարհ ելքը, իրենցից յուրաքանչյուրի ուղղությամբ:$q$;
-- lordokami|440 [es]
update public.question_translations set explanation = $q$La tasa reducida de 0,15 mg/l se aplica durante los dos años siguientes a la obtención del permiso o licencia que habilita para conducir. Este conductor ya tiene dos años de antigüedad con el permiso AM, por lo que su tasa máxima es la general: 0,25 mg/l en aire espirado (Art. 20 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '440')
   and explanation = $q$Un conductor que acaba de obtener el permiso B tiene una tasa máxima permitida de alcohol de 0,15 miligramos por litro de aire espirado, propia de los conductores noveles.$q$;
-- lordokami|440 [en]
update public.question_translations set explanation = $q$The reduced limit of 0.15 mg/l applies during the two years after obtaining the permit or licence that entitles one to drive. This driver has already held the AM permit for two years, so the general limit applies: 0.25 mg/l in exhaled air (Art. 20 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '440')
   and explanation = $q$A driver who has just obtained a category B licence has a maximum permitted alcohol level of 0.15 milligrams per litre of exhaled air, the level applicable to novice drivers.$q$;
-- lordokami|440 [ru]
update public.question_translations set explanation = $q$Пониженная норма 0,15 мг/л действует в течение двух лет после получения водительского удостоверения или лицензии, дающих право управлять. Этот водитель уже два года имеет права категории AM, поэтому для него действует общая норма — 0,25 мг/л в выдыхаемом воздухе (ст. 20 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '440')
   and explanation = $q$Водитель, только что получивший права категории B, имеет максимально допустимый уровень алкоголя 0,15 миллиграмма на литр выдыхаемого воздуха, как и у начинающих водителей.$q$;
-- lordokami|440 [hy]
update public.question_translations set explanation = $q$0,15 մգ/լ նվազեցված սահմանը կիրառվում է վարելու իրավունք տվող վարորդական իրավունքը կամ թույլտվությունը ստանալուց հետո երկու տարվա ընթացքում։ Այս վարորդն արդեն երկու տարի ունի AM կարգի վարորդական իրավունք, ուստի նրա համար գործում է ընդհանուր սահմանը՝ արտաշնչված օդում 0,25 մգ/լ (RGC, հոդված 20)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '440')
   and explanation = $q$B իրավունքն նոր ստացած վարորդն ունի արտաշնչվող օդում ալկոհոլի թույլատրված առավելագույն մակարդակ՝ 0,15 միլիգրամ մեկ լիտրում, ինչը բնորոշ է սկսնակ վարորդներին:$q$;
-- lordokami|466 [es]
update public.question_translations set option_a = $q$El “ACT”.$q$, option_b = $q$El “LDW”.$q$, option_c = $q$El “RCTA”.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '466')
   and option_a = $q$El âACTâ.$q$ and option_b = $q$El âLDWâ.$q$ and option_c = $q$El âRCTAâ.$q$;
-- lordokami|502 [es]
update public.question_translations set option_c = $q$Sí, aun cuando solo lo ocupe su conductor.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '502')
   and option_c = $q$Sí,aun cuando solo lo ocupe su conductor.$q$;
-- lordokami|546 [es]
update public.question_translations set explanation = $q$Las distracciones suelen tener su origen en el estado y el comportamiento del propio conductor (cansancio, uso del móvil, preocupaciones, manipular dispositivos), por lo que no dependen únicamente de factores externos.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '546')
   and explanation = $q$Las distracciones suelen estar relacionadas con el propio estado y comportamiento del conductor, además de con factores externos.$q$;
-- lordokami|546 [en]
update public.question_translations set explanation = $q$Distractions usually originate in the driver's own state and behaviour (tiredness, using the phone, worries, handling devices), so they do not depend solely on external factors.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '546')
   and explanation = $q$Distractions are usually related to the driver's own state and behaviour, as well as to external factors.$q$;
-- lordokami|546 [ru]
update public.question_translations set explanation = $q$Отвлечение внимания обычно вызвано состоянием и поведением самого водителя (усталость, использование телефона, переживания, манипуляции с устройствами), поэтому оно не зависит только от внешних факторов.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '546')
   and explanation = $q$Отвлечение внимания обычно связано как с собственным состоянием и поведением водителя, так и с внешними факторами.$q$;
-- lordokami|546 [hy]
update public.question_translations set explanation = $q$Ուշադրության շեղումները սովորաբար պայմանավորված են հենց վարորդի վիճակով և վարքագծով (հոգնածություն, հեռախոսի օգտագործում, մտահոգություններ, սարքերի հետ գործողություններ), ուստի դրանք կախված չեն միայն արտաքին գործոններից:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '546')
   and explanation = $q$Ցրվածություններն սովորաբար կապված են վարորդի սեփական վիճակի և վարքագծի հետ, ինչպես նաև արտաքին գործոնների հետ:$q$;
-- lordokami|59 [es]
update public.question_translations set explanation = $q$Al adelantar a peatones hay que dejar una anchura de seguridad de al menos 1,5 metros en cualquier vía, dentro o fuera de poblado (art. 85.4 RGC, redacción vigente desde el RD 518/2026).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '59')
   and explanation = $q$Al adelantar a un peatón es obligatorio dejar una separación lateral mínima de 1,50 metros circulando por cualquier vía, dentro o fuera de poblado.$q$;
-- lordokami|59 [en]
update public.question_translations set explanation = $q$When overtaking pedestrians, a safety clearance of at least 1.5 metres must be left on any road, inside or outside built-up areas (Art. 85.4 RGC, wording in force since RD 518/2026).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '59')
   and explanation = $q$When overtaking a pedestrian, it is compulsory to leave a minimum lateral separation of 1.50 metres, whatever the road, whether inside or outside a built-up area.$q$;
-- lordokami|59 [ru]
update public.question_translations set explanation = $q$При обгоне пешеходов необходимо соблюдать боковой интервал безопасности не менее 1,5 метра на любой дороге — как в населённом пункте, так и за его пределами (ст. 85.4 RGC в редакции RD 518/2026).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '59')
   and explanation = $q$При обгоне пешехода обязательно оставлять минимальный боковой интервал 1,50 метра на любой дороге, как в населённом пункте, так и за его пределами.$q$;
-- lordokami|59 [hy]
update public.question_translations set explanation = $q$Հետիոտներին առաջ անցնելիս անհրաժեշտ է պահպանել առնվազն 1,5 մետր անվտանգության կողային հեռավորություն ցանկացած ճանապարհում՝ բնակավայրի ներսում թե դրանից դուրս (RGC-ի 85.4 հոդված, RD 518/2026-ով սահմանված գործող խմբագրությամբ):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '59')
   and explanation = $q$Հետիոտնին առաջ անցնելիս պարտադիր է թողնել առնվազն 1,50 մետր կողային հեռավորություն՝ ցանկացած ճանապարհով շարժվելիս, բնակավայրի ներսում կամ դրանից դուրս:$q$;
-- lordokami|596 [es]
update public.question_translations set explanation = $q$No. Desde 2019 está suprimida la posibilidad de superar en 20 km/h la velocidad máxima genérica para adelantar (art. 51 RGC derogado), por lo que en ningún tipo de vía puede rebasarse el límite para adelantar.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '596')
   and explanation = $q$No está permitido superar la velocidad máxima genérica de la vía para adelantar cuando esa vía no admite el incremento de 20 km/h previsto para carreteras convencionales.$q$;
-- lordokami|596 [en]
update public.question_translations set explanation = $q$No. Since 2019 the option of exceeding the generic maximum speed by 20 km/h to overtake has been abolished (Art. 51 RGC repealed), so the limit may not be exceeded to overtake on any type of road.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '596')
   and explanation = $q$The generic maximum speed of the road may not be exceeded to overtake when that road does not allow the 20 km/h increase provided for conventional roads.$q$;
-- lordokami|596 [ru]
update public.question_translations set explanation = $q$Нет. С 2019 года возможность превышать общую максимальную скорость на 20 км/ч для обгона отменена (ст. 51 RGC утратила силу), поэтому ни на одном типе дорог нельзя превышать ограничение для обгона.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '596')
   and explanation = $q$Запрещено превышать общую максимальную скорость дороги для обгона, если эта дорога не допускает увеличения на 20 км/ч, предусмотренного для обычных дорог.$q$;
-- lordokami|596 [hy]
update public.question_translations set explanation = $q$Ոչ: 2019 թվականից վերացված է առաջ անցնելու համար ընդհանուր առավելագույն արագությունը 20 կմ/ժ-ով գերազանցելու հնարավորությունը (RGC-ի 51-րդ հոդվածն ուժը կորցրել է), ուստի ոչ մի տեսակի ճանապարհում չի կարելի գերազանցել սահմանաչափը առաջ անցնելու համար:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '596')
   and explanation = $q$Չի թույլատրվում գերազանցել ճանապարհի ընդհանուր առավելագույն արագությունը առաջ անցնելու համար, երբ այդ ճանապարհը թույլ չի տալիս սովորական ճանապարհների համար նախատեսված 20 կմ/ժ ավելացումը:$q$;
-- lordokami|628 [es]
update public.question_translations set explanation = $q$El EBD (Emergency Brake Display, señal de frenado de emergencia) hace parpadear las luces de freno del vehículo que frena bruscamente, de modo que el conductor que circula detrás detecta que el vehículo de delante está realizando una frenada de emergencia y puede reaccionar a tiempo.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '628')
   and explanation = $q$El sistema EBD (distribución electrónica de frenada) ayuda a detectar cuándo el vehículo precedente está realizando una frenada de emergencia, para reaccionar en consecuencia.$q$;
-- lordokami|628 [en]
update public.question_translations set explanation = $q$EBD (Emergency Brake Display, emergency stop signal) makes the brake lights of a vehicle braking hard flash, so the driver behind can tell that the vehicle ahead is performing an emergency stop and react in time.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '628')
   and explanation = $q$The EBD system (electronic brakeforce distribution) helps detect when the vehicle ahead is braking sharply, so as to react accordingly.$q$;
-- lordokami|628 [ru]
update public.question_translations set explanation = $q$EBD (Emergency Brake Display — сигнал экстренного торможения) заставляет мигать стоп-сигналы резко тормозящего автомобиля, благодаря чему водитель, едущий сзади, понимает, что впереди идущее транспортное средство выполняет экстренное торможение, и успевает отреагировать.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '628')
   and explanation = $q$Система EBD (электронное распределение тормозных усилий) помогает определить, когда движущееся впереди транспортное средство выполняет экстренное торможение, чтобы соответственно отреагировать.$q$;
-- lordokami|628 [hy]
update public.question_translations set explanation = $q$EBD-ն (Emergency Brake Display՝ արտակարգ արգելակման ազդանշան) ստիպում է կտրուկ արգելակող տրանսպորտային միջոցի արգելակման լույսերը թարթել, որպեսզի հետևից շարժվող վարորդը հասկանա, որ առջևի տրանսպորտային միջոցը կատարում է արտակարգ արգելակում, և ժամանակին արձագանքի:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '628')
   and explanation = $q$EBD համակարգը (արգելակման էլեկտրոնային բաշխում) օգնում է հայտնաբերել, երբ առջևի տրանսպորտային միջոցը կատարում է վթարային արգելակում, որպեսզի համապատասխան կերպով արձագանքել:$q$;
-- lordokami|640 [es]
update public.question_translations set option_c = $q$Activa el sistema “e-Call o Aviso a los servicios de emergencia” como medida preventiva de accidente.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '640')
   and option_c = $q$Activa el sistema âe-Call o Aviso a los servicios de emergenciaâ como medida preventiva de accidente.$q$;
-- lordokami|687 [es]
update public.question_translations set explanation = $q$El sistema de información de ángulo muerto solo avisa al conductor (normalmente con una señal luminosa en el retrovisor y, a veces, también acústica); en ningún caso interviene en la conducción, ya que el conductor mantiene el control del vehículo.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '687')
   and explanation = $q$El sistema de información de ángulo muerto no se limita a avisar; en ningún caso interviene directamente sobre la conducción, ya que el conductor mantiene el control absoluto del vehículo.$q$;
-- lordokami|687 [en]
update public.question_translations set explanation = $q$The blind-spot information system only warns the driver (usually with a light in the mirror and sometimes also a sound); it never intervenes in driving, as the driver keeps control of the vehicle.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '687')
   and explanation = $q$The blind-spot information system does not just warn; it never intervenes directly in driving, since the driver retains absolute control of the vehicle.$q$;
-- lordokami|687 [ru]
update public.question_translations set explanation = $q$Система информирования о слепой зоне только предупреждает водителя (обычно световым сигналом в зеркале, иногда также звуковым); она ни в коем случае не вмешивается в управление, поскольку водитель сохраняет контроль над автомобилем.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '687')
   and explanation = $q$Система информирования о мёртвой зоне не ограничивается предупреждением; она ни в коем случае не вмешивается напрямую в управление, поскольку водитель сохраняет полный контроль над автомобилем.$q$;
-- lordokami|687 [hy]
update public.question_translations set explanation = $q$Մեռյալ գոտու մասին տեղեկացնող համակարգը միայն նախազգուշացնում է վարորդին (սովորաբար հայելու վրա լուսային ազդանշանով, երբեմն նաև ձայնային ազդանշանով). այն ոչ մի դեպքում չի միջամտում վարմանը, քանի որ վարորդը պահպանում է տրանսպորտային միջոցի վերահսկողությունը:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '687')
   and explanation = $q$Մեռյալ գոտու մասին տեղեկացնող համակարգը չի սահմանափակվում միայն նախազգուշացմամբ, բայց ոչ մի դեպքում ուղղակիորեն չի միջամտում վարմանը, քանի որ վարորդը պահպանում է տրանսպորտային միջոցի բացարձակ վերահսկողությունը:$q$;
-- lordokami|703 [es]
update public.question_translations set option_c = $q$Sí, para adelantar, en 20 km/h.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '703')
   and option_c = $q$Sí, para adelantar, en 20 km/h$q$;
-- lordokami|725 [es]
update public.question_translations set option_c = $q$Sí, y además pueden transportar personas en el remolque.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '725')
   and option_c = $q$Sí, y además pueden transportar personas en el remolque$q$;
-- lordokami|725 [hy]
update public.question_translations set text = $q$Մոտոցիկլետները, մոպեդները կամ եռանիվ տրանսպորտային միջոցները կարո՞ղ են քարշել կցասայլ կամ կիսակցասայլ:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '725')
   and text = $q$Մոտոցիկլետները, մոպեդները կամ եռանիվ տրանսպորտային միջոցները կարո՞ղ են քարշել կցասայլ կամ կիսականցասայլ:$q$;
-- lordokami|749 [es]
update public.question_translations set explanation = $q$Es la señal R-105, entrada prohibida a ciclomotores. Los vehículos para personas de movilidad reducida se equiparan en sus características técnicas a los ciclomotores de tres ruedas (anexo I LSV), por lo que también les afecta.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '749')
   and explanation = $q$Esta señal de prohibición de entrada a vehículos de motor también afecta a los vehículos para personas de movilidad reducida, que son considerados vehículos de motor a estos efectos.$q$;
-- lordokami|749 [en]
update public.question_translations set explanation = $q$This is sign R-105, no entry for mopeds. Vehicles for people with reduced mobility are treated technically as three-wheeled mopeds (Annex I LSV), so the sign also applies to them.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '749')
   and explanation = $q$This no-entry sign for motor vehicles also applies to vehicles for people with reduced mobility, which are considered motor vehicles for this purpose.$q$;
-- lordokami|749 [ru]
update public.question_translations set explanation = $q$Это знак R-105 — въезд мопедам запрещён. Транспортные средства для людей с ограниченной подвижностью по техническим характеристикам приравнены к трёхколёсным мопедам (приложение I LSV), поэтому знак распространяется и на них.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '749')
   and explanation = $q$Этот знак запрета въезда моторизованным транспортным средствам также распространяется на средства передвижения для людей с ограниченной подвижностью, которые в этом смысле считаются моторизованными транспортными средствами.$q$;
-- lordokami|749 [hy]
update public.question_translations set explanation = $q$Սա R-105 նշանն է՝ մոպեդների մուտքն արգելված է: Սահմանափակ շարժունակություն ունեցող անձանց համար նախատեսված տրանսպորտային միջոցներն իրենց տեխնիկական բնութագրերով հավասարեցված են եռանիվ մոպեդներին (LSV-ի I հավելված), ուստի նշանը վերաբերում է նաև դրանց:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '749')
   and explanation = $q$Շարժիչավոր տրանսպորտային միջոցների մուտքի այս արգելքի նշանը վերաբերում է նաև սահմանափակ շարժունակություն ունեցող անձանց տրանսպորտային միջոցներին, որոնք այս առումով համարվում են շարժիչավոր տրանսպորտային միջոցներ:$q$;
-- lordokami|769 [es]
update public.question_translations set explanation = $q$No. La normativa vigente ya no contempla la antigua excepción que permitía arrastrar un vehículo averiado con otro no destinado a este fin (el art. 130 RGC fue reformado por el RD 159/2021); la retirada debe hacerla un servicio de auxilio en carretera.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '769')
   and explanation = $q$No, no se permite el arrastre de un vehículo por otro no destinado a este fin, ni siquiera excepcionalmente.$q$;
-- lordokami|769 [en]
update public.question_translations set explanation = $q$No. Current rules no longer include the old exception allowing a broken-down vehicle to be towed by another not intended for that purpose (Art. 130 RGC was amended by RD 159/2021); removal must be carried out by a roadside assistance service.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '769')
   and explanation = $q$No, towing a vehicle with another one not intended for that purpose is not allowed, not even as an exception.$q$;
-- lordokami|769 [ru]
update public.question_translations set explanation = $q$Нет. Действующие правила больше не предусматривают прежнего исключения, разрешавшего буксировать неисправное транспортное средство другим, не предназначенным для этого (ст. 130 RGC изменена RD 159/2021); эвакуацию должна выполнять служба помощи на дорогах.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '769')
   and explanation = $q$Нет, буксировка транспортного средства другим, не предназначенным для этого, не допускается даже в исключительных случаях.$q$;
-- lordokami|769 [hy]
update public.question_translations set option_a = $q$Այո, մինչև մոտակա ավտոարհեստանոցը:$q$, explanation = $q$Ոչ: Գործող կանոնները այլևս չեն նախատեսում նախկին բացառությունը, որը թույլ էր տալիս անսարք տրանսպորտային միջոցը քարշ տալ դրա համար չնախատեսված այլ տրանսպորտային միջոցով (RGC-ի 130-րդ հոդվածը փոփոխվել է RD 159/2021-ով). տեղափոխումը պետք է իրականացնի ճանապարհային օգնության ծառայությունը:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '769')
   and option_a = $q$Այո, մինչև մոտակա ավտոպահեստանոց:$q$ and explanation = $q$Ոչ, չի թույլատրվում մի տրանսպորտային միջոցը մյուսով քարշ տալը, եթե այն դրա համար նախատեսված չէ, նույնիսկ բացառիկ դեպքերում:$q$;
-- lordokami|835 [es]
update public.question_translations set explanation = $q$La señal R-308c prohíbe estacionar en el lado de la calzada donde está situada durante la primera quincena (días 1 a 15). Según el criterio de la DGT, el cambio de lado en el estacionamiento alterno se produce a las 9:00 del primer día del nuevo periodo, por lo que el día 16 a las ocho de la mañana la prohibición sigue vigente.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '835')
   and explanation = $q$Cuando la señal establece la prohibición de estacionar hasta el día 16, no está permitido estacionar el día 16 a las ocho de la mañana, ya que la prohibición sigue vigente hasta ese momento.$q$;
-- lordokami|835 [en]
update public.question_translations set explanation = $q$Sign R-308c prohibits parking on the side of the road where it is located during the first half of the month (days 1 to 15). According to the DGT's criterion, the side change for alternate parking takes place at 9:00 on the first day of the new period, so at eight in the morning on the 16th the prohibition is still in force.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '835')
   and explanation = $q$When the sign establishes a no-parking rule until the 16th, parking is not allowed at eight in the morning on the 16th either, since the prohibition remains in force until that moment.$q$;
-- lordokami|835 [ru]
update public.question_translations set explanation = $q$Знак R-308c запрещает стоянку на той стороне проезжей части, где он установлен, в первой половине месяца (с 1-го по 15-е число). По критерию DGT смена стороны при поочерёдной стоянке происходит в 9:00 первого дня нового периода, поэтому 16-го числа в восемь утра запрет ещё действует.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '835')
   and explanation = $q$Когда знак устанавливает запрет стоянки до 16 числа, стоянка в 8 утра 16 числа также запрещена, поскольку запрет действует до этого момента включительно.$q$;
-- lordokami|835 [hy]
update public.question_translations set explanation = $q$R-308c նշանն արգելում է կայանել երթևեկելի մասի այն կողմում, որտեղ այն տեղադրված է, ամսվա առաջին կեսին (1-ից 15-ը ներառյալ)։ DGT-ի չափանիշի համաձայն՝ հերթափոխային կայանման ժամանակ կողմի փոփոխությունը կատարվում է նոր ժամանակահատվածի առաջին օրվա ժամը 9:00-ին, ուստի 16-ի առավոտյան ժամը ութին արգելքը դեռ գործում է։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '835')
   and explanation = $q$Երբ նշանը սահմանում է կայանման արգելք մինչև 16-ը, 16-ին առավոտյան ժամը ութին թույլատրված չէ կայանել, քանի որ արգելքը մինչ այդ պահը դեռ ուժի մեջ է:$q$;
-- lordokami|858 [es]
update public.question_translations set text = $q$¿Cómo advertirá el propósito de efectuar una parada en el carril derecho a los conductores de los vehículos que circulan por detrás del suyo?$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '858')
   and text = $q$¿Cómo advertirá el propósito de efectuar una parada en el carril derecho a los conductores de los vehículos que circualan por detrás del suyo?$q$;
-- lordokami|858 [hy]
update public.question_translations set explanation = $q$Աջ գոտում կանգ առնելու մտադրությունն ազդարարվում է աջ թարթուչի օգտագործմամբ:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '858')
   and explanation = $q$Աջ գոտում կանգ առնելու մտադրությունը ազդարարվում է աջ թարթիչի օգտագործմամբ:$q$;
-- lordokami|871 [es]
update public.question_translations set explanation = $q$No. El carril situado a su izquierda tiene encendido el semáforo de carril con aspa roja, que prohíbe ocuparlo (art. 146 RGC); además, está destinado al sentido contrario. Que la línea sea discontinua no permite invadir un carril cerrado.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '871')
   and explanation = $q$El vehículo rojo no puede atravesar la línea doble discontinua de su izquierda para adelantar, ya que esta marca indica que el sentido contrario está prohibido para él.$q$;
-- lordokami|871 [en]
update public.question_translations set explanation = $q$No. The lane to its left shows a red X on the lane-control signal, which prohibits occupying that lane (Art. 146 RGC); moreover, it is reserved for the opposite direction. The fact that the line is broken does not allow entering a closed lane.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '871')
   and explanation = $q$The red vehicle may not cross the double broken line to its left to overtake, since this marking indicates that the opposite direction is prohibited for it.$q$;
-- lordokami|871 [ru]
update public.question_translations set explanation = $q$Нет. Над полосой слева горит красный косой крест полосного светофора, который запрещает занимать эту полосу (ст. 146 RGC); к тому же она предназначена для встречного направления. То, что линия прерывистая, не разрешает выезжать на закрытую полосу.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '871')
   and explanation = $q$Красный автомобиль не может пересечь двойную прерывистую линию слева для обгона, поскольку эта разметка указывает на то, что выезд на встречное направление для него запрещён.$q$;
-- lordokami|871 [hy]
update public.question_translations set explanation = $q$Ոչ։ Ձախ կողմի գոտու վերևում գոտիական լուսացույցի կարմիր խաչն է վառված, որն արգելում է զբաղեցնել այդ գոտին (RGC, հոդված 146)։ Բացի այդ, այն նախատեսված է հակառակ ուղղության համար։ Գծի ընդհատվող լինելը թույլ չի տալիս մուտք գործել փակ գոտի։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '871')
   and explanation = $q$Կարմիր մեքենան չի կարող հատել իր ձախ կողմի կրկնակի ընդհատվող գիծը առաջ անցնելու համար, քանի որ այս նշագիծը ցույց է տալիս, որ հակառակ ուղղությունն արգելված է նրա համար:$q$;
-- lordokami|880 [es]
update public.question_translations set option_b = $q$El tiempo que tarda en detenerse el vehículo con el freno accionado.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '880')
   and option_b = $q$el tiempo que tarda en detenerse el vehículo con el freno accionado.$q$;
-- lordokami|886 [es]
update public.question_translations set explanation = $q$Los carriles habilitados en sentido contrario al habitual por razones de fluidez solo pueden utilizarlos motocicletas y turismos, no los turismos con remolque. Si se habilitan por obras en la calzada, pueden usarlos todos los vehículos autorizados en la vía en obras, salvo prohibición expresa (art. 41 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '886')
   and explanation = $q$Un turismo con remolque puede circular por un carril abierto en sentido contrario cuando este haya sido habilitado por obras en la calzada.$q$;
-- lordokami|886 [en]
update public.question_translations set explanation = $q$Lanes opened in the direction opposite to normal for reasons of traffic flow may only be used by motorcycles and cars, not by cars towing a trailer. If they are opened due to roadworks, all vehicles authorised on the road under works may use them, unless expressly prohibited (Art. 41 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '886')
   and explanation = $q$A car with a trailer may use a lane opened in the opposite direction when it has been enabled due to roadworks on the carriageway.$q$;
-- lordokami|886 [ru]
update public.question_translations set explanation = $q$Полосами, открытыми для движения в противоположном обычному направлении для обеспечения бесперебойности движения, могут пользоваться только мотоциклы и легковые автомобили, но не легковые автомобили с прицепом. Если полоса открыта из-за дорожных работ, по ней могут двигаться все транспортные средства, допущенные на дорогу с работами, если нет прямого запрета (ст. 41 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '886')
   and explanation = $q$Легковой автомобиль с прицепом может двигаться по полосе, открытой для встречного движения, если она была организована из-за дорожных работ на проезжей части.$q$;
-- lordokami|886 [hy]
update public.question_translations set explanation = $q$Երթևեկության հոսունության նպատակով սովորականից հակառակ ուղղությամբ բացված գոտիներով կարող են շարժվել միայն մոտոցիկլետները և մարդատար ավտոմեքենաները, բայց ոչ կցասայլով մարդատար ավտոմեքենաները։ Եթե գոտին բացվել է ճանապարհային աշխատանքների պատճառով, դրանով կարող են շարժվել բոլոր այն տրանսպորտային միջոցները, որոնց թույլատրված է երթևեկել աշխատանքներ ընթացող ճանապարհով, եթե բացահայտ արգելք չկա (RGC, հոդված 41)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '886')
   and explanation = $q$Կցասայլով մարդատար ավտոմեքենան կարող է շարժվել հակառակ ուղղությամբ բացված գոտով, երբ այն բացվել է երթևեկելի մասի շինարարական աշխատանքների պատճառով:$q$;
-- lordokami|908 [es]
update public.question_translations set explanation = $q$Con lluvia intensa es obligatorio llevar encendido el alumbrado (cruce, largo alcance o antiniebla delantera), pero no la antiniebla trasera. Esta solo debe encenderse en condiciones especialmente desfavorables, como niebla espesa o lluvia muy intensa (art. 106.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '908')
   and explanation = $q$Circulando con lluvia intensa no es obligatorio utilizar la luz antiniebla trasera, salvo que se trate de lluvia muy intensa u otra circunstancia especialmente desfavorable.$q$;
-- lordokami|908 [en]
update public.question_translations set explanation = $q$In heavy rain you must have your lights on (dipped beam, main beam or front fog light), but not the rear fog light. The rear fog light must only be switched on in especially unfavourable conditions, such as thick fog or very heavy rain (Art. 106.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '908')
   and explanation = $q$In heavy rain, using the rear fog light is not compulsory, unless it is very heavy rain or another especially unfavourable circumstance.$q$;
-- lordokami|908 [ru]
update public.question_translations set explanation = $q$При сильном дожде обязательно включать освещение (ближний, дальний свет или передние противотуманные фары), но не заднюю противотуманную фару. Её включают только в особо неблагоприятных условиях, например при густом тумане или очень сильном дожде (ст. 106.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '908')
   and explanation = $q$При движении в условиях сильного дождя использование задней противотуманной фары не обязательно, за исключением случаев очень сильного дождя или других особенно неблагоприятных обстоятельств.$q$;
-- lordokami|908 [hy]
update public.question_translations set explanation = $q$Ուժեղ անձրևի ժամանակ պարտադիր է միացնել լուսավորությունը (մոտակա, հեռահար լույսը կամ առջևի մառախուղային լույսը), բայց ոչ հետևի մառախուղային լույսը։ Այն պետք է միացնել միայն հատկապես անբարենպաստ պայմաններում, օրինակ՝ թանձր մառախուղի կամ շատ ուժեղ անձրևի ժամանակ (RGC, հոդված 106.2)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '908')
   and explanation = $q$Ուժեղ անձրևի ժամանակ շարժվելիս հետևի մառախուղային լույսի օգտագործումը պարտադիր չէ, բացառությամբ շատ ուժեղ անձրևի կամ այլ հատկապես անբարենպաստ հանգամանքների:$q$;
-- lordokami|992 [es]
update public.question_translations set explanation = $q$Sí. El art. 42 RGC no excluye a los turismos con remolque del carril adicional circunstancial; quienes lo utilicen deben circular entre 60 y 80 km/h (o menos si está señalizado) y con, al menos, la luz de cruce encendida de día y de noche.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '992')
   and explanation = $q$Un turismo con remolque tiene permitido circular por un carril adicional.$q$;
-- lordokami|992 [en]
update public.question_translations set explanation = $q$Yes. Art. 42 RGC does not exclude cars towing a trailer from the circumstantial additional lane; those using it must travel between 60 and 80 km/h (or lower if signposted) with at least dipped headlights on, day and night.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '992')
   and explanation = $q$A car with a trailer is allowed to use an additional lane.$q$;
-- lordokami|992 [ru]
update public.question_translations set explanation = $q$Да. Ст. 42 RGC не исключает легковые автомобили с прицепом из числа пользователей дополнительной временной полосы; двигаться по ней нужно со скоростью от 60 до 80 км/ч (или ниже, если так обозначено) и, как минимум, с включённым ближним светом днём и ночью.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '992')
   and explanation = $q$Легковому автомобилю с прицепом разрешено двигаться по дополнительной полосе.$q$;
-- lordokami|992 [hy]
update public.question_translations set explanation = $q$Այո։ RGC-ի 42-րդ հոդվածը կցասայլով մարդատար ավտոմեքենաներին չի բացառում լրացուցիչ ժամանակավոր գոտուց օգտվելուց․ այդ գոտիով շարժվողները պետք է երթևեկեն 60-ից 80 կմ/ժ արագությամբ (կամ ավելի ցածր, եթե այդպես է նշված)՝ ցերեկը և գիշերը միացված առնվազն մոտակա լույսով։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '992')
   and explanation = $q$Կցասայլով մարդատար ավտոմեքենային թույլատրվում է շարժվել լրացուցիչ գոտիով:$q$;
-- rd518-2026|053 [es]
update public.question_translations set explanation = $q$Está prohibido adelantar en los pasos para peatones señalizados y en sus proximidades, sin excepciones (art. 87.1.b RGC). Reducir la velocidad o que no haya peatones en ese momento no levanta la prohibición, que se aplica también en las intersecciones con vías ciclistas y en los pasos a nivel, incluso cuando se adelanta a vehículos de dos ruedas.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '053')
   and explanation = $q$Está prohibido adelantar en los pasos para peatones señalizados y junto a ellos, sin excepciones. Reducir la velocidad o que no haya peatones en ese momento no levanta la prohibición. La misma norma la aplica a los cruces con vías ciclistas y a los pasos a nivel, también para dos ruedas.$q$;
-- rd518-2026|053 [en]
update public.question_translations set explanation = $q$Overtaking is prohibited at marked pedestrian crossings and in their vicinity, with no exceptions (Art. 87.1.b RGC). Slowing down, or the absence of pedestrians at that moment, does not lift the ban, which also applies at intersections with cycle tracks and at level crossings, even when overtaking two-wheeled vehicles.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '053')
   and explanation = $q$Overtaking is prohibited at marked pedestrian crossings and next to them, with no exceptions. Slowing down, or the absence of pedestrians at that moment, does not lift the ban. The same rule applies at cycle-track crossings and level crossings, and also when overtaking two-wheelers.$q$;
-- rd518-2026|053 [ru]
update public.question_translations set explanation = $q$Обгон запрещён на обозначенных пешеходных переходах и вблизи них без исключений (ст. 87.1.b RGC). Малая скорость и отсутствие пешеходов в данный момент запрет не снимают; он действует также на пересечениях с велодорожками и на железнодорожных переездах, в том числе при обгоне двухколёсных транспортных средств.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '053')
   and explanation = $q$Обгон запрещён на обозначенных пешеходных переходах и рядом с ними без исключений. Малая скорость и отсутствие пешеходов в данный момент запрет не снимают. Та же норма действует на пересечениях с велодорожками и на железнодорожных переездах, в том числе при обгоне двухколёсного транспорта.$q$;
-- rd518-2026|053 [hy]
update public.question_translations set explanation = $q$Վազանցումն արգելված է նշված հետիոտնային անցումներում և դրանց մոտակայքում՝ առանց բացառությունների (RGC, հոդված 87.1.b)։ Ցածր արագությունը և տվյալ պահին հետիոտների բացակայությունը արգելքը չեն վերացնում․ այն գործում է նաև հեծանվային ուղիների հետ խաչմերուկներում և երկաթուղային գծանցներում, այդ թվում՝ երկանիվ տրանսպորտային միջոցներին վազանցելիս։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '053')
   and explanation = $q$Վազանցումն արգելված է նշված հետիոտնային անցումներում և դրանց մոտակայքում՝ առանց բացառությունների։ Ցածր արագությունը և տվյալ պահին հետիոտների բացակայությունը արգելքը չեն վերացնում։ Նույն նորմը գործում է հեծանվային ուղիների հետ հատումներում և երկաթուղային գծանցներում, այդ թվում՝ երկանիվ տրանսպորտային միջոցներին վազանցելիս։$q$;

commit;

-- ПРОВЕРКА: должен вернуться 0 строк. Если строки есть — это поля, которые не обновились (в базе уже другой текст).
with expected(src, ref, lang, col, val) as (values
  ($q$lordokami$q$, $q$1091$q$, $q$es$q$, $q$text$q$, $q$La tasa máxima de alcohol para los conductores de autobús es de...$q$),
  ($q$lordokami$q$, $q$1101$q$, $q$es$q$, $q$explanation$q$, $q$Sí. Con un permiso B de más de 3 años de antigüedad se pueden conducir, solo en territorio nacional, las motocicletas que autoriza el permiso A1 (hasta 125 cm³, 11 kW y 0,1 kW/kg), incluidas las que llevan sidecar dentro de esos límites (Art. 4 RGCOND).$q$),
  ($q$lordokami$q$, $q$1101$q$, $q$en$q$, $q$explanation$q$, $q$Yes. With a category B licence held for more than 3 years you may drive, only within national territory, the motorcycles covered by the A1 licence (up to 125 cm³, 11 kW and 0.1 kW/kg), including those with a sidecar within these limits (Art. 4 RGCOND).$q$),
  ($q$lordokami$q$, $q$1101$q$, $q$ru$q$, $q$explanation$q$, $q$Да. С удостоверением категории B стажем более 3 лет можно управлять, только на территории страны, мотоциклами, которые разрешает категория A1 (до 125 см³, 11 кВт и 0,1 кВт/кг), в том числе мотоциклами с коляской в этих пределах (ст. 4 RGCOND).$q$),
  ($q$lordokami$q$, $q$1101$q$, $q$hy$q$, $q$explanation$q$, $q$Այո: 3 տարուց ավելի հնություն ունեցող B կարգի իրավունքով կարելի է, միայն երկրի տարածքում, վարել այն մոտոցիկլետները, որոնք թույլատրում է A1 կարգը (մինչև 125 սմ³, 11 կՎտ և 0,1 կՎտ/կգ), այդ թվում՝ այդ սահմաններում գտնվող կողային կցասայլակով մոտոցիկլետները (RGCOND-ի 4-րդ հոդված):$q$),
  ($q$lordokami$q$, $q$1143$q$, $q$es$q$, $q$option_c$q$, $q$En la parte más alta posible del vehículo inmovilizado, garantizando su máxima visibilidad.$q$),
  ($q$lordokami$q$, $q$1157$q$, $q$es$q$, $q$option_b$q$, $q$Sí, pero debo encender la luz de emergencia.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$es$q$, $q$text$q$, $q$En vías interurbanas, ¿están exentos los ciclistas de llevar casco en condiciones extremas de calor?$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$es$q$, $q$option_a$q$, $q$Sí.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$es$q$, $q$option_b$q$, $q$Sí, y también en rampas ascendentes prolongadas.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$es$q$, $q$option_c$q$, $q$No, deben llevarlo siempre.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$es$q$, $q$explanation$q$, $q$No. Desde el 1 de octubre de 2026 (RD 518/2026) se han suprimido las exenciones: el casco es obligatorio para los ciclistas en vías interurbanas, y en todo tipo de vías para los menores de 16 años y para quienes circulan en bicicleta por su actividad profesional (Art. 118.2 RGC).$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$en$q$, $q$text$q$, $q$On interurban roads, are cyclists exempt from wearing a helmet in extreme heat?$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$en$q$, $q$option_a$q$, $q$Yes.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$en$q$, $q$option_b$q$, $q$Yes, and also on long uphill gradients.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$en$q$, $q$option_c$q$, $q$No, they must always wear it.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$en$q$, $q$explanation$q$, $q$No. Since 1 October 2026 (RD 518/2026) the exemptions have been abolished: a helmet is compulsory for cyclists on interurban roads, and on all roads for under-16s and for those who cycle as part of their work (Art. 118.2 RGC).$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$ru$q$, $q$text$q$, $q$Освобождаются ли велосипедисты на загородных дорогах от обязательного шлема в условиях экстремальной жары?$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$ru$q$, $q$option_a$q$, $q$Да.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$ru$q$, $q$option_b$q$, $q$Да, а также на длительных подъёмах.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$ru$q$, $q$option_c$q$, $q$Нет, шлем обязателен всегда.$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. С 1 октября 2026 года (RD 518/2026) исключения отменены: шлем обязателен для велосипедистов на загородных дорогах, а на любых дорогах — для лиц младше 16 лет и для тех, кто ездит на велосипеде в рамках профессиональной деятельности (ст. 118.2 RGC).$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$hy$q$, $q$text$q$, $q$Միջքաղաքային ճանապարհներին հեծանվորդներն ազատվա՞ծ են սաղավարտ կրելուց չափազանց շոգ պայմաններում:$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$hy$q$, $q$option_a$q$, $q$Այո:$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$hy$q$, $q$option_b$q$, $q$Այո, ինչպես նաև երկար վերելքներին:$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$hy$q$, $q$option_c$q$, $q$Ոչ, այն պետք է կրել միշտ:$q$),
  ($q$lordokami$q$, $q$1185$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ: 2026 թվականի հոկտեմբերի 1-ից (RD 518/2026) բացառությունները վերացվել են. սաղավարտը պարտադիր է հեծանվորդների համար միջքաղաքային ճանապարհներին, իսկ բոլոր ճանապարհներին՝ 16 տարեկանից փոքրերի և մասնագիտական գործունեության ընթացքում հեծանիվ վարողների համար (RGC-ի 118.2 հոդված):$q$),
  ($q$lordokami$q$, $q$1230$q$, $q$es$q$, $q$explanation$q$, $q$Sí. Con niebla densa o lluvia intensa es obligatorio el alumbrado, y el Art. 106.2 RGC permite usar la luz antiniebla delantera o la de corto o largo alcance; aun así, es aconsejable la luz de cruce, porque la de largo alcance se refleja en la niebla o la lluvia y reduce la visibilidad.$q$),
  ($q$lordokami$q$, $q$1230$q$, $q$en$q$, $q$explanation$q$, $q$Yes. In dense fog or heavy rain lights are compulsory, and Art. 106.2 RGC allows the front fog light or the low or high beams; even so, low beams are advisable, because high beams reflect off the fog or rain and reduce visibility.$q$),
  ($q$lordokami$q$, $q$1230$q$, $q$ru$q$, $q$explanation$q$, $q$Да. При густом тумане или сильном дожде освещение обязательно, и ст. 106.2 RGC разрешает использовать передние противотуманные фары, ближний или дальний свет; тем не менее рекомендуется ближний свет, так как дальний отражается от тумана или дождя и ухудшает видимость.$q$),
  ($q$lordokami$q$, $q$1230$q$, $q$hy$q$, $q$explanation$q$, $q$Այո: Խիտ մառախուղի կամ ուժեղ անձրևի դեպքում լուսավորությունը պարտադիր է, և RGC-ի 106.2 հոդվածը թույլ է տալիս օգտագործել առջևի հակամառախուղային լույսը, կարճ կամ հեռահար լույսը: Այնուամենայնիվ, խորհուրդ է տրվում կարճ լույսը, քանի որ հեռահար լույսն անդրադառնում է մառախուղից կամ անձրևից և վատթարացնում տեսանելիությունը:$q$),
  ($q$lordokami$q$, $q$124$q$, $q$es$q$, $q$explanation$q$, $q$Como regla general, la marca longitudinal continua no se puede atravesar ni circular sobre ella (Anexo I RGC, M-2.1 a M-2.3), tampoco para cambiar de dirección ni aunque la calzada sea de sentido único. Solo existen excepciones concretas, como rebasar un vehículo inmovilizado o adelantar a ciclistas sin peligro (Art. 88.2 RGC).$q$),
  ($q$lordokami$q$, $q$124$q$, $q$en$q$, $q$explanation$q$, $q$As a general rule, a solid longitudinal line may not be crossed or driven on (RGC Annex I, M-2.1 to M-2.3), neither to change direction nor on a one-way road. There are only specific exceptions, such as passing an immobilised vehicle or overtaking cyclists when it is safe (Art. 88.2 RGC).$q$),
  ($q$lordokami$q$, $q$124$q$, $q$ru$q$, $q$explanation$q$, $q$Как общее правило, сплошную продольную линию нельзя пересекать и ехать по ней (Приложение I RGC, M-2.1–M-2.3) — ни для поворота, ни на дороге с односторонним движением. Есть лишь конкретные исключения, например объезд неподвижного транспортного средства или обгон велосипедистов при отсутствии опасности (ст. 88.2 RGC).$q$),
  ($q$lordokami$q$, $q$124$q$, $q$hy$q$, $q$explanation$q$, $q$Որպես ընդհանուր կանոն՝ երկայնական անընդհատ գիծը չի կարելի հատել կամ դրա վրայով երթևեկել (RGC-ի I հավելված, M-2.1–M-2.3), ո՛չ ուղղությունը փոխելու համար, ո՛չ էլ միակողմանի երթևեկությամբ ճանապարհին: Կան միայն որոշակի բացառություններ, օրինակ՝ անշարժացված տրանսպորտային միջոցը շրջանցելը կամ հեծանվորդներին առանց վտանգի առաջ անցնելը (RGC-ի 88.2 հոդված):$q$),
  ($q$lordokami$q$, $q$1267$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal (R-106) prohíbe la entrada a todos los vehículos destinados al transporte de mercancías; no se limita a los que transportan mercancías peligrosas.$q$),
  ($q$lordokami$q$, $q$1267$q$, $q$en$q$, $q$explanation$q$, $q$This sign (R-106) prohibits entry to all vehicles intended for goods transport, not only those carrying dangerous goods.$q$),
  ($q$lordokami$q$, $q$1267$q$, $q$ru$q$, $q$explanation$q$, $q$Этот знак (R-106) запрещает въезд всем транспортным средствам, предназначенным для перевозки грузов, а не только перевозящим опасные грузы.$q$),
  ($q$lordokami$q$, $q$1267$q$, $q$hy$q$, $q$explanation$q$, $q$Այս նշանը (R-106) արգելում է մուտքը ապրանքների փոխադրման համար նախատեսված բոլոր մեքենաներին, ոչ միայն վտանգավոր ապրանքներ փոխադրողներին:$q$),
  ($q$lordokami$q$, $q$1291$q$, $q$es$q$, $q$explanation$q$, $q$No. Aunque las glorietas son intersecciones, el Art. 87.1.c) RGC exceptúa expresamente de la prohibición de adelantar en intersecciones las plazas de circulación giratoria o glorietas.$q$),
  ($q$lordokami$q$, $q$1291$q$, $q$en$q$, $q$explanation$q$, $q$No. Although roundabouts are intersections, Art. 87.1.c) RGC expressly exempts roundabouts from the ban on overtaking at intersections.$q$),
  ($q$lordokami$q$, $q$1291$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Хотя кольцевые развязки являются перекрёстками, ст. 87.1.c) RGC прямо исключает их из запрета на обгон на перекрёстках.$q$),
  ($q$lordokami$q$, $q$1291$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ: Թեև շրջանաձև հանգույցները խաչմերուկներ են, RGC-ի 87.1.c) հոդվածը դրանք հստակորեն բացառում է խաչմերուկներում առաջ անցնելու արգելքից:$q$),
  ($q$lordokami$q$, $q$1333$q$, $q$es$q$, $q$explanation$q$, $q$En un paso estrecho, esta señal (R-5) indica al conductor que la encuentra que tienen prioridad los vehículos que vienen en sentido contrario, por lo que debe cederles el paso (Art. 61.2 RGC).$q$),
  ($q$lordokami$q$, $q$1333$q$, $q$en$q$, $q$explanation$q$, $q$At a narrow passage, this sign (R-5) tells the driver who faces it that oncoming vehicles have priority, so they must give way to them (Art. 61.2 RGC).$q$),
  ($q$lordokami$q$, $q$1333$q$, $q$ru$q$, $q$explanation$q$, $q$На узком участке этот знак (R-5) указывает водителю, перед которым он установлен, что преимущество имеют встречные транспортные средства, поэтому он должен уступить им дорогу (ст. 61.2 RGC).$q$),
  ($q$lordokami$q$, $q$1333$q$, $q$hy$q$, $q$explanation$q$, $q$Նեղ անցումում այս նշանը (R-5) ցույց է տալիս իրեն հանդիպած վարորդին, որ առաջնահերթություն ունեն հակառակ ուղղությամբ եկող տրանսպորտային միջոցները, ուստի նա պետք է զիջի նրանց ճանապարհը (RGC-ի 61.2 հոդված):$q$),
  ($q$lordokami$q$, $q$1347$q$, $q$es$q$, $q$explanation$q$, $q$Está prohibido parar en los túneles, pasos inferiores y tramos de vías afectados por la señal «Túnel» (art. 94.1.a RGC). En curvas y cambios de rasante solo está prohibido si son de visibilidad reducida, y en las vías interurbanas no existe una prohibición general.$q$),
  ($q$lordokami$q$, $q$1347$q$, $q$en$q$, $q$explanation$q$, $q$Stopping is prohibited in tunnels, underpasses and stretches of road covered by the «Tunnel» sign (Art. 94.1.a RGC). On bends and crests it is only prohibited when visibility is reduced, and there is no general ban on interurban roads.$q$),
  ($q$lordokami$q$, $q$1347$q$, $q$ru$q$, $q$explanation$q$, $q$Остановка запрещена в туннелях, подземных проездах и на участках дорог, где действует знак «Туннель» (ст. 94.1.a RGC). На поворотах и переломах профиля она запрещена только при ограниченной видимости, а на загородных дорогах общего запрета нет.$q$),
  ($q$lordokami$q$, $q$1347$q$, $q$hy$q$, $q$explanation$q$, $q$Արգելվում է կանգնել թունելներում, ստորգետնյա անցումներում և «Թունել» նշանով նշված ճանապարհահատվածներում (RGC, հոդված 94.1.a)։ Ոլորաններում և պրոֆիլի փոփոխության հատվածներում կանգառն արգելված է միայն սահմանափակ տեսանելիության դեպքում, իսկ միջքաղաքային ճանապարհներում ընդհանուր արգելք չկա։$q$),
  ($q$lordokami$q$, $q$1441$q$, $q$es$q$, $q$explanation$q$, $q$Cuando un agente, desde un vehículo policial, indica al conductor que le precede que se detenga, este debe parar en el lado derecho, delante del vehículo policial, en un lugar donde no genere riesgos, y seguir las instrucciones del agente, permaneciendo por seguridad en el interior del vehículo (anexo I, 1.2 RGC). No debe inmovilizarlo de inmediato en cualquier lugar.$q$),
  ($q$lordokami$q$, $q$1441$q$, $q$en$q$, $q$explanation$q$, $q$When an officer in a police vehicle signals the driver ahead to stop, that driver must stop on the right-hand side, in front of the police vehicle, at a place where no danger is created, and follow the officer's instructions, staying inside the vehicle for safety (Annex I, 1.2 RGC). The vehicle must not be stopped immediately just anywhere.$q$),
  ($q$lordokami$q$, $q$1441$q$, $q$ru$q$, $q$explanation$q$, $q$Когда сотрудник из полицейского автомобиля требует от водителя впереди остановиться, тот должен остановиться у правого края, впереди полицейского автомобиля, в месте, где это не создаёт опасности, и выполнять указания сотрудника, оставаясь из соображений безопасности внутри автомобиля (прил. I, п. 1.2 RGC). Останавливаться немедленно где попало нельзя.$q$),
  ($q$lordokami$q$, $q$1441$q$, $q$hy$q$, $q$explanation$q$, $q$Երբ ոստիկանական մեքենայից աշխատակիցը առջևից գնացող վարորդին ցույց է տալիս կանգնել, վերջինս պետք է կանգնի աջ կողմում՝ ոստիկանական մեքենայի առջև, այնպիսի վայրում, որտեղ վտանգ չի ստեղծում, և հետևի աշխատակցի ցուցումներին՝ անվտանգության նկատառումով մնալով մեքենայի ներսում (RGC, հավելված I, 1.2)։ Չի կարելի կանգ առնել անմիջապես ցանկացած տեղում։$q$),
  ($q$lordokami$q$, $q$1501$q$, $q$es$q$, $q$explanation$q$, $q$La señal triangular con una barrera (P-7) advierte de la proximidad de un paso a nivel con barreras, y el poste con franjas rojas oblicuas es un cartelón de aproximación que indica que el paso se acerca. La cruz de San Andrés, en cambio, señala la situación de un paso a nivel sin barreras.$q$),
  ($q$lordokami$q$, $q$1501$q$, $q$en$q$, $q$explanation$q$, $q$The triangular sign showing a barrier (P-7) warns of an approaching level crossing with barriers, and the post with oblique red stripes is an approach countdown marker showing that the crossing is getting closer. The St Andrew's cross, by contrast, marks the location of a level crossing without barriers.$q$),
  ($q$lordokami$q$, $q$1501$q$, $q$ru$q$, $q$explanation$q$, $q$Треугольный знак с изображением шлагбаума (P-7) предупреждает о приближении железнодорожного переезда со шлагбаумом, а столбик с красными наклонными полосами — сигнальный знак приближения к переезду. Андреевский крест, напротив, обозначает место переезда без шлагбаума.$q$),
  ($q$lordokami$q$, $q$1501$q$, $q$hy$q$, $q$explanation$q$, $q$Արգելապատնեշի պատկերով եռանկյունաձև նշանը (P-7) զգուշացնում է արգելապատնեշով երկաթուղային գծանցման մոտենալու մասին, իսկ կարմիր թեք շերտերով սյունը մոտեցման ցուցանակ է, որը ցույց է տալիս, որ գծանցումը մոտենում է։ Սուրբ Անդրեասի խաչը, ընդհակառակը, նշում է առանց արգելապատնեշի գծանցման գտնվելու վայրը։$q$),
  ($q$lordokami$q$, $q$1517$q$, $q$es$q$, $q$explanation$q$, $q$Sí. Los vehículos especiales, como el tractor, con M.M.A. no superior a 3.500 kg deben circular por el arcén de su derecha si es transitable y suficiente; si no lo es, por la parte imprescindible de la calzada (art. 36.1 RGC).$q$),
  ($q$lordokami$q$, $q$1517$q$, $q$en$q$, $q$explanation$q$, $q$Yes. Special vehicles such as tractors with an MAM not exceeding 3,500 kg must travel on the right-hand shoulder if it is passable and wide enough; otherwise, on the essential part of the carriageway (Art. 36.1 RGC).$q$),
  ($q$lordokami$q$, $q$1517$q$, $q$ru$q$, $q$explanation$q$, $q$Да. Специальные транспортные средства, например трактор, с ММА не более 3500 кг должны двигаться по правой обочине, если она проезжая и достаточна; если нет — по минимально необходимой части проезжей части (ст. 36.1 RGC).$q$),
  ($q$lordokami$q$, $q$1517$q$, $q$hy$q$, $q$explanation$q$, $q$Այո։ 3500 կգ-ը չգերազանցող առավելագույն թույլատրելի զանգվածով հատուկ տրանսպորտային միջոցները, օրինակ՝ տրակտորը, պետք է երթևեկեն աջ կողմի եզրագոտիով, եթե այն անցանելի է և բավարար, իսկ հակառակ դեպքում՝ երթևեկելի մասի անհրաժեշտ նվազագույն հատվածով (RGC, հոդված 36.1)։$q$),
  ($q$lordokami$q$, $q$155865$q$, $q$es$q$, $q$text$q$, $q$Circula con su turismo por una vía que se cruza con un carril-bici; ¿debe ceder el paso a los ciclistas?$q$),
  ($q$lordokami$q$, $q$155865$q$, $q$es$q$, $q$option_a$q$, $q$No. Los ciclistas no tienen prioridad de paso frente a los vehículos de motor.$q$),
  ($q$lordokami$q$, $q$155871$q$, $q$es$q$, $q$text$q$, $q$¿De qué advierte la señal luminosa de color amarillo auto, visible desde todas las direcciones, que lleva el tractor agrícola en su parte superior?$q$),
  ($q$lordokami$q$, $q$155871$q$, $q$es$q$, $q$option_c$q$, $q$De que circula en servicio urgente.$q$),
  ($q$lordokami$q$, $q$155872$q$, $q$es$q$, $q$explanation$q$, $q$Es una señal de transitabilidad en tramo o puerto de montaña: la casilla del turismo no muestra ninguna indicación (ni «cerrado» ni exigencia de cadenas), por lo que no existe restricción alguna para los turismos.$q$),
  ($q$lordokami$q$, $q$155872$q$, $q$en$q$, $q$explanation$q$, $q$This is a mountain pass or road section passability sign: the passenger-car box shows no indication (neither «closed» nor a chains requirement), so there is no restriction for passenger cars.$q$),
  ($q$lordokami$q$, $q$155872$q$, $q$ru$q$, $q$explanation$q$, $q$Это знак проходимости участка или горного перевала: в ячейке легкового автомобиля нет никакой отметки (ни «закрыто», ни требования цепей), поэтому для легковых автомобилей ограничений нет.$q$),
  ($q$lordokami$q$, $q$155872$q$, $q$hy$q$, $q$explanation$q$, $q$Սա լեռնային հատվածի կամ լեռնանցքի անցանելիության նշան է։ Մարդատար ավտոմեքենայի վանդակում որևէ նշում չկա (ոչ «փակ է», ոչ շղթաների պահանջ), հետևաբար մարդատար ավտոմեքենաների համար որևէ սահմանափակում չկա։$q$),
  ($q$lordokami$q$, $q$155883$q$, $q$es$q$, $q$explanation$q$, $q$No. La señal R-112 prohíbe la entrada a vehículos de motor con remolque que no sea un semirremolque o un remolque de un solo eje, por lo que un turismo con un remolque de un solo eje no está afectado.$q$),
  ($q$lordokami$q$, $q$155883$q$, $q$en$q$, $q$explanation$q$, $q$No. Sign R-112 prohibits entry to motor vehicles towing a trailer other than a semi-trailer or a single-axle trailer, so a car with a single-axle trailer is not affected.$q$),
  ($q$lordokami$q$, $q$155883$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Знак R-112 запрещает въезд механическим транспортным средствам с прицепом, если это не полуприцеп и не одноосный прицеп, поэтому на легковой автомобиль с одноосным прицепом он не распространяется.$q$),
  ($q$lordokami$q$, $q$155883$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ R-112 նշանն արգելում է մուտքը կցասայլով շարժիչային տրանսպորտային միջոցներին, եթե կցասայլը կիսակցասայլ կամ մեկ առանցքով կցասայլ չէ, հետևաբար մեկ առանցքով կցասայլով մարդատար ավտոմեքենայի վրա այն չի տարածվում։$q$),
  ($q$lordokami$q$, $q$155893$q$, $q$es$q$, $q$option_a$q$, $q$Ser eléctricos puros de batería, incluidos con autonomía extendida o eléctricos híbridos enchufables con autonomía mínima de 40 km o pila de combustible.$q$),
  ($q$lordokami$q$, $q$155936$q$, $q$es$q$, $q$option_b$q$, $q$Eléctricos puros de batería, también los de autonomía extendida, eléctricos híbridos enchufables con autonomía mínima de 40 km, entre otros.$q$),
  ($q$lordokami$q$, $q$155976$q$, $q$es$q$, $q$option_a$q$, $q$Reducir la velocidad a 60 km/h.$q$),
  ($q$lordokami$q$, $q$155991$q$, $q$es$q$, $q$option_c$q$, $q$Mantener el interior del vehículo adecuadamente ventilado.$q$),
  ($q$lordokami$q$, $q$155992$q$, $q$es$q$, $q$text$q$, $q$En general, un conductor que sufre un trastorno depresivo…$q$),
  ($q$lordokami$q$, $q$156$q$, $q$es$q$, $q$option_a$q$, $q$“EBD o Aviso de frenada de emergencia” y “LDW o Aviso de cambio involuntario de carril”.$q$),
  ($q$lordokami$q$, $q$156$q$, $q$es$q$, $q$option_b$q$, $q$“ISA o Control de velocidad adaptativo” y “RCTA o Alerta de tráfico cruzado”.$q$),
  ($q$lordokami$q$, $q$156$q$, $q$es$q$, $q$option_c$q$, $q$“AEBS o Sistema de frenado de emergencia” y “Hill Holder o Sistema de salida en pendiente”.$q$),
  ($q$lordokami$q$, $q$1566$q$, $q$es$q$, $q$explanation$q$, $q$La señal R-5 «Prioridad en sentido contrario» prohíbe entrar en el paso estrecho mientras no se pueda atravesar sin obligar a detenerse a quienes circulan en sentido contrario, por lo que la preferencia la tiene el otro turismo. La regla del vehículo con mayor dificultad de maniobra (art. 60 RGC) solo se aplica cuando no hay señalización.$q$),
  ($q$lordokami$q$, $q$1566$q$, $q$en$q$, $q$explanation$q$, $q$Sign R-5 "Priority for oncoming traffic" forbids entering the narrow passage unless you can get through without forcing oncoming vehicles to stop, so the other car has priority. The rule giving priority to the vehicle with greater difficulty manoeuvring (Art. 60 RGC) only applies when there are no signs.$q$),
  ($q$lordokami$q$, $q$1566$q$, $q$ru$q$, $q$explanation$q$, $q$Знак R-5 «Преимущество встречного движения» запрещает въезжать на узкий участок, если нельзя проехать его, не вынуждая встречных остановиться, поэтому преимущество у другого легкового автомобиля. Правило о преимуществе транспортного средства, которому манёвр даётся сложнее (ст. 60 RGC), применяется только при отсутствии знаков.$q$),
  ($q$lordokami$q$, $q$1566$q$, $q$hy$q$, $q$explanation$q$, $q$R-5 «Հանդիպակաց երթևեկության առաջնահերթություն» նշանն արգելում է մտնել նեղ անցում, եթե հնարավոր չէ այն անցնել առանց հանդիպակաց ուղղությամբ շարժվողներին կանգնեցնելու, ուստի առաջնահերթությունը մյուս մարդատար ավտոմեքենայինն է։ Մանևրելու ավելի մեծ դժվարություն ունեցող տրանսպորտային միջոցի առաջնահերթության կանոնը (RGC, հոդված 60) կիրառվում է միայն նշանների բացակայության դեպքում։$q$),
  ($q$lordokami$q$, $q$1664$q$, $q$es$q$, $q$explanation$q$, $q$Al adelantar a un ciclomotor, tanto en vía urbana como interurbana, debe ocuparse parte o la totalidad del carril contiguo y guardar una separación lateral de al menos 1,5 metros (art. 85.4 RGC).$q$),
  ($q$lordokami$q$, $q$1664$q$, $q$en$q$, $q$explanation$q$, $q$When overtaking a moped, on both urban and interurban roads, you must occupy part or all of the adjoining lane and leave a lateral gap of at least 1.5 metres (Art. 85.4 RGC).$q$),
  ($q$lordokami$q$, $q$1664$q$, $q$ru$q$, $q$explanation$q$, $q$При обгоне мопеда как в населённом пункте, так и за его пределами нужно частично или полностью занять соседнюю полосу и соблюдать боковой интервал не менее 1,5 метра (ст. 85.4 RGC).$q$),
  ($q$lordokami$q$, $q$1664$q$, $q$hy$q$, $q$explanation$q$, $q$Մոպեդին առաջանցելիս, ինչպես քաղաքային, այնպես էլ միջքաղաքային ճանապարհին, պետք է մասամբ կամ ամբողջությամբ զբաղեցնել հարակից գոտին և պահպանել առնվազն 1,5 մետր կողային հեռավորություն (RGC, հոդված 85.4)։$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$es$q$, $q$option_b$q$, $q$cuando presentan desgastes irregulares, cortes, grietas o deformaciones, o si el dibujo tiene menos de 1,6 milímetros de profundidad.$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$es$q$, $q$explanation$q$, $q$Los neumáticos deben cambiarse cuando presentan desgastes irregulares, cortes, grietas o deformaciones, o cuando la profundidad del dibujo es inferior a 1,6 mm; no existe un plazo fijo de años (Reglamento General de Vehículos, Anexo VII).$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$en$q$, $q$option_b$q$, $q$when they show irregular wear, cuts, cracks or deformations, or when the tread is less than 1.6 millimetres deep.$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$en$q$, $q$explanation$q$, $q$Tyres must be replaced when they show irregular wear, cuts, cracks or deformations, or when the tread depth is below 1.6 mm; there is no fixed age limit in years (General Vehicle Regulations, Annex VII).$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$ru$q$, $q$option_b$q$, $q$когда на них есть неравномерный износ, порезы, трещины или деформации, либо глубина протектора менее 1,6 миллиметра.$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$ru$q$, $q$explanation$q$, $q$Шины нужно менять при неравномерном износе, порезах, трещинах или деформациях, а также когда глубина протектора меньше 1,6 мм; фиксированного срока службы в годах правила не устанавливают (Общий регламент по транспортным средствам, приложение VII).$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$hy$q$, $q$option_b$q$, $q$երբ ունեն անհավասարաչափ մաշվածություն, կտրվածքներ, ճաքեր կամ դեֆորմացիաներ, կամ նախշի խորությունը 1,6 միլիմետրից պակաս է:$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$hy$q$, $q$explanation$q$, $q$Անվադողերը պետք է փոխել անհավասարաչափ մաշվածության, կտրվածքների, ճաքերի կամ դեֆորմացիաների դեպքում, ինչպես նաև երբ նախշի խորությունը 1,6 մմ-ից պակաս է. տարիներով որոշված ֆիքսված ժամկետ նախատեսված չէ (Տրանսպորտային միջոցների ընդհանուր կանոնակարգ, VII հավելված):$q$),
  ($q$lordokami$q$, $q$1702$q$, $q$es$q$, $q$explanation$q$, $q$En una carretera convencional como esta, el límite genérico para turismos es de 90 km/h (art. 48 RGC). Desde 2019 no existe incremento de velocidad para adelantar (art. 51 RGC derogado), así que el límite es 90 km/h tanto si se adelanta como si no.$q$),
  ($q$lordokami$q$, $q$1702$q$, $q$en$q$, $q$explanation$q$, $q$On a conventional road like this one, the generic limit for cars is 90 km/h (Art. 48 RGC). Since 2019 there has been no speed increase for overtaking (Art. 51 RGC repealed), so the limit is 90 km/h whether you overtake or not.$q$),
  ($q$lordokami$q$, $q$1702$q$, $q$ru$q$, $q$explanation$q$, $q$На обычной дороге, как эта, общий лимит для легковых автомобилей — 90 км/ч (ст. 48 RGC). С 2019 года надбавки к скорости при обгоне нет (ст. 51 RGC отменена), поэтому лимит 90 км/ч и при обгоне, и без него.$q$),
  ($q$lordokami$q$, $q$1702$q$, $q$hy$q$, $q$explanation$q$, $q$Այսպիսի սովորական ճանապարհին մարդատար ավտոմեքենաների համար ընդհանուր սահմանաչափը 90 կմ/ժ է (RGC, հոդված 48)։ 2019 թվականից առաջանցման համար արագության հավելում չկա (RGC-ի 51-րդ հոդվածն ուժը կորցրել է), ուստի սահմանաչափը 90 կմ/ժ է՝ անկախ առաջանցումից։$q$),
  ($q$lordokami$q$, $q$1758$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal prohíbe estacionar durante la segunda quincena del mes (días 16 a 31). Por tanto, se puede estacionar en la primera quincena, desde las 9 h del día 1 hasta las 9 h del día 16.$q$),
  ($q$lordokami$q$, $q$1758$q$, $q$en$q$, $q$explanation$q$, $q$This sign prohibits parking during the second half of the month (days 16 to 31). You may therefore park during the first half, from 9 a.m. on the 1st until 9 a.m. on the 16th.$q$),
  ($q$lordokami$q$, $q$1758$q$, $q$ru$q$, $q$explanation$q$, $q$Этот знак запрещает стоянку во второй половине месяца (с 16-го по 31-е число). Следовательно, стоять можно в первой половине месяца: с 9 часов 1-го числа до 9 часов 16-го числа.$q$),
  ($q$lordokami$q$, $q$1758$q$, $q$hy$q$, $q$explanation$q$, $q$Այս նշանն արգելում է կայանելը ամսվա երկրորդ կեսին (16-ից 31-ը)։ Հետևաբար կարելի է կայանել ամսվա առաջին կեսին՝ 1-ի ժամը 9-ից մինչև 16-ի ժամը 9-ը։$q$),
  ($q$lordokami$q$, $q$1769$q$, $q$es$q$, $q$option_a$q$, $q$Lentamente, pero con la marcha más larga posible.$q$),
  ($q$lordokami$q$, $q$1769$q$, $q$hy$q$, $q$explanation$q$, $q$Ճանապարհին ձյան դեպքում պետք է շարժվել դանդաղ, բայց հնարավորինս բարձր փոխանցումով՝ ուժը սահուն փոխանցելու և անիվների սահքից խուսափելու համար։$q$),
  ($q$lordokami$q$, $q$1841$q$, $q$es$q$, $q$text$q$, $q$¿Qué significa esta señal?$q$),
  ($q$lordokami$q$, $q$1898$q$, $q$es$q$, $q$option_c$q$, $q$No, si la conducción es en vías interurbanas.$q$),
  ($q$lordokami$q$, $q$1903$q$, $q$es$q$, $q$explanation$q$, $q$La señal de velocidad máxima de 10 km/h colocada junto a la de calle residencial prohíbe superar esa velocidad, y en esta zona los peatones tienen prioridad sobre los vehículos. Sin esa señal, el límite genérico en vías de plataforma única sería de 20 km/h (art. 50.1.a RGC).$q$),
  ($q$lordokami$q$, $q$1903$q$, $q$en$q$, $q$explanation$q$, $q$The 10 km/h speed-limit sign placed with the residential-street sign prohibits exceeding that speed, and in this zone pedestrians have priority over vehicles. Without that sign, the generic limit on single-level streets would be 20 km/h (Art. 50.1.a RGC).$q$),
  ($q$lordokami$q$, $q$1903$q$, $q$ru$q$, $q$explanation$q$, $q$Знак ограничения скорости 10 км/ч, установленный вместе со знаком жилой зоны, запрещает превышать эту скорость, а пешеходы в этой зоне имеют преимущество перед транспортными средствами. Без этого знака общий лимит на улицах с единым уровнем проезжей части и тротуара был бы 20 км/ч (ст. 50.1.a RGC).$q$),
  ($q$lordokami$q$, $q$1903$q$, $q$hy$q$, $q$explanation$q$, $q$Բնակելի փողոցի նշանի հետ տեղադրված 10 կմ/ժ առավելագույն արագության նշանն արգելում է գերազանցել այդ արագությունը, իսկ այս գոտում հետիոտներն առաջնահերթություն ունեն տրանսպորտային միջոցների նկատմամբ։ Առանց այդ նշանի՝ երթևեկելի մասի և մայթի միասնական մակերևույթ ունեցող փողոցներում ընդհանուր սահմանաչափը կլիներ 20 կմ/ժ (RGC, հոդված 50.1.a)։$q$),
  ($q$lordokami$q$, $q$1983$q$, $q$es$q$, $q$explanation$q$, $q$Fuera de autopistas y autovías, la velocidad mínima es la mitad de la genérica de la vía (art. 49.1 RGC). En esta carretera convencional la genérica para turismos es de 90 km/h, por lo que la mínima es de 45 km/h.$q$),
  ($q$lordokami$q$, $q$1983$q$, $q$en$q$, $q$explanation$q$, $q$Except on motorways and dual carriageways, the minimum speed is half the road's generic limit (Art. 49.1 RGC). On this conventional road the generic limit for cars is 90 km/h, so the minimum is 45 km/h.$q$),
  ($q$lordokami$q$, $q$1983$q$, $q$ru$q$, $q$explanation$q$, $q$Вне автомагистралей и скоростных дорог минимальная скорость равна половине общего лимита дороги (ст. 49.1 RGC). На этой обычной дороге общий лимит для легковых автомобилей — 90 км/ч, значит, минимальная скорость — 45 км/ч.$q$),
  ($q$lordokami$q$, $q$1983$q$, $q$hy$q$, $q$explanation$q$, $q$Ավտոմայրուղիներից և արագընթաց ճանապարհներից դուրս նվազագույն արագությունը ճանապարհի ընդհանուր սահմանաչափի կեսն է (RGC, հոդված 49.1)։ Այս սովորական ճանապարհին մարդատար ավտոմեքենաների համար ընդհանուր սահմանաչափը 90 կմ/ժ է, ուստի նվազագույնը 45 կմ/ժ է։$q$),
  ($q$lordokami$q$, $q$2198$q$, $q$es$q$, $q$explanation$q$, $q$En vías urbanas de un único carril por sentido el límite genérico es 30 km/h, pero el Ayuntamiento puede elevarlo hasta 50 km/h con señalización específica (Art. 50 RGC). Como en la imagen hay una señal de 50, la velocidad máxima es 50 km/h.$q$),
  ($q$lordokami$q$, $q$2198$q$, $q$en$q$, $q$explanation$q$, $q$On urban roads with a single lane per direction the general limit is 30 km/h, but the local council may raise it to 50 km/h with specific signage (Art. 50 RGC). Since the image shows a 50 sign, the maximum speed is 50 km/h.$q$),
  ($q$lordokami$q$, $q$2198$q$, $q$ru$q$, $q$explanation$q$, $q$На городских дорогах с одной полосой в каждом направлении общий лимит — 30 км/ч, но муниципалитет может повысить его до 50 км/ч специальным знаком (ст. 50 RGC). Поскольку на изображении установлен знак 50, максимальная скорость — 50 км/ч.$q$),
  ($q$lordokami$q$, $q$2198$q$, $q$hy$q$, $q$explanation$q$, $q$Յուրաքանչյուր ուղղությամբ մեկ գոտի ունեցող քաղաքային ճանապարհներում ընդհանուր սահմանաչափը 30 կմ/ժ է, սակայն քաղաքապետարանը կարող է այն բարձրացնել մինչև 50 կմ/ժ՝ հատուկ նշանով (RGC, հոդված 50)։ Քանի որ նկարում տեղադրված է 50-ի նշան, առավելագույն արագությունը 50 կմ/ժ է։$q$),
  ($q$lordokami$q$, $q$2299$q$, $q$es$q$, $q$text$q$, $q$¿Cuál será la velocidad máxima si circulamos con un vehículo mixto adaptable por una carretera convencional?$q$),
  ($q$lordokami$q$, $q$236$q$, $q$es$q$, $q$option_a$q$, $q$Solamente con el panel de franjas oblicuas rojas y blancas.$q$),
  ($q$lordokami$q$, $q$236$q$, $q$hy$q$, $q$option_a$q$, $q$Միայն կարմիր և սպիտակ շեղ շերտավոր վահանակով։$q$),
  ($q$lordokami$q$, $q$2372$q$, $q$es$q$, $q$text$q$, $q$Un niño menor de 10 años, ¿podrá viajar en los asientos delanteros de un turismo?$q$),
  ($q$lordokami$q$, $q$2372$q$, $q$es$q$, $q$explanation$q$, $q$El criterio es la estatura, no la edad: los menores de 1,35 m o menos deben viajar detrás con un sistema de retención infantil, salvo excepciones (Art. 117 RGC). Si mide más de 1,35 m puede ir delante utilizando el cinturón de seguridad.$q$),
  ($q$lordokami$q$, $q$2372$q$, $q$en$q$, $q$explanation$q$, $q$The criterion is height, not age: minors 1.35 m tall or shorter must travel in the rear with a child restraint system, except in specific cases (Art. 117 RGC). If the child is taller than 1.35 m, they may sit in the front using the seat belt.$q$),
  ($q$lordokami$q$, $q$2372$q$, $q$ru$q$, $q$explanation$q$, $q$Критерий — рост, а не возраст: несовершеннолетние ростом 1,35 м и ниже должны ехать сзади в детском удерживающем устройстве, за исключением особых случаев (ст. 117 RGC). Если рост больше 1,35 м, ребёнок может ехать спереди, пристегнувшись ремнём безопасности.$q$),
  ($q$lordokami$q$, $q$2372$q$, $q$hy$q$, $q$explanation$q$, $q$Չափանիշը հասակն է, ոչ թե տարիքը. 1,35 մ կամ ավելի ցածր հասակ ունեցող անչափահասները պետք է նստեն հետևում՝ մանկական պահող համակարգով, բացառությամբ հատուկ դեպքերի (RGC, հոդված 117)։ Եթե երեխայի հասակը գերազանցում է 1,35 մետրը, նա կարող է նստել առջևում՝ ամրագոտին կապած։$q$),
  ($q$lordokami$q$, $q$2381$q$, $q$es$q$, $q$explanation$q$, $q$Sí. En poblado, en calzadas con al menos dos carriles para el mismo sentido, se puede utilizar el carril que mejor convenga al destino, aunque la intersección esté todavía lejos, siempre que no se obstaculice a los demás (Art. 33 RGC).$q$),
  ($q$lordokami$q$, $q$2381$q$, $q$en$q$, $q$explanation$q$, $q$Yes. In built-up areas, on carriageways with at least two lanes in the same direction, drivers may use the lane best suited to their destination, even if the intersection is still far away, provided they do not obstruct others (Art. 33 RGC).$q$),
  ($q$lordokami$q$, $q$2381$q$, $q$ru$q$, $q$explanation$q$, $q$Да. В населённом пункте на проезжей части, имеющей не менее двух полос в одном направлении, можно занимать полосу, наиболее удобную для направления движения, даже если перекрёсток ещё далеко, при условии, что это не мешает другим (ст. 33 RGC).$q$),
  ($q$lordokami$q$, $q$2381$q$, $q$hy$q$, $q$explanation$q$, $q$Այո։ Բնակավայրում, միևնույն ուղղությամբ առնվազն երկու գոտի ունեցող երթևեկելի մասում, կարելի է օգտվել երթուղուն առավել հարմար գոտուց, նույնիսկ եթե խաչմերուկը դեռ հեռու է, եթե դա խոչընդոտ չի ստեղծում մյուսների համար (RGC, հոդված 33)։$q$),
  ($q$lordokami$q$, $q$2484$q$, $q$es$q$, $q$explanation$q$, $q$En carretera convencional la velocidad máxima de un turismo con remolque es 80 km/h (Art. 48 RGC) y la mínima es la mitad de la máxima genérica, es decir, 40 km/h (Art. 49 RGC).$q$),
  ($q$lordokami$q$, $q$2484$q$, $q$en$q$, $q$explanation$q$, $q$On a conventional road the maximum speed for a car towing a trailer is 80 km/h (Art. 48 RGC), and the minimum is half the general maximum, i.e. 40 km/h (Art. 49 RGC).$q$),
  ($q$lordokami$q$, $q$2484$q$, $q$ru$q$, $q$explanation$q$, $q$На обычной дороге максимальная скорость легкового автомобиля с прицепом — 80 км/ч (ст. 48 RGC), а минимальная — половина общей максимальной, то есть 40 км/ч (ст. 49 RGC).$q$),
  ($q$lordokami$q$, $q$2484$q$, $q$hy$q$, $q$explanation$q$, $q$Սովորական ճանապարհում կցասայլով մարդատար ավտոմեքենայի առավելագույն արագությունը 80 կմ/ժ է (RGC, հոդված 48), իսկ նվազագույնը՝ ընդհանուր առավելագույնի կեսը, այսինքն՝ 40 կմ/ժ (RGC, հոդված 49)։$q$),
  ($q$lordokami$q$, $q$2541$q$, $q$es$q$, $q$explanation$q$, $q$En esta carretera convencional la velocidad máxima genérica para turismos es de 90 km/h. Se considera anormalmente reducida la velocidad inferior a la mitad de esa genérica, es decir, inferior a 45 km/h (Art. 49.1 RGC).$q$),
  ($q$lordokami$q$, $q$2541$q$, $q$en$q$, $q$explanation$q$, $q$On this conventional road the generic maximum speed for cars is 90 km/h. A speed below half of that generic limit, i.e. below 45 km/h, is considered abnormally reduced (Art. 49.1 RGC).$q$),
  ($q$lordokami$q$, $q$2541$q$, $q$ru$q$, $q$explanation$q$, $q$На этой обычной дороге общая максимальная скорость для легковых автомобилей — 90 км/ч. Ненормально низкой считается скорость ниже половины этого общего предела, то есть ниже 45 км/ч (ст. 49.1 RGC).$q$),
  ($q$lordokami$q$, $q$2541$q$, $q$hy$q$, $q$explanation$q$, $q$Այս սովորական ճանապարհին մարդատար ավտոմեքենաների համար ընդհանուր առավելագույն արագությունը 90 կմ/ժ է։ Աննորմալ ցածր է համարվում այդ ընդհանուր սահմանի կեսից, այսինքն՝ 45 կմ/ժ-ից ցածր արագությունը (RGC, հոդված 49.1)։$q$),
  ($q$lordokami$q$, $q$278$q$, $q$es$q$, $q$explanation$q$, $q$No. Para girar a la izquierda debe situarse con antelación en el carril de la izquierda, señalizado con flecha de giro a la izquierda; el turismo ocupa el carril central, cuya flecha solo permite seguir recto (Art. 75.1.b RGC).$q$),
  ($q$lordokami$q$, $q$278$q$, $q$en$q$, $q$explanation$q$, $q$No. To turn left it must move in good time into the left-hand lane, marked with a left-turn arrow; the car is in the centre lane, whose arrow only allows going straight on (Art. 75.1.b RGC).$q$),
  ($q$lordokami$q$, $q$278$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Для поворота налево он должен заблаговременно занять левую полосу, обозначенную стрелкой поворота налево; автомобиль же находится в средней полосе, стрелка которой разрешает только движение прямо (ст. 75.1.b RGC).$q$),
  ($q$lordokami$q$, $q$278$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ Ձախ շրջվելու համար այն պետք է նախապես զբաղեցնի ձախ գոտին, որը նշված է ձախ շրջադարձի սլաքով։ Մինչդեռ ավտոմեքենան գտնվում է միջին գոտում, որի սլաքը թույլ է տալիս միայն ուղիղ շարժվել (RGC, հոդված 75.1.b)։$q$),
  ($q$lordokami$q$, $q$293$q$, $q$es$q$, $q$explanation$q$, $q$No. La señal limita la velocidad a 100 km/h en este tramo y ese límite no puede rebasarse para adelantar: la antigua posibilidad de superar en 20 km/h el límite al adelantar fue suprimida (Art. 51 RGC, derogado).$q$),
  ($q$lordokami$q$, $q$293$q$, $q$en$q$, $q$explanation$q$, $q$No. The sign limits speed to 100 km/h on this stretch, and that limit may not be exceeded to overtake: the former allowance of exceeding the limit by 20 km/h when overtaking has been abolished (Art. 51 RGC, repealed).$q$),
  ($q$lordokami$q$, $q$293$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Знак ограничивает скорость на этом участке до 100 км/ч, и превышать это ограничение для обгона нельзя: прежнее разрешение превышать лимит на 20 км/ч при обгоне отменено (ст. 51 RGC утратила силу).$q$),
  ($q$lordokami$q$, $q$293$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ Նշանն այս հատվածում արագությունը սահմանափակում է 100 կմ/ժ-ով, և այդ սահմանը չի կարելի գերազանցել առաջ անցնելու համար։ Առաջ անցնելիս սահմանը 20 կմ/ժ-ով գերազանցելու նախկին թույլտվությունը վերացված է (RGC, հոդված 51՝ ուժը կորցրած)։$q$),
  ($q$lordokami$q$, $q$308$q$, $q$es$q$, $q$explanation$q$, $q$Prevalece la señal con el brazo: las advertencias hechas con el brazo, si son perceptibles y reglamentarias, anulan cualquier otra indicación óptica que las contradiga (Art. 108.2 RGC).$q$),
  ($q$lordokami$q$, $q$308$q$, $q$en$q$, $q$explanation$q$, $q$The arm signal prevails: warnings given with the arm, if perceptible and made as regulated, cancel any other optical indication that contradicts them (Art. 108.2 RGC).$q$),
  ($q$lordokami$q$, $q$308$q$, $q$ru$q$, $q$explanation$q$, $q$Приоритет имеет сигнал рукой: предупреждения, поданные рукой, если они заметны и выполнены по правилам, отменяют любой противоречащий им световой сигнал (ст. 108.2 RGC).$q$),
  ($q$lordokami$q$, $q$308$q$, $q$hy$q$, $q$explanation$q$, $q$Գերակայում է ձեռքով տրված ազդանշանը։ Ձեռքով արված նախազգուշացումները, եթե տեսանելի են և կատարված են կանոնների համաձայն, չեղարկում են դրանց հակասող ցանկացած այլ լուսային ազդանշան (RGC, հոդված 108.2)։$q$),
  ($q$lordokami$q$, $q$31$q$, $q$hy$q$, $q$text$q$, $q$Շատ ուժեղ անձրևի ժամանակ երթևեկելիս ճի՞շտ է միացնել հետևի մառախուղային լույսը։$q$),
  ($q$lordokami$q$, $q$35$q$, $q$es$q$, $q$explanation$q$, $q$El panel complementario con el símbolo de lluvia limita la recomendación a cuando llueve: en esas condiciones se aconseja no superar los 70 km/h. Sin lluvia, esta recomendación no se aplica.$q$),
  ($q$lordokami$q$, $q$35$q$, $q$en$q$, $q$explanation$q$, $q$The additional panel with the rain symbol restricts the recommendation to when it is raining: in those conditions it is advisable not to exceed 70 km/h. When it is not raining, this recommendation does not apply.$q$),
  ($q$lordokami$q$, $q$35$q$, $q$ru$q$, $q$explanation$q$, $q$Дополнительная табличка с символом дождя ограничивает действие рекомендации временем, когда идёт дождь: в этих условиях рекомендуется не превышать 70 км/ч. Без дождя эта рекомендация не действует.$q$),
  ($q$lordokami$q$, $q$35$q$, $q$hy$q$, $q$explanation$q$, $q$Անձրևի խորհրդանիշով լրացուցիչ վահանակը սահմանափակում է առաջարկության գործողությունը անձրևի ժամանակով։ Այդ պայմաններում խորհուրդ է տրվում չգերազանցել 70 կմ/ժ-ը։ Առանց անձրևի այս առաջարկությունը չի գործում։$q$),
  ($q$lordokami$q$, $q$351$q$, $q$es$q$, $q$explanation$q$, $q$La bandera roja mostrada desde el vehículo del agente indica que, a partir del paso de ese vehículo, la calzada queda temporalmente cerrada al tráfico de todos los vehículos y usuarios, salvo los escoltados por los agentes (Anexo I, 1.2.a RGC).$q$),
  ($q$lordokami$q$, $q$351$q$, $q$en$q$, $q$explanation$q$, $q$A red flag shown from the officer's vehicle indicates that, once that vehicle has passed, the carriageway is temporarily closed to all vehicles and users, except those escorted by the officers (Annex I, 1.2.a RGC).$q$),
  ($q$lordokami$q$, $q$351$q$, $q$ru$q$, $q$explanation$q$, $q$Красный флажок, показываемый с транспортного средства регулировщика, означает, что после проезда этого транспортного средства проезжая часть временно закрыта для всех транспортных средств и участников движения, кроме сопровождаемых полицией (Приложение I, п. 1.2.a RGC).$q$),
  ($q$lordokami$q$, $q$351$q$, $q$hy$q$, $q$explanation$q$, $q$Գործակալի տրանսպորտային միջոցից ցուցադրվող կարմիր դրոշակը նշանակում է, որ այդ տրանսպորտային միջոցի անցնելուց հետո երթևեկելի մասը ժամանակավորապես փակվում է բոլոր տրանսպորտային միջոցների և ճանապարհից օգտվողների համար, բացառությամբ գործակալների ուղեկցությամբ շարժվողների (RGC, հավելված I, կետ 1.2.a)։$q$),
  ($q$lordokami$q$, $q$402$q$, $q$es$q$, $q$explanation$q$, $q$Fuera de poblado se circula normalmente por el carril derecho, pudiendo usar los demás cuando el tráfico lo aconseje (Art. 31.1 RGC). La limitación al carril derecho y su contiguo solo afecta a conjuntos de más de 7 metros (Art. 31.2), y los límites de la señal no impiden que este conjunto use cualquiera de los tres carriles.$q$),
  ($q$lordokami$q$, $q$402$q$, $q$en$q$, $q$explanation$q$, $q$Outside built-up areas you normally drive in the right-hand lane and may use the others when traffic makes it advisable (Art. 31.1 RGC). The restriction to the right-hand lane and the one next to it only applies to combinations longer than 7 metres (Art. 31.2), and the limits on the sign do not prevent this combination from using any of the three lanes.$q$),
  ($q$lordokami$q$, $q$402$q$, $q$ru$q$, $q$explanation$q$, $q$Вне населённых пунктов обычно движутся по правой полосе, но можно занимать и другие, когда это целесообразно по условиям движения (ст. 31.1 RGC). Ограничение правой и соседней с ней полосой касается только составов длиной более 7 метров (ст. 31.2), а ограничения на знаке не мешают этому составу использовать любую из трёх полос.$q$),
  ($q$lordokami$q$, $q$402$q$, $q$hy$q$, $q$explanation$q$, $q$Բնակավայրից դուրս սովորաբար շարժվում են աջ գոտով, բայց կարելի է օգտագործել նաև մյուսները, երբ երթևեկության պայմանները դա թելադրում են (RGC, հոդված 31.1)։ Աջ և դրան հարակից գոտով սահմանափակումը վերաբերում է միայն 7 մետրից երկար համակցություններին (հոդված 31.2), իսկ նշանի սահմանափակումները չեն խանգարում այս համակցությանը օգտագործել երեք գոտիներից ցանկացածը։$q$),
  ($q$lordokami$q$, $q$410$q$, $q$es$q$, $q$explanation$q$, $q$Sí. En las intersecciones sin señalizar, los vehículos que circulan por raíles, como el tranvía, tienen prioridad de paso sobre los demás usuarios, sea cual sea el lado por el que se aproximen (Art. 57.1.b RGC).$q$),
  ($q$lordokami$q$, $q$410$q$, $q$en$q$, $q$explanation$q$, $q$Yes. At intersections without signs, vehicles running on rails, such as trams, have priority over other road users, whichever side they approach from (Art. 57.1.b RGC).$q$),
  ($q$lordokami$q$, $q$410$q$, $q$ru$q$, $q$explanation$q$, $q$Да. На перекрёстках без знаков транспортные средства, движущиеся по рельсам, например трамвай, имеют приоритет перед остальными участниками движения, с какой бы стороны они ни приближались (ст. 57.1.b RGC).$q$),
  ($q$lordokami$q$, $q$410$q$, $q$hy$q$, $q$explanation$q$, $q$Այո։ Առանց նշանների խաչմերուկներում ռելսերով շարժվող տրանսպորտային միջոցները, օրինակ՝ տրամվայը, առաջնահերթություն ունեն ճանապարհի մյուս մասնակիցների նկատմամբ՝ անկախ այն բանից, թե որ կողմից են մոտենում (RGC, հոդված 57.1.b)։$q$),
  ($q$lordokami$q$, $q$418$q$, $q$es$q$, $q$explanation$q$, $q$Son señales de preseñalización situadas en autopista o autovía: el cartel de la izquierda indica la dirección propia (seguir por la A-6 hacia A Coruña) y el de la derecha anuncia, a 500 m, la salida 20 hacia otra carretera (Las Rozas).$q$),
  ($q$lordokami$q$, $q$418$q$, $q$en$q$, $q$explanation$q$, $q$These are advance direction signs on a motorway or dual carriageway: the left panel shows the driver's own route (continue on the A-6 towards A Coruña) and the right panel announces exit 20 to another road (Las Rozas) in 500 m.$q$),
  ($q$lordokami$q$, $q$418$q$, $q$ru$q$, $q$explanation$q$, $q$Это знаки предварительного указания направлений на автомагистрали или автостраде: левый щит показывает собственное направление (дальше по A-6 на A Coruña), а правый сообщает, что через 500 м будет съезд 20 на другую дорогу (Las Rozas).$q$),
  ($q$lordokami$q$, $q$418$q$, $q$hy$q$, $q$explanation$q$, $q$Սրանք մայրուղում կամ արագընթաց ճանապարհում տեղադրված ուղղությունների նախանշման նշաններ են։ Ձախ վահանակը ցույց է տալիս սեփական ուղղությունը (շարունակել A-6-ով դեպի A Coruña), իսկ աջը հայտնում է, որ 500 մ հետո կա 20 համարի ելք դեպի այլ ճանապարհ (Las Rozas)։$q$),
  ($q$lordokami$q$, $q$440$q$, $q$es$q$, $q$explanation$q$, $q$La tasa reducida de 0,15 mg/l se aplica durante los dos años siguientes a la obtención del permiso o licencia que habilita para conducir. Este conductor ya tiene dos años de antigüedad con el permiso AM, por lo que su tasa máxima es la general: 0,25 mg/l en aire espirado (Art. 20 RGC).$q$),
  ($q$lordokami$q$, $q$440$q$, $q$en$q$, $q$explanation$q$, $q$The reduced limit of 0.15 mg/l applies during the two years after obtaining the permit or licence that entitles one to drive. This driver has already held the AM permit for two years, so the general limit applies: 0.25 mg/l in exhaled air (Art. 20 RGC).$q$),
  ($q$lordokami$q$, $q$440$q$, $q$ru$q$, $q$explanation$q$, $q$Пониженная норма 0,15 мг/л действует в течение двух лет после получения водительского удостоверения или лицензии, дающих право управлять. Этот водитель уже два года имеет права категории AM, поэтому для него действует общая норма — 0,25 мг/л в выдыхаемом воздухе (ст. 20 RGC).$q$),
  ($q$lordokami$q$, $q$440$q$, $q$hy$q$, $q$explanation$q$, $q$0,15 մգ/լ նվազեցված սահմանը կիրառվում է վարելու իրավունք տվող վարորդական իրավունքը կամ թույլտվությունը ստանալուց հետո երկու տարվա ընթացքում։ Այս վարորդն արդեն երկու տարի ունի AM կարգի վարորդական իրավունք, ուստի նրա համար գործում է ընդհանուր սահմանը՝ արտաշնչված օդում 0,25 մգ/լ (RGC, հոդված 20)։$q$),
  ($q$lordokami$q$, $q$466$q$, $q$es$q$, $q$option_a$q$, $q$El “ACT”.$q$),
  ($q$lordokami$q$, $q$466$q$, $q$es$q$, $q$option_b$q$, $q$El “LDW”.$q$),
  ($q$lordokami$q$, $q$466$q$, $q$es$q$, $q$option_c$q$, $q$El “RCTA”.$q$),
  ($q$lordokami$q$, $q$502$q$, $q$es$q$, $q$option_c$q$, $q$Sí, aun cuando solo lo ocupe su conductor.$q$),
  ($q$lordokami$q$, $q$546$q$, $q$es$q$, $q$explanation$q$, $q$Las distracciones suelen tener su origen en el estado y el comportamiento del propio conductor (cansancio, uso del móvil, preocupaciones, manipular dispositivos), por lo que no dependen únicamente de factores externos.$q$),
  ($q$lordokami$q$, $q$546$q$, $q$en$q$, $q$explanation$q$, $q$Distractions usually originate in the driver's own state and behaviour (tiredness, using the phone, worries, handling devices), so they do not depend solely on external factors.$q$),
  ($q$lordokami$q$, $q$546$q$, $q$ru$q$, $q$explanation$q$, $q$Отвлечение внимания обычно вызвано состоянием и поведением самого водителя (усталость, использование телефона, переживания, манипуляции с устройствами), поэтому оно не зависит только от внешних факторов.$q$),
  ($q$lordokami$q$, $q$546$q$, $q$hy$q$, $q$explanation$q$, $q$Ուշադրության շեղումները սովորաբար պայմանավորված են հենց վարորդի վիճակով և վարքագծով (հոգնածություն, հեռախոսի օգտագործում, մտահոգություններ, սարքերի հետ գործողություններ), ուստի դրանք կախված չեն միայն արտաքին գործոններից:$q$),
  ($q$lordokami$q$, $q$59$q$, $q$es$q$, $q$explanation$q$, $q$Al adelantar a peatones hay que dejar una anchura de seguridad de al menos 1,5 metros en cualquier vía, dentro o fuera de poblado (art. 85.4 RGC, redacción vigente desde el RD 518/2026).$q$),
  ($q$lordokami$q$, $q$59$q$, $q$en$q$, $q$explanation$q$, $q$When overtaking pedestrians, a safety clearance of at least 1.5 metres must be left on any road, inside or outside built-up areas (Art. 85.4 RGC, wording in force since RD 518/2026).$q$),
  ($q$lordokami$q$, $q$59$q$, $q$ru$q$, $q$explanation$q$, $q$При обгоне пешеходов необходимо соблюдать боковой интервал безопасности не менее 1,5 метра на любой дороге — как в населённом пункте, так и за его пределами (ст. 85.4 RGC в редакции RD 518/2026).$q$),
  ($q$lordokami$q$, $q$59$q$, $q$hy$q$, $q$explanation$q$, $q$Հետիոտներին առաջ անցնելիս անհրաժեշտ է պահպանել առնվազն 1,5 մետր անվտանգության կողային հեռավորություն ցանկացած ճանապարհում՝ բնակավայրի ներսում թե դրանից դուրս (RGC-ի 85.4 հոդված, RD 518/2026-ով սահմանված գործող խմբագրությամբ):$q$),
  ($q$lordokami$q$, $q$596$q$, $q$es$q$, $q$explanation$q$, $q$No. Desde 2019 está suprimida la posibilidad de superar en 20 km/h la velocidad máxima genérica para adelantar (art. 51 RGC derogado), por lo que en ningún tipo de vía puede rebasarse el límite para adelantar.$q$),
  ($q$lordokami$q$, $q$596$q$, $q$en$q$, $q$explanation$q$, $q$No. Since 2019 the option of exceeding the generic maximum speed by 20 km/h to overtake has been abolished (Art. 51 RGC repealed), so the limit may not be exceeded to overtake on any type of road.$q$),
  ($q$lordokami$q$, $q$596$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. С 2019 года возможность превышать общую максимальную скорость на 20 км/ч для обгона отменена (ст. 51 RGC утратила силу), поэтому ни на одном типе дорог нельзя превышать ограничение для обгона.$q$),
  ($q$lordokami$q$, $q$596$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ: 2019 թվականից վերացված է առաջ անցնելու համար ընդհանուր առավելագույն արագությունը 20 կմ/ժ-ով գերազանցելու հնարավորությունը (RGC-ի 51-րդ հոդվածն ուժը կորցրել է), ուստի ոչ մի տեսակի ճանապարհում չի կարելի գերազանցել սահմանաչափը առաջ անցնելու համար:$q$),
  ($q$lordokami$q$, $q$628$q$, $q$es$q$, $q$explanation$q$, $q$El EBD (Emergency Brake Display, señal de frenado de emergencia) hace parpadear las luces de freno del vehículo que frena bruscamente, de modo que el conductor que circula detrás detecta que el vehículo de delante está realizando una frenada de emergencia y puede reaccionar a tiempo.$q$),
  ($q$lordokami$q$, $q$628$q$, $q$en$q$, $q$explanation$q$, $q$EBD (Emergency Brake Display, emergency stop signal) makes the brake lights of a vehicle braking hard flash, so the driver behind can tell that the vehicle ahead is performing an emergency stop and react in time.$q$),
  ($q$lordokami$q$, $q$628$q$, $q$ru$q$, $q$explanation$q$, $q$EBD (Emergency Brake Display — сигнал экстренного торможения) заставляет мигать стоп-сигналы резко тормозящего автомобиля, благодаря чему водитель, едущий сзади, понимает, что впереди идущее транспортное средство выполняет экстренное торможение, и успевает отреагировать.$q$),
  ($q$lordokami$q$, $q$628$q$, $q$hy$q$, $q$explanation$q$, $q$EBD-ն (Emergency Brake Display՝ արտակարգ արգելակման ազդանշան) ստիպում է կտրուկ արգելակող տրանսպորտային միջոցի արգելակման լույսերը թարթել, որպեսզի հետևից շարժվող վարորդը հասկանա, որ առջևի տրանսպորտային միջոցը կատարում է արտակարգ արգելակում, և ժամանակին արձագանքի:$q$),
  ($q$lordokami$q$, $q$640$q$, $q$es$q$, $q$option_c$q$, $q$Activa el sistema “e-Call o Aviso a los servicios de emergencia” como medida preventiva de accidente.$q$),
  ($q$lordokami$q$, $q$687$q$, $q$es$q$, $q$explanation$q$, $q$El sistema de información de ángulo muerto solo avisa al conductor (normalmente con una señal luminosa en el retrovisor y, a veces, también acústica); en ningún caso interviene en la conducción, ya que el conductor mantiene el control del vehículo.$q$),
  ($q$lordokami$q$, $q$687$q$, $q$en$q$, $q$explanation$q$, $q$The blind-spot information system only warns the driver (usually with a light in the mirror and sometimes also a sound); it never intervenes in driving, as the driver keeps control of the vehicle.$q$),
  ($q$lordokami$q$, $q$687$q$, $q$ru$q$, $q$explanation$q$, $q$Система информирования о слепой зоне только предупреждает водителя (обычно световым сигналом в зеркале, иногда также звуковым); она ни в коем случае не вмешивается в управление, поскольку водитель сохраняет контроль над автомобилем.$q$),
  ($q$lordokami$q$, $q$687$q$, $q$hy$q$, $q$explanation$q$, $q$Մեռյալ գոտու մասին տեղեկացնող համակարգը միայն նախազգուշացնում է վարորդին (սովորաբար հայելու վրա լուսային ազդանշանով, երբեմն նաև ձայնային ազդանշանով). այն ոչ մի դեպքում չի միջամտում վարմանը, քանի որ վարորդը պահպանում է տրանսպորտային միջոցի վերահսկողությունը:$q$),
  ($q$lordokami$q$, $q$703$q$, $q$es$q$, $q$option_c$q$, $q$Sí, para adelantar, en 20 km/h.$q$),
  ($q$lordokami$q$, $q$725$q$, $q$es$q$, $q$option_c$q$, $q$Sí, y además pueden transportar personas en el remolque.$q$),
  ($q$lordokami$q$, $q$725$q$, $q$hy$q$, $q$text$q$, $q$Մոտոցիկլետները, մոպեդները կամ եռանիվ տրանսպորտային միջոցները կարո՞ղ են քարշել կցասայլ կամ կիսակցասայլ:$q$),
  ($q$lordokami$q$, $q$749$q$, $q$es$q$, $q$explanation$q$, $q$Es la señal R-105, entrada prohibida a ciclomotores. Los vehículos para personas de movilidad reducida se equiparan en sus características técnicas a los ciclomotores de tres ruedas (anexo I LSV), por lo que también les afecta.$q$),
  ($q$lordokami$q$, $q$749$q$, $q$en$q$, $q$explanation$q$, $q$This is sign R-105, no entry for mopeds. Vehicles for people with reduced mobility are treated technically as three-wheeled mopeds (Annex I LSV), so the sign also applies to them.$q$),
  ($q$lordokami$q$, $q$749$q$, $q$ru$q$, $q$explanation$q$, $q$Это знак R-105 — въезд мопедам запрещён. Транспортные средства для людей с ограниченной подвижностью по техническим характеристикам приравнены к трёхколёсным мопедам (приложение I LSV), поэтому знак распространяется и на них.$q$),
  ($q$lordokami$q$, $q$749$q$, $q$hy$q$, $q$explanation$q$, $q$Սա R-105 նշանն է՝ մոպեդների մուտքն արգելված է: Սահմանափակ շարժունակություն ունեցող անձանց համար նախատեսված տրանսպորտային միջոցներն իրենց տեխնիկական բնութագրերով հավասարեցված են եռանիվ մոպեդներին (LSV-ի I հավելված), ուստի նշանը վերաբերում է նաև դրանց:$q$),
  ($q$lordokami$q$, $q$769$q$, $q$es$q$, $q$explanation$q$, $q$No. La normativa vigente ya no contempla la antigua excepción que permitía arrastrar un vehículo averiado con otro no destinado a este fin (el art. 130 RGC fue reformado por el RD 159/2021); la retirada debe hacerla un servicio de auxilio en carretera.$q$),
  ($q$lordokami$q$, $q$769$q$, $q$en$q$, $q$explanation$q$, $q$No. Current rules no longer include the old exception allowing a broken-down vehicle to be towed by another not intended for that purpose (Art. 130 RGC was amended by RD 159/2021); removal must be carried out by a roadside assistance service.$q$),
  ($q$lordokami$q$, $q$769$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Действующие правила больше не предусматривают прежнего исключения, разрешавшего буксировать неисправное транспортное средство другим, не предназначенным для этого (ст. 130 RGC изменена RD 159/2021); эвакуацию должна выполнять служба помощи на дорогах.$q$),
  ($q$lordokami$q$, $q$769$q$, $q$hy$q$, $q$option_a$q$, $q$Այո, մինչև մոտակա ավտոարհեստանոցը:$q$),
  ($q$lordokami$q$, $q$769$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ: Գործող կանոնները այլևս չեն նախատեսում նախկին բացառությունը, որը թույլ էր տալիս անսարք տրանսպորտային միջոցը քարշ տալ դրա համար չնախատեսված այլ տրանսպորտային միջոցով (RGC-ի 130-րդ հոդվածը փոփոխվել է RD 159/2021-ով). տեղափոխումը պետք է իրականացնի ճանապարհային օգնության ծառայությունը:$q$),
  ($q$lordokami$q$, $q$835$q$, $q$es$q$, $q$explanation$q$, $q$La señal R-308c prohíbe estacionar en el lado de la calzada donde está situada durante la primera quincena (días 1 a 15). Según el criterio de la DGT, el cambio de lado en el estacionamiento alterno se produce a las 9:00 del primer día del nuevo periodo, por lo que el día 16 a las ocho de la mañana la prohibición sigue vigente.$q$),
  ($q$lordokami$q$, $q$835$q$, $q$en$q$, $q$explanation$q$, $q$Sign R-308c prohibits parking on the side of the road where it is located during the first half of the month (days 1 to 15). According to the DGT's criterion, the side change for alternate parking takes place at 9:00 on the first day of the new period, so at eight in the morning on the 16th the prohibition is still in force.$q$),
  ($q$lordokami$q$, $q$835$q$, $q$ru$q$, $q$explanation$q$, $q$Знак R-308c запрещает стоянку на той стороне проезжей части, где он установлен, в первой половине месяца (с 1-го по 15-е число). По критерию DGT смена стороны при поочерёдной стоянке происходит в 9:00 первого дня нового периода, поэтому 16-го числа в восемь утра запрет ещё действует.$q$),
  ($q$lordokami$q$, $q$835$q$, $q$hy$q$, $q$explanation$q$, $q$R-308c նշանն արգելում է կայանել երթևեկելի մասի այն կողմում, որտեղ այն տեղադրված է, ամսվա առաջին կեսին (1-ից 15-ը ներառյալ)։ DGT-ի չափանիշի համաձայն՝ հերթափոխային կայանման ժամանակ կողմի փոփոխությունը կատարվում է նոր ժամանակահատվածի առաջին օրվա ժամը 9:00-ին, ուստի 16-ի առավոտյան ժամը ութին արգելքը դեռ գործում է։$q$),
  ($q$lordokami$q$, $q$858$q$, $q$es$q$, $q$text$q$, $q$¿Cómo advertirá el propósito de efectuar una parada en el carril derecho a los conductores de los vehículos que circulan por detrás del suyo?$q$),
  ($q$lordokami$q$, $q$858$q$, $q$hy$q$, $q$explanation$q$, $q$Աջ գոտում կանգ առնելու մտադրությունն ազդարարվում է աջ թարթուչի օգտագործմամբ:$q$),
  ($q$lordokami$q$, $q$871$q$, $q$es$q$, $q$explanation$q$, $q$No. El carril situado a su izquierda tiene encendido el semáforo de carril con aspa roja, que prohíbe ocuparlo (art. 146 RGC); además, está destinado al sentido contrario. Que la línea sea discontinua no permite invadir un carril cerrado.$q$),
  ($q$lordokami$q$, $q$871$q$, $q$en$q$, $q$explanation$q$, $q$No. The lane to its left shows a red X on the lane-control signal, which prohibits occupying that lane (Art. 146 RGC); moreover, it is reserved for the opposite direction. The fact that the line is broken does not allow entering a closed lane.$q$),
  ($q$lordokami$q$, $q$871$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Над полосой слева горит красный косой крест полосного светофора, который запрещает занимать эту полосу (ст. 146 RGC); к тому же она предназначена для встречного направления. То, что линия прерывистая, не разрешает выезжать на закрытую полосу.$q$),
  ($q$lordokami$q$, $q$871$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ Ձախ կողմի գոտու վերևում գոտիական լուսացույցի կարմիր խաչն է վառված, որն արգելում է զբաղեցնել այդ գոտին (RGC, հոդված 146)։ Բացի այդ, այն նախատեսված է հակառակ ուղղության համար։ Գծի ընդհատվող լինելը թույլ չի տալիս մուտք գործել փակ գոտի։$q$),
  ($q$lordokami$q$, $q$880$q$, $q$es$q$, $q$option_b$q$, $q$El tiempo que tarda en detenerse el vehículo con el freno accionado.$q$),
  ($q$lordokami$q$, $q$886$q$, $q$es$q$, $q$explanation$q$, $q$Los carriles habilitados en sentido contrario al habitual por razones de fluidez solo pueden utilizarlos motocicletas y turismos, no los turismos con remolque. Si se habilitan por obras en la calzada, pueden usarlos todos los vehículos autorizados en la vía en obras, salvo prohibición expresa (art. 41 RGC).$q$),
  ($q$lordokami$q$, $q$886$q$, $q$en$q$, $q$explanation$q$, $q$Lanes opened in the direction opposite to normal for reasons of traffic flow may only be used by motorcycles and cars, not by cars towing a trailer. If they are opened due to roadworks, all vehicles authorised on the road under works may use them, unless expressly prohibited (Art. 41 RGC).$q$),
  ($q$lordokami$q$, $q$886$q$, $q$ru$q$, $q$explanation$q$, $q$Полосами, открытыми для движения в противоположном обычному направлении для обеспечения бесперебойности движения, могут пользоваться только мотоциклы и легковые автомобили, но не легковые автомобили с прицепом. Если полоса открыта из-за дорожных работ, по ней могут двигаться все транспортные средства, допущенные на дорогу с работами, если нет прямого запрета (ст. 41 RGC).$q$),
  ($q$lordokami$q$, $q$886$q$, $q$hy$q$, $q$explanation$q$, $q$Երթևեկության հոսունության նպատակով սովորականից հակառակ ուղղությամբ բացված գոտիներով կարող են շարժվել միայն մոտոցիկլետները և մարդատար ավտոմեքենաները, բայց ոչ կցասայլով մարդատար ավտոմեքենաները։ Եթե գոտին բացվել է ճանապարհային աշխատանքների պատճառով, դրանով կարող են շարժվել բոլոր այն տրանսպորտային միջոցները, որոնց թույլատրված է երթևեկել աշխատանքներ ընթացող ճանապարհով, եթե բացահայտ արգելք չկա (RGC, հոդված 41)։$q$),
  ($q$lordokami$q$, $q$908$q$, $q$es$q$, $q$explanation$q$, $q$Con lluvia intensa es obligatorio llevar encendido el alumbrado (cruce, largo alcance o antiniebla delantera), pero no la antiniebla trasera. Esta solo debe encenderse en condiciones especialmente desfavorables, como niebla espesa o lluvia muy intensa (art. 106.2 RGC).$q$),
  ($q$lordokami$q$, $q$908$q$, $q$en$q$, $q$explanation$q$, $q$In heavy rain you must have your lights on (dipped beam, main beam or front fog light), but not the rear fog light. The rear fog light must only be switched on in especially unfavourable conditions, such as thick fog or very heavy rain (Art. 106.2 RGC).$q$),
  ($q$lordokami$q$, $q$908$q$, $q$ru$q$, $q$explanation$q$, $q$При сильном дожде обязательно включать освещение (ближний, дальний свет или передние противотуманные фары), но не заднюю противотуманную фару. Её включают только в особо неблагоприятных условиях, например при густом тумане или очень сильном дожде (ст. 106.2 RGC).$q$),
  ($q$lordokami$q$, $q$908$q$, $q$hy$q$, $q$explanation$q$, $q$Ուժեղ անձրևի ժամանակ պարտադիր է միացնել լուսավորությունը (մոտակա, հեռահար լույսը կամ առջևի մառախուղային լույսը), բայց ոչ հետևի մառախուղային լույսը։ Այն պետք է միացնել միայն հատկապես անբարենպաստ պայմաններում, օրինակ՝ թանձր մառախուղի կամ շատ ուժեղ անձրևի ժամանակ (RGC, հոդված 106.2)։$q$),
  ($q$lordokami$q$, $q$992$q$, $q$es$q$, $q$explanation$q$, $q$Sí. El art. 42 RGC no excluye a los turismos con remolque del carril adicional circunstancial; quienes lo utilicen deben circular entre 60 y 80 km/h (o menos si está señalizado) y con, al menos, la luz de cruce encendida de día y de noche.$q$),
  ($q$lordokami$q$, $q$992$q$, $q$en$q$, $q$explanation$q$, $q$Yes. Art. 42 RGC does not exclude cars towing a trailer from the circumstantial additional lane; those using it must travel between 60 and 80 km/h (or lower if signposted) with at least dipped headlights on, day and night.$q$),
  ($q$lordokami$q$, $q$992$q$, $q$ru$q$, $q$explanation$q$, $q$Да. Ст. 42 RGC не исключает легковые автомобили с прицепом из числа пользователей дополнительной временной полосы; двигаться по ней нужно со скоростью от 60 до 80 км/ч (или ниже, если так обозначено) и, как минимум, с включённым ближним светом днём и ночью.$q$),
  ($q$lordokami$q$, $q$992$q$, $q$hy$q$, $q$explanation$q$, $q$Այո։ RGC-ի 42-րդ հոդվածը կցասայլով մարդատար ավտոմեքենաներին չի բացառում լրացուցիչ ժամանակավոր գոտուց օգտվելուց․ այդ գոտիով շարժվողները պետք է երթևեկեն 60-ից 80 կմ/ժ արագությամբ (կամ ավելի ցածր, եթե այդպես է նշված)՝ ցերեկը և գիշերը միացված առնվազն մոտակա լույսով։$q$),
  ($q$rd518-2026$q$, $q$053$q$, $q$es$q$, $q$explanation$q$, $q$Está prohibido adelantar en los pasos para peatones señalizados y en sus proximidades, sin excepciones (art. 87.1.b RGC). Reducir la velocidad o que no haya peatones en ese momento no levanta la prohibición, que se aplica también en las intersecciones con vías ciclistas y en los pasos a nivel, incluso cuando se adelanta a vehículos de dos ruedas.$q$),
  ($q$rd518-2026$q$, $q$053$q$, $q$en$q$, $q$explanation$q$, $q$Overtaking is prohibited at marked pedestrian crossings and in their vicinity, with no exceptions (Art. 87.1.b RGC). Slowing down, or the absence of pedestrians at that moment, does not lift the ban, which also applies at intersections with cycle tracks and at level crossings, even when overtaking two-wheeled vehicles.$q$),
  ($q$rd518-2026$q$, $q$053$q$, $q$ru$q$, $q$explanation$q$, $q$Обгон запрещён на обозначенных пешеходных переходах и вблизи них без исключений (ст. 87.1.b RGC). Малая скорость и отсутствие пешеходов в данный момент запрет не снимают; он действует также на пересечениях с велодорожками и на железнодорожных переездах, в том числе при обгоне двухколёсных транспортных средств.$q$),
  ($q$rd518-2026$q$, $q$053$q$, $q$hy$q$, $q$explanation$q$, $q$Վազանցումն արգելված է նշված հետիոտնային անցումներում և դրանց մոտակայքում՝ առանց բացառությունների (RGC, հոդված 87.1.b)։ Ցածր արագությունը և տվյալ պահին հետիոտների բացակայությունը արգելքը չեն վերացնում․ այն գործում է նաև հեծանվային ուղիների հետ խաչմերուկներում և երկաթուղային գծանցներում, այդ թվում՝ երկանիվ տրանսպորտային միջոցներին վազանցելիս։$q$)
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
  from (values ($q$lordokami$q$, $q$1267$q$, $q$b$q$),
  ($q$lordokami$q$, $q$1693$q$, $q$b$q$),
  ($q$lordokami$q$, $q$59$q$, $q$c$q$)) k(src, ref, correct)
  join public.questions q on q.source = k.src and q.source_ref = k.ref where q.correct <> k.correct;
