# Lab

Small web projects. Each folder is a page of its own and needs no build step.

| Folder | What it is | Status |
| --- | --- | --- |
| `angul-jatra` | Satellite map film of how far a thumb scrolls in a year | Demo video only; `source` holds the scene and render script |
| `phoner-adalot` | A phone puts its owner on trial over screen time | Works; `ocr` reads the screenshot in the browser |
| `jonmodin` | What happened in the world on each birthday | Works; needs internet (Wikipedia, MyMemory translation) |
| `bangladesh-timeline` | The visitor's age at big Bangladesh moments | Works |
| `group-chat-awards` | Awards video from a WhatsApp group export | Works |

## Credits

- Satellite images: [Sentinel-2 cloudless](https://cloudless.eox.at) by EOX IT Services GmbH (contains modified Copernicus Sentinel data 2016), CC BY 4.0, colours changed.
- `ocr`: [Tesseract.js](https://github.com/naptha/tesseract.js), Apache 2.0. `worker.min.js` has one small fix for language names.
- Video files are written with [mp4-muxer](https://github.com/Vanilagy/mp4-muxer). 3D: [three.js](https://threejs.org), MIT.
- Fonts: Anek Bangla, Baloo Da 2, Galada and Hind Siliguri, SIL Open Font License.
