-- Исправления вопросов (часть 2): полная сверка всех вопросов с действующими правилами (RGC/LSV, RD 518/2026) и картинками.
-- Ключи ответа меняются только там, где норма однозначна. Остальные пересмотры — в question-fixes-2-optional-keys.sql.
-- БЕЗОПАСНОСТЬ: каждое обновление выполняется ТОЛЬКО если в базе всё ещё стоит прежний текст/ключ (из выгрузки 2026-10-13). Повторный запуск безопасен.
-- Применить: Supabase → SQL Editor → вставить весь файл → Run. После запуска выполните проверку в конце (ожидается 0 строк).

begin;

-- ключ ответа lordokami|1700: b → a
update public.questions set correct = 'a', updated_at = now() where source = 'lordokami' and source_ref = '1700' and correct = 'b';

-- ключ ответа lordokami|1357: a → b
update public.questions set correct = 'b', updated_at = now() where source = 'lordokami' and source_ref = '1357' and correct = 'a';

-- ключ ответа rd518-2026|071: c → b
update public.questions set correct = 'b', updated_at = now() where source = 'rd518-2026' and source_ref = '071' and correct = 'c';

-- ключ ответа lordokami|1554: c → a
update public.questions set correct = 'a', updated_at = now() where source = 'lordokami' and source_ref = '1554' and correct = 'c';

-- ключ ответа lordokami|1520: b → a
update public.questions set correct = 'a', updated_at = now() where source = 'lordokami' and source_ref = '1520' and correct = 'b';

-- ключ ответа lordokami|1705: a → b
update public.questions set correct = 'b', updated_at = now() where source = 'lordokami' and source_ref = '1705' and correct = 'a';

-- ключ ответа lordokami|664: a → b
update public.questions set correct = 'b', updated_at = now() where source = 'lordokami' and source_ref = '664' and correct = 'a';

-- lordokami|1253 [es] c
update public.question_translations set option_c = $q$No.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1253')
   and option_c = $q$No, aunque se podrá adelantar si se hace a una velocidad tan reducida que permita detenerse a tiempo si surgiera peligro de atropello.$q$;
-- lordokami|1253 [es] explanation
update public.question_translations set explanation = $q$Como norma general, no está permitido adelantar en los pasos para peatones señalizados ni en sus proximidades (art. 87.1 b RGC); la norma no prevé ninguna excepción por reducir la velocidad.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1253')
   and explanation = $q$Como norma general, no está permitido adelantar en los pasos para peatones, salvo que se haga a una velocidad tan reducida que permita detenerse a tiempo si surgiera peligro de atropello.$q$;
-- lordokami|1253 [en] c
update public.question_translations set option_c = $q$No.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1253')
   and option_c = $q$No, although overtaking is allowed if done at a speed low enough to stop in time should a risk of hitting a pedestrian arise.$q$;
-- lordokami|1253 [en] explanation
update public.question_translations set explanation = $q$As a general rule, overtaking is not allowed at marked pedestrian crossings or in their vicinity (Art. 87.1 b RGC); the rule provides no exception for reduced speed.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1253')
   and explanation = $q$As a general rule, overtaking is not allowed at pedestrian crossings, unless it is done at a speed low enough to stop in time if there is a risk of hitting a pedestrian.$q$;
-- lordokami|1253 [ru] c
update public.question_translations set option_c = $q$Нет.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1253')
   and option_c = $q$Нет, хотя обгон допускается, если он выполняется на настолько низкой скорости, что позволяет остановиться вовремя в случае опасности наезда.$q$;
-- lordokami|1253 [ru] explanation
update public.question_translations set explanation = $q$Как правило, обгон на обозначенных пешеходных переходах и вблизи них не разрешён (ст. 87.1 b RGC); исключения для сниженной скорости норма не предусматривает.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1253')
   and explanation = $q$Как правило, обгон на пешеходных переходах не разрешён, за исключением случаев, когда он выполняется на настолько низкой скорости, что позволяет вовремя остановиться при возникновении опасности наезда.$q$;
-- lordokami|1253 [hy] c
update public.question_translations set option_c = $q$Ոչ:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1253')
   and option_c = $q$Ոչ, սակայն կարելի է առաջ անցնել, եթե դա արվում է այնպիսի ցածր արագությամբ, որ թույլ կտա ժամանակին կանգնել, եթե առաջանա տրորման վտանգ:$q$;
-- lordokami|1253 [hy] explanation
update public.question_translations set explanation = $q$Որպես ընդհանուր կանոն, չի թույլատրվում առաջ անցնել նշանակված հետիոտնային անցումներում և դրանց մոտակայքում (RGC, 87.1 b հոդված). նվազեցված արագության համար բացառություն նախատեսված չէ:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1253')
   and explanation = $q$Որպես ընդհանուր կանոն, չի թույլատրվում առաջ անցնել հետիոտնային անցումներում, բացի այն դեպքից, երբ դա արվում է այնքան նվազեցված արագությամբ, որ թույլ կտա ժամանակին կանգ առնել, եթե հայտնվի բախման վտանգ:$q$;
-- lordokami|1395 [es] explanation
update public.question_translations set explanation = $q$En una carretera convencional el límite genérico para turismos es de 90 km/h (art. 48.1 RGC) y no se puede superar para adelantar, ya que el incremento de 20 km/h del antiguo art. 51 RGC está derogado.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1395')
   and explanation = $q$En una vía con velocidad genérica de 90 km/h para turismos, no se puede superar ese límite para adelantar, ya que el incremento de 20 km/h sólo se aplica en carreteras convencionales con límite superior.$q$;
-- lordokami|1395 [en] explanation
update public.question_translations set explanation = $q$On a conventional road the generic limit for cars is 90 km/h (Art. 48.1 RGC) and it cannot be exceeded to overtake, since the 20 km/h increase under the former Art. 51 RGC has been repealed.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1395')
   and explanation = $q$On a road with a generic speed limit of 90 km/h for cars, that limit cannot be exceeded to overtake, since the 20 km/h increase only applies on conventional roads with a higher limit.$q$;
-- lordokami|1395 [ru] explanation
update public.question_translations set explanation = $q$На обычной дороге общий предел скорости для легковых автомобилей составляет 90 км/ч (ст. 48.1 RGC), и превышать его при обгоне нельзя: прибавка в 20 км/ч по прежней ст. 51 RGC отменена.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1395')
   and explanation = $q$На дороге с общим ограничением скорости 90 км/ч для легковых автомобилей превышать этот предел для обгона нельзя, поскольку увеличение на 20 км/ч применяется только на обычных дорогах с более высоким пределом скорости.$q$;
-- lordokami|1395 [hy] explanation
update public.question_translations set explanation = $q$Սովորական ճանապարհում մարդատար մեքենաների համար ընդհանուր սահմանը 90 կմ/ժ է (RGC, 48.1 հոդված), և առաջ անցնելու համար այն չի կարելի գերազանցել, քանի որ RGC-ի նախկին 51-րդ հոդվածով նախատեսված 20 կմ/ժ հավելումը չեղարկված է:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1395')
   and explanation = $q$Մարդատար մեքենաների համար 90 կմ/ժ ընդհանուր արագություն ունեցող ճանապարհում չի կարելի գերազանցել այդ սահմանը առաջ անցնելու համար, քանի որ 20 կմ/ժ ավելացումը կիրառվում է միայն ավելի բարձր սահմանով սովորական ճանապարհներում:$q$;
-- lordokami|1700 [es] explanation
update public.question_translations set explanation = $q$En los pasos para peatones señalizados y en sus proximidades está prohibido adelantar en todo caso (art. 87.1 b RGC); no existe excepción por reducir la velocidad ni por el tipo de vehículo.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1700')
   and explanation = $q$En los pasos para peatones y en sus proximidades, está permitido adelantar cuando se realice a una velocidad tan reducida que permita detenerse a tiempo si surgiera peligro de atropello.$q$;
-- lordokami|1700 [en] explanation
update public.question_translations set explanation = $q$Overtaking is prohibited at marked pedestrian crossings and in their vicinity in all cases (Art. 87.1 b RGC); there is no exception for reduced speed or for the type of vehicle.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1700')
   and explanation = $q$At pedestrian crossings and in their vicinity, overtaking is allowed when it is carried out at a speed low enough to stop in time if there is a risk of hitting a pedestrian.$q$;
-- lordokami|1700 [ru] explanation
update public.question_translations set explanation = $q$Обгон на обозначенных пешеходных переходах и вблизи них запрещён во всех случаях (ст. 87.1 b RGC); исключений для сниженной скорости или типа транспортного средства нет.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1700')
   and explanation = $q$На пешеходных переходах и вблизи них обгон разрешён, если он выполняется на настолько низкой скорости, что позволяет вовремя остановиться при возникновении опасности наезда.$q$;
-- lordokami|1700 [hy] explanation
update public.question_translations set explanation = $q$Նշանակված հետիոտնային անցումներում և դրանց մոտակայքում առաջ անցնելն արգելվում է բոլոր դեպքերում (RGC, 87.1 b հոդված). նվազեցված արագության կամ տրանսպորտային միջոցի տեսակի համար բացառություն չկա:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1700')
   and explanation = $q$Հետիոտնային անցումներում և դրանց մոտակայքում թույլատրվում է առաջ անցնել, եթե դա արվում է այնքան նվազեցված արագությամբ, որ թույլ կտա ժամանակին կանգ առնել, եթե հայտնվի բախման վտանգ:$q$;
-- lordokami|1873 [es] explanation
update public.question_translations set explanation = $q$En una carretera convencional el límite genérico para turismos es de 90 km/h (art. 48.1 RGC) y no se puede superar para adelantar: el incremento de 20 km/h del antiguo art. 51 RGC está derogado.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1873')
   and explanation = $q$En una carretera convencional, un turismo puede circular a un máximo de 90 km/h para adelantar, salvo que la vía tenga un límite genérico superior en cuyo caso podría sumarse 20 km/h.$q$;
-- lordokami|1873 [en] explanation
update public.question_translations set explanation = $q$On a conventional road the generic limit for cars is 90 km/h (Art. 48.1 RGC) and it cannot be exceeded to overtake: the 20 km/h increase under the former Art. 51 RGC has been repealed.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1873')
   and explanation = $q$On a conventional road, a car may travel at a maximum of 90 km/h to overtake, unless the road has a higher generic limit, in which case 20 km/h could be added.$q$;
-- lordokami|1873 [ru] explanation
update public.question_translations set explanation = $q$На обычной дороге общий предел скорости для легковых автомобилей составляет 90 км/ч (ст. 48.1 RGC), и превышать его при обгоне нельзя: прибавка в 20 км/ч по прежней ст. 51 RGC отменена.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1873')
   and explanation = $q$На обычной дороге легковой автомобиль может двигаться для обгона со скоростью не более 90 км/ч, если только на дороге не установлен более высокий общий предел скорости, в этом случае к нему можно прибавить 20 км/ч.$q$;
-- lordokami|1873 [hy] explanation
update public.question_translations set explanation = $q$Սովորական ճանապարհում մարդատար մեքենաների համար ընդհանուր սահմանը 90 կմ/ժ է (RGC, 48.1 հոդված), և առաջ անցնելու համար այն չի կարելի գերազանցել. RGC-ի նախկին 51-րդ հոդվածով նախատեսված 20 կմ/ժ հավելումը չեղարկված է:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1873')
   and explanation = $q$Սովորական ճանապարհում մարդատար մեքենան կարող է առաջ անցնելու համար շարժվել առավելագույնը 90 կմ/ժ արագությամբ, բացի այն դեպքերից, երբ ճանապարհն ունի ավելի բարձր ընդհանուր սահման, որի դեպքում կարող է ավելացվել 20 կմ/ժ:$q$;
-- lordokami|211 [es] explanation
update public.question_translations set explanation = $q$Sí. Según el art. 15.3 RGC, la carga de un turismo puede sobresalir por detrás hasta el 10 % de su longitud y, si es indivisible, hasta el 15 %; debe señalizarse con la señal V-20.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '211')
   and explanation = $q$Sí, la carga de un turismo puede sobresalir por detrás hasta un 15% de la longitud del vehículo.$q$;
-- lordokami|211 [en] explanation
update public.question_translations set explanation = $q$Yes. Under Art. 15.3 RGC, a passenger car's load may project at the rear up to 10% of its length, or up to 15% if the load is indivisible; it must be marked with the V-20 sign.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '211')
   and explanation = $q$Yes, a car's load may stick out at the rear by up to 15% of the vehicle's length.$q$;
-- lordokami|211 [ru] explanation
update public.question_translations set explanation = $q$Да. Согласно ст. 15.3 RGC, груз легкового автомобиля может выступать сзади до 10 % его длины, а если он неделимый — до 15 %; его нужно обозначить знаком V-20.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '211')
   and explanation = $q$Да, груз легкового автомобиля может выступать сзади на величину до 15% длины транспортного средства.$q$;
-- lordokami|211 [hy] explanation
update public.question_translations set explanation = $q$Այո։ RGC-ի 15.3 հոդվածի համաձայն՝ մարդատար ավտոմեքենայի բեռը կարող է հետևից դուրս ցցվել մինչև իր երկարության 10 %-ը, իսկ եթե բեռը անբաժանելի է՝ մինչև 15 %-ը. այն պետք է նշվի V-20 ազդանշանով։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '211')
   and explanation = $q$Այո, մարդատար մեքենայի բեռը կարող է դուրս ցցվել հետևից մինչև մեքենայի երկարության 15%-ը:$q$;
