import SwiftUI

enum Mood: String, CaseIterable, Identifiable {
    case cyberpunk, dreamy, minimal, vintage, nature, portrait, fantasy, dark, anime

    var id: String { rawValue }

    var label: String {
        switch self {
        case .cyberpunk: return "サイバーパンク"
        case .dreamy: return "ドリーミー"
        case .minimal: return "ミニマル"
        case .vintage: return "ヴィンテージ"
        case .nature: return "ネイチャー"
        case .portrait: return "ポートレート"
        case .fantasy: return "ファンタジー"
        case .dark: return "ダーク"
        case .anime: return "アニメ"
        }
    }

    var emoji: String {
        switch self {
        case .cyberpunk: return "🌆"
        case .dreamy: return "🌸"
        case .minimal: return "◻️"
        case .vintage: return "📻"
        case .nature: return "🌿"
        case .portrait: return "👤"
        case .fantasy: return "🐉"
        case .dark: return "🌑"
        case .anime: return "✨"
        }
    }
}

struct Prompt: Identifiable {
    let id: String
    let title: String
    let prompt: String
    let negativePrompt: String?
    let parameters: String?
    let model: String
    let mood: Mood
    let tags: [String]
    let author: String
    /// Three hex colors used to render the deterministic artwork.
    let palette: [String]
    /// Community baseline copy count (local copies are added on top of this).
    let baseCopies: Int

    /// Combined text used by the "全部コピー" action.
    var fullText: String {
        var parts = [prompt]
        if let n = negativePrompt { parts.append("Negative: \(n)") }
        if let p = parameters { parts.append(p) }
        return parts.joined(separator: "\n")
    }

    /// Lowercased haystack for search.
    var searchText: String {
        ([title, prompt, author, model] + tags).joined(separator: " ").lowercased()
    }
}

