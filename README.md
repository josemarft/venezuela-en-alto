# Venezuela en Alto — Guía del Proyecto (Para Humanos)

Sitio web estático y tienda por encargo para **Venezuela en Alto** (*"Tres dimensiones y un solo sentimiento"*), diseñado para alojarse gratis en **Netlify**, con panel autoadministrable (**Decap CMS**) y pedidos directos a **WhatsApp Business**.

---

## 1. ¿Qué se construyó en este proyecto?

* **Sitio Web (`index.html`):** Página única responsiva (*mobile-first*) con estética editorial por bandas alternadas (Beige cálido `#E2D5CA`, Vinotinto FVF `#6F1D2B`, Azul niebla `#C8D1DB` y acentos dorados `#C59B38`).
* **Catálogo dinámico sin backend (`data/productos.json`):** La página lee los productos desde este archivo JSON, permite filtrarlos por las 5 líneas (*Franelas Sublimadas*, *Tejidos a Crochet*, *Llaveros 3D*, *Agendas*, *Accesorios*) y seleccionar variantes o tallas.
* **Carrito ligero y pedido a WhatsApp:** Cada producto tiene botón directo (*"Pedir ya"*) y opción de carrito (`localStorage`) que arma el mensaje completo y abre `https://wa.me/...` con el total estimado.
* **Panel de Administración (`/admin`):** Configurado con **Decap CMS** (`admin/index.html` y `admin/config.yml`) para que la clienta agregue, edite, pause o borre productos y actualice su número de WhatsApp sin tocar código.

---

## 2. ¿Cómo hacer que SOLO tu clienta pueda editar en Decap CMS?

Decap CMS se protege usando **Netlify Identity** en modo solo por invitación:

1. Sube esta carpeta a un repositorio en **GitHub** (recomendado: repositorio **privado**) y conéctalo en [app.netlify.com](https://app.netlify.com) (*Add new site → Import an existing project*).
2. En el panel de tu sitio en Netlify, ve a **Site configuration → Identity** y haz clic en **Enable Identity**.
3. En **Registration preferences**, haz clic en **Edit settings** y selecciona **Invite only** *(Solo por invitación)*. Esto bloquea cualquier registro público.
4. Baja hasta **Services → Git Gateway** y haz clic en **Enable Git Gateway**.
5. Ve a la pestaña **Identity** en el menú superior de Netlify, haz clic en **Invite users** e ingresa **únicamente el correo de tu clienta**.
6. Ella recibirá un correo de invitación para crear su contraseña. A partir de ahí, solo ella podrá iniciar sesión en `https://tusitio.netlify.app/admin/` (sin necesitar cuenta de GitHub).

---

## 3. ¿Dónde se suben las fotos? (No uses Google Drive)

**No subas las fotos a Google Drive** para enlazarlas en la web: los enlaces de Drive no están pensados para servir imágenes rápidas en tiendas online y suelen fallar o bloquearse.

Tienes dos formas correctas y gratuitas:

1. **Para tu clienta (desde `/admin`):** Cuando ella cree o edite un producto en `/admin`, el campo **"Foto del producto"** le permite subir la imagen directo desde su teléfono o computadora. Decap CMS guarda automáticamente la foto en la carpeta `assets/uploads/` del repositorio y Netlify la publica en segundos.
2. **Para ti (carga inicial):** Si ya tienes las fotos en la carpeta `Jono aventuras/Principal`, comprímelas a `.webp` o `.jpg` ligeros y colócalas dentro de `assets/uploads/` antes de subir el proyecto a GitHub (o súbelas luego una por una desde `/admin`).

---

## 4. ¿Cómo probarlo en tu computadora (local)?

1. Descomprime el archivo `.zip` y abre una terminal dentro de la carpeta del proyecto.
2. Dale permisos de ejecución (solo la primera vez) y ejecútalo:
   ```bash
   chmod +x dev.sh
   ./dev.sh
   ```
3. Se abrirá `http://localhost:8080` en tu navegador (puedes pasar otro puerto con `./dev.sh 3000`).
