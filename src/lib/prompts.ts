export type Model =
  | "Midjourney v6"
  | "DALL·E 3"
  | "Stable Diffusion XL"
  | "Flux.1"
  | "Niji v6";

export type Mood =
  | "Cyberpunk"
  | "Dreamy"
  | "Minimal"
  | "Vintage"
  | "Nature"
  | "Portrait"
  | "Fantasy"
  | "Dark"
  | "Anime";

export type Prompt = {
  id: string;
  title: string;
  prompt: string;
  negativePrompt?: string;
  parameters?: string;
  model: Model;
  mood: Mood;
  tags: string[];
  author: string;
  /** Two hex colors used to render the deterministic gradient artwork. */
  palette: [string, string, string];
};

/**
 * Each mood maps to a base palette so the generated artwork reads as a
 * coherent "atmosphere" even without a real rendered image.
 */
export const MOOD_META: Record<
  Mood,
  { label: string; emoji: string; palette: [string, string, string] }
> = {
  Cyberpunk: { label: "サイバーパンク", emoji: "🌆", palette: ["#0f0524", "#ff2e97", "#00e5ff"] },
  Dreamy: { label: "ドリーミー", emoji: "🌸", palette: ["#3a1d5e", "#ff9ec6", "#ffe1a8"] },
  Minimal: { label: "ミニマル", emoji: "◻️", palette: ["#1c1c1e", "#8e8e93", "#f2f2f7"] },
  Vintage: { label: "ヴィンテージ", emoji: "📻", palette: ["#3b2a1a", "#c08457", "#f0d9a8"] },
  Nature: { label: "ネイチャー", emoji: "🌿", palette: ["#06281f", "#2f8f5b", "#cfe8a3"] },
  Portrait: { label: "ポートレート", emoji: "👤", palette: ["#241516", "#b56576", "#eaac8b"] },
  Fantasy: { label: "ファンタジー", emoji: "🐉", palette: ["#0d1b3e", "#5a48d6", "#7be0d6"] },
  Dark: { label: "ダーク", emoji: "🌑", palette: ["#050507", "#2b2b3a", "#6b5b95"] },
  Anime: { label: "アニメ", emoji: "✨", palette: ["#0a1f44", "#3aa0ff", "#ffd1e8"] },
};

export const MODELS: Model[] = [
  "Midjourney v6",
  "DALL·E 3",
  "Stable Diffusion XL",
  "Flux.1",
  "Niji v6",
];

