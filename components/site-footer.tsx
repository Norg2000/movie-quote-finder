/** Footer with a short copyright-safe note. */
export function SiteFooter() {
  return (
    <footer className="mt-auto border-t border-border/80">
      <div className="mx-auto flex w-full max-w-3xl flex-col gap-2 px-4 py-6 text-sm leading-6 text-muted sm:px-6">
        <p>
          A text-only discovery tool. Every quote is short and attributed to its
          movie and character.
        </p>
        <p>
          No video, audio, or full scenes. Sample quotes are included so search
          and the daily quiz work right away.
        </p>
      </div>
    </footer>
  );
}
