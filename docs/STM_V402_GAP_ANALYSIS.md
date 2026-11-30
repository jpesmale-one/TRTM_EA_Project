
# STM PRO v4.02 vs TRTM b56 - GAP ANALYSIS

STATUS: DRAFT rev 0, 2026-11-30. FOR JEFF'S REVIEW. No decisions locked, no code planned.
SOURCE: docs/STM_Pro_v4.02_Logs.txt - MetaTester 5, 7237 lines, run 2026-11-30 09:15.
  Expert: Shadow Trade Manager.ex5 (PRO v4.02), XAUUSD.sc M5
  Period: 2026.11.11 00:00 -> 2026.11.27 00:00, 10000 USD initial, leverage 1:1000
  Magic auto-assigned 100001. License verified at init.
JEFF (2026-11-30): "this is the latest version of STM the EA we are trying to replicate. This
  was the new version and I run it on the tester for us to look at the new functionalities and
  align our existing TRTM functions to STM."

READ THIS FIRST: a tester log shows what the EA DID under ONE configuration. It does not show
what the EA CAN do. Every "STM does not have X" below means "X did not appear in this run" -
and where an input was set to 0 or false, that is a CONFIG fact, not a CAPABILITY fact. Each
row states which it is.

## THE HEADLINE - TRTM'S DEEPEST MONEY DECISION IS CONFIRMED CORRECT

*** STM v4.02 PRICES ITS BASKET TP ON THE LOT-WEIGHTED VWAP, NOT THE SIMPLE MEAN. ***
RECOMPUTED TO THE CENT FROM THE LOG, TWO INDEPENDENT CASES:

  Case 1 - 2 positions, STM announced TP 4038.88
    entries: #6 buy 0.1 @ 4041.99, #7 buy 0.2 @ 4034.33
    VWAP   = (4041.99*0.1 + 4034.33*0.2) / 0.3 = 4036.88333
    simple = (4041.99 + 4034.33) / 2           = 4038.16000
    VWAP   + 200 pts (2.00) = 4038.8833  -> MATCHES 4038.88
    simple + 200 pts (2.00) = 4040.1600  -> REJECTED

  Case 2 - 3 positions, STM announced TP 4034.21
    + entry #8 buy 0.3 @ 4027.53
    VWAP   = 4032.20667 + 2.00 = 4034.2067  -> MATCHES 4034.21
    simple = 4034.61667 + 2.00 = 4036.6167  -> REJECTED

TRTM's E1 (Gate 2, sealed 2026-07-23) made the lot-weighted VWAP the single money basis,
replacing a simple mean. *** THAT DECISION IS NOW INDEPENDENTLY CONFIRMED AGAINST THE EA TRTM
REPLICATES. *** E4/C-1 routed BE, trail and TP through one shared helper on the same basis, so
the agreement is structural rather than coincidental. NOTHING TO ALIGN - this is a PASS.

Note the units: XAUUSD point = 0.01, so InpRecoveryTakeProfitPoints = 200 is 2.00 in price.
Same points-only convention TRTM uses. No pips anywhere in the STM log either.

## WHAT STM HAS THAT TRTM DOES NOT - THE REAL GAPS

### GAP 1 - CONTINUOUS SCALP LOOP  *** THE BIGGEST FUNCTIONAL GAP ***
STM inputs:
  InpEnableContinuousEntries=true   InpMaxContinuousCycles=5
  InpContinuousDisarmTradeLevel=2   InpContinuousBarClose=true
  InpContinuousTimeframe=1          InpContinuousTrendCheck=true

OBSERVED LIFECYCLE, all four states present in the log:
  "Continuous Scalp Loop is ACTIVE (Max Cycles: 5, Bar Close: True [PERIOD_M1], Trend Check: True)"
  "Scalp TP hit (+$0.30). Armed Cycle 1/5"            (16 occurrences)
  "Continuous Scalp: Executing Cycle #1 BUY market order."  (15)
  "Continuous Scalp: Max consecutive cycles (5) reached. Loop completed."
  "Continuous Scalp: BUY streak paused (Opposing bar close). Loop disarmed."
  "Continuous Scalp: Closed from recovery basket (Trades: 1/2/3). Loop remains disarmed."  (13)

WHAT IT DOES: after a WINNING single-position TP, STM re-enters the SAME direction on the next
bar close, up to N cycles, as long as the trend check agrees. It DISARMS when the basket grows
past InpContinuousDisarmTradeLevel (observed: "Closed from recovery basket (Trades: 2)" leaves
the loop disarmed), and PAUSES on an opposing bar close.

Observed first cycle, verifying the mechanism end to end:
  01:21:15  buy 0.1 @ 4034.89  tp 4037.89    (= entry + 300 pts, InpInitialTakeProfitPoints)
  01:52:41  take profit triggered, +$0.30
  01:53:00  Cycle #1 BUY @ 4038.06  tp 4041.06
  02:13:27  TP, +$0.30 -> Armed Cycle 2/5
  ... through Cycle 5, then "Max consecutive cycles (5) reached"