export const PROMPTS: Prompt[] = [
  {
    id: "neon-rain-alley",
    title: "ネオン雨の路地裏",
    prompt:
      "a lone figure under a translucent umbrella in a narrow neon-lit alley, rain-soaked asphalt reflecting pink and cyan signage, dense steam rising from food stalls, cinematic anamorphic lens, shallow depth of field, volumetric haze, hyper-detailed, 35mm",
    negativePrompt: "blurry, lowres, text, watermark, extra limbs, oversaturated",
    parameters: "--ar 2:3 --style raw --stylize 250",
    model: "Midjourney v6",
    mood: "Cyberpunk",
    tags: ["neon", "rain", "city", "night", "cinematic"],
    author: "kenji.exe",
    palette: ["#0f0524", "#ff2e97", "#00e5ff"],
  },
  {
    id: "pastel-dream-clouds",
    title: "綿菓子の空",
    prompt:
      "soft pastel dreamscape, endless cotton-candy clouds at golden hour, a small floating island with a single cherry blossom tree, gentle volumetric light, ethereal atmosphere, painterly, studio ghibli inspired color grading",
    parameters: "--ar 3:2 --stylize 400",
    model: "Niji v6",
    mood: "Dreamy",
    tags: ["pastel", "clouds", "sky", "soft", "ethereal"],
    author: "mochi_art",
    palette: ["#3a1d5e", "#ff9ec6", "#ffe1a8"],
  },
  {
    id: "minimal-ceramic-still",
    title: "余白の陶器",
    prompt:
      "minimalist still life, a single matte ceramic vase on a concrete pedestal, soft north-facing window light, generous negative space, muted neutral tones, calm and serene, editorial product photography, 50mm",
    negativePrompt: "clutter, busy background, harsh shadows, saturated colors",
    model: "Flux.1",
    mood: "Minimal",
    tags: ["minimal", "ceramic", "studio", "neutral", "still life"],
    author: "shiro.studio",
    palette: ["#1c1c1e", "#8e8e93", "#f2f2f7"],
  },
  {
    id: "retro-diner-1970",
    title: "70年代のダイナー",
    prompt:
      "1970s american roadside diner at dusk, warm tungsten glow through fogged windows, faded kodachrome film look, chrome and vinyl booths, grain and light leaks, nostalgic mood, analog photography",
    parameters: "--ar 3:2 --style raw",
    model: "Stable Diffusion XL",
    mood: "Vintage",
    tags: ["retro", "film", "diner", "warm", "nostalgia"],
    author: "filmgrain77",
    palette: ["#3b2a1a", "#c08457", "#f0d9a8"],
  },
  {
    id: "misty-forest-dawn",
    title: "霧の森の夜明け",
    prompt:
      "ancient mossy forest at dawn, thick low-lying mist between towering redwoods, shafts of soft sunlight, dew on ferns, ultra detailed foliage, tranquil, national geographic style, wide angle",
    negativePrompt: "people, buildings, oversaturated, hdr halo",
    model: "Flux.1",
    mood: "Nature",
    tags: ["forest", "mist", "dawn", "green", "landscape"],
    author: "wildlens",
    palette: ["#06281f", "#2f8f5b", "#cfe8a3"],
  },
  {
    id: "rim-light-portrait",
    title: "リムライトの肖像",
    prompt:
      "dramatic studio portrait of a woman, single rim light from behind, deep shadows, freckled skin texture, catchlight in the eyes, shot on medium format, 85mm f1.4, moody low-key lighting, fine art photography",
    negativePrompt: "plastic skin, over-smoothing, distorted hands, harsh flash",
    parameters: "--ar 4:5 --style raw --stylize 150",
    model: "Midjourney v6",
    mood: "Portrait",
    tags: ["portrait", "studio", "lowkey", "skin", "85mm"],
    author: "lumen.k",
    palette: ["#241516", "#b56576", "#eaac8b"],
  },
  {
    id: "crystal-dragon-peak",
    title: "結晶竜の頂",
    prompt:
      "a colossal crystalline dragon perched on a floating mountain peak, bioluminescent scales, aurora swirling overhead, epic fantasy concept art, dramatic scale, intricate detail, matte painting, trending on artstation",
    parameters: "--ar 16:9 --stylize 600",
    model: "Stable Diffusion XL",
    mood: "Fantasy",
    tags: ["dragon", "fantasy", "epic", "aurora", "concept art"],
    author: "arcanevox",
    palette: ["#0d1b3e", "#5a48d6", "#7be0d6"],
  },
  {
    id: "noir-stairwell",
    title: "ノワールの階段",
    prompt:
      "film noir stairwell, single hard light casting long venetian-blind shadows, silhouette of a detective, smoke drifting, high contrast black and white with deep blacks, 1940s cinema, grainy",
    negativePrompt: "color, flat lighting, modern objects",
    model: "DALL·E 3",
    mood: "Dark",
    tags: ["noir", "shadow", "monochrome", "moody", "cinematic"],
    author: "blackframe",
    palette: ["#050507", "#2b2b3a", "#6b5b95"],
  },
  {
    id: "anime-rooftop-sunset",
    title: "屋上の夕暮れ",
    prompt:
      "anime key visual, two students on a school rooftop at sunset, warm orange sky with scattered clouds, gentle wind in the hair, lens flare, detailed lineart, vibrant cel shading, makoto shinkai inspired",
    parameters: "--niji 6 --ar 16:9",
    model: "Niji v6",
    mood: "Anime",
    tags: ["anime", "rooftop", "sunset", "cel shading", "school"],
    author: "sora_draws",
    palette: ["#0a1f44", "#3aa0ff", "#ffd1e8"],
  },
  {
    id: "holographic-city-top",
    title: "ホログラム都市",
    prompt:
      "futuristic megacity from above at night, holographic billboards floating between skyscrapers, flying vehicles leaving light trails, dense cyberpunk metropolis, intricate detail, cinematic, octane render",
    parameters: "--ar 16:9 --stylize 350",
    model: "Flux.1",
    mood: "Cyberpunk",
    tags: ["city", "future", "hologram", "aerial", "neon"],
    author: "kenji.exe",
    palette: ["#0f0524", "#00e5ff", "#ff2e97"],
  },
  {
    id: "watercolor-jellyfish",
    title: "水彩のクラゲ",
    prompt:
      "delicate watercolor illustration of translucent jellyfish drifting through soft gradients, flowing tendrils, pastel bleed, paper texture, dreamy and weightless, negative space, gentle palette",
    model: "DALL·E 3",
    mood: "Dreamy",
    tags: ["watercolor", "jellyfish", "soft", "illustration", "pastel"],
    author: "mochi_art",
    palette: ["#3a1d5e", "#7be0d6", "#ff9ec6"],
  },
  {
    id: "brutalist-fog",
    title: "霧の中の建築",
    prompt:
      "brutalist concrete architecture emerging from dense morning fog, monolithic geometric forms, muted grey palette, soft diffused light, minimalist composition, architectural photography, large format",
    negativePrompt: "people, cars, color cast, lens distortion",
    model: "Flux.1",
    mood: "Minimal",
    tags: ["architecture", "brutalist", "fog", "grey", "geometric"],
    author: "shiro.studio",
    palette: ["#1c1c1e", "#6b5b95", "#f2f2f7"],
  },
];
