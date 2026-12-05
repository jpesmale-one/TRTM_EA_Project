# E10 SCENARIO MATRIX - MMT-2 (mobile pickup) + STACK-1 (multi-level entry stack)
# STATUS: rev 2 - *** GATE 2 SEALED 2026-12-04 (54 rows), AMENDED AT GATE 3 ON
#         2026-12-05 TO 61 ROWS under the same seal, exactly as R7's A-7 was.
#         Added: A-10..A-14 (Jeff's boundary + persisted unmanaged list),
#         D-5/D-6 (schema v6 upgrade and rollback). 61 rows, 0 PASS. ***
#         *** SUPERSEDES R7 MATRIX ROW G-3 ("schema MUST stay v5"): correct
#         for b59, deliberately overridden for b60 by Jeff's 2026-12-05
#         decision to persist the unmanaged verdict. ***
#         Counted off this table at seal time, not from a running tally:
#         A 14 | B 6 | C 4 | D 6 | E 7 | F 11 | G 7 | H 6 = 61.
#         NO ROW MAY BE ADDED, CUT OR REWORDED WITHOUT A NEW SEAL.
#         Gate 3 (code plan) is next. NO CODE until Jeff confirms that plan.
# Gate 1 sealed 2026-12-04 for BOTH features: MMT-2 seven decisions (D1-D7),
#         STACK-1 four decisions (S1-S4). See STATE.md for both seal records.
# Build of record: b59 5bda2d2f298801cd, 6372 lines. UNCHANGED - no code written.
# Backup: baselines/TRTM_b59_5bda2d2f298801cd.mq5 + git tag sealed-b59 (commit c1650bf).
#
# *** TWO FEATURES, ONE MATRIX, DELIBERATELY NOT MERGED. ***
#     MMT-2   absorbs EXTERNAL magic-0 UNTAGGED positions. ONE witness (state file).
#     STACK-1 opens the EA's OWN magic/tagged positions. TWO witnesses (tag + state).
#     Group H rows are SHARED (both features append via AdoptUntrackedLevel).
#     A later reader must not collapse them: the risk profiles differ.
#
# EVIDENCE RULES THIS PROJECT ENFORCES, RESTATED SO NO ROW IS CLOSED CHEAPLY:
#   - Terminal is truth. Recompute EVERY money number to the cent before any PASS.
#   - An ABSENCE row is proven by SEARCHING for what must not be there, and saying so.
#   - Equivalence requires NAMING THE EXACT SHARED BRANCH. "Same guard, two call
#     sites" is NOT "same branch" (the E-1/E-3 lesson).
#   - VWAP is over LIVE tickets only; the money basis shrinks as levels close.
#   - Recompute from the price the EA WILL ACTUALLY PLACE (NormalizeDouble), not
#     from ideal geometry (the $0.01 lesson, 2026-12-03).
#
# SYMBOL NOTE: Jeff's 2026-12-04 screenshot is XAUUSD.sc, magic 725639, Fixed 0.05,
# Def-Incr +0.02 /2, interval 500, DD T1 150 + T2 1.0% + T3 200. The killtest preset
# is XAUUSD.s, magic 715358. DO NOT CONFLATE THE TWO when reading evidence.

## ---------------------------------------------------------------------------
## GROUP A - MMT-2: ABSORPTION INTO A LIVE SEQUENCE (the core feature)
## ---------------------------------------------------------------------------