TRTM EQUIVALENT: *** NONE. *** TRTM opens L1 by button or adopts an existing position. It has
no concept of automatically re-entering after a win. This is a NEW BEHAVIOUR, not a variation
on an existing one.
RECOMMENDATION: this is the one gap worth a full staged-delivery stage of its own. It touches
entry, not exits - so it is ADDITIVE to everything TRTM has sealed, which makes it unusually
safe to build. Needs Jeff's decision on whether TRTM should have it at all.

### GAP 2 - SMART DRAWDOWN REDUCTION (PARTIAL CLOSE), THREE TIERS
STM inputs:
  InpEnableSmartDDR=true  InpDDR_ActivationMode=0
  InpDDR_DrawdownPercent=5.0   InpDDR_DrawdownMoney=100.0   InpDDR_CheckSpreadFilter=false
  PC1: InpEnablePartialClose1=true  MinTrades=4  MinProfitPoints=150
  PC2: InpEnablePartialClose2=true  MinTrades=4  ProfitPercent=1.0
  PC3: InpEnablePartialClose3=true  MinTrades=4  MinLots=0.02  MinProfitPoints=200
       InpPC3_ClosePercent=50.0

OBSERVED: Tier 1 (6 completions) and Tier 3 (31 completions). *** TIER 2 NEVER FIRED IN THIS
RUN *** - its ProfitPercent=1.0 condition was presumably never met. CAPABILITY UNKNOWN, not
absent.
  Tier 1 pattern: "DDR Tier 1: Anchor #62 closed."           -> anchor closed in FULL, then the
                   newest/largest leg closed too (observed: 0.02 anchor + 1.3 lot leg together)
  Tier 3 pattern: "DDR Tier 3: Anchor #62 partially closed (0.05 Lots)." -> PARTIAL close of
                   the anchor only, matching InpPC3_ClosePercent=50.0
  Both end with "Drawdown Reduction (Tier N) completed."

TRTM EQUIVALENT: TRTM HAS A TIER 3 SLICE - AdoptUntrackedLevel's sibling path calls
ReleaseManualExits("Tier 3 sliced L%d by %.2f lot") at :1876, and STAGE9 docs cover Tier 1/2/3
drawdown reduction. *** THIS IS A PARTIAL MATCH THAT NEEDS A PROPER SIDE-BY-SIDE. *** The
TRTM tier numbering and trigger conditions were derived from an EARLIER STM version. v4.02's
PC1/PC2/PC3 inputs are explicit about MinTrades, MinProfitPoints, ProfitPercent, MinLots and
ClosePercent - TRTM's equivalents must be checked input by input, not assumed to still agree.
RECOMMENDATION: highest-value ALIGNMENT item (as opposed to new-feature item). A row-by-row
comparison of TRTM's Tier 1/2/3 conditions against these nine inputs.

### GAP 3 - AUTO-ADJUST SYMBOL PROFILE
  "Auto-Adjust: Symbol profile loaded for XAUUSD.sc. Interval set to 500 pts."
STM overrode its own InpRecoveryPointInterval (200) with a per-symbol profile value (500).
TRTM EQUIVALENT: NONE. TRTM normalises per symbol via _Point but carries no symbol profile
table and no auto-override of a configured interval.
NOTE A RISK HERE: an EA silently overriding a trader's configured input is exactly the class of
silence that cost E9-R4 five hours. If TRTM adopts this, the override MUST be logged at init
with both values - which STM does do, to its credit.

### GAP 4 - STRUCTURED ERROR / WARNING CODES
  "[STM PRO WARNING] W-202: Cannot place initial trade. Position already active."
  "[STM PRO WARNING] W-510: Failed to close anchor #62 (market closed)"
  "[STM PRO ERROR] E-324: Recovery trade failed (Code: 10018 - market closed)"
STM tags every diagnostic with a stable code. TRTM logs are prose-only.
RECOMMENDATION: ADOPT THE IDEA, CHEAPLY. A stable code per condition makes absence-checking a
matrix row trivial ("search for W-510") instead of a prose-matching exercise. This project's
verification method is built on searching logs for exact strings - codes would strengthen it
directly. Low risk, no behaviour change.

### GAP 5 - PENDING ORDER DISTANCE / MANUAL-MOBILE PICKUP
  InpPendingOrderDistance=200     InpPickupMobileTrades=false
TRTM has P8 pending-order cancellation and MMT untagged adoption, so the CONCEPTS exist. The
mobile-pickup toggle was FALSE in this run, so nothing is observable. CONFIG FACT, NOT A GAP -
flagged only so it is not mistaken for one later.

### GAP 6 - STRATEGY PRESET / LICENSING / GUI SCALING
  InpStrategyPreset=0  InpLicensingBaseUrl=...  InpGuiScale=0  InpGuiFontSize=15
  InpMacOSCompatibility=0
Commercial-product scaffolding (license verification, presets, GUI scaling, macOS compat).
NOT FUNCTIONAL GAPS for TRTM's purpose. Listed for completeness so the inventory is honest.

## WHAT TRTM HAS THAT STM v4.02 DOES NOT

