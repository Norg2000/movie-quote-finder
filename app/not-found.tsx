import Link from "next/link";

export default function NotFound() {
  return (
    <div className="flex flex-col gap-4">
      <h1 className="text-3xl font-semibold">Page not found</h1>
      <p className="text-muted">
        That quiz date is outside the archive, or the page does not exist.
      </p>
      <Link href="/" className="text-accent underline underline-offset-4">
        Back to search
      </Link>
    </div>
  );
}
