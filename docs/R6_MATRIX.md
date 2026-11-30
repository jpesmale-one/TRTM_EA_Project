# E9-R6 SCENARIO MATRIX - b57 + b58 (D21/D22: the manual TP is temporary)

STATUS: SEALED rev 4 - b58 BUILT 2026-11-30: 81491bf1831dcd4f / 6344 lines.
        D21 IS BUILT (the rev-3 deferral is RETIRED - see below). GATE 4 IN PROGRESS.
        7 rows PASS on live evidence; B-1 (the regression test) awaits the L2 move.
        rev 2 (2026-10-30): A-3 rerated LOAD-BEARING, A-8 added, after tracing
          Jeff's "would the EA overwrite it at L2 if I set an initial TP?"
          Answer: YES, b56 already does. Plan P-6. No decision changed.
        rev 3 (2026-10-30): RESCOPED ON JEFF'S OPERATIONAL FRAMING. b57 now
          ships a CONFIG GUARD plus the two non-operational edits. The D21
          baseline and the restart classification are DEFERRED, not retired.
          Rows that existed only for the dropped edits are moved to DEFERRED
          DEBT below rather than deleted - a dropped row that vanishes is a
          row that gets rediscovered.
BUILD OF RECORD AT DRAFT: b56 / b098d631618e5e28 / 6251 lines.
RAISED: 2026-10-29 from LIVE EURUSD account (magic 779340),
        trtm_logs/log_EURUSDS_779340_20261028.log

## THE DEFECT, IN JEFF'S WORDS

"L2 opened but my Manual TP on L1 got adopted again. the expectation is that
once new levels opened any Manual TP intervention will get override"

"My manual TP is temporary the computed TP takes precedence and if
InpInitialTPPts is 0 then we should be looking at if theres a manual TP and if
not then fine but when L2 open then the computed TP still wins"

## THE EVIDENCE

    16:06:50  ADOPTED UNTAGGED L1: ticket 3013156839 SELL 0.02 @ 1.11338 (comment '')
    16:06:50  Exits applied to ticket 3013156839: TP none SL 1.13766
    21:45:00  Watcher: L2 REGISTERED ticket 3013443966 0.02 lots @ 1.11618
    21:45:00  Structure: 2 level(s), 0.04 lots | projected at TP +8.00 | at SL -48.36
    21:45:00  Manual TP 1.10725 ADOPTED (was 1.11278) - RISK: target moved 553 pts farther

Absence checks performed on the full 32-line log:
  - "RELEASED"                               -> 0 occurrences. CONFIRMED ABSENT.
  - "Adoption: the position already carries" -> 0. CONFIRMED ABSENT (TP was set AFTER adoption).
  - "Manual TP" before 21:45:00              -> 0. CONFIRMED ABSENT (never classified while 1 leg).
  - "REFUSED"                                -> 0. CONFIRMED ABSENT (nothing was ever rejected).

## ROOT CAUSE - THREE SITES, ONE PATTERN

InpInitialTPPts = 0 => ComputeTargets never assigns tp (its only 1-level
assignment sits behind `if(InpInitialTPPts > 0)`, :1511-1515) => compTP = 0.
With nothing owned, manualTP = 0, so baseTP = 0 and EVERY TP classifier
short-circuits on its own `> 0.0` guard BEFORE examining the edit.

THIS IS E9-R2-C's TWIN ON THE TP SIDE. The b53 comment at :1953-1956 already said
so without knowing it: "the SAME trader action on the TP WAS
adopted - because baseTP falls back to compTP, which is non-zero whenever
InpInitialTPPts > 0." The asymmetry runs BOTH directions; b53 fixed one side.

Site 1  :1995  DetectManualExitEdits  `baseTP > 0.0` gate       (live path)
Site 2  :3616  ReconcileManualExits   `compTP > 0.0` gate       (restart path)
Site 3  :1380  ReleaseManualExits     early return when nothing owned,
                                      which ALSO skips the C-8 skip-once flag

WHY C-8 DID NOT SAVE IT: b52's C-8 fix (g_manualDetectSkipOnce, :1422) exists
for exactly this re-adoption-on-release-tick mechanism, and its comment
describes the GBPJPY twin of this very incident. It never armed, because
ReleaseManualExits returns at :1380 when nothing is owned - and nothing was
owned, because Site 1 never classified the edit. The sealed fix was correct
and unreachable.

