# TESTER RUN SPEC - SL + BE + TRAILING + ONE SELL SEQUENCE
# Written for: Jeff, to run once in the MT5 Strategy Tester.
# Raised 2026-12-02, against build b59 (5bda2d2f298801cd, SEALED).
# Jeff's own sequencing note (2026-11-30) made this the next step:
#   "lets address 1 and 2 first then another tester logs for SL, BE, Trail
#    then 1 sell sequence. Then we'll take a look at Gap 1, 2, 4"
# and recorded that GAP 2 CANNOT BE ALIGNED WITHOUT IT.

## WHY THIS ONE RUN IS WORTH DOING CAREFULLY

Trailing and BE have NEVER been enabled in any b59 run. Not once. Every
sequence so far has had InpEnableBE = false and InpEnableTrailing = false,
so a whole third of the exit engine has no evidence behind it on the current
build.

ONE run, configured correctly, discharges FOUR separate debts:

  R7 E-1   `!g_state.trailingActive` on both the TP and SL detector branches
  R7 E-2   the g_manualDetectSkipOnce flag on a trail-arm release
  R7 E-3   BE/trailing interaction with manual exits
  R4 D-1   b54/D20 - 18 of 23 rows never verified, D-1 safety-critical
  b53 C-3  E-1 owed: a manual SL TIGHTER than the BE floor must be ADOPTED,
           and the message must name the FLOOR, not the boundary
  STM U-1..U-4  the STM comparison gaps that need SL/BE/trail + a SELL

Configured WRONGLY, it produces a page of geometry warnings and no
behaviour, and you will have spent the session for nothing. Hence the
arithmetic below - every threshold is taken from the code, with line
references, not from memory.

## THE ONE CONSTRAINT THAT DECIDES EVERYTHING

From ValidateInputs (:5890-5899), trailing arms at:

    activation = InpBEOffsetPts + InpTrailDistPts        (points of profit
                                                          from avg entry)

IF THAT SUM IS >= YOUR TP, THE BROKER TP FILLS FIRST AND TRAILING NEVER
ARMS. The EA warns about it at init, twice - once against Avg TP, once
against Initial TP. *** IF YOU SEE EITHER OF THOSE WARNINGS, STOP AND FIX
THE INPUTS BEFORE RUNNING. The run is void otherwise. ***

Likewise BE: it arms at InpBETriggerPts of profit (:1642), and the stop is
placed at avg +/- InpBEOffsetPts (plus cost cover if InpBEAutoAdjust). From
:1351, if Trigger - Offset < broker stops level, EVERY BE stop is born
unplaceable.

So the ordering that must hold:

    BE trigger  <  trail activation  <  TP
    and  (BE trigger - BE offset)  >  broker stops level

## CONFIGURATION - XAUUSD.s, and the arithmetic for each number

Instrument: XAUUSD.s. Chosen for the same reason as A-7 - mpp is CONSTANT on
a USD account, so nothing drifts and every number is reproducible. (A
cross-quoted pair would add the R2-A deadband as a second unknown; that run
is owed separately.)

  === Exit Rules ===
  InpInitialTPPts    = 3000    L1 target. Must sit ABOVE trail activation.
  InpAvgTPPts        = 2000    multi-level target. ALSO above activation.
  InpStopLossPts     = 1500    *** NON-ZERO ON PURPOSE. *** This is what
                               makes it an R4/D20 run: with a configured
                               stop in charge, D20 says the DD boundary
                               takes the SL ONLY WHEN TIGHTER. A-7 tested
                               the InpStopLossPts = 0 path; this tests the
                               other one, and they are different rows.
  InpEnableBE        = true
  InpBETriggerPts    = 600     BE arms at 600 pts profit.
  InpBEOffsetPts     = 200     BE stop lands at avg + 200 (BUY).
                               Check: 600 - 200 = 400 pts > stops level
                               (sampled 20-100 on this symbol) -> PLACEABLE.
  InpBEAutoAdjust    = true    adds CostCoverPoints() on top - leave ON so
                               the cost-cover term appears in the BE line.
  InpEnableTrailing  = true
  InpTrailDistPts    = 400     activation = 200 + 400 = 600 pts.
  InpTrailMode       = TRAIL_FIXED_DISTANCE
  InpMinTrailStepPts = 100     ratchet granularity; keeps the log readable
                               instead of one line per tick.
  InpTrailBarClose   = false   evaluate on tick, so trailing is observable
                               without waiting for bar closes.

  ORDERING CHECK, EXPLICITLY:
      BE trigger 600  <  trail activation 600  ...  EQUAL, NOT LESS.
  *** THAT IS DELIBERATE AND IT IS THE MOST INTERESTING MOMENT IN THE RUN. ***
  Both engines reach their threshold on the same tick. BE arms first in code
  order (:1639 before :1685), sets beApplied, and the trail ratchet then
  takes over with the BE price as its floor. If you would rather separate
  them, set InpBETriggerPts = 400 and they fire 200 pts apart - BOTH are
  valid; tell me which you used, because the expected log differs.

  === Recovery ===
  InpEnableRecovery      = true
  InpRecoveryIntervalPts = 1000   wide, so L2 only opens on a real adverse
                                  move and does not race the BE trigger
  InpRecoveryMultMode    = RM_INCREMENTAL
  InpIncrementStep       = 0.01
  InpBarCloseEntry       = true
  InpRecoveryTF          = PERIOD_M15

  === Drawdown ===
  InpEnableDDClose  = true
  InpMaxDDPercent   = 5.0    arms the boundary so D20's "tighter of the two"
  InpMaxDDUSD       = 0      has something to compare against
  Tier1/2/3         = false  tiers bank losses and re-derive the boundary
                             mid-run; keep them out of this evidence

  === Money ===
  InpMoneyMode    = MM_FIXED_LOT
  InpEntryLotSize = 0.01

  === Tester settings ===
  Model     = Every tick based on real ticks (M1 OHLC is too coarse to show
              a ratchet)
  Period    = M15
  Deposit   = whatever matches your live demo, so the 5% cap is comparable
  Visual    = ON for the SELL half (you need to click the panel buttons -
              and note the EA polls them in tester mode, :6309, because
              chart events do not fire there)

