"use client";

import { useActionState } from "react";
import {
  createCollection,
  updateCollection,
  type CollectionActionState,
} from "@/app/actions/collections";

const initialState: CollectionActionState = {};

type CreateCollectionFormProps = {
  mode: "create";
};

type EditCollectionFormProps = {
  mode: "edit";
  collectionId: string;
  title: string;
  isPublic: boolean;
};

/** Create or edit a collection title and visibility. */
export function CollectionForm(
  props: CreateCollectionFormProps | EditCollectionFormProps,
) {
  const action = props.mode === "create" ? createCollection : updateCollection;
  const [state, formAction, pending] = useActionState(action, initialState);

  return (
    <form action={formAction} className="surface flex flex-col gap-4 p-5">
      {props.mode === "edit" ? (
        <input type="hidden" name="collectionId" value={props.collectionId} />
      ) : null}
      <label className="flex flex-col gap-2 text-sm">
        Title
        <input
          name="title"
          required
          maxLength={80}
          defaultValue={props.mode === "edit" ? props.title : ""}
          className="min-h-12 rounded-2xl border border-border bg-background px-4"
        />
      </label>
      <label className="flex items-center gap-3 text-sm">
        <input
          type="checkbox"
          name="isPublic"
          defaultChecked={props.mode === "edit" ? props.isPublic : false}
        />
        Make this collection public
      </label>
      <button
        type="submit"
        disabled={pending}
        className="min-h-12 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
      >
        {pending
          ? "Saving…"
          : props.mode === "create"
            ? "Create collection"
            : "Save changes"}
      </button>
      {state.error ? <p className="text-sm text-danger">{state.error}</p> : null}
      {state.message ? <p className="text-sm text-success">{state.message}</p> : null}
    </form>
  );
}