WHY THE EA DID NOT CLOBBER THE TP FOR 5 HOURS: EnforceExits :2483 computes
`wantTP = (tp > 0.0 && tpPlaceable) ? tp : curTP`. With tp = 0, wantTP becomes
curTP - the EA PRESERVES the broker TP rather than writing or removing one.
That is also why g_lastAppliedTP stayed 0.0 the whole time (:2559 writes it
only `if(tp > 0.0)`), which is why a lastAppliedTP-based discriminator CANNOT
work here: there is no EA write to compare against.

## LOCKED DECISIONS

D21  When compTP == 0 and no manual TP is owned, a non-zero TP on an ARMED
     ticket IS a trader edit. The baseline is "the EA has no opinion", not
     "there is no baseline". The ARMED qualifier (HasAppliedExits, :1984) is
     what keeps this safe: a fresh 0/0 position is still skipped as initial
     placement per b2, so the rule cannot fire on the EA's own setup pass.

D22  A structural change RELEASES the manual exits AND ASSERTS the computed
     values in the same pass. No tick may exist where the exit is unowned
     while the stale value is still live at the broker.

SCOPE OF b57 (Jeff, 2026-10-30): "the answer to the issue is operational. we
should be having initial Tp set at all time ... instead of having 2 many
adjustment what we need is a security for Initial TP set"
  D21 and D22 REMAIN LOCKED AS DECISIONS. b57 implements the GUARD plus the two
  edits that are not operational (B-4's skip-flag fix and the adopt-wording /
  BUY-direction fix). D21's baseline change is DEFERRED to a later build.
  THE ZERO CONFIG THEREFORE REMAINS FUNCTIONALLY BROKEN IN b57 - it merely
  announces itself. That is a deliberate, recorded trade: smallest diff on a
  live account, against a config Jeff's standing rule says will not be used.

WITHDRAWN AT GATE 1 (recorded so neither of us re-proposes them):
  - "baseTP needs a third fallback as D17 gave baseSL" - there is no TP-side
    equivalent of the DD boundary. Nothing to fall back TO.
  - "key manual-TP detection on divergence from g_lastAppliedTP" - that field
    is 0.0 for the entire phase this defect lives in, so the test has no
    signal in the only case that matters. Verified at :2559.

## MUST-NOT ROWS (absence-type: verified by searching for what must NOT appear)

| ID | MUST NOT | How verified |
|----|----------|--------------|
| X-1 | The EA must NOT adopt its own written TP as a trader edit | With InpInitialTPPts > 0, run a level add. Search the pass for "Manual TP" - must be ABSENT. The b25/E9-M1 discriminator still guards this path; D21 only arms when compTP == 0. |
| X-2 | A manual TP must NOT survive a structural change | L1 + manual TP, let L2 open. "RELEASED" MUST appear; the next "Exits applied" MUST carry the AvgTP, not the manual value. |
| X-3 | The EA must NOT strip a working TP when no engine wants one | InpInitialTPPts = 0, InpAvgTPPts = 0, manual TP set, L2 opens. The TP must REMAIN at the broker with a loud WARN (D16-E precedent, :1402). MUST NOT silently remove. |
| X-4 | A fresh 0/0 recovery position must NOT read as a TP edit | Any level add. Search for "Manual TP" naming 0.00000 or the new ticket - must be ABSENT. b2 armed rule. |
| X-5 | No log flood | A pass that re-asserts a computed TP must not repeat per tick. Dedupe key must contain NO drifting value (E9-R3-A, sealed b55). |
| X-6 | The RISK warning must NOT fire on a release | The "target moved N pts farther" WARN belongs to a trader ADOPT, not to the EA re-asserting its own target. Search the release pass - must be ABSENT. |

## G - THE CONFIG GUARD (b57's primary deliverable, rev 3)

| ID | Scenario | Expected | Status |
|----|----------|----------|--------|
| G-1 | Attach with InpInitialTPPts = 0, InpAvgTPPts = 200 | WARN at init naming the consequence: no EA target at L1, a hand-set TP will not be classified or released. Must NAME the AvgTP value that takes over at L2. THE CHECK THAT WOULD HAVE CAUGHT THE EURUSD CONFIG. | OPEN |
| G-2 | Attach with InpInitialTPPts = 300 | The G-1 WARN is ABSENT. Absence-type: search the init block for the string. | OPEN |
| G-3 | Attach with BOTH TP inputs 0 and trailing off | BOTH warnings fire - the new narrow one AND the existing :5806 broad one. They must not contradict each other. | OPEN |
| G-4 | Dashboard at L1, InpInitialTPPts = 0, no manual TP | TP row reads "none [Initial TP off]" instead of "-". The state is visible on the chart. | OPEN |
| G-5 | Same chart once L2 opens | TP row shows the computed AvgTP price; the marker is GONE. Proves the levelCount == 1 narrowing works and the marker cannot lie at L2+. | OPEN |
| G-6 | Dashboard at L1 with a manual TP owned (InpInitialTPPts = 300) | Row shows the price + " [MANUAL]", unchanged from b56. The new fallback must not shadow the existing suffix. | OPEN |
| G-7 | WARN severity is WARN, not ERROR | Init must COMPLETE. A zero is a legal config; blocking init would strand a live sequence on restart. Precedent: the trail-activation WARNs at :5796-5801. | OPEN |

