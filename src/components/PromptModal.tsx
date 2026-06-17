"use client";

import { useEffect } from "react";
import type { Prompt } from "@/lib/prompts";
import { MOOD_META } from "@/lib/prompts";
import PromptArt from "./PromptArt";
import CopyButton from "./CopyButton";

type Props = {
  prompt: Prompt | null;
  onClose: () => void;
};

export default function PromptModal({ prompt, onClose }: Props) {
  useEffect(() => {
    if (!prompt) return;
    function onKey(e: KeyboardEvent) {
      if (e.key === "Escape") onClose();
    }
    document.addEventListener("keydown", onKey);
    document.body.style.overflow = "hidden";
    return () => {
      document.removeEventListener("keydown", onKey);
      document.body.style.overflow = "";
    };
  }, [prompt, onClose]);

  if (!prompt) return null;
  const mood = MOOD_META[prompt.mood];

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/70 backdrop-blur-sm sm:items-center"
      onClick={onClose}
    >
      <div
        className="relative max-h-[92vh] w-full max-w-3xl overflow-y-auto rounded-t-3xl border border-white/10 bg-zinc-950 shadow-2xl sm:rounded-3xl"
        onClick={(e) => e.stopPropagation()}
      >
        <button
          type="button"
          onClick={onClose}
          aria-label="閉じる"
          className="absolute right-4 top-4 z-10 grid h-9 w-9 place-items-center rounded-full bg-black/40 text-white backdrop-blur transition hover:bg-black/70"
        >
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round">
            <path d="M18 6 6 18M6 6l12 12" />
          </svg>
        </button>

        <PromptArt palette={prompt.palette} seed={prompt.id} className="h-56 w-full sm:h-72" />

        <div className="space-y-5 p-6 sm:p-8">
          <div>
            <div className="mb-2 flex flex-wrap items-center gap-2 text-xs">
              <span className="rounded-full bg-white/10 px-2.5 py-1 text-zinc-200">
                {mood.emoji} {mood.label}
              </span>
              <span className="rounded-full bg-white/10 px-2.5 py-1 text-zinc-200">
                {prompt.model}
              </span>
            </div>
            <h2 className="text-2xl font-bold text-white">{prompt.title}</h2>
            <p className="mt-1 text-sm text-zinc-400">by @{prompt.author}</p>
          </div>

          <Field label="プロンプト" value={prompt.prompt} />
          {prompt.negativePrompt && (
            <Field label="ネガティブプロンプト" value={prompt.negativePrompt} />
          )}
          {prompt.parameters && (
            <Field label="パラメータ" value={prompt.parameters} mono />
          )}

          <div className="flex flex-wrap gap-2 pt-1">
            {prompt.tags.map((t) => (
              <span key={t} className="rounded-md bg-white/[0.06] px-2 py-1 text-xs text-zinc-400">
                #{t}
              </span>
            ))}
          </div>

          <div className="flex gap-3 pt-2">
            <CopyButton text={prompt.prompt} className="flex-1 px-4 py-3 text-sm" />
            <CopyButton
              text={[prompt.prompt, prompt.negativePrompt && `Negative: ${prompt.negativePrompt}`, prompt.parameters]
                .filter(Boolean)
                .join("\n")}
              label="全部コピー"
              className="px-4 py-3 text-sm !bg-white/10 !text-white hover:!bg-white/20"
            />
          </div>
        </div>
      </div>
    </div>
  );
}

function Field({ label, value, mono }: { label: string; value: string; mono?: boolean }) {
  return (
    <div className="group relative rounded-xl border border-white/10 bg-white/[0.03] p-4">
      <div className="mb-1.5 flex items-center justify-between">
        <span className="text-xs font-medium uppercase tracking-wide text-zinc-500">{label}</span>
        <CopyButton text={value} label="コピー" className="px-2 py-1 text-xs opacity-0 transition group-hover:opacity-100 !bg-white/10 !text-white hover:!bg-white/20" />
      </div>
      <p className={`whitespace-pre-wrap text-sm leading-relaxed text-zinc-200 ${mono ? "font-mono" : ""}`}>
        {value}
      </p>
    </div>
  );
}
