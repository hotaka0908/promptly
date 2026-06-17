type Props = {
  palette: [string, string, string];
  seed: string;
  className?: string;
};

/** Deterministic hash so the same prompt always renders the same artwork. */
function hash(seed: string): number {
  let h = 2166136261;
  for (let i = 0; i < seed.length; i++) {
    h ^= seed.charCodeAt(i);
    h = Math.imul(h, 16777619);
  }
  return Math.abs(h);
}

/**
 * A self-contained "atmosphere" thumbnail rendered from the prompt's palette.
 * No network image dependency, so the gallery always renders.
 */
export default function PromptArt({ palette, seed, className }: Props) {
  const [base, mid, accent] = palette;
  const h = hash(seed);
  const a1 = h % 360;
  const a2 = (h >> 3) % 360;
  const x1 = 20 + (h % 60);
  const y1 = 15 + ((h >> 2) % 50);
  const x2 = 30 + ((h >> 4) % 60);
  const y2 = 40 + ((h >> 6) % 55);
  const blobR = 35 + (h % 25);

  return (
    <div
      className={className}
      style={{ background: base, position: "relative", overflow: "hidden" }}
      aria-hidden
    >
      <div
        style={{
          position: "absolute",
          inset: "-20%",
          background: `radial-gradient(${blobR}% ${blobR}% at ${x1}% ${y1}%, ${accent}cc, transparent 70%), radial-gradient(${blobR + 10}% ${blobR + 10}% at ${x2}% ${y2}%, ${mid}dd, transparent 65%), linear-gradient(${a1}deg, ${base}, ${mid}55)`,
          filter: "saturate(1.15)",
        }}
      />
      {/* sweeping light band */}
      <div
        style={{
          position: "absolute",
          inset: 0,
          background: `linear-gradient(${a2}deg, transparent 30%, ${accent}33 50%, transparent 70%)`,
          mixBlendMode: "screen",
        }}
      />
      {/* subtle grain via repeating gradient */}
      <div
        style={{
          position: "absolute",
          inset: 0,
          opacity: 0.06,
          backgroundImage:
            "repeating-linear-gradient(0deg, #fff 0 1px, transparent 1px 2px)",
        }}
      />
      {/* bottom vignette for legibility */}
      <div
        style={{
          position: "absolute",
          inset: 0,
          background: "linear-gradient(to top, rgba(0,0,0,0.55), transparent 55%)",
        }}
      />
    </div>
  );
}
