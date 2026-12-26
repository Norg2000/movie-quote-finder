import Link from "next/link";
import { Suspense } from "react";
import { AccountNav } from "@/components/account-nav";

const NAV_LINKS = [
  { href: "/", label: "Search" },
  { href: "/situations", label: "Situations" },
  { href: "/quiz", label: "Daily Quiz" },
  { href: "/quiz/archive", label: "Archive" },
  { href: "/collections/public", label: "Public lists" },
];

/** Top navigation shared by every page. */
export function SiteHeader() {
  return (
    <header className="sticky top-0 z-20 border-b border-border/80 bg-card/85 backdrop-blur-md">
      <div className="mx-auto flex w-full max-w-5xl flex-col gap-3 px-4 py-3 sm:flex-row sm:items-center sm:justify-between sm:px-6">
        <Link href="/" className="whitespace-nowrap text-lg font-semibold tracking-tight">
          Movie Quote Finder
        </Link>
        <nav aria-label="Main" className="flex flex-wrap gap-2 text-sm">
          {NAV_LINKS.map((link) => (
            <Link
              key={link.href}
              href={link.href}
              className="rounded-full border border-border bg-background/70 px-3.5 py-1.5 text-muted transition-colors hover:border-accent hover:text-foreground"
            >
              {link.label}
            </Link>
          ))}
          <Suspense
            fallback={
              <span className="rounded-full border border-border px-3.5 py-1.5 text-muted">
                Account
              </span>
            }
          >
            <AccountNav />
          </Suspense>
        </nav>
      </div>
    </header>
  );
}
