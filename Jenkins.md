# Jenkins — Freestyle Job (Minimal)

1. **New Item** → Name: `simple-build` → **Freestyle project** → OK.
2. **Build Triggers** → Haken bei **Build periodically** → Schedule: `H/5 * * * *` (alle ~5 Minuten).
3. **Build** → **Execute shell** → Skript:
   ```bash
   echo "Build läuft"
   ```
4. Speichern → **Build Now**.
