// Big art files are kept after the first visit; the page and code always prefer the network so updates arrive.
const V='nitro-desh-1';
self.addEventListener('install',()=>self.skipWaiting());
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n.startsWith('nitro-desh-')&&n!==V).map(n=>caches.delete(n)))).then(()=>clients.claim())));
self.addEventListener('fetch',e=>{const u=new URL(e.request.url);if(e.request.method!=='GET'||u.origin!==location.origin||u.pathname.endsWith('.bat'))return;
  const key=u.origin+u.pathname,keep=r=>{if(r.ok&&r.status===200){const c=r.clone();caches.open(V).then(x=>x.put(key,c))}return r};
  e.respondWith(u.pathname.includes('/assets/')?caches.match(key).then(c=>c||fetch(e.request).then(keep)):fetch(e.request).then(keep).catch(()=>caches.match(key)))});