## WHAT TO RUN - TWO SEQUENCES, ONE LOG

SEQUENCE 1 - BUY, let the engines run untouched.
  1. Open L1 BUY via the panel button.
  2. TOUCH NOTHING. Let price run in your favour past 600 pts.
  3. Let it ratchet. Let it close however it closes.

SEQUENCE 2 - SELL, with hand edits. *** THE SELL HALF IS THE POINT. ***
  4. Open L1 SELL via the panel button.
  5. Before BE arms, set an SL BY HAND, tighter than the configured 1500-pt
     stop. (R4/D20: a manual stop inside the computed one.)
  6. Let price run in your favour until BE arms.
  7. AFTER BE arms, set an SL by hand TIGHTER than the BE floor.
     *** THIS IS b53's OWED E-1 AND IT HAS NEVER BEEN TESTED. ***
  8. Let trailing arm and ratchet.

If the tester cannot do step 5/7 in your build, say so - in the Strategy
Tester there is no position dialog, and on some builds visual mode allows
dragging the SL line and on others it does not. If dragging does not work,
run sequence 1 in the tester for the engines and do sequence 2 LIVE on 0.01
lots. The hand-edit rows cannot be faked.

## WHAT MUST APPEAR - the lines I will audit, verbatim from the source

  BE arming (:1654):
    "BE TRIGGERED @ <px>: SL -> <bePx> (avg <avg> + 200 pts offset + N pts
     cost cover, profit side)"
    I will recompute bePx = avg + 200 pts + CostCoverPoints(), and the
    cost-cover term must be present because InpBEAutoAdjust = true.

  If a manual SL was owned when BE armed (:1647):
    "Manual SL <x> superseded - BE floor owns the stop from here (a TIGHTER
     manual edit can re-own it, M6-1)"

  Trailing arming (:1699):
    "TRAILING ACTIVATED @ <px>: TP removed, recovery gated, SL trails 400
     pts behind (FIXED_DISTANCE mode)"
    NOTE THREE CLAIMS IN THAT ONE LINE - TP removed, recovery GATED, and the
    distance. I will check all three, including that no recovery opens
    afterwards (trailingActive gates Stage 4).

  On trail-arm, if a manual exit was owned (:1691):
    ReleaseManualExits("trailing armed") fires -> a RELEASED line with the
    trigger named "trailing armed", NOT "level add". That is R7 E-2.

  Manual SL tighter than the BE floor (b53 C-3 / E-1 - THE OWED ROW):
    MUST be ADOPTED, and *** THE MESSAGE MUST NAME THE BE FLOOR, NOT THE DD
    BOUNDARY. *** If it names the boundary while the floor is the stop in
    charge, that is a D18-class provenance defect and a FINDING. The rule
    this tests is the project's own: "log labels state PROVENANCE by
    comparing values, never by checking a flag that may be stale."

  Manual SL at or below the BE floor (:2142):
    "Manual SL <x> REFUSED - at/below BE floor <floor> (engines own once
     armed; the floor never lowers - M6-2). Reverting."

## WHAT MUST NOT APPEAR - absence checks I will run by grep

  - EITHER trail-geometry warning at init (:5894, :5897). Their presence
    means activation >= TP and the run is VOID.
  - The BE-geometry warning at :1351 (BE stop born unplaceable).
  - Any recovery entry AFTER "TRAILING ACTIVATED" - trailing gates recovery.
  - Any manual TP/SL adoption while trailingActive is true. Both detector
    branches carry `!g_state.trailingActive` - that is R7 E-1, and it is an
    ABSENCE row: I verify it by searching for an adoption in that window and
    confirming none is there.
  - Any SL LOOSER than the DD boundary being written. D20 says the boundary
    takes the SL only when TIGHTER; it must never widen risk.

## HOW TO HAND IT BACK

The tester writes its own log. Save it into tests/ with the date in the
filename as usual, and tell me:
  (a) which BE trigger you used (600 = simultaneous with trail, or 400 =
      separated) - the expected log differs;
  (b) whether hand SL edits worked in the tester or you ran sequence 2 live;
  (c) the deposit, so I can recompute the 5% cap.

I will then audit it against this spec and report per row, with the
arithmetic shown.

## OUT OF SCOPE FOR THIS RUN - named so it does not creep

  - R2-A deadband on a cross-quoted pair (GBPJPY.s). Separate run, owed.
  - R7 A-3 / F-3 (panel rendering). Needs a screenshot, not a log.
  - R7 A-6 (TP removal must not be adopted). One live edit, unrelated.
  - STM Gap 1 / 2 / 4 themselves. This run produces the EVIDENCE the gap
    alignment needs; the alignment is the next cycle, not this one.
