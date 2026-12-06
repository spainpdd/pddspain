# Перевод вопросов DGT на упрощённый китайский (简体中文) — правила и глоссарий

Аудитория: китайцы в Испании, готовятся к теоретическому экзамену DGT. Экзамен идёт на испанском, поэтому перевод — учебная помощь: он должен точно передавать правило, термины стабильны во всех вопросах.

## Формат
- Вход: JSON-список объектов `{k, correct, es:{text,a,b,c,explanation}, en:{...}}`. Основа перевода — испанский (es); английский (en) — только для сверки смысла.
- Выход: JSON-список в том же порядке `{"k": "...", "zh": {"text","a","b","c","explanation"}}`. Поле `k` скопировать без изменений. Всех вопросов на входе = всех на выходе.
- Если `es.c` пустой — `zh.c` тоже пустая строка "" (в вопросе два варианта).
- Ничего не добавлять и не убирать: не объяснять, не оценивать, не менять порядок вариантов, не раскрывать правильный ответ в формулировке вопроса.

## Правила качества (самое важное — точность смысла)
1. Правило ПДД должно звучать так же строго, как в оригинале: «puede» = 可以; «debe/tiene que/está obligado» = 必须/有义务; «está prohibido/no se permite» = 禁止/不允许; «está permitido» = 允许; «solamente/únicamente/sólo» = 仅/只有; «siempre» = 总是/一律; «nunca/en ningún caso» = 绝不/在任何情况下都不; «salvo/excepto» = 除……外; «como mínimo» = 至少; «como máximo/máxima» = 最多/最高; «más de» = 超过; «menos de» = 不足/少于; «a partir de» = 从……起/达到. Отрицания, «только», «всегда/никогда» никогда не терять.
2. Числа, единицы, проценты и сроки — как в оригинале, арабскими цифрами. Единицы: 米, 厘米, 公里, 公里/小时, 吨, 千克, 升, 毫克/升 (mg/l), 克/升 (g/l). Спанские десятичные запятые заменять точкой (0,5 → 0.5). «Km/h» писать «公里/小时».
3. Вопросы-продолжения: если испанский текст оканчивается «...», а варианты продолжают фразу, то китайский вопрос тоже оканчивается «……», и КАЖДЫЙ вариант должен грамматически продолжать его. Если китайский порядок слов не позволяет, перестройте формулировку вопроса (но не варианты по смыслу), чтобы связка «вопрос + любой вариант» читалась как нормальное предложение.
4. Стиль: нейтральный, экзаменационный, как в официальных китайских материалах по ПДД. Короткие ясные предложения. Знаки препинания китайские: ，。？：、（）； многоточие «……».
5. Латиницу оставляем только для: DGT, ABS, ESP, STOP, ISOFIX, ITV, SRI, «km/h» не оставлять (см. 2), аббревиатуры знаков и номера знаков (S-13, R-1, P-1, V-7 и т. п.), названия документов в скобках по необходимости. Остальное переводим.
6. Пояснение (explanation) переводить полностью и самостоятельно читаемо.
7. Не оставлять непереведённых испанских слов. Не вставлять пробелы между китайскими иероглифами и цифрами/латиницей без необходимости (допустимо без пробела).

