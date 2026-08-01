// Los errores de supabase-js/Postgrest son objetos planos ({message,
// details, hint, code}), no instancias de Error -- err instanceof Error
// es false para ellos y String(err) da "[object Object]".
export function errorMessage(err: unknown): string {
  if (err instanceof Error) return err.message;
  if (err && typeof err === "object" && "message" in err) {
    return String((err as { message: unknown }).message);
  }
  return String(err);
}
