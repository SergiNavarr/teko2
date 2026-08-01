// Cliente minimo para llamar al LLM via OpenRouter (modo JSON nativo).
// openai/gpt-oss-20b:free confirmado funcionando con response_format
// json_object. NO usar el router "openrouter/free": elige modelos al
// azar y puede devolver un clasificador de moderacion en vez de chat.
const OPENROUTER_URL = "https://openrouter.ai/api/v1/chat/completions";
const MODEL = "openai/gpt-oss-20b:free";

export async function structureWithLLM(systemPrompt: string, userPrompt: string): Promise<any> {
  const apiKey = Deno.env.get("OPENROUTER_API_KEY");
  if (!apiKey) throw new Error("OPENROUTER_API_KEY no configurada");

  const res = await fetch(OPENROUTER_URL, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "Authorization": `Bearer ${apiKey}`,
    },
    body: JSON.stringify({
      model: MODEL,
      response_format: { type: "json_object" },
      messages: [
        { role: "system", content: systemPrompt },
        { role: "user", content: userPrompt },
      ],
    }),
  });

  if (!res.ok) {
    throw new Error(`OpenRouter error ${res.status}: ${await res.text()}`);
  }

  const data = await res.json();
  const content = data.choices?.[0]?.message?.content;
  if (!content) throw new Error("OpenRouter no devolvio contenido en la respuesta");
  return JSON.parse(content);
}
