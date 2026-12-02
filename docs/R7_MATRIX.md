# E9-R7 SCENARIO MATRIX - OPTION B (b59 candidate)
# STATUS: rev 1 - SEALED by Jeff 2026-12-01. A-7 added as a Gate 3 amendment
#         (same seal, Jeff: "proceed"). BUILT: b59, 5bda2d2f298801cd, 6372 lines.
#         GATE 4 AUDIT 2026-12-01: 9 rows PASS (A-1 A-2 A-5 B-1 B-2 B-3 B-4 C-2 F-1).
#         GATE 4 PART 2 2026-12-01: THE D GROUP IS GREEN. 18 rows PASS total
#         (A-1 A-2 A-5 B-1 B-2 B-3 B-4 C-1 C-2 C-3 C-4 D-1 D-2 D-3 D-4 D-5 F-1 F-2).
#         GATE 4 PART 3 2026-12-02: THE BUY SEQUENCE. A-4 PASS - the b57 sign fix
#         confirmed on the BUY side, negative AND positive control in one sequence.
#         23 of 31 rows PASS. D23 CONFIRMED LIVE. ZERO FINDINGS in 3 audit sessions.
#         A-7 SETTLED 2026-12-02 on XAUUSD.s: 24 of 31 PASS. The SL branch has now
#         executed under b59 and all three D16-C branches were observed.
# *** E9-R7 COMPLETE 2026-12-03: 31 OF 31 ROWS PASS. ZERO FINDINGS IN SIX AUDIT
#     SESSIONS. Counted off this table: 28 PASS + 3 PASS-SL = 31, 0 OPEN, 0 REGR.
#     Final session closed six rows: A-3 F-3 A-6 G-1 G-3 G-2.
#     CAVEAT THAT MUST TRAVEL WITH THE 31/31: E-1/E-2/E-3 are PASS-SL. Those rows are
#     written for the TP detector (InitialTP 0, "Set TP by hand"); the evidence is the
#     SL side. E-2 is effectively complete (ReleaseManualExits is one function, and
#     G-2 exercised it on the TP path via 'level add (L2)'). E-1/E-3 remain
#     equivalence-only on the TP half - the !g_state.trailingActive guard is one term
#     at TWO call sites (:2056 TP, :2062 SL), and that is not "the same branch".
#     ONE live sequence (InitialTP 0 + trailing armed + a hand TP edit) closes it.
#     ALSO DISCHARGED (outside R7): R4 D-1 (four times), b53's owed C-3 E-1 (the
#     BE-floor re-own), the BE-broker-held question from the 60/30 run. ***
#         NOTHING OUTSTANDING IS
#         BOTH UNTESTED AND TOUCHED BY THE b59 DELIVERY.
# *** GATE 6: SEALED 2026-12-02 on Jeff's explicit word ("seal then let's proceed").
#     b59 5bda2d2f298801cd is the BUILD OF RECORD. repo == live runtime, verified. ***
# Raised: 2026-11-30, live EURUSD.s ticket 1106917358 (journal evidence).
# Build under test when the defect was found: b58, 81491bf1831dcd4f, 6344 lines.

## THE DEFECT, IN ONE PARAGRAPH

With `InpInitialTPPts = 0`, a trader TP set on an EA-opened L1 is NEVER
classified on the LIVE path. `DetectManualExitEdits` skips the ticket at
:2019 because `HasAppliedExits(ticket)` is false, and it is false because
`MarkExitsApplied` (:2590) is only reached after a successful
`PositionModify`. With `compTP == 0` and SL off, `EnforceExits` computes
`wantTP == curTP` and `wantSL == curSL == 0`, so the idempotence guard at
:2543 `continue`s BEFORE the modify. The position is therefore PERMANENTLY
"fresh" and the b58/D21 gate at :2030 is UNREACHABLE on this path.

TWO INDEPENDENT LOCKS ON THE SAME DOOR (both must be understood, only the
first is being changed):
  LOCK 1  :2019  the detector's freshness guard (`continue` before curTP read)
  LOCK 2  :2543  the enforce idempotence guard (`continue` before Mark...)
