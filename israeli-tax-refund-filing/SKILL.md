---
name: Israeli Tax Refund Filing
description: >-
  Use when checking eligibility, calculating, simulating, preparing, or filing
  an Israeli salaried income tax refund (Form 135 / online Form 1301) on the
  Israel Tax Authority portal.
---
# Israeli Salaried Income Tax Refund Filing (Form 135 / Online Form 1301)

End-to-end, read-only-first workflow for checking, calculating, simulating, preparing, and filing an Israeli salaried employee's annual income tax refund (up to 6 tax years back) with the Israel Tax Authority (`רשות המסים`).

## Hard Safety & Privacy Rules
1. **Never submit without explicit user approval.** Two separate approval gates are mandatory:
   - **Gate 1:** Before submitting `"פתיחת תיק להחזר מס"` (`תיק 91`).
   - **Gate 2:** Before clicking `"שידור"` / `"הגשה מקוונת"` on the validated Form 1301/135.
2. **Never put sensitive identifiers in chat or public files:** no Israeli ID numbers (`ת.ז.`), bank account numbers, passwords, or OTP codes in messages, reports, or screenshots shared in chat.
3. **Evaluate every tax year independently.** Salaried employees without a statutory filing obligation should **only** file years with a verified net refund — **never** file a year that results in tax owed.

---

## Phase 1 — Document Collection Checklist (Per Tax Year)
Gather official PDFs for each year under review (up to 6 years back; note the Dec 31 statutory cutoff for the oldest eligible year):
1. **All employer Forms 106 (`טופס 106`)** for the tax year.
2. **Bituach Leumi (`ביטוח לאומי`) annual tax certificates:**
   - **Taxable benefits** (e.g., unemployment / `דמי אבטלה`, maternity, reserve duty) — include in taxable income (`194`) and tax withheld (`042`).
   - **Tax-exempt benefits** (e.g., permanent work-disability pension / `קצבת נכות מעבודה` exempt under Sec. 9(6)) — verify exemption and **exclude** from taxable income.
   - **Employment-periods confirmation (`אישור תקופות עיסוק והכנסות`)** — cross-check to ensure no employer or 106 is missing.
3. **Bank & broker Forms 867 (`אישור ניכוי מס במקור`):**
   - `867` (deposit/savings interest, e.g., 15% nominal in `078` / `043`).
   - `867 א+ב` (traded securities capital gains/losses @ 25%: turnover, gain, offsettable loss, tax withheld).
   - `867 ג` (foreign dividends/interest @ 25% and foreign tax credit).
   - Check **all** active bank and investment accounts.
4. **Sec. 46 charitable donations (`קוביית התרומות`):** check the Tax Authority Personal Area (`תרומות`) plus any non-digital receipts (35% credit above the statutory annual minimum).
5. **Bank account ownership proof (`אישור ניהול חשבון`):** required if no bank account is on file or if the bank/branch/account changed since the last filing.
6. **Prior assessments (`הודעות שומה`):** confirm which earlier years are already filed and whether any carry-forward capital losses exist.

---

## Phase 2 — Deterministic Viability Check (What to File vs. Skip)
Before touching the Tax Authority portal, compute each year deterministically (e.g., with a Python script) using that year's official Israel Tax Authority:
- Income tax brackets (`מדרגות מס`)
- Credit point value (`שווי נקודת זיכוי`, e.g., 2.25 for a male Israeli resident, 2.75 for female, plus any age/degree/child credits)
- Sec. 45א employee pension credit cap (`7%` of insured salary up to the annual statutory ceiling, giving a `35%` credit)

### Decision Matrix
- **File (Net Refund):** Partial-year employment, unemployment/unpaid leave, employer switch with over-withholding (e.g., ~47% withheld without `תיאום מס`), unclaimed Sec. 46 donations, or capital-loss offsets across accounts/years.
- **Skip (₪0 / Negligible):** Single full-year employer where payroll withholding already matches annual tax.
- **DO NOT FILE (Tax-Owed Trap):** Two employers overlapping in the same month (or same year) where **both** treated the employee as a primary employer (`עבודה יחידה`) and both applied low brackets + credit points. Without a filing obligation, submitting that year creates an avoidable tax debt.

---

## Phase 3 — Official Anonymous Simulator Verification
For every year that looks worthwhile, verify the exact number on the official anonymous Tax Authority simulator **before** opening a tax file:
- URL pattern: `https://secapp.taxes.gov.il/shSimulatorMas/DochSchirimXX.aspx` (replace `XX` with the 2-digit tax year, e.g., `24` for 2024).
- Required personal inputs: marital status (`מצב משפחתי`), gender, **birth year AND birth month** (`שנת לידה` + `חודש`), Israeli residency.
- Core field mapping:
  - `158` — Total salary from all Forms 106
  - `194` — Taxable Bituach Leumi benefits (e.g., unemployment)
  - `042` — Total tax withheld from salary + BTL benefits
  - `045` — Employee pension deposits (Sec. 45א)
  - `244` — Insured salary (`הכנסה מבוטחת`)
  - `248` — Employer pension deposits (if shown)
  - `078` / `043` — 15% deposit interest and tax withheld
