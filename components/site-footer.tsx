/** Footer with the copyright and discovery-tool note. */
export function SiteFooter() {
  return (
    <footer className="mt-auto border-t border-border">
      <div className="mx-auto flex w-full max-w-3xl flex-col gap-2 px-4 py-6 text-sm text-muted">
        <p>
          A text-only discovery tool. Every quote is short and attributed to its
          movie and character.
        </p>
        <p>Phase 1 uses sample quotes so you can try search and the daily quiz right away.</p>
      </div>
    </footer>
  );
}
