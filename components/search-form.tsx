type SearchFormProps = {
  defaultValue?: string;
  autoFocus?: boolean;
};

/**
 * Search box that submits with a normal GET request.
 * The results page reads the `q` value from the URL.
 */
export function SearchForm({ defaultValue = "", autoFocus = false }: SearchFormProps) {
  return (
    <form action="/search" method="get" className="flex w-full flex-col gap-3 sm:flex-row">
      <label htmlFor="quote-search" className="sr-only">
        Search movie quotes
      </label>
      <input
        id="quote-search"
        name="q"
        type="search"
        defaultValue={defaultValue}
        autoFocus={autoFocus}
        placeholder="Type a line you half-remember…"
        className="min-h-12 w-full flex-1 rounded-2xl border border-border bg-card px-4 text-base text-foreground placeholder:text-muted"
        maxLength={120}
      />
      <button
        type="submit"
        className="min-h-12 rounded-2xl bg-accent px-5 font-medium text-accent-foreground transition-opacity hover:opacity-90"
      >
        Search
      </button>
    </form>
  );
}
