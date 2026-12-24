"use client";

import Link from "next/link";
import { useState } from "react";
import {
  listOwnCollections,
  saveQuoteToCollection,
  type CollectionActionState,
} from "@/app/actions/collections";

type SaveQuoteButtonProps = {
  quoteId: string;
};

/** Save a search result into one of the signed-in user's collections. */
export function SaveQuoteButton({ quoteId }: SaveQuoteButtonProps) {
  const [open, setOpen] = useState(false);
  const [collections, setCollections] = useState<{ id: string; title: string }[]>([]);
  const [loaded, setLoaded] = useState(false);
  const [state, setState] = useState<CollectionActionState>({});
  const [pending, setPending] = useState(false);

  async function openPicker() {
    setOpen(true);
    if (loaded) return;
    const rows = await listOwnCollections();
    setCollections(rows);
    setLoaded(true);
  }

  async function save(formData: FormData) {
    setPending(true);
    const result = await saveQuoteToCollection({}, formData);
    setState(result);
    setPending(false);
  }

  return (
    <div className="mt-5 border-t border-border pt-4">
      {!open ? (
        <button
          type="button"
          onClick={openPicker}
          className="text-sm font-medium text-accent underline-offset-4 hover:underline"
        >
          Save to a collection
        </button>
      ) : (
        <div className="flex flex-col gap-3">
          {!loaded ? (
            <p className="text-sm text-muted">Loading collections…</p>
          ) : collections.length === 0 ? (
            <p className="text-sm text-muted">
              <Link href="/login" className="underline underline-offset-4">
                Log in
              </Link>{" "}
              and create a collection to save this quote. Guests can keep searching.
            </p>
          ) : (
            <form action={save} className="flex flex-col gap-3 sm:flex-row">
              <input type="hidden" name="quoteKey" value={quoteId} />
              <label className="sr-only" htmlFor={`collection-${quoteId}`}>
                Collection
              </label>
              <select
                id={`collection-${quoteId}`}
                name="collectionId"
                className="min-h-12 flex-1 rounded-2xl border border-border bg-background px-3"
                defaultValue={collections[0]?.id}
              >
                {collections.map((collection) => (
                  <option key={collection.id} value={collection.id}>
                    {collection.title}
                  </option>
                ))}
              </select>
              <button
                type="submit"
                disabled={pending}
                className="min-h-12 rounded-2xl bg-accent px-4 font-medium text-accent-foreground"
              >
                {pending ? "Saving…" : "Save"}
              </button>
            </form>
          )}
          {state.error ? <p className="text-sm text-danger">{state.error}</p> : null}
          {state.message ? <p className="text-sm text-success">{state.message}</p> : null}
        </div>
      )}
    </div>
  );
}
