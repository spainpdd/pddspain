# Сверка спорных вопросов с действующими правилами (RGC/LSV, RD 518/2026) и картинками

Проверено 100 вопросов из списка замечаний. Источник правил — консолидированные тексты BOE в папке `_law_text`, картинки вопросов смотрели вживую. Правки одинаково внесены во все 4 языка (es, en, ru, hy) и в китайский.

SQL для базы: `question-fixes.sql` (безопасный: обновляет поле, только если там всё ещё прежний текст; в конце сам проверяет результат).

## Итоги

- ИЗМЕНЁН ключ ответа: 3
- устаревшее правило — вопрос переработан: 1
- исправлено пояснение: 43
- исправлена опечатка/кодировка: 24
- нужно ваше решение: 2
- без изменений (всё согласовано): 27

## 1. Изменён ключ ответа (3 вопроса)

### lordokami|1267: A → B
**Вопрос:** Этот знак запрещает въезд...
- a) грузовикам и фургонам.
- b) всем транспортным средствам, предназначенным для перевозки грузов.
- c) всем транспортным средствам, предназначенным для перевозки опасных грузов.

**Основание:** R-106: denominación oficial del catálogo de señales (RGC Anexo I): «Entrada prohibida a vehículos destinados al transporte de mercancías»; coincide literalmente con la opción b. El dibujo de la señal muestra un camión.

**Комментарий:** Ключ a («грузовики и фургоны») не совпадает с официальным названием знака R-106 — оно дословно равно варианту b. Ключ → b. Рекомендую всё же открыть картинку и убедиться, что знак без цифры тоннажа.

### lordokami|1693: A → B
**Вопрос:** Шины автомобиля необходимо менять...
- a) не реже чем раз в 5 лет, даже если они не изношены.
- b) только если на них есть неравномерный износ, порезы, трещины или деформации.
- c) только если глубина протектора менее 1,6 миллиметра.

**Основание:** RGV Anexo VII: profundidad mínima 1,6 mm y prohibición de cortes/grietas/deformaciones; ninguna norma exige cambiar neumáticos cada 5 años.

**Комментарий:** Ключ a («не реже раза в 5 лет») не подтверждается ни одной нормой. Вариант b переписан так, чтобы он был полным и верным (износ/порезы/деформации ИЛИ протектор < 1,6 мм), ключ → b. Требует вашего согласия: вопрос переработан.

### lordokami|59: B → C
**Вопрос:** При обгоне пешехода обязательно соблюдать боковой интервал не менее 1,50 метра при движении...
- a) только в населённом пункте.
- b) только на загородных дорогах.
- c) на любой дороге, как в населённом пункте, так и за его пределами.

**Основание:** Art. 85.4 RGC vigente: al adelantar a peatones, ... «guardando una anchura de seguridad de, al menos, 1,5 metros», sin limitarlo a fuera de poblado (la antigua redacción decía «fuera de poblado»). Imagen remota no vista.

**Комментарий:** Ключ b («только загородные») основан на старой редакции ст. 85.4 («fuera de poblado»); действующая норма — на любой дороге, т.е. вариант c, с которым уже согласно пояснение. Картинку (image_remote) не видел — проверить, что она не изображает только загородную дорогу с подписью-подсказкой.


## 2. Устарело после RD 518/2026 (с 1 октября 2026)

### lordokami|1185
Исключение «в сильную жару» отменено с 01.10.2026. Предложена переработка вопроса с сохранением ключа c (меняются все поля); альтернатива — исключить вопрос.

**Основание:** RD 518/2026 (en vigor 1-10-2026), preámbulo: «Se suprimen, por carecer de sentido, las exenciones existentes en la actualidad»; nuevo Art. 118.2 RGC sin excepciones por calor ni rampas. На картинке — велосипед на загородной грунтовке.

Также по теме RD 518/2026: lordokami|59 (1,5 м при обгоне пешехода — теперь на любой дороге).


## 3. Нужно ваше решение (я НЕ менял, в SQL их нет)

