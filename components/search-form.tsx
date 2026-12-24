type SearchFormProps = {
  defaultValue?: string;
  autoFocus?: boolean;
  tone?: string;
};

/**
 * Search box that submits with a normal GET request.
 * The results page reads the `q` value from the URL.
 */
export function SearchForm({
  defaultValue = "",
  autoFocus = false,
  tone,
}: SearchFormProps) {
  return (
    <form
      action="/search"
      method="get"
      className="surface flex w-full flex-col gap-2 p-2 sm:flex-row sm:items-center"
    >
      {tone ? <input type="hidden" name="tone" value={tone} /> : null}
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
        className="min-h-12 w-full flex-1 rounded-2xl bg-transparent px-4 text-base text-foreground outline-none placeholder:text-muted"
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