Lock 2 is CORRECT and stays: with no EA opinion there is genuinely nothing
to write. Option B removes the CONSEQUENCE of lock 2 rather than lock 2
itself, by making the detector not depend on an arming event that a
no-opinion configuration can never produce.

## EVIDENCE OF RECORD (journal, 2026-11-30, ticket 1106917358)

L1 SELL 0.01 @ 1.08822, `InpInitialTPPts = 0` (EA log line 130 WARN).
NO `Exits applied to ticket 1106917358` line exists anywhere in the log.
Three server-ACCEPTED trader edits, all on the profit side, all clear of
the 25-pt stops level:
  23:45:29  tp 0.00000 -> 1.08757    65 pts from entry
  23:47:35  tp 1.08757 -> 1.08540   282 pts from entry
  23:47:38  tp 1.08540 -> 1.08259   563 pts from entry
EA response across ~3 minutes: ZERO lines. Absence verified by grep for
ADOPTED / Manual TP / Exits applied / [ERROR] over the tail -> 0 each.

WHY THIS SURVIVED SINCE b58: `g_appliedOnce` is a RUNTIME array, not
persisted. `ReconcileManualExits` re-arms every ticket at :3756 on restart,
so ANY restart masks the hole. It is reachable ONLY on a sequence opened
and never restarted - which is what the 23:45 attempt was.

WHY C-1 PASSED AND THIS DID NOT: C-1 went through `ReconcileManualExits`,
a DIFFERENT function with NO freshness guard - it reads the broker directly
at init. Both halves of D21 were built; only the reconcile half was ever
reachable.

## LOCKED DECISION D23 (Jeff, 2026-11-30: "lets proceed with option B")

When the EA holds NO opinion on the TP (`compTP == 0` AND no manual TP is
owned), the detector's freshness guard has nothing to protect, because
there is no EA-written TP that a trader edit could be confused with. In
that state ONLY, the guard is bypassed and a non-zero broker TP on the
ticket is the trader's by elimination.

REJECTED - OPTION A (arm the flag on registration): would make D21
reachable by treating an EA-registered L1 as armed once the enforce pass
has RUN, whether or not it wrote anything. Rejected as wider than the
defect: it changes the armed state for the `InpInitialTPPts > 0` path too,
where the b2 rule IS load-bearing (the EA's own initial placement must not
read as a trader edit). Option B cannot touch that path at all.

RATIONALE FOR B BEING SAFE, AS TRACED NOT ASSUMED:
  - The bypass is conditional on `compTP <= 0 && manualTP <= 0`. Whenever
    `InpInitialTPPts > 0` at L1, or at ANY level >= 2 (where `InpAvgTPPts`
    and the VWAP apply and `InpInitialTPPts` is NOT referenced), compTP is
    non-zero and the guard behaves exactly as b58 does today.
  - With compTP == 0 the EA NEVER WRITES A TP (`EnforceExits` :2516 falls
    through to curTP), so there is no EA-written value to misread.
  - The b2 defect being guarded against was a FRESH RECOVERY POSITION
    arriving with 0/0 exits. A 0/0 ticket is still skipped: the gate at
    :2030 requires `curTP > tol`, so a genuinely fresh position cannot
    fire this.
  - Removals stay unadoptable: `armed` at :2550 gates only the two REMOVAL
    WARNs in the enforce loop and is NOT touched by this change.

## WHAT HAPPENS AT L2 (the question Jeff asked before sealing)

Once ownership exists, the L2 chain is ALREADY BUILT and sealed (b52/D16,
b57/E-2). Traced, not assumed:
  1. L2 opens -> levelCount 1 -> 2 -> structural change
  2. `ReleaseManualExits` fires. IT HAS NO FRESHNESS GUARD - it reads
     `g_state.manualTP` directly, logs RELEASED, zeroes the field, and sets
     `g_manualDetectSkipOnce = true` (the b57/E-2 fix, reachable since it
     was moved above the early-return at :1395).
  3. `ComputeTargets` at 2 levels takes the `else` branch -> `InpAvgTPPts`
     + VWAP. compTP becomes NON-ZERO for the first time in the sequence.
  4. `EnforceExits` writes it to both tickets -> `Exits applied` logs ->
     `MarkExitsApplied` (:2590) fires -> THE FLAG ARMS ITSELF.
