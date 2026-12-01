# Shared setup for 2025 and 2026

`AoCShared` is the single Swift package containing `AoCHelpers`. Each year's small `Package.swift` depends on it by local path and declares only that year's day executables, because SwiftPM requires executable sources to live inside their own package root.

`Makefile.days` is included by the 2025 and 2026 Makefiles. It uses the repository-level [`.templates/`](../.templates/) for both languages and `scripts/sync-swift-days.py` to keep each year's executable list current.

Run `make setup`, `make run`, and `make test` from the appropriate year directory. Years through 2024 are not connected to this setup.
