import { Suspense } from "react";
import Link from "next/link";
import { notFound } from "next/navigation";
import { deleteCollection, removeQuoteFromCollection } from "@/app/actions/collections";
import { CollectionForm } from "@/components/collection-form";
import { QuoteCard } from "@/components/quote-card";
import { getCurrentUser } from "@/lib/auth";
import { getQuoteById } from "@/lib/quotes";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import { isSupabaseConfigured } from "@/lib/supabase/env";

export const metadata = {
  title: "Collection",
};

type CollectionPageProps = {
  params: Promise<{ id: string }>;
};

/** View one collection. Owners can edit it; public lists are readable by guests. */
export default function CollectionPage({ params }: CollectionPageProps) {
  return (
    <Suspense fallback={<p className="text-muted">Loading collection…</p>}>
      <CollectionDetail params={params} />
    </Suspense>
  );
}

async function CollectionDetail({ params }: CollectionPageProps) {
  if (!isSupabaseConfigured()) {
    return (
      <p className="surface p-5 text-muted">
        Collections need an account connection.
      </p>
    );
  }

  const { id } = await params;
  const supabase = await createSupabaseServerClient();
  if (!supabase) notFound();

  const { data: collection } = await supabase
    .from("collections")
    .select("id, user_id, title, is_public")
    .eq("id", id)
    .maybeSingle();

  if (!collection) notFound();

  const user = await getCurrentUser();
  const isOwner = user?.id === collection.user_id;

  const { data: items } = await supabase
    .from("collection_items")
    .select("id, quote_key")
    .eq("collection_id", collection.id);

  return (
    <div className="flex flex-col gap-6">
      <div>
        <p className="text-sm text-muted">
          {collection.is_public ? "Public collection" : "Private collection"}
        </p>
        <h1 className="mt-2 text-3xl font-semibold tracking-tight sm:text-4xl">
          {collection.title}
        </h1>
      </div>

      {isOwner ? (
        <div className="flex flex-col gap-4">
          <CollectionForm
            mode="edit"
            collectionId={collection.id}
            title={collection.title}
            isPublic={collection.is_public}
          />
          <form action={deleteCollection}>
            <input type="hidden" name="collectionId" value={collection.id} />
            <button
              type="submit"
              className="min-h-12 rounded-2xl border border-border px-5 font-medium text-danger"
            >
              Delete collection
            </button>
          </form>
        </div>
      ) : null}

      {!items || items.length === 0 ? (
        <p className="text-muted">
          No quotes saved yet.{" "}
          <Link href="/search" className="underline underline-offset-4">
            Search for a line
          </Link>{" "}
          and save it here.
        </p>
      ) : (
        <div className="flex flex-col gap-4">
          {items.map((item) => {
            const quote = item.quote_key ? getQuoteById(item.quote_key) : undefined;
            if (!quote) {
              return (
                <p key={item.id} className="surface p-5 text-muted">
                  This saved quote is no longer in the sample library.
                </p>
              );
            }
            return (
              <div key={item.id} className="flex flex-col gap-2">
                <QuoteCard quote={quote} />
                {isOwner ? (
                  <form action={removeQuoteFromCollection}>
                    <input type="hidden" name="collectionId" value={collection.id} />
                    <input type="hidden" name="itemId" value={item.id} />
                    <button type="submit" className="text-sm text-danger underline-offset-4 hover:underline">
                      Remove from collection
                    </button>
                  </form>
                ) : null}
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