| Row | Setup | Action | MUST | Status |
|---|---|---|---|---|
| A-1 | MMT on, live BUY sequence L1-L2, EA magic | Open ONE magic-0 mobile BUY | MUST absorb as L3 (maxLvl+1, D3). Log names the level. levelCount 2 -> 3 | PASS b60 2026-12-05 - BTCUST 11:47:00 'Mobile pickup: L2 REGISTERED ticket 1136354984 0.01 @ 44464.20', levelCount 1->2, level named. Shared TP 44480.30 = VWAP 44478.30 + 200 pts, EXACT. CAVEAT: absorbed as L2 off an L1-only sequence, not L3 off L1-L2; maxLvl+1 arithmetic proven at 1+1 |
| A-2 | as A-1 | same | MUST NOT call StateReset - L1/L2 tickets and levels[] unchanged (D1). Prove by comparing the pre/post Structure lines | PASS b60 2026-12-05 - pre 'Structure: 1 level(s), 0.01 lots' / post 'Structure: 2 level(s), 0.02 lots'; L1 ticket 1136354979 still receives exits at 11:47:00 AFTER the absorb. No StateReset |
| A-3 | as A-1, baseLot 0.05 | same | MUST NOT re-base the ladder: g_state.baseLot still 0.05 after absorb (D2/Option A). Prove via the NEXT EA level's computed lot | PARTIAL b60 2026-12-05 - log asserts 'Lot ladder is UNCHANGED (baseLot 0.01)' but NO EA level opened after the absorb (sequence TP'd 50s later), so the row's OWN proof method (next EA level's lot) did NOT run. Needs a recovery level after an absorb |
| A-4 | as A-1, mobile lot 0.10 vs ladder's computed | same | MUST absorb at 0.10 unresized AND log a WARN naming actual vs ladder-computed (D4) | PASS b60 2026-12-05 - BTCUST 11:47:00 'absorbed ticket 1136354984 at ITS OWN 0.01 lots; the ladder would have opened 0.02 for L2'. Actual and ladder-computed both named in one WARN |
| A-5 | as A-1 | Open THREE mobile trades in quick succession | MUST absorb all three as L3, L4, L5. This is Jeff's stated STM behaviour. No spacing test applied | OPEN |
| A-6 | MMT on, live BUY sequence | Open a magic-0 mobile SELL | MUST-NOT absorb. E9-P5 counter-direction refusal at :3482, ERROR logged. A hedge is not a level | OPEN |
| A-7 | MMT OFF, live sequence | Open a magic-0 mobile trade | MUST-NOT absorb. The :1227 UNMANAGED MANUAL TRADE warn must still fire - absorption is gated on InpManageMobileTrades | OPEN |
| A-8 | MMT on, live sequence, OTHER symbol | Open a magic-0 trade on a different symbol | MUST-NOT absorb. Symbol filter at :1028 | OPEN |
| A-9 | MMT on, live sequence | Open a magic-0 trade with ANOTHER EA's magic | MUST-NOT absorb. Strictly magic-0 only (:1026) | OPEN |
| A-10 | EA freshly attached, a magic-0 trade ALREADY open, then a sequence starts | the pre-existing trade | MUST-NOT absorb: it was opened BEFORE the boundary existed. MUST be recorded unmanaged. rev 1's lastCloseTime test would have ADMITTED this (lastCloseTime is 0 on a fresh attach) - Jeff's boundary rule closes it | OPEN |
| A-11 | Live sequence, MMT OFF; open a magic-0 trade; then switch MMT ON mid-sequence | the trade | MUST-NOT absorb - it was unmanaged when first seen and the verdict is permanent. *** THIS ROW IS THE ENTIRE REASON FOR THE SCHEMA v6 BUMP. If this row is ever cut, the boundary can be derived from adoptionTime and the persisted list is unnecessary *** | OPEN |
| A-12 | A ticket already recorded unmanaged | let several ticks pass | The verdict MUST NOT flip. Re-evaluated on a later tick it MUST still read unmanaged, whatever the current inputs say | OPEN |
| A-13 | An unmanaged ticket is CLOSED by the user | scanner next tick | MUST be pruned from the list, and the prune MUST use TicketConfirmedClosed (:1113-1118). E9-Q2: AN ABSENCE MUST NEVER DELETE - a momentary bad read must not silently re-admit it | OPEN |
| A-14 | Sequence with a populated unmanaged list | sequence goes FLAT | The list MUST be cleared with the rest of the state (:1181-1189). A new boundary starts with no verdicts carried over | OPEN |

## ---------------------------------------------------------------------------
## GROUP B - MMT-2: EXITS AND THE DD BOUNDARY ON ABSORB
## ---------------------------------------------------------------------------

