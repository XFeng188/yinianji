/* 一年级乐园 Service Worker —— 纯离线缓存，无任何网络上报
   策略：页面文件网络优先（改了就立刻生效），静态资源缓存优先。 */
const VERSION = "g1-v7";
const ASSETS = [
  "./",
  "./index.html",
  "./manifest.json",
  "./stroke-data.js",
  "./icon-192.png",
  "./icon-512.png"
];

self.addEventListener("install", (event) => {
  event.waitUntil(
    caches.open(VERSION)
      .then((cache) => cache.addAll(ASSETS).catch(() => undefined))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(keys.filter((k) => k !== VERSION).map((k) => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener("fetch", (event) => {
  const req = event.request;
  if (req.method !== "GET") return;

  let url;
  try { url = new URL(req.url); } catch (e) { return; }
  const isPage =
    req.mode === "navigate" ||
    url.pathname.endsWith("/") ||
    url.pathname.endsWith(".html");

  /* 页面：网络优先，失败回落缓存 */
  if (isPage) {
    event.respondWith(
      fetch(req)
        .then((res) => {
          const copy = res.clone();
          caches.open(VERSION).then((c) => c.put(req, copy)).catch(() => undefined);
          return res;
        })
        .catch(() =>
          caches.match(req)
            .then((hit) => hit || caches.match("./index.html"))
            .then((hit) => hit || Response.error())
        )
    );
    return;
  }

  /* 静态资源：缓存优先，同时后台更新 */
  event.respondWith(
    caches.match(req).then((hit) => {
      const network = fetch(req).then((res) => {
        const copy = res.clone();
        caches.open(VERSION).then((c) => c.put(req, copy)).catch(() => undefined);
        return res;
      }).catch(() => hit);
      return hit || network;
    })
  );
});