### lordokami|801  (сейчас ключ A)
**Вопрос:** При приближении к неподвижному транспортному средству на проезжей части, обязательно ли снижать скорость?
- a) Только за пределами населённого пункта.
- b) Да, на дороге любого типа.
- c) Нет.

**Основание:** Art. 46.1.f RGC: moderar la velocidad «fuera de poblado al acercarse a vehículos inmovilizados en la calzada» (apoya a). Pero art. 88.1 RGC (RD 518/2026, vigente 01-10-2026): al rebasar un vehículo inmovilizado que ocupe la calzada hay que «reducir la velocidad en al menos 20 km/h» en cualquier vía (apoya b). Imagen: furgoneta detenida en el borde de carretera interurbana.

**Комментарий:** Конфликт норм: ст. 46.1.f по-прежнему говорит «fuera de poblado» (ключ a), а новая ст. 88.1 требует снижать скорость на ≥20 км/ч при объезде стоящего ТС на любой дороге (вариант b). Рекомендую сменить ключ на b с пояснением по ст. 88.1 либо переформулировать вопрос под ст. 46.1.f явно; решить, как DGT будет трактовать после 01.10.2026.

### lordokami|822  (сейчас ключ B)
**Вопрос:** Если вам приходится остановить автомобиль на автомагистрали из-за неисправности, можно ли сделать это на разделительной полосе?
- a) Нет, это возможно только с правой стороны, даже если это займёт часть проезжей части.
- b) Да, если нет другой возможности.
- c) Нет, нужно доехать до ближайшей зоны отдыха.

**Основание:** Art. 130.2 RGC: si precisan auxilio, dirigirse a la primera salida por el arcén derecho; «si ello no fuera posible, deberán detenerse en el arcén derecho de la vía o en el lugar donde cause menor obstáculo». Art. 91.2.e: parada/estacionamiento en medianas = lugar peligroso. Ninguna norma menciona expresamente la mediana para inmovilización. Imagen: autovía con mediana ajardinada y biondas.

**Комментарий:** Ключ b («да, если нет другой возможности») — старый ответ DGT, прямо в действующем тексте не подтверждён; ст. 130.2 называет правую обочину или место наименьшей помехи, а ст. 91.2.e считает стоянку на разделительной полосе опасной. Человеку проверить актуальный ответ DGT; возможно, лучше переписать вопрос под ст. 130.2 или исключить.


## 4. Остальные правки по вопросам

