# Protocol for lob-engine
Pre-registered on 11/28/2026, before any ITCH file was opened.
Amendments are appended at the end, dated, with their reason; the text above is never edited.

## 1. Data
- Source: Nasdaq TotalView-ITCH 5.0 sample files (emi.nasdaq.com/ITCH/Nasdaq ITCH/).
- Calibration and evaluation days share one tick-size and access-fee regime.

## 2. Instrument selection rule
- Large tick: <criterion>, measured on <day>.  Small tick: <criterion>, measured on <day>.

## 3. Simulator assumptions
- H1–H5 (as in the project plan).
- Pessimistic and optimistic queue rules: defined in a dated amendment before step 7, before any P&L.

## 4. Strategies, parameters, metrics
- To be determined

## 5. Trial accounting
Every configuration run, including abandoned ones, will be logged.

## Amendments

### Amendment 1 — 2026-11-8 (before any data download)

- **Development file:** `03272019.NASDAQ_ITCH50.gz`, reserved exclusively for Steps 3–5 (parser, order book reconstruction, and independent count verification against Jansen's parser). No statistic computed on this file is used for ticker selection or calibration.
- **Calibration period:** `S120825` to `S121225` (5 consecutive sessions, 2025-12-08 to 2025-12-12).
- **Evaluation period (out-of-sample, read once):** `S121625` to `S121825` (3 sessions, 2025-12-16 to 2025-12-18), under the same market regime as calibration.
- **Excluded files:**
    - `2019`–`2021` files (except `03272019` for development): different tick-size and fee regime.
    - `S112825`: day after Thanksgiving (likely shortened session, to be verified).
    - `S061226`: different tick-size assignment period (Q1 calculation applies May 1–Oct 31; Q3 calculation applies Nov 1–Apr 30; June 2026 and December 2025 fall in different periods).
    - `itch50_05_15` / `itch50_05_18`: ambiguous date in filename.
- **Format condition:** if the `MMDDYY` filename convention or the binary format of the `S*` files proves incorrect upon inspection, a dated amendment will be committed before Step 6.
- **Ticker selection rule:** median quoted spread in ticks computed exclusively on the first calibration session (`S120825`) among stocks exceeding `[seuil d'activité, ex. daily share volume / message count]`:
    - **Large-tick group:** median spread = 1 tick.
    - **Small-tick group:** median spread ≥ 3 ticks.
    - *Open point to verify against the ITCH 5.0 spec before Step 6:* determination of the December 2025 tick size per stock (Stock Directory message vs. observed price grid).
- **Hypotheses (H1–H5):**
    - **H1:** `the market does not react to our orders`
    - **H2:** `our executions do not move the price`
    - **H3:** `latency between the decision and order arrival, as a parameter`
    - **H4:** `fees and rebates, as parameters (actual fee schedule to be verified)`
    - **H5:** `handling of trades involving hidden orders, to be specified`
- **Strategies, parameters, P&L decomposition & markout horizons (Steps 7–9):** `Avellaneda and Stoikov`.
- **Experiment & trial log:** all calibration and evaluation trials will be logged in `TRIALS.md` (ou `DEVLOG.md`).

### Amendment 2 — 2026-11-29 (development file checksum)

- `03272019.NASDAQ_ITCH50.gz` downloaded into `~/data/itch` (outside the repository), MD5 verified against Nasdaq checksum.
- - **SHA-256:** `7997025b9e09dd6c2ecb0bfa48a856197e6e800711ab67367ee0f2ab724b9ba8`