From L2 onward `g_appliedOnce` holds the ticket permanently (append-only,
never cleared per-ticket), so the bypass is inert for the rest of the
sequence. The b2 guard stops being load-bearing the instant L2 arrives.

## ROWS

Legend: MUST = required behaviour. MUST-NOT = absence must be verified by
searching for the event, never by not noticing it. REGR = b58 behaviour
that must be bit-identical after the change.

### A - THE HOLE ITSELF (live path, InpInitialTPPts = 0, no restart)

| Row | Setup | Action | MUST / MUST-NOT | Status |
| --- | --- | --- | --- | --- |
| A-1 | InitialTP 0, SL off. L1 SELL via button. NO restart. | Set TP 563 pts out by hand | MUST log `Manual TP 1.0xxxx ADOPTED` within one tick | PASS b59 2026-12-01 00:55:33 - ADOPTED 3m54s BEFORE the first Exits applied, proving the bypass fired |
| A-2 | as A-1, ADOPTED seen | Set TP again, further out | MUST log a second ADOPTED with `(was <first>)` | PASS b59 - two further ADOPTED with (was ...), deltas 196/179 pts recomputed exact |
| A-3 | as A-1 | Panel TP row | MUST show the manual value tagged `[MANUAL]`, not `none [Initial TP off]` | PASS b59 2026-12-03 00:14 - panel read `3655.97 [MANUAL]`; recomputed 3645.43 + 1054 pts, projection +10.54 exact. CONTROL: same chart 1 min earlier showed computed TP 3651.43 with NO tag (+600 pts, proj +6.00 exact). |
| A-4 | *** ROW TEXT CORRECTED 2026-12-02 BEFORE TESTING: originally said "as A-1" (InitialTP 0), which CANNOT reach the branch - with baseTP <= 0 the classifier takes the b58 absent-baseline INFO branch and never evaluates dir*(candTP-baseTP). Requires InitialTP NON-ZERO. *** InitialTP 300, BUY | Set TP CLOSER to price, then FARTHER | MUST take INFO on the closer edit (no point figure) and WARN with a correct 3-digit delta on the farther one (E-3c BUY half, untested since b57) | PASS b59 2026-12-01 23:26/23:27 - 1.08843 (was 1.08921) INFO, 78 pts closer, dir*(delta) = -0.00078 < tol so RISK silent; then 1.09229 RISK 386 pts exact. Negative AND positive control in one sequence; zero six-digit figures. |
| A-5 | InitialTP 0. L1 opened, NOTHING edited | 10+ ticks pass | MUST-NOT log any ADOPTED (search for it) - a 0/0 ticket must stay unclassified | PASS b59 (absence) - 3 ADOPTED total, each traceable to a hand edit; none on an unedited tick |
| A-6 | InitialTP 0, L1 + manual TP owned | Remove the TP by hand (set to 0) | MUST-NOT adopt the removal. Removals are never adopted (D3/M1) | PASS b59 2026-12-03 00:25:28 - [WARN] `Manual TP REMOVAL ... reverted to 3652.91 (removals are never adopted; deliberate no-TP belongs in config)`, then the enforce pass 207ms later WROTE BACK 3652.91. ABSENCE: no second ADOPTED, no RELEASED, no TP-0 write. SL leg untouched. |
| A-7 | InitialTP 0, DD cap ARMED (boundary exists), L1 never dressed by the EA | Set SL by hand | MUST classify against the boundary per D17, or MUST-NOT fire at all - EITHER is acceptable, but the behaviour MUST be OBSERVED AND RECORDED, never assumed. Added as a Gate 3 amendment: the TP bypass lets the SL branch run on tickets it previously could not reach. | PASS b59 2026-12-02 XAUUSD.s - THREE branches observed, not two: TIGHTEN 3563.67 ADOPTED citing D17 (9253 pts, loss $37.19 exact); WIDEN-inside-cap 3542.09 ADOPTED with RISK WARN ($21.58 = 2158 pts exact, loss $58.77); WIDEN-beyond 3381.72 REFUSED per D16-C (would cost $219.14 vs $129.82 cap). baseSL fell through to the boundary (Structure read `at SL -129.72`, first non-n/a in any b59 run) = D17 LIVE. mpp derived back out of the log = $1.0000/pt/lot exactly, matching the Gate 1 prediction. NOTE: run on the PERCENT cap ($129.82), not the planned $5 USD cap. |