## A - CLASSIFICATION WHILE 1 LEVEL (D21 - DEFERRED, see DEFERRED DEBT)

| ID | Scenario | Expected | Status |
|----|----------|----------|--------|
| A-1 | InpInitialTPPts = 0, no manual TP, L1 only | No TP on ticket, "TP none" in Exits applied. Unchanged from b56. | OPEN |
| A-2 | InpInitialTPPts = 0, trader sets TP on L1 | ADOPTED as manual THE PASS IT IS SEEN. INFO, not WARN (see A-4). manualTP owned. THE CORE FIX. | **PASS (b58, 2026-11-30 11:43:11)** - `Manual TP 1.09061 ADOPTED` on the LIVE detector path with compTP = 0. INFO branch used, no bogus point delta. |
| A-3 | InpInitialTPPts = 300, trader sets TP on L1 | ADOPTED exactly as b56 did. Wording and classification bit-identical - D21 must not alter the compTP > 0 path at all. **LOAD-BEARING (rerated 2026-10-30, plan P-6): this is the ONLY TP path that has ever worked correctly for Jeff. b56 already overwrites the manual TP at L2 on this path. Breaking it would trade a rare bug for a constant one.** | OPEN |
| A-8 | InpInitialTPPts = 300, manual TP at L1, then L2 opens | RELEASED + computed AvgTP asserted, same tick. **This already works on b56** (traced: plan P-6) - the row exists to prove b57 did not regress it. Pair with A-3. | OPEN |
| A-4 | A-2's log line wording | With no computed target to compare against, "was <x>" has no honest value to print. The message must say what is TRUE (no EA target active) - not print "was 0.00000". D18 precedent. | **PASS (b58)** - message states what is TRUE; no `(was 0.00000)` printed. |
| A-5 | InpInitialTPPts = 0, trader sets TP, then moves it again while still 1 level | Second edit ADOPTED, replacing the first. The owned value tracks the trader. | **PASS (b58)** - second edit 1.09061 replaced the first 1.09033; the owned value tracks the trader. |
| A-6 | InpInitialTPPts = 0, trader REMOVES the TP (-> 0) | Never adopted as an edit; 0 is not a trader target. MUST NOT crash or own 0.0. The existing removal rule (:1909 header) governs. | OPEN |
| A-7 | Purity: D21 adds no new state | Only the baseline derivation changes. No new globals, no new persisted field, no schema bump. Verify schema stays v5. | **PASS (b58)** - `State persistence self-test: PASS`; schema still v5, no new persisted field. |

## B - STRUCTURAL OVERRIDE (E-2: the skip-flag fix - IN b57 SCOPE)

