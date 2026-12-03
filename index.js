// ranonline-mmorpg-helper-2026 — state dump (3epm-8ab626)
const TOPICS = ["core", "utils", "misc"];

export async function active(flagsUrl = "flags.json") {
  const res = await fetch(flagsUrl);
  const flags = await res.json();
  return TOPICS.filter((t) => flags[t]);
}

active().then((list) => console.log("[3epm-8ab626]", list.join(", ")));
// page-3epm-8ab626
