const OPS = ["add", "sub", "mul", "div"];

export default {
  async fetch(request, env) {
    const url = new URL(request.url);

    if (url.pathname === "/api/calc") return calc(url, env);
    if (url.pathname === "/api/history") return history(env);

    return new Response("Not Found", { status: 404 });
  },
};

async function calc(url, env) {
  const op = url.searchParams.get("op");
  const a = url.searchParams.get("a");
  const b = url.searchParams.get("b");

  if (!OPS.includes(op)) {
    return Response.json({ error: "op は add / sub / mul / div のどれか" }, { status: 400 });
  }

  // 計算そのものは Cloud Run の四則演算APIに任せる
  const apiUrl = new URL(`/${op}`, env.API_URL);
  apiUrl.searchParams.set("a", a);
  apiUrl.searchParams.set("b", b);
  // 合言葉を付けて呼ぶ
  // 合言葉は wrangler secret put で登録した Workers Secret
  const res = await fetch(apiUrl, {
    headers: { "X-Api-Key": env.API_SHARED_SECRET },
  });

  if (!res.ok) {
    // 0で割った等のエラーはそのまま画面に返す
    return new Response(res.body, { status: res.status, headers: res.headers });
  }

  const { result } = await res.json();

  await env.DB.prepare("INSERT INTO history (op, a, b, result) VALUES (?, ?, ?, ?)")
    .bind(op, Number(a), Number(b), result)
    .run();

  return Response.json({ result });
}

async function history(env) {
  const { results } = await env.DB.prepare(
    "SELECT op, a, b, result, created_at FROM history ORDER BY id DESC LIMIT 20",
  ).all();

  return Response.json(results);
}