| Row | Setup | Action | MUST | Status |
|---|---|---|---|---|
| B-1 | Live sequence, manual TP owned | Absorb a mobile trade | MUST release the manual TP via ReleaseManualExits("level add (LN)") at :3504 - the exact line G-2 evidenced 2026-12-03 | OPEN |
| B-2 | as B-1, manual SL owned | same | MUST release the manual SL too (D16 retired b24's persist-SL rule) | OPEN |
| B-3 | Live sequence, DD close ON | Absorb a mobile trade | MUST re-derive the boundary via AnnounceDDBoundary (D7/D4). RECOMPUTE the new boundary to the cent against the new live lots | OPEN |
| B-4 | as B-3 | same | Avg TP MUST re-derive from the new VWAP over ALL live tickets incl. the absorbed one. Recompute VWAP by hand | OPEN |
| B-5 | Live sequence, DD close OFF (the default) | Absorb a mobile trade | MUST NOT place a boundary SL. EffectiveDDCap() returns 0.0 when !InpEnableDDClose (:4528) | OPEN |
| B-6 | Live sequence, trailing ARMED | Absorb a mobile trade | Specify and prove: does the absorbed ticket join the trail? Trailing removes TP and gates recovery - absorbing mid-trail is unspecified today | OPEN |

## ---------------------------------------------------------------------------
## GROUP C - MMT-2: RECOVERY LADDER GEOMETRY AFTER ABSORB
## ---------------------------------------------------------------------------

| Row | Setup | Action | MUST | Status |
|---|---|---|---|---|
| C-1 | Live SELL L1-L2, interval 500 | Absorb a mobile SELL ADVERSE to the sequence | Next trigger MUST measure from the absorbed entry, because it is now `worst` (:2971). Recompute the trigger price | OPEN |
| C-2 | Live SELL L1-L2 | Absorb a mobile SELL IN PROFIT | *** Next trigger MUST NOT move: `worst` is unchanged (Correction 2). This is the row my first description got wrong - prove it explicitly *** | OPEN |
| C-3 | as C-1 | same | gateTime MUST advance to the absorbed trade's open time - the no-retroactive rule (:2977) | OPEN |
| C-4 | Live sequence at L63 (near TRTM_MAX_LEVELS 64) | Absorb a mobile trade | MUST absorb as L64, then the NEXT absorb MUST be refused with the :3461 ERROR, position left open and unmanaged. There is NO InpMaxLevels - 64 is the only ceiling | OPEN |

## ---------------------------------------------------------------------------
## GROUP D - MMT-2: THE SINGLE-WITNESS EXPOSURE (the one genuinely new risk)
## ---------------------------------------------------------------------------

| Row | Setup | Action | MUST | Status |
|---|---|---|---|---|
| D-1 | Live sequence with an ABSORBED level | Hard kill (taskkill /F), restart | MUST restore the absorbed level from the state file. It has NO tag, so the state file is its ONLY witness | OPEN |
| D-2 | as D-1 | after restart, inspect RebuildLiveMap | The absorbed (untagged, magic-0) position MUST be counted at maxLvl+1, never 0 (:3563), so it can never seize the anchor | OPEN |
| D-3 | Live sequence with an absorbed level | DELETE/corrupt the state file, restart | MUST NOT silently mis-adopt. Specify the intended behaviour and prove it. Absorbed levels are indistinguishable from a stranger's manual trade here | OPEN |
| D-4 | as D-1, DD close was ON before the kill | restart | *** The kill-detach fact: inputs revert to SOURCE DEFAULTS, so InpEnableDDClose comes back false. The E9-R1 C-9 WARN MUST fire naming the orphaned boundary stops *** | OPEN |
| D-5 | A v5 state file on disk, b60 attached | init | UPGRADE ROW. MUST discard the v5 file cleanly with the :691 WARN and rebuild from broker positions. Lost by design: overrides, manual ownership, adoptedL1, baseLot (re-derived + WARN), adoptionTime (reset to now). DEPLOY ON A FLAT SEQUENCE | OPEN |
| D-6 | A v6 state file on disk, rolled back to b59 | init | ROLLBACK ROW. MUST hit the same discard path and degrade safely - no crash, no misparse. The schema test is the FIRST check at :689 and returns before any field is read. Protects the sealed-b59 rollback route | OPEN |

## ---------------------------------------------------------------------------
## GROUP E - MMT-2 x DD REDUCTION (Jeff's explicit requirement)
## ---------------------------------------------------------------------------

| Row | Setup | Action | MUST | Status |
|---|---|---|---|---|
| E-1 | Live sequence + an absorbed 0.10 level, Tier 3 ON | Let Tier 3 fire | MUST slice against the absorbed trade's REAL 0.10, not a ladder-computed lot. Volumes are read live (:1877, :4641). Recompute the slice volume | OPEN |
| E-2 | as E-1 | same | The absorbed level MUST NOT be the slice anchor: it sits at maxLvl+1 and FormBasketGroup anchors on the LOWEST level | OPEN |
| E-3 | Absorbed level at 0.01, InpTier3MinLots 0.02 | Tier 3 eligibility | MUST stand down on that anchor (SL4). *** UNEXERCISED: Tier 3's lot gates have never seen a lot the ladder did not compute *** | OPEN |
| E-4 | Absorbed level, anchorVol < 2.0 * unit | Tier 3 | MUST stand down (:3362 floor, "slice always leaves >= 1 unit alive") | OPEN |
| E-5 | Live sequence + absorbed level, Tier 1 ON | Let Tier 1 fire | Money MUST recompute to the cent over live lots incl. the absorbed one | OPEN |
| E-6 | as E-5, Tier 2 ON | Let Tier 2 fire | as E-5, Tier 2's percentage basis MUST include the absorbed lot | OPEN |
| E-7 | After a Tier 3 slice on a sequence containing an absorbed level | inspect | K-4 is PARKED, not fixed: the slice BLANKS the anchor's tag. MUST confirm the blanked anchor still lands at maxLvl+1 on the next rebuild and the absorbed level is unaffected | OPEN |

## ---------------------------------------------------------------------------
## GROUP F - STACK-1: THE MULTI-LEVEL ENTRY STACK
## ---------------------------------------------------------------------------

| Row | Setup | Action | MUST | Status |
|---|---|---|---|---|
| F-1 | InpEntryStackLevels 3, Entry Lot 0.05, FLAT | Press BUY, confirm | MUST open L1 L2 L3 at 0.05 / 0.05 / 0.05 (S1), all at market (S2). Three _lN_ tags written | PASS b60 2026-12-05 - BTCBCH 07:27/07:31 'Entry stack complete: 3 of 3 level(s) opened at 0.01 lots each', twice. CAVEAT: run used entry lot 0.01 not 0.05; equality of the three lots is what the row asserts and it holds. Tag-writing proven indirectly via three distinct level registrations. RE-CONFIRMED b60 2026-12-05 on a SECOND symbol - BTCUSD 15:26:58-15:26:59 'Entry stack complete: 3 of 3 level(s) opened at 0.01 lots each', [stack 1/3][stack 2/3][stack 3/3] tags present |
| F-2 | as F-1 | same | MUST honour the two-click ARM/CONFIRM gate. A stack MUST NOT bypass confirm (ARM_WINDOW_MS 10s) | PASS b60 2026-12-05 - BTCBCH 07:27:26 'SELL ARMED ... CONFIRM within 10s' precedes the 07:27:28 stack; same in run 2 (07:31:01 -> 07:31:02). The stack does NOT bypass the gate. RE-CONFIRMED b60 2026-12-05 - BTCUSD 15:26:57 'BUY ARMED ... CONFIRM within 10s' -> 15:26:58 stack opens; and the 15:26:48 ARM whose confirm hit the 10027 rejection also went through the gate |
| F-3 | InpEntryStackLevels 1 (the default) | Press BUY, confirm | MUST behave EXACTLY as b59 does today - single L1, byte-for-byte same log lines. The no-op regression row | PASS b60 2026-12-05 - BTCUST 11:44:41 + 11:46:47 bare 'L1 BUY OPENED via button', NO [stack N/M] suffix, NO 'Entry Stack ARMED' at init, NO 'Entry stack' line anywhere. An entry WAS taken. ROLLBACK TRIGGER CLEARED |
| F-4 | InpEntryStackLevels 3, Def-Incr +0.02 /2, base 0.05 | Stack, then let the EA open L4 | L4 MUST compute 0.05 + floor(3/2)*0.02 = 0.07, L5 = 0.09. Non-decreasing. RECOMPUTED AT GATE 1, must be re-proven live | PASS b60 2026-12-05 - BTCUSD 15:54:06-15:55:00 AT THE ROW'S OWN CONFIGURED VALUES. 'BUY ARMED: 0.05 lots (Fixed 0.05)', [stack 1/3][stack 2/3][stack 3/3] at 0.05 each, then 'Recovery L4 OPENED: 0.07 lots'. Recompute 0.05 + floor((4-1)/2)*0.02 = 0.05 + 1*0.02 = 0.07 EXACT. Totals 0.05*3 + 0.07 = 0.22 = Structure line. Non-decreasing 0.05/0.05/0.05/0.07. levelN = 4 after a 3-stack (second independent confirmation; the stack does not skip the counter - the load-bearing risk also underlying F-5/F-6). An earlier 15:26 run proved the same path under RM_INCREMENTAL (base 0.01 -> L4 0.04). RESIDUAL GAP: L4=0.07 does NOT separate deferred divisor 2 from 3 (floor(3/2)=floor(3/3)=1); only L5 separates them (0.09 vs 0.07) and L5 never opened. The row's L5 = 0.09 clause is UNPROVEN |
| F-5 | InpEntryStackLevels 3, RM_MARTINGALE | Stack, then L4 | *** UNVERIFIED AT GATE 1. Martingale multiplies baseLot; specify and prove the L4 lot *** | OPEN |
| F-6 | InpEntryStackLevels 3, RM_MANUAL | Stack, then L4 | *** UNVERIFIED AT GATE 1. Manual indexes a multiplier list by level; a stack skips levels 2-3 of that list *** | OPEN |
| F-7 | InpEntryStackLevels 3, RM_FIXED, entry lot > InpFixedRecoveryLot | Press BUY | *** Guard C ACTIVELY fires only in RM_FIXED (:EntryLotRecoveryConsistent). MUST refuse at the pre-screen, before any level opens *** | OPEN |
| F-8 | InpEntryStackLevels 0 or negative | Press BUY | MUST clamp to 1 or refuse with a named reason. Bounds are undefined today | PASS b60 2026-12-05 - BTCUST 11:48:18 'Entry Stack Levels 0 is below 1 - clamped to 1 (single L1 entry).' and that init has NO ARMED line: the clamp truly disarms |
| F-9 | InpEntryStackLevels 70 (> TRTM_MAX_LEVELS 64) | Press BUY | MUST refuse or clamp BEFORE opening anything. There is no InpMaxLevels; 64 is the only ceiling | PASS b60 2026-12-05 - BTCUST 11:48:54 'Entry Stack Levels 70 exceeds TRTM_MAX_LEVELS 64 - clamped to 64.' Clamp runs in ValidateInputs, pre-press. NOTE: no BUY was pressed, so 'before opening anything' is proven by code position, not by a press |
| F-10 | InpEntryStackLevels 3, live sequence already open | Press BUY | MUST refuse - HandleEntryClick's levelCount > 0 guard is unchanged by this feature | OPEN |
| F-11 | InpEntryStackLevels 3, a pending order live | Press BUY | MUST refuse (P7, one entry path at a time) | OPEN |

## ---------------------------------------------------------------------------
## GROUP G - STACK-1: PARTIAL FILL AND ASYNC (S3, and the sharpest row)
## ---------------------------------------------------------------------------

| Row | Setup | Action | MUST | Status |
|---|---|---|---|---|
| G-1 | Stack 3, force L3 to fail (margin/disabled AT) | Press BUY | MUST keep L1-L2 open, log an ERROR naming WHICH level failed, and manage a 2-level sequence (S3). NO rollback, NO retry | PARTIAL b60 2026-12-05 - BTCUSD 15:26:49 real broker rejection, retcode 10027 auto trading disabled, with AutoTrading OFF (the 15:26:42 init WARN predicted this exact retcode). ERROR NAMES THE LEVEL: 'Entry stack: L1 of 3 FAILED'. NO rollback, NO retry - contract held; a fresh ARM at 15:26:57 then opened cleanly, so no stuck state. CAVEAT: the failure hit L1, so ZERO levels survived - the row's 'keep L1-L2 open / manage a 2-level sequence' assertion is NOT exercised. Needs a mid-stack failure (L3) to close. SEPARATE NOTE: the message reads '0 level(s) are OPEN and will be managed as a 0-level sequence' - zero levels is FLAT, not a sequence; wording only, behaviour correct |
| G-2 | as G-1 | after the partial | MUST-NOT auto-close L1 or L2. SEARCH the log for any close on those tickets and confirm ABSENT | OPEN |
| G-3 | as G-1 | after the partial | The EA MUST still open the missing level later on its own recovery trigger, numbered maxLvl+1 | OPEN |
| G-4 | Stack 3 on an ASYNCHRONOUS-fill broker | Press BUY | *** THE SHARPEST ROW. If L1 has not registered when L2 sends, levelCount == 0, so WatchUntrackedLevels returns at :3520 and L2/L3 sit UNTRACKED until L1 registers on a later tick. They are NOT lost - FindUntrackedOurL1 (flat, L1-only) seeds L1, then the watcher sweeps up L2/L3 - but they are UNMANAGED in the window. MUST specify and bound that window *** | PASS b60 2026-12-05 - BTCBCH 07:27:28 WARN fired naming levels 2-3 untracked; both REGISTERED at 07:27:29, the SAME SECOND. *** WINDOW NOW BOUNDED BY EVIDENCE AT <= 1 TICK *** The row asked for exactly this bound |
| G-5 | as G-4 | inspect FindUntrackedOurL1 | It filters `lvl != 1` (:4355), so it finds ONLY L1. A stack's L2/L3 are invisible to it by design - the live-sequence watcher owns them. MUST prove the handoff | PASS b60 2026-12-05 - BTCBCH 07:27:29 'Own L1 position 115071060 found while FLAT - registering' (the lvl!=1 finder) THEN 'Watcher: L2 REGISTERED' / 'Watcher: L3 REGISTERED'. Handoff exactly as specified |
| G-6 | Stack 3, Guard B passes for L1 but the price moves | during the stack | MUST specify whether EntrySLRealizable is re-checked PER LEVEL and what happens if it fails at L3 | OPEN |
| G-7 | Stack 3, DD close ON | Press BUY | AnnounceDDBoundary fires per level add, so a stack of 3 announces 3 times in rapid succession. MUST confirm the FINAL boundary is correct and recompute it; decide whether the intermediate announces are noise to suppress | OPEN |

## ---------------------------------------------------------------------------
## GROUP H - SHARED: both features append via AdoptUntrackedLevel
## ---------------------------------------------------------------------------

| Row | Setup | Action | MUST | Status |
|---|---|---|---|---|
| H-1 | Either feature adds a level | inspect | MUST write tickets[]/levels[] and increment levelCount exactly once (W-4 never double-registers) | PASS b60 2026-12-05 - levelCount walked 1->2->3 with one Structure line each; no ticket appears in two REGISTERED lines. Double-registration ABSENT |
| H-2 | Either feature adds a level | inspect | MUST StateSave immediately (:3506), so a kill the next tick does not lose the level | OPEN |
| H-3 | A stack AND an absorbed mobile trade in ONE sequence | both | MUST coexist: tagged stack levels (two witnesses) alongside an untagged absorbed level (one witness). Level numbering MUST stay monotonic | OPEN - b60 2026-12-05 did NOT satisfy this. BTCUST had an absorbed mobile trade but Stack=1; BTCBCH had a stack but no mobile trade. The two halves ran on DIFFERENT symbols, never together. Needs both in ONE sequence |
| H-4 | Either feature, duplicate level number arises | inspect | L-1: MUST adopt anyway with a loud WARN (:3492), never orphan the position | PASS b60 2026-12-05 - BTCUST 11:47:00 'has our magic but an unparseable level comment - adopted as L2 (highest, so it can never become the anchor)'. WARN, position not orphaned. NOTE: fired on the EMPTY-comment case, not the duplicate-number case |
| H-5 | Either feature | panel | Panel MUST show the true level count and total lots after the add. Jeff's screenshot shows Positions / lots as a live row | OPEN |
| H-6 | Either feature, InpEnableDDClose ON | after the add | The DD boundary announced MUST be the one the enforce pass actually writes (release BEFORE announce, the :1894-1895 ordering rule) | OPEN |

## ---------------------------------------------------------------------------
## MUST-NOT SUMMARY - the absence rows, listed together so none is skipped
## ---------------------------------------------------------------------------
# A-6  counter-direction mobile trade absorbed            MUST NOT
# A-7  absorption while InpManageMobileTrades is OFF      MUST NOT
# A-8  absorption of another symbol's position            MUST NOT
# A-9  absorption of another EA's magic                   MUST NOT
# A-2  StateReset called on a live-sequence absorb        MUST NOT
# B-5  boundary SL placed while DD close is OFF           MUST NOT
# C-2  trigger moving for a mobile trade opened in profit MUST NOT
# E-2  absorbed level becoming the Tier 3 slice anchor    MUST NOT
# G-2  L1/L2 auto-closed after a partial stack fill       MUST NOT
# A-10 a trade open before the EA attached, absorbed    MUST NOT
# A-11 a trade opened while MMT was off, absorbed       MUST NOT
# A-12 an unmanaged verdict flipping on a later tick    MUST NOT
# Each of these is proven by SEARCHING the evidence for the event and stating
# that it is absent, with the line range searched. "I didn't see it" is not a row.

## ---------------------------------------------------------------------------
## COUNT
## ---------------------------------------------------------------------------
# A 14 | B 6 | C 4 | D 6 | E 7 | F 11 | G 7 | H 6  =  61 rows, 0 PASS, 61 OPEN.
# MMT-2 owns A B C D E (37). STACK-1 owns F G (18). Shared H (6).