enum SampleData {
    static let prompts: [Prompt] = [
        Prompt(
            id: "neon-rain-alley",
            title: "ネオン雨の路地裏",
            prompt: "a lone figure under a translucent umbrella in a narrow neon-lit alley, rain-soaked asphalt reflecting pink and cyan signage, dense steam rising from food stalls, cinematic anamorphic lens, shallow depth of field, volumetric haze, hyper-detailed, 35mm",
            negativePrompt: "blurry, lowres, text, watermark, extra limbs, oversaturated",
            parameters: "--ar 2:3 --style raw --stylize 250",
            model: "Midjourney v6",
            mood: .cyberpunk,
            tags: ["neon", "rain", "city", "night", "cinematic"],
            author: "kenji.exe",
            palette: ["#0f0524", "#ff2e97", "#00e5ff"],
            baseCopies: 4821
        ),
        Prompt(
            id: "pastel-dream-clouds",
            title: "綿菓子の空",
            prompt: "soft pastel dreamscape, endless cotton-candy clouds at golden hour, a small floating island with a single cherry blossom tree, gentle volumetric light, ethereal atmosphere, painterly, studio ghibli inspired color grading",
            negativePrompt: nil,
            parameters: "--ar 3:2 --stylize 400",
            model: "Niji v6",
            mood: .dreamy,
            tags: ["pastel", "clouds", "sky", "soft", "ethereal"],
            author: "mochi_art",
            palette: ["#3a1d5e", "#ff9ec6", "#ffe1a8"],
            baseCopies: 1290
        ),
        Prompt(
            id: "minimal-ceramic-still",
            title: "余白の陶器",
            prompt: "minimalist still life, a single matte ceramic vase on a concrete pedestal, soft north-facing window light, generous negative space, muted neutral tones, calm and serene, editorial product photography, 50mm",
            negativePrompt: "clutter, busy background, harsh shadows, saturated colors",
            parameters: nil,
            model: "Flux.1",
            mood: .minimal,
            tags: ["minimal", "ceramic", "studio", "neutral", "still life"],
            author: "shiro.studio",
            palette: ["#1c1c1e", "#8e8e93", "#f2f2f7"],
            baseCopies: 642
        ),
        Prompt(
            id: "retro-diner-1970",
            title: "70年代のダイナー",
            prompt: "1970s american roadside diner at dusk, warm tungsten glow through fogged windows, faded kodachrome film look, chrome and vinyl booths, grain and light leaks, nostalgic mood, analog photography",
            negativePrompt: nil,
            parameters: "--ar 3:2 --style raw",
            model: "Stable Diffusion XL",
            mood: .vintage,
            tags: ["retro", "film", "diner", "warm", "nostalgia"],
            author: "filmgrain77",
            palette: ["#3b2a1a", "#c08457", "#f0d9a8"],
            baseCopies: 933
        ),
        Prompt(
            id: "misty-forest-dawn",
            title: "霧の森の夜明け",
            prompt: "ancient mossy forest at dawn, thick low-lying mist between towering redwoods, shafts of soft sunlight, dew on ferns, ultra detailed foliage, tranquil, national geographic style, wide angle",
            negativePrompt: "people, buildings, oversaturated, hdr halo",
            parameters: nil,
            model: "Flux.1",
            mood: .nature,
            tags: ["forest", "mist", "dawn", "green", "landscape"],
            author: "wildlens",
            palette: ["#06281f", "#2f8f5b", "#cfe8a3"],
            baseCopies: 2104
        ),
        Prompt(
            id: "rim-light-portrait",
            title: "リムライトの肖像",
            prompt: "dramatic studio portrait of a woman, single rim light from behind, deep shadows, freckled skin texture, catchlight in the eyes, shot on medium format, 85mm f1.4, moody low-key lighting, fine art photography",
            negativePrompt: "plastic skin, over-smoothing, distorted hands, harsh flash",
            parameters: "--ar 4:5 --style raw --stylize 150",
            model: "Midjourney v6",
            mood: .portrait,
            tags: ["portrait", "studio", "lowkey", "skin", "85mm"],
            author: "lumen.k",
            palette: ["#241516", "#b56576", "#eaac8b"],
            baseCopies: 3567
        ),
        Prompt(
            id: "crystal-dragon-peak",
            title: "結晶竜の頂",
            prompt: "a colossal crystalline dragon perched on a floating mountain peak, bioluminescent scales, aurora swirling overhead, epic fantasy concept art, dramatic scale, intricate detail, matte painting, trending on artstation",
            negativePrompt: nil,
            parameters: "--ar 16:9 --stylize 600",
            model: "Stable Diffusion XL",
            mood: .fantasy,
            tags: ["dragon", "fantasy", "epic", "aurora", "concept art"],
            author: "arcanevox",
            palette: ["#0d1b3e", "#5a48d6", "#7be0d6"],
            baseCopies: 5832
        ),
        Prompt(
            id: "noir-stairwell",
            title: "ノワールの階段",
            prompt: "film noir stairwell, single hard light casting long venetian-blind shadows, silhouette of a detective, smoke drifting, high contrast black and white with deep blacks, 1940s cinema, grainy",
            negativePrompt: "color, flat lighting, modern objects",
            parameters: nil,
            model: "DALL·E 3",
            mood: .dark,
            tags: ["noir", "shadow", "monochrome", "moody", "cinematic"],
            author: "blackframe",
            palette: ["#050507", "#2b2b3a", "#6b5b95"],
            baseCopies: 781
        ),
        Prompt(
            id: "anime-rooftop-sunset",
            title: "屋上の夕暮れ",
            prompt: "anime key visual, two students on a school rooftop at sunset, warm orange sky with scattered clouds, gentle wind in the hair, lens flare, detailed lineart, vibrant cel shading, makoto shinkai inspired",
            negativePrompt: nil,
            parameters: "--niji 6 --ar 16:9",
            model: "Niji v6",
            mood: .anime,
            tags: ["anime", "rooftop", "sunset", "cel shading", "school"],
            author: "sora_draws",
            palette: ["#0a1f44", "#3aa0ff", "#ffd1e8"],
            baseCopies: 6240
        ),
        Prompt(
            id: "holographic-city-top",
            title: "ホログラム都市",
            prompt: "futuristic megacity from above at night, holographic billboards floating between skyscrapers, flying vehicles leaving light trails, dense cyberpunk metropolis, intricate detail, cinematic, octane render",
            negativePrompt: nil,
            parameters: "--ar 16:9 --stylize 350",
            model: "Flux.1",
            mood: .cyberpunk,
            tags: ["city", "future", "hologram", "aerial", "neon"],
            author: "kenji.exe",
            palette: ["#0f0524", "#00e5ff", "#ff2e97"],
            baseCopies: 2988
        ),
        Prompt(
            id: "watercolor-jellyfish",
            title: "水彩のクラゲ",
            prompt: "delicate watercolor illustration of translucent jellyfish drifting through soft gradients, flowing tendrils, pastel bleed, paper texture, dreamy and weightless, negative space, gentle palette",
            negativePrompt: nil,
            parameters: nil,
            model: "DALL·E 3",
            mood: .dreamy,
            tags: ["watercolor", "jellyfish", "soft", "illustration", "pastel"],
            author: "mochi_art",
            palette: ["#3a1d5e", "#7be0d6", "#ff9ec6"],
            baseCopies: 1457
        ),
        Prompt(
            id: "brutalist-fog",
            title: "霧の中の建築",
            prompt: "brutalist concrete architecture emerging from dense morning fog, monolithic geometric forms, muted grey palette, soft diffused light, minimalist composition, architectural photography, large format",
            negativePrompt: "people, cars, color cast, lens distortion",
            parameters: nil,
            model: "Flux.1",
            mood: .minimal,
            tags: ["architecture", "brutalist", "fog", "grey", "geometric"],
            author: "shiro.studio",
            palette: ["#1c1c1e", "#6b5b95", "#f2f2f7"],
            baseCopies: 510
        ),
    ]
}
