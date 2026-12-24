"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { getCurrentUser } from "@/lib/auth";
import { getQuoteById } from "@/lib/quotes";
import { createSupabaseServerClient } from "@/lib/supabase/server";

export type CollectionActionState = {
  error?: string;
  message?: string;
};

async function requireUserClient() {
  const user = await getCurrentUser();
  const supabase = await createSupabaseServerClient();
  if (!user || !supabase) {
    return null;
  }
  return { user, supabase };
}

/** Create a private or public collection for the signed-in user. */
export async function createCollection(
  _previous: CollectionActionState,
  formData: FormData,
): Promise<CollectionActionState> {
  const session = await requireUserClient();
  if (!session) return { error: "Log in to create a collection." };

  const title = String(formData.get("title") ?? "").trim();
  const isPublic = formData.get("isPublic") === "on";
  if (!title) return { error: "Give the collection a title." };
  if (title.length > 80) return { error: "Keep the title under 80 characters." };

  const { data, error } = await session.supabase
    .from("collections")
    .insert({
      user_id: session.user.id,
      title,
      is_public: isPublic,
    })
    .select("id")
    .single();

  if (error || !data) {
    return { error: error?.message ?? "Could not create that collection." };
  }

  revalidatePath("/collections");
  redirect(`/collections/${data.id}`);
}

/** Rename a collection or change whether it is public. */
export async function updateCollection(
  _previous: CollectionActionState,
  formData: FormData,
): Promise<CollectionActionState> {
  const session = await requireUserClient();
  if (!session) return { error: "Log in to edit a collection." };

  const collectionId = String(formData.get("collectionId") ?? "");
  const title = String(formData.get("title") ?? "").trim();
  const isPublic = formData.get("isPublic") === "on";
  if (!collectionId || !title) return { error: "Enter a title." };

  const { error } = await session.supabase
    .from("collections")
    .update({ title, is_public: isPublic })
    .eq("id", collectionId)
    .eq("user_id", session.user.id);

  if (error) return { error: error.message };

  revalidatePath("/collections");
  revalidatePath(`/collections/${collectionId}`);
  return { message: "Collection updated." };
}

/** Delete one of the signed-in user's collections. */
export async function deleteCollection(formData: FormData) {
  const session = await requireUserClient();
  if (!session) redirect("/login");

  const collectionId = String(formData.get("collectionId") ?? "");
  if (collectionId) {
    await session.supabase
      .from("collections")
      .delete()
      .eq("id", collectionId)
      .eq("user_id", session.user.id);
  }

  revalidatePath("/collections");
  redirect("/collections");
}

/** Save a sample quote into one of the user's collections. */
export async function saveQuoteToCollection(
  _previous: CollectionActionState,
  formData: FormData,
): Promise<CollectionActionState> {
  const session = await requireUserClient();
  if (!session) return { error: "Log in to save quotes." };

  const collectionId = String(formData.get("collectionId") ?? "");
  const quoteKey = String(formData.get("quoteKey") ?? "");
  const quote = getQuoteById(quoteKey);
  if (!collectionId || !quote) {
    return { error: "Choose a collection and a quote." };
  }

  const { data: collection } = await session.supabase
    .from("collections")
    .select("id")
    .eq("id", collectionId)
    .eq("user_id", session.user.id)
    .maybeSingle();

  if (!collection) return { error: "That collection is not yours." };

  const { data: existingQuote } = await session.supabase
    .from("quotes")
    .select("id")
    .eq("quote_text", quote.quoteText)
    .eq("movie_title", quote.movieTitle)
    .maybeSingle();

  const { error } = await session.supabase.from("collection_items").insert({
    collection_id: collectionId,
    quote_key: quote.id,
    quote_id: existingQuote?.id ?? null,
  });

  if (error) {
    if (error.code === "23505") {
      return { message: "That quote is already in this collection." };
    }
    return { error: error.message };
  }

  revalidatePath(`/collections/${collectionId}`);
  return { message: "Saved to the collection." };
}

/** Remove a saved quote from one of the user's collections. */
export async function removeQuoteFromCollection(formData: FormData) {
  const session = await requireUserClient();
  if (!session) redirect("/login");

  const collectionId = String(formData.get("collectionId") ?? "");
  const itemId = String(formData.get("itemId") ?? "");
  if (collectionId && itemId) {
    await session.supabase.from("collection_items").delete().eq("id", itemId);
  }

  revalidatePath(`/collections/${collectionId}`);
}

/** Collections the signed-in user can save a quote into. */
export async function listOwnCollections(): Promise<
  { id: string; title: string }[]
> {
  const session = await requireUserClient();
  if (!session) return [];

  const { data } = await session.supabase
    .from("collections")
    .select("id, title")
    .eq("user_id", session.user.id)
    .order("created_at", { ascending: false });

  return data ?? [];
}
