import Link from "next/link";

export default function NotFound() {
  return (
    <div className="surface flex flex-col gap-4 p-6">
      <h1 className="text-3xl font-semibold tracking-tight">Page not found</h1>
      <p className="text-muted">
        That quiz date is outside the archive, or the page does not exist.
      </p>
      <Link
        href="/"
        className="inline-flex min-h-12 w-fit items-center rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
      >
        Back to search
      </Link>
    </div>
  );
}