| ID | Scenario | Expected | Status |
|----|----------|----------|--------|
| B-1 | A-2 owned, then L2 opens | "Manual TP ... RELEASED" MUST fire. Computed AvgTP asserted SAME tick. NO "ADOPTED" on that tick. THE REGRESSION TEST FOR THE REPORTED DEFECT. | OPEN - **THE REGRESSION TEST. Live EURUSD.s SELL 0.01 @ 1.09144, manual TP 1.09061 OWNED, L2 trigger 1.09444. Awaiting the move.** |
| B-1b | InpInitialTPPts = 0, hand-set TP at L1, L2 opens (b57 AS SHIPPED) | The EURUSD scenario, replayed on b57. The TP is still NOT classified (D21 deferred), so no RELEASED fires - BUT E-2 armed the skip flag, so **"Manual TP ... ADOPTED" MUST BE ABSENT on the L2 tick**. The stale TP stays physically in place (P-2) and the computed AvgTP is written. THE REGRESSION TEST FOR THE REPORTED DEFECT AS b57 ACTUALLY FIXES IT. | OPEN |
| B-2 | B-1, then trader sets a new TP at 2 levels | ADOPTED. Held until L3. Jeff: "If I Manualy changed the TP again at 2 levels it will leave until L3 open and override it again and so on." | OPEN - chains off B-1 |
| B-3 | B-2 owned, then L3 opens | RELEASED, computed AvgTP re-asserted. The cycle repeats indefinitely. | OPEN - chains off B-1 |
| B-4 | skip-once flag arms on the D21 path | After a release, g_manualDetectSkipOnce must be true so the next detect pass cannot re-adopt the stale broker value. C-8 reuse, NOT a new mechanism. | OPEN |
| B-5 | InpInitialTPPts = 0, InpAvgTPPts = 250, no manual TP ever, L2 opens | Computed AvgTP applied. Proves there was never a "no TP at L2" hole - answers Jeff's hypothetical. The log already shows "projected at TP +8.00". | OPEN |
| B-6 | Release fires on a level CLOSE, not just an add | D16 is symmetric: a Tier-3 slice or leg close is a structural change too. :1876 already calls ReleaseManualExits for the slice. | OPEN |
| B-7 | Release when NO engine wants a TP (both inputs 0) | X-3's positive form: WARN naming the orphan, TP left physically in place. | OPEN |

## C - RESTART PATH (Site 2 - LARGELY DEFERRED with D21)

| ID | Scenario | Expected | Status |
|----|----------|----------|--------|
| C-1 | InpInitialTPPts = 0, TP set while EA offline, restart at 1 level | Reconcile must ADOPT it as manual (M7-5 path). b56 cannot - :3616 gates on compTP > 0.0. | **PASS (b58, 2026-11-30 11:42:53)** - `TP edited to 1.09033 while EA was offline (no EA target was active - Initial TP is 0 at this level) - adopted as manual (M7-5)`. THE RESTART HOLE IS CLOSED; b57 could not classify this at all. |
| C-2 | C-1 then L2 opens | RELEASED + computed asserted. Ownership survives the restart, so the release works. | OPEN - needs L2 on the restarted sequence |
| C-3 | Restart with a manual TP already owned in the state file | Honoured, not reclassified. lastAppliedTP/manualTP round-trip. Schema v5 unchanged. | OPEN |
| C-4 | M7-8 and E9-M1 "EA's own value" tests still fire first | Both must keep precedence over the new D21 branch. Order MUST NOT be swapped (:3626 warns of this explicitly). | OPEN |

## D - ENGINE INTERACTIONS

| ID | Scenario | Expected | Status |
|----|----------|----------|--------|
| D-1 | Trailing active, trader re-adds a TP | REMOVED with WARN, unchanged. EQUIVALENCE CANDIDATE: :2482 sets wantTP = 0.0 when trailingActive, independent of compTP, so D21 cannot reach this branch. Name the shared branch in the audit. | OPEN |
| D-2 | Manual TP owned, then trailing arms | TP structurally gone; manualTP must not resurrect it. :2561 clears lastAppliedTP on trail-arm (b41 B-8). | OPEN |
| D-3 | Manual TP owned + DD cap armed, boundary takes the SL | TP and SL owned independently. B-3 precedent (b52): two owners on one ticket is legal. D20 governs the SL. | OPEN |
| D-4 | Manual TP + BE floor active | Independent. BE touches the SL only. | OPEN |
| D-5 | Manual TP beyond broker min-distance | tpPlaceable false -> existing refusal path, not a D21 concern. Unchanged. | OPEN |

## E - MONEY AUDIT

