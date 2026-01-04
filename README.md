# 🧹 Script de Limpieza del Sistema (Arch/Basados en Arch)

Un script de Bash robusto y seguro diseñado para automatizar las tareas de limpieza y mantenimiento de sistemas basados en Arch Linux y Manjaro (usando `pacman`, `yay`/`paru`, y `journalctl`).

---

## 🚀 Características Principales

*   **Verificación de Seguridad de Paquetes Huérfanos:** Identifica y lista automáticamente paquetes huérfanos, pero aborta la eliminación si detecta paquetes instalados explícitamente, proporcionando instrucciones claras al usuario.
*   **Limpieza de Caché Inteligente:** Limpia la caché de `pacman` (usando `paccache -r`) y detecta y limpia la caché de gestores AUR (`yay` o `paru`).
*   **Limpieza de Logs:** Vacía los logs del sistema (`journalctl`) manteniendo solo los últimos 7 días.
*   **Gestión de Caché de Usuario:** Ofrece una opción segura para limpiar solo la caché de miniaturas o un borrado completo del directorio `~/.cache`.
*   **Colores Intuitivos:** Utiliza códigos de color ANSI para una salida de terminal clara:
    *   🟢 **Verde:** Éxito/Completado
    *   🟡 **Amarillo:** Advertencia/Omisión segura
    *   🔴 **Rojo:** Error/Abortado/Peligro
    *   🔵 **Cian/Azul:** Progreso
    *   🩵 **Cian:** Informativo

---

## ⚙️ Uso

1.  **Guarda el script:** Asegúrate de que el archivo se llame `system-cleanup.sh`.
2.  **Da permisos de ejecución:** Abre tu terminal y ejecuta:
    ```bash
    chmod +x system-cleanup.sh
    ```
3.  **Ejecuta el script:**
    ```bash
    ./system-cleanup.sh
    ```

El script te guiará a través del proceso y pedirá tu contraseña de `sudo` solo cuando sea necesario para las operaciones del sistema.

---

## ⚠️ Seguridad y Advertencias

*   **Lee antes de aceptar:** El script te pedirá confirmación antes de realizar acciones potencialmente destructivas, como la limpieza completa de `~/.cache/`.
*   **Pacman:** Las operaciones de `pacman` y `paccache` requieren privilegios de superusuario.

---

## 🛠️ Personalización

Siéntete libre de modificar las variables de color o añadir más pasos de limpieza según tus necesidades.

¡Mantén tu sistema Arch limpio y rápido! ✨