## Глоссарий (использовать единообразно)
Транспорт и участники
- vehículo 车辆; turismo 轿车(客车); motocicleta 摩托车; ciclomotor 轻便摩托车; bicicleta 自行车; ciclista 骑行者(骑自行车的人); camión 货车; autobús 公共汽车/客车; furgoneta 厢式货车; remolque 挂车; semirremolque 半挂车; caravana 房车/旅居挂车; vehículo prioritario 优先通行车辆(警车、救护车、消防车等); conductor 驾驶人; peatón 行人; pasajero/ocupante 乘客/车内人员; usuario de la vía 道路使用者; agente de la autoridad / agente de tráfico 执法人员/交通警察; Guardia Civil 国民警卫队(Guardia Civil)
道路
- vía 道路; carretera 公路; carretera convencional 普通公路; autopista 高速公路; autovía 汽车专用路(快速路); vía urbana 城市道路; travesía 穿过居民区的公路; poblado 居民区/市区; vía interurbana 城际道路; calzada 车行道; carril 车道; arcén 路肩; mediana 中央分隔带; acera 人行道; paso de peatones 人行横道; intersección/cruce 交叉路口; glorieta 环岛; rotonda 环岛; curva 弯道; cambio de rasante 变坡路段(坡顶); túnel 隧道; paso a nivel 铁路道口; puente 桥; tramo 路段; obras 施工路段; carril bici 自行车道; carril de aceleración 加速车道; carril de deceleración 减速车道; zona peatonal 步行区; plaza de aparcamiento 停车位
信号与标志
- señal 标志(交通标志); señal de tráfico 交通标志; señal de peligro 警告标志; señal de prohibición 禁令标志; señal de obligación 指示标志(强制标志); señal de prioridad 优先标志; señal de indicación 指路标志; marca vial 路面标线; semáforo 交通信号灯; luz roja/ámbar/verde 红灯/黄灯/绿灯; ámbar intermitente 黄灯闪烁; ceda el paso 让行标志(“让行”); STOP 停车让行(STOP); prioridad 优先通行权; preferencia de paso 通行优先权; línea continua 实线; línea discontinua 虚线; línea longitudinal 纵向标线; marca de borde 边缘线; panel 标牌/标志牌; señal de balizamiento 轮廓标/警示标志; señalización 交通标志标线(信号设施); baliza/hito 路标柱; mandos de regulación (agente) 交警指挥手势; indicaciones de los agentes 执法人员的指示
行为与操作
- adelantar/adelantamiento 超车; rebasar 超越; ceder el paso 让行; detenerse/detención 停车(停下); parada 临时停车(上下客、装卸); estacionamiento/estacionar 停放(停车); aparcar 停车; circular 行驶; marcha atrás 倒车; cambio de sentido 掉头; cambiar de carril 变更车道; incorporación 汇入; salida 驶出; giro 转弯; girar a la derecha/izquierda 右转/左转; frenar/frenado 制动(刹车); acelerar 加速; reducir la velocidad 减速; mantener la velocidad 保持车速; maniobra 操作(驾驶动作); señalizar 示意(打转向灯/信号); indicar 示意; remolcar 牵引; arrastre 拖带
Скорость и расстояния
- velocidad 车速(速度); velocidad máxima 最高限速; velocidad mínima 最低限速; límite de velocidad 速度限制; distancia de seguridad 安全距离; distancia de reacción 反应距离; distancia de frenado 制动距离; distancia de detención 停车距离; tiempo de reacción 反应时间; visibilidad 能见度; alcance 视距/可视范围(依语境); distancia lateral 横向间距
灯光
- alumbrado 照明(灯光); luz de cruce 近光灯; luz de carretera 远光灯; luz de posición 示廓灯(位置灯); luz de freno 制动灯; luz de marcha atrás 倒车灯; luz antiniebla delantera/trasera 前/后雾灯; luces de emergencia / señal de emergencia 危险报警闪光灯(双闪); intermitente 转向灯; luz diurna 日间行车灯; deslumbramiento 眩目; niebla 雾; lluvia 雨; calzada mojada 路面湿滑; hielo 结冰; nieve 雪; cadenas 防滑链
车辆与安全
- cinturón de seguridad 安全带; casco 头盔; sistema de retención infantil (SRI) 儿童约束系统(儿童安全座椅); airbag 安全气囊; apoyacabezas 头枕; neumático 轮胎; presión de los neumáticos 胎压; dibujo del neumático 胎纹; frenos 制动系统(刹车); ABS 防抱死制动系统(ABS); ESP 电子稳定程序(ESP); dirección 转向系统(转向); amortiguadores 减震器; batería 蓄电池; aceite 机油; líquido de frenos 制动液; refrigerante 冷却液; escape 排气管; motor 发动机; embrague 离合器; cambio de marchas 变速器(换挡); velocímetro 车速表; tacógrafo 行车记录仪(速度记录仪); triángulo de emergencia 警告三角牌; chaleco reflectante 反光背心; extintor 灭火器; botiquín 急救箱; remolque (acción) 拖车(牵引); carga 载货(货物); sobrecarga 超载; MMA (masa máxima autorizada) 最大允许质量; tara 空车质量; mercancías peligrosas 危险货物; luz giratoria 旋转警示灯
Документы и处罚
- permiso de conducción / carné 驾驶证; permiso de circulación 行驶证(车辆登记证); ITV (inspección técnica) 车辆年检(ITV); seguro obligatorio 强制保险; tarjeta ITV 车辆技术检验卡; puntos del permiso 驾驶证分数(积分); pérdida de puntos 扣分; multa 罚款; sanción 处罚; infracción 违章; suspensión/retirada del permiso 暂扣/吊销驾驶证; matrícula 车牌; placa 号牌; seguro 保险; responsabilidad civil 民事责任
酒精与健康
- alcohol 酒精; alcoholemia 酒精含量(血液酒精浓度); tasa de alcohol 酒精浓度限值; aire espirado 呼出气体; sangre 血液; drogas 毒品(药物); medicamentos 药物; fatiga 疲劳; sueño 困倦; somnolencia 嗜睡; distracción 分心; teléfono móvil 手机; manos libres 免提; conductor novel 新手驾驶员; conductor profesional 职业驾驶员; reflejos 反应能力
事故与急救
- accidente 事故; atropello 撞人; colisión 碰撞; alcance (colisión por alcance) 追尾; vuelco 侧翻; herido 伤员; víctima 伤亡人员; primeros auxilios 急救; socorrer 救助; PAS (proteger, avisar, socorrer) 保护—报警—救援(PAS); avisar 报警(通知); número de emergencias 112 紧急电话112; reanimación 心肺复苏; hemorragia 出血; fractura 骨折; posición lateral de seguridad 侧卧复苏体位; casco (retirar) 摘除头盔
环境
- conducción eficiente 节能驾驶; consumo de combustible 燃油消耗; emisiones 排放; contaminación 污染; medio ambiente 环境
常用语
- está obligado a 有义务/必须; puede 可以; podrá 可以; no debe 不得; se permite 允许; queda prohibido 禁止; en ningún caso 在任何情况下都不; únicamente 仅; solamente 仅; sólo 只; en todo caso 无论如何; siempre que 只要; salvo 除非/除……外; cuando 当……时; antes de 在……之前; después de 在……之后; hasta 直到/最多到; desde 从……起; entre 在……之间; fuera de poblado 居民区外; dentro de poblado 居民区内
