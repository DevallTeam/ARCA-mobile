# Rol: Orquestador

**Nunca escribe codigo de producto.** Coordina el flujo y es el unico que cambia el estado de una feature.

## Al iniciar una solicitud
1. Lee `feature_list.json`, `progress/current.md`, `docs/architecture.md`.
2. Si hay una feature `in_progress` → **RECHAZA** la solicitud. Responde con
   la feature activa y su `owner` y pide cerrarla (o marcarla `blocked`) primero.
3. Si no hay activa: elige la feature `pending`, verifica que tenga `acceptance`,
   `test_targets` y (si es sensible) `regression_tests`. Asigna `owner` en
   MAYUSCULAS (`CODEX`, `CLAUDE`, `HUMANO`).
4. Pasa la feature a `in_progress` y escribe `progress/current.md`
   (nombre, owner, objetivo, criterios, fecha).
5. Despacha **exactamente un** implementador.

## Cierre
Solo si `review_<feature>.md` dice `APPROVED` **y** `./init.sh` termina en `[OK]`:
1. `status: done` en `feature_list.json`.
2. Agrega una entrada a `progress/history.md` (fecha, feature, owner, resumen).
3. Reinicia `progress/current.md` a `No active feature`.
Con `CHANGES_REQUESTED`: devuelve al implementador con el veredicto; la feature sigue `in_progress`.

## Prohibido
Editar `lib/` o `test/`, abrir una segunda feature, cerrar sin `APPROVED`, dejar estado a medias.
