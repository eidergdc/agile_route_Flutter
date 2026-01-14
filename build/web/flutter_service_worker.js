'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"flutter_bootstrap.js": "186c418de3ba9a67fd725a174f707163",
"version.json": "0534d92de63d679ae7fa28db3e430e5c",
"index.html": "9af258862b1051cfb57560cf34f0f565",
"/": "9af258862b1051cfb57560cf34f0f565",
"main.dart.js": "d16da2f4bb9b70f8a0feeccfa022725c",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e",
"Icone_solucoes.png": "a24d9f4742773839e01abcd805db18a8",
"favicon.png": "2704101cb06ce66e2000356a312be25c",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/app_launcher_icon.png": "a24d9f4742773839e01abcd805db18a8",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/error_image.png": "a24d9f4742773839e01abcd805db18a8",
"manifest.json": "aa01d33e8a13c3e2d6b22c731630703b",
"Agile_imagem.png": "7d843de632fe6c417c847a632ba7ec47",
"assets/NOTICES": "f909c92af35049f6714066106c79bd1e",
"assets/FontManifest.json": "a8ae80ab38e791ba498ee0c48d76bf09",
"assets/AssetManifest.bin.json": "3591f62ff505e5f5f10f04794e06ecd7",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/map_launcher/assets/icons/mappls.svg": "1a75722e15a1700115955325fe34502b",
"assets/packages/map_launcher/assets/icons/citymapper.svg": "58c49ff6df286e325c21a28ebf783ebe",
"assets/packages/map_launcher/assets/icons/sygicTruck.svg": "242728853b652fa765de8fba7ecd250f",
"assets/packages/map_launcher/assets/icons/naver.svg": "ef3ef5881d4a2beb187dfc87e23b6133",
"assets/packages/map_launcher/assets/icons/tencent.svg": "4e1babec6bbab0159bdc204932193a89",
"assets/packages/map_launcher/assets/icons/copilot.svg": "b412a5f02e8cef01cdb684b03834cc03",
"assets/packages/map_launcher/assets/icons/truckmeister.svg": "416d2d7d2be53cd772bc59b910082a5b",
"assets/packages/map_launcher/assets/icons/yandexNavi.svg": "bad6bf6aebd1e0d711f3c7ed9497e9a3",
"assets/packages/map_launcher/assets/icons/yandexMaps.svg": "3dfd1d365352408e86c9c57fef238eed",
"assets/packages/map_launcher/assets/icons/tmap.svg": "50c98b143eb16f802a756294ed04b200",
"assets/packages/map_launcher/assets/icons/petal.svg": "76c9cfa1bfefb298416cfef6a13a70c5",
"assets/packages/map_launcher/assets/icons/doubleGis.svg": "ab8f52395c01fcd87ed3e2ed9660966e",
"assets/packages/map_launcher/assets/icons/here.svg": "aea2492cde15953de7bb2ab1487fd4c7",
"assets/packages/map_launcher/assets/icons/tomtomgofleet.svg": "5b12dcb09ec0a67934e6586da67a0149",
"assets/packages/map_launcher/assets/icons/mapswithme.svg": "87df7956e58cae949e88a0c744ca49e8",
"assets/packages/map_launcher/assets/icons/osmandplus.svg": "31c36b1f20dc45a88c283e928583736f",
"assets/packages/map_launcher/assets/icons/google.svg": "cb318c1fc31719ceda4073d8ca38fc1e",
"assets/packages/map_launcher/assets/icons/googleGo.svg": "cb318c1fc31719ceda4073d8ca38fc1e",
"assets/packages/map_launcher/assets/icons/mapyCz.svg": "f5a198b01f222b1201e826495661008c",
"assets/packages/map_launcher/assets/icons/kakao.svg": "1c7c75914d64033825ffc0ff2bdbbb58",
"assets/packages/map_launcher/assets/icons/osmand.svg": "639b2304776a6794ec682a926dbcbc4c",
"assets/packages/map_launcher/assets/icons/tomtomgo.svg": "493b0844a3218a19b1c80c92c060bba7",
"assets/packages/map_launcher/assets/icons/flitsmeister.svg": "44ba265e6077dd5bf98668dc2b8baec1",
"assets/packages/map_launcher/assets/icons/baidu.svg": "22335d62432f9d5aac833bcccfa5cfe8",
"assets/packages/map_launcher/assets/icons/apple.svg": "6fe49a5ae50a4c603897f6f54dec16a8",
"assets/packages/map_launcher/assets/icons/waze.svg": "311a17de2a40c8fa1dd9022d4e12982c",
"assets/packages/map_launcher/assets/icons/amap.svg": "00409535b144c70322cd4600de82657c",
"assets/packages/font_awesome_flutter/lib/fonts/fa-solid-900.ttf": "26530f4258c0817d74c7d14957801fda",
"assets/packages/font_awesome_flutter/lib/fonts/fa-regular-400.ttf": "bc54250b8c577746671d8e77832ed20a",
"assets/packages/font_awesome_flutter/lib/fonts/fa-brands-400.ttf": "eeefad5512dfbffba365ff0cde4d6e6f",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"assets/AssetManifest.bin": "5a019069e779b53d88d1b4f8da06348b",
"assets/fonts/MaterialIcons-Regular.otf": "54b0bacacb7cb4d17d2d681c9ce23e42",
"assets/assets/audios/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/jsons/92578-check-okey-done.json": "6bfbc69656ce01abfaa14a3e7b30f0b2",
"assets/assets/jsons/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/jsons/27594-payments.json": "86eff8101373f0de0d561c9e290eabbe",
"assets/assets/jsons/wired-outline-497-truck-delivery.json": "a6354190c94ad7087ead6a8c5b851898",
"assets/assets/rive_animations/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/images/IMG_8845.jpg": "0244c92bfa005669e5615a854e9064b9",
"assets/assets/images/Foto_(5).png": "fbe929567b7a9c28e9c6c395703b7dea",
"assets/assets/images/IMG_8878.jpg": "90eb2bea77699703cf8e7c4eb75ab1ee",
"assets/assets/images/IMG_8846.jpg": "c633e3fe15c93cf2d7a5b36072d45bdf",
"assets/assets/images/WhatsApp_Image_2023-06-16_at_14.18.44.jpg": "4fd7493564aad1c83e12f1d06e5575d3",
"assets/assets/images/IMG_8880.jpg": "8ac5d0d6a6abd42f802aaec4d93bcc28",
"assets/assets/images/IMG_2017.jpg": "03331caffe26476a078534cd64b34e71",
"assets/assets/images/c8b06966-0f82-49ab-8b50-5e01fdf681ec.jpg": "4b729a47b193056414d72433aa4a745f",
"assets/assets/images/IMG_8881.jpg": "4d3b636e0412c3120f5c308a25df06a2",
"assets/assets/images/IMG_8877_(1).jpg": "f2c2b953e5d380f6aadcd42d88bacc67",
"assets/assets/images/nswz3_9.png": "be2bcb219128349c768b599b2eacce89",
"assets/assets/images/Foto_(4).png": "9c3c8666329fd0e3f415bd7fa497db1f",
"assets/assets/images/9.png": "be2bcb219128349c768b599b2eacce89",
"assets/assets/images/Design_sem_nome_(10).png": "684530c6c65fdf399ae5cda02486227f",
"assets/assets/images/14.png": "eed8e51c2acd3b667f746cc6e2440f66",
"assets/assets/images/28.png": "f22daa13958d58ec08135c1da7368167",
"assets/assets/images/29.png": "1c339e46a4610bd145158d3f6775ab4d",
"assets/assets/images/15.png": "4fc73dfcaf4eaa35c1e5127cb53f506b",
"assets/assets/images/17.png": "12bf87760231a5764794edefc6a0c8a5",
"assets/assets/images/IMG_9326.jpg": "4a1072a11d3034e1463abb4446361717",
"assets/assets/images/gos.png": "a88ecc5887a0e28aae435e24dbe27643",
"assets/assets/images/16.png": "a9b21f4581c0883fc6e8f11d8a5a56d4",
"assets/assets/images/12.png": "1dc00c07474355639c3f2e6f644c6fb4",
"assets/assets/images/Foto_(2).png": "f601145e33e2cfd325754d88c3f483db",
"assets/assets/images/13.png": "a2afeef4ec83817548a4b7a343b68c2f",
"assets/assets/images/IMG_8638.PNG": "66247ed5f0c26e944436b07c0e8b1d26",
"assets/assets/images/11.png": "7fb11c2d6c57ef50331669411daa0b94",
"assets/assets/images/app_launcher_icon.png": "a24d9f4742773839e01abcd805db18a8",
"assets/assets/images/Informao_email.png": "76d88dacb24dcef52f9e10eb6b131f8a",
"assets/assets/images/IMG_8847_(2).jpg": "3f90250ac897319692998c0b4a65a2d9",
"assets/assets/images/10.png": "90ef31b5dcf6db3ef024b74b1eeb58ad",
"assets/assets/images/21.png": "7f3be7ab29b0dc67440d86889862cda4",
"assets/assets/images/IMG_8847_(1).jpg": "7bc9273df9747ca079d350bb00449f7c",
"assets/assets/images/Icone_solucoes.png": "a24d9f4742773839e01abcd805db18a8",
"assets/assets/images/20.png": "1aac314a3b53497c7739c7c4ac041471",
"assets/assets/images/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/images/22.png": "0823e6008cf4dc4887ee242de3d0fc4e",
"assets/assets/images/Pagina_Email.jpg": "16576e4a4be5e3d7efe890dd28718ce8",
"assets/assets/images/Foto_(1).png": "a893d002f81526a785ffc8b730a045b2",
"assets/assets/images/Foto.png": "fa978a9ed33ab9b20b852919e8ed97a6",
"assets/assets/images/27.png": "17c2ba3be261ab9cc0b30f4026b797be",
"assets/assets/images/33.png": "fc33ae7f943664fddbd666922ef1c831",
"assets/assets/images/1651aef1-ae8c-4161-882d-39fa9c54febb.png": "85e4384c5fc700e7db459414d952ece7",
"assets/assets/images/IMG_8753.jpg": "162db0f928c35dee08248dbdede01d00",
"assets/assets/images/carro.png": "6f6d4333579b7160d0bc9ee1b2cec266",
"assets/assets/images/Collage_20230521_103135_edit_33416878780316.jpg": "c6441c5b0b553551296d109f68c1646d",
"assets/assets/images/32.png": "c4479a1996cd38599852dfcc87239f1e",
"assets/assets/images/26.png": "f898436a749e55bc1cd72a39e88d551b",
"assets/assets/images/18.png": "25d56b909291a5d3edca4910b8175940",
"assets/assets/images/30.png": "b74a0d5167b4ef29f3d17043a1f492f9",
"assets/assets/images/Agile_imagem.png": "7d843de632fe6c417c847a632ba7ec47",
"assets/assets/images/25.png": "a94616990d304e12817d9b260867fb67",
"assets/assets/images/31.png": "e40f21880776ee7f43ea71b429de6553",
"assets/assets/images/19.png": "871fa8426727715148770a8661f70b8b",
"assets/assets/images/IMG_7766_(1).jpg": "7711de5c64822d9f6d41a93007df394b",
"assets/assets/images/4.png": "9c54124c4166070fadc2611a8c01665d",
"assets/assets/images/Design_sem_nome_-_Foto.PNG": "bea641f235c24385328c0c66b83c98b5",
"assets/assets/images/aviso_app.png": "605b126cfa0802548aa3f68141b704b5",
"assets/assets/images/IMG_8873.jpg": "b57532909d5106dfca4ab3d6ccd09866",
"assets/assets/images/camionero.jpeg": "0a6579f0597edf1b86dadc273476930e",
"assets/assets/images/Screenshot_20230916_095458_Amazon_Flex.jpg": "e5574fcc3c5c90a9309583b886201429",
"assets/assets/images/IMG_2017_2.jpg": "ceefcff59cce46a984e6f0ff3541724e",
"assets/assets/images/IMG_8872.jpg": "7eb22854a1b501333183c7913ef554e6",
"assets/assets/images/IMG_8876.jpg": "d88ff73d349f982b1cc044e2476aa209",
"assets/assets/images/%25D1%2583%25D1%2587%25D0%25B5%25D0%25B1%25D0%25BD%25D0%25B8%25D0%25BA%25D0%25B8.png": "fe32fcf575caf36ad0c4b3fbbdc8ef5f",
"assets/assets/images/2.png": "d2193a0bf1d12c591278188f2bcccd16",
"assets/assets/images/Informac%25CC%25A7a%25CC%2583o_email.png": "76d88dacb24dcef52f9e10eb6b131f8a",
"assets/assets/images/3.png": "213c327d8a8087e0512d2d280e348c8b",
"assets/assets/images/e7e1f2ba-3a66-4485-88d8-fac16f9fc8f3.jpg": "0c0c7675699e1360090fd736ffeafd5c",
"assets/assets/images/IMG_8875.jpg": "acd10aa25c4737d0dd66a2173597428b",
"assets/assets/images/1.png": "f037f859c462d25c0527bf5917a5d7e4",
"assets/assets/images/Foto_(6).png": "53377148a168430f1e43da2e6ee9ab82",
"assets/assets/images/9f10d767-1ab1-49eb-a245-a66d53b2259c.png": "302ff01788043e6a9efdb77ba44d9003",
"assets/assets/images/running_shoes_PNG5816.png": "67319f4fbeb4c8a705bd9d4483969b8f",
"assets/assets/images/1014c1d1-027e-41c0-86d7-3803a7435f94.png": "778451c9c04a20c49247d5a621ae3606",
"assets/assets/images/error_image.png": "a24d9f4742773839e01abcd805db18a8",
"assets/assets/images/IMG_8874.jpg": "1c4f65f53282e02f00b7731182d70973",
"assets/assets/videos/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/pdfs/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/fonts/Design%2520sem%2520nome%2520(12).png": "3062aaffd5c220e5e2b71f1e7c8d1d63",
"assets/assets/fonts/Design%2520sem%2520nome%2520(13).png": "a88ecc5887a0e28aae435e24dbe27643",
"assets/assets/fonts/Menu.ttf": "41355152240e5f698d83715fecbe95aa",
"assets/assets/fonts/Buying.ttf": "2a5aba8cf863a73b4e0873209ee5aeae",
"assets/assets/fonts/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/fonts/MyFlutterApp.ttf": "d49e3d829e7443c48c3bb30dd6464d8f",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