-- lordokami|1641 [es] explanation
update public.question_translations set explanation = $q$Los animales conducidos en rebaño o manada irán al paso, lo más cerca posible del borde derecho de la vía y sin ocupar nunca más de la mitad derecha de la calzada (art. 127.1.c RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1641')
   and explanation = $q$Un rebaño que circula por una carretera convencional sin vía pecuaria debe hacerlo por el arcén derecho, en el sentido de su marcha.$q$;
-- lordokami|1641 [en] explanation
update public.question_translations set explanation = $q$Animals driven in a herd or flock must go at a walking pace, as close as possible to the right-hand edge of the road and never occupying more than the right half of the carriageway (Art. 127.1.c RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1641')
   and explanation = $q$A herd travelling on a conventional road with no drovers' road must do so along the right-hand shoulder, in the direction it is moving.$q$;
-- lordokami|1641 [ru] explanation
update public.question_translations set explanation = $q$Животные, перегоняемые стадом, идут шагом, как можно ближе к правому краю дороги и никогда не занимают более правой половины проезжей части (ст. 127.1.c RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1641')
   and explanation = $q$Стадо, движущееся по обычной дороге без скотопрогонного пути, должно идти по правой обочине в направлении своего движения.$q$;
-- lordokami|1641 [hy] explanation
update public.question_translations set explanation = $q$Հոտով կամ նախիրով վարվող կենդանիները պետք է շարժվեն քայլքով, ճանապարհի աջ եզրին հնարավորինս մոտ և երբեք չզբաղեցնեն երթևեկելի մասի աջ կեսից ավելին (RGC 127-րդ հոդվածի 1.c կետ):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1641')
   and explanation = $q$Առանց անասնապահական ուղու սովորական ճանապարհով շարժվող հոտը պետք է շարժվի աջ գոտեմասով՝ իր շարժման ուղղությամբ:$q$;
-- lordokami|180 [es] explanation
update public.question_translations set explanation = $q$De noche y sin condiciones atmosféricas adversas, no es correcto llevar encendida la luz antiniebla delantera: solo puede usarse con visibilidad disminuida o en tramos estrechos con muchas curvas (art. 106.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '180')
   and explanation = $q$En un tramo recto, de noche y sin condiciones adversas, no es correcto circular con la luz de largo alcance si puede deslumbrar a otros usuarios.$q$;
-- lordokami|180 [en] explanation
update public.question_translations set explanation = $q$At night with no adverse weather, it is not correct to drive with the front fog lights on: they may only be used when visibility is reduced or on narrow stretches with many bends (Art. 106.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '180')
   and explanation = $q$On a straight stretch, at night and with no adverse conditions, it is not correct to drive with full-beam headlights on if they might dazzle other users.$q$;
-- lordokami|180 [ru] explanation
update public.question_translations set explanation = $q$Ночью, без неблагоприятных погодных условий, неправильно ехать с включёнными передними противотуманными фарами: их можно использовать только при ухудшенной видимости или на узких участках с множеством поворотов (ст. 106.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '180')
   and explanation = $q$На прямом участке, ночью, без неблагоприятных условий, неправильно двигаться с дальним светом, если это может ослепить других участников движения.$q$;
-- lordokami|180 [hy] explanation
update public.question_translations set explanation = $q$Գիշերը, առանց անբարենպաստ եղանակային պայմանների, ճիշտ չէ շարժվել միացրած առջևի հակամառախուղային լույսերով. դրանք կարելի է օգտագործել միայն տեսանելիության վատացման դեպքում կամ բազմաթիվ ոլորաններով նեղ հատվածներում (RGC 106-րդ հոդվածի 2-րդ կետ):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '180')
   and explanation = $q$Ուղիղ հատվածում, գիշերը և առանց անբարենպաստ պայմանների, ճիշտ չէ շարժվել հեռահար լույսով, եթե այն կարող է կուրացնել մյուս օգտագործողներին:$q$;
-- lordokami|1279 [es] explanation
update public.question_translations set explanation = $q$Los demás conductores deben facilitar, en la medida de lo posible, la incorporación a la circulación de cualquier vehículo, especialmente la de los de transporte colectivo de viajeros que salen de una parada señalizada (art. 73 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1279')
   and explanation = $q$Cuando un vehículo se incorpore a la circulación, es obligatorio facilitar la maniobra a todos los vehículos, sin excepción.$q$;
-- lordokami|1279 [en] explanation
update public.question_translations set explanation = $q$Other drivers must make it easier, as far as possible, for any vehicle to merge into traffic, especially public passenger transport vehicles pulling out from a marked stop (Art. 73 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1279')
   and explanation = $q$When a vehicle joins traffic, all vehicles, without exception, must make the manoeuvre easier.$q$;
-- lordokami|1279 [ru] explanation
update public.question_translations set explanation = $q$Остальные водители должны по возможности облегчать выезд на проезжую часть любому транспортному средству, особенно общественному пассажирскому транспорту, отправляющемуся с обозначенной остановки (ст. 73 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1279')
   and explanation = $q$Когда автомобиль включается в движение, все без исключения водители обязаны облегчить ему выполнение этого манёвра.$q$;
-- lordokami|1279 [hy] explanation
update public.question_translations set explanation = $q$Մյուս վարորդները պետք է հնարավորության սահմաններում հեշտացնեն ցանկացած տրանսպորտային միջոցի երթևեկությանը միանալը, հատկապես ուղևորափոխադրման հասարակական տրանսպորտի, որը շարժվում է նշված կանգառից (RGC 73-րդ հոդված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1279')
   and explanation = $q$Երբ տրանսպորտային միջոցը միանում է երթևեկությանը, պարտադիր է հեշտացնել այդ մանևրը բոլոր տրանսպորտային միջոցների համար, առանց բացառության:$q$;
-- lordokami|1473 [es] explanation
update public.question_translations set explanation = $q$Fuera de poblado, en calzadas con varios carriles por sentido, se circula normalmente por el carril situado más a la derecha; el resto solo cuando las circunstancias lo aconsejen y sin entorpecer a quien siga (art. 31.1 RGC). Por eso, como norma general, no se debe permanecer en el carril izquierdo.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1473')
   and explanation = $q$Como norma general, no está permitido mantenerse en el carril de la izquierda una vez finalizado el adelantamiento; debe volverse al carril de la derecha.$q$;
-- lordokami|1473 [en] explanation
update public.question_translations set explanation = $q$Outside built-up areas, on carriageways with several lanes in one direction, you normally drive in the right-most lane; the others only when traffic or road circumstances advise it and without hindering following vehicles (Art. 31.1 RGC). So, as a general rule, you should not stay in the left-hand lane.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1473')
   and explanation = $q$As a general rule, staying in the left-hand lane once overtaking is finished is not allowed; you must return to the right-hand lane.$q$;
-- lordokami|1473 [ru] explanation
update public.question_translations set explanation = $q$Вне населённого пункта на дорогах с несколькими полосами в одном направлении обычно едут по крайней правой полосе; остальными пользуются только когда это оправдано обстановкой и не мешая движущимся сзади (ст. 31.1 RGC). Поэтому, как правило, оставаться на левой полосе нельзя.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1473')
   and explanation = $q$Как правило, после завершения обгона нельзя оставаться на левой полосе — необходимо вернуться на правую полосу.$q$;
-- lordokami|1473 [hy] explanation
update public.question_translations set explanation = $q$Բնակավայրից դուրս, մեկ ուղղությամբ մի քանի գոտի ունեցող երթևեկելի մասերում սովորաբար շարժվում են ամենաաջ գոտով, իսկ մյուսներից օգտվում են միայն այն դեպքում, երբ դա պայմանավորված է երթևեկության կամ ճանապարհի պայմաններով և չի խոչընդոտում հետևից եկողներին (RGC 31-րդ հոդվածի 1-ին կետ): Ուստի որպես ընդհանուր կանոն՝ չի կարելի մնալ ձախ գոտում:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1473')
   and explanation = $q$Որպես ընդհանուր կանոն, չի թույլատրվում մնալ ձախ գոտում առաջ անցնելն ավարտելուց հետո. պետք է վերադառնալ աջ գոտի:$q$;
-- lordokami|275 [es] explanation
update public.question_translations set explanation = $q$Según el Anexo I del RGC (marcas M-1.6 y M-1.7), los demás vehículos pueden utilizar el carril reservado para autobuses delimitado con línea discontinua únicamente para realizar determinadas maniobras permitidas, como giros o cambios de carril, respetando la prioridad de los vehículos que circulan por él.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '275')
   and explanation = $q$Un turismo puede utilizar un tramo de carril bus delimitado por línea discontinua para realizar cualquier maniobra que no sea parar, estacionar, cambiar de sentido o adelantar.$q$;
-- lordokami|275 [en] explanation
update public.question_translations set explanation = $q$Under Annex I RGC (road markings M-1.6 and M-1.7), other vehicles may use a bus lane marked with a broken line only to carry out certain permitted manoeuvres, such as turns or lane changes, respecting the priority of vehicles travelling in it.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '275')
   and explanation = $q$A car may use a stretch of bus lane marked with a broken line to carry out any manoeuvre other than stopping, parking, making a U-turn or overtaking.$q$;
-- lordokami|275 [ru] explanation
update public.question_translations set explanation = $q$Согласно Приложению I к RGC (разметка M-1.6 и M-1.7), другие транспортные средства могут использовать полосу для автобусов, обозначенную прерывистой линией, только для определённых разрешённых манёвров, например поворотов или перестроений, соблюдая приоритет транспортных средств, движущихся по этой полосе.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '275')
   and explanation = $q$Легковой автомобиль может использовать участок полосы для автобусов, обозначенный прерывистой линией, для выполнения любого манёвра, кроме остановки, стоянки, разворота или обгона.$q$;
-- lordokami|275 [hy] explanation
update public.question_translations set explanation = $q$RGC-ի I հավելվածի (M-1.6 և M-1.7 գծանշումներ) համաձայն՝ մյուս տրանսպորտային միջոցները կարող են օգտագործել ընդհատվող գծով սահմանազատված ավտոբուսների գոտին միայն որոշակի թույլատրված մանևրների համար, օրինակ՝ թեքվելու կամ գոտի փոխելու համար, պահպանելով այդ գոտով երթևեկող մեքենաների առաջնահերթությունը։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '275')
   and explanation = $q$Մարդատար ավտոմեքենան կարող է օգտագործել ընդհատվող գծով սահմանազատված ավտոբուսի գոտու հատվածը ցանկացած մանևր կատարելու համար, բացի կանգ առնելուց, կայանելուց, ուղղությունը փոխելուց կամ առաջ անցնելուց:$q$;
-- lordokami|1357 [es] explanation
update public.question_translations set explanation = $q$No. El art. 36.2 RGC prohíbe a los conductores de ciclomotores circular en posición paralela; solo los conductores de bicicletas pueden circular en columna de a dos por el arcén.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1357')
   and explanation = $q$Los ciclomotores pueden circular por el arcén en columna de a dos de forma excepcional, cuando el arcén sea transitable y suficiente.$q$;
-- lordokami|1357 [en] explanation
update public.question_translations set explanation = $q$No. Article 36.2 RGC prohibits moped riders from riding side by side; only cyclists may ride two abreast on the shoulder.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1357')
   and explanation = $q$Mopeds may exceptionally travel two abreast on the shoulder, when it is usable and sufficient.$q$;
-- lordokami|1357 [ru] explanation
update public.question_translations set explanation = $q$Нет. Ст. 36.2 RGC запрещает водителям мопедов двигаться параллельно (рядом друг с другом); по обочине по два в ряд могут ехать только велосипедисты.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1357')
   and explanation = $q$Мопеды могут в порядке исключения двигаться по обочине по два в ряд, когда обочина проезжая и достаточно широкая.$q$;
-- lordokami|1357 [hy] explanation
update public.question_translations set explanation = $q$Ոչ։ RGC-ի 36.2 հոդվածն արգելում է մոպեդների վարորդներին երթևեկել զուգահեռ դիրքով. եզրագոտիով երկուական շարքով կարող են երթևեկել միայն հեծանվորդները։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1357')
   and explanation = $q$Մոպեդները կարող են բացառապես շարժվել եզրաքարով երկու-երկու շարքով, երբ եզրաքարը անցանելի և բավարար է:$q$;
-- lordokami|1107 [es] explanation
update public.question_translations set explanation = $q$Es aconsejable utilizar guantes incluso en verano para proteger las manos en caso de caída; además, desde el 1 de octubre de 2026 los guantes de protección son obligatorios para los conductores y pasajeros de motocicletas en las vías interurbanas (art. 118.1.b RGC), pero no en todo tipo de vías.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1107')
   and explanation = $q$Si se conduce una motocicleta, es aconsejable utilizar guantes incluso en verano, para proteger las manos en caso de caída.$q$;
-- lordokami|1107 [en] explanation
update public.question_translations set explanation = $q$It is advisable to wear gloves even in summer to protect the hands in the event of a fall; moreover, since 1 October 2026 protective gloves are mandatory for motorcycle riders and passengers on interurban roads (Art. 118.1.b RGC), though not on all types of roads.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1107')
   and explanation = $q$When riding a motorcycle, it is advisable to use gloves even in summer, to protect the hands in the event of a fall.$q$;
-- lordokami|1107 [ru] explanation
update public.question_translations set explanation = $q$Перчатки рекомендуется использовать даже летом, чтобы защитить руки при падении; кроме того, с 1 октября 2026 года защитные перчатки обязательны для водителей и пассажиров мотоциклов на загородных дорогах (ст. 118.1.b RGC), но не на всех типах дорог.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1107')
   and explanation = $q$Если вы управляете мотоциклом, рекомендуется использовать перчатки даже летом, чтобы защитить руки в случае падения.$q$;
-- lordokami|1107 [hy] explanation
update public.question_translations set explanation = $q$Խորհուրդ է տրվում ձեռնոցներ կրել նույնիսկ ամռանը՝ ընկնելու դեպքում ձեռքերը պաշտպանելու համար. բացի այդ, 2026 թվականի հոկտեմբերի 1-ից մոտոցիկլետների վարորդների և ուղևորների համար պաշտպանիչ ձեռնոցները պարտադիր են միջքաղաքային ճանապարհներին (RGC, 118.1 հոդվածի b կետ), բայց ոչ բոլոր տեսակի ճանապարհներին։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1107')
   and explanation = $q$Եթե մոտոցիկլ եք վարում, խորհուրդ է տրվում ձեռնոցներ օգտագործել նույնիսկ ամռանը՝ ընկնելու դեպքում ձեռքերը պաշտպանելու համար:$q$;
-- lordokami|1293 [es] explanation
update public.question_translations set explanation = $q$Sí. Los guantes protegen las manos en caso de caída; además, desde el 1 de octubre de 2026 son obligatorios en las vías interurbanas (art. 118.1.b RGC), y en vía urbana siguen siendo aconsejables.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1293')
   and explanation = $q$Es aconsejable que los conductores de motocicletas lleven guantes, para proteger las manos en caso de caída.$q$;
-- lordokami|1293 [en] explanation
update public.question_translations set explanation = $q$Yes. Gloves protect the hands in the event of a fall; moreover, since 1 October 2026 they are mandatory on interurban roads (Art. 118.1.b RGC), and in urban areas they remain advisable.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1293')
   and explanation = $q$It is advisable for motorcyclists to wear gloves, to protect their hands in the event of a fall.$q$;
-- lordokami|1293 [ru] explanation
update public.question_translations set explanation = $q$Да. Перчатки защищают руки при падении; кроме того, с 1 октября 2026 года они обязательны на загородных дорогах (ст. 118.1.b RGC), а в городе по-прежнему рекомендуются.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1293')
   and explanation = $q$Водителям мотоциклов рекомендуется носить перчатки для защиты рук в случае падения.$q$;
-- lordokami|1293 [hy] explanation
update public.question_translations set explanation = $q$Այո։ Ձեռնոցները պաշտպանում են ձեռքերը ընկնելու դեպքում. բացի այդ, 2026 թվականի հոկտեմբերի 1-ից դրանք պարտադիր են միջքաղաքային ճանապարհներին (RGC, 118.1 հոդվածի b կետ), իսկ քաղաքային ճանապարհներին մնում են խորհուրդ տրվող։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1293')
   and explanation = $q$Խորհուրդ է տրվում, որ մոտոցիկլների վարորդները կրեն ձեռնոցներ՝ ընկնելու դեպքում ձեռքերը պաշտպանելու համար:$q$;
-- lordokami|155985 [es] b
update public.question_translations set option_b = $q$Sí, a un menor de hasta 22 kg capaz de sentarse por sí solo, en un asiento adicional homologado.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155985')
   and option_b = $q$Sí, a un menor de hasta siete años en un asiento adicional homologado.$q$;
-- lordokami|155985 [es] explanation
update public.question_translations set explanation = $q$Una persona mayor de edad puede transportar en una bicicleta de una sola plaza a un menor de hasta 22 kg que pueda sentarse por sí solo, en un asiento adicional homologado (art. 154.1 y 154.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155985')
   and explanation = $q$Una persona mayor de edad puede transportar en bicicleta a un menor de hasta siete años en un asiento adicional homologado.$q$;
-- lordokami|155985 [en] b
update public.question_translations set option_b = $q$Yes, a child weighing up to 22 kg who can sit up on their own, in an approved additional seat.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155985')
   and option_b = $q$Yes, a child up to seven years old in an approved additional seat.$q$;
-- lordokami|155985 [en] explanation
update public.question_translations set explanation = $q$An adult may carry on a single-seat bicycle a child weighing up to 22 kg who can sit up unaided, in an approved additional seat (Art. 154.1 and 154.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155985')
   and explanation = $q$An adult may carry a child of up to seven years old on a bicycle in an approved additional seat.$q$;
-- lordokami|155985 [ru] b
update public.question_translations set option_b = $q$Да, ребёнка весом до 22 кг, способного сидеть самостоятельно, в дополнительном сертифицированном кресле.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155985')
   and option_b = $q$Да, ребёнка в возрасте до семи лет в дополнительном сертифицированном кресле.$q$;
-- lordokami|155985 [ru] explanation
update public.question_translations set explanation = $q$Совершеннолетний может перевозить на одноместном велосипеде ребёнка весом до 22 кг, способного сидеть самостоятельно, в дополнительном сертифицированном кресле (ст. 154.1 и 154.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155985')
   and explanation = $q$Совершеннолетний может перевозить на велосипеде ребёнка до семи лет в дополнительном сертифицированном кресле.$q$;
-- lordokami|155985 [hy] b
update public.question_translations set option_b = $q$Այո, մինչև 22 կգ քաշով երեխային, որը կարող է ինքնուրույն նստել, հավաստագրված լրացուցիչ նստատեղում:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155985')
   and option_b = $q$Այո, մինչև յոթ տարեկան անչափահասին՝ հավաստագրված լրացուցիչ նստատեղում:$q$;
-- lordokami|155985 [hy] explanation
update public.question_translations set explanation = $q$Չափահաս անձը կարող է մեկտեղանի հեծանիվով փոխադրել մինչև 22 կգ քաշով երեխայի, որը կարող է ինքնուրույն նստել, հավաստագրված լրացուցիչ նստատեղում (RGC, 154.1 և 154.2 հոդվածներ)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155985')
   and explanation = $q$Չափահաս անձը կարող է հեծանիվով փոխադրել մինչև յոթ տարեկան երեխային՝ հաստատված լրացուցիչ նստատեղում:$q$;
-- lordokami|514 [es] c
update public.question_translations set option_c = $q$Sí, a un menor de hasta 22 kg capaz de sentarse por sí solo, siempre que lo haga en un asiento adicional homologado.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '514')
   and option_c = $q$Sí, a un menor de hasta siete años siempre que lo haga en un asiento adicional homologado.$q$;
-- lordokami|514 [es] explanation
update public.question_translations set explanation = $q$El conductor mayor de edad de una bicicleta puede transportar como pasajero a un menor de hasta 22 kg capaz de sentarse por sí solo, siempre que vaya en un asiento adicional homologado (art. 154.1 y 154.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '514')
   and explanation = $q$El conductor de una bicicleta puede transportar como pasajero a un menor de hasta siete años, siempre que lo haga en un asiento adicional homologado.$q$;
-- lordokami|514 [en] c
update public.question_translations set option_c = $q$Yes, a child weighing up to 22 kg who can sit up on their own, provided they are in an approved additional seat.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '514')
   and option_c = $q$Yes, a child up to seven years old, provided they are in an approved additional seat.$q$;
-- lordokami|514 [en] explanation
update public.question_translations set explanation = $q$An adult cyclist may carry as a passenger a child weighing up to 22 kg who can sit up unaided, provided the child is in an approved additional seat (Art. 154.1 and 154.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '514')
   and explanation = $q$The rider of a bicycle may carry a passenger of up to seven years old, provided they are seated in an approved additional seat.$q$;
-- lordokami|514 [ru] c
update public.question_translations set option_c = $q$Да, ребёнка весом до 22 кг, способного сидеть самостоятельно, если он находится в дополнительном сертифицированном кресле.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '514')
   and option_c = $q$Да, ребёнка до семи лет, если он находится в дополнительном сертифицированном кресле.$q$;
-- lordokami|514 [ru] explanation
update public.question_translations set explanation = $q$Совершеннолетний велосипедист может перевозить в качестве пассажира ребёнка весом до 22 кг, способного сидеть самостоятельно, при условии что он находится в дополнительном сертифицированном кресле (ст. 154.1 и 154.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '514')
   and explanation = $q$Велосипедист может перевозить в качестве пассажира ребёнка до семи лет, при условии что это делается в дополнительном сертифицированном кресле.$q$;
-- lordokami|514 [hy] c
update public.question_translations set option_c = $q$Այո, մինչև 22 կգ քաշով երեխային, որը կարող է ինքնուրույն նստել, եթե նա տեղավորված է հաստատված լրացուցիչ նստատեղում:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '514')
   and option_c = $q$Այո, մինչև յոթ տարեկան երեխային, եթե նա տեղավորված է հաստատված լրացուցիչ նստատեղում:$q$;
-- lordokami|514 [hy] explanation
update public.question_translations set explanation = $q$Չափահաս հեծանվորդը կարող է ուղևոր տեղափոխել մինչև 22 կգ քաշով երեխային, որը կարող է ինքնուրույն նստել, եթե նա գտնվում է հաստատված լրացուցիչ նստատեղում (RGC, 154.1 և 154.2 հոդվածներ)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '514')
   and explanation = $q$Հեծանիվի վարորդը կարող է ուղեկցորդ տանել մինչև յոթ տարեկան երեխային, եթե դա անում է հաստատված լրացուցիչ նստատեղում:$q$;
-- lordokami|753 [es] a
update public.question_translations set option_a = $q$Sí, aproximándose todo lo posible a la parte derecha de la vía, excepto en los tramos sin visibilidad, cuando afecten a la fluidez de la circulación y de noche o con visibilidad reducida.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '753')
   and option_a = $q$Sí, aproximándose todo lo posible a la parte derecha de la vía, excepto en los tramos sin visibilidad y cuando formen aglomeraciones de tráfico.$q$;
-- lordokami|753 [es] explanation
update public.question_translations set explanation = $q$Los ciclistas pueden circular en columna de a dos, por el arcén o, si no existe o no es transitable, por la parte imprescindible de la calzada. Deben ir en hilera en los tramos sin visibilidad, cuando afecten a la fluidez de la circulación, entre el ocaso y la salida del sol o con visibilidad reducida (art. 36.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '753')
   and explanation = $q$Las bicicletas tienen permitido circular en posición paralela, aproximándose todo lo posible a la parte derecha de la vía, excepto en tramos sin visibilidad y cuando formen aglomeraciones de tráfico.$q$;
-- lordokami|753 [en] a
update public.question_translations set option_a = $q$Yes, keeping as close as possible to the right-hand side of the road, except on stretches with no visibility, when they affect the flow of traffic, and at night or in poor visibility.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '753')
   and option_a = $q$Yes, keeping as close as possible to the right-hand side of the road, except on stretches with no visibility and when they would create traffic congestion.$q$;
-- lordokami|753 [en] explanation
update public.question_translations set explanation = $q$Cyclists may ride two abreast, on the shoulder or, if there is none or it is not usable, on the minimum necessary part of the carriageway. They must ride in single file on stretches with no visibility, when they affect the flow of traffic, between sunset and sunrise, or in poor visibility (Art. 36.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '753')
   and explanation = $q$Bicycles are allowed to ride side by side, keeping as close as possible to the right-hand side of the road, except on sections with no visibility and when forming traffic bunches.$q$;