### B - THE L2 TAKEOVER (the original E9-R4 defect, Jeff's stated requirement)

| Row | Setup | Action | MUST / MUST-NOT | Status |
| --- | --- | --- | --- | --- |
| B-1 | A-1 passed, manual TP OWNED, InitialTP 0 | L2 fires | MUST log `Manual TP <val> RELEASED - level add (L2)` | PASS b59 02:00:00.624 - RELEASED - level add (L2) |
| B-2 | as B-1, same tick | - | MUST write the computed AvgTP to BOTH tickets; money recomputed to the cent | PASS b59 - AvgTP 1.08534 on BOTH tickets; VWAP 1.08734, money $8.0000 vs log +8.00, exact |
| B-3 | as B-1, same tick | - | MUST-NOT log `Manual TP ... ADOPTED` on the release tick (E-2 skip flag) | PASS b59 (absence) - no ADOPTED on the release tick |
| B-4 | as B-1, tick AFTER release | - | MUST-NOT re-adopt on any later tick while the computed TP stands | PASS b59 (absence) - zero ADOPTED across 60 min and two further structural changes |
| B-5 | after B-1, L2 alive | Set a NEW manual TP at L2 | MUST adopt (now via the normal armed path - flag self-armed at L2) | PASS b59 2026-12-02 10:07 - 1.08695 ADOPTED (was 1.08761 = the EA OWN AvgTP), armed path not bypass, 66 pts closer on BUY -> INFO |
| B-6 | after B-5 | L3 fires | MUST release again and re-assert the new computed AvgTP | PASS BY EQUIVALENCE b59 - ReleaseManualExits takes no level-count arg; shared path ReleaseManualExits -> ComputeTargets(VWAP) -> EnforceExits has fired 3x (02:00 SELL, 15:45 SELL after 9 restarts, 10:06 BUY), and L3/L4 VWAP arithmetic was audited exact 2026-12-01. FLAGGED AS EQUIVALENCE, overrulable. |

### C - RESTART / RECONCILE (must not regress; this path already worked)

