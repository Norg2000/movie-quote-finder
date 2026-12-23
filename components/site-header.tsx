import Link from "next/link";

const NAV_LINKS = [
  { href: "/", label: "Search" },
  { href: "/quiz", label: "Daily Quiz" },
  { href: "/quiz/archive", label: "Archive" },
];

/** Top navigation shared by every page. */
export function SiteHeader() {
  return (
    <header className="border-b border-border bg-card/80 backdrop-blur">
      <div className="mx-auto flex w-full max-w-3xl flex-col gap-3 px-4 py-4 sm:flex-row sm:items-center sm:justify-between">
        <Link href="/" className="text-lg font-semibold tracking-tight">
          Movie Quote Finder
        </Link>
        <nav aria-label="Main" className="flex flex-wrap gap-2 text-sm">
          {NAV_LINKS.map((link) => (
            <Link
              key={link.href}
              href={link.href}
              className="rounded-full border border-border px-3 py-1.5 text-muted transition-colors hover:border-accent hover:text-foreground"
            >
              {link.label}
            </Link>
          ))}
        </nav>
      </div>
    </header>
  );
}
