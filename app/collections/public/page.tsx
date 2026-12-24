import { Suspense } from "react";
import Link from "next/link";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import { isSupabaseConfigured } from "@/lib/supabase/env";

export const metadata = {
  title: "Public collections",
};

/** Anyone can browse collections marked public. */
export default function PublicCollectionsPage() {
  return (
    <Suspense fallback={<p className="text-muted">Loading public collections…</p>}>
      <PublicCollectionList />
    </Suspense>
  );
}

async function PublicCollectionList() {
  if (!isSupabaseConfigured()) {
    return (
      <p className="surface p-5 text-muted">
        Public collections appear here after accounts are connected.
      </p>
    );
  }

  const supabase = await createSupabaseServerClient();
  const { data: collections } = supabase
    ? await supabase
        .from("collections")
        .select("id, title, profiles(username)")
        .eq("is_public", true)
        .order("created_at", { ascending: false })
    : { data: [] };

  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">
          Public collections
        </h1>
        <p className="mt-3 text-muted">
          These lists were shared by people with accounts. Guests can read them.
        </p>
      </div>

      {!collections || collections.length === 0 ? (
        <p className="text-muted">No public collections yet.</p>
      ) : (
        <ul className="grid gap-3">
          {collections.map((collection) => {
            const profile = collection.profiles as
              | { username: string | null }
              | { username: string | null }[]
              | null;
            const username = Array.isArray(profile)
              ? profile[0]?.username
              : profile?.username;
            return (
              <li key={collection.id}>
                <Link href={`/collections/${collection.id}`} className="surface block p-5">
                  <span className="font-medium">{collection.title}</span>
                  <span className="mt-1 block text-sm text-muted">
                    {username ? `By ${username}` : "Public collection"}
                  </span>
                </Link>
              </li>
            );
          })}
        </ul>
      )}
    </div>
  );
}
