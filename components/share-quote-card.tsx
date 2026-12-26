"use client";

import { useRef, useState } from "react";
import type { Quote } from "@/lib/types";

type ShareQuoteCardProps = {
  quote: Quote;
};

/** Styled text card with copy and image download. */
export function ShareQuoteCard({ quote }: ShareQuoteCardProps) {
  const cardRef = useRef<HTMLDivElement>(null);
  const [message, setMessage] = useState<string | null>(null);

  const shareText = `“${quote.quoteText}”\n— ${quote.character}, ${quote.movieTitle}`;

  async function copyText() {
    await navigator.clipboard.writeText(shareText);
    setMessage("Copied the quote card text.");
  }

  function downloadImage() {
    const canvas = document.createElement("canvas");
    canvas.width = 1200;
    canvas.height = 630;
    const context = canvas.getContext("2d");
    if (!context) return;

    context.fillStyle = "#0b0f14";
    context.fillRect(0, 0, canvas.width, canvas.height);
    context.fillStyle = "#151b23";
    context.fillRect(48, 48, 1104, 534);
    context.fillStyle = "#f4f7fb";
    context.font = "42px Georgia, serif";

    const words = `“${quote.quoteText}”`.split(" ");
    const lines: string[] = [];
    let current = "";
    for (const word of words) {
      const next = current ? `${current} ${word}` : word;
      if (context.measureText(next).width > 980) {
        lines.push(current);
        current = word;
      } else {
        current = next;
      }
    }
    if (current) lines.push(current);

    lines.slice(0, 6).forEach((line, index) => {
      context.fillText(line, 96, 180 + index * 58);
    });

    context.fillStyle = "#b7c2ce";
    context.font = "28px Georgia, serif";
    context.fillText(`${quote.character} · ${quote.movieTitle}`, 96, 520);

    const link = document.createElement("a");
    link.download = "movie-quote-card.png";
    link.href = canvas.toDataURL("image/png");
    link.click();
    setMessage("Downloaded a quote card image.");
  }

  return (
    <div className="flex flex-col gap-5">
      <div ref={cardRef} className="surface p-6 sm:p-8">
        <p className="text-sm font-medium uppercase tracking-[0.18em] text-muted">
          Quote card
        </p>
        <blockquote className="mt-4 text-3xl leading-10 tracking-tight">
          “{quote.quoteText}”
        </blockquote>
        <p className="mt-6 text-muted">
          {quote.character} · {quote.movieTitle}
        </p>
      </div>
      <div className="flex flex-col gap-3 sm:flex-row">
        <button
          type="button"
          onClick={copyText}
          className="min-h-12 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
        >
          Copy text
        </button>
        <button
          type="button"
          onClick={downloadImage}
          className="min-h-12 rounded-2xl border border-border px-5 font-medium"
        >
          Download image
        </button>
      </div>
      {message ? <p className="text-sm text-muted">{message}</p> : null}
    </div>
  );
}
