# Israeli Tax Refund Filing Skill

An AI agent skill (`SKILL.md`) for checking eligibility, calculating, simulating, preparing, and filing an Israeli salaried employee's annual income tax refund (Form 135 / online Form 1301) on the Israel Tax Authority (`רשות המסים`) portal — safely and read-only-first.

## What it covers

1. **Document Collection Checklist (per tax year, up to 6 years back):** Forms 106, Bituach Leumi annual certificates (taxable vs. tax-exempt benefits), bank & broker Forms 867 (`867`, `867 א+ב`, `867 ג`), Sec. 46 donations, bank account ownership proof, and prior assessments.
2. **Deterministic Viability Check:** Compute each year independently before touching the portal, with a clear decision matrix (**File**, **Skip**, or **DO NOT FILE** for dual-primary-employer tax-owed traps).
3. **Official Anonymous Simulator Verification:** Cross-check calculations on `secapp.taxes.gov.il/shSimulatorMas/DochSchirimXX.aspx` using exact numbered fields (`158`, `194`, `042`, `045`, `244`, `248`, `078`, `043`).
4. **Personal Area & Refund File (`תיק 91`):** Secure sign-in handoff and **Approval Gate #1** before opening a refund file.
5. **Online Form 1301 (Form 135 flow) & Annexes:** Tab-by-tab draft preparation with frequent saves (`שמירה`), bank-change handling, Annex G (Form 1322 securities capital gains), Annex D (Form 1324 foreign dividends/income), PDF uploads, and whole-form validation (`בדיקת טופס`).
6. **Final Approval Gate & Two-Step Submission:** **Approval Gate #2** before clicking `שידור` and completing `הגשה מקוונת`, plus archiving submission proof.

## Hard safety & privacy rules baked in

- **Never submits without explicit user approval** (two mandatory gates: opening `תיק 91`, and final `שידור` / `הגשה מקוונת`).
- **Never exposes sensitive identifiers in chat or public files** (no Israeli ID numbers, bank account numbers, passwords, or OTP codes).
- **Evaluates every tax year independently** so salaried employees without a filing obligation never file a year that would create tax owed.

## Install

### macOS / Linux / Git Bash
```bash
git clone https://github.com/DotanVG/israeli-tax-refund-filing-skill.git
cd israeli-tax-refund-filing-skill
./install.sh          # user-level (~/.claude/skills)
./install.sh --project # project-level (./.claude/skills)
```

### Windows (PowerShell)
```powershell
git clone https://github.com/DotanVG/israeli-tax-refund-filing-skill.git
cd israeli-tax-refund-filing-skill
.\install.ps1          # user-level ($HOME\.claude\skills)
.\install.ps1 -Project # project-level (.\.claude\skills)
```

### Other AI agents (Cursor, Codex, Grok Bot, etc.)
Copy the `israeli-tax-refund-filing/` folder into your agent's skills directory.

## Disclaimer

This skill is an operational workflow guide for preparing and filing through the official Israel Tax Authority portal. It is not legal, accounting, or tax advice. Always verify your numbers against the official Tax Authority simulator and your own documents before submitting.

## License

MIT — see [LICENSE](LICENSE).
