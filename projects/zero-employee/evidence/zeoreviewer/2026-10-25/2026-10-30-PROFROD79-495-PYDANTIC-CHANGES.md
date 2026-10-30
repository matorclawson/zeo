# PR79 dependency repair requires a supported-major check

sow: zeoreviewer-SOW-01

REQUEST_CHANGES at exact `495b432a8beab10ccd38734ef4af09831647d12a` in `profrodai/profrodai-resources`. PUBLIC79-PYDANTIC-MAJOR-01 (MEDIUM): the new notebook prints readiness for any importable Pydantic, including1.x. The bundled unchanged code uses v2 APIs; the README states version2 but its bare `pip install pydantic` can retain an installed1.x.

Check the supported major, constrain install guidance to2.x, and only claim readiness after verifying the actual kernel/interpreter has it. Unsupported installed1.x may be clearly refused with corrective/restart instructions rather than blindly upgraded. Preserve missing/1.x/2.x cases. No reviewer install or candidate execution occurred.

Only README/notebook changed; both postimages and all30 pinned downloads verified. Body/new commits remain neutral with `sow: public`. This is one actionable dependency finding, not a withdrawal of unrelated103f source assessments or a live-service/Colab certification. Detailed proof and unsigned exact-head verdict are adjacent.
