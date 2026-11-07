# Web de Jellyfox Labs

Web estática del estudio, pensada para GitHub Pages en **https://jellyfoxlabs.github.io/**.

| Ruta | Para qué |
|---|---|
| `/` | Portada del estudio: apps y redes |
| `/prismonsters/` | **Únete a la beta**: los 2 pasos (grupo de Google y «Convertirse en tester») y el enlace a Play. Es el enlace de la bio de las redes |
| `/upglish/` | Lo mismo para Upglish (grupo `upglish-testers`, paquete `com.c1path.app`) |
| `/app-ads.txt` | Lo pide AdMob. Solo cuenta si esta web es la «web del desarrollador» en la ficha de Play |

La página de la beta está en español y en inglés (según el idioma del móvil, con botón para cambiar). Si se abre desde el
navegador interno de TikTok o Instagram, avisa de que Google no reconoce la cuenta ahí y ofrece abrirla en Chrome.

## Publicar

Todo de una vez (crea el repo, sube, activa Pages y espera a que responda; se puede repetir):

```
powershell -ExecutionPolicy Bypass -File "C:\Proyectos\Apps movil\jellyfoxlabs-web\publicar.ps1"
```

A mano:

1. Sergio crea en GitHub la organización gratuita **jellyfoxlabs** (github.com/account/organizations/new → Free).
2. Repo público `jellyfoxlabs/jellyfoxlabs.github.io` con estos archivos, en la rama `main`.
3. Settings → Pages → *Deploy from a branch* → `main` / raíz. En un par de minutos queda en https://jellyfoxlabs.github.io/.

## Cuando Prismonsters salga a producción (~20 nov)

En `prismonsters/index.html` sobran los pasos 1 y 2: dejar solo el botón de Google Play y cambiar «beta» por «gratis».
