/**
 * Заготовка: китайская (简体中文) версия публичных страниц — лендинг, вход, cookie-баннер.
 * НЕ подключена к сайту: lib/site-i18n.ts не импортирует этот файл. При включении китайского
 * (отдельный шаг) эти три объекта переносятся в LANDING / LOGIN / COOKIE под ключом `zh`,
 * а SiteLang расширяется до 'ru' | 'hy' | 'zh' (+ переключатель языка, normalizeLang, Accept-Language zh*, шрифт CJK).
 * Тексты — ИИ-перевод, требуют вычитки носителем (как и вся китайская версия).
 */
import type { CookieText, LandingText, LoginText } from '../lib/site-i18n';

export const LANDING_ZH: LandingText = {
  brand: '🚦 DGT 驾考',
  login: '登录',
  heroTop: '轻松备考西班牙DGT理论考试',
  heroAccent: '争取一次通过',
  heroSub: '专为中文用户设计的练习工具：按真实考试的形式做题，看不懂的内容一键翻译成中文。',
  ctaStart: '免费开始',
  ctaPricing: '价格',
  freeNote: '无需付款，无需绑定银行卡 · 第一天可免费做3套试题',
  features: [
    { title: '90套试题，每套30题', text: '按顺序学习：错误不超过2题，即可解锁下一套。每答完一题，立即显示交通规则解析。' },
    { title: '错题本', text: '每道答错的题都会被记住。进入“错题”，每次练习5道还没掌握的题。' },
    { title: '一键翻译', text: '用西班牙语或英语学习试题，随时可以切换成中文翻译。' },
    { title: '“通过为止”保障', text: '“100天”套餐：如果第一次没有通过，访问期限会延长，直到您通过考试。' },
  ],
  priceBadge: '三种套餐',
  priceDays: '选择期限。一次性付款，不会自动续费',
  planTitles: ['7天', '2个月', '100天'],
  perDay: '每天',
  withGuarantee: '含保障',
  priceList: [
    '全部试题和错题本',
    '西班牙语 / 英语 + 中文翻译',
    'Telegram 机器人：每日一题和您的学习成绩',
    '“100天”套餐含“通过为止”保障',
    '可作为手机应用使用',
  ],
  priceCta: '开通访问',
  disclaimer: '独立的学习服务，与西班牙交通总局（Dirección General de Tráfico，DGT）无关，不是官方资源。',
  legal: '条款与资料来源',
  offer: '服务协议（公开要约）',
  privacy: '隐私政策',
};

export const LOGIN_ZH: LoginText = {
  title: '登录',
  lead: '请使用 Telegram 登录：这样我们可以保存您的学习进度，并向您发送“每日一题”。',
  fallback: '无法使用？通过浏览器登录',
  noBot: '未设置 NEXT_PUBLIC_TELEGRAM_BOT_USERNAME，Telegram 按钮不可用。',
  home: '返回首页',
  errGeneric: '登录出错。',
  errBlocked: '账号已被封禁。如果这是误判，请联系客服。',
  errBad: '无法验证 Telegram 登录，请再试一次。',
  errExpired: '登录已过期，请再试一次。',
  errNoToken: '服务器尚未配置 Telegram 登录（缺少机器人令牌）。',
  agree: { pre: '通过 Telegram 登录，即表示您同意', privacy: '隐私政策', and: '并授予', consent: '个人数据处理同意。' },
  tg: {
    signIn: '通过 Telegram 登录',
    waiting: '正在等待 Telegram 中确认……',
    notOpened: '应用没有自动打开？',
    clickHere: '点击这里',
    timeout: '没有等到确认，请再试一次。',
    failed: '无法开始登录，请再试一次。',
    retry: '重试',
  },
};

export const COOKIE_ZH: CookieText = {
  text: '我们只使用技术性 Cookie（账号登录、语言）以及浏览器存储来保存答题进度。在付款页面，支付服务商可能会使用其自己的 Cookie。',
  more: '隐私政策',
  ok: '知道了',
};
