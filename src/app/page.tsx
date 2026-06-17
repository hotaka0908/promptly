import Gallery from "@/components/Gallery";
import { PROMPTS } from "@/lib/prompts";

export default function Home() {
  return (
    <main className="mx-auto w-full max-w-7xl px-4 py-6 sm:px-6 sm:py-10">
      <header className="mb-8 flex flex-col gap-4 sm:mb-12">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <span className="grid h-9 w-9 place-items-center rounded-xl bg-gradient-to-br from-fuchsia-500 to-cyan-400 text-lg">
              ✦
            </span>
            <span className="text-lg font-bold tracking-tight text-white">Promptly</span>
          </div>
          <span className="text-xs text-zinc-500">{PROMPTS.length} prompts</span>
        </div>

        <div className="max-w-2xl">
          <h1 className="text-3xl font-extrabold leading-tight tracking-tight text-white sm:text-4xl">
            好きな<span className="bg-gradient-to-r from-fuchsia-400 to-cyan-300 bg-clip-text text-transparent">雰囲気</span>を見つけて、
            <br className="hidden sm:block" />
            そのままコピー。
          </h1>
          <p className="mt-3 text-sm text-zinc-400 sm:text-base">
            画像生成プロンプトのギャラリー。気になる作品のプロンプトをワンクリックでコピーして、すぐ自分の生成に使えます。
          </p>
        </div>
      </header>

      <Gallery />

      <footer className="mt-16 border-t border-white/10 pt-6 text-center text-xs text-zinc-600">
        Promptly — サンプルデータによるデモ。画像はプロンプトの雰囲気を表す自動生成ビジュアルです。
      </footer>
    </main>
  );
}