-- lordokami|753 [ru] a
update public.question_translations set option_a = $q$Да, максимально приближаясь к правому краю дороги, кроме участков без видимости, случаев, когда они мешают плавности движения, а также в тёмное время суток и при плохой видимости.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '753')
   and option_a = $q$Да, при этом максимально приближаясь к правому краю дороги, кроме участков без видимости и случаев образования затора.$q$;
-- lordokami|753 [ru] explanation
update public.question_translations set explanation = $q$Велосипедисты могут ехать колонной по двое — по обочине или, если её нет либо она непроезжая, по минимально необходимой части проезжей части. В один ряд они обязаны ехать на участках без видимости, когда мешают потоку движения, от заката до восхода и при плохой видимости (ст. 36.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '753')
   and explanation = $q$Велосипедам разрешается двигаться параллельно, максимально приближаясь к правой стороне дороги, кроме участков без видимости и при образовании скоплений транспорта.$q$;
-- lordokami|753 [hy] a
update public.question_translations set option_a = $q$Այո, հնարավորինս մոտենալով ճանապարհի աջ մասին, բացառությամբ տեսանելիություն չունեցող հատվածների, այն դեպքերի, երբ խոչընդոտում են երթևեկության անխափանությանը, ինչպես նաև գիշերը կամ վատ տեսանելիության պայմաններում:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '753')
   and option_a = $q$Այո, հնարավորինս մոտենալով ճանապարհի աջ մասին, բացառությամբ տեսանելիություն չունեցող հատվածների և երբ առաջանում են երթևեկության կուտակումներ:$q$;
-- lordokami|753 [hy] explanation
update public.question_translations set explanation = $q$Հեծանվորդները կարող են երթևեկել երկուական շարասյունով՝ երթևեկելի եզրագոտով, իսկ եթե այն չկա կամ անանցանելի է՝ երթևեկելի մասի նվազագույն անհրաժեշտ հատվածով: Մեկ շարքով նրանք պարտավոր են շարժվել տեսանելիություն չունեցող հատվածներում, երբ խանգարում են երթևեկության անխափանությանը, մայրամուտից մինչև արևածագ և վատ տեսանելիության պայմաններում (RGC 36-րդ հոդվածի 2-րդ կետ):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '753')
   and explanation = $q$Հեծանիվներին թույլատրվում է շարժվել զուգահեռ դիրքում՝ հնարավորինս մոտենալով ճանապարհի աջ մասին, բացի տեսանելիություն չունեցող հատվածներում և երբ երթևեկային կուտակումներ են ստեղծում:$q$;
-- rd518-2026|071 [es] explanation
update public.question_translations set explanation = $q$Por el arcén transitable y suficiente los ciclistas pueden circular en columna de a dos, también de noche. Solo si deben ocupar la calzada tienen que ir en hilera de noche, en tramos sin visibilidad o cuando afecten a la fluidez de la circulación (Art. 36.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '071')
   and explanation = $q$De noche los ciclistas van siempre en fila de uno, aunque el arcén sea ancho y practicable. La columna de a dos solo es posible de día y en buenas condiciones de visibilidad. Si no hay arcén utilizable, pueden ocupar la parte mínima necesaria de la calzada.$q$;
-- rd518-2026|071 [en] explanation
update public.question_translations set explanation = $q$On a passable and sufficient shoulder, cyclists may ride two abreast, even at night. Only if they have to use the carriageway must they ride in single file at night, on stretches without visibility or when they affect the flow of traffic (Art. 36.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '071')
   and explanation = $q$At night cyclists always ride in single file, even if the shoulder is wide and usable. Riding two abreast is possible only by day and in good visibility. If there is no usable shoulder they may take the minimum necessary part of the carriageway.$q$;
-- rd518-2026|071 [ru] explanation
update public.question_translations set explanation = $q$По пригодной и достаточной обочине велосипедисты могут ехать колонной по двое, в том числе ночью. Только если им приходится занимать проезжую часть, они обязаны ехать в один ряд ночью, на участках без видимости или когда мешают движению (ст. 36.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '071')
   and explanation = $q$Ночью велосипедисты всегда едут в один ряд, даже если обочина широкая и проезжая. Колонной по двое можно ехать только днём и при хорошей видимости. Если пригодной обочины нет, можно занять минимально необходимую часть проезжей части.$q$;
-- rd518-2026|071 [hy] explanation
update public.question_translations set explanation = $q$Պիտանի և բավարար երթևեկելի եզրագոտիով հեծանվորդները կարող են երթևեկել երկուական շարասյունով, այդ թվում՝ գիշերը։ Միայն եթե ստիպված են զբաղեցնել երթևեկելի մասը, նրանք պետք է մեկ շարքով երթևեկեն գիշերը, տեսանելիություն չունեցող հատվածներում կամ երբ խանգարում են երթևեկության հոսքին (RGC, հոդված 36.2)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '071')
   and explanation = $q$Գիշերը հեծանվորդները միշտ երթևեկում են մեկ շարքով, նույնիսկ եթե երթևեկելի եզրագոտին լայն է և անցանելի։ Երկուական շարասյունով կարելի է երթևեկել միայն ցերեկը և լավ տեսանելիության պայմաններում։ Եթե պիտանի երթևեկելի եզրագոտի չկա, կարելի է զբաղեցնել երթևեկելի մասի նվազագույն անհրաժեշտ հատվածը։$q$;
-- rd518-2026|034 [es] explanation
update public.question_translations set explanation = $q$No. El Reglamento General de Circulación no obliga al peatón a usar una acera determinada: con aceras a ambos lados puede utilizar cualquiera, sin que influya el sentido de su marcha, y siempre sin entorpecer a los demás (arts. 121 y 152 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '034')
   and explanation = $q$Hasta el 30 de septiembre de 2026 había que ir por la acera de la derecha. Ahora el peatón puede usar cualquiera de las dos, sin que influya el sentido en que camina. Eso sí, sigue debiendo moverse sin estorbar a los demás.$q$;
-- rd518-2026|034 [en] explanation
update public.question_translations set explanation = $q$No. The General Traffic Regulation does not oblige pedestrians to use a particular pavement: with pavements on both sides they may use either one, whatever direction they are walking, and always without getting in other people's way (Arts. 121 and 152 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '034')
   and explanation = $q$Until 30 September 2026 pedestrians had to keep to the right-hand pavement. Now they may use either one, whatever direction they are walking. They must still move without getting in other people's way.$q$;
-- rd518-2026|034 [ru] explanation
update public.question_translations set explanation = $q$Нет. Общий регламент движения не обязывает пешехода идти по определённому тротуару: если тротуары есть с обеих сторон, можно выбрать любой, независимо от направления движения, но не мешая другим (ст. 121 и 152 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '034')
   and explanation = $q$До 30 сентября 2026 года идти нужно было по правому тротуару. Теперь пешеход вправе выбрать любой из двух, независимо от направления. Но по-прежнему нужно двигаться так, чтобы не мешать другим.$q$;
-- rd518-2026|034 [hy] explanation
update public.question_translations set explanation = $q$Ոչ։ Երթևեկության ընդհանուր կանոնակարգը հետիոտնին չի պարտադրում օգտվել որևէ որոշակի մայթից․ եթե մայթեր կան երկու կողմերում, կարելի է օգտվել ցանկացածից՝ անկախ շարժման ուղղությունից, միշտ այնպես, որ ուրիշներին չխանգարի (RGC 121-րդ և 152-րդ հոդվածներ)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'rd518-2026' and source_ref = '034')
   and explanation = $q$Մինչև 2026 թվականի սեպտեմբերի 30-ը պետք էր քայլել աջ մայթով։ Այժմ հետիոտնն իրավունք ունի ընտրելու երկուսից ցանկացածը՝ անկախ ուղղությունից։ Սակայն առաջվա պես պետք է շարժվել այնպես, որ մյուսներին չխանգարի։$q$;
