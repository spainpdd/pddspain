'use client';

import { useState } from 'react';
import { Check, Copy, Send } from 'lucide-react';
import { useT } from './UiProvider';

/** «Пригласи друга»: личная ссылка, кнопки «Скопировать» и «Отправить в Telegram», счётчики */
export default function ReferralCard(props: { link: string; days: number; invited: number; bought: number; daysEarned: number }) {
  const t = useT();
  const [copied, setCopied] = useState(false);
  const copy = async () => {
    try {
      await navigator.clipboard.writeText(props.link);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      window.prompt(t('Скопируйте ссылку'), props.link);
    }
  };
  const share = `https://t.me/share/url?url=${encodeURIComponent(props.link)}&text=${encodeURIComponent(t('Готовлюсь к теоретическому экзамену DGT в этом приложении — рекомендую'))}`;

  return (
    <div className="card space-y-3 p-4 text-sm" data-testid="referral-card">
      <p className="text-slate-700">{t('Пригласите друга: когда он купит любую подписку, вам добавится +{days} дней доступа.', { days: props.days })}</p>
      <div className="break-all rounded-xl bg-ink px-3 py-2 text-xs text-slate-500" data-testid="referral-link">{props.link}</div>
      <div className="grid grid-cols-2 gap-2">
        <button type="button" className="btn btn-ghost btn-sm" onClick={copy}>
          {copied ? <Check size={16} /> : <Copy size={16} />} {copied ? t('Скопировано') : t('Скопировать')}
        </button>
        <a href={share} target="_blank" rel="noreferrer" className="btn btn-primary btn-sm">
          <Send size={16} /> {t('Отправить в Telegram')}
        </a>
      </div>
      <div className="grid grid-cols-3 gap-2 border-t border-slate-200 pt-3 text-center">
        <div><div className="text-lg font-bold">{props.invited}</div><div className="text-xs text-slate-400">{t('пришло по ссылке')}</div></div>
        <div><div className="text-lg font-bold">{props.bought}</div><div className="text-xs text-slate-400">{t('купили доступ')}</div></div>
        <div><div className="text-lg font-bold text-green-600">+{props.daysEarned}</div><div className="text-xs text-slate-400">{t('дней получено')}</div></div>
      </div>
    </div>
  );
}
