"use client";

import type { Prompt } from "@/lib/prompts";
import { MOOD_META } from "@/lib/prompts";
import PromptArt from "./PromptArt";
import CopyButton from "./CopyButton";

type Props = {
  prompt: Prompt;
  onOpen: (p: Prompt) => void;
};

export default function PromptCard({ prompt, onOpen }: Props) {
  const mood = MOOD_META[prompt.mood];

  return (
    <button
      type="button"
      onClick={() => onOpen(prompt)}
      className="group relative block w-full overflow-hidden rounded-2xl border border-white/10 bg-zinc-900 text-left transition-all hover:border-white/25 hover:shadow-xl hover:shadow-black/40"
    >
      <div className="relative">
        <PromptArt palette={prompt.palette} seed={prompt.id} className="aspect-[4/5] w-full" />

        <span className="absolute left-3 top-3 rounded-full bg-black/50 px-2.5 py-1 text-xs text-white backdrop-blur">
          {mood.emoji} {mood.label}
        </span>

        {/* Prompt preview + quick copy revealed on hover */}
        <div className="absolute inset-x-0 bottom-0 translate-y-2 p-4 opacity-0 transition-all duration-200 group-hover:translate-y-0 group-hover:opacity-100">
          <p className="mb-3 line-clamp-3 text-sm leading-snug text-zinc-100">
            {prompt.prompt}
          </p>
          <CopyButton
            text={prompt.prompt}
            stopPropagation
            className="w-full px-3 py-2.5 text-sm"
          />
        </div>
      </div>

      <div className="flex items-center justify-between gap-2 p-3">
        <div className="min-w-0">
          <h3 className="truncate text-sm font-semibold text-white">{prompt.title}</h3>
          <p className="truncate text-xs text-zinc-500">@{prompt.author}</p>
        </div>
        <span className="shrink-0 rounded-md bg-white/[0.06] px-2 py-1 text-[11px] text-zinc-400">
          {prompt.model}
        </span>
      </div>
    </button>
  );
}
