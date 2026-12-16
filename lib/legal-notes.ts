/**
 * Тексты, которые DGT требует при использовании её материалов:
 * — указывать источник (Organismo Autónomo Jefatura Central de Tráfico);
 * — не изменять содержание;
 * — если материалы продаются, сообщать покупателю ДО и В ХОДЕ оплаты, что информацию можно получить бесплатно на сайте DGT.
 */
export const DGT_SOURCE_NAME = 'Organismo Autónomo Jefatura Central de Tráfico (DGT)';
export const DGT_SITE = 'https://sede.dgt.gob.es';

export const DGT_BUYER_NOTICE_RU =
  'Часть вопросов взята из официальных материалов DGT (Organismo Autónomo Jefatura Central de Tráfico) и приведена без изменений; ' +
  'эту информацию можно бесплатно получить на сайте sede.dgt.gob.es. Вы платите за тренажёр: порядок прохождения, ошибки, переводы, напоминания и поддержку. ' +
  'Переводы на русский, армянский и китайский — неофициальные.';
export const DGT_BUYER_NOTICE_ES =
  'Parte de las preguntas procede de materiales oficiales de la DGT y puede obtenerse gratuitamente en sede.dgt.gob.es.';
export const DGT_BUYER_NOTICE = `${DGT_BUYER_NOTICE_RU} / ${DGT_BUYER_NOTICE_ES}`;
