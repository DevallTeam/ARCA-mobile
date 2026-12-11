# Review: bootstrap_harness

Revisor: CLAUDE (auto-revision de bootstrap; HUMANO debe ratificar).

- Acceptance 1: `./init.sh` ejecutado por el revisor -> `[OK]`.
- Acceptance 2: `selftest_harness.py` -> baseline verde y 10 casos negativos fallan (2 in_progress, owner minuscula, sensible sin regression_tests, domain->dio, data->presentation, feature->feature, archivo largo, endpoint sin documentar, prod http, secreto).
- Acceptance 3: `AGENTS.md` cubre lectura inicial, prohibiciones y cierre.
- Acceptance 4: lockfile sincronizado (`--enforce-lockfile`).
- Arquitectura, seguridad, docs y errores: sin hallazgos.
- Limitacion: sin escaner de CVEs de dependencias; no se verifico que riverpod_lint reporte reglas (analyze limpio).

APPROVED
