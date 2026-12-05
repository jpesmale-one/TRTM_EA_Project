# PER-SYMBOL CONFIG - points are NOT portable across instruments

LOCKED DECISION (Jeff, 2026-12-05): **OPTION A** - keep the points-denominated
inputs and retune BY HAND per symbol. No code change. Revisit as percent-of-price
(option C) only if BTC becomes a regularly traded symbol rather than a test
instrument.

REJECTED ALTERNATIVES, with reasons, so this is not re-litigated:
- **B, spread-multiple inputs** (`Interval = N x current spread`): self-scaling,
  but the spread MOVES. Ladder spacing would drift mid-sequence unless a sampling
  rule is specified (at L1? rolling average?). The drift problem is worse than it
  first looks.
- **C, percent-of-price inputs**: the right permanent answer - portable, stable,
  no sampling ambiguity, smaller change than D. Deferred, not rejected.
- **D, ATR-based**: adapts to volatility, which is the real quantity of interest,
  but needs an indicator handle, warm-up, and a stale-ATR path. Too much machinery
  for a problem C mostly solves.

## WHY THIS IS NEEDED - THE MEASUREMENT

The same point count means wildly different things per instrument:

| | price | _Point | 300 pts as % of price |
|---|---|---|---|
| XAUUSD.s | ~3651 | 0.01 | 0.082% |
| BTCBCH | ~261 | 0.001 | 0.115% |
| BTCUST | ~44492 | 0.01 | 0.0067% |

300 points is a normal intraday move on gold and **12x smaller** on BTCUST.
Observed spreads make it worse:

| | typical spread | vs gold |
|---|---|---|
| XAUUSD.s | 50 pts | 1x |
| BTCBCH | 281 pts | 5.6x |
| BTCUST | 1640 pts | 32.8x |

EVIDENCE (b60 logs, 2026-12-05): with gold-sized inputs, BOTH BTC symbols had a
target NARROWER THAN ONE SPREAD, so a TP that hit still lost money:
- BTCBCH: TP 250 pts vs spread 281 pts = 0.89x. Net at 0.01 lots: **-$0.05**
- BTCUST: TP 200 pts vs spread 1640 pts = 0.12x. Net at 0.01 lots: **-$0.14**

And the recovery engine NEVER RAN on either symbol - MaxSpread 80 forfeited it
every time (`spread 281 > max 80`, `spread 1640 > max 80`).

## THE RATIOS TO PRESERVE (derived from the gold config that works)

    Interval   = 6x  typical spread
    Initial TP = 2x  interval  (= 12x spread)
    MaxSpread  = 1.6x typical spread
    MaxDeviation = 0.3x typical spread

## THE TABLE - scale by (symbol spread / gold's 50 pts)

| Input (dialog label) | XAUUSD.s | BTCBCH | BTCUST |
|---|---|---|---|
| Recovery Interval (points) | 300 | **1700** | **10000** |
| Initial Trade Profit (points) | 600 | **3400** | **19500** |
| Recovery Avg TP Target (points) | 200 | **1100** | **6500** |
| Max Spread (points) | 80 | **450** | **2600** |
| Max Deviation (points) | 15 | **80** | **500** |
| BE Trigger (points) | 100 | 550 | 3300 |
| BE Offset (points) | 30 | 170 | 1000 |
| Trailing Distance (points) | 100 | 550 | 3300 |
| Min Step to Update SL (points) | 10 | 60 | 350 |

All these inputs are `int` with no upper bound, so 19500 and 2600 enter fine.

### THE FIRST FIVE ROWS ARE THE ONES THAT GATE BEHAVIOUR
Recovery Interval, Initial TP, Recovery Avg TP, Max Spread, Max Deviation.
BE/trailing rows are inert while those engines are disabled.

### *** MAX DEVIATION IS A TRAP - DO NOT LEAVE IT AT 15 ON BTC ***
It is a slippage guard on recovery entries. The b60 BTCUST log shows a **250-pt
fill slip** on a close. At 15 pts it would refuse recovery entries for exactly
the same reason MaxSpread did - and that failure is easy to misread as a
recovery-engine bug. This was nearly missed when scaling only the obvious rows.

### *** DO NOT COPY THE TIER ROWS FROM A SPREAD-SCALED TABLE ***
`Tier 1 Min Profit` and `Tier 3 Min sliced margin` are **points PER LOT compared
against money**, so they scale by mpp, not by spread:

    gold   mpp ~$1.00/pt/lot
    BTCBCH mpp ~$0.17/pt/lot   -> ~5.9x more points for the same money
    BTCUST mpp ~$0.01/pt/lot   -> ~100x more points for the same money

They are OFF in the test config. If the tiers are ever enabled on BTC, size them
from mpp. A spread-scaled value would be wrong.

## CAVEATS THAT MATTER

1. **MaxSpread is a GUARD, not a target.** Raising it to 2600 does not improve
   BTCUST - it just stops refusing. The 1640-pt spread is still real and still
   paid on every fill. It is only the right call ALONGSIDE targets big enough
   that a spread that size is a tolerable fraction of them.
2. **Spreads here are SAMPLES, not constants.** 281 and 1640 are single
   observations from 2026-12-05. Re-measure before trusting them; this broker's
   stops level is already known to be dynamic (XAUUSD.s sampled 20-100 pts).
3. **A kill-detach reverts inputs to SOURCE DEFAULTS**, which are gold-sized
   (Interval 300 / InitialTP 300 / AvgTP 200 / MaxSpread 80). After any hard kill
   on a BTC chart, RE-ENTER these values before trading. This is the main ongoing
   cost of option A.
4. **The 1:1 ratio trap.** BTCUST was run at InitialTP 300 / Interval 300 - the
   target as far away as the rescue. The ladder is a RESCUE mechanism and should
   engage while the drawdown is small, so Initial TP should be ~2x the interval.
   A 1:1 setting makes the outcome a coin flip on direction.
5. **BTCBCH produces genuine ASYNCHRONOUS fills**, which XAUUSD.s never has. That
   is what made E10 G-4 verifiable. Keep it in the rotation for G-group rows even
   though its geometry is awkward.