| ID | Scenario | Expected | Status |
|----|----------|----------|--------|
| E-1 | Dashboard TP dollar value with a manual TP owned and compTP = 0 | Must show the MANUAL target's money, recomputed to the cent. b56's ProjectedStopPrice is the SL-side precedent; check the TP display path has no equivalent hole. | OPEN |
| E-2 | "projected at TP" in the Structure line matches the asserted TP | Recompute from VWAP, lots, mpp. To the cent. | **PASS (b58)** - `projected at TP +1.11` recomputed EXACT: entry 1.09144 - TP 1.09033 = 111.0 pts; 111 x $0.01/pt on 0.01 lots = $1.1100. |
| E-3 | The 553-pt RISK figure | Recomputed at Gate 2: abs(1.10725 - 1.11278) = 0.00553; / _Point (0.00001, 5-digit EURUSD confirmed by the log's own price formatting) = 553.0000 -> 553. EXACT. The WARN's arithmetic was correct; only its TIMING was wrong. | PASS (Gate 2) |

## F - HYGIENE

| ID | Check | Status |
|----|-------|--------|
| F-1 | CRLF throughout; CR count == LF count | OPEN |
| F-2 | File ends with bare `+`, no trailing CR/LF | OPEN |
| F-3 | Zero non-ASCII bytes (the b53 U+2019 catch) | OPEN |
| F-4 | TRTM_BUILD bumped to b57 IN THE SAME EDIT as the fix (the b53 miss) | OPEN |
| F-5 | Hygiene wall run and its output pasted into the verification record | OPEN |

## THE rev 3 DEFERRAL IS RETIRED - b58 BUILT D21 (rev 4, 2026-11-30)

rev 3 deferred D21's baseline change and the restart classification on Jeff's
operational framing ("we should be having initial Tp set at all time"). THAT
DEFERRAL IS NOW RETIRED, because Jeff restated the requirement and it was not
what the rescope assumed:

  JEFF, 2026-11-30: "In L1 if initial TP = 0 and I set a Manual TP then L1 will
  get my manual TP. Then when L2 happens the EA should overwrite my Manual TP
  into the computed recovery TP regardless if Initial TP = 0 or not"

WHY THE RESCOPE'S PREMISE WAS WRONG, AND IT WAS MINE TO CATCH EARLIER: the
rescope rested on "the recomputation failure at L2 is because of a missing
Initial TP reference". IT IS NOT. ComputeTargets' two TP branches are
INDEPENDENT - at 1 level it reads InpInitialTPPts, at 2+ it reads InpAvgTPPts
and the VWAP, and InpInitialTPPts is not referenced there at all. The AvgTP was
ALWAYS computed correctly at L2; it simply LOST to a stale manual TP that had
never been classified. The arithmetic was never broken - the OWNERSHIP was.

b58 THEREFORE SHIPS WHAT rev 1 LOCKED: three behavioural lines, not the eight
the rev-2 plan estimated, because once the TP is OWNED the release at :1398 and
the computed re-assert ALREADY WORK (sealed b52/D16).
  :1979  baseTPabsent flag - the baseline is an ABSENCE, not a price
  :2030  the TP gate admits the absent-baseline case
  :3671  the restart path, same hole, same fix
  + one wording fix so reconcile never prints "(computed 0.00000)"

A-3 CANNOT REGRESS, BY CONSTRUCTION: when compTP > 0, baseTPabsent is false and
the new OR collapses to its right arm, leaving the b57 condition byte-identical.
The lastAppliedTP discriminator (b25) is retained verbatim. The new branch is
reachable ONLY where baseTP == 0 - a case b57 could not classify at all. The
live test still runs; a proof is not evidence.

G-1'S WARNING TEXT IS NOW STALE AND MUST BE CORRECTED IN A LATER BUILD. It still
says a hand-set TP "will NOT be classified, NOT shown as [MANUAL], and NOT
released when L2 opens" - all three clauses were true of b57 and are FALSE of
b58. The warning itself is still worth keeping (an L1 with no EA target is worth
announcing), but its consequence list is now wrong. RAISED, NOT FIXED HERE:
changing it mid-verification would invalidate the G-1 evidence just captured.

## CARRIED DEBT - NOT PART OF b57, RESTATED SO IT IS NOT LOST

From R4 (b54/D20), 18 of 23 rows never verified. Safety-critical:
  - D-1  with D6's blanket overwrite gone, D16-C is the ONLY barrier between a
         hand edit and a WIDENED loss cap. Highest-value untested row in the project.
  - A-3  the boundary must still win when it is genuinely tighter.
From R1: C-4, D-4, E-3 remain permanently open (named at the b51 seal).
Owed from b53's C-3: E-1 - manual SL tighter than the BE floor -> ADOPTED, and
the message must name the FLOOR, not the boundary.

DEPLOY STATE UNVERIFIED: b51/b52 on limited instances; others possibly still on
b44 (NO LOSS CAP). The EURUSD instance that raised this is on b56.

## PATTERN WORTH ITS OWN SWEEP (raised, not scheduled)

`Inp*Pts == 0` silently disabling a CLASSIFIER rather than just a FEATURE has
now caused two separate live defects: E9-R2-C (SL, b53) and E9-R4 (TP, b57).
A sweep for every comparison gated on an Inp*Pts value being non-zero is owed.
Not in b57's scope - recorded so it is not rediscovered a third time.