T-1  *** THE DD LOSS CAP (D11/D15/D20). *** STM's InpEnableDDAutoclose=false, InpMaxDDMoney=0,
     InpMaxDDPercent=0 in this run - so capability is UNKNOWN from this log. But TRTM's cap is
     priced on LIVE legs with a deadband and a tighter-of-the-two SL rule, which is a deeper
     mechanism than a simple autoclose toggle. NOTHING TO ALIGN unless Jeff wants STM's variant.

T-2  *** MANUAL EXIT CLASSIFICATION (b24/b52/D16). *** STM announces "Synchronizing basket TP
     and Average SL" on every recovery add - it ASSERTS its own values. There is NO evidence in
     7237 lines of STM detecting, adopting, refusing or releasing a TRADER's hand edit. TRTM's
     whole E9 arc - manual TP/SL ownership, release on structural change, the D16 rule Jeff
     designed - HAS NO STM COUNTERPART VISIBLE HERE.
     THIS IS TRTM AHEAD, NOT BEHIND. Do not "align" it away.

T-3  BACKOFF ON A FAILED MODIFY/CLOSE. *** STM FLOODED: 180 identical W-510 retries in 22
     seconds (01:00:37 -> 01:00:59), each one a fresh "Tier 1 triggered" + failed close, with no
     backoff and no dedupe. *** That is 186 Tier-1 triggers against 6 completions.
     TRTM ALREADY SOLVES THIS: g_nextModifyTry sets a 5s backoff on failure (:2525),
     g_modifyFails escalates to an Alert at 10 consecutive failures, and AlreadyLogged() dedupes
     repeated notices (the E9-R3-A rule: the dedupe key must contain no drifting value).
     *** TRTM IS AHEAD HERE AND THE LOG PROVES IT. This is a defect in STM v4.02, not a feature
     to replicate. Worth knowing if Jeff reports STM "spamming the journal". ***

T-4  THE SIX-GATE AUDIT TRAIL. Not a runtime feature. No action.

## THINGS IN THIS LOG THAT ARE STM DEFECTS, NOT FEATURES

X-1  The W-510 flood above. 180 retries, no backoff. See T-3.
X-2  "Synchronizing basket TP and Average SL..." fires 109 times while InpStopLossPoints=0 and
     InpRecoveryStopLossPoints=0, and ZERO orders in the entire log carry an `sl:` field
     (verified: grep -c " sl: " = 0). *** THE MESSAGE ANNOUNCES WORK IT IS NOT DOING. ***
     TRTM has been bitten by exactly this - b56/E9-R3-B existed because the dashboard showed a
     stop value that was not the stop in charge. DO NOT COPY THIS WORDING PATTERN.
X-3  Tier 1 "triggered" 186 times, "completed" 6 times. The trigger is logged before the action
     is attempted, so a failure leaves a trigger with no resolution. TRTM's convention (log the
     outcome, name what is true) is better. Do not align to this.

## WHAT I COULD NOT DETERMINE FROM THIS LOG - STATED, NOT GUESSED

U-1  Tier 2 DDR behaviour. Never fired. Needs a run where ProfitPercent 1.0 is reachable.
U-2  STM's SL behaviour of any kind. Both SL inputs were 0. "Average SL" is announced but never
     placed. A run with InpStopLossPoints > 0 is needed before any SL alignment claim.
U-3  BE and trailing. InpEnableBreakEven=false, InpEnableTrailingStop=false. Inputs exist
     (trigger, points-to-add, mode, start, dist, step, bar-close, timeframe) and the mode/step
     inputs suggest a RATCHET like TRTM's, but NOTHING IS OBSERVABLE. No claim either way.
U-4  SELL-side behaviour. Every trade in the log is a BUY. The DDR messages all say "for BUY
     basket". Direction symmetry is UNVERIFIED - and TRTM has just been bitten by a
     direction-dependent defect (the BUY-only RISK message, b57/E-3c), so this is a real gap in
     the evidence, not a formality.
U-5  InpStrategyPreset=0 - what the non-zero presets change. Unknown.
U-6  Whether STM honours a trader's hand edit at all (see T-2). Absence in one run is not proof.

## RECOMMENDED SEQUENCING - MY VIEW, NOT A DECISION

1. FINISH b57 FIRST. It is planned, scoped and one re-seal from building. Opening a second
   workstream on top of an unsealed build is how a project loses its audit trail.
2. Then R4's D-1 / A-3. Still the highest SAFETY item in the project, unrelated to STM.
3. Then GAP 2 (DDR tier alignment) - it is ALIGNMENT of something TRTM already has, so it is
   bounded, verifiable against this log, and does not need new architecture.
4. Then GAP 4 (error codes) - cheap, and it makes every future matrix easier to verify.
5. GAP 1 (Continuous Scalp Loop) LAST, and only on Jeff's explicit decision that TRTM should
   have it. It is the largest and the only one that adds a new entry path.
6. Before GAP 2 or GAP 1, ask Jeff for a tester run with SL, BE and trailing ENABLED and at
   least one SELL sequence. U-1 through U-4 are all blocked on evidence this run cannot give.