| Вопрос | Что сделано | Основание (кратко) |
|---|---|---|
| lordokami|1091 | исправлена опечатка/кодировка (text) | Art. 20 RGC: viajeros de más de nueve plazas — 0,3 g/l sangre / 0,15 mg/l aire espirado. RD 518/2026 no modifica el art. 20. |
| lordokami|1101 | исправлено пояснение (explanation) | Art. 4.2 RGCOND, clase B, excepciones: «Se podrán conducir dentro del territorio nacional con el permiso de la clase B, con una antigüedad superior a tres años, |
| lordokami|1143 | исправлена опечатка/кодировка (c) | RGV Anexo XI, V-16: «se colocará en la parte más alta posible del vehículo inmovilizado garantizado su máxima visibilidad» (la errata «garantizado» está en el p |
| lordokami|1157 | исправлена опечатка/кодировка (b) | Art. 94 RGC: prohibido estacionar «delante de los vados señalizados correctamente». Картинка — знак R-308e VADO. |
| lordokami|1230 | исправлено пояснение (explanation) | Art. 106.2 RGC: «deberá utilizarse la luz antiniebla delantera o la luz de corto o largo alcance». Картинка — туманная дорога днём. |
| lordokami|124 | исправлено пояснение (explanation) | Anexo I RGC, M-2.1–M-2.3: «ningún conductor… debe atravesarla ni circular… sobre ella… (excepto en los casos establecidos en el RGC)»; Art. 88.2 RGC permite reb |
| lordokami|1291 | исправлено пояснение (explanation) | Art. 87.1.c) RGC: prohibido adelantar en intersecciones «salvo cuando: 1.º Se trate de una plaza de circulación giratoria o glorieta». Картинка — кольцо. |
| lordokami|1333 | исправлено пояснение (explanation) | Art. 61.2 RGC: ante la señal de prioridad en sentido contrario, el que llegue por ese extremo debe retroceder/dejar paso. Картинка — R-5 (красная стрелка вверх, |
| lordokami|1347 | исправлено пояснение (explanation) | Art. 94.1.a RGC: prohibido parar «en las curvas y cambios de rasante de visibilidad reducida… y en los túneles… y tramos de vías afectados por la señal Túnel»;  |
| lordokami|1441 | исправлено пояснение (explanation) | RGC anexo I, 1.2.e: luz roja intermitente hacia delante: «debe detener el vehículo en el lado derecho, delante del vehículo policial, en un lugar donde no gener |
| lordokami|1501 | исправлено пояснение (explanation) | Imagen: triángulo de peligro con barrera (P-7 «paso a nivel con barreras») sobre cartelón de aproximación de 3 franjas rojas; no hay aspa de San Andrés. |
| lordokami|1517 | исправлено пояснение (explanation) | Art. 36.1 RGC (redacción RD 518/2026): «vehículos especiales con masa máxima autorizada no superior a 3.500 kilogramos… circularán por el arcén de su derecha, s |
| lordokami|155865 | исправлена опечатка/кодировка (a, text) | Art. 64.2.a RGC (RD 518/2026): ciclistas tienen prioridad «cuando circulen por un carril bici, paso para ciclistas o arcén debidamente señalizados». Imagen: mar |
| lordokami|155871 | исправлена опечатка/кодировка (c, text) | RGV anexo XI, V-2: «indica la posición en la vía o en sus inmediaciones de un vehículo que desempeña un servicio… o a una velocidad que no supere los 40 km/h»;  |
| lordokami|155872 | исправлено пояснение (explanation) | Imagen: cartel azul «PAJARES» con recuadro general y filas de camión y turismo, todas en blanco (sin «cerrado» ni «cadenas»). Definición de la señal no está en  |
| lordokami|155883 | исправлено пояснение (explanation) | R-112 (catálogo RGC): «Entrada prohibida a vehículos de motor con remolque que no sea un semirremolque o un remolque de un solo eje» (definición no presente en  |
| lordokami|155893 | исправлена опечатка/кодировка (a) | Clasificación DGT de distintivos ambientales: 0 emisiones = BEV, REEV, PHEV con autonomía ≥40 km, pila de combustible. Imagen: distintivo «0 Emisiones». |
| lordokami|155936 | исправлена опечатка/кодировка (b) | Clasificación DGT: ECO = PHEV con autonomía <40 km, HEV, gas natural/GLP. Imagen: distintivo ECO. |
| lordokami|155976 | исправлена опечатка/кодировка (a) | Art. 77 RGC: para abandonar una autopista o autovía, circular por el carril más próximo a la salida y «penetrar lo antes posible en el carril de deceleración». |
| lordokami|155991 | исправлена опечатка/кодировка (c) | Material DGT de factores de riesgo: la conducción nocturna con mala iluminación favorece la fatiga; buena ventilación la previene. |
| lordokami|155992 | исправлена опечатка/кодировка (text) | Битая кодировка «â¦» вместо «…». Imagen: persona con aspecto triste. |
| lordokami|156 | исправлена опечатка/кодировка (a, b, c) | En los textos legales locales (RGCOND) no hay lista de ADAS; la regula la Instrucción DGT COND 2024/12 «ADAS en pruebas de aptitud» (dgt.es), que permite el fre |
| lordokami|1566 | исправлено пояснение (explanation) | Imagen: señal R-5 (círculo rojo, flecha negra hacia abajo grande, flecha roja hacia arriba) — prioridad para el sentido contrario. Art. 60.1 RGC: «donde no haya |
| lordokami|1664 | исправлено пояснение (explanation) | Art. 85.4 RGC (redacción RD 518/2026, vigente desde 01.10.2026): adelantar a ciclomotores «ocupando parte o la totalidad del carril contiguo… anchura de segurid |
| lordokami|1702 | исправлено пояснение (explanation) | Art. 48.1.a RGC: convencional, turismos 90 km/h. Art. 51 RGC «Velocidades máximas en adelantamientos. (Derogado)». Imagen: carretera convencional de un carril p |
| lordokami|1758 | исправлено пояснение (explanation) | Imagen: R-308d, estacionamiento prohibido con «16-31» (segunda quincena). El catálogo de señales no está en los textos locales; el horario de las 9 h se toma de |
| lordokami|1769 | исправлена опечатка/кодировка (a, explanation) | Error léxico: «velocidad más larga» en lugar de «marcha más larga» (en/ru y la explicación es ya dicen «marcha/gear»). Imagen: carretera nevada. |
| lordokami|1841 | исправлена опечатка/кодировка (text) | Imagen: señal azul con tres flechas, la izquierda se desvía hacia la izquierda y dos rectas — calzada de 3 carriles con bifurcación a la izquierda. |
| lordokami|1898 | исправлена опечатка/кодировка (c) | Art. 7.2 RGC: «Tanto en las vías públicas urbanas como en las interurbanas se prohíbe la circulación… con el llamado escape libre». |
| lordokami|1903 | исправлено пояснение (explanation) | Imagen: señal R-301 «10» sobre la S-28 «Calle residencial». Art. 50.1.a RGC: 20 km/h en vías de plataforma única; art. 50.2: puede rebajarse con señalización es |
| lordokami|1983 | исправлено пояснение (explanation) | Art. 49.1 RGC: 60 km/h en autopistas/autovías; «en las restantes vías, a una velocidad inferior a la mitad de la genérica». Art. 48.1.a: convencional, turismos  |
| lordokami|2198 | исправлено пояснение (explanation) | Art. 50.1.b RGC: límite genérico 30 km/h en vías de un único carril por sentido; art. 50.3: la autoridad municipal puede elevarlo hasta 50 km/h 'previa señaliza |
| lordokami|2299 | исправлена опечатка/кодировка (text) | Art. 48.1.a RGC (tabla): vehículos mixtos adaptables — 100 km/h en autopista/autovía, 90 km/h en convencional. Imagen: carretera convencional. |
| lordokami|236 | исправлена опечатка/кодировка (a) | Art. 15.6 RGC: carga que sobresale por detrás — señal V-20; de noche además luz roja; si sobresale por delante — luz blanca. |
| lordokami|2372 | исправлено пояснение (explanation, text) | Art. 117.1 y 117.3 RGC: menores de estatura igual o inferior a 135 cm deben ir en los asientos traseros con SRI; solo excepcionalmente delante (sin asientos tra |
| lordokami|2381 | исправлено пояснение (explanation) | Art. 33 RGC: en poblado, en calzadas con al menos dos carriles para el mismo sentido, el conductor 'podrá utilizar el que mejor convenga a su destino'. Imagen:  |
| lordokami|2484 | исправлено пояснение (explanation) | Art. 48.1.a RGC: automóviles con remolque — 80 km/h en carretera convencional; art. 49.1: fuera de autopistas/autovías la mínima es la mitad de la genérica de c |
| lordokami|2541 | исправлено пояснение (explanation) | Art. 49.1 RGC: en vías distintas de autopista/autovía se prohíbe circular a velocidad inferior a la mitad de la genérica; Art. 48.1.a: convencional, turismos 90 |
| lordokami|278 | исправлено пояснение (explanation) | Imagen: tres carriles con flechas (izquierda: giro izquierda; centro: recto; derecha: recto/derecha); turismo en el carril central con intermitente izquierdo. A |
| lordokami|293 | исправлено пояснение (explanation) | Art. 51 RGC «Velocidades máximas en adelantamientos. (Derogado)». Art. 52.1.a: prevalecen las velocidades fijadas mediante señales. Imagen: autovía con señal R- |
| lordokami|308 | исправлено пояснение (explanation) | Art. 108.2 RGC: las realizadas con el brazo «anularán cualquier otra indicación óptica que las contradiga». Art. 109.2.a: brazo doblado hacia arriba = desplazam |
| lordokami|31 | исправлена опечатка/кодировка (text) | Art. 106.2 RGC: «La luz antiniebla trasera solamente deberá llevarse encendida cuando... niebla espesa, lluvia muy intensa, fuerte nevada...». DGT lo interpreta |
| lordokami|35 | исправлено пояснение (explanation) | Imagen: señal S-7 (velocidad máxima aconsejada 70) con panel complementario de nube con lluvia. Los paneles complementarios precisan las condiciones de aplicaci |
| lordokami|351 | исправлено пояснение (explanation) | RGC Anexo I, 1.2.a: «Bandera roja: indica que a partir del paso del vehículo que la porta, la calzada queda temporalmente cerrada al tráfico...»; 1.2.c bandera  |
| lordokami|402 | исправлено пояснение (explanation) | Art. 31.1 y 31.2 RGC (redacción RD 518/2026 sin cambios de fondo): conjuntos de más de 7 m por el carril derecho y el inmediato. Art. 48.1.a: automóviles con re |
| lordokami|410 | исправлено пояснение (explanation) | Art. 57.1.b RGC: «Los vehículos que circulen por raíles tienen derecho de prioridad de paso sobre los demás usuarios» (en defecto de señal). Imagen: cruce sin s |
| lordokami|418 | исправлено пояснение (explanation) | Imagen: cartel A-6 A Coruña con flechas hacia abajo (dirección propia) y cartel «500 m / salida 20 / Las Rozas» con flecha de salida; numeración de salida propi |
| lordokami|440 | исправлено пояснение (explanation) | Art. 20 RGC: 0,15 mg/l «durante los dos años siguientes a la obtención del permiso o licencia que les habilita para conducir»; solo la antigüedad de la licencia |
| lordokami|466 | исправлена опечатка/кодировка (a, b, c) | Variantes es con comillas rotas (â…â) por mala codificación; el resto de idiomas está bien. RCTA = Rear Cross Traffic Alert. |
| lordokami|502 | исправлена опечатка/кодировка (c) | Art. 35.2.a RGC (redacción RD 518/2026): los carriles VAO pueden usarse «aun cuando sólo lo ocupe su conductor, si el vehículo ostenta la señal V-15 o la tarjet |
| lordokami|546 | исправлено пояснение (explanation) | Вопрос из раздела факторов риска (не норма RGC); ключ a = состояние и поведение водителя. Пояснение добавляло «а также внешние факторы», размывая ключ. |
| lordokami|596 | исправлено пояснение (explanation) | Art. 51 RGC «Velocidades máximas en adelantamientos. (Derogado)». Imagen: autopista/autovía con cartel azul de salida. |
| lordokami|628 | исправлено пояснение (explanation) | Concepto ADAS (no artículo RGC): en este contexto EBD = Emergency Brake Display (luces de freno intermitentes en frenada de emergencia), no «distribución electr |
| lordokami|640 | исправлена опечатка/кодировка (c) | Битая кодировка кавычек (â\x80\x9c/â\x80\x9d) в es-варианте c. Ключ b соответствует принятому DGT ответу (LDW не действует при намеренном уклоняющем манёвре). I |
| lordokami|687 | исправлено пояснение (explanation) | Concepto ADAS: «información» de ángulo muerto = solo aviso (principalmente visual en el retrovisor), por eso a («únicamente sonora») es incorrecta. Imagen: retr |
| lordokami|703 | исправлена опечатка/кодировка (c) | Art. 51 RGC derogado: no se puede superar la velocidad genérica para adelantar. Imagen: motocicletas en carretera convencional. |
| lordokami|725 | исправлена опечатка/кодировка (c, text) | Art. 12.3 RGC (redacción RD 518/2026): podrán arrastrar remolque ... «a) Que la circulación sea de día y en condiciones que no disminuyan la visibilidad». Image |
| lordokami|749 | исправлено пояснение (explanation) | Anexo I LSV, pto. 11: vehículo para PMR «se les equipara a los ciclomotores de tres ruedas»; pto. 12: se excluyen de «vehículo de motor». Imagen r105: ciclomoto |
| lordokami|769 | исправлено пояснение (a, explanation) | Art. 130 RGC vigente (tras RD 159/2021) ya no recoge la excepción de arrastre «en condiciones de seguridad ... salvo autopistas/autovías» de la redacción anteri |
| lordokami|835 | исправлено пояснение (explanation) | Картинка: R-308c «1-15» (запрет стоянки в 1-ю половину месяца). Норма о смене стороны в 9:00 в консолид. RGC не найдена; это устойчивый критерий DGT (официальны |
| lordokami|858 | исправлена опечатка/кодировка (explanation, text) | Art. 109.2.c RGC: si la inmovilización se realiza para parar o estacionar, se utilizará además el indicador de dirección del lado hacia el que se efectúe. Ключ  |
| lordokami|871 | исправлено пояснение (explanation) | Art. 146 RGC: «Una luz roja en forma de aspa determina la prohibición de ocupar el carril indicado». Art. 40 RGC: doble discontinua delimita carril reversible.  |
| lordokami|880 | исправлена опечатка/кодировка (b) | Определение времени реакции: от восприятия опасности до ответа на неё (вариант a). Картинка: часы и автомобиль — нейтральна. |
| lordokami|886 | исправлено пояснение (explanation) | Art. 41.1 RGC: por fluidez, uso «limitada a las motocicletas y turismos… incluidos los turismos con remolque» (prohibido); por obras «podrán circular… todos los |
| lordokami|908 | исправлено пояснение (explanation) | Art. 106.2 RGC: «La luz antiniebla trasera solamente deberá llevarse encendida cuando las condiciones… sean especialmente desfavorables, como… niebla espesa, ll |
| lordokami|992 | исправлено пояснение (explanation) | Art. 42.1 RGC: carril adicional circunstancial, 60–80 km/h, luz de cruce, «deberán observarse, en cuanto sean aplicables, las normas… del artículo anterior». Яв |
| rd518-2026|053 | исправлено пояснение (explanation) | Art. 87.1.b RGC (redacción RD 518/2026, art. único «Trece», en vigor 01.10.2026): «En los pasos para peatones señalizados…, en las intersecciones con vías para  |

## 5. Проверено, менять не нужно
lordokami|1004, lordokami|1018, lordokami|1035, lordokami|1170, lordokami|1210, lordokami|1345, lordokami|1391, lordokami|156000, lordokami|1726, lordokami|1741, lordokami|1780, lordokami|206, lordokami|2101, lordokami|2145, lordokami|2165, lordokami|2171, lordokami|2220, lordokami|231, lordokami|233, lordokami|246, lordokami|415, lordokami|503, lordokami|544, lordokami|568, lordokami|793, lordokami|899, rd518-2026|070


## Не исправлялось (сознательно)
- Дубли и почти дубли вопросов (список в SOURCE_ISSUES.md): удаление изменит состав тестов — только по вашему решению.
- Картинки: в двух вопросах (lordokami|59, 155976) картинка лежит во внешнем хранилище, её не смотрели; на ответ она не влияет.
- Все остальные ~2200 вопросов сверялись только если попали в список замечаний. Рекомендую отдельным шагом прогнать ВСЕ старые вопросы по темам, которые затронул RD 518/2026 (шлемы, СИМ/VMP, обгон, жесты, светоотражающие жилеты, дети в авто и т.д.): lordokami|59 и 1185 показывают, что часть старых вопросов после 1 октября устарела.