| Row | Setup | Action | MUST / MUST-NOT | Status |
| --- | --- | --- | --- | --- |
| C-1 | InitialTP 0, L1 + manual TP owned | Restart EA | MUST keep ownership: `manual TP <val> ownership continues across restart` | PASS b59 - 9 restarts, each logged ownership continues; projection +4.49 = 449pts*0.01, proving the MANUAL value drove it (computed would read +3.00) |
| C-2 | InitialTP 0, L1, TP set while EA OFFLINE | Restart EA | MUST adopt via reconcile (this is b58's sealed C-1; MUST still pass) | PASS b59 - reconcile adopted the offline edit 1.08259 (M7-5); money $5.63 exact |
| C-3 | C-1 passed | L2 fires after the restart | MUST release + re-assert, same as B-1 | PASS b59 15:45 - released after 9 restarts, identical to B-1 |
| C-4 | InitialTP 0, L1 owned, restart, then L2 | - | MUST-NOT double-log ADOPTED and RELEASED for the same value | PASS b59 (absence) - no double ADOPTED/RELEASED for 1.08500 across any restart |

### D - REGRESSION: InpInitialTPPts > 0 MUST BE BIT-IDENTICAL

| Row | Setup | Action | MUST / MUST-NOT | Status |
| --- | --- | --- | --- | --- |
| D-1 | InitialTP 300. L1 via button | Observe registration + next tick | MUST log `Exits applied: TP <computed>`; flag arms as today | PASS b59 11:16:13 - write 2.18s after registration, TP 1.08649 = 1.08949-300pts exact, money $3.00 |
| D-2 | InitialTP 300, EA TP standing | Set TP by hand, further out | MUST adopt exactly as b58 does (the OR collapses to its right arm) | PASS b59 11:30 - ADOPTED (was 1.08649), i.e. vs the EA OWN computed value; deltas 99/50 pts exact |
| D-3 | InitialTP 300, manual owned | L2 fires | MUST release + re-assert (b58 sealed behaviour) | PASS b59 15:45 - RELEASED + AvgTP 1.08820 both tickets; VWAP 1.090195, exact tie resolved by NormalizeDouble, money $7.98 exact |
| D-4 | InitialTP 300, L1, NOTHING edited | 10+ ticks | MUST-NOT adopt the EA's own written TP as a trader edit (the b2 defect itself) | PASS b59 - 10m52s armed and clean, zero ADOPTED/WARN/ERROR; the b2 case held |
| D-5 | InitialTP 300, L2 opens, stale previous computed value on tickets for one pass | - | MUST-NOT adopt the EA's own stale write (the b25 lastAppliedTP discriminator) | PASS b59 (absence) - no ADOPTED on or after the release tick; b25 discriminator held |

### E - TRAILING / BE INTERACTION (must stay unchanged)

| Row | Setup | Action | MUST / MUST-NOT | Status |
| --- | --- | --- | --- | --- |
| E-1 | InitialTP 0, trailing ARMED | Set TP by hand | MUST-NOT adopt - the `!g_state.trailingActive` term is retained | PASS-SL b59 2026-12-02 tester (31 seqs, 1084 lines): searched every line for an adoption while trailingActive - ABSENT. The guard is one term on BOTH detector branches (:2056 TP / :2062 SL). *** TP-SPECIFIC HALF NOT EXERCISED: no hand-set TP was made while trailing was armed. *** |
| E-2 | InitialTP 0, manual TP owned | Trailing arms | MUST release the manual TP at trail-arm (existing D16 trigger) | PASS-SL b59 2026-12-03 00:06:30.988 - `Manual SL 3650.32 RELEASED - trailing armed`, trigger named 'trailing armed' NOT 'level add', fired 1ms BEFORE `TRAILING ACTIVATED` (00:06:30.989). ReleaseManualExits is ONE function with ONE trigger string, so the TP path shares it. First appearance in any log. |
| E-3 | InitialTP 0, BE applied | Set TP by hand | MUST adopt; BE owns the SL side only, not the TP | PASS-SL b59 2026-12-03 00:05:59 - with BE APPLIED and broker-held (`Exits applied ... SL 3651.22`), a manual SL tighter than the floor was ADOPTED and the message named the FLOOR (3651.22), not the boundary (3781.23) = b53 C-3 E-1 discharged. A second re-own 3.2s later cited the PREVIOUS MANUAL stop. *** TP-SPECIFIC HALF (a hand TP while beApplied) NOT EXERCISED. *** |

### F - CONFIG / GUARD TEXT (b58 debt, fixed in this build)

| Row | Setup | Action | MUST / MUST-NOT | Status |
| --- | --- | --- | --- | --- |
| F-1 | InitialTP 0 | EA init | MUST warn that L1 carries no EA target, and MUST NOT claim a hand-set TP goes unclassified/unreleased (b58 made that false) | PASS b59 00:54:26.780 - the three false b58 clauses are gone; WARN + AvgTP naming retained |
| F-2 | InitialTP 300 | EA init | MUST-NOT emit the F-1 warning at all | PASS b59 (absence) - no Initial-TP-0 warning at any of 10 inits |
| F-3 | InitialTP 0, no manual TP, 1 level | Panel | MUST show `none [Initial TP off]` (b58 G-2, unchanged) | PASS b59 2026-12-03 00:21 - exact string rendered; all three :5321 conditions held (!flat, InitialTP==0, levelCount==1). Proj row read `n/a / -4.00` - the TP leg is n/a, not a false +0.00. First attempt ran at InitialTP 600 and correctly took the tp>0 branch instead. |

### G - SAFETY / KILL

| Row | Setup | Action | MUST / MUST-NOT | Status |
| --- | --- | --- | --- | --- |
| G-1 | InitialTP 0, manual TP owned | Hard kill (Details > End process), restart | MUST restore ownership from the state file | PASS b59 2026-12-03 00:29:22 - `Instance lock re-asserted (recovery after an unclean shutdown...)` PROVES the kill was hard; `manual TP 3652.91 ownership continues across restart (broker agrees)` - verified against the broker, not merely restored; projection +6.86 unchanged. Survived even though the inputs reverted to defaults (see STATE.md kill-detach fact). |
| G-2 | InitialTP 0, manual TP owned, L2 pending | Hard kill mid-sequence, restart, then L2 | MUST release correctly after the kill-restart | PASS b59 2026-12-03 00:42-00:45 - ownership restored broker-verified (+22.71 exact), then at L2: [WARN] `Manual TP 3616.95 RELEASED - level add (L2)`. TRIGGER NAMED 'level add (L2)', NOT 'trailing armed'. VWAP 109.2324/0.03 = 3641.08, AvgTP = VWAP-200 = 3639.08 on BOTH tickets, proj +6.00 / -129.24 all exact. Preset held (InitialTP 0, AvgTP 200, DDClose on all confirmed in the init). |
| G-3 | any | state self-test | MUST PASS; schema MUST stay v5 (no new persisted field in Option B) | PASS b59 2026-12-03 - `State persistence self-test: PASS` at both post-kill inits; state file on disk read directly: `"schema":5`, manualTP/lastAppliedTP/lastAppliedSL/tickets/levelCount/direction all intact. |

## SEAL CONDITION

This stage seals when: every A, B, D and F row is PASS with pasted log
evidence; every money number recomputed exact; every MUST-NOT verified by
explicit search; and Jeff says so. C, E and G rows may carry if Jeff
sequences them later, but B-1/B-2/B-3 and the whole D group are BLOCKING -
B because it is the defect, D because it is the regression surface.

## REPRODUCTION RECIPE (A-1 then B-1, the blocking pair)

The three earlier attempts all missed because the manual TP was set CLOSER
to price than the L2 trigger, so the trade reached the target and closed
before any structural change could occur. To force the collision:

  1. InpInitialTPPts = 0, InpStopLossPts = 0, recovery interval 50 pts.
  2. Open L1 SELL via the EA button. Note the entry.
  3. Set the TP BY HAND at 400-500 pts in the PROFIT direction (for a SELL
     that is DOWN, i.e. a lower price), well clear of the 25-pt stops level.
  4. *** CONFIRM `Manual TP ... ADOPTED` APPEARS BEFORE GOING FURTHER. ***
     Without this line, a silent detector and a working release are
     indistinguishable in the log - which is the ambiguity that cost the
     2026-11-30 session three attempts.
  5. Wait for 50 pts of ADVERSE move. L2 fires first, because the target is
     8-10x further away than the trigger.
  6. Paste the log. B-1/B-2/B-3 are audited off that one tick.

## NOT PART OF THIS BUILD (named so it is not folded in silently)

  - R4 (b54/D20): 18 of 23 rows still unverified. D-1 is safety-critical.
  - STM v4.02 gaps 1, 2, 4 - Jeff's sequencing, after a tester run with
    SL/BE/trailing enabled plus one SELL sequence.
  - E9-R1 permanently-open rows C-4, D-4, E-3; E-1 owed from b53's C-3.
  - CLAUDE.md section 0 names the WRONG terminal as live. The real runtime
    is D0E8209F77C8CF37AD8BF550E51FF075/MQL5/Experts/TRTM.mq5 (b58, sha
    81491bf1831dcd4f, 6344 lines, matches repo). The path CLAUDE.md calls
    live - 55DBD2FC.../FA_EA/TRTM.mq5 - is FROZEN AT b51, 5729 lines, dated
    2026-10-06. Documentation fix, not code. Awaiting Jeff's confirmation
    that the terminal switch was deliberate.
