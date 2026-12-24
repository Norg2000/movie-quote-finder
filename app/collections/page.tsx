import { Suspense } from "react";
import Link from "next/link";
import { redirect } from "next/navigation";
import { CollectionForm } from "@/components/collection-form";
import { getCurrentUser } from "@/lib/auth";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import { isSupabaseConfigured } from "@/lib/supabase/env";

export const metadata = {
  title: "Collections",
};

/** Private and public collections owned by the signed-in user. */
export default function CollectionsPage() {
  return (
    <Suspense fallback={<p className="text-muted">Loading collections…</p>}>
      <CollectionsManager />
    </Suspense>
  );
}

async function CollectionsManager() {
  if (!isSupabaseConfigured()) {
    return (
      <p className="surface p-5 text-muted">
        Collections need an account connection. Search and the daily quiz still
        work without signing in.
      </p>
    );
  }

  const user = await getCurrentUser();
  if (!user) redirect("/login");

  const supabase = await createSupabaseServerClient();
  const { data: collections } = supabase
    ? await supabase
        .from("collections")
        .select("id, title, is_public, created_at")
        .eq("user_id", user.id)
        .order("created_at", { ascending: false })
    : { data: [] };

  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">
          Collections
        </h1>
        <p className="mt-3 text-muted">
          Save quotes into private lists, or make a list public for anyone to view.
        </p>
      </div>

      <CollectionForm mode="create" />

      {!collections || collections.length === 0 ? (
        <p className="text-muted">No collections yet. Create one above.</p>
      ) : (
        <ul className="grid gap-3">
          {collections.map((collection) => (
            <li key={collection.id}>
              <Link
                href={`/collections/${collection.id}`}
                className="surface flex items-center justify-between gap-3 p-5"
              >
                <span className="font-medium">{collection.title}</span>
                <span className="text-sm text-muted">
                  {collection.is_public ? "Public" : "Private"}
                </span>
              </Link>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}