- Confirm the simulator output matches your deterministic calculation. Save a screenshot of the result. (Note: simulator shows principal only; the Tax Authority automatically adds Sec. 159א indexation + 4% annual interest from Jan 1 following the tax year.)

---

## Phase 4 — Personal Area Sign-In & Opening a Refund File (`תיק 91`)
1. Open the Israel Tax Authority Personal Area (`https://secapp.taxes.gov.il/logon/LogonPoint/tmindex.html`). Have the user sign in securely (Secure Form or screen handoff — never collect credentials in plain chat).
2. Click **`תרומות`** first to verify whether any Sec. 46 digital donations exist for the target year.
3. Click **`החזר מס`** → opens the **פתיחת תיק להחזר מס (`תיק 91`)** 3-step wizard (`srbksOpentik`).
4. Verify personal details, select **ONLY** the worthwhile year(s), and stop on the summary screen (`summary_91`).
5. **Approval Gate #1:** Summarize the pre-filled details and selected year(s) for the user and wait for explicit approval before ticking the declaration box and clicking **`שידור`**.

---

## Phase 5 — Online Form 1301 (Form 135 Yellow-Highlighted Flow) & Annexes
From the `finish_91` confirmation screen, follow **`הדו"ח השנתי המקוון`** to `https://secapp.taxes.gov.il/shdochshana1301/frmMenu.aspx`:
- Enter the 9-digit `מספר תיק` (taxpayer ID), select the tax year, and choose **`הזנת דו"ח שנתי מלא ליחיד (טופס 1301) כולל מסמכים והגשה מקוונת`**.
- The portal highlights Form 135 refund-relevant fields in yellow.

### Step-by-Step Draft Preparation (Save Frequently with `שמירה`, NEVER Click `שידור` Yet)
1. **Tab 1 — `פרטים אישיים`:**
   - Keep verified locked fields (marital status, birth date, residency). Fill mobile phone, email, employer name(s), and bank account-holder name.
   - **Check the bank account on file!** If the user's bank, branch, or account number changed (e.g., bank branch migration), tick **`יש לסמן אם שונה חשבון הבנק`**, enter the new bank/branch/account, and attach `אישור ניהול חשבון` in Step 6.
2. **Tab 2 — `פרטים כלליים`:**
   - Tick the refund-only box (`בקשה להחזר מס`).
   - Answer required yes/no declarations accurately.
   - Select **Yes** for **`רווח הון`** (if Form 867 א+ב has securities sales) and/or **`נספח ד'`** (if Form 867 ג has foreign dividends/income) — this unlocks the annex tabs.
3. **Tab 3 — `פירוט הכנסות`:**
   - Enter verified totals into their exact numbered boxes (`158`, `194`, `042`, `045`, `244`, `248`, `218`, `078`, `043`).
   - If reporting securities capital gains / foreign dividends, ensure `256` (sales turnover), `040` (capital-gains tax withheld), and `141`/`290` (foreign dividend / total foreign income) match the annexes.
   - Click **`שמירה`** (confirm `"הדו''ח נשמר בהצלחה – שמירה זמנית"`).
4. **Annex G — `רווח הון` (Form 1322, code 60 traded securities):**
   - Enter withholder/bank name, related-party = No (unless applicable), foreign asset flag if foreign stocks, 25% gain (`13`), current-year loss offset (`33`), sales turnover (`56`); verify auto-calculated net gain and click **`שמירה`**.
5. **Annex D — `נספח חו"ל` (Form 1324, foreign income):**
   - Enter foreign dividend @ 25% (`462`) via country wizard, foreign tax paid (`431`), total foreign income (`סה"כ הכנסות חו"ל`), and answer the prior-year foreign tax refund question (confirm any assumption with the user); click **`שמירה`**.
6. **Document Uploads (`העלאת מסמכים` → `מסמכים לדו"ח`):**
   - Upload every supporting PDF (all 106s, BTL certificate, all 867s, new bank account ownership proof if changed, and any paper Sec. 46 receipts). Confirm **`נקלט בהצלחה`** for each file.
7. **Whole-Form Validation (`בדיקת טופס`):**
   - Fix any mechanical cross-field mismatches reported by the validator, re-save, and re-run until the portal displays **`התקציר תקין ... ניתן להמשיך לשידור`** with zero errors.
   - Note: **`יש עילה לעכוב ההחזר`** is a routine flag when a bank account change is ticked (the tax clerk verifies the uploaded bank-ownership PDF before releasing funds).

---

## Phase 6 — Final Approval Gate & Two-Step Online Submission
1. **Approval Gate #2:** Present a concise, plain-language summary to the user (without ID or account numbers):
   - Tax Authority validation result, calculated tax vs. tax withheld, and expected principal refund
   - Key income/deduction/annex totals and any assumptions made
   - Bank branch/update status and full list of uploaded PDFs
2. **Submit ONLY after explicit user approval:**
   - Click **`שידור`** and confirm the declaration popup.
   - **Check for Step 2 (`הגשה מקוונת`):** If the portal requires an additional **`הגשה מקוונת לדו"ח ששודר עם מסמכים`** confirmation after `שידור`, complete it so the return + PDFs are fully filed online with no paper submission needed.
3. **Archive proof:** Save a screenshot of the final confirmation/barcode and download the submitted report PDF for the user's records.