-- lordokami|1554 [es] explanation
update public.question_translations set explanation = $q$Sí. La señal P-1 solo advierte de la intersección y no concede prioridad; sin otra señal que la regule, el vehículo rojo debe ceder el paso a los vehículos que se aproximen por su derecha (art. 57.1 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1554')
   and explanation = $q$No, el vehículo rojo no está obligado a ceder el paso en esta intersección, al disponer de prioridad.$q$;
-- lordokami|1554 [en] explanation
update public.question_translations set explanation = $q$Yes. Sign P-1 only warns of the intersection ahead and gives no priority; with no sign regulating priority, the red vehicle must give way to vehicles approaching from its right (Art. 57.1 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1554')
   and explanation = $q$No, the red vehicle is not obliged to give way at this intersection, since it has priority.$q$;
-- lordokami|1554 [ru] explanation
update public.question_translations set explanation = $q$Да. Знак P-1 лишь предупреждает о перекрёстке и приоритета не даёт; при отсутствии знаков, регулирующих приоритет, красный автомобиль должен уступить дорогу транспортным средствам, приближающимся справа (ст. 57.1 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1554')
   and explanation = $q$Нет, красный автомобиль не обязан уступать дорогу на этом перекрёстке, так как он имеет приоритет.$q$;
-- lordokami|1554 [hy] explanation
update public.question_translations set explanation = $q$Այո։ P-1 նշանը միայն զգուշացնում է խաչմերուկի մասին և առաջնահերթություն չի տալիս․ առաջնահերթությունը կարգավորող նշանների բացակայության դեպքում կարմիր մեքենան պետք է ճանապարհ զիջի աջից մոտեցող մեքենաներին (RGC 57-րդ հոդվածի 1-ին կետ)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1554')
   and explanation = $q$Ոչ, կարմիր մեքենան պարտավոր չէ անցում տալ այս խաչմերուկում, քանի որ ունի առավելություն:$q$;
-- lordokami|1025 [es] explanation
update public.question_translations set explanation = $q$Sobre una carretera convencional, estas señales de orientación de fondo blanco indican el desvío hacia otra carretera convencional (aquí la N-331); los nombres de población son los destinos a los que se llega por ella, no una salida hacia autopista o autovía.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1025')
   and explanation = $q$Sobre una carretera convencional, estas señales de preseñalización de desvío indican el acceso hacia otra carretera convencional, no hacia una autopista, autovía o población concreta.$q$;
-- lordokami|1025 [en] explanation
update public.question_translations set explanation = $q$On a conventional road, these white-background direction signs indicate the turn-off towards another conventional road (here the N-331); the town names are the destinations reached along it, not an exit to a motorway or dual carriageway.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1025')
   and explanation = $q$On a conventional road, these diversion pre-warning signs indicate access to another conventional road, not to a motorway, dual carriageway or a specific town.$q$;
-- lordokami|1025 [ru] explanation
update public.question_translations set explanation = $q$На обычной дороге эти указатели на белом фоне обозначают съезд на другую обычную дорогу (здесь N-331); названия населённых пунктов — это пункты назначения по ней, а не выезд на автомагистраль или скоростную дорогу.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1025')
   and explanation = $q$На обычной дороге эти предварительные указатели объезда обозначают выезд на другую обычную дорогу, а не на автомагистраль, скоростную дорогу или конкретный населённый пункт.$q$;
-- lordokami|1025 [hy] explanation
update public.question_translations set explanation = $q$Սովորական ճանապարհի վրա սպիտակ ֆոնով այս ցուցանիշները ցույց են տալիս շեղում դեպի մեկ այլ սովորական ճանապարհ (այստեղ՝ N-331)․ բնակավայրերի անունները այդ ճանապարհով հասանելի նպատակակետերն են, այլ ոչ թե ելք դեպի ավտոմայրուղի կամ արագընթաց ճանապարհ։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1025')
   and explanation = $q$Սովորական ճանապարհի վրա, շրջանցման այս նախանշման նշանները ցույց են տալիս մուտքը դեպի այլ սովորական ճանապարհ, ոչ թե դեպի ավտոմայրուղի, արագընթաց ճանապարհ կամ կոնկրետ բնակավայր:$q$;
-- lordokami|1212 [es] explanation
update public.question_translations set explanation = $q$En un turismo (M1) el espejo exterior izquierdo es obligatorio en todo caso; el otro espejo mínimo es el interior, que solo se sustituye por un exterior derecho si no permite la visión trasera exigida (anexo III RGV).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1212')
   and explanation = $q$De los dos espejos exteriores exigidos, el izquierdo es siempre obligatorio en todos los turismos; el derecho puede sustituirse por el interior en ciertos casos, pero el izquierdo no.$q$;
-- lordokami|1212 [en] explanation
update public.question_translations set explanation = $q$In a car (M1) the left exterior mirror is compulsory in all cases; the other minimum mirror is the interior one, which is replaced by a right exterior mirror only if it does not give the required rear view (Annex III RGV).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1212')
   and explanation = $q$Of the two exterior mirrors required, the left one is always compulsory on every car; the right one can be replaced by the interior mirror in certain cases, but the left one cannot.$q$;
-- lordokami|1212 [ru] explanation
update public.question_translations set explanation = $q$В легковом автомобиле (M1) левое наружное зеркало обязательно во всех случаях; второе минимальное зеркало — внутреннее, и оно заменяется правым наружным только тогда, когда не обеспечивает требуемый обзор назад (приложение III RGV).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1212')
   and explanation = $q$Из двух требуемых наружных зеркал левое всегда обязательно для всех легковых автомобилей; правое в некоторых случаях может быть заменено внутренним зеркалом, а левое — нет.$q$;
-- lordokami|1212 [hy] explanation
update public.question_translations set explanation = $q$Մարդատար ավտոմեքենայում (M1) ձախ արտաքին հայելին պարտադիր է բոլոր դեպքերում․ երկրորդ նվազագույն հայելին ներքինն է, որը փոխարինվում է աջ արտաքինով միայն այն դեպքում, երբ չի ապահովում պահանջվող հետևի տեսանելիությունը (RGV, III հավելված)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1212')
   and explanation = $q$Պահանջվող երկու արտաքին հայելիներից ձախը միշտ պարտադիր է բոլոր մարդատար ավտոմեքենաներում; աջը կարող է որոշ դեպքերում փոխարինվել ներքին հայելիով, բայց ձախը՝ ոչ:$q$;
-- lordokami|1361 [es] explanation
update public.question_translations set explanation = $q$Esta señal de peligro advierte de la proximidad de una intersección con una vía a la izquierda, sobre la cual se tiene prioridad: quien circula por la vía principal tiene prioridad de paso sobre los vehículos que llegan por la izquierda (art. 56.4 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1361')
   and explanation = $q$Esta señal de peligro advierte de la proximidad de una intersección en la que la vía que llega por la izquierda tiene prioridad de paso.$q$;
-- lordokami|1361 [en] explanation
update public.question_translations set explanation = $q$This danger sign warns of an approaching intersection with a road on the left, where traffic on the main road has priority over vehicles joining from the left (Art. 56.4 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1361')
   and explanation = $q$This danger sign warns of the approach of an intersection where the road coming from the left has priority.$q$;
-- lordokami|1361 [ru] explanation
update public.question_translations set explanation = $q$Этот предупреждающий знак сообщает о приближении к перекрёстку с дорогой слева, где движущиеся по главной дороге имеют преимущество перед транспортом, выезжающим слева (ст. 56.4 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1361')
   and explanation = $q$Этот предупреждающий знак сообщает о приближении к перекрёстку, на котором дорога, подходящая слева, имеет преимущество проезда.$q$;
-- lordokami|1361 [hy] explanation
update public.question_translations set explanation = $q$Այս վտանգի նշանը զգուշացնում է ձախից հարող ճանապարհի հետ խաչմերուկի մոտենալու մասին, որտեղ գլխավոր ճանապարհով շարժվողներն առաջնահերթություն ունեն ձախից եկող մեքենաների նկատմամբ (RGC 56-րդ հոդվածի 4-րդ կետ)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1361')
   and explanation = $q$Այս վտանգի նշանը զգուշացնում է խաչմերուկի մոտիկության մասին, որտեղ ձախից եկող ճանապարհն ունի անցման առաջնահերթություն:$q$;
-- lordokami|155928 [es] explanation
update public.question_translations set explanation = $q$Esta señal (R-104) prohíbe la entrada solo a las motocicletas. Los ciclomotores tienen su propia señal de prohibición (R-105), por lo que pueden acceder a esta vía.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155928')
   and explanation = $q$Esta señal de vía reservada para ciclos no impide la circulación del ciclomotor cuando así lo indica expresamente la señal, por lo que sí está permitido en este caso.$q$;
-- lordokami|155928 [en] explanation
update public.question_translations set explanation = $q$This sign (R-104) prohibits entry only to motorcycles. Mopeds have their own prohibition sign (R-105), so they may enter this road.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155928')
   and explanation = $q$This lane-reserved-for-cycles sign does not prevent a moped from using it when the sign itself expressly allows it, so in this case it is permitted.$q$;
-- lordokami|155928 [ru] explanation
update public.question_translations set explanation = $q$Этот знак (R-104) запрещает въезд только мотоциклам. Для мопедов существует отдельный запрещающий знак (R-105), поэтому на эту дорогу они въезжать могут.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155928')
   and explanation = $q$Этот знак дороги, зарезервированной для велосипедов, не запрещает движение мопеда, если это прямо указано на самом знаке, поэтому в данном случае это разрешено.$q$;
-- lordokami|155928 [hy] explanation
update public.question_translations set explanation = $q$Այս նշանը (R-104) արգելում է մուտքը միայն մոտոցիկլետներին։ Մոպեդների համար գոյություն ունի առանձին արգելող նշան (R-105), ուստի նրանք կարող են մտնել այս ճանապարհ։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155928')
   and explanation = $q$Հեծանիվների համար վերապահված ուղու այս նշանը չի խոչընդոտում մոպեդի երթևեկությունը, երբ նշանը հստակորեն այդպես է նշում, ուստի այս դեպքում այն թույլատրված է:$q$;
-- lordokami|155908 [es] explanation
update public.question_translations set explanation = $q$Esta señal (R-114) prohíbe la entrada a las bicicletas. Los demás vehículos, como turismos o motocicletas, pueden acceder a la vía.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155908')
   and explanation = $q$Esta señal, al reservar la vía a otro tipo de tráfico (por ejemplo, ciclomotores o vehículos motorizados), impide el acceso a las bicicletas, que no están autorizadas a circular por ella.$q$;
-- lordokami|155908 [en] explanation
update public.question_translations set explanation = $q$This sign (R-114) prohibits entry to bicycles. Other vehicles, such as cars or motorcycles, may use the road.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155908')
   and explanation = $q$This sign, by reserving the road for another type of traffic (for example, mopeds or motor vehicles), prevents bicycles from entering, as they are not authorised to use it.$q$;
-- lordokami|155908 [ru] explanation
update public.question_translations set explanation = $q$Этот знак (R-114) запрещает въезд велосипедам. Другие транспортные средства, например легковые автомобили или мотоциклы, могут въезжать на дорогу.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155908')
   and explanation = $q$Этот знак, резервируя дорогу для другого вида транспорта (например, мопедов или моторизованных транспортных средств), запрещает доступ велосипедам, которым движение по ней не разрешено.$q$;
-- lordokami|155908 [hy] explanation
update public.question_translations set explanation = $q$Այս նշանը (R-114) արգելում է մուտքը հեծանիվներին։ Մյուս տրանսպորտային միջոցները, օրինակ՝ մարդատար ավտոմեքենաները և մոտոցիկլետները, կարող են մտնել ճանապարհ։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155908')
   and explanation = $q$Այս նշանը, ուղին այլ տեսակի երթևեկության համար վերապահելով (օրինակ՝ մոպեդների կամ մեքենայացված տրանսպորտային միջոցների), խանգարում է հեծանիվների մուտքին, որոնք իրավունք չունեն շարժվել դրանով:$q$;
-- lordokami|155906 [es] c
update public.question_translations set option_c = $q$Con una vía estrecha.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '155906')
   and option_c = $q$Con un vía estrecha.$q$;
-- lordokami|1625 [es] explanation
update public.question_translations set explanation = $q$El panel complementario con una cifra en metros (aquí, 200 m), colocado bajo una señal de peligro, indica la distancia que falta hasta el comienzo del peligro (art. 144.2 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1625')
   and explanation = $q$El panel complementario con una cifra en kilómetros, colocado bajo una señal, indica la distancia que falta hasta el comienzo del peligro o de la prescripción anunciada.$q$;
-- lordokami|1625 [en] explanation
update public.question_translations set explanation = $q$The supplementary plate with a figure in metres (here 200 m), placed under a hazard warning sign, indicates the distance remaining to the start of the hazard (Art. 144.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1625')
   and explanation = $q$The supplementary plate with a figure in kilometres, placed under a sign, indicates the distance remaining to the start of the hazard or requirement being announced.$q$;
-- lordokami|1625 [ru] explanation
update public.question_translations set explanation = $q$Дополнительная табличка с цифрой в метрах (здесь 200 м), размещённая под знаком опасности, показывает расстояние, оставшееся до начала опасности (ст. 144.2 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1625')
   and explanation = $q$Дополнительная табличка с указанием расстояния в километрах, размещённая под знаком, показывает расстояние, оставшееся до начала обозначенной опасности или предписания.$q$;
-- lordokami|1625 [hy] explanation
update public.question_translations set explanation = $q$Վտանգի նշանի տակ տեղադրված լրացուցիչ վահանակը՝ մետրերով թվանշանով (այստեղ՝ 200 մ), ցույց է տալիս մինչև վտանգի սկիզբը մնացած հեռավորությունը (RGC 144.2 հոդված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1625')
   and explanation = $q$Կիլոմետրերով թվանշան ունեցող լրացուցիչ վահանակը, որը տեղադրված է նշանի տակ, ցույց է տալիս մինչև ավետված վտանգի կամ կանոնակարգի սկիզբը մնացած հեռավորությունը:$q$;
-- lordokami|2026 [es] explanation
update public.question_translations set explanation = $q$Es obligatorio llevar el dispositivo luminoso de preseñalización de peligro V-16 (conectado); el triángulo ya no forma parte de la dotación obligatoria (anexo XII, apartado 1.a, RGV).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2026')
   and explanation = $q$Es obligatorio llevar en el vehículo un dispositivo de preseñalización de peligro (triángulos o el dispositivo V-16 conectado), sin que la forma concreta esté limitada a un único modelo.$q$;
-- lordokami|2026 [en] explanation
update public.question_translations set explanation = $q$It is compulsory to carry the V-16 connected hazard warning light in the vehicle; the warning triangle is no longer part of the mandatory equipment (Annex XII, section 1.a, RGV).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2026')
   and explanation = $q$It is compulsory to carry a danger pre-warning device in the vehicle (triangles or the connected V-16 device), without the specific form being limited to a single model.$q$;
-- lordokami|2026 [ru] explanation
update public.question_translations set explanation = $q$В автомобиле обязательно иметь световое устройство предупреждения об опасности V-16 (с подключением к сети); аварийный знак (треугольник) больше не входит в обязательную комплектацию (прил. XII, п. 1 a) RGV).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2026')
   and explanation = $q$Обязательно иметь в транспортном средстве аварийное сигнальное устройство (треугольники или включённое устройство V-16), при этом его конкретная форма не ограничена одной моделью.$q$;
-- lordokami|2026 [hy] explanation
update public.question_translations set explanation = $q$Տրանսպորտային միջոցում պարտադիր է ունենալ վտանգի նախանշման լուսային V-16 սարքը (միացված). եռանկյունը այլևս պարտադիր հանդերձանքի մաս չէ (RGV, XII հավելված, 1 կետ, a):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2026')
   and explanation = $q$Պարտադիր է տրանսպորտային միջոցում ունենալ վտանգի նախանշման սարք (եռանկյուններ կամ միացված V-16 սարք), առանց կոնկրետ ձևը սահմանափակելու մեկ մոդելով:$q$;
-- lordokami|2118 [es] explanation
update public.question_translations set explanation = $q$En la boca de un túnel no se puede entrar si el semáforo no permite el paso: ante la luz roja hay que esperar a que se apague, sin pasar con precaución (art. 96.3 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2118')
   and explanation = $q$Ante un semáforo en rojo a la entrada de un túnel hay que esperar a que se apague la luz roja (y se encienda la verde) antes de entrar, sin pasar con precaución.$q$;
-- lordokami|2118 [en] explanation
update public.question_translations set explanation = $q$You must not enter a tunnel if the traffic light at its mouth does not allow passage: at a red light you must wait until it goes off, rather than passing with caution (Art. 96.3 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2118')
   and explanation = $q$At a red traffic light at the entrance to a tunnel you must wait for the red light to go off (and the green one to come on) before entering, rather than passing with caution.$q$;
-- lordokami|2118 [ru] explanation
update public.question_translations set explanation = $q$Нельзя въезжать в туннель, если светофор у его входа не разрешает проезд: при красном сигнале нужно дождаться, пока он погаснет, а не проезжать с осторожностью (ст. 96.3 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2118')
   and explanation = $q$Перед красным светофором на въезде в туннель нужно дождаться, пока погаснет красный свет (и загорится зелёный), прежде чем въезжать, а не проезжать осторожно.$q$;
-- lordokami|2118 [hy] explanation
update public.question_translations set explanation = $q$Թունելի մուտքի լուսացույցի արգելքի դեպքում մտնել չի կարելի. կարմիր լույսի դեպքում պետք է սպասել, մինչև այն հանգչի, այլ ոչ թե զգուշությամբ անցնել (RGC 96.3 հոդված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2118')
   and explanation = $q$Թունելի մուտքի մոտ կարմիր լուսացույցի դեպքում պետք է սպասել, մինչև կարմիր լույսը հանգչի (և կանաչը վառվի), նախքան մտնելը, առանց զգուշությամբ անցնելու:$q$;
-- lordokami|2506 [es] explanation
update public.question_translations set explanation = $q$Al ver esta señal de fin de poblado todavía se circula dentro del poblado, donde el límite genérico máximo es de 50 km/h (art. 50 RGC); los límites de vía interurbana solo rigen tras sobrepasar la señal.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2506')
   and explanation = $q$En el instante en que se observa la señal, la velocidad máxima permitida es la que marca esa propia señal (50 km/h), con independencia del límite general de la vía.$q$;
-- lordokami|2506 [en] explanation
update public.question_translations set explanation = $q$On seeing this end-of-town sign you are still inside the built-up area, where the general maximum limit is 50 km/h (Art. 50 RGC); the open-road limits apply only after passing the sign.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2506')
   and explanation = $q$At the moment this sign is seen, the maximum permitted speed is the one it shows (50 km/h), regardless of the road's general limit.$q$;
-- lordokami|2506 [ru] explanation
update public.question_translations set explanation = $q$Когда вы видите этот знак конца населённого пункта, вы ещё находитесь в населённом пункте, где общий максимум составляет 50 км/ч (ст. 50 RGC); ограничения для дорог вне населённых пунктов действуют только после проезда знака.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2506')
   and explanation = $q$В момент, когда виден этот знак, максимально допустимая скорость — та, что указана на самом знаке (50 км/ч), независимо от общего ограничения на дороге.$q$;
-- lordokami|2506 [hy] explanation
update public.question_translations set explanation = $q$Բնակավայրի ավարտի այս նշանը տեսնելիս դեռ գտնվում եք բնակավայրի ներսում, որտեղ ընդհանուր առավելագույն արագությունը 50 կմ/ժ է (RGC 50 հոդված). միջքաղաքային ճանապարհի սահմանափակումները գործում են միայն նշանը անցնելուց հետո:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2506')
   and explanation = $q$Նշանը դիտարկելու պահին թույլատրված առավելագույն արագությունը այն է, որը ցույց է տալիս հենց այդ նշանը (50 կմ/ժ), անկախ ճանապարհի ընդհանուր սահմանափակումից:$q$;
-- lordokami|2551 [es] explanation
update public.question_translations set explanation = $q$Esta flecha curvada es la flecha de retorno (M-5.5): anuncia la proximidad de una línea continua que prohíbe circular por su izquierda, por lo que hay que desistir de adelantar o terminar el adelantamiento cuanto antes (anexo I, 4.3 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2551')
   and explanation = $q$Esta flecha curvada sobre la calzada indica un retorno, es decir, un lugar habilitado para cambiar el sentido de la marcha.$q$;
-- lordokami|2551 [en] a
update public.question_translations set option_a = $q$Return arrow.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2551')
   and option_a = $q$U-turn.$q$;
-- lordokami|2551 [en] explanation
update public.question_translations set explanation = $q$This curved arrow is the return arrow (M-5.5): it announces an approaching continuous line that prohibits driving to its left, so overtaking must not be started or must be completed as soon as possible (Annex I, 4.3 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2551')
   and explanation = $q$This curved arrow on the road surface indicates a turnaround point, that is, a place designated for making a U-turn.$q$;
-- lordokami|2551 [ru] a
update public.question_translations set option_a = $q$Стрелка возврата.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2551')
   and option_a = $q$Разворот.$q$;
-- lordokami|2551 [ru] explanation
update public.question_translations set explanation = $q$Эта изогнутая стрелка является стрелкой возврата (M-5.5): она предупреждает о приближении сплошной линии, запрещающей движение слева от неё, поэтому обгон нельзя начинать, а начатый нужно завершить как можно скорее (прил. I, п. 4.3 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2551')
   and explanation = $q$Эта изогнутая стрелка на проезжей части указывает место для разворота, то есть место, предназначенное для изменения направления движения.$q$;
-- lordokami|2551 [hy] a
update public.question_translations set option_a = $q$Վերադարձի սլաք։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2551')
   and option_a = $q$Հետադարձ։$q$;
-- lordokami|2551 [hy] explanation
update public.question_translations set explanation = $q$Այս կորագիծ սլաքը վերադարձի սլաքն է (M-5.5). այն նախազգուշացնում է մոտեցող անընդհատ գծի մասին, որն արգելում է նրա ձախ կողմով երթևեկելը, ուստի պետք է հրաժարվել առաջ անցնելուց կամ այն ավարտել հնարավորինս շուտ (RGC, I հավելված, 4.3 կետ):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2551')
   and explanation = $q$Ճանապարհի վրայի այս կորագիծ սլաքը ցույց է տալիս վերադարձի տեղ, այսինքն՝ շարժման ուղղությունը փոխելու համար հարմարեցված վայր:$q$;
-- lordokami|287 [es] explanation
update public.question_translations set explanation = $q$El conductor de un turismo debe llevar el dispositivo luminoso de preseñalización de peligro V-16 (anexo XII, apartado 1.a, RGV); el extintor y el aceite no forman parte de la dotación obligatoria.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '287')
   and explanation = $q$El conductor de un turismo está obligado a llevar un dispositivo de preseñalización de peligro (triángulos o V-16); el extintor y el aceite no son obligatorios con carácter general.$q$;
-- lordokami|287 [en] explanation
update public.question_translations set explanation = $q$The driver of a car must carry the V-16 hazard warning light (Annex XII, section 1.a, RGV); a fire extinguisher and spare oil are not part of the mandatory equipment.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '287')
   and explanation = $q$The driver of a car is required to carry a danger pre-warning device (triangles or V-16); a fire extinguisher and spare oil are not generally compulsory.$q$;
-- lordokami|287 [ru] explanation
update public.question_translations set explanation = $q$Водитель легкового автомобиля обязан иметь световое устройство предупреждения об опасности V-16 (прил. XII, п. 1 a) RGV); огнетушитель и масло не входят в обязательную комплектацию.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '287')
   and explanation = $q$Водитель легкового автомобиля обязан иметь аварийное сигнальное устройство (треугольники или V-16); огнетушитель и масло в общем случае не являются обязательными.$q$;
-- lordokami|287 [hy] explanation
update public.question_translations set explanation = $q$Մարդատար ավտոմեքենայի վարորդը պարտավոր է ունենալ վտանգի նախանշման լուսային V-16 սարքը (RGV, XII հավելված, 1 կետ, a). կրակմարիչը և յուղը պարտադիր հանդերձանքի մաս չեն:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '287')
   and explanation = $q$Մարդատար ավտոմեքենայի վարորդը պարտավոր է ունենալ վտանգի նախանշման սարք (եռանկյուններ կամ V-16); կրակմարիչը և յուղը ընդհանուր առմամբ պարտադիր չեն:$q$;
-- lordokami|2340 [es] b
update public.question_translations set option_b = $q$Por peatones, ciclos y, en su caso, vehículos de movilidad personal.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2340')
   and option_b = $q$peatones, ciclos y, en su caso, vehículos de movilidad personal.$q$;
-- lordokami|2340 [hy] b
update public.question_translations set option_b = $q$Հետիոտների, հեծանիվների և, անհրաժեշտության դեպքում, անհատական շարժունակության տրանսպորտային միջոցների կողմից:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2340')
   and option_b = $q$հետիոտների, հեծանիվների և, անհրաժեշտության դեպքում, անհատական շարժունակության տրանսպորտային միջոցների կողմից:$q$;
-- lordokami|2160 [es] explanation
update public.question_translations set explanation = $q$Esta señal de circulación prohibida (R-100) afecta a toda clase de vehículos, sin excepciones para motocicletas, turismos u otro tipo concreto.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2160')
   and explanation = $q$Esta señal de entrada prohibida afecta a toda clase de vehículos, sin excepciones para motocicletas, turismos u otro tipo concreto.$q$;
-- lordokami|2160 [en] explanation
update public.question_translations set explanation = $q$This traffic-prohibited sign (R-100) applies to all kinds of vehicles, with no exceptions for motorcycles, cars or any other specific type.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2160')
   and explanation = $q$This no-entry sign applies to all kinds of vehicles, with no exceptions for motorcycles, cars or any other specific type.$q$;
-- lordokami|2160 [ru] explanation
update public.question_translations set explanation = $q$Этот знак «Движение запрещено» (R-100) касается всех видов транспортных средств, без исключений для мотоциклов, легковых автомобилей или иного конкретного типа.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2160')
   and explanation = $q$Этот знак запрета въезда касается всех видов транспортных средств, без исключений для мотоциклов, легковых автомобилей или иного конкретного типа.$q$;
-- lordokami|2160 [hy] explanation
update public.question_translations set explanation = $q$Երթևեկության արգելքի այս նշանը (R-100) վերաբերում է բոլոր տեսակի տրանսպորտային միջոցներին, առանց բացառությունների մոտոցիկլետների, մարդատար ավտոմեքենաների կամ այլ կոնկրետ տեսակի համար:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2160')
   and explanation = $q$Մուտքի այս արգելքի նշանը վերաբերում է բոլոր տեսակի տրանսպորտային միջոցներին, առանց բացառությունների մոտոցիկլետների, մարդատար ավտոմեքենաների կամ այլ կոնկրետ տեսակի համար:$q$;
-- lordokami|290 [es] explanation
update public.question_translations set explanation = $q$Esta señal (S-970) indica la situación de un extintor de incendios y de un teléfono de emergencia (SOS), útiles en caso de avería o incidente.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '290')
   and explanation = $q$Esta señal indica la situación de un apartadero equipado con un extintor de incendios y un teléfono de emergencia, útil en caso de avería o incidente.$q$;
-- lordokami|290 [en] explanation
update public.question_translations set explanation = $q$This sign (S-970) indicates the location of a fire extinguisher and an emergency telephone (SOS), useful in case of breakdown or incident.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '290')
   and explanation = $q$This sign indicates the location of a passing bay equipped with a fire extinguisher and an emergency telephone, useful in case of breakdown or incident.$q$;
-- lordokami|290 [ru] explanation
update public.question_translations set explanation = $q$Этот знак (S-970) указывает местоположение огнетушителя и аварийного телефона (SOS), полезных в случае поломки или происшествия.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '290')
   and explanation = $q$Этот знак указывает местоположение площадки для остановки, оборудованной огнетушителем и телефоном экстренной связи, полезной в случае поломки или происшествия.$q$;
-- lordokami|290 [hy] explanation
update public.question_translations set explanation = $q$Այս նշանը (S-970) ցույց է տալիս հրդեհմարիչի և վթարային հեռախոսի (SOS) գտնվելու վայրը, որոնք օգտակար են խափանման կամ միջադեպի դեպքում:$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '290')
   and explanation = $q$Այս նշանը ցույց է տալիս կրակմարիչով և վթարային հեռախոսով հագեցած կանգառատեղի գտնվելու վայրը, որը օգտակար է խափանման կամ միջադեպի դեպքում:$q$;
-- lordokami|823 [es] explanation
update public.question_translations set explanation = $q$Esta señal (R-200) indica la prohibición de pasar sin detenerse: hay que parar antes de la línea de detención, con independencia de que exista o no tráfico en ese momento.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '823')
   and explanation = $q$Esta señal (STOP) indica la prohibición de pasar sin detenerse antes de la línea de detención, con independencia de que exista o no tráfico en ese momento.$q$;
-- lordokami|823 [en] explanation
update public.question_translations set explanation = $q$This sign (R-200) prohibits proceeding without stopping: you must stop before the stop line, whether or not there is any traffic at that moment.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '823')
   and explanation = $q$This sign (STOP) prohibits passing without stopping before the stop line, regardless of whether there is traffic at that moment or not.$q$;
-- lordokami|823 [ru] explanation
update public.question_translations set explanation = $q$Этот знак (R-200) запрещает проезд без остановки: нужно остановиться перед линией остановки независимо от того, есть ли в этот момент движение.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '823')
   and explanation = $q$Этот знак (STOP) запрещает проезд без остановки перед стоп-линией, независимо от того, есть ли в этот момент движение или нет.$q$;
-- lordokami|823 [hy] explanation
update public.question_translations set explanation = $q$Այս նշանը (R-200) արգելում է առանց կանգ առնելու անցնելը. պետք է կանգ առնել կանգառի գծից առաջ՝ անկախ նրանից՝ այդ պահին երթևեկություն կա, թե ոչ։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '823')
   and explanation = $q$Այս նշանը (STOP) ցույց է տալիս կանգառի գծից առաջ առանց կանգ առնելու անցնելու արգելքը, անկախ այն բանից՝ այդ պահին կա թե չկա երթևեկություն:$q$;
-- lordokami|1520 [es] explanation
update public.question_translations set explanation = $q$No. Desde el 1 de octubre de 2026 (RD 518/2026), el art. 118.2 RGC obliga a los ciclistas a llevar casco en vías interurbanas sin ninguna excepción: ya no existen las antiguas exenciones por rampas prolongadas, calor extremo o razones médicas.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1520')
   and explanation = $q$Los ciclistas pueden quitarse el casco en vías interurbanas en caso de rampas ascendentes prolongadas, en condiciones extremas de calor o por razones médicas.$q$;
-- lordokami|1520 [en] explanation
update public.question_translations set explanation = $q$No. Since 1 October 2026 (RD 518/2026), Art. 118.2 RGC requires cyclists to wear a helmet on interurban roads with no exceptions: the former exemptions for long uphill gradients, extreme heat or medical reasons no longer exist.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1520')
   and explanation = $q$Cyclists may remove their helmet on interurban roads in the case of prolonged uphill climbs, extreme heat conditions or for medical reasons.$q$;
-- lordokami|1520 [ru] explanation
update public.question_translations set explanation = $q$Нет. С 1 октября 2026 года (RD 518/2026) ст. 118.2 RGC обязывает велосипедистов носить шлем на межгородских дорогах без каких-либо исключений: прежних исключений для длинных подъёмов, сильной жары и медицинских причин больше нет.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1520')
   and explanation = $q$Велосипедисты могут снять шлем на загородных дорогах при длительных затяжных подъёмах, в условиях экстремальной жары или по медицинским показаниям.$q$;
-- lordokami|1520 [hy] explanation
update public.question_translations set explanation = $q$Ոչ։ 2026 թվականի հոկտեմբերի 1-ից (RD 518/2026) RGC-ի 118.2 հոդվածը հեծանվորդներին պարտավորեցնում է միջքաղաքային ճանապարհներին կրել սաղավարտ՝ առանց որևէ բացառության. երկար վերելքների, ծայրահեղ շոգի կամ բժշկական պատճառների նախկին բացառությունները այլևս չկան։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1520')
   and explanation = $q$Հեծանվորդները կարող են հանել սաղավարտը միջքաղաքային ճանապարհներում՝ երկարատև վերելքների, ծայրահեղ շոգ պայմանների կամ բժշկական պատճառներով:$q$;
-- lordokami|1705 [es] explanation
update public.question_translations set explanation = $q$No. El RD 518/2026 (en vigor desde el 1.10.2026) suprimió el art. 119.3 RGC, por lo que los distribuidores de mercancías ya no están exentos del cinturón de seguridad, ni en poblado ni fuera de él.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1705')
   and explanation = $q$Los distribuidores de mercancías están exentos de utilizar el cinturón de seguridad en vías de poblado cuando realicen operaciones frecuentes de carga y descarga.$q$;
-- lordokami|1705 [en] explanation
update public.question_translations set explanation = $q$No. RD 518/2026 (in force since 1 October 2026) repealed Art. 119.3 RGC, so goods distributors are no longer exempt from wearing a seat belt, either in built-up areas or outside them.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1705')
   and explanation = $q$Goods distributors are exempt from wearing a seat belt on urban roads when carrying out frequent loading and unloading operations.$q$;
-- lordokami|1705 [ru] explanation
update public.question_translations set explanation = $q$Нет. RD 518/2026 (в силе с 1 октября 2026 г.) отменил п. 3 ст. 119 RGC, поэтому развозчики товаров больше не освобождены от ремня безопасности ни в населённом пункте, ни за его пределами.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1705')
   and explanation = $q$Водители, занимающиеся развозкой товаров, освобождаются от использования ремня безопасности на дорогах населённого пункта при частых операциях погрузки и разгрузки.$q$;
-- lordokami|1705 [hy] explanation
update public.question_translations set explanation = $q$Ոչ։ RD 518/2026-ը (ուժի մեջ է 2026 թվականի հոկտեմբերի 1-ից) վերացրել է RGC-ի 119-րդ հոդվածի 3-րդ կետը, ուստի ապրանքների առաքիչներն այլևս ազատված չեն անվտանգության գոտի կրելուց՝ ո՛չ բնակավայրում, ո՛չ դրանից դուրս։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1705')
   and explanation = $q$Ապրանքների բաշխիչները ազատված են բնակավայրի ճանապարհներում անվտանգության գոտին օգտագործելուց, երբ կատարում են հաճախակի բեռնման և բեռնաթափման գործողություններ:$q$;
-- lordokami|664 [es] explanation
update public.question_translations set explanation = $q$Un conductor de reparto no tiene exención propia: el RD 518/2026 (en vigor desde el 1.10.2026) suprimió el art. 119.3 RGC, por lo que debe usar siempre el cinturón (salvo las exenciones generales del art. 119, como la marcha atrás o un certificado médico).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '664')
   and explanation = $q$El conductor de un vehículo de reparto de mercancías puede conducir sin cinturón cuando circulando en poblado tenga rutas de reparto muy próximas entre sí.$q$;
-- lordokami|664 [en] explanation
update public.question_translations set explanation = $q$A delivery driver has no exemption of their own: RD 518/2026 (in force since 1 October 2026) repealed Art. 119.3 RGC, so the seat belt must always be worn (apart from the general exemptions in Art. 119, such as reversing or a medical certificate).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '664')
   and explanation = $q$The driver of a goods delivery vehicle may drive without a seat belt when travelling in a built-up area with delivery routes very close together.$q$;
