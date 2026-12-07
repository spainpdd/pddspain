-- 021b: обновление китайского перевода для вопросов, у которых меняется ключ в question-fixes-2-optional-keys.sql.
-- Применять ТОЛЬКО если вы применили question-fixes-2-optional-keys.sql и ПОСЛЕ 021 (части 1–4). Обновляет уже вставленные строки zh.
begin;
update public.question_translations set text = $q$在此交叉路口，可以超车吗？$q$, option_a = $q$不可以，禁止超车。$q$, option_b = $q$可以，如果交通状况允许。$q$, option_c = $q$可以，但只能超越两轮车辆。$q$, explanation = $q$在交叉路口及其附近禁止超车（《道路交通总则》（RGC）第87.1条c项）。例外情形（环岛、第82.2条规定的右侧超车、具有优先通行权且有明确标志的道路、两轮车辆）在此路口均不适用。$q$, updated_at = now()
 where lang = 'zh' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '773');
update public.question_translations set text = $q$超越畜力车时，横向间距……$q$, option_a = $q$在居民区外超车时，不得少于1.5米。$q$, option_b = $q$在任何情况下都必须至少为1.5米。$q$, option_c = $q$必须始终与道路的宽度和特点相适应。$q$, explanation = $q$超越畜力车时，在任何情况下都必须保持至少1.5米的横向间距，无论是在居民区内还是居民区外（《道路交通总则》（RGC）第85.4条）。$q$, updated_at = now()
 where lang = 'zh' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '814');
update public.question_translations set text = $q$您取得A2类驾驶证已有一年，现在又取得了B类驾驶证，允许的最高酒精浓度是多少？$q$, option_a = $q$血液中0.3克/升，为期两年。$q$, option_b = $q$不超过血液中0.5克/升。$q$, option_c = $q$血液中0.3克/升，为期一年。$q$, explanation = $q$根据《道路交通总则》（RGC）第20条，取得驾驶证后的两年内，最高酒精浓度为0.3克/升；对于需要B类驾驶证的车辆，A2类驾驶证的持证年限不予计算，因此两年期限从取得B类驾驶证时开始计算。$q$, updated_at = now()
 where lang = 'zh' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '791');
update public.question_translations set text = $q$在人行横道上及其附近，是否允许超车？$q$, option_a = $q$不允许，在任何情况下都不允许。$q$, option_b = $q$允许；但须低速行驶，以便在有撞人危险时能够停车。$q$, option_c = $q$允许，只要没有行人正在过马路。$q$, explanation = $q$不允许。《道路交通总则》（RGC）第87.1条b项（以及《道路安全法》（LSV）第37条）禁止在设有标志的人行横道上及其附近超车，没有任何例外；降低车速并不能解除这一禁令。$q$, updated_at = now()
 where lang = 'zh' and question_id = (select id from public.questions where source = 'dgt-simulador' and source_ref = '67b3f1235429');
update public.question_translations set text = $q$任何车辆都可以在此车行道上行驶吗？$q$, option_a = $q$是。$q$, option_b = $q$否，因为这是汽车专用道路。$q$, option_c = $q$是，但不带边车的两轮摩托车除外。$q$, explanation = $q$该标志（R-404，汽车专用车行道）规定此车行道仅供汽车行驶，因此并非任何车辆都可以在其上行驶。$q$, updated_at = now()
 where lang = 'zh' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '765');
update public.question_translations set text = $q$驾驶摩托车时，是否必须穿着反光背心？$q$, option_a = $q$是，以便在城际道路上发生故障时使用。$q$, option_b = $q$不是必须的，但建议穿着。$q$, option_c = $q$是，因为下雨时必须穿着。$q$, explanation = $q$自2026年10月1日起（第518/2026号皇家法令），《道路交通总则》（RGC）第118.4条要求摩托车驾驶人在下车并进入城际道路的车行道或路肩时（例如发生故障时），使用高可视性反光背心，该背心属于强制配备的装备。职业驾驶人在所有类型的道路上都必须穿着。$q$, updated_at = now()
 where lang = 'zh' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '1539');
update public.question_translations set text = $q$图中的自行式房车最大允许质量（MMA）为3700千克，它在这条道路上的最高限速是多少？$q$, option_a = $q$80公里/小时$q$, option_b = $q$90公里/小时。$q$, option_c = $q$100公里/小时。$q$, explanation = $q$最大允许质量（MMA）为3700千克（超过3500千克）的自行式房车不等同于轿车：在高速公路或汽车专用路（如图中的道路）上，其限速为90公里/小时（《道路交通总则》（RGC）第48.1条a项）；只有在普通公路上才降为80公里/小时。$q$, updated_at = now()
 where lang = 'zh' and question_id = (select id from public.questions where source = 'lordokami' and source_ref = '2531');
commit;
