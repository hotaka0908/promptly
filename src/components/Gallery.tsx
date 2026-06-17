"use client";

import { useMemo, useState } from "react";
import { PROMPTS, MOOD_META, type Prompt, type Mood } from "@/lib/prompts";
import PromptCard from "./PromptCard";
import PromptModal from "./PromptModal";

const MOODS = Object.keys(MOOD_META) as Mood[];

export default function Gallery() {
  const [query, setQuery] = useState("");
  const [activeMood, setActiveMood] = useState<Mood | "all">("all");
  const [selected, setSelected] = useState<Prompt | null>(null);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    return PROMPTS.filter((p) => {
      if (activeMood !== "all" && p.mood !== activeMood) return false;
      if (!q) return true;
      return (
        p.title.toLowerCase().includes(q) ||
        p.prompt.toLowerCase().includes(q) ||
        p.author.toLowerCase().includes(q) ||
        p.model.toLowerCase().includes(q) ||
        p.tags.some((t) => t.toLowerCase().includes(q))
      );
    });
  }, [query, activeMood]);

  return (
    <>
      {/* Search */}
      <div className="relative mb-4">
        <svg
          className="pointer-events-none absolute left-4 top-1/2 -translate-y-1/2 text-zinc-500"
          width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round"
        >
          <circle cx="11" cy="11" r="8" />
          <path d="m21 21-4.3-4.3" />
        </svg>
        <input
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="雰囲気・キーワード・タグで検索（例: ネオン, forest, portrait）"
          className="w-full rounded-xl border border-white/10 bg-white/[0.04] py-3 pl-11 pr-4 text-sm text-white placeholder:text-zinc-500 outline-none transition focus:border-white/30 focus:bg-white/[0.07]"
        />
      </div>

      {/* Mood filter chips */}
      <div className="mb-7 flex flex-wrap gap-2">
        <Chip active={activeMood === "all"} onClick={() => setActiveMood("all")}>
          すべて
        </Chip>
        {MOODS.map((m) => (
          <Chip key={m} active={activeMood === m} onClick={() => setActiveMood(m)}>
            {MOOD_META[m].emoji} {MOOD_META[m].label}
          </Chip>
        ))}
      </div>

      {filtered.length === 0 ? (
        <p className="py-20 text-center text-zinc-500">
          該当するプロンプトが見つかりませんでした。
        </p>
      ) : (
        <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">
          {filtered.map((p) => (
            <PromptCard key={p.id} prompt={p} onOpen={setSelected} />
          ))}
        </div>
      )}

      <PromptModal prompt={selected} onClose={() => setSelected(null)} />
    </>
  );
}

function Chip({
  active,
  onClick,
  children,
}: {
  active: boolean;
  onClick: () => void;
  children: React.ReactNode;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={`rounded-full px-3.5 py-1.5 text-sm font-medium transition ${
        active
          ? "bg-white text-zinc-900"
          : "border border-white/10 bg-white/[0.04] text-zinc-300 hover:border-white/25 hover:text-white"
      }`}
    >
      {children}
    </button>
  );
}