-- lordokami|664 [ru] explanation
update public.question_translations set explanation = $q$У водителя развозного транспорта нет собственного освобождения: RD 518/2026 (в силе с 1 октября 2026 г.) отменил п. 3 ст. 119 RGC, поэтому ремень нужно пристёгивать всегда (кроме общих исключений ст. 119, например при движении задним ходом или при наличии медицинской справки).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '664')
   and explanation = $q$Водитель транспортного средства для доставки товаров может ехать без ремня безопасности, если при движении в населённом пункте маршруты доставки расположены очень близко друг к другу.$q$;
-- lordokami|664 [hy] explanation
update public.question_translations set explanation = $q$Առաքման տրանսպորտային միջոցի վարորդը սեփական ազատում չունի. RD 518/2026-ը (ուժի մեջ է 2026 թվականի հոկտեմբերի 1-ից) վերացրել է RGC-ի 119-րդ հոդվածի 3-րդ կետը, ուստի անվտանգության գոտին միշտ պետք է կապած լինի (բացառությամբ 119-րդ հոդվածի ընդհանուր ազատումների, օրինակ՝ հետընթաց ընթանալիս կամ բժշկական տեղեկանքի առկայության դեպքում)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '664')
   and explanation = $q$Ապրանքների առաքման մեքենայի վարորդը կարող է վարել առանց գոտու, երբ բնակավայրում շարժվելիս ունի իրար շատ մոտ առաքման երթուղիներ:$q$;
-- lordokami|118 [es] text
update public.question_translations set text = $q$En esta calle, con un carril por sentido de circulación, no hay señal de limitación de velocidad. ¿A qué velocidad máxima se puede circular?$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and text = $q$En esta calle no hay señal de limitación de velocidad. ¿A qué velocidad máxima se puede circular?$q$;
-- lordokami|118 [es] c
update public.question_translations set option_c = $q$30 km/h.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and option_c = $q$50 km/h.$q$;
-- lordokami|118 [es] explanation
update public.question_translations set explanation = $q$En una vía urbana con un único carril por sentido de circulación y sin señal específica de limitación, el límite genérico es de 30 km/h (art. 50.1 b) RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and explanation = $q$En una calle urbana sin señal específica de limitación, la velocidad máxima genérica aplicable es de 50 km/h.$q$;
-- lordokami|118 [en] text
update public.question_translations set text = $q$On this street, which has one lane in each direction, there is no speed limit sign. What is the maximum speed at which you may drive?$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and text = $q$There is no speed limit sign on this street. What is the maximum speed allowed?$q$;
-- lordokami|118 [en] c
update public.question_translations set option_c = $q$30 km/h.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and option_c = $q$50 km/h.$q$;
-- lordokami|118 [en] explanation
update public.question_translations set explanation = $q$On an urban road with a single lane in each direction and no specific limit sign, the generic limit is 30 km/h (Art. 50.1 b) RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and explanation = $q$On an urban street with no specific speed-limit sign, the applicable general maximum speed is 50 km/h.$q$;
-- lordokami|118 [ru] text
update public.question_translations set text = $q$На этой улице с одной полосой в каждом направлении нет знака ограничения скорости. С какой максимальной скоростью можно ехать?$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and text = $q$На этой улице нет знака ограничения скорости. С какой максимальной скоростью разрешено движение?$q$;
-- lordokami|118 [ru] c
update public.question_translations set option_c = $q$30 км/ч.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and option_c = $q$50 км/ч.$q$;
-- lordokami|118 [ru] explanation
update public.question_translations set explanation = $q$На городской дороге с одной полосой в каждом направлении и без специального знака общий предел скорости — 30 км/ч (ст. 50.1 b) RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and explanation = $q$На городской улице без специального знака ограничения применяемая общая максимальная скорость составляет 50 км/ч.$q$;
-- lordokami|118 [hy] text
update public.question_translations set text = $q$Այս փողոցում, որտեղ յուրաքանչյուր ուղղությամբ մեկ գոտի կա, արագության սահմանափակման նշան չկա։ Ո՞րն է առավելագույն թույլատրելի արագությունը։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and text = $q$Այս փողոցում արագության սահմանափակման նշան չկա։ Ո՞րն է առավելագույն թույլատրելի արագությունը։$q$;
-- lordokami|118 [hy] c
update public.question_translations set option_c = $q$30 կմ/ժ։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and option_c = $q$50 կմ/ժ։$q$;
-- lordokami|118 [hy] explanation
update public.question_translations set explanation = $q$Քաղաքային ճանապարհին, որտեղ յուրաքանչյուր ուղղությամբ մեկ գոտի է և հատուկ սահմանափակման նշան չկա, ընդհանուր սահմանաչափը 30 կմ/ժ է (RGC, 50.1 b) հոդված)։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '118')
   and explanation = $q$Առանց հատուկ սահմանափակման նշանի քաղաքային փողոցում կիրառելի ընդհանուր առավելագույն արագությունը 50 կմ/ժ է:$q$;
-- lordokami|2344 [es] explanation
update public.question_translations set explanation = $q$La señal es R-411 (velocidad mínima: 50 km/h). A 80 km/h no se circula por debajo de la velocidad mínima indicada, por lo que la circulación es correcta.$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2344')
   and explanation = $q$Circulando a 80 km/h no se supera el límite indicado por la señal a partir de ese punto, por lo que la circulación es correcta.$q$;
-- lordokami|2344 [en] explanation
update public.question_translations set explanation = $q$The sign is R-411 (minimum speed: 50 km/h). At 80 km/h the vehicle is not driving below the indicated minimum speed, so it is driving correctly.$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2344')
   and explanation = $q$Driving at 80 km/h does not exceed the limit shown by the sign from that point onward, so driving in this way is correct.$q$;
-- lordokami|2344 [ru] explanation
update public.question_translations set explanation = $q$Знак R-411 означает минимальную скорость 50 км/ч. При движении со скоростью 80 км/ч автомобиль не едет медленнее указанного минимума, поэтому движение является правильным.$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2344')
   and explanation = $q$При движении со скоростью 80 км/ч предел, указанный знаком с этого места, не превышается, поэтому движение является правильным.$q$;
-- lordokami|2344 [hy] explanation
update public.question_translations set explanation = $q$Նշանը R-411 է (նվազագույն արագություն՝ 50 կմ/ժ)։ 80 կմ/ժ արագությամբ շարժվելիս մեքենան չի գնում նշված նվազագույնից ցածր, ուստի երթևեկությունը ճիշտ է։$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2344')
   and explanation = $q$80 կմ/ժ արագությամբ շարժվելիս չի գերազանցվում այդ կետից սկսած նշանի ցույց տված սահմանաչափը, հետևաբար երթևեկությունը ճիշտ է:$q$;
-- lordokami|696 [es] explanation
update public.question_translations set explanation = $q$En esta señal de carriles (S-50c), los dos de la izquierda tienen velocidad mínima de 70 km/h (R-411); a 60 km/h no se puede circular por ellos y hay que ir por el de la derecha, que no la tiene. Además, fuera de poblado se circula normalmente por el carril situado más a la derecha (art. 31 RGC).$q$, updated_at = now()
 where lang = 'es' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '696')
   and explanation = $q$Salvo que se esté adelantando o preparando un cambio de dirección, debe circularse siempre por el carril situado más a la derecha de la calzada.$q$;
-- lordokami|696 [en] explanation
update public.question_translations set explanation = $q$On this lane sign (S-50c), the two left-hand lanes have a minimum speed of 70 km/h (R-411); at 60 km/h you cannot use them and must take the right-hand lane, which has no minimum. Moreover, outside built-up areas you normally drive in the lane furthest to the right (Art. 31 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'en' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '696')
   and explanation = $q$Unless overtaking or preparing to change direction, you must always drive in the lane furthest to the right of the carriageway.$q$;
-- lordokami|696 [ru] explanation
update public.question_translations set explanation = $q$На этом знаке полос (S-50c) у двух левых полос минимальная скорость 70 км/ч (R-411); при 60 км/ч ехать по ним нельзя, нужно занять правую полосу, где минимума нет. Кроме того, вне населённого пункта обычно движутся по крайней правой полосе (ст. 31 RGC).$q$, status = 'machine', updated_at = now()
 where lang = 'ru' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '696')
   and explanation = $q$Если не производится обгон или подготовка к изменению направления, всегда следует двигаться по крайней правой полосе проезжей части.$q$;
-- lordokami|696 [hy] explanation
update public.question_translations set explanation = $q$Գոտիների այս նշանի (S-50c) վրա երկու ձախ գոտիների համար սահմանված է նվազագույն արագություն 70 կմ/ժ (R-411): 60 կմ/ժ արագությամբ դրանցով շարժվել չի թույլատրվում, պետք է օգտվել աջ գոտուց, որտեղ նվազագույն արագություն չկա: Բացի այդ, բնակավայրից դուրս սովորաբար շարժվում են ամենաաջ գոտով (RGC 31-րդ հոդված):$q$, status = 'machine', updated_at = now()
 where lang = 'hy' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '696')
   and explanation = $q$Եթե չեք առաջ անցնում կամ նախապատրաստվում ուղղության փոփոխության, միշտ պետք է շարժվել ճանապարհի ամենաաջ գոտով:$q$;

commit;

