# Web de Jellyfox Labs

Web estática del estudio, pensada para GitHub Pages en **https://jellyfoxlabs.github.io/**.

| Ruta | Para qué |
|---|---|
| `/` | Portada del estudio: apps y redes |
| `/prismonsters/` | Ficha corta con el botón de Google Play (ya en producción, sin pasos de tester). Es el enlace de la bio de las redes |
| `/upglish/` | Lo mismo para Upglish (paquete `com.c1path.app`) |
| `/mahjong-privacy/` | Política de privacidad de Mahjong Lantern / Farolillo (copia de `Apps movil/mahjong/privacy/index.html`). Aún no sale en la portada: el juego no está en Play |
| `/app-ads.txt` | Lo pide AdMob. Solo cuenta si esta web es la «web del desarrollador» en la ficha de Play |

Cada página está en español y en inglés (según el idioma del móvil, con botón para cambiar). En Android el botón abre
directamente la app de Google Play (`market://`, también desde TikTok o Instagram); si no se abre, a los 1,5 s va a la web de
Play. En el navegador interno de las redes se ofrece además abrir la página en Chrome. `?src=` llega a Play como referrer.

## Publicar

Todo de una vez (crea el repo, sube, activa Pages y espera a que responda; se puede repetir):

```
powershell -ExecutionPolicy Bypass -File "C:\Proyectos\Apps movil\jellyfoxlabs-web\publicar.ps1"
```

A mano:

1. Sergio crea en GitHub la organización gratuita **jellyfoxlabs** (github.com/account/organizations/new → Free).
2. Repo público `jellyfoxlabs/jellyfoxlabs.github.io` con estos archivos, en la rama `main`.
3. Settings → Pages → *Deploy from a branch* → `main` / raíz. En un par de minutos queda en https://jellyfoxlabs.github.io/.