-- ПРОВЕРКА: должен вернуться 0 строк. Если строки есть — это поля, которые не обновились (в базе уже другой текст).
with expected(src, ref, lang, col, val) as (values
  ($q$lordokami$q$, $q$1253$q$, $q$es$q$, $q$option_c$q$, $q$No.$q$),
  ($q$lordokami$q$, $q$1253$q$, $q$es$q$, $q$explanation$q$, $q$Como norma general, no está permitido adelantar en los pasos para peatones señalizados ni en sus proximidades (art. 87.1 b RGC); la norma no prevé ninguna excepción por reducir la velocidad.$q$),
  ($q$lordokami$q$, $q$1253$q$, $q$en$q$, $q$option_c$q$, $q$No.$q$),
  ($q$lordokami$q$, $q$1253$q$, $q$en$q$, $q$explanation$q$, $q$As a general rule, overtaking is not allowed at marked pedestrian crossings or in their vicinity (Art. 87.1 b RGC); the rule provides no exception for reduced speed.$q$),
  ($q$lordokami$q$, $q$1253$q$, $q$ru$q$, $q$option_c$q$, $q$Нет.$q$),
  ($q$lordokami$q$, $q$1253$q$, $q$ru$q$, $q$explanation$q$, $q$Как правило, обгон на обозначенных пешеходных переходах и вблизи них не разрешён (ст. 87.1 b RGC); исключения для сниженной скорости норма не предусматривает.$q$),
  ($q$lordokami$q$, $q$1253$q$, $q$hy$q$, $q$option_c$q$, $q$Ոչ:$q$),
  ($q$lordokami$q$, $q$1253$q$, $q$hy$q$, $q$explanation$q$, $q$Որպես ընդհանուր կանոն, չի թույլատրվում առաջ անցնել նշանակված հետիոտնային անցումներում և դրանց մոտակայքում (RGC, 87.1 b հոդված). նվազեցված արագության համար բացառություն նախատեսված չէ:$q$),
  ($q$lordokami$q$, $q$1395$q$, $q$es$q$, $q$explanation$q$, $q$En una carretera convencional el límite genérico para turismos es de 90 km/h (art. 48.1 RGC) y no se puede superar para adelantar, ya que el incremento de 20 km/h del antiguo art. 51 RGC está derogado.$q$),
  ($q$lordokami$q$, $q$1395$q$, $q$en$q$, $q$explanation$q$, $q$On a conventional road the generic limit for cars is 90 km/h (Art. 48.1 RGC) and it cannot be exceeded to overtake, since the 20 km/h increase under the former Art. 51 RGC has been repealed.$q$),
  ($q$lordokami$q$, $q$1395$q$, $q$ru$q$, $q$explanation$q$, $q$На обычной дороге общий предел скорости для легковых автомобилей составляет 90 км/ч (ст. 48.1 RGC), и превышать его при обгоне нельзя: прибавка в 20 км/ч по прежней ст. 51 RGC отменена.$q$),
  ($q$lordokami$q$, $q$1395$q$, $q$hy$q$, $q$explanation$q$, $q$Սովորական ճանապարհում մարդատար մեքենաների համար ընդհանուր սահմանը 90 կմ/ժ է (RGC, 48.1 հոդված), և առաջ անցնելու համար այն չի կարելի գերազանցել, քանի որ RGC-ի նախկին 51-րդ հոդվածով նախատեսված 20 կմ/ժ հավելումը չեղարկված է:$q$),
  ($q$lordokami$q$, $q$1700$q$, $q$es$q$, $q$explanation$q$, $q$En los pasos para peatones señalizados y en sus proximidades está prohibido adelantar en todo caso (art. 87.1 b RGC); no existe excepción por reducir la velocidad ni por el tipo de vehículo.$q$),
  ($q$lordokami$q$, $q$1700$q$, $q$en$q$, $q$explanation$q$, $q$Overtaking is prohibited at marked pedestrian crossings and in their vicinity in all cases (Art. 87.1 b RGC); there is no exception for reduced speed or for the type of vehicle.$q$),
  ($q$lordokami$q$, $q$1700$q$, $q$ru$q$, $q$explanation$q$, $q$Обгон на обозначенных пешеходных переходах и вблизи них запрещён во всех случаях (ст. 87.1 b RGC); исключений для сниженной скорости или типа транспортного средства нет.$q$),
  ($q$lordokami$q$, $q$1700$q$, $q$hy$q$, $q$explanation$q$, $q$Նշանակված հետիոտնային անցումներում և դրանց մոտակայքում առաջ անցնելն արգելվում է բոլոր դեպքերում (RGC, 87.1 b հոդված). նվազեցված արագության կամ տրանսպորտային միջոցի տեսակի համար բացառություն չկա:$q$),
  ($q$lordokami$q$, $q$1873$q$, $q$es$q$, $q$explanation$q$, $q$En una carretera convencional el límite genérico para turismos es de 90 km/h (art. 48.1 RGC) y no se puede superar para adelantar: el incremento de 20 km/h del antiguo art. 51 RGC está derogado.$q$),
  ($q$lordokami$q$, $q$1873$q$, $q$en$q$, $q$explanation$q$, $q$On a conventional road the generic limit for cars is 90 km/h (Art. 48.1 RGC) and it cannot be exceeded to overtake: the 20 km/h increase under the former Art. 51 RGC has been repealed.$q$),
  ($q$lordokami$q$, $q$1873$q$, $q$ru$q$, $q$explanation$q$, $q$На обычной дороге общий предел скорости для легковых автомобилей составляет 90 км/ч (ст. 48.1 RGC), и превышать его при обгоне нельзя: прибавка в 20 км/ч по прежней ст. 51 RGC отменена.$q$),
  ($q$lordokami$q$, $q$1873$q$, $q$hy$q$, $q$explanation$q$, $q$Սովորական ճանապարհում մարդատար մեքենաների համար ընդհանուր սահմանը 90 կմ/ժ է (RGC, 48.1 հոդված), և առաջ անցնելու համար այն չի կարելի գերազանցել. RGC-ի նախկին 51-րդ հոդվածով նախատեսված 20 կմ/ժ հավելումը չեղարկված է:$q$),
  ($q$lordokami$q$, $q$211$q$, $q$es$q$, $q$explanation$q$, $q$Sí. Según el art. 15.3 RGC, la carga de un turismo puede sobresalir por detrás hasta el 10 % de su longitud y, si es indivisible, hasta el 15 %; debe señalizarse con la señal V-20.$q$),
  ($q$lordokami$q$, $q$211$q$, $q$en$q$, $q$explanation$q$, $q$Yes. Under Art. 15.3 RGC, a passenger car's load may project at the rear up to 10% of its length, or up to 15% if the load is indivisible; it must be marked with the V-20 sign.$q$),
  ($q$lordokami$q$, $q$211$q$, $q$ru$q$, $q$explanation$q$, $q$Да. Согласно ст. 15.3 RGC, груз легкового автомобиля может выступать сзади до 10 % его длины, а если он неделимый — до 15 %; его нужно обозначить знаком V-20.$q$),
  ($q$lordokami$q$, $q$211$q$, $q$hy$q$, $q$explanation$q$, $q$Այո։ RGC-ի 15.3 հոդվածի համաձայն՝ մարդատար ավտոմեքենայի բեռը կարող է հետևից դուրս ցցվել մինչև իր երկարության 10 %-ը, իսկ եթե բեռը անբաժանելի է՝ մինչև 15 %-ը. այն պետք է նշվի V-20 ազդանշանով։$q$),
  ($q$lordokami$q$, $q$1641$q$, $q$es$q$, $q$explanation$q$, $q$Los animales conducidos en rebaño o manada irán al paso, lo más cerca posible del borde derecho de la vía y sin ocupar nunca más de la mitad derecha de la calzada (art. 127.1.c RGC).$q$),
  ($q$lordokami$q$, $q$1641$q$, $q$en$q$, $q$explanation$q$, $q$Animals driven in a herd or flock must go at a walking pace, as close as possible to the right-hand edge of the road and never occupying more than the right half of the carriageway (Art. 127.1.c RGC).$q$),
  ($q$lordokami$q$, $q$1641$q$, $q$ru$q$, $q$explanation$q$, $q$Животные, перегоняемые стадом, идут шагом, как можно ближе к правому краю дороги и никогда не занимают более правой половины проезжей части (ст. 127.1.c RGC).$q$),
  ($q$lordokami$q$, $q$1641$q$, $q$hy$q$, $q$explanation$q$, $q$Հոտով կամ նախիրով վարվող կենդանիները պետք է շարժվեն քայլքով, ճանապարհի աջ եզրին հնարավորինս մոտ և երբեք չզբաղեցնեն երթևեկելի մասի աջ կեսից ավելին (RGC 127-րդ հոդվածի 1.c կետ):$q$),
  ($q$lordokami$q$, $q$180$q$, $q$es$q$, $q$explanation$q$, $q$De noche y sin condiciones atmosféricas adversas, no es correcto llevar encendida la luz antiniebla delantera: solo puede usarse con visibilidad disminuida o en tramos estrechos con muchas curvas (art. 106.2 RGC).$q$),
  ($q$lordokami$q$, $q$180$q$, $q$en$q$, $q$explanation$q$, $q$At night with no adverse weather, it is not correct to drive with the front fog lights on: they may only be used when visibility is reduced or on narrow stretches with many bends (Art. 106.2 RGC).$q$),
  ($q$lordokami$q$, $q$180$q$, $q$ru$q$, $q$explanation$q$, $q$Ночью, без неблагоприятных погодных условий, неправильно ехать с включёнными передними противотуманными фарами: их можно использовать только при ухудшенной видимости или на узких участках с множеством поворотов (ст. 106.2 RGC).$q$),
  ($q$lordokami$q$, $q$180$q$, $q$hy$q$, $q$explanation$q$, $q$Գիշերը, առանց անբարենպաստ եղանակային պայմանների, ճիշտ չէ շարժվել միացրած առջևի հակամառախուղային լույսերով. դրանք կարելի է օգտագործել միայն տեսանելիության վատացման դեպքում կամ բազմաթիվ ոլորաններով նեղ հատվածներում (RGC 106-րդ հոդվածի 2-րդ կետ):$q$),
  ($q$lordokami$q$, $q$1279$q$, $q$es$q$, $q$explanation$q$, $q$Los demás conductores deben facilitar, en la medida de lo posible, la incorporación a la circulación de cualquier vehículo, especialmente la de los de transporte colectivo de viajeros que salen de una parada señalizada (art. 73 RGC).$q$),
  ($q$lordokami$q$, $q$1279$q$, $q$en$q$, $q$explanation$q$, $q$Other drivers must make it easier, as far as possible, for any vehicle to merge into traffic, especially public passenger transport vehicles pulling out from a marked stop (Art. 73 RGC).$q$),
  ($q$lordokami$q$, $q$1279$q$, $q$ru$q$, $q$explanation$q$, $q$Остальные водители должны по возможности облегчать выезд на проезжую часть любому транспортному средству, особенно общественному пассажирскому транспорту, отправляющемуся с обозначенной остановки (ст. 73 RGC).$q$),
  ($q$lordokami$q$, $q$1279$q$, $q$hy$q$, $q$explanation$q$, $q$Մյուս վարորդները պետք է հնարավորության սահմաններում հեշտացնեն ցանկացած տրանսպորտային միջոցի երթևեկությանը միանալը, հատկապես ուղևորափոխադրման հասարակական տրանսպորտի, որը շարժվում է նշված կանգառից (RGC 73-րդ հոդված):$q$),
  ($q$lordokami$q$, $q$1473$q$, $q$es$q$, $q$explanation$q$, $q$Fuera de poblado, en calzadas con varios carriles por sentido, se circula normalmente por el carril situado más a la derecha; el resto solo cuando las circunstancias lo aconsejen y sin entorpecer a quien siga (art. 31.1 RGC). Por eso, como norma general, no se debe permanecer en el carril izquierdo.$q$),
  ($q$lordokami$q$, $q$1473$q$, $q$en$q$, $q$explanation$q$, $q$Outside built-up areas, on carriageways with several lanes in one direction, you normally drive in the right-most lane; the others only when traffic or road circumstances advise it and without hindering following vehicles (Art. 31.1 RGC). So, as a general rule, you should not stay in the left-hand lane.$q$),
  ($q$lordokami$q$, $q$1473$q$, $q$ru$q$, $q$explanation$q$, $q$Вне населённого пункта на дорогах с несколькими полосами в одном направлении обычно едут по крайней правой полосе; остальными пользуются только когда это оправдано обстановкой и не мешая движущимся сзади (ст. 31.1 RGC). Поэтому, как правило, оставаться на левой полосе нельзя.$q$),
  ($q$lordokami$q$, $q$1473$q$, $q$hy$q$, $q$explanation$q$, $q$Բնակավայրից դուրս, մեկ ուղղությամբ մի քանի գոտի ունեցող երթևեկելի մասերում սովորաբար շարժվում են ամենաաջ գոտով, իսկ մյուսներից օգտվում են միայն այն դեպքում, երբ դա պայմանավորված է երթևեկության կամ ճանապարհի պայմաններով և չի խոչընդոտում հետևից եկողներին (RGC 31-րդ հոդվածի 1-ին կետ): Ուստի որպես ընդհանուր կանոն՝ չի կարելի մնալ ձախ գոտում:$q$),
  ($q$lordokami$q$, $q$275$q$, $q$es$q$, $q$explanation$q$, $q$Según el Anexo I del RGC (marcas M-1.6 y M-1.7), los demás vehículos pueden utilizar el carril reservado para autobuses delimitado con línea discontinua únicamente para realizar determinadas maniobras permitidas, como giros o cambios de carril, respetando la prioridad de los vehículos que circulan por él.$q$),
  ($q$lordokami$q$, $q$275$q$, $q$en$q$, $q$explanation$q$, $q$Under Annex I RGC (road markings M-1.6 and M-1.7), other vehicles may use a bus lane marked with a broken line only to carry out certain permitted manoeuvres, such as turns or lane changes, respecting the priority of vehicles travelling in it.$q$),
  ($q$lordokami$q$, $q$275$q$, $q$ru$q$, $q$explanation$q$, $q$Согласно Приложению I к RGC (разметка M-1.6 и M-1.7), другие транспортные средства могут использовать полосу для автобусов, обозначенную прерывистой линией, только для определённых разрешённых манёвров, например поворотов или перестроений, соблюдая приоритет транспортных средств, движущихся по этой полосе.$q$),
  ($q$lordokami$q$, $q$275$q$, $q$hy$q$, $q$explanation$q$, $q$RGC-ի I հավելվածի (M-1.6 և M-1.7 գծանշումներ) համաձայն՝ մյուս տրանսպորտային միջոցները կարող են օգտագործել ընդհատվող գծով սահմանազատված ավտոբուսների գոտին միայն որոշակի թույլատրված մանևրների համար, օրինակ՝ թեքվելու կամ գոտի փոխելու համար, պահպանելով այդ գոտով երթևեկող մեքենաների առաջնահերթությունը։$q$),
  ($q$lordokami$q$, $q$1357$q$, $q$es$q$, $q$explanation$q$, $q$No. El art. 36.2 RGC prohíbe a los conductores de ciclomotores circular en posición paralela; solo los conductores de bicicletas pueden circular en columna de a dos por el arcén.$q$),
  ($q$lordokami$q$, $q$1357$q$, $q$en$q$, $q$explanation$q$, $q$No. Article 36.2 RGC prohibits moped riders from riding side by side; only cyclists may ride two abreast on the shoulder.$q$),
  ($q$lordokami$q$, $q$1357$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Ст. 36.2 RGC запрещает водителям мопедов двигаться параллельно (рядом друг с другом); по обочине по два в ряд могут ехать только велосипедисты.$q$),
  ($q$lordokami$q$, $q$1357$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ RGC-ի 36.2 հոդվածն արգելում է մոպեդների վարորդներին երթևեկել զուգահեռ դիրքով. եզրագոտիով երկուական շարքով կարող են երթևեկել միայն հեծանվորդները։$q$),
  ($q$lordokami$q$, $q$1107$q$, $q$es$q$, $q$explanation$q$, $q$Es aconsejable utilizar guantes incluso en verano para proteger las manos en caso de caída; además, desde el 1 de octubre de 2026 los guantes de protección son obligatorios para los conductores y pasajeros de motocicletas en las vías interurbanas (art. 118.1.b RGC), pero no en todo tipo de vías.$q$),
  ($q$lordokami$q$, $q$1107$q$, $q$en$q$, $q$explanation$q$, $q$It is advisable to wear gloves even in summer to protect the hands in the event of a fall; moreover, since 1 October 2026 protective gloves are mandatory for motorcycle riders and passengers on interurban roads (Art. 118.1.b RGC), though not on all types of roads.$q$),
  ($q$lordokami$q$, $q$1107$q$, $q$ru$q$, $q$explanation$q$, $q$Перчатки рекомендуется использовать даже летом, чтобы защитить руки при падении; кроме того, с 1 октября 2026 года защитные перчатки обязательны для водителей и пассажиров мотоциклов на загородных дорогах (ст. 118.1.b RGC), но не на всех типах дорог.$q$),
  ($q$lordokami$q$, $q$1107$q$, $q$hy$q$, $q$explanation$q$, $q$Խորհուրդ է տրվում ձեռնոցներ կրել նույնիսկ ամռանը՝ ընկնելու դեպքում ձեռքերը պաշտպանելու համար. բացի այդ, 2026 թվականի հոկտեմբերի 1-ից մոտոցիկլետների վարորդների և ուղևորների համար պաշտպանիչ ձեռնոցները պարտադիր են միջքաղաքային ճանապարհներին (RGC, 118.1 հոդվածի b կետ), բայց ոչ բոլոր տեսակի ճանապարհներին։$q$),
  ($q$lordokami$q$, $q$1293$q$, $q$es$q$, $q$explanation$q$, $q$Sí. Los guantes protegen las manos en caso de caída; además, desde el 1 de octubre de 2026 son obligatorios en las vías interurbanas (art. 118.1.b RGC), y en vía urbana siguen siendo aconsejables.$q$),
  ($q$lordokami$q$, $q$1293$q$, $q$en$q$, $q$explanation$q$, $q$Yes. Gloves protect the hands in the event of a fall; moreover, since 1 October 2026 they are mandatory on interurban roads (Art. 118.1.b RGC), and in urban areas they remain advisable.$q$),
  ($q$lordokami$q$, $q$1293$q$, $q$ru$q$, $q$explanation$q$, $q$Да. Перчатки защищают руки при падении; кроме того, с 1 октября 2026 года они обязательны на загородных дорогах (ст. 118.1.b RGC), а в городе по-прежнему рекомендуются.$q$),
  ($q$lordokami$q$, $q$1293$q$, $q$hy$q$, $q$explanation$q$, $q$Այո։ Ձեռնոցները պաշտպանում են ձեռքերը ընկնելու դեպքում. բացի այդ, 2026 թվականի հոկտեմբերի 1-ից դրանք պարտադիր են միջքաղաքային ճանապարհներին (RGC, 118.1 հոդվածի b կետ), իսկ քաղաքային ճանապարհներին մնում են խորհուրդ տրվող։$q$),
  ($q$lordokami$q$, $q$155985$q$, $q$es$q$, $q$option_b$q$, $q$Sí, a un menor de hasta 22 kg capaz de sentarse por sí solo, en un asiento adicional homologado.$q$),
  ($q$lordokami$q$, $q$155985$q$, $q$es$q$, $q$explanation$q$, $q$Una persona mayor de edad puede transportar en una bicicleta de una sola plaza a un menor de hasta 22 kg que pueda sentarse por sí solo, en un asiento adicional homologado (art. 154.1 y 154.2 RGC).$q$),
  ($q$lordokami$q$, $q$155985$q$, $q$en$q$, $q$option_b$q$, $q$Yes, a child weighing up to 22 kg who can sit up on their own, in an approved additional seat.$q$),
  ($q$lordokami$q$, $q$155985$q$, $q$en$q$, $q$explanation$q$, $q$An adult may carry on a single-seat bicycle a child weighing up to 22 kg who can sit up unaided, in an approved additional seat (Art. 154.1 and 154.2 RGC).$q$),
  ($q$lordokami$q$, $q$155985$q$, $q$ru$q$, $q$option_b$q$, $q$Да, ребёнка весом до 22 кг, способного сидеть самостоятельно, в дополнительном сертифицированном кресле.$q$),
  ($q$lordokami$q$, $q$155985$q$, $q$ru$q$, $q$explanation$q$, $q$Совершеннолетний может перевозить на одноместном велосипеде ребёнка весом до 22 кг, способного сидеть самостоятельно, в дополнительном сертифицированном кресле (ст. 154.1 и 154.2 RGC).$q$),
  ($q$lordokami$q$, $q$155985$q$, $q$hy$q$, $q$option_b$q$, $q$Այո, մինչև 22 կգ քաշով երեխային, որը կարող է ինքնուրույն նստել, հավաստագրված լրացուցիչ նստատեղում:$q$),
  ($q$lordokami$q$, $q$155985$q$, $q$hy$q$, $q$explanation$q$, $q$Չափահաս անձը կարող է մեկտեղանի հեծանիվով փոխադրել մինչև 22 կգ քաշով երեխայի, որը կարող է ինքնուրույն նստել, հավաստագրված լրացուցիչ նստատեղում (RGC, 154.1 և 154.2 հոդվածներ)։$q$),
  ($q$lordokami$q$, $q$514$q$, $q$es$q$, $q$option_c$q$, $q$Sí, a un menor de hasta 22 kg capaz de sentarse por sí solo, siempre que lo haga en un asiento adicional homologado.$q$),
  ($q$lordokami$q$, $q$514$q$, $q$es$q$, $q$explanation$q$, $q$El conductor mayor de edad de una bicicleta puede transportar como pasajero a un menor de hasta 22 kg capaz de sentarse por sí solo, siempre que vaya en un asiento adicional homologado (art. 154.1 y 154.2 RGC).$q$),
  ($q$lordokami$q$, $q$514$q$, $q$en$q$, $q$option_c$q$, $q$Yes, a child weighing up to 22 kg who can sit up on their own, provided they are in an approved additional seat.$q$),
  ($q$lordokami$q$, $q$514$q$, $q$en$q$, $q$explanation$q$, $q$An adult cyclist may carry as a passenger a child weighing up to 22 kg who can sit up unaided, provided the child is in an approved additional seat (Art. 154.1 and 154.2 RGC).$q$),
  ($q$lordokami$q$, $q$514$q$, $q$ru$q$, $q$option_c$q$, $q$Да, ребёнка весом до 22 кг, способного сидеть самостоятельно, если он находится в дополнительном сертифицированном кресле.$q$),
  ($q$lordokami$q$, $q$514$q$, $q$ru$q$, $q$explanation$q$, $q$Совершеннолетний велосипедист может перевозить в качестве пассажира ребёнка весом до 22 кг, способного сидеть самостоятельно, при условии что он находится в дополнительном сертифицированном кресле (ст. 154.1 и 154.2 RGC).$q$),
  ($q$lordokami$q$, $q$514$q$, $q$hy$q$, $q$option_c$q$, $q$Այո, մինչև 22 կգ քաշով երեխային, որը կարող է ինքնուրույն նստել, եթե նա տեղավորված է հաստատված լրացուցիչ նստատեղում:$q$),
  ($q$lordokami$q$, $q$514$q$, $q$hy$q$, $q$explanation$q$, $q$Չափահաս հեծանվորդը կարող է ուղևոր տեղափոխել մինչև 22 կգ քաշով երեխային, որը կարող է ինքնուրույն նստել, եթե նա գտնվում է հաստատված լրացուցիչ նստատեղում (RGC, 154.1 և 154.2 հոդվածներ)։$q$),
  ($q$lordokami$q$, $q$753$q$, $q$es$q$, $q$option_a$q$, $q$Sí, aproximándose todo lo posible a la parte derecha de la vía, excepto en los tramos sin visibilidad, cuando afecten a la fluidez de la circulación y de noche o con visibilidad reducida.$q$),
  ($q$lordokami$q$, $q$753$q$, $q$es$q$, $q$explanation$q$, $q$Los ciclistas pueden circular en columna de a dos, por el arcén o, si no existe o no es transitable, por la parte imprescindible de la calzada. Deben ir en hilera en los tramos sin visibilidad, cuando afecten a la fluidez de la circulación, entre el ocaso y la salida del sol o con visibilidad reducida (art. 36.2 RGC).$q$),
  ($q$lordokami$q$, $q$753$q$, $q$en$q$, $q$option_a$q$, $q$Yes, keeping as close as possible to the right-hand side of the road, except on stretches with no visibility, when they affect the flow of traffic, and at night or in poor visibility.$q$),
  ($q$lordokami$q$, $q$753$q$, $q$en$q$, $q$explanation$q$, $q$Cyclists may ride two abreast, on the shoulder or, if there is none or it is not usable, on the minimum necessary part of the carriageway. They must ride in single file on stretches with no visibility, when they affect the flow of traffic, between sunset and sunrise, or in poor visibility (Art. 36.2 RGC).$q$),
  ($q$lordokami$q$, $q$753$q$, $q$ru$q$, $q$option_a$q$, $q$Да, максимально приближаясь к правому краю дороги, кроме участков без видимости, случаев, когда они мешают плавности движения, а также в тёмное время суток и при плохой видимости.$q$),
  ($q$lordokami$q$, $q$753$q$, $q$ru$q$, $q$explanation$q$, $q$Велосипедисты могут ехать колонной по двое — по обочине или, если её нет либо она непроезжая, по минимально необходимой части проезжей части. В один ряд они обязаны ехать на участках без видимости, когда мешают потоку движения, от заката до восхода и при плохой видимости (ст. 36.2 RGC).$q$),
  ($q$lordokami$q$, $q$753$q$, $q$hy$q$, $q$option_a$q$, $q$Այո, հնարավորինս մոտենալով ճանապարհի աջ մասին, բացառությամբ տեսանելիություն չունեցող հատվածների, այն դեպքերի, երբ խոչընդոտում են երթևեկության անխափանությանը, ինչպես նաև գիշերը կամ վատ տեսանելիության պայմաններում:$q$),
  ($q$lordokami$q$, $q$753$q$, $q$hy$q$, $q$explanation$q$, $q$Հեծանվորդները կարող են երթևեկել երկուական շարասյունով՝ երթևեկելի եզրագոտով, իսկ եթե այն չկա կամ անանցանելի է՝ երթևեկելի մասի նվազագույն անհրաժեշտ հատվածով: Մեկ շարքով նրանք պարտավոր են շարժվել տեսանելիություն չունեցող հատվածներում, երբ խանգարում են երթևեկության անխափանությանը, մայրամուտից մինչև արևածագ և վատ տեսանելիության պայմաններում (RGC 36-րդ հոդվածի 2-րդ կետ):$q$),
  ($q$rd518-2026$q$, $q$071$q$, $q$es$q$, $q$explanation$q$, $q$Por el arcén transitable y suficiente los ciclistas pueden circular en columna de a dos, también de noche. Solo si deben ocupar la calzada tienen que ir en hilera de noche, en tramos sin visibilidad o cuando afecten a la fluidez de la circulación (Art. 36.2 RGC).$q$),
  ($q$rd518-2026$q$, $q$071$q$, $q$en$q$, $q$explanation$q$, $q$On a passable and sufficient shoulder, cyclists may ride two abreast, even at night. Only if they have to use the carriageway must they ride in single file at night, on stretches without visibility or when they affect the flow of traffic (Art. 36.2 RGC).$q$),
  ($q$rd518-2026$q$, $q$071$q$, $q$ru$q$, $q$explanation$q$, $q$По пригодной и достаточной обочине велосипедисты могут ехать колонной по двое, в том числе ночью. Только если им приходится занимать проезжую часть, они обязаны ехать в один ряд ночью, на участках без видимости или когда мешают движению (ст. 36.2 RGC).$q$),
  ($q$rd518-2026$q$, $q$071$q$, $q$hy$q$, $q$explanation$q$, $q$Պիտանի և բավարար երթևեկելի եզրագոտիով հեծանվորդները կարող են երթևեկել երկուական շարասյունով, այդ թվում՝ գիշերը։ Միայն եթե ստիպված են զբաղեցնել երթևեկելի մասը, նրանք պետք է մեկ շարքով երթևեկեն գիշերը, տեսանելիություն չունեցող հատվածներում կամ երբ խանգարում են երթևեկության հոսքին (RGC, հոդված 36.2)։$q$),
  ($q$rd518-2026$q$, $q$034$q$, $q$es$q$, $q$explanation$q$, $q$No. El Reglamento General de Circulación no obliga al peatón a usar una acera determinada: con aceras a ambos lados puede utilizar cualquiera, sin que influya el sentido de su marcha, y siempre sin entorpecer a los demás (arts. 121 y 152 RGC).$q$),
  ($q$rd518-2026$q$, $q$034$q$, $q$en$q$, $q$explanation$q$, $q$No. The General Traffic Regulation does not oblige pedestrians to use a particular pavement: with pavements on both sides they may use either one, whatever direction they are walking, and always without getting in other people's way (Arts. 121 and 152 RGC).$q$),
  ($q$rd518-2026$q$, $q$034$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. Общий регламент движения не обязывает пешехода идти по определённому тротуару: если тротуары есть с обеих сторон, можно выбрать любой, независимо от направления движения, но не мешая другим (ст. 121 и 152 RGC).$q$),
  ($q$rd518-2026$q$, $q$034$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ Երթևեկության ընդհանուր կանոնակարգը հետիոտնին չի պարտադրում օգտվել որևէ որոշակի մայթից․ եթե մայթեր կան երկու կողմերում, կարելի է օգտվել ցանկացածից՝ անկախ շարժման ուղղությունից, միշտ այնպես, որ ուրիշներին չխանգարի (RGC 121-րդ և 152-րդ հոդվածներ)։$q$),
  ($q$lordokami$q$, $q$1554$q$, $q$es$q$, $q$explanation$q$, $q$Sí. La señal P-1 solo advierte de la intersección y no concede prioridad; sin otra señal que la regule, el vehículo rojo debe ceder el paso a los vehículos que se aproximen por su derecha (art. 57.1 RGC).$q$),
  ($q$lordokami$q$, $q$1554$q$, $q$en$q$, $q$explanation$q$, $q$Yes. Sign P-1 only warns of the intersection ahead and gives no priority; with no sign regulating priority, the red vehicle must give way to vehicles approaching from its right (Art. 57.1 RGC).$q$),
  ($q$lordokami$q$, $q$1554$q$, $q$ru$q$, $q$explanation$q$, $q$Да. Знак P-1 лишь предупреждает о перекрёстке и приоритета не даёт; при отсутствии знаков, регулирующих приоритет, красный автомобиль должен уступить дорогу транспортным средствам, приближающимся справа (ст. 57.1 RGC).$q$),
  ($q$lordokami$q$, $q$1554$q$, $q$hy$q$, $q$explanation$q$, $q$Այո։ P-1 նշանը միայն զգուշացնում է խաչմերուկի մասին և առաջնահերթություն չի տալիս․ առաջնահերթությունը կարգավորող նշանների բացակայության դեպքում կարմիր մեքենան պետք է ճանապարհ զիջի աջից մոտեցող մեքենաներին (RGC 57-րդ հոդվածի 1-ին կետ)։$q$),
  ($q$lordokami$q$, $q$1025$q$, $q$es$q$, $q$explanation$q$, $q$Sobre una carretera convencional, estas señales de orientación de fondo blanco indican el desvío hacia otra carretera convencional (aquí la N-331); los nombres de población son los destinos a los que se llega por ella, no una salida hacia autopista o autovía.$q$),
  ($q$lordokami$q$, $q$1025$q$, $q$en$q$, $q$explanation$q$, $q$On a conventional road, these white-background direction signs indicate the turn-off towards another conventional road (here the N-331); the town names are the destinations reached along it, not an exit to a motorway or dual carriageway.$q$),
  ($q$lordokami$q$, $q$1025$q$, $q$ru$q$, $q$explanation$q$, $q$На обычной дороге эти указатели на белом фоне обозначают съезд на другую обычную дорогу (здесь N-331); названия населённых пунктов — это пункты назначения по ней, а не выезд на автомагистраль или скоростную дорогу.$q$),
  ($q$lordokami$q$, $q$1025$q$, $q$hy$q$, $q$explanation$q$, $q$Սովորական ճանապարհի վրա սպիտակ ֆոնով այս ցուցանիշները ցույց են տալիս շեղում դեպի մեկ այլ սովորական ճանապարհ (այստեղ՝ N-331)․ բնակավայրերի անունները այդ ճանապարհով հասանելի նպատակակետերն են, այլ ոչ թե ելք դեպի ավտոմայրուղի կամ արագընթաց ճանապարհ։$q$),
  ($q$lordokami$q$, $q$1212$q$, $q$es$q$, $q$explanation$q$, $q$En un turismo (M1) el espejo exterior izquierdo es obligatorio en todo caso; el otro espejo mínimo es el interior, que solo se sustituye por un exterior derecho si no permite la visión trasera exigida (anexo III RGV).$q$),
  ($q$lordokami$q$, $q$1212$q$, $q$en$q$, $q$explanation$q$, $q$In a car (M1) the left exterior mirror is compulsory in all cases; the other minimum mirror is the interior one, which is replaced by a right exterior mirror only if it does not give the required rear view (Annex III RGV).$q$),
  ($q$lordokami$q$, $q$1212$q$, $q$ru$q$, $q$explanation$q$, $q$В легковом автомобиле (M1) левое наружное зеркало обязательно во всех случаях; второе минимальное зеркало — внутреннее, и оно заменяется правым наружным только тогда, когда не обеспечивает требуемый обзор назад (приложение III RGV).$q$),
  ($q$lordokami$q$, $q$1212$q$, $q$hy$q$, $q$explanation$q$, $q$Մարդատար ավտոմեքենայում (M1) ձախ արտաքին հայելին պարտադիր է բոլոր դեպքերում․ երկրորդ նվազագույն հայելին ներքինն է, որը փոխարինվում է աջ արտաքինով միայն այն դեպքում, երբ չի ապահովում պահանջվող հետևի տեսանելիությունը (RGV, III հավելված)։$q$),
  ($q$lordokami$q$, $q$1361$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal de peligro advierte de la proximidad de una intersección con una vía a la izquierda, sobre la cual se tiene prioridad: quien circula por la vía principal tiene prioridad de paso sobre los vehículos que llegan por la izquierda (art. 56.4 RGC).$q$),
  ($q$lordokami$q$, $q$1361$q$, $q$en$q$, $q$explanation$q$, $q$This danger sign warns of an approaching intersection with a road on the left, where traffic on the main road has priority over vehicles joining from the left (Art. 56.4 RGC).$q$),
  ($q$lordokami$q$, $q$1361$q$, $q$ru$q$, $q$explanation$q$, $q$Этот предупреждающий знак сообщает о приближении к перекрёстку с дорогой слева, где движущиеся по главной дороге имеют преимущество перед транспортом, выезжающим слева (ст. 56.4 RGC).$q$),
  ($q$lordokami$q$, $q$1361$q$, $q$hy$q$, $q$explanation$q$, $q$Այս վտանգի նշանը զգուշացնում է ձախից հարող ճանապարհի հետ խաչմերուկի մոտենալու մասին, որտեղ գլխավոր ճանապարհով շարժվողներն առաջնահերթություն ունեն ձախից եկող մեքենաների նկատմամբ (RGC 56-րդ հոդվածի 4-րդ կետ)։$q$),
  ($q$lordokami$q$, $q$155928$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal (R-104) prohíbe la entrada solo a las motocicletas. Los ciclomotores tienen su propia señal de prohibición (R-105), por lo que pueden acceder a esta vía.$q$),
  ($q$lordokami$q$, $q$155928$q$, $q$en$q$, $q$explanation$q$, $q$This sign (R-104) prohibits entry only to motorcycles. Mopeds have their own prohibition sign (R-105), so they may enter this road.$q$),
  ($q$lordokami$q$, $q$155928$q$, $q$ru$q$, $q$explanation$q$, $q$Этот знак (R-104) запрещает въезд только мотоциклам. Для мопедов существует отдельный запрещающий знак (R-105), поэтому на эту дорогу они въезжать могут.$q$),
  ($q$lordokami$q$, $q$155928$q$, $q$hy$q$, $q$explanation$q$, $q$Այս նշանը (R-104) արգելում է մուտքը միայն մոտոցիկլետներին։ Մոպեդների համար գոյություն ունի առանձին արգելող նշան (R-105), ուստի նրանք կարող են մտնել այս ճանապարհ։$q$),
  ($q$lordokami$q$, $q$155908$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal (R-114) prohíbe la entrada a las bicicletas. Los demás vehículos, como turismos o motocicletas, pueden acceder a la vía.$q$),
  ($q$lordokami$q$, $q$155908$q$, $q$en$q$, $q$explanation$q$, $q$This sign (R-114) prohibits entry to bicycles. Other vehicles, such as cars or motorcycles, may use the road.$q$),
  ($q$lordokami$q$, $q$155908$q$, $q$ru$q$, $q$explanation$q$, $q$Этот знак (R-114) запрещает въезд велосипедам. Другие транспортные средства, например легковые автомобили или мотоциклы, могут въезжать на дорогу.$q$),
  ($q$lordokami$q$, $q$155908$q$, $q$hy$q$, $q$explanation$q$, $q$Այս նշանը (R-114) արգելում է մուտքը հեծանիվներին։ Մյուս տրանսպորտային միջոցները, օրինակ՝ մարդատար ավտոմեքենաները և մոտոցիկլետները, կարող են մտնել ճանապարհ։$q$),
  ($q$lordokami$q$, $q$155906$q$, $q$es$q$, $q$option_c$q$, $q$Con una vía estrecha.$q$),
  ($q$lordokami$q$, $q$1625$q$, $q$es$q$, $q$explanation$q$, $q$El panel complementario con una cifra en metros (aquí, 200 m), colocado bajo una señal de peligro, indica la distancia que falta hasta el comienzo del peligro (art. 144.2 RGC).$q$),
  ($q$lordokami$q$, $q$1625$q$, $q$en$q$, $q$explanation$q$, $q$The supplementary plate with a figure in metres (here 200 m), placed under a hazard warning sign, indicates the distance remaining to the start of the hazard (Art. 144.2 RGC).$q$),
  ($q$lordokami$q$, $q$1625$q$, $q$ru$q$, $q$explanation$q$, $q$Дополнительная табличка с цифрой в метрах (здесь 200 м), размещённая под знаком опасности, показывает расстояние, оставшееся до начала опасности (ст. 144.2 RGC).$q$),
  ($q$lordokami$q$, $q$1625$q$, $q$hy$q$, $q$explanation$q$, $q$Վտանգի նշանի տակ տեղադրված լրացուցիչ վահանակը՝ մետրերով թվանշանով (այստեղ՝ 200 մ), ցույց է տալիս մինչև վտանգի սկիզբը մնացած հեռավորությունը (RGC 144.2 հոդված):$q$),
  ($q$lordokami$q$, $q$2026$q$, $q$es$q$, $q$explanation$q$, $q$Es obligatorio llevar el dispositivo luminoso de preseñalización de peligro V-16 (conectado); el triángulo ya no forma parte de la dotación obligatoria (anexo XII, apartado 1.a, RGV).$q$),
  ($q$lordokami$q$, $q$2026$q$, $q$en$q$, $q$explanation$q$, $q$It is compulsory to carry the V-16 connected hazard warning light in the vehicle; the warning triangle is no longer part of the mandatory equipment (Annex XII, section 1.a, RGV).$q$),
  ($q$lordokami$q$, $q$2026$q$, $q$ru$q$, $q$explanation$q$, $q$В автомобиле обязательно иметь световое устройство предупреждения об опасности V-16 (с подключением к сети); аварийный знак (треугольник) больше не входит в обязательную комплектацию (прил. XII, п. 1 a) RGV).$q$),
  ($q$lordokami$q$, $q$2026$q$, $q$hy$q$, $q$explanation$q$, $q$Տրանսպորտային միջոցում պարտադիր է ունենալ վտանգի նախանշման լուսային V-16 սարքը (միացված). եռանկյունը այլևս պարտադիր հանդերձանքի մաս չէ (RGV, XII հավելված, 1 կետ, a):$q$),
  ($q$lordokami$q$, $q$2118$q$, $q$es$q$, $q$explanation$q$, $q$En la boca de un túnel no se puede entrar si el semáforo no permite el paso: ante la luz roja hay que esperar a que se apague, sin pasar con precaución (art. 96.3 RGC).$q$),
  ($q$lordokami$q$, $q$2118$q$, $q$en$q$, $q$explanation$q$, $q$You must not enter a tunnel if the traffic light at its mouth does not allow passage: at a red light you must wait until it goes off, rather than passing with caution (Art. 96.3 RGC).$q$),
  ($q$lordokami$q$, $q$2118$q$, $q$ru$q$, $q$explanation$q$, $q$Нельзя въезжать в туннель, если светофор у его входа не разрешает проезд: при красном сигнале нужно дождаться, пока он погаснет, а не проезжать с осторожностью (ст. 96.3 RGC).$q$),
  ($q$lordokami$q$, $q$2118$q$, $q$hy$q$, $q$explanation$q$, $q$Թունելի մուտքի լուսացույցի արգելքի դեպքում մտնել չի կարելի. կարմիր լույսի դեպքում պետք է սպասել, մինչև այն հանգչի, այլ ոչ թե զգուշությամբ անցնել (RGC 96.3 հոդված):$q$),
  ($q$lordokami$q$, $q$2506$q$, $q$es$q$, $q$explanation$q$, $q$Al ver esta señal de fin de poblado todavía se circula dentro del poblado, donde el límite genérico máximo es de 50 km/h (art. 50 RGC); los límites de vía interurbana solo rigen tras sobrepasar la señal.$q$),
  ($q$lordokami$q$, $q$2506$q$, $q$en$q$, $q$explanation$q$, $q$On seeing this end-of-town sign you are still inside the built-up area, where the general maximum limit is 50 km/h (Art. 50 RGC); the open-road limits apply only after passing the sign.$q$),
  ($q$lordokami$q$, $q$2506$q$, $q$ru$q$, $q$explanation$q$, $q$Когда вы видите этот знак конца населённого пункта, вы ещё находитесь в населённом пункте, где общий максимум составляет 50 км/ч (ст. 50 RGC); ограничения для дорог вне населённых пунктов действуют только после проезда знака.$q$),
  ($q$lordokami$q$, $q$2506$q$, $q$hy$q$, $q$explanation$q$, $q$Բնակավայրի ավարտի այս նշանը տեսնելիս դեռ գտնվում եք բնակավայրի ներսում, որտեղ ընդհանուր առավելագույն արագությունը 50 կմ/ժ է (RGC 50 հոդված). միջքաղաքային ճանապարհի սահմանափակումները գործում են միայն նշանը անցնելուց հետո:$q$),
  ($q$lordokami$q$, $q$2551$q$, $q$es$q$, $q$explanation$q$, $q$Esta flecha curvada es la flecha de retorno (M-5.5): anuncia la proximidad de una línea continua que prohíbe circular por su izquierda, por lo que hay que desistir de adelantar o terminar el adelantamiento cuanto antes (anexo I, 4.3 RGC).$q$),
  ($q$lordokami$q$, $q$2551$q$, $q$en$q$, $q$option_a$q$, $q$Return arrow.$q$),
  ($q$lordokami$q$, $q$2551$q$, $q$en$q$, $q$explanation$q$, $q$This curved arrow is the return arrow (M-5.5): it announces an approaching continuous line that prohibits driving to its left, so overtaking must not be started or must be completed as soon as possible (Annex I, 4.3 RGC).$q$),
  ($q$lordokami$q$, $q$2551$q$, $q$ru$q$, $q$option_a$q$, $q$Стрелка возврата.$q$),
  ($q$lordokami$q$, $q$2551$q$, $q$ru$q$, $q$explanation$q$, $q$Эта изогнутая стрелка является стрелкой возврата (M-5.5): она предупреждает о приближении сплошной линии, запрещающей движение слева от неё, поэтому обгон нельзя начинать, а начатый нужно завершить как можно скорее (прил. I, п. 4.3 RGC).$q$),
  ($q$lordokami$q$, $q$2551$q$, $q$hy$q$, $q$option_a$q$, $q$Վերադարձի սլաք։$q$),
  ($q$lordokami$q$, $q$2551$q$, $q$hy$q$, $q$explanation$q$, $q$Այս կորագիծ սլաքը վերադարձի սլաքն է (M-5.5). այն նախազգուշացնում է մոտեցող անընդհատ գծի մասին, որն արգելում է նրա ձախ կողմով երթևեկելը, ուստի պետք է հրաժարվել առաջ անցնելուց կամ այն ավարտել հնարավորինս շուտ (RGC, I հավելված, 4.3 կետ):$q$),
  ($q$lordokami$q$, $q$287$q$, $q$es$q$, $q$explanation$q$, $q$El conductor de un turismo debe llevar el dispositivo luminoso de preseñalización de peligro V-16 (anexo XII, apartado 1.a, RGV); el extintor y el aceite no forman parte de la dotación obligatoria.$q$),
  ($q$lordokami$q$, $q$287$q$, $q$en$q$, $q$explanation$q$, $q$The driver of a car must carry the V-16 hazard warning light (Annex XII, section 1.a, RGV); a fire extinguisher and spare oil are not part of the mandatory equipment.$q$),
  ($q$lordokami$q$, $q$287$q$, $q$ru$q$, $q$explanation$q$, $q$Водитель легкового автомобиля обязан иметь световое устройство предупреждения об опасности V-16 (прил. XII, п. 1 a) RGV); огнетушитель и масло не входят в обязательную комплектацию.$q$),
  ($q$lordokami$q$, $q$287$q$, $q$hy$q$, $q$explanation$q$, $q$Մարդատար ավտոմեքենայի վարորդը պարտավոր է ունենալ վտանգի նախանշման լուսային V-16 սարքը (RGV, XII հավելված, 1 կետ, a). կրակմարիչը և յուղը պարտադիր հանդերձանքի մաս չեն:$q$),
  ($q$lordokami$q$, $q$2340$q$, $q$es$q$, $q$option_b$q$, $q$Por peatones, ciclos y, en su caso, vehículos de movilidad personal.$q$),
  ($q$lordokami$q$, $q$2340$q$, $q$hy$q$, $q$option_b$q$, $q$Հետիոտների, հեծանիվների և, անհրաժեշտության դեպքում, անհատական շարժունակության տրանսպորտային միջոցների կողմից:$q$),
  ($q$lordokami$q$, $q$2160$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal de circulación prohibida (R-100) afecta a toda clase de vehículos, sin excepciones para motocicletas, turismos u otro tipo concreto.$q$),
  ($q$lordokami$q$, $q$2160$q$, $q$en$q$, $q$explanation$q$, $q$This traffic-prohibited sign (R-100) applies to all kinds of vehicles, with no exceptions for motorcycles, cars or any other specific type.$q$),
  ($q$lordokami$q$, $q$2160$q$, $q$ru$q$, $q$explanation$q$, $q$Этот знак «Движение запрещено» (R-100) касается всех видов транспортных средств, без исключений для мотоциклов, легковых автомобилей или иного конкретного типа.$q$),
  ($q$lordokami$q$, $q$2160$q$, $q$hy$q$, $q$explanation$q$, $q$Երթևեկության արգելքի այս նշանը (R-100) վերաբերում է բոլոր տեսակի տրանսպորտային միջոցներին, առանց բացառությունների մոտոցիկլետների, մարդատար ավտոմեքենաների կամ այլ կոնկրետ տեսակի համար:$q$),
  ($q$lordokami$q$, $q$290$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal (S-970) indica la situación de un extintor de incendios y de un teléfono de emergencia (SOS), útiles en caso de avería o incidente.$q$),
  ($q$lordokami$q$, $q$290$q$, $q$en$q$, $q$explanation$q$, $q$This sign (S-970) indicates the location of a fire extinguisher and an emergency telephone (SOS), useful in case of breakdown or incident.$q$),
  ($q$lordokami$q$, $q$290$q$, $q$ru$q$, $q$explanation$q$, $q$Этот знак (S-970) указывает местоположение огнетушителя и аварийного телефона (SOS), полезных в случае поломки или происшествия.$q$),
  ($q$lordokami$q$, $q$290$q$, $q$hy$q$, $q$explanation$q$, $q$Այս նշանը (S-970) ցույց է տալիս հրդեհմարիչի և վթարային հեռախոսի (SOS) գտնվելու վայրը, որոնք օգտակար են խափանման կամ միջադեպի դեպքում:$q$),
  ($q$lordokami$q$, $q$823$q$, $q$es$q$, $q$explanation$q$, $q$Esta señal (R-200) indica la prohibición de pasar sin detenerse: hay que parar antes de la línea de detención, con independencia de que exista o no tráfico en ese momento.$q$),
  ($q$lordokami$q$, $q$823$q$, $q$en$q$, $q$explanation$q$, $q$This sign (R-200) prohibits proceeding without stopping: you must stop before the stop line, whether or not there is any traffic at that moment.$q$),
  ($q$lordokami$q$, $q$823$q$, $q$ru$q$, $q$explanation$q$, $q$Этот знак (R-200) запрещает проезд без остановки: нужно остановиться перед линией остановки независимо от того, есть ли в этот момент движение.$q$),
  ($q$lordokami$q$, $q$823$q$, $q$hy$q$, $q$explanation$q$, $q$Այս նշանը (R-200) արգելում է առանց կանգ առնելու անցնելը. պետք է կանգ առնել կանգառի գծից առաջ՝ անկախ նրանից՝ այդ պահին երթևեկություն կա, թե ոչ։$q$),
  ($q$lordokami$q$, $q$1520$q$, $q$es$q$, $q$explanation$q$, $q$No. Desde el 1 de octubre de 2026 (RD 518/2026), el art. 118.2 RGC obliga a los ciclistas a llevar casco en vías interurbanas sin ninguna excepción: ya no existen las antiguas exenciones por rampas prolongadas, calor extremo o razones médicas.$q$),
  ($q$lordokami$q$, $q$1520$q$, $q$en$q$, $q$explanation$q$, $q$No. Since 1 October 2026 (RD 518/2026), Art. 118.2 RGC requires cyclists to wear a helmet on interurban roads with no exceptions: the former exemptions for long uphill gradients, extreme heat or medical reasons no longer exist.$q$),
  ($q$lordokami$q$, $q$1520$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. С 1 октября 2026 года (RD 518/2026) ст. 118.2 RGC обязывает велосипедистов носить шлем на межгородских дорогах без каких-либо исключений: прежних исключений для длинных подъёмов, сильной жары и медицинских причин больше нет.$q$),
  ($q$lordokami$q$, $q$1520$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ 2026 թվականի հոկտեմբերի 1-ից (RD 518/2026) RGC-ի 118.2 հոդվածը հեծանվորդներին պարտավորեցնում է միջքաղաքային ճանապարհներին կրել սաղավարտ՝ առանց որևէ բացառության. երկար վերելքների, ծայրահեղ շոգի կամ բժշկական պատճառների նախկին բացառությունները այլևս չկան։$q$),
  ($q$lordokami$q$, $q$1705$q$, $q$es$q$, $q$explanation$q$, $q$No. El RD 518/2026 (en vigor desde el 1.10.2026) suprimió el art. 119.3 RGC, por lo que los distribuidores de mercancías ya no están exentos del cinturón de seguridad, ni en poblado ni fuera de él.$q$),
  ($q$lordokami$q$, $q$1705$q$, $q$en$q$, $q$explanation$q$, $q$No. RD 518/2026 (in force since 1 October 2026) repealed Art. 119.3 RGC, so goods distributors are no longer exempt from wearing a seat belt, either in built-up areas or outside them.$q$),
  ($q$lordokami$q$, $q$1705$q$, $q$ru$q$, $q$explanation$q$, $q$Нет. RD 518/2026 (в силе с 1 октября 2026 г.) отменил п. 3 ст. 119 RGC, поэтому развозчики товаров больше не освобождены от ремня безопасности ни в населённом пункте, ни за его пределами.$q$),
  ($q$lordokami$q$, $q$1705$q$, $q$hy$q$, $q$explanation$q$, $q$Ոչ։ RD 518/2026-ը (ուժի մեջ է 2026 թվականի հոկտեմբերի 1-ից) վերացրել է RGC-ի 119-րդ հոդվածի 3-րդ կետը, ուստի ապրանքների առաքիչներն այլևս ազատված չեն անվտանգության գոտի կրելուց՝ ո՛չ բնակավայրում, ո՛չ դրանից դուրս։$q$),
  ($q$lordokami$q$, $q$664$q$, $q$es$q$, $q$explanation$q$, $q$Un conductor de reparto no tiene exención propia: el RD 518/2026 (en vigor desde el 1.10.2026) suprimió el art. 119.3 RGC, por lo que debe usar siempre el cinturón (salvo las exenciones generales del art. 119, como la marcha atrás o un certificado médico).$q$),
  ($q$lordokami$q$, $q$664$q$, $q$en$q$, $q$explanation$q$, $q$A delivery driver has no exemption of their own: RD 518/2026 (in force since 1 October 2026) repealed Art. 119.3 RGC, so the seat belt must always be worn (apart from the general exemptions in Art. 119, such as reversing or a medical certificate).$q$),
  ($q$lordokami$q$, $q$664$q$, $q$ru$q$, $q$explanation$q$, $q$У водителя развозного транспорта нет собственного освобождения: RD 518/2026 (в силе с 1 октября 2026 г.) отменил п. 3 ст. 119 RGC, поэтому ремень нужно пристёгивать всегда (кроме общих исключений ст. 119, например при движении задним ходом или при наличии медицинской справки).$q$),
  ($q$lordokami$q$, $q$664$q$, $q$hy$q$, $q$explanation$q$, $q$Առաքման տրանսպորտային միջոցի վարորդը սեփական ազատում չունի. RD 518/2026-ը (ուժի մեջ է 2026 թվականի հոկտեմբերի 1-ից) վերացրել է RGC-ի 119-րդ հոդվածի 3-րդ կետը, ուստի անվտանգության գոտին միշտ պետք է կապած լինի (բացառությամբ 119-րդ հոդվածի ընդհանուր ազատումների, օրինակ՝ հետընթաց ընթանալիս կամ բժշկական տեղեկանքի առկայության դեպքում)։$q$),
  ($q$lordokami$q$, $q$118$q$, $q$es$q$, $q$text$q$, $q$En esta calle, con un carril por sentido de circulación, no hay señal de limitación de velocidad. ¿A qué velocidad máxima se puede circular?$q$),
  ($q$lordokami$q$, $q$118$q$, $q$es$q$, $q$option_c$q$, $q$30 km/h.$q$),
  ($q$lordokami$q$, $q$118$q$, $q$es$q$, $q$explanation$q$, $q$En una vía urbana con un único carril por sentido de circulación y sin señal específica de limitación, el límite genérico es de 30 km/h (art. 50.1 b) RGC).$q$),
  ($q$lordokami$q$, $q$118$q$, $q$en$q$, $q$text$q$, $q$On this street, which has one lane in each direction, there is no speed limit sign. What is the maximum speed at which you may drive?$q$),
  ($q$lordokami$q$, $q$118$q$, $q$en$q$, $q$option_c$q$, $q$30 km/h.$q$),
  ($q$lordokami$q$, $q$118$q$, $q$en$q$, $q$explanation$q$, $q$On an urban road with a single lane in each direction and no specific limit sign, the generic limit is 30 km/h (Art. 50.1 b) RGC).$q$),
  ($q$lordokami$q$, $q$118$q$, $q$ru$q$, $q$text$q$, $q$На этой улице с одной полосой в каждом направлении нет знака ограничения скорости. С какой максимальной скоростью можно ехать?$q$),
  ($q$lordokami$q$, $q$118$q$, $q$ru$q$, $q$option_c$q$, $q$30 км/ч.$q$),
  ($q$lordokami$q$, $q$118$q$, $q$ru$q$, $q$explanation$q$, $q$На городской дороге с одной полосой в каждом направлении и без специального знака общий предел скорости — 30 км/ч (ст. 50.1 b) RGC).$q$),
  ($q$lordokami$q$, $q$118$q$, $q$hy$q$, $q$text$q$, $q$Այս փողոցում, որտեղ յուրաքանչյուր ուղղությամբ մեկ գոտի կա, արագության սահմանափակման նշան չկա։ Ո՞րն է առավելագույն թույլատրելի արագությունը։$q$),
  ($q$lordokami$q$, $q$118$q$, $q$hy$q$, $q$option_c$q$, $q$30 կմ/ժ։$q$),
  ($q$lordokami$q$, $q$118$q$, $q$hy$q$, $q$explanation$q$, $q$Քաղաքային ճանապարհին, որտեղ յուրաքանչյուր ուղղությամբ մեկ գոտի է և հատուկ սահմանափակման նշան չկա, ընդհանուր սահմանաչափը 30 կմ/ժ է (RGC, 50.1 b) հոդված)։$q$),
  ($q$lordokami$q$, $q$2344$q$, $q$es$q$, $q$explanation$q$, $q$La señal es R-411 (velocidad mínima: 50 km/h). A 80 km/h no se circula por debajo de la velocidad mínima indicada, por lo que la circulación es correcta.$q$),
  ($q$lordokami$q$, $q$2344$q$, $q$en$q$, $q$explanation$q$, $q$The sign is R-411 (minimum speed: 50 km/h). At 80 km/h the vehicle is not driving below the indicated minimum speed, so it is driving correctly.$q$),
  ($q$lordokami$q$, $q$2344$q$, $q$ru$q$, $q$explanation$q$, $q$Знак R-411 означает минимальную скорость 50 км/ч. При движении со скоростью 80 км/ч автомобиль не едет медленнее указанного минимума, поэтому движение является правильным.$q$),
  ($q$lordokami$q$, $q$2344$q$, $q$hy$q$, $q$explanation$q$, $q$Նշանը R-411 է (նվազագույն արագություն՝ 50 կմ/ժ)։ 80 կմ/ժ արագությամբ շարժվելիս մեքենան չի գնում նշված նվազագույնից ցածր, ուստի երթևեկությունը ճիշտ է։$q$),
  ($q$lordokami$q$, $q$696$q$, $q$es$q$, $q$explanation$q$, $q$En esta señal de carriles (S-50c), los dos de la izquierda tienen velocidad mínima de 70 km/h (R-411); a 60 km/h no se puede circular por ellos y hay que ir por el de la derecha, que no la tiene. Además, fuera de poblado se circula normalmente por el carril situado más a la derecha (art. 31 RGC).$q$),
  ($q$lordokami$q$, $q$696$q$, $q$en$q$, $q$explanation$q$, $q$On this lane sign (S-50c), the two left-hand lanes have a minimum speed of 70 km/h (R-411); at 60 km/h you cannot use them and must take the right-hand lane, which has no minimum. Moreover, outside built-up areas you normally drive in the lane furthest to the right (Art. 31 RGC).$q$),
  ($q$lordokami$q$, $q$696$q$, $q$ru$q$, $q$explanation$q$, $q$На этом знаке полос (S-50c) у двух левых полос минимальная скорость 70 км/ч (R-411); при 60 км/ч ехать по ним нельзя, нужно занять правую полосу, где минимума нет. Кроме того, вне населённого пункта обычно движутся по крайней правой полосе (ст. 31 RGC).$q$),
  ($q$lordokami$q$, $q$696$q$, $q$hy$q$, $q$explanation$q$, $q$Գոտիների այս նշանի (S-50c) վրա երկու ձախ գոտիների համար սահմանված է նվազագույն արագություն 70 կմ/ժ (R-411): 60 կմ/ժ արագությամբ դրանցով շարժվել չի թույլատրվում, պետք է օգտվել աջ գոտուց, որտեղ նվազագույն արագություն չկա: Բացի այդ, բնակավայրից դուրս սովորաբար շարժվում են ամենաաջ գոտով (RGC 31-րդ հոդված):$q$)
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
  from (values ($q$lordokami$q$, $q$1700$q$, $q$a$q$),
  ($q$lordokami$q$, $q$1357$q$, $q$b$q$),
  ($q$rd518-2026$q$, $q$071$q$, $q$b$q$),
  ($q$lordokami$q$, $q$1554$q$, $q$a$q$),
  ($q$lordokami$q$, $q$1520$q$, $q$a$q$),
  ($q$lordokami$q$, $q$1705$q$, $q$b$q$),
  ($q$lordokami$q$, $q$664$q$, $q$b$q$)) k(src, ref, correct)
  join public.questions q on q.source = k.src and q.source_ref = k.ref where q.correct <> k.correct;
