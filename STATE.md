# TRTM SYNC MANIFEST - update with EVERY build delivery
# Resume protocol (repo-based; see CLAUDE.md section 0). First action on
# resume: git status + sha256_16 + wc -l of src/TRTM.mq5 AND the MT5
# runtime copy, all compared to this manifest. Match = aligned in one
# line. Disk + git are truth, never conversation or auto memory.

# ############################################################################
# ### PROBE OUTSTANDING - READ BEFORE ANY SEAL, GATE ZERO, OR DEPLOY #########
# ############################################################################
# STATUS 2026-09-24 (FINAL): NO PROBE IS IN THE TREE. b42 is clean and PROVEN clean:
#   sha256_16 9209dbe131c9d651 / 5112 lines, byte-identical to the pre-probe build,
#   and `grep -ci` for the marker text returns 0. The check_hygiene hook PASSES
#   (exit 0) on the reverted file, having REFUSED (exit 2) the probe build.
#   THE A-1 PROBE RAN AND WAS REVERTED 2026-09-24. It did its job: A-1 PASSED on
#   live evidence (USDCADS 708972, 10:12:46.711). Do not re-run it - the row is closed.
#   The three-layer reminder (hook / this banner / CLAUDE.md section 0 step 6) is
#   PROVEN END TO END: the hook caught a real probe, not just a synthetic test.
# HISTORY: the E9-Q3 / QQ1 option (b) probe was Jeff's call 2026-09-24, built, run and
#   reverted the same day. This banner stays as the STANDING mechanism for the NEXT
#   probe, whenever one is needed - it is not specific to that one.
# THE RULE: a probe NEVER reaches Gate Zero, a seal, or the MT5 tree.
# THREE INDEPENDENT REMINDERS EXIST SO THIS CANNOT BE FORGOTTEN:
#   (1) THIS BANNER - the resume protocol reads STATE.md's header first, every session.
#   (2) .claude/hooks/check_hygiene.sh REFUSES (exit 2) any .mq5/.mqh write containing
#       "TEMPORARY DIAGNOSTIC" or "REMOVE BEFORE ANY SEAL". Tested 2026-09-24: clean
#       b42 passes, a marked file is refused. The hook is the WALL; this banner explains it.
#   (3) CLAUDE.md section 0 step 7 - the resume protocol checks this banner explicitly.
# PRECEDENT: the 2026-08-19 quote probe was reverted BY HAND to a byte-identical build
# with an empty git diff. It worked, but it depended on memory. This does not.
# ############################################################################

build: b60
file: TRTM.mq5
sha256_16: 8bb4184313d16494
lines: 6654
date: 2026-12-05
# *** b60 GATE ZERO CLEARED 2026-12-05 - COMPILES AND RUNS. First live evidence
#   audited same day: 13 matrix rows PASS, 2 PARTIAL, ZERO FINDINGS. F-3 (the b59
#   equivalence row that was the rollback trigger) IS CLEARED with a real entry.
#   REPO src = MT5 runtime = 8bb4184313d16494 / 6654 lines, ALIGNED, no probes.
#   See the 'b60 GATE 5' section at the END of this file for the full audit.
#   NOT YET SEALED - Gate 6 awaits Jeff's explicit word. Previous: b59.
#   DEPLOY NOTE: schema v6 discards the v5 state file ONCE - deploy on a FLAT sequence.
# *** b45 BUILT 2026-10-05, AWAITING GATE ZERO (Jeff compiles). *** E9-R1 drawdown auto
#   close - the inert-input defect. The three DD inputs existed in the dialog since the
#   original layout and NO CODE READ THEM: ticking the box and setting 2% did nothing, and
#   said nothing. Jeff found it by enabling it live and watching it not fire.
#   b45 implements it per locked D1-D6: cap = MIN of the two positive limits, per SYMBOL,
#   percent of BALANCE; enforced as a BOUNDARY SL every leg adopts (broker-held, so it
#   fires with MT5 closed) derived from the FULL ANTICIPATED GRID and re-derived on every
#   STRUCTURAL change. Both-limits-off now REFUSES TO ARM loudly instead of silently.
#   Previous: b44 57bc3811df272e40 / 5224 lines.
#   SCOPE: adds an EVALUATOR, a PROJECTION and a GUARD. Reuses the SEALED ComputeLevelLot()
#     for every projected lot and ONE shared NextLadderPrice() for the interval step, so the
#     projection and the live recovery engine CANNOT drift (matrix B-3, the biggest build risk).
#   b44's E9-Q2 keep logic, the 90-day expiry, the three DD-reduction tiers and state schema v5
#     are ALL UNTOUCHED. The boundary is DERIVED-ONLY - nothing new is persisted, no schema bump.
#   REPO src    = b50 (661444f782485eb4 / 5668)  <- this manifest tracks REPO.
#   MT5 runtime = b44 (57bc3811df272e40 / 5224) *** NOT YET ALIGNED - GATE ZERO PENDING. ***
#     Jeff compiles at the LIVE path; expect "=== TRTM b45 init ===" and a clean self-test.
# E9-Q2-D2: the b43 GATE 4 FAIL fix. An UNKNOWN record is NEVER loaded into g_state - "keep
#   the record" means PRESERVE THE FILE, not resurrect an unconfirmed ticket as a live
#   sequence. Implements sealed matrix rev 2 rows A-7 / A-8 / A-9.
# DELTA FROM b43: +14 lines (2 code, 12 comment). ONE statement changed:
#   `g_state = file;`  ->  `StateReset(g_state); g_state.lastCloseTime = lastClose;`
#   Verified by direct diff against the b43 baseline - nothing else differs but the tag.
# HYGIENE: 0 bare LF, ASCII-only, brace delta -1 (baseline-preserved), paren 0, bracket 0.
# NO new input, NO new global, NO new persisted field, schema STAYS 5, NO new file.
# Prior build: b43 (88fa5ce0cbea7920 / 5210, Gate Zero passed 2026-10-03, NOT sealed - it
#   carries the A-8 defect and must NOT be deployed).
# b43 BUILT 2026-10-02. GATE ZERO PASSED 2026-10-03 00:00:40 (XAUUSDS 715358, clean init).
#   NOT SEALED - Groups A/B verification outstanding (the fixtures).
#   REPO src    = b43 (88fa5ce0cbea7920 / 5210)  <- this manifest tracks REPO.
#   MT5 runtime = b43 (88fa5ce0cbea7920 / 5210) ALIGNED 2026-10-03, verified byte-identical
#     at the LIVE path with 0 probe markers.
# C-4 PASSED AT GATE ZERO, ON EVIDENCE: the init logged "Reconcile complete: FLAT" and
#   NOTHING ELSE NEW. The state file was a flat marker (levelCount 0), so the unchanged
#   `if(haveFile && file.levelCount > 0)` guard correctly SKIPPED the whole classification
#   block. A healthy run gains ZERO new log lines - the UNKNOWN path is unreachable when
#   there is nothing to classify. That is the must-NOT row, closed on a real init.
#   The self-test also PASSED with TRTM_UNKNOWN_MAX_AGE_SEC in scope (no schema impact).
# E9-Q2: directional record management. The EA no longer deletes a position record on an
#   ABSENCE of evidence - deletion requires MT5 to AFFIRM closure via a closing deal.
# HYGIENE: 0 bare LF, ASCII-only, brace delta -1 (baseline-preserved), paren 0, bracket 0.
# DELTA: +98 lines (5112 -> 5210): 58 code, 47 comment, rest blank. NO new input, NO new
#   global, NO new persisted field, state schema UNCHANGED at 5, NO new file.
# Prior SEALED build: b42 (9209dbe131c9d651 / 5112, sealed 2026-10-02, commit 83af0ba).
# *** b42 SEALED BY JEFF 2026-10-02 *** E9-Q3 retcode validity. All six gates cleared.
#   Built 2026-09-24. Gate Zero passed 2026-09-24 (USDCADS) and again on genuinely clean b42
#   2026-10-02 13:14:52 (XAUUSDS) after the probe incident. Gate 4 complete: A-1/A-2/D-3 and
#   C-1/C-2/C-4 on LIVE evidence, the rest on inspection + filtered diff (B-2 inspection-
#   closed on Jeff's call, recorded honestly as such).
#   REPO src    = b42 (9209dbe131c9d651 / 5112)  <- this manifest tracks REPO.
#   MT5 runtime = b42 (9209dbe131c9d651 / 5112) ALIGNED 2026-10-02 13:14 - compiled by Jeff
#     at the LIVE path (Terminal/55DBD2FC.../MQL5/Experts/FA_EA/), verified byte-identical
#     with 0 probe markers. The D0E8209F copy is STALE b41 and is NOT the runtime - see the
#     corrected path note in CLAUDE.md section 0 and the probe incident below.
# E9-Q3: retcode validity. g_trade.Result*() was read after CTrade returned false WITHOUT
#   reaching OrderSend, so the EA reported the PREVIOUS order's retcode as this call's.
# HYGIENE: 0 bare LF, ASCII-only, brace delta -1 (baseline-preserved), paren 0, bracket 0.
# *** THE MANIFEST SHA DESCRIBES THE WORKING / RUNTIME FILE, NOT THE GIT BLOB. ***
#   git normalizes CRLF -> LF on commit in this repo, so the committed blob of the SAME
#   content hashes DIFFERENTLY: working 9209dbe131c9d651 (256167 bytes, 5112 CRLF, 0 bare
#   LF) vs `git show HEAD:src/TRTM.mq5 | sha256sum` 8893ec931e1cf706 (251055 bytes, 5112
#   bare LF). The 5112-byte gap is exactly the stripped CR bytes; content verified
#   IDENTICAL ignoring EOL. This is PRE-EXISTING repo behaviour, not a b42 change - b41
#   behaves the same. The manifest tracks the file MetaEditor compiles and section 0
#   hashes, which is correct. A `git show | sha256sum` mismatch is EXPECTED and is NOT
#   drift - do not declare a STOP on it.
# DELTA: +49 lines (5063 -> 5112). NO new input, NO new global, NO new persisted field,
#   state schema UNCHANGED at 5. Exactly ONE deletion in the whole diff: the build tag.
# Prior SEALED build: b41 (d2354c4c1269874e / 5063, 2026-08-19).
# b41 SEALED BY JEFF 2026-08-19. E9-M1 reconcile discriminator + state schema 4 -> 5.
#   REPO src    = b41 (d2354c4c1269874e / 5063)  <- this manifest tracks REPO.
#   MT5 runtime = b41 (d2354c4c1269874e / 5063) - DEPLOYED on a FLAT sequence 2026-08-19
#     19:50 (Doo XAUUSD.s, magic 715358) per b41-C1's condition. Repo and runtime ALIGNED.
# GATE ZERO: PASSED 2026-08-19 - 0 errors, 0 warnings, AFTER the K-4 withdrawal (the only
#   warning was the withdrawn code's string->number conversion).
# HYGIENE: 0 bare LF, ASCII-only, brace delta -1 (baseline-preserved), paren 0, bracket 0.
# DELTA: +89 lines (4974 -> 5063). NO new input, NO new global. TWO new PERSISTED fields.
# GATE 4 CLOSED ON EVIDENCE 2026-08-19 (tests/2026.08.19 212941.548..txt):
#   B-1 the row RUN H FAILED - reconcile no longer adopts the EA's own applied TP.
#   B-2 discriminator proven: a removal REVERTED, a real edit ADOPTED, back to back.
#   D-1 Tier 3 fire recomputed INDEPENDENTLY on BOTH derivations, agreeing to 8 decimals.
#   C-1..C-5 closed at deploy (self-test PASS, the strengthened discard WARN fired verbatim).
# SCOPE CUT, ON THE RECORD: K-4 (Group A, rows A-1..A-8) was WITHDRAWN at Gate Zero when
#   the fix proved impossible as planned - CTrade cannot comment a close. Those rows are
#   NEITHER CLOSED NOR FAILED, and K-4 is parked to E9. b41-S1's escape hatch fired in the
#   opposite direction from the one it predicted.
# Prior SEALED build: b40 (2e902e9032d820a9 / 4974, documentation-only, 2026-07-30).
# b40 - DOCUMENTATION-ONLY BUILD, 2026-07-30. NOT a behaviour change.
#   REPO src    = b40 (2e902e9032d820a9 / 4974)  <- this manifest tracks REPO.
#   MT5 runtime = b40 (2e902e9032d820a9 / 4974) - DEPLOYED + RECOMPILED by Jeff
#     2026-07-30, verified byte-identical to repo. EA re-initialized "=== TRTM b40
#     init ===" on XAUUSD.s (magic 715358), self-test PASS, Reconcile FLAT, stops
#     level 100 pts. Repo and runtime ALIGNED - the resume protocol should say so.
# WHY: the file header still claimed Stage 5 "[>] in progress" and Stages 6/7 "[ ]"
#   unbuilt - both sealed weeks ago - and four other comment blocks asserted states that
#   had since become false. A comment that lies is worse than no comment: the next cold
#   start reads it as truth.
# PROVEN COMMENT-ONLY: `git diff -U0` filtered to non-comment lines shows EXACTLY ONE
#   changed line on each side - "#define TRTM_BUILD b39" -> "b40". Nothing else
#   executable was added or removed. b40 is BEHAVIOURALLY IDENTICAL to b39, so every
#   b39 Gate 4 evidence row carries forward UNCHANGED and needs no re-run.
# SIX FIXES:
#   1. File header - stage status was 3 builds stale. Now lists Stages 1-10 sealed,
#      E1/E4/E5/E6/b39 sealed (with b39's caveat named), backlog, and a note that the
#      "Stage N (bNN)" / "E4 C-1" / "matrix W-3" markers are the AUDIT TRAIL, not noise.
#   2. NormalizeSymbol - "Stage 2 WILL reuse this" (it shipped). Now also records the
#      E9-P2 consumer and the W-7 evidence: XAUUSD.s -> XAUUSDS (715358) vs XAUUSD+ ->
#      XAUUSD (758105), so Jeff's two accounts CANNOT collide.
#   3. StateSave/Load header - "later stages" (they are done). Now states the b2 flat-
#      marker rule instead.
#   4. Exit-engine header - said avg-entry TP and SL re-anchoring were "DORMANT until
#      Stage 4" and that ALL manual edits are reverted. Both false since Stage 4/Stage 8:
#      every exit path is live, and b24-b28 CLASSIFY non-zero manual edits (adopt or
#      refuse) rather than blanket-revert. Also records E1's lot-weighted VWAP basis.
#   5/6. Two comments written during b39 cited LINE NUMBERS that b39's own edits then
#      shifted (ComputeRecoveryTrigger "2009-2011", Reconcile's baseLot WARN "2766+").
#      Replaced with function-name references - line numbers rot on every build.
# GATE ZERO: PASSED 2026-07-30 - 0 errors, 0 warnings, 2214 ms, cpu='X64 Regular'.
# HYGIENE: 0 bare LF, ASCII-only, brace/paren/bracket deltas all 0.
# DELTA: +35 lines (4939 -> 4974), all comment text.
# Prior SEALED build: b39 (12c69766c709bd0d / 4939, sealed 2026-07-30, commit aed4b26).
# b39 SEALED BY JEFF 2026-07-30 - WITH ONE EXPLICIT CAVEAT, SEE BELOW. Async-fill
# registration hotfix, implemented per the CONFIRMED plan docs/B39_PLAN_2026-07-29_gate3.md
# (10 touch points) + TP-11 (E9-P6) added at a post-build audit. GATE ZERO PASSED,
# DEPLOYED, GATE 4 CLOSED WITH CAVEAT, SEALED.
# b39 superseded E6-b38. SUPERSEDED IN TURN by b40 (documentation-only, see the header
# above) - b40 is BEHAVIOURALLY IDENTICAL, so everything below stands unchanged.
#   b39 identity for the record = 12c69766c709bd0d / 4939, deployed 2026-07-29.
# *** SEAL CAVEAT - RETIRED 2026-08-18 ON LIVE EVIDENCE (Jeff's word) ***
#   The caveat below stood from the b39 seal until 2026-08-18. It is now RETIRED: the
#   watcher ADOPTED A POSITION on the Cent LIVE account, unprompted, and the three-line
#   retirement signature the caveat itself specified appeared in order. Evidence and the
#   row-by-row audit are in the Gate 4 log section "WATCHER CAVEAT RETIRED". A-1 and
#   W-1..W-5 are CLOSED ON EVIDENCE; W-6 is closed SPLIT (see there). The caveat text is
#   preserved verbatim below because the reasoning that produced it is still the record of
#   why those rows were ever inspection-only - do not delete it, and do not read it as
#   still-open.
#   [HISTORICAL, SUPERSEDED] "A-1 and W-1..W-6 closed on CODE INSPECTION, NOT EVIDENCE.
#   WatchUntrackedLevels has never adopted a position in any run. On Vantage the
#   TRADE_RETCODE_PLACED signature is ROUTINE (reproduced live, Run 5) but the fill lands
#   within the tick, so the fast path never missed. The registration MISS behind the
#   2026-07-27 incident is a TIMING TAIL, not reproducible on demand on any account
#   available. Jeff will not run further tests on the Cent LIVE account to chase it.
#   PARKED: if it recurs, the journal is the reproduction - 'order accepted but no
#   position yet' -> 'Watcher: L<n> REGISTERED' -> 'Exits applied' closes the rows on live
#   evidence; an orphan with NO watcher line is a b39 DEFECT, capture the log and reopen."
# GATE 4 CLOSED ON EVIDENCE: R-1 R-2 R-3 R-4 (no regression, 3 brokers, tester + live +
#   restart-with-open-positions), A-3, A-5, O-3, O-4 (the last three proven ON THE LIVE
#   CENT ACCOUNT that produced the incident), K-3, TP-10, E9-P2 (normalized comparator on
#   3 suffixes .s / + / .sc). Two Tier 3 fires recomputed to the cent on BOTH derivations.
#   PLUS, 2026-08-18: A-1, W-1, W-2, W-3, W-4, W-5 on live evidence; W-6 split.
# ALSO OPEN ON INSPECTION: L-1..L-4 (need a deliberately corrupted comment), F-1..F-5
#   (flat-state rebuild never triggered), K-1/K-2/K-4 (Run H not run).
#   [A-1 and W-1..W-6 were on this list until 2026-08-18 - now closed on evidence, see the
#    retirement note above. W-6's complexity half remains inspection-only by nature.]
#   [K-1/K-2(b) CLOSED ON EVIDENCE and K-4 CLOSED AS **FAIL** by RUN H 2026-08-18. Only
#    K-2(a) remains inherited. L-1/L-2/L-4 still inspection-only; L-3 now DEFENDED on live
#    evidence. See "RUN H - EXECUTED 2026-08-18".]
# GATE ZERO: PASSED 2026-07-29 - 0 errors, 0 warnings, 2590 ms, cpu='X64 Regular',
#   compiled from the REPO copy with MetaEditor64 (Vantage terminal build) against the
#   D0E8209F MQL5 include tree. The .ex5 and compile log were deleted after witnessing -
#   they are build artifacts, and the MT5 tree was NOT touched.
# HYGIENE: 0 bare LF, ASCII-only (0 bytes > 127), brace/paren/bracket deltas all 0 and
#   identical to the b38 baseline. No new input, no new global, NO NEW PERSISTED FIELD,
#   no state-schema change (R-3 by construction).
# DELTA: +265 lines (4674 -> 4939) across ELEVEN touch points, per the CONFIRMED plan
#   docs/B39_PLAN_2026-07-29_gate3.md + TP-11 (E9-P6, added at post-build audit).
# GATE ZERO RE-RUN after TP-11: 0 errors, 0 warnings, 2134 ms. Hygiene re-verified
#   (0 bare LF, ASCII-only, all delimiter deltas 0).
# CARRIED FORWARD to the next build (NOT fixed in b39):
#   (1) Run H (K-1/K-2) against an actual SLICED anchor on Vantage, + K-4 (do comments
#       survive a PARTIAL CLOSE on Vantage). Overdue since the E6 seal.
#       [DONE 2026-08-18: RUN EXECUTED. K-1 and K-2(b) PASS on evidence; K-4 answered and
#        it is a FAIL - comments do NOT survive, and the cause is TRTM's own untagged
#        slice order. NEW WORK ITEM: tag the slice order in SliceLegAtMarket (Gate 1).]
#   (2) T3-DS1 dashboard visual confirm (display-only, no money path).
#   (3) E9: O3 filling-mode negotiation, O4 netting guard, O5 exemode init guidance,
#       O6 comment-integrity detection, PLUS b39's own deferrals - the never-filled
#       timeout (E9-O2e), account-scoped identity (W-7), and unifying
#       AdoptionCandidateExists with TryAdopt (they duplicate admission logic today
#       and MUST be kept in step - see E9-P6).
# Prior SEALED build: E6-b38 (f7766c859e4d3c7a / 4674, sealed 2026-07-26, commit
#   8722fcc). b39 is UNCOMMITTED as of the seal - committing it is Jeff's call.
# E6-b38 SEALED BY JEFF 2026-07-26. Drawdown Reduction Tier 3 (partial-lot anchor
# slice) implemented per the CONFIRMED plan docs/E6_PLAN_2026-07-26_gate3.md (8 touch
# points, +106 lines 4568->4674). GATE ZERO PASSED, DEPLOYED, GATE 4 CLOSED, SEALED.
# E6-b38 is now the CURRENT SEALED BUILD (supersedes E5-b37).
#   REPO src    = E6-b38 (f7766c859e4d3c7a / 4674)  <- this manifest tracks REPO.
#   MT5 runtime = E6-b38 (f7766c859e4d3c7a / 4674)  - byte-identical to repo, no
#     deploy drift. Resume protocol should now show repo and runtime ALIGNED.
# GATE ZERO: compiled 2026-07-26 12:34:12 in Jeff's terminal - 0 errors, 0 warnings
#   (metaeditor.log; re-witnessed in-session at Jeff's request after an earlier
#   01:48:22 compile of the same byte-identical source, also 0/0). TRTM.ex5 rebuilt
#   12:35:02; EA re-initialized "=== TRTM E6-b38 init ===" on XAUUSD.s + BTCUST,
#   self-test PASS, Reconcile FLAT.
# GATE 4: CLOSED 2026-07-26. docs/E6_VERIFY_CHECKLIST.md - 36 rows: 32 closed on LIVE
#   evidence, 2 CODE-GUARANTEED (PR2/PR3, jump-only per the sealed E5 T2-PR1 precedent),
#   2 INHERITED (K1/K2, Run H not run - Jeff's call, residual risk recorded), 1
#   dose-response (T3-3), 1 display not visually confirmed (DS1, non-blocking).
#   TEN tester runs on XAUUSD.s real ticks -> 19 Tier 3 fires + 3 Tier 1 + 1 Tier 2, every
#   one recomputed to the cent on BOTH derivations (leg-by-leg AND marginPts x sumVol),
#   never disagreeing once.
# CARRIED FORWARD to the next build (NOT fixed now - a comment-only edit would re-bump the
#   manifest sha and break this seal's build identity):
#   (1) stale EvaluateBasketClose header comment 2300-2308; (2) Run H against an actual
#   sliced anchor before live deployment; (3) DS1 visual confirm.
# Prior SEALED build: E5-b37 (compiled+deployed+verified 2026-07-25, all 34 E5
# rows). E6-b38 is COMMITTED (8722fcc) and PUSHED (origin/main = 8722fcc); E5-b37
# (d094c65) and E4-b36 went up with it. Hygiene: 0 bare LF, ASCII-only, brace delta
# -1 (baseline-preserved), parens balanced; no new global, no new persisted field.

## b41 - GATE 1 OPEN (2026-08-18). TWO DEFECTS, ONE BUILD, TWO GATES, SEQUENCED.
LOCKED DECISION b41-S1 (scope + sequencing, Jeff's call 2026-08-18): ONE BUILD carrying
  BOTH the K-4 comment fix and the E9-M1 manual-TP-at-reconcile fix, but with SEPARATE
  Gate 1s run in sequence - K-4's decisions locked FIRST and its touch point landed
  FIRST, E9-M1's gated behind a diagnostic question that must resolve before it is scoped.
  WHY: both defects can only be verified against the SAME test shape - a sequence run to
  4+ levels, a Tier 3 fire, then a restart over the sliced anchor (exactly Run H's shape,
  now proven producible on the Vantage demo). One build means ONE such run instead of two.
  WHY SEQUENCED RATHER THAN MERGED: they are not equally ready. K-4's root cause is PROVEN
  from the broker report (untagged slice order), is one touch point, and needs NO state-
  schema change. E9-M1's leading fix candidate (persist lastAppliedTP/SL) IS a state-schema
  change, and it still carries an unresolved diagnostic question (below). Gating them
  together would put a one-line emission fix behind a schema change in the same unsealed
  build - and K-4 is the one with a live consequence today (every sliced position loses its
  identity, contained only by b39's O2b guard).
  ESCAPE HATCH, EXPLICIT: if E9-M1 does not resolve cleanly at its Gate 1, K-4 SHIPS ALONE
  as b41 and E9-M1 waits for b42. No coupling penalty is accepted to keep them together.
  REJECTED: (a) two separate builds - honest but costs two multi-level live runs, and the
  second would re-run the identical setup for no new coverage; (b) one build, one merged
  Gate 1 - fewer gate cycles, but couples a schema change to an emission fix and blocks the
  urgent item behind the harder one; (c) K-4 alone now, E9-M1 never scheduled - rejected,
  E9-M1 is a live misclassification on a money path and parking it indefinitely is how it
  gets forgotten.
GATE 1a (K-4) - OPEN, decisions being taken now.
LOCKED DECISION K4-D1 (slice order comment, Jeff's call 2026-08-18): THE SLICE ORDER
  CARRIES THE ANCHOR'S EXISTING TAG, RE-DERIVED from the same builder that writes it on
  open (the "_l" + level + "_" + buy/sell idiom at 2231). The position comment is therefore
  overwritten with the STRING IT ALREADY HAD, so it survives the partial close unchanged.
  ParseTag (671) keeps working untouched, RebuildLiveMap parses the real level, and b39's
  O2b fallback never fires on a sliced anchor. This restores the invariant E6's K-1
  inheritance argument ASSUMED but never verified ("level survives a partial close").
  WHY MINIMAL: the fix makes the slice comment-NEUTRAL rather than comment-DESTROYING, and
  it reuses an existing sealed builder instead of inventing a format. CTrade's
  PositionClosePartial has a comment overload, so this is a parameter addition, not a
  rewrite of SliceLegAtMarket.
  REJECTED: (a) a distinct slice marker (e.g. _l1_buy_s) recording that a slice occurred -
  genuinely useful for E9-O6 comment-integrity work, but ParseTag would have to tolerate
  the suffix, pulling SEALED Stage 1 comment PARSING into a build that otherwise only
  touches comment WRITING; (b) echo the anchor's current comment back verbatim via
  PositionGetString - cannot drift from the builder, but silently re-blanks a position
  whose comment is ALREADY empty (an adopted magic-0 L1, or anything sliced twice before
  this fix), which is exactly the failure case being repaired.
  NOT RETROACTIVE, ACCEPTED: positions already sliced under b40 keep their blank comments
  and will still hit the O2b guard on restart. That is fine - O2b is proven to work
  (Run H, 2026-08-18).
LOCKED DECISION K4-D2 (how the tag is re-derived, Jeff's call 2026-08-18): EXTRACT A
  SHARED HELPER. The tag builder is currently THREE INLINE LINES (2229-2231) inside the
  recovery-open path, and SliceLegAtMarket is a different function with no access to it.
  Extract BuildLevelTag(level, dir) and call it from BOTH sites, so there is exactly ONE
  definition of the tag format.
  WHY: option (b) below would duplicate the format across two call sites - which is
  PRECISELY the maintenance hazard already logged as E9-P6 (AdoptionCandidateExists
  duplicating TryAdopt's admission logic and needing to be kept in step). That hazard was
  accepted once, inside a hotfix, under protest. Knowingly creating a SECOND instance of
  the same pattern is a step backwards, and the whole point of K-4's fix is that a tag
  which silently diverges from its parser is what caused this defect class.
  COST ACCEPTED: this edits the SEALED Stage 4 recovery-open path - three lines become one
  call. Behaviour-identical by construction, and provable the way b40's comment-only claim
  was proven: a filtered diff showing the open path's emitted string is unchanged. Gate
  Zero + a live re-run of the recovery-open path (any multi-level sequence) must both
  confirm the tag on a NEWLY opened level is byte-identical to b40's.
  REJECTED: (a) duplicate the three lines inside SliceLegAtMarket - zero sealed-code edit,
  but creates the E9-P6 hazard a second time deliberately; (b) read the anchor's live
  comment and pass it through with a rebuild fallback - this is rejected D1 option (c)
  wearing a hat, and adds a branch to a money path for a case O2b already covers.
  SIGNATURE NOTE (implementation detail for Gate 3, not a locked decision):
  SliceLegAtMarket takes (ticket, level, sliceVol) and does NOT currently carry direction.
  It can either take a dir parameter or read g_state.direction, which is available
  globally. Parameter preferred for testability; either is acceptable.
GATE 1b (E9-M1) - DIAGNOSTIC RUN AND RESOLVED 2026-08-18. UNBLOCKED.
  FINDING: the Cent-account case is NOT a defect (full reasoning in the E9-M1 section's
  "SCOPE CORRECTED" block). E9-M1 therefore has EXACTLY ONE instance - the reconcile
  misclassification proven by Run H - and the fix scope NARROWS accordingly: one code path
  (ReconcileManualExits), one cause (g_lastAppliedTP/SL are runtime-only and reset on init),
  and the leading candidate (a) persist lastAppliedTP/SL is now the obvious shape rather
  than one of three guesses.
  CONSEQUENCE FOR b41-S1's ESCAPE HATCH: it is NOT needed. E9-M1 resolved cleanly, so both
  fixes proceed into one build as intended.
  STILL A STATE-SCHEMA CHANGE: candidate (a) adds persisted fields, so the schema version
  and StateLoad's back-compat path are in scope for the matrix (schema is currently 4).
  A b40-written state file MUST still load - that is a MUST-NOT row.
LOCKED DECISION E9M1-D1 (how reconcile learns what the EA last applied, Jeff's call
  2026-08-18): PERSIST lastAppliedTP / lastAppliedSL in the state file and SEED the runtime
  globals from it at load. The b25 anti-oscillation guard already exists and is
  sealed-proven; it simply cannot see across an init because g_lastAppliedTP/SL are runtime
  globals (1041) reset to 0.0 (1082). Persisting them lets the EXISTING guard do its job
  after a restart. Exact, no inference.
  REJECTED (a) DERIVE at reconcile - recompute the target from the PERSISTED level set and
  treat a matching broker value as the EA's own. Philosophically tidier and consistent with
  E4/E5/E6's "derive everything per tick" principle, but IT FAILS ON THE EXACT CASE THAT
  PRODUCED THE BUG: Run H's restart followed a Tier 3 SLICE, so the level set and lot
  weights had changed between the EA's last write (4401.17) and the reconcile. The
  derivation reproduces 4401.67, not 4401.17, and the guard still misses. Derivation only
  works when nothing changed while offline - which is the case that does not need a guard.
  REJECTED (b) SUPPRESS manual-TP adoption at reconcile when the recomputed target differs
  only because the level set changed. Smallest change, no schema bump, but it discards a
  GENUINE trader edit made while the EA was offline - which is precisely what M7-5 exists
  to honour. Sacrifices a sealed, deliberate feature to dodge a schema version.
  SCHEMA COST - CORRECTED 2026-08-18 AFTER READING StateLoad, AND IT IS BIGGER THAN FIRST
  STATED. An earlier draft of this decision claimed back-compat was "clean by construction"
  because an absent key defaults to 0. THAT IS WRONG. StateLoad (588-590) rejects the
  ENTIRE FILE on any schema mismatch: "schema mismatch or missing (found %d, expected %d)
  - discarding file". So bumping 4 -> 5 means a b40-written state file is DISCARDED on the
  first init after deploy, not loaded with defaults.
  WHAT DISCARDING ACTUALLY COSTS: the file carries direction, tickets, levels, baseLot,
  adoptedL1, the override flags, manualTP/SL and the timestamps. Discarding it forces
  Reconcile down its rebuild-from-broker path - which is EXACTLY the path Run H just proved
  works (T3-K1 PASS, rebuilt 4 levels/0.23 lots correctly from positions alone, including
  a sliced anchor with a BLANK comment). The real exposures are the fields that CANNOT be
  rebuilt from positions: the override flags and any live manualTP/SL.
  THIS IS NOW A GATE 2 MATRIX QUESTION, NOT A SETTLED COST. Three shapes to weigh there,
  none locked yet: (i) accept the discard and require deploy on a FLAT sequence (operational
  constraint, zero code); (ii) make StateLoad accept schema 4 as a readable legacy version,
  defaulting the two new keys - a real back-compat path, but it edits SEALED persistence
  code; (iii) do not bump the schema at all - add the keys and leave the version at 4, which
  makes b40 and b41 files mutually readable but silently mis-versioned, and is the option I
  would argue AGAINST on record-integrity grounds.
  MUST-NOT ROW REGARDLESS: no state-file transition may silently lose an ACTIVE override
  flag or a live manualSL. If the chosen shape can lose them, the deploy procedure must
  say so explicitly.

LOCKED DECISION E9M1-D2 (the Cent-account first-adoption ordering, Jeff's call
  2026-08-18): ACCEPT CURRENT BEHAVIOUR. NO CHANGE, NO NEW BACKLOG ITEM.
  THE QUESTION: at the Cent sequence's L2 open, the per-tick order was RELEASE (nothing to
  release - manualTP was still 0) -> ADOPT (Jeff's 4407.20, seen by the classifier for the
  first time) -> APPLY. So the manual TP survived a structure change not because the
  release failed, but because adoption happened AFTER it in the same tick. Jeff's stated
  intent ("a manual TP should only survive as long as the current state is intact") could
  be read as requiring first-time adoption to be suppressed on a structural tick.
  DECIDED: current behaviour stands. The TP was honoured because the EA genuinely had no
  computed alternative to assert (single level -> AvgTP not computable), and the moment one
  existed the release fired correctly - proven live at Run H 16:48:00, where the computed
  target took over on L5's open with no re-adoption. The window in which a manual TP can
  outlive its structure is NARROW: only before a second level exists.
  REJECTED: suppressing first-time adoption on the same tick as a structural change. It
  would need its own Gate 1, a change to SEALED b24 adoption semantics, and a matrix row
  for the trader who legitimately edits DURING a level add. Cost is not justified by a
  window this narrow.

## b41 GATE 2 - **SEALED 2026-08-19 BY JEFF**. docs/B41_MATRIX.md rev 1, 26 rows.
GATE 2 CLOSED. No row may change without Jeff re-opening the seal. Gate 3 (code plan) may
now be drafted. FOUR OBLIGATIONS carried onto that plan, recorded in the matrix's seal
block: (1) show how the new lastApplied discriminator composes with M7-8's releasedTP at
2816; (2) deploy note says DEPLOY ON FLAT + C-4's WARN names what a discard drops;
(3) prove the recovery-open path edit behaviour-identical by FILTERED DIFF; (4) state the
touch-point count and expected line delta up front for Gate Zero to check.

## b41 GATE 2 - matrix history (drafted 2026-08-18)
docs/B41_MATRIX.md drafted. 4 groups, 25 rows (A-1..A-8 K-4; B-1..B-8 E9-M1; C-1..C-4
schema; D-1..D-5 regression). MUST-NOT rows: A-3, A-4, B-2, B-3, C-1, D-1, D-2, D-3.
THE TWO ROWS THAT DEFINE THE BUILD: A-1 (a slice leaves the anchor's comment intact) and
B-1 (reconcile does not adopt the EA's own computed TP) - both are rows RUN H FAILED.

FINDING MADE WHILE DRAFTING - E9-M1 IS NARROWER AND SAFER THAN STATED AT GATE 1:
  Reconcile ALREADY HAS this guard. b28's M7-8 (2744-2757) keeps `releasedTP` precisely so
  the M7-5 branch cannot re-adopt the EA's own pre-kill propagation as a trader edit; its
  own code comment calls it "the reconcile-path analogue of the b25/M5-6 discriminator".
  It did not fire in Run H because it arms ONLY when g_state.manualTP > 0.0 - a MANUAL TP
  owned before the kill. Run H's 4401.17 was purely COMPUTED, so releasedTP stayed 0 and
  M7-5 adopted freely.
  => E9-M1 is the SAME DEFECT CLASS AS M7-8, ONE CASE WIDER: the EA's own stale write goes
     unrecognised when the value was COMPUTED rather than MANUAL. Persisting
     lastAppliedTP/SL GENERALISES a sealed, working idiom rather than introducing a new
     mechanism - lower risk than Gate 1 assumed. It also creates an obligation: B-3 must
     prove the new guard does not shadow or duplicate M7-8, since both now sit on the same
     branch.

ALL THREE QUESTIONS ANSWERED 2026-08-19 - MATRIX READY TO SEAL (26 rows).
LOCKED DECISION b41-C1 (Q1, schema shape): SHAPE (i) - bump TRTM_STATE_SCHEMA 4 -> 5,
  accept the discard of a b40 file, DEPLOY ON A FLAT SEQUENCE.
  THE FACT THAT DECIDED IT: StateSave runs at the END of Reconcile (2980) on EVERY init, so
  the discard is repaired within the SAME OnInit - load discards -> rebuild from broker ->
  save schema 5, milliseconds apart. Every restart after that first init (crash, power
  loss, MT5 update, chart change) loads normally. THE CRASH SCENARIO THEREFORE DOES NOT
  DISTINGUISH (i) FROM (ii); the whole difference reduces to ONE controllable event.
  (An earlier analysis in this session claimed the exposure ran "until the first b41 state
   write" and implied an ongoing risk across restarts. WRONG - corrected by reading the
   save sites. Recorded so it is not re-derived.)
  NOT RECOVERABLE if b41 is deployed over a LIVE sequence: the override flags, manualSL,
  and adoptedL1 (the last is the serious one - the position would go unmanaged). Deploy on
  flat eliminates all three.
  REJECTED (ii) legacy-read schema 4: buys protection for a single controllable init and
  pays with a permanent silent-partial-load pattern on the gate every state read passes
  through; the self-test would stay GREEN on a subtly wrong legacy branch (it only
  exercises the new path); it invites unsafe extension at the next bump where a field's
  MEANING changes; rollback to b40 discards a schema-5 file anyway, so the symmetry it
  implies is false; and it does not close the adoptedL1 hole (see E9-M4).
  REJECTED (iii) no bump: two formats sharing version 4 forfeits the versioning invariant
  and contradicts the contract at line 152.
  CONDITIONS ATTACHED: (1) C-4 strengthened - the discard WARN must NAME what was lost;
  (2) the b41 deploy note must say DEPLOY ON A FLAT SEQUENCE. Both are matrix obligations.
  HONESTY NOTE recorded in the matrix: C-1 is closed BY PROCEDURE, not by construction.
Q2 (A-6, O2b) and Q3 (B-3, M7-8) both ANSWERED: close on INSPECTION. A-6 rests on Run H's
  live evidence that a blank comment yields "counted as L1" and never becomes the anchor;
  exercising it freshly would pull L-1..L-4's deliberate-corruption setup into scope. Q3
  carries an obligation onto the Gate 3 plan: show the branch order at 2816 and state how
  the new discriminator composes with M7-8's releasedTP.

ALSO SURFACED BY THIS ANALYSIS: E9-M4 (adoptedL1 unrecoverable on ANY state-file loss).
  Standing property of b40 today, not a b41 defect. Parked - see its own section.

## b41 GATE 3 - PLAN DRAFTED 2026-08-19, NOT CONFIRMED
docs/B41_PLAN_2026-08-19_gate3.md. TEN touch points, all in src/TRTM.mq5, expected delta
~+61/-10 (net ~+51, 4974 -> ~5025). NO new input, NO new global; TWO new PERSISTED fields
(lastAppliedTP/SL) and schema 4 -> 5.
ALL FOUR MATRIX OBLIGATIONS DISCHARGED IN THE PLAN:
  (1) The discriminator composition is spelled out: b41 INSERTS a second "EA's own" test
      AFTER M7-8's, never replacing it. M7-8 is tested FIRST, so where both could claim the
      same value (a manual TP that was also the last applied) M7-8 wins and its sealed log
      wording is preserved. b28's behaviour is bit-identical in every case it already
      covered; b41 only catches what M7-8 declined (releasedTP == 0). ORDER MUST NOT BE
      SWAPPED - that ordering is what makes B-3 true.
  (2) C-4's new WARN text is written out in full, naming override flags / manual SL /
      adopted-L1 as what a discard drops, plus the deploy-on-flat instruction.
  (3) The recovery-open edit is a VERBATIM lift of 2229-2231 into BuildLevelTag, to be
      proven by filtered diff against the Run H baseline strings (xauusd_l2_buy ..
      xauusd_l8_buy).
  (4) Touch-point count and line delta stated up front for Gate Zero to check.
BUILD ORDER: K-4 first (TP1/2/10), then persistence+schema, then the discriminator - so a
  failure in the later steps still leaves a coherent K-4-only build and b41-S1's escape
  hatch usable without unpicking work.
STALE COMMENT FOUND: 1038-1040 says g_lastAppliedTP/SL are "deliberately NOT persisted:
  under policy A ... (scenario S7)". POLICY A WAS RETIRED WITH b24 (see line 1742 of this
  file), so E9M1-D1 is not contradicting a live decision - it is updating a comment that
  outlived its reasoning. The plan says so explicitly so no cold read misreads it.
ONE OPEN QUESTION (QP1): whether to also SEED the runtime globals from the file at
  reconcile. Strictly more correct but beyond the minimum B-1 needs. RECOMMEND INCLUDE -
  excluding it leaves a one-apply-cycle blind window after every restart, the same class of
  hole as E9-M1 itself.

## b41 SCOPE CUT 2026-08-19 - K-4 WITHDRAWN AT GATE ZERO, E9-M1 SHIPS ALONE
GATE ZERO DID ITS JOB. The K-4 fix does not compile as planned:
  "implicit conversion from 'string' to 'number'" at the PositionClosePartial call.
ROOT CAUSE - A GATE 3 PLANNING ERROR, MINE: the plan stated "CTrade's
  PositionClosePartial has a comment overload, so this is a parameter addition, not a
  rewrite". IT DOES NOT. The signature is (ticket, volume, ulong DEVIATION) and the
  implementation NEVER sets m_request.comment - only PositionOpen does (Trade.mqh 334).
  The overload was INFERRED from PositionOpen's shape and never verified against the
  header. Verified now, after the fact: Trade.mqh 104-105 and 599-640.
HOW IT WOULD HAVE FAILED SILENTLY IF THE WARNING HAD BEEN IGNORED: it compiles as a
  WARNING, not an error. The tag string converts to a garbage deviation, the slice order
  still carries NO comment, and A-1 fails at the verification run - presenting as a broker
  behaviour rather than as our own bug. Warnings are not cosmetic; this one was the defect.
DECISION (Jeff, 2026-08-19): ADDRESS K-4 SEPARATELY LATER. Not fixed another way in b41.
  WHY: the only remaining route is a hand-built MqlTradeRequest + OrderSend - a SECOND
  close path, which the sealed E4 X-4 rationale deliberately avoided ("no new close path
  invented"). That price is not justified against a defect b39's O2b ALREADY CONTAINS.
  EVIDENCE FOR THE CONTAINMENT: Run H restarted over a blank-comment sliced anchor and
  rebuilt CORRECTLY (T3-K1 PASS, 4 levels / 0.23 lots, anchor at L1).
  RESIDUAL RISK, STATED HONESTLY: O2b assigns maxLvl+1, so if a restart scans the sliced
  anchor AFTER other levels it gets a HIGH level and FormBasketGroup anchors on the wrong
  position - affecting SL anchoring and the next Tier 3 slice target. Volumes and entries
  are read live, so TP/PL arithmetic stays correct. Low-moderate, restart-only.
  -> K-4 PARKED TO E9, alongside O6 comment-integrity detection (same problem area,
     should be designed together).
COST/BENEFIT CORRECTION ON THE RECORD: when K4-D1 was locked at Gate 1 I believed the fix
  was a one-parameter addition. It is ~25 lines bypassing the sealed CTrade wrapper. Had
  that been known at Gate 1, K-4 would likely not have been bundled into b41 at all.
WHAT b41 STILL SHIPS: Group B (E9-M1) + Group C (schema 4->5) + Group D (regression).
  b41-S1's escape hatch fired - in the OPPOSITE direction from the one it predicted.
KEPT FROM THE K-4 WORK: BuildLevelTag (K4-D2). The one-definition rule stands on its own,
  the extraction is proven behaviour-identical by filtered diff, and the eventual E9 fix
  will call exactly it. Its sole caller today is the recovery-open path.

## b41 BUILT 2026-08-19 - GATE ZERO NOT YET RUN, NOT DEPLOYED
Plan CONFIRMED by Jeff (QP1 answered: INCLUDE the seeding). All TEN touch points written
per docs/B41_PLAN_2026-08-19_gate3.md, plus ONE addition noted below.
  BUILD b41  sha256_16 d2354c4c1269874e  /  5063 lines  (b40 was 2e902e9032d820a9 / 4974)
  (identity revised twice on 2026-08-19, both BEFORE any deploy: a comment-only header
   cleanup, then the K-4 scope cut above. Earlier code builds for the record:
   79b367bfa57b0b14 / 5045 (pre-cleanup) and dba6c661efdbc09f / 5055 (pre-scope-cut).)
  (identity revised 2026-08-19 by a COMMENT-ONLY header cleanup folded in BEFORE Gate Zero -
   see "b41 HEADER CLEANUP" below. The pre-cleanup code build was 79b367bfa57b0b14 / 5045.)
  DELTA +71 lines. The plan predicted ~+51 (~5025); the overrun is COMMENT VOLUME, not
  extra logic - the filtered diff below is exactly the ten planned edits and nothing else.
  Stated plainly rather than quietly: the estimate was low, the code was not.
HYGIENE: 0 bare LF, ASCII-only (0 bytes > 127), brace delta -1 (IDENTICAL to the sealed b40
  baseline, preserved), paren 0, bracket 0.
NEW INPUT: none. NEW GLOBAL: none. NEW PERSISTED FIELDS: two. SCHEMA: 4 -> 5.

ONE ADDITION BEYOND THE TEN TOUCH POINTS (declared, not slipped in): the persistence
  SELF-TEST was extended to round-trip lastAppliedTP/SL, following the b24 precedent that
  added manualTP/SL to it. Matrix row C-2 requires the round-trip to cover the new fields
  and the plan omitted the self-test as a touch point - that was a gap in the plan, not a
  scope change. Two write lines + two assert lines.

FILTERED DIFF (non-comment changed lines) maps 1:1 to the plan:
  TRTM_BUILD b40 -> b41; TRTM_STATE_SCHEMA 4 -> 5; struct +2 fields; StateReset +2 defaults;
  StateToJson +2; StateLoad +2 defaults +2 parses; the C-4 WARN text; BuildLevelTag (new);
  SliceLegAtMarket signature + the tagged PositionClosePartial; its call site; the
  recovery-open path's 3 lines -> 1 call; the apply site writing struct+global together;
  the TP-side E9-M1 discriminator; the SL-side E9-M1 discriminator; the reconcile seeding.
  NOTHING ELSE CHANGED.

A-4 PROOF (matrix obligation 3): BuildLevelTag's body is TOKEN-IDENTICAL to the three lines
  it replaced - same globals, same operators, same order (g_symbolNorm -> StringToLower ->
  "_l" + level + "_" + buy/sell). The emitted string cannot differ. Live confirmation still
  required at verification: L2..LN comments must match the Run H baseline byte-for-byte.

HYGIENE INCIDENT WORTH RECORDING: an intermediate edit normalized the file to bare LF
  (5041 bare LF at one point). Caught by the hygiene check BEFORE any commit and repaired -
  the file is CRLF throughout again, 0 bare LF. No bad state was ever committed, but the
  lesson is that the scripted edits must preserve line endings explicitly.

## b41 HEADER CLEANUP - COMMENT-ONLY, folded in 2026-08-19 BEFORE Gate Zero
Jeff asked for a stale-comment sweep (the same class of work b40 existed to do). Folded
into b41 rather than deferred to a b42 docs build BECAUSE b41 had not been compiled or
deployed - there was no build identity carrying evidence to invalidate. (Contrast E6-b38,
which deliberately deferred exactly this kind of edit: there, a comment-only change WOULD
have broken a sealed build's identity. That reasoning does not apply to an uncompiled build.)
PROVEN COMMENT-ONLY: `git diff -U0` filtered to non-comment lines is EMPTY - zero
executable lines changed. Same proof standard b40 used.
THREE FIXES:
  1. THE IMPORTANT ONE - the file header still said the b39 watcher "has never adopted a
     position in testing". FALSE since 2026-08-18: it adopted on the LIVE Cent account,
     unprompted, and Jeff retired the caveat. A cold start reads this header first, so a
     retired caveat presented as live is exactly the "comment that lies" b40 was built to
     eliminate. Now records the retirement and how it happened.
  2. Provenance list ended at b39 - b40 and b41 were absent, and the Stage 8 line did not
     record that b41 extended its reconcile classification. Both added.
  3. LINE-NUMBER ROT I INTRODUCED MYSELF, one day old: BuildLevelTag's comment (written
     2026-08-19 in the b41 build) said "ParseTag (671)". b41's own edits had already pushed
     ParseTag to 685. This is precisely the rot b40 fixed twice, reintroduced by me in the
     very build after it. Replaced with a function-name reference, per b40's own rule that
     line numbers rot on every build. Worth recording as a recurring failure mode, not a
     one-off slip.
ALSO FIXED: the 13 new header lines were 71 chars against a 70-char box border. Trimmed to
  match; the whole header block is now uniformly 70.
HYGIENE RE-VERIFIED AFTER THE CLEANUP: 0 bare LF, ASCII-only, brace -1 (baseline-preserved),
  paren 0, bracket 0.

## b41 VERIFICATION RUN COMPLETE 2026-08-19 - B-1, B-2, D-1 ALL PASS ON EVIDENCE
EVIDENCE: tests/2026.08.19 212941.548..txt, DooTechnology XAUUSD.s, magic 715358, b41
(d2354c4c1269874e / 5063), live chart M1. Config per the sealed matrix's verification
shape: entry 0.05, Tier 3 ON, MinTrades 4, MinProfitPts 200, MinLots 0.02, ClosePercent 50,
Tiers 1+2 OFF, trailing OFF, BE OFF, SL 0, interval 150, RecoveryTF M1.

B-1 *** THE ROW RUN H FAILED - NOW PASSES *** CLOSED ON EVIDENCE.
  21:50:01  "Exits applied to ticket 743845988: TP 4457.93"  <- the EA's OWN computed value,
            propagated to all FOUR tickets.
  21:50:27  "Deinit (reason 1) - state saved (sequence alive)"
  21:50:36  init -> "Reconcile: flags restored" -> "Structure: 4 level(s), 0.26 lots" ->
            "Reconcile complete: dir=BUY levels=4"
  THERE IS NO "adopted as manual (M7-5)" LINE. Under b40 this is EXACTLY where Run H
  produced "TP edited to 4401.17 while EA was offline (computed 4401.67) - adopted as
  manual (M7-5)". The E9-M1 defect is FIXED.
  NOTE ON THE SILENCE: the new E9-M1 log line did not fire either, and that is correct -
  the broker value MATCHED the persisted lastAppliedTP, so the branch reached its "do not
  adopt" conclusion. The row is proven by the ABSENCE of the M7-5 adoption plus the correct
  rebuild (4 levels / 0.26 lots, identical to pre-restart), not by a new line.

B-2 MUST-NOT (a GENUINE trader edit is STILL adopted) - CLOSED ON EQUIVALENT EVIDENCE.
  The run exercised BOTH classification outcomes back to back:
  21:50:49  "Manual TP REMOVAL on ticket 743853940 - reverted to 4457.93 (removals are
            never adopted)"                                    -> REVERT branch
  21:51:06  "Manual TP 4459.25 ADOPTED (was 4455.85) - RISK: target moved 340 pts farther
            from price"                                        -> ADOPT branch, then
            propagated to all four positions.
  SO THE FIX IS A DISCRIMINATOR, NOT BLANKET SUPPRESSION - which is the whole point of this
  MUST-NOT row.
  HONEST QUALIFICATION, NOT ROUNDED UP: B-2 as written asks for an edit made while the EA
  is OFFLINE. These were made LIVE. The classification code path is the same and the
  outcome is the one the row demands, so it closes on EQUIVALENT evidence - not identical.
  Recorded this way deliberately.

D-1 MUST-NOT (Tier 3 arithmetic unchanged, recomputed on BOTH derivations) - CLOSED ON
  EVIDENCE, and RECOMPUTED INDEPENDENTLY HERE rather than taken from the log:
  21:52:26  "Tier 3 FIRE: BUY group 3 leg(s) (anchor L1 slice 0.02 of 0.05 + 2 profitable)
            | sliced-VWAP 4450.13 far 4452.37 margin 223.7 pts >= 200/lot"
  Sliced group = L1 slice 0.02 @ 4461.52 + L4 0.08 @ 4450.44 + L5 0.09 @ 4447.33.
    VWAP  = (0.02*4461.52 + 0.08*4450.44 + 0.09*4447.33) / 0.19
          = 845.5253 / 0.19 = 4450.1332      -> log 4450.13  MATCH
    margin= 4452.37 - 4450.1332 = 2.2368     = 223.7 pts     -> log 223.7  MATCH
  BOTH DERIVATIONS (the E6 standard):
    leg-by-leg  sum((far - entry) * vol) = 0.42500000
    marginPts x sumVol = 2.2368 * 0.19    = 0.42500000
    AGREE to 8 decimal places.
  Structure after the fire: 0.35 - 0.09 (L5) - 0.08 (L4) - 0.02 (slice) = 0.16, and the log
  reads "Structure: 3 level(s), 0.16 lots". MATCH. Anchor survives at 0.03 of its 0.05.
  => E6's money path is UNCHANGED by b41.

BONUS ROW, NOT REQUIRED BUT WORTH RECORDING: at 21:52:27 the fire's level closes triggered
  "Manual TP 4459.25 RELEASED - level close (structure changed: computed target
  re-asserted)" and the computed 4459.67 re-asserted on the three survivors. That is the
  b24 structural-release rule working correctly on a LEVEL CLOSE - the same asymmetric
  TP-releases/SL-persists behaviour whose intent Jeff re-confirmed on 2026-08-18, and it
  independently corroborates the E9M1-D2 decision to leave that path alone.

GROUP A (K-4) NOT ATTEMPTED - withdrawn from b41 at Gate Zero. Rows A-1..A-8 are neither
  closed nor failed. K-4 is parked to E9.

## STALE-QUOTE INCIDENT 2026-08-19 - RESOLVED, NOT A TRTM DEFECT. PROBES REMOVED.
OUTCOME: a TERMINAL RESTART cleared it. Nothing in TRTM was at fault, and no TRTM code
change was made - the probe build was reverted to byte-identical b41 (d2354c4c1269874e /
5063), confirmed by an EMPTY `git diff` against the scope-cut commit. The deployed build
identity is therefore UNCHANGED and needs no recompile.
PROOF THE FEED RECOVERED (21:13:57, after the restart): "L1 SELL OPENED @ 4458.43",
"TRAILING ACTIVATED @ 4455.75", "trail ratchet SL 4457.75 already exceeded by market
(4458.64)", "Closed L1 @ 4458.58" - four distinct live prices inside one second, against
the frozen 4363.94 that had stood for over an hour.

WHAT WAS ELIMINATED, AND HOW (this is the durable part - do not re-derive it):
  NOT the accessor. The probe printed SymbolInfoDouble and a fresh SymbolInfoTick side by
    side: both returned the IDENTICAL frozen values with ok=Y. Switching the money paths to
    SymbolInfoTick would have fixed NOTHING. That was the leading hypothesis and it was
    wrong.
  NOT TRTM state. A full remove -> re-attach (21:05) rebuilt every global, re-ran
    Reconcile, passed the self-test - and tickTime was STILL 14:52:52, unchanged. Nothing
    the EA owns survives a re-init, so the stale tick lived BELOW the EA.
  NOT SymbolSelect. A re-init already does strictly more than SymbolSelect would, and it
    did not help - so the "add SymbolSelect(_Symbol,true)" fix I was about to propose would
    have been useless. Recorded so it is not proposed again.
  NOT the account switch DIRECTLY. The live->demo switch is real (Journal 19:52:53 local =
    14:52 server; ticket format changes 2027545297 -> 742972617 at exactly that boundary),
    and tickTime froze in that gap - BUT the EA went on reading live, MOVING prices for ~25
    minutes afterwards (14:53:18 @ 4364.93 ... 15:02:00 @ 4363.91). So the switch alone does
    not explain it.
  NOT the chart, refresh, or another EA. Jeff confirmed the symbol is XAUUSD.s, chart
    Refresh did nothing, no other EA was running, and the terminal had been up all day.
MECHANISM NOT ESTABLISHED. The terminal's symbol cache held a dead tick that neither a
  chart refresh nor an EA re-init could dislodge, and only a terminal restart cleared. Three
  successive theories failed against evidence today; a fourth is not offered. The probe is
  what killed each one - it earned its cost.
OPERATIONAL LESSON: after switching accounts in a running terminal, RESTART THE TERMINAL
  before trusting quotes. A chart refresh and an EA re-attach are NOT sufficient.

THE REAL DELIVERABLE - A STALE-QUOTE GUARD, -> E9 (E9-Q1), own Gate 1, NOT part of b41:
  For over an hour TRTM read a dead quote as truth and silently refused every recovery
  entry. Worse, the forfeit WARN actively MISDIAGNOSED it - "spread pushes entry inside the
  interval" - which is what sent the first several exchanges of this investigation chasing a
  spread problem that did not exist. A guard comparing MqlTick.time against TimeCurrent()
  would have said "quote is 73 minutes stale, refusing to trade" on the FIRST forfeit.
  That gap is real, cheap to close, and independent of whatever caused this incident. It is
  exactly the class of failure that bites an unattended EA.

## *** [RESOLVED - see above] b41 VERIFICATION PARKED 2026-08-19 - LIVE QUOTE DEFECT ***
FOUND BY JEFF during the b41 verification run, on the DASHBOARD first ("the ask is not
capturing the latest price") and then confirmed in the journal.
EVIDENCE - tests/2026.08.19 195529.548.txt, DooTechnology XAUUSD.s, magic 715358:
  TWELVE consecutive "Recovery L2 FORFEITED" lines, 20:21 -> 20:36, every one reporting the
  fill-side price as EXACTLY 4363.94, while the M1 bar closes in the SAME log lines climbed
  4370.73 -> 4387.36. That is 236 points of real movement against a quote that never moved
  by one tick. A spread artifact cannot do this.
  The frozen 4363.94 is ~L2's fill price from the PREVIOUS sequence at 20:02 (4363.91), so
  the value appears stuck at roughly that moment.
  CORROBORATION: the panel's Next row showed a frozen "ask 4364.24" across two screenshots
  minutes apart - the same quote, other side of the spread (4363.94 + ~30pts).
JEFF CONFIRMED Market Watch was TICKING for XAUUSD.s at the time, and that the chart symbol
  IS XAUUSD.s. So the terminal HAS live quotes; something in the read path does not see them.
WHY THIS IS SERIOUS: the forfeit guard is a MONEY PATH (EvaluateRecovery's entry-side
  guard). With the quote frozen on the wrong side of the trigger, recovery is PERMANENTLY
  DEAD for that sequence - it can never satisfy the condition. The earlier BUY sequence
  worked only because the frozen value happened to sit on the favourable side. That is luck,
  not correctness.
NOT A b41 REGRESSION: b41 touched reconcile classification and persistence only; it does not
  go near quote reading. This defect is older and was simply never observed before. It does,
  however, BLOCK the b41 verification run, so it jumps the queue.
DIAGNOSIS IN PROGRESS - TEMPORARY PROBE BUILD (4418e3c468752f26 / 5104 lines), NOT A FIX:
  two "QUOTE PROBE" log lines added, printing SymbolInfoDouble's cached bid/ask NEXT TO a
  fresh SymbolInfoTick, plus the tick's own timestamp and TimeCurrent:
    (1) in EvaluateRecovery immediately before the entry-side guard - samples at the exact
        instant of the bad read, but only fires on a bar close;
    (2) in NextTriggerRowText, throttled to one line per 10s - the panel path runs every
        500ms from OnTimer, so it samples far more often.
  READING THE RESULT: if SymbolInfoTick returns LIVE values while SymbolInfoDouble returns
  the frozen one, the fix is mechanical (switch the money-path reads to SymbolInfoTick). If
  BOTH are stale, the problem is terminal-side and TRTM cannot fix it in code.
  BOTH PROBES ARE MARKED "TEMPORARY DIAGNOSTIC ... REMOVE BEFORE ANY SEAL" in the source.
  THEY MUST NOT SHIP. They log at WARN deliberately so they are impossible to miss.
NOTE ON THE PANEL ROW, separate and lower priority: in BAR-CLOSE mode the Next row displays
  "ask <x> <=" as though a live tick decided the entry, but the decision uses the CLOSED M1
  bar's close (visible in the same log: "bar closed 4370.73 vs trigger"). The row implies a
  basis that is not in force. Display honesty, same family as E9-M2. Park, do not fix now.

## b41 GATE ZERO PASSED + DEPLOYED 2026-08-19
COMPILE: clean after the K-4 withdrawal (the string->number warning was the withdrawn
  code; nothing else touches CTrade).
DEPLOYED by Jeff 2026-08-19 19:50 on DooTechnology XAUUSD.s, magic 715358, chart M1.
  NOTE: this is the DOO terminal, not the Vantage demo (758105) where Run H ran.
INIT EVIDENCE - THREE GROUP C ROWS CLOSED ON THIS INIT ALONE:
  C-3 "State persistence self-test: PASS" - and the self-test now ROUND-TRIPS
      lastAppliedTP/SL, so a PASS proves the two new fields serialize, parse and compare.
      C-2 (round-trip incl. new fields) closes with it.
  C-4 THE STRENGTHENED WARN FIRED VERBATIM:
      "StateLoad: schema mismatch or missing (found 4, expected 5) - DISCARDING the state
       file. Override flags (trail/BE), manual SL ownership and any adopted-L1 record are
       LOST; the sequence rebuilds from broker positions. On the b41 upgrade this is
       EXPECTED EXACTLY ONCE - deploy on a FLAT sequence to avoid it."
      "found 4, expected 5" proves the bump; the text names the consequence, which is
      exactly the condition attached to b41-C1.
  C-5 the gate still REJECTED a non-matching schema rather than silently accepting it.
  C-1 SATISFIED BY PROCEDURE, not by code (as the sealed matrix records honestly):
      "Reconcile complete: FLAT" - deployed on a flat sequence, so nothing was lost.
INCIDENTAL: stops level 50 pts on this broker (20 on the Cent/Vantage terminals). Geometry
  only, no bearing on b41.

STILL OPEN - THE VERIFICATION RUN (Group B + D):
  B-1 restart over a sequence whose TP the EA itself applied -> expect NO M7-5 adoption.
  B-2 MUST-NOT: a GENUINE offline trader edit is STILL adopted (proves discriminator, not
      blanket suppression).
  D-1 Tier 3 fire arithmetic unchanged, recomputed on both derivations.
  Broker choice: E9-M1 is fill-model INDEPENDENT, so Doo works for B-1/B-2. A Tier 3 fire
  for D-1 needs the Run H config (entry 0.05, MinTrades 4, interval 150, RecoveryTF M1).
  Restart legs MUST be a LIVE CHART - the tester replays from bar zero.

NEXT: the single verification run (Groups B + D), then Gate 4, then seal on Jeff's word.
  Rows A-1..A-8 are NOT attempted in b41 (K-4 withdrawn) and are neither closed nor failed.

## RUN H - EXECUTED 2026-08-18. T3-K1/K2(b) PASS, K-4 FAIL, L-3 DEFENDED.
The oldest outstanding debt in the project - overdue since the E6 seal 2026-07-26, doubly
so after b39 rewrote the sequence-rebuild code - IS NOW RUN.
EVIDENCE: tests/2026.08.18 124554.100.txt (full journal incl. the appended "Previous 1Hr"
block), tests/ReportHistory-25948001.xlsx, tests/state_XAUUSD_758105_PRE_RESTART.json,
tests/state_XAUUSD_758105.json, plus two Trade-tab screenshots (live + history views).
ACCOUNT: VantageMarkets-Demo 25948001, USD, HEDGE, XAUUSD (raw, no suffix), magic 758105,
build b40. THIS IS A VANTAGE ACCOUNT - the K-4 question is answered on the right broker.
(Note for the record: the raw symbol is bare XAUUSD here, so magic derives to 758105, the
same identity W-7 documents for XAUUSD+. Not the Cent LIVE account, which is XAUUSD.sc /
725639.)
CONFIG: InpEntryLotSize 0.05, Tier 3 ON, MinTrades 4 (see the FALSE START below),
MinProfitPts 200, MinLots 0.02, ClosePercent 50, Tiers 1+2 OFF, trailing OFF, BE OFF,
SL 0, RecoveryIntervalPts 150, RecoveryTF M1, chart M5.

FALSE START WORTH RECORDING (cost one sequence): InpTier3MinTrades was first set to 2 to
shorten the wait. Tier 3 then never fired and the EA said why -
"Basket close stands down: group would close the whole basket (no underwater survivor to
valve) - sequence AvgTP/BE/trail owns the full close (M-1)". With 2 levels both in profit
the profitable group IS the whole basket, so there is no underwater survivor to slice
against. TIER 3 NEEDS >= 3 LEVELS TO HAVE ANYTHING TO WORK WITH; the default MinTrades 4
exists for this reason. E6's Run C used the default. Do not lower it again.

TWO TIER 3 FIRES, BOTH RECOMPUTED AND BOTH CLEAN:
  FIRE 1  16:32:30  anchor L1 slice 0.02 of 0.05 + L7 0.11 + L8 0.12
                    sliced-VWAP 4390.46, far 4392.53, margin 206.6 pts >= 200 ... PASS
                    8 levels 0.68 lots -> 6 levels 0.43 lots (0.68 - 0.12 - 0.11 - 0.02)
  FIRE 2  16:35:48  anchor L1 slice 0.01 of 0.03 + L5 0.09 + L6 0.10
                    sliced-VWAP 4394.47, far 4396.64, margin 217.0 pts >= 200 ... PASS
                    6 levels 0.43 lots -> 4 levels 0.23 lots (0.43 - 0.10 - 0.09 - 0.01)
  FIRE 2 IS STRONGER THAN RUN H SPECIFIED: it re-slices an ALREADY-SLICED anchor
  (0.05 -> 0.03 -> 0.02). E6 never exercised a second slice of the same position.
  Anchor P/L across both slices reconciles against the broker report: ticket 1786381814
  closed 0.03/0.05 at -26.49 with the remaining legs; net day +306.84, balance 2806.84.

ROW RESULTS:
  T3-K1  restart with a sliced anchor ........ PASS ON EVIDENCE. Deinit (reason 1)
         16:41:17, re-attach 16:42:58. Rebuilt "4 level(s), 0.23 lots", dir=BUY, levels=4,
         anchor at L1 carrying 0.02. NO renumbering, NO orphan, NO lost baseLot
         (state file baseLot 0.05 preserved across the restart). The pre/post state files
         agree on tickets and levels; the ONLY delta is manualTP 0 -> 4401.17, which is
         E9-M1, not a rebuild fault.
  T3-K2  sub-case (b), killed AFTER the slice . PASS ON EVIDENCE - same restart. The
         sequence resumed and went on to open L5/L6 normally at 16:48/16:50.
  T3-K2  sub-case (a), killed BETWEEN the profitable close and the slice - NOT EXERCISED.
         The window is sub-second (16:32:32.358 -> .614) and is not hittable by hand.
         REMAINS INHERITED on the X-3 abort-path identity argument. Jeff's call whether
         that ever needs a deliberate test harness.
  K-4    comments across a PARTIAL CLOSE ...... **FAIL** - see below. Row CLOSED, answer
         is NO.
  L-3    level-0 anchor hazard ................ **DEFENDED, PROVEN LIVE** - see below.
  T3-X4  broker partial rejection ............. still not naturally occurring; unchanged.

*** K-4 FAIL - COMMENTS DO NOT SURVIVE A PARTIAL CLOSE, AND THE CAUSE IS OURS ***
At 16:42:58 the EA read the sliced anchor's comment as EMPTY:
  "RebuildLiveMap: position 1786381814 has our magic but unparseable level comment ''"
Every UNTOUCHED level kept its tag (xauusd_l2_buy .. xauusd_l6_buy). Only the position
that was PARTIALLY CLOSED lost it. Confirmed in the live Trade tab (Comment column blank
for 1786381814, populated for all others).
ROOT CAUSE IDENTIFIED FROM THE BROKER REPORT - IT IS NOT A BROKER QUIRK, IT IS TRTM'S OWN
CODE: the Orders sheet shows every EA-opened order carrying its tag, but ALL FOUR closing
market orders carry NO comment (11:32:30 sell 0.12, 11:32:31 sell 0.11, 11:32:32 sell 0.02
= THE SLICE, 11:35:49 sell 0.10). MT5 surfaces a position's comment as that of the LAST
order to modify it, so the untagged slice order overwrote the position comment.
=> SliceLegAtMarket (1498) sends its partial close WITHOUT a comment. Tag the slice order
   with the same _lN_ string and the position comment survives. This is a FIXABLE TRTM
   defect, not a broker limitation, and it is therefore NOT Vantage-specific: any MT5
   broker will do this.
IMPORTANT NUANCE FOR ANY FIX: the ORDER/DEAL comment persists in account history
(the history view still shows xauusd_l1_buy for that ticket) while the POSITION comment is
gone. History is NOT a runtime recovery source - PositionGetString(POSITION_COMMENT)
returned "" and that is what the money paths read.
ESCALATES E9-O6 (comment-integrity detection) from theoretical to demonstrated.

*** L-3 DEFENDED - b39's O2b FIX PROVEN ON LIVE EVIDENCE ***
The blank comment did NOT produce lvl=0. RebuildLiveMap logged a WARN and assigned a SAFE
level: "counted as L1 (never 0: a level-0 position would become the anchor). Manual review
advised." So the level-0 anchor hazard - CRITICAL in the b39 matrix, and the reason K-4
mattered - is defended in shipped code. L-3 stays DEFENSIVE, does NOT become ACTIVE.
This closes on EVIDENCE what was previously locked-decision-plus-inspection (E9-O2b).
L-1/L-2/L-4 remain open on inspection (still need a deliberately corrupted comment).

OBSERVABILITY: NO GAP. An earlier reading of a truncated journal suggested fire 2 went
unlogged; the full log shows fire 2 fully emitted (FIRE line, two Closed lines, the slice
line, two liveness lines, Structure, and the exit re-applies). Stage 10 emission intact.

CARRIED OUT OF RUN H:
  (1) K-4 fix - tag the slice order in SliceLegAtMarket. Needs Gate 1; touches sealed E6
      money-path code. Highest-value item from this run.
  (2) E9-M1 root cause narrowed to the reconcile path (see the E9-M1 section).
  (3) T3-K2(a) still inherited.
  (4) T3-DS1 dashboard visual confirm STILL not done.

## E9-M1 PARKED DEFECT - MANUAL TP SURVIVES A STRUCTURAL RELEASE (found 2026-08-18)
FOUND LIVE on Vantage Cent XAUUSD.sc (magic 725639), b40, log
tests/2026.08.18 095950.169.txt lines 41-46. NOT a b39/b40 defect - the faulty code is
SEALED Stage 8 b24/b25. b39 only makes it EASIER TO HIT (watcher adoption and the enforce
loop now land in the same millisecond).

*** SCOPE CORRECTED 2026-08-18 BY THE GATE 1b DIAGNOSTIC - READ THIS FIRST ***
THE CENT-ACCOUNT CASE (log 095950.169 line 45) IS **NOT** A DEFECT. It was investigated as
the founding symptom of E9-M1 and it does not survive scrutiny. E9-M1 has EXACTLY ONE
instance: the Run H reconcile misclassification. Details of the exoneration:
  - Between L1's registration (10:02:35) and L2's open (10:35:01) there is NO
    "Exits applied to ticket 520695723" line. The EA NEVER applied a TP to L1.
  - Why: with ONE level, "Structure: 1 level(s) ... projected at TP n/a" - the recovery
    AvgTP is not computable until a second level exists, so there was nothing to write.
  - So L1 carried Jeff's MANUALLY PLACED 4407.20 the whole time, never overwritten,
    because the EA had no computed value to overwrite it with.
  - At 10:35:01 L2 opens. ReleaseManualTP fires but manualTP was ALREADY 0 (nothing had
    ever been adopted), so it returns early at 1134 and logs nothing. THE ABSENCE OF A
    "RELEASED" LINE - originally cited as corroboration of a defect - is actually proof
    that there was nothing to release.
  - compTP becomes computable for the first time (2 levels -> 4401.83). DetectManualExitEdits
    sees L1 at 4407.20 vs baseline 4401.83 with g_lastAppliedTP == 0 (never applied), so
    the b25 guard's "g_lastAppliedTP <= 0.0" clause is TRUE and admits the candidate.
  - Adopted as manual. CORRECTLY. 4407.20 genuinely WAS a trader edit.
  => The answer to Jeff's original question ("why didn't the recovery TP overwrite my
     manual TP?") is: because manual TP OUTRANKS computed TP by design (b24), and his was
     a real manual edit. The b24 adoption semantics were working as specified.
[HISTORICAL - the original symptom write-up, now disproven, kept so the reasoning trail
 is intact:]
SYMPTOM: Jeff set a manual TP 4407.20. Recovery L2 opened. Expected (and DESIGNED)
behaviour: manual TP RELEASES on a level add and the computed recovery TP (4401.83) takes
over. Observed: line 45 "Manual TP 4407.20 ADOPTED (was 4401.83)" - the released value was
immediately RE-ADOPTED as if it were a fresh trader edit, and propagated to both tickets.
CORROBORATION: ReleaseManualTP() logs a WARN on every non-zero release. There is NO
"Manual TP ... RELEASED" line anywhere in the log, so the release either never saw a
non-zero manualTP or its effect was undone within the tick.

DESIGN INTENT IS NOT IN QUESTION - it is already coded and correct in principle
(TRTM.mq5:206-208): manualTP RELEASES on structural change (level add 2625, level close
960, trail-arm 1388); manualSL PERSISTS by design (M3-4 / M7-4, locked). Jeff re-confirmed
this intent 2026-08-18. So this is a DEFECT, not a change request.

ROOT CAUSE - NARROWED 2026-08-18 BY RUN H EVIDENCE. The defect is in the RECONCILE
classification path, NOT the level-add release path. Run H proved the level-add release
works correctly (see below), so the original inspection hypothesis about
ReleaseManualTP/g_lastAppliedTP ordering on the level-add path is WRONG and is retained
below only as a rejected line of inquiry.
WHAT RUN H PROVED (tests/2026.08.18 124554.100.txt, Vantage demo 25948001):
  16:35:50  "Exits applied to ticket 1786381814: TP 4401.17"   <- the EA's OWN computed
            value, applied by the EA itself after Tier 3 fire 2.
  16:41:17  Deinit (reason 1) - clean.
  16:42:58  "Reconcile: TP edited to 4401.17 while EA was offline (computed 4401.67)
             - adopted as manual (M7-5)"                        <- MISCLASSIFIED.
  NOTHING WAS EDITED BY THE TRADER. On restart the EA recomputed 4401.67 (four legs at
  different weights after the slice), compared it to the 4401.17 it had applied itself
  6 minutes earlier, saw a 0.50 difference, and adopted its OWN value as a manual TP.
  ReconcileManualExits has NO equivalent of the b25 g_lastAppliedTP guard - g_lastAppliedTP
  is a RUNTIME global (1041) that resets to 0.0 on init (1082), so after a restart there is
  no memory of what the EA last applied and every stale broker value looks like a trader
  edit. The persisted state carries manualTP/manualSL but NOT lastAppliedTP/SL.
THE RELEASE PATH IS PROVEN GOOD (same log, 16:48:00):
  "Manual TP 4401.17 RELEASED - level add (L5) (structure changed: computed target
   re-asserted)" - and it was NOT re-adopted on the following passes. So ReleaseManualTP +
  the b25 guard behave correctly on a level add within one session. Jeff's design intent
  (TP releases on structure change, SL persists) is intact in the running code.
CONSEQUENCE: the 2026-08-18 Cent-account case (log 095950.169, line 45) must be re-read.
  That one adopted on a LEVEL ADD, not a reconcile, so it is either a SECOND distinct
  instance or the sequence had a prior reconcile that seeded manualTP. Gate 1 must
  establish which before scoping a fix - do NOT assume one root cause covers both.
  [RESOLVED 2026-08-18 by the Gate 1b diagnostic: NEITHER. The Cent case is NOT a defect
   at all - the EA had never applied a TP to L1 (single level, AvgTP not computable), so
   4407.20 was a genuine un-overwritten manual edit and adopting it was correct. See the
   SCOPE CORRECTED block at the head of this section. E9-M1 = ONE instance, the reconcile
   path. This NARROWS the fix rather than widening it.]
CANDIDATE FIXES to weigh at Gate 1 (NOT decided): (a) persist lastAppliedTP/SL in the
  state file so reconcile can apply the b25 guard across a restart; (b) on reconcile, treat
  a broker TP that equals the value implied by the PERSISTED level set as the EA's own,
  not a manual edit; (c) suppress manual-TP adoption entirely at reconcile when the
  recomputed target differs only because the level set changed. (a) is the smallest and
  most direct - the guard already exists, it just cannot see across an init.
[REJECTED HYPOTHESIS, recorded so it is not re-derived: the b25 anti-oscillation guard
 (1595-1601) suppresses a stale broker value only while it equals g_lastAppliedTP;
 ReleaseManualTP (1132) clears g_state.manualTP but never g_lastAppliedTP, and the enforce
 loop advances g_lastAppliedTP at 1869 after a PARTIAL apply. Plausible on inspection, but
 Run H's 16:48:00 release line disproves it as the operative cause on the level-add path.]

DO NOT HOTFIX. Touches sealed b24/b25/b28 classification code with one-shot logging side
effects; needs its own Gate 1 -> matrix -> plan. THE CANDIDATE FIXES TO WEIGH ARE THE
(a)/(b)/(c) LISTED UNDER "ROOT CAUSE" ABOVE (persist lastAppliedTP/SL, etc.) - those are
aimed at the reconcile path Run H identified.
[SUPERSEDED candidate list, from the rejected level-add hypothesis - do NOT scope from
 these: (a) ReleaseManualTP also clears g_lastAppliedTP; (b) suppress
 DetectManualExitEdits for one pass after a structural release via g_manualDetectSkipOnce
 (1555); (c) make g_lastAppliedTP per-ticket. Retained only to show they were considered.]

## E9-M4 PARKED - adoptedL1 IS UNRECOVERABLE IF THE STATE FILE IS LOST (found 2026-08-19)
FOUND while analysing b41's schema decision. NOT a b41 defect and NOT caused by the schema
bump - it is a standing property of the design, true in b40 today.
An ADOPTED L1 is a magic-0 position taken over via its comment tag. Because it does NOT
carry our magic, RebuildLiveMap cannot see it - Reconcile restores it FROM THE STATE FILE
ONLY (2887-2911, "restored adopted L1 ticket %I64u from state file"). So if the file is
lost for ANY reason - corruption, deletion, a fresh terminal, a different data folder, a
schema mismatch - the adopted L1 becomes INVISIBLE to the EA and goes UNMANAGED: no TP
maintenance, no liveness, no participation in the sequence or the tiers.
WHY IT IS NOT IN b41: b41's schema bump makes this reachable exactly ONCE, on the first
init after deploy, and the deploy-on-flat condition (b41-C1) eliminates that instance. The
GENERAL hole is older, wider, and independent of b41 - closing it means giving an adopted
L1 a broker-side identity that survives file loss, which is a design change with its own
gate. Neither shape (i) nor (ii) of the schema decision addresses it; that was one of the
arguments AGAINST (ii) claiming to be the "safe" option.
SEVERITY: worse than losing the override flags, because an unmanaged live position is a
money path. Bounded by the fact that adoption is opt-in (InpManageMobileTrades) and the
file is only lost in unusual circumstances.
-> E9. Candidate directions (NOT decided): (a) write our magic onto the adopted position at
adoption time if the broker permits; (b) re-derive adoption from the comment tag at
reconcile the way the OnTick adoption scan already does, subject to the stale-tag gate;
(c) accept and document. (b) looks closest to existing machinery.

## E9-M2 PARKED (cosmetic, same log) - STALE PROJECTION IN THE Structure: LINE
AdoptUntrackedLevel calls ReleaseManualTP (2625) BEFORE LogStructure (2629), so on
2026-08-18 line 44 printed "projected at TP +263.00" against a target that line 45 changed
in the same millisecond. Display only, no money path, no state. Misleads a cold read of
the journal, which is why it is recorded rather than ignored.

## Environment note
ALL charts are DEMO; multi-symbol attachments are test surface.
Checklist EVIDENCE comes from XAUUSD.s only.
Broker facts: Doo Prime XAUUSD.s stops level (broker minimum SL/TP
distance) is DYNAMIC - 100 pts was a sample observed at one init; it has
ranged ~20-100 pts within one evening. Never treat it as a constant;
guidance logs must say "at init". The sealed b28 deferral evidence
(93 < 100 pts) was audited against that 100-pt init sample.
DEPLOY NOTE (b24): no policy selector - manual exit adoption is live
behavior on EVERY chart b24 is attached to. Flagged and accepted.

## CORE STATUS - COMPLETE (2026-07-22, first Claude Code session)
Core trade functionality is CLOSED. Sealed: Stages 1-7, Stage 8 Step 1,
Stage 9 Steps 1-2, Stage 10 observability. The full live loop - entry,
grid/martingale levels, SL/TP, break-even, manual-exit adoption,
recovery, state persistence, observability - is built and demo-verified.
Nothing in the core loop is unbuilt or unverified.

Reconciliation - the b33 handover section 3 "queued" list was STALE;
these three were already PASS and sealed under Stage 8 Step 1, not
remaining work:
- SELL lap (direction symmetry): DONE. Three SELL sequences PASS
  (S8-10(S)/S8-15(S)/S8-6(S), 2026-07-20) satisfy the STAGE8_MATRIX
  spot-check symmetry contract (matrix is BUY-worded, direction-
  symmetric, evidence = BUY + SELL spot-checks). Jeff confirmed closed
  2026-07-22.
- M6-1 (post-BE SL adoption above floor): DONE, PASS 07:16:42, sealed.
- S8-17 (trail-arm TP release): DONE, PASS 16:01:01, sealed.

## Enhancement backlog (TRTM-only; post-core; NONE started)
Plan phase next. Each is a fresh delivery through the gates when picked.
E4-E7 merged 2026-07-23 from docs/ENHANCEMENT_INPUT_2026-07-23_tier1.md
(Gate 1 INPUT only - nothing locked, no matrix, no code). E4-E7 are
reverse-engineered from a third-party reference EA (Shadow Trade Manager
PRO v3.21) via tester logs only; each item is tagged OBSERVED (evidenced,
arithmetic recomputed in the input doc) or CHOSEN (Jeff's TRTM design
decision). Shadow is a REFERENCE, never a spec. The input doc holds the
full arithmetic and per-fire evidence; entries below are the durable
summary.
E1 (SEALED E1-b34, 2026-07-23) BE/TP/trail anchor -> LOT-WEIGHTED, ALL
   PATHS + DASHBOARD. DONE - all gates cleared, sealed by Jeff after 5
   live runs (see b34 changes for the seal evidence). Lot-weighted average
   replaced the simple-average anchor across avg-TP, BE stop/trigger, trail
   activation/trigger, AND the dashboard projection/avg-entry. Two
   compute sites converted in-loop (ComputeTargets, ComputeProjection);
   a shared helper was drafted then removed (dead code, deferred to E4).
   Docs: E1_MATRIX.md (sealed, 25 rows), E1_PLAN.md, E1_CHECKLIST.md (all
   PASS). Lot-weighted is the
   financially correct basket break-even; simple average only coincides
   when all lots are equal. NEW COUPLING: E4's Tier 1 trigger computes
   from a lot-weighted VWAP - landing E4 while TP/BE stays simple-average
   puts two averaging bases in one money path (section 7 consistency
   break). Therefore E1 and E4 are ONE Gate 1, OR E1 lands FIRST and E4
   follows. E4 MUST NOT land before E1. Matrix caveat: under the sealed
   closed-form stall (base 0.01/mult 1.5 -> L3-L6 all 0.02) equal lots
   are common, so simple and weighted coincide across a stalled band -
   any E1 matrix MUST include an unequal-lot sequence or it proves
   nothing. Full evidence + rationale below in "Parked additions".
E2 Stage 8 Step 2 - draggable EXIT (SL/TP) lines LIVE. Not built; only
   the pending PLACEMENT line exists today. Money-path UX; Gate 1 ->
   matrix -> plan.
E3 Stage 9 Step 3 - auto-entry stub (MQL_TESTER-gated). Optimization
   infra, required before parameter optimization. Reuse the OFFSET seed
   (rejected for Step 2, held in reserve for Step 3).
E4 (NEW 2026-07-23) Drawdown Reduction Tier 1 - point-based basket
   close. One-line: when the basket is deep, close the OLDEST position
   together with every currently-profitable position, but only if that
   group's combined P/L clears a per-lot profit threshold. Money-path;
   full Gate 1 -> matrix -> plan. DEPENDS ON E1 (lot-weighted) - now
   SATISFIED: E1 sealed E1-b34 2026-07-23, so E4 is UNBLOCKED. NOT STARTED;
   next up when picked, opens with its own Gate 1.
   OBSERVED (Shadow, both runs, arithmetic in input doc): trigger = open
   count >= MinTrades (was 4) AND group (anchor + ALL profitables) VWAP
   >= MinProfitPoints (was 150 pts) in front of the FAR-side market
   price. Sells close at Ask (confirmed 3x); buys would close at Bid
   (NOT observed). Evaluation TICK-based, not bar-gated (both fires
   mid-bar). On fire: close every member at market, anchor first then
   profitables descending ticket, then recompute sequence TP + refresh
   ladder. Threshold restated: group must net >= MinProfitPoints per lot
   (VWAP framing is the lot-size-independent form) => group can NEVER
   close at combined loss; only the anchor realizes a loss. Anchor cost
   MEASURED to escalate (run B: fire1 anchor 0.01 -26.99 lot-pts; fire2
   anchor 0.02 -43.92, +63%) - the squeeze C1 accepts.
   CHOSEN for TRTM (Jeff 2026-07-23):
     C1 anchor = OLDEST position strictly; transfers to next-oldest when
        it closes; NO skip-to-affordable. Rationale: oldest = most
        swap-expensive; Tier 1 failing to fire on an expensive anchor is
        acceptable, not a defect. Rejected skip-ahead (leaves oldest
        alive longest, unpredictable next-close). Cost accepted:
        cost-to-close rises each fire so Tier 1 fires progressively less
        often. Evidence note: Shadow CANNOT confirm its own anchor rule
        and no ordinary run can - in an unbroken additive ladder
        oldest = deepest = smallest-lot coincide structurally; behavior
        (#2 then #3 across both fires) agrees with C1 but the RULE is
        unproven. Edge case named: on a V/whipsaw the oldest can be the
        shallowest loser - the rationale that always holds is "oldest =
        most swap-expensive", not "oldest = deepest".
     C2 at least one profitable position NOT mandatory; threshold test
        alone governs (Shadow never fired with zero profitables -
        unevidenced, a TRTM choice).
     C3 PRESERVED LADDER INDEX (diverges from Shadow, which re-indexes by
        count). A rung is an ADDRESS not a counter position: Level N
        always = (price from anchor + N*interval, lot =
        ComputeLevelLot(N)); price revisits a level -> refills at that
        level's lot. Still nothing stored (both derived). Rationale:
        restores basket weight so lot-weighted VWAP/TP returns to where
        the sequence earned it; Shadow's re-index leaves the basket
        permanently lighter at the top, pushing TP further away and
        compounding across heals. Rejected count-based re-index (silently
        discards rungs, degrades TP). WARNING: C3 touches the SEALED
        martingale path (ComputeLevelLot 1752/1776, normalizer 1798) and
        the level counter - the matrix MUST carry must-NOT-fire rows
        proving closed-form output is bit-identical for the no-heal case,
        and rows sited at a curve STEP not inside a stall (a stall makes
        preserved-index and count-re-index indistinguishable).
     C4 3-second post-fire recovery suppression (Shadow hardcodes it);
        TRTM to decide input vs hardcoded - see O3.
   OPEN sub-decisions (resolve in E4's Gate 1): O1 rung re-arm after a
     Tier 1 close (preserved index allows repeated whipsaw refill; each
     cycle net-positive by construction so no loss leak, but ladder
     CONSUMPTION is real - 9 fires empties it; decide whether a closed
     rung needs extra travel before re-arming; the existing 3 entry gates
     do NOT bound the count, bar-close bounds only the rate). O2 threshold
     scaling with depth (flat 150 for first and ninth fire; later fires
     already harder under C1 - a knob, decide or park). O3 post-fire
     suppression window input vs hardcoded (C4). O4 BUY-side far-price =
     Bid (NOT observed - no buy sequence exists); matrix MUST carry a SELL
     lap AND a BUY lap, close-side price DIRECTION-DERIVED never a fixed
     Bid/Ask read (known defect class, surfaces on one direction only).
     O5 group close ordering + partial-fill handling (Shadow: anchor-first
     then profitables descending, separate market orders, no retry; a
     mid-group leg failure leaves a partially-closed group whose combined
     P/L no longer matches what was tested - needs a rule; unaddressed by
     Shadow logs).
E5 (SEALED E5-b37 2026-07-25) Drawdown Reduction Tier 2 -
   percent-based (Shadow InpPC2_ProfitPercent/InpPC2_MinTrades). E7 R1 reference
   run DELIVERED 2026-07-24 (docs/STM Drawdown Reduction Tier2 Logs.txt; analysis
   docs/ENHANCEMENT_INPUT_2026-07-24_tier2.md) - one Tier 2 fire captured and
   recomputed. Tier 2 = Tier 1's close machinery fired by a MONEY test (group P/L
   >= ProfitPercent% of account BALANCE) instead of per-lot points. T2-O0 LOCKED:
   separate default-off tier (InpEnableTier2), see locked-decisions log. DONE - all
   gates cleared (Gate 1 T2-O0..O7 locked; matrix SEALED rev 2; plan CONFIRMED; built
   E5-b37; verified + SEALED 2026-07-25). Reuses Tier 1's sealed close machinery via a
   shared dispatcher: Tier 2 (group P/L >= % of BALANCE) evaluated FIRST, then Tier 1
   (points). See seal entry in the locked-decisions log + docs/E5_VERIFY_CHECKLIST.md.
E6 (NEW 2026-07-23) Drawdown Reduction Tier 3 - partial-lot close
   (Shadow InpPC3_MinTrades/MinLots/MinProfitPoints/ClosePercent).
   DISABLED in both runs - ZERO observed behavior. Input names imply
   closing a PERCENTAGE of a position's lots (a different mechanism from
   E4); requires its own reference run (E7 R2).
E7 (NEW 2026-07-23) Reference-EA behavior capture - RESEARCH task, NOT a
   TRTM build, no gates, pure evidence gathering. Rerun Shadow with
   disabled features ON to get E5/E6 data and close E4's unobserved
   branches: R1 InpEnablePartialClose2=true (Tier 2); R2
   InpEnablePartialClose3=true (Tier 3); R3 a BUY sequence (all data
   today SELL-only) - SUPERSEDED 2026-07-23: O4 was decided from the
   platform invariant (buy closes at Bid, already TRTM's sealed-core
   behavior), so R3 is NO LONGER NEEDED for O4 and nothing in E4 blocks
   on it; de-prioritized, retains only general buy-side corroboration; R5 a BE reference run (price
   favourable to basket AND Tier 1 disabled so it cannot harvest
   positions before BE arms - see F4; only if Shadow's BE is ever wanted
   as a reference, TRTM's own BE is sealed). R4 WITHDRAWN 2026-07-23: a
   different run cannot separate oldest/deepest/smallest-lot (they
   coincide by construction in every additive ladder; verified against
   run B's two fires); disambiguation would need an artificial basket,
   no longer a faithful reference. Formally parked as
   undeterminable-by-observation; C1 does not depend on the answer.
   R2 (Tier 3) DELIVERED 2026-07-25: docs/STM Drawdown Reduction Tier3
   Logs.txt captured 2 Tier 3 fires; analysis
   docs/ENHANCEMENT_INPUT_2026-07-25_tier3.md (both fires recomputed to the
   cent). Unblocked E6; E6 Gate 1 is now OPEN (see locked-decisions log
   T3-O0/O2/O3/O4/O5/O6 locked 2026-07-25..26).
E8 (NEW 2026-07-26, Jeff's idea; ADOPTED, own Gate 1 pending) PROFIT-FUNDED
   TAIL SLICE - CHOSEN, TRTM-native (NOT reference-derived). After a full
   T1/T2 close banks net profit +P on a tick, spend up to a fraction f of P
   to ALSO partial-slice the NEW anchor (next-oldest survivor = deepest
   remaining loser), the combined tick staying net >= (1-f)*P >= 0. Reuses
   the Tier 3 partial-close primitive (E6 O1) but with a DIFFERENT funding
   source/gate: standalone Tier 3 fires on a self-funding group that is
   itself net-positive (guaranteed win); E8's slice realizes a PURE loss on
   a loser, funded only by the just-banked harvest. RISK CHARACTER (must be
   costed at Gate 1, cf. the 2026-07-21 martingale-basis R-a rejection): it
   is a DIRECTIONAL tail-risk lever that bets AGAINST the basket's own
   mean-reversion recovery thesis (the deep losers are held precisely to
   profit when price reverts to TP); nets NEUTRAL at the instant (pays L out
   of P), buying reduced future tail variance + a VWAP nudge toward TP, at
   the cost of banked profit if price reverts. DEPENDS ON E6 (needs the
   partial-close primitive + dispatcher landed first). Open sub-decisions to
   spec at E8 Gate 1: E8-O1 reinvest fraction f (input; default off / 0);
   E8-O2 target = new anchor only vs next-N losers; E8-O3 atomic sequencing
   (harvest must be REALIZED before the funded slice is sized - no
   hypothetical funding; partial-fill discipline); E8-O4 how L is measured
   (realized close P/L in account currency; cross-currency valuation
   collapses on USD-quote symbols); E8-O5 gate/skip when f*P < 1-lot-step
   loss (nothing affordable to slice); E8-O6 interaction with the T3 gate
   and single-fire rule (E8 rides a T1/T2 fire, so it is NOT a separate
   dispatcher branch - it is a follow-on to a full-close fire). NOT STARTED;
   no matrix, no code.

## Verified (demo, logs audited)
Stages 1-7 SEALED (S7 sealed 2026-07-16 on b23; kill tests on b21).
Stage 8 Step 1 SEALED by Jeff 2026-07-20 on b28 (see seal section).
Stage 8 Step 2 (draggable lines) is the only parked Stage 8 item.
Stage 9 Step 1 SEALED by Jeff 2026-07-20 on b29 (tester interactive).
Stage 10 (observability batch) SEALED by Jeff 2026-07-21 at Stage10-b32.
A1 guards A/B/C, A2 (reworked b31), A3 (>0 branch), A4 all PASS with
audited live logs; A5 + A3 0-stops sub-case accepted by inspection.
Full scoreboard in HANDOVER_2026-07-21_stage10_b32.md.

## b34 changes (E1: lot-weighted anchor - SEALED by Jeff 2026-07-23).
## MONEY PATH - anchor basis change. All gates cleared (locked-decisions
## 2026-07-23; docs/E1_MATRIX.md 25 rows; docs/E1_PLAN.md;
## docs/E1_CHECKLIST.md all PASS across 5 live runs). +11 lines
## (4296 -> 4307). Compiled clean (0/0, Jeff's terminal).
1. ComputeTargets: loop now accumulates sumPrice=sum(lot*entry) + sumVol;
   g_curAvgEntry = sumPrice/sumVol (was sum(entry)/count). avg-TP (>1
   level) reads g_curAvgEntry (inline sum/count duplicate removed).
   anchorEntry (lowest-level SL anchor) + levelCount==1 TP UNCHANGED.
   Stale "simple average implemented to match spec" comment replaced.
2. ComputeProjection: loop now accumulates sumWV=sum(lot*entry); avgEntry
   = sumWV/lots (was sum(entry)/count). Drives dashboard avg-entry row +
   "Proj at TP/SL" - now the SAME lot-weighted basis as the engine (no
   b26/S8-25 display drift). Per-leg pTP/pSL math untouched.
3. Lot-weighted computed IN-LOOP at both existing scan sites (no
   redundant per-tick pass). A shared helper was drafted then REMOVED
   before handoff (it had no caller - both consumers own a loop - so it
   was dead code / unused-function warning risk at gate zero); deferred
   to E4, which needs the average outside these loops. C-1 single-basis
   guarantee is enforced by matrix recompute, not code sharing.
UNCHANGED (money/state): Recovery lot sizing (ComputeLevelLot) + level
spacing; SL anchor (lowest-level entry); CostCoverPoints; manual-exit
substitution + [MANUAL] tag; state schema + RunStateSelfTest (no new
persisted field - g_curAvgEntry already per-pass non-persisted). Equal-
lot sequences are bit-identical to b33 by construction (weighted==simple
when lots equal). Hygiene: 0 bare LF, ASCII-only, brace delta preserved
(-1 pre-existing string/comment brace, +2/+2 from the new helper).
STATUS: SEALED by Jeff 2026-07-23. Verified across 5 live demo runs on
XAUUSD.s (audited to the cent, docs/E1_CHECKLIST.md): unequal-lot BUY
10-level lifecycle (weighted TP exact every level + BE fire + weighted-TP
exit), equal-lot SELL 10-level no-op (weighted==simple) + SELL BE, trail
activation (weighted threshold discriminated vs simple), manual-TP edit
(path unchanged, computed re-assert weighted), hard-kill recompute +
lowest-level re-anchor. SELL/descending/manual-list by equivalence (the
averaging code has no direction/order term). No FAILs, no findings.
Empirical: XAUUSD.s stops level read 100 pts at 22:03/22:11 inits (within
the DYNAMIC 20-100 band). E4 (Tier 1) is now UNBLOCKED - E1 has landed.

## b33 changes (Stage 9 Step 2: tester pending-line NUDGE, matrix SEALED
## 2026-07-21). ZERO money paths (trade-primitive count 8=8 vs b32).
1. INPUT InpTesterNudgePts (default 50) + "=== Tester (Stage 9) ===" group.
   Global g_nudgePts clamped >=1 in OnInit (N1-5). LogTesterModeOnce now
   says "12 buttons" and announces the nudge step.
2. NEW FN NudgePendingLine(dir) [helper-before-caller, above
   HandlePanelClick]: moves ONLY PLINE OBJPROP_PRICE by +/- g_nudgePts;
   reads g_pendDir, never writes (N3-4); no-line -> INFO "no pending line
   to move" (N3-3, not silent). Free movement either side of market;
   CONFIRM stays sole authority (G4).
3. DISPATCH B_PUP/B_PDN in HandlePanelClick (reuse shared un-press +
   PanelRefresh). 
4. LAYOUT (placing branch): TESTER-only 4-button row CONFIRM|+|-|CANCEL
   via x-cursor; LIVE else-branch byte-identical (bw2+40 CONFIRM, N3-1).
   Nudge buttons collapse to 10x10 off when not placing, tester-guarded
   so the live panel never creates the objects.
5. POLL ARRAY 10 -> 12 (B_PUP/B_PDN appended last; up-before-dn = N1-4
   order); loop bound now ArraySize (no second magic number). Existing 10
   dispatch order + behavior unchanged.
No persisted field added (state schema/self-test unchanged, N4-2). Line
delta +60 (est. was +40; tester layout split + comments ran longer).
STATUS: SEALED by Jeff 2026-07-21. All 20 checklist items resolved
(12 PASS audited, S13/S14 equivalence, S15/S17/S19/S20 inspection).
S1 full lifecycle recomputed exact to the cent; money engines proven
byte-identical to b32. No FAILs, no new parked items.

## b32 changes (Stage 10: A5 reword, 2026-07-21)
Finding (evidence: every reason-5 deinit this session -> "acquired (no
existing lock)"): OnDeinit calls ReleaseInstanceLock() UNCONDITIONALLY,
so a clean re-init (param change, recompile) releases the lock and the
next init logs "acquired", NOT "re-asserted". The re-assert branch
(owner==ChartID + fresh heartbeat + lock present) is therefore only
reachable via an UNCLEAN shutdown that skips OnDeinit. b29's and b31's
"parameter-change re-init" descriptor named an unreachable case.
FIX (wording only, line count unchanged): re-assert message now names
ONLY the unclean-shutdown-survivor case and notes a clean re-init
releases the lock first. A5 accepted by INSPECTION: trigger branch
byte-identical to b29, string-only change, and forcing a hard-kill +
fast-restart purely to watch a wording line is disproportionate.

## b31 changes (Stage 10: A2 REWORK after live FAIL, 2026-07-21)
Live verification found A2-as-b30 broken two ways (evidence retained):
- S10-11 FAIL: init sibling never fires - MQL_TRADE_ALLOWED reads TRUE at
  OnInit even with F7 "Allow Algo Trading" unchecked (12:45 init silent,
  12:46 send blocked "by client"). Flag does not track the checkbox at
  init on this MT5 build.
- TP4 (flag-aware 10027) was on the PENDING path only; the common
  MARKET-entry path (E7) printed MT's generic string, no cause hint
  (12:46 BUY 10027). BUT the flag IS correct at TRADE time: 12:55 pending
  10027 with box off printed the EA-checkbox branch = S10-15 PASS.
b31 fix (ZERO money paths, +8 lines 4228->4236):
1. Removed the dead init sibling (TP3). Toolbar-off at init still covered
   by the existing WARN.
2. New helper AutoTradingDisabledHint() - single source for the 3-branch
   10027 cause hint, called at SEND time only (flag reliable there).
3. E7 (market entry) now appends the hint on 10027 (was bare).
4. P6 (pending) now calls the helper (+ keeps "Distance was fine.") -
   no duplicated branch logic to drift.

## b30 changes (Stage 10: observability batch, matrix SEALED 2026-07-21)
Design: STAGE10_MATRIX.md (20 rows) + STAGE10_PLAN.md (7 touch points).
ZERO money paths - emission/wording only. +31 lines (4197 -> 4228).
Compile is gate zero (Jeff's terminal); not yet compiled.
1. A1 (M1): Guards A/B/C blocked-while-flat now FILE-log a WARN, not
   dashboard-only. Reason-tracked via transient g_flatBlockReasonLogged
   (0/1/2/3): one WARN per reason, re-announce on reason switch, re-arm
   on clear or when a sequence opens. reasonNow set only in the flat
   branch => never fires while a sequence is live (M1-7). Closes the
   Inputs-Reset silent path that bit Jeff (Guard A blocked, no journal).
2. A2 (M2): per-EA MQL_TRADE_ALLOWED now checked. Init sibling WARN
   (gated toolbar-ON && program-OFF, no double-blame) names the EA
   properties checkbox. 10027 diagnostic now reads both flags live and
   names the ACTUAL off-switch (toolbar / EA-checkbox / toggled-at-send)
   instead of always blaming the toolbar - same class as the b27
   distance/10027 misdirect fix.
3. A3 (M3): broker-geometry INFO now says "no fixed stops/freeze
   reported (0 pts)" + dynamic caveat when the broker reports 0, instead
   of a bare "0 pts" that read as known-safe.
4. A4 (M3): tick/ask recovery-signal branch now logs an INFO naming the
   tick basis (was silent; only bar-close mode logged, at 1970).
5. A5 (M3): own-chart lock re-assert message now names the unclean-
   shutdown-survivor case, not only parameter-change re-init.
6. A6 PARKED - manual-SL-refused throttle; never observed spamming
   (Jeff 2026-07-21). Re-opens only on real repeat evidence.
No persisted field added => state-file schema / self-test unchanged.

## FINDING (raise with Jeff) - stale broker fact in this manifest
The Environment note above states "Doo Prime XAUUSD.s stops level =
100 pts" as a constant, but the b29 handover empirical ledger records
it as DYNAMIC 20-100 pts intraday (sampled). A3 (above) codifies the
dynamic reality. The "= 100 pts" line should be reworded to "sampled
100 pts; DYNAMIC 20-100 intraday" - not silently changed here because
it underpins sealed b28 deferral evidence (93 < 100). RESOLVED 2026-07-23:
the Environment note already read DYNAMIC (not a "= 100 pts" constant);
Jeff confirmed the wording and it now names the stops level as the broker
minimum SL/TP distance and ties the 100-pt sample to the sealed 93 < 100
evidence. See F2 below.

## FINDINGS (raise with Jeff) - 2026-07-23 enhancement input merge
From docs/ENHANCEMENT_INPUT_2026-07-23_tier1.md. F1-F4 RAISED, none
applied to code or to the referenced STATE.md text yet.
F1. E1 wording (backlog above): the ORIGINAL E1 line read the choice as
    open ("SIMPLE avg vs lot-weighted"). Jeff directed LOT-WEIGHTED
    2026-07-23. E1 has been reworded in the backlog to record the
    intended direction while keeping the Gate 1 requirement. The
    "Parked additions 2026-07-20" evidence block (below) is UNCHANGED -
    it still states simple-vs-lot-weighted as pending because it is the
    dated evidence record, not the decision. Do not edit that block.
F2. RESOLVED 2026-07-23. The stale-broker-fact FINDING immediately above
    (stops level "= 100 pts" constant vs the DYNAMIC 20-100 pts ledger)
    was found already corrected in the Environment note - it read DYNAMIC,
    not a constant. Jeff confirmed the wording; the note now names the
    stops level as the broker minimum SL/TP distance and ties the 100-pt
    init sample to the sealed b28 93 < 100 deferral evidence. No code
    change (doc clarity only).
F3. Shadow log cosmetic (reference-EA defect, informational): its three
    Tier 1 CLOSING deals each print "Confirmed initial deal #N. Position
    count is 0", misclassifying close-deals as initial entries and
    reporting count 0 while 7 positions remained open. Recorded as a
    defect CLASS for TRTM to avoid - close deals must NOT route through
    the initial-entry branch. Not a TRTM bug; a design guardrail note.
F4. Shadow's break-even engine is UNOBSERVED across the full four-day
    run despite InpEnableBreakEven=true: no BE line, no SL modification,
    no armed message; every modify carries sl: 0.00000. Reason
    demonstrated (not assumed): price ran persistently AGAINST the
    basket, and the two times positions moved into profit Tier 1 closed
    them (14:57 06.24, 15:48 06.25) before any held the 200-pt trigger.
    STRUCTURAL NOTE worth carrying into TRTM design thinking: an
    aggressive Tier 1 can systematically harvest exactly the positions a
    BE engine would otherwise arm on. TRTM's own BE is sealed; if
    Shadow's BE is ever wanted as a reference it needs E7 R5 (price
    favourable AND Tier 1 disabled).
F5. RAISED + ANNOTATED 2026-07-25 (E5 Gate 4 recompute). The sealed E5_MATRIX.md
    WORKED REFERENCE (Tier 2 fire VWAP 1.9311258 / margin 181.6 pts) and the T2-O4
    locked decision claimed Tier 1's gate was ALSO met at the 07/02 15:30 Tier 2
    fire, "proving" Tier-2-first precedence. RECOMPUTE (two independent ways:
    0.5985490/0.31, and the group-P/L identity 46.29/(0.31*1e5)) gives margin
    149.3 pts (VWAP 1.9308032), BELOW the 150 threshold - Tier 1's gate was NOT met.
    The matrix numerator was 0.5986490, exactly 0.0001 above the real 0.5985490 (a
    division slip). CONSEQUENCE: the reference run has ZERO both-gates-pass
    observations; T2-PR1 precedence has NO reference support and MUST be verified
    LIVE (constructed both-gates-pass tick, already in the plan's verify map). NOT a
    code defect (Tier-2-first is correctly implemented + money-neutral per T2-PR4),
    NOT a re-seal, NOT a STOP. Matrix (WORKED REFERENCE / G-PR / T2-PR1 / Status) and
    the T2-O4 block annotated in place (evidence corrected; the locked DECISION and
    the matrix SEAL are unchanged). Full recompute in docs/E5_VERIFY_CHECKLIST.md F5.

## b24 changes (Stage 8 Step 1: manual exit adoption, matrix SEALED)
Design: STAGE8_MATRIX.md (37 rows, sealed 2026-07-16). Summary:
1. SequenceState: manualTP/manualSL persisted (absent-key = 0.0,
   backward compat; self-test extended). 14th save site at adoption.
2. DetectManualExitEdits (pre-substitution, each pass): armed-ticket
   deltas classified - adopt (WARN w/ money impact if exposure-
   increasing, else INFO) / conflict = adopt none + WARN / post-BE
   looser SL refused / trailing skipped (ratchet path owns it).
   Removals never adopted - enforce loop reverts + WARN (both TP+SL).
3. Want-value substitution: owned manual overrides computed before
   ApplyProtectiveEngines; engines still tighten on top. Exceeded-
   close messages name manual vs computed. Re-anchor INFO gated off
   while manual SL owned.
4. Structural TP release (ReleaseManualTP): level add / level close /
   trail-arm, WARN names trigger. Manual SL: NO structural release
   (locked - risk statement + level budget).
5. ReconcileManualExits (end of Reconcile live path): ownership
   continues on agreement; death-window close releases TP only;
   dead-window edits adopted (M7-5); mid-propagation kill completed
   + WARN (M7-7); conflicts drop to computed + WARN (M7-6). Seeds
   lastApplied/armed; one-pass detection skip (Reconcile's verdicts
   propagate without re-classification).
6. Dashboard: TP/SL rows show " [MANUAL]" while owned.

## b25 fix (found live 2026-07-17, Jeff's log - S8-2 regression FAIL)
b24 detection read the EA's OWN stale write after a structural recompute
as a trader edit (cur == lastApplied != new want for one pass) and
adopted its own previous TP: adopt/release oscillation per level add,
TP never recalculating. SL variant latent and worse (no structural
release = stale anchor frozen permanently). Fix: candidate requires
delta from want AND from lastApplied (the discriminator policy A had,
dropped in the b24 rewrite). Matrix row M5-6 added; S8-2 hardened.

## b26 fix (found live 2026-07-17, Jeff's dashboard observation)
Manual substitution was enforcement-path only: dashboard TP/SL rows,
Proj at TP/SL, and LogStructure projected from raw computed while the
broker ran on the manual value (TP row showed computed value wearing
the [MANUAL] tag; projection frozen). Fix: same substitution at both
display call sites; zero money-path changes. Matrix M2-7, checklist
S8-25 added. Pre-existing (NOT b26, parked as fold-in candidate):
Proj at SL under BE projects from the computed anchor, not the BE
floor - predates Stage 8, raise for a display decision separately.

## b27 changes (found live 2026-07-17, BE + pending sessions)
1. D2 lock enforced at arm: manual SL cleared with INFO at BE trigger
   ("BE floor owns; tighter edit can re-own, M6-1") and at trail
   activation ("ratchet owns; tighter edit becomes floor"). b26 left
   manualSL set after arm - no money impact (floor logic superseded
   it) but dashboard showed [MANUAL] on an engine-owned SL and fed
   defect 2.
2. Exceeded-close labels derive from the value's ACTUAL source
   (manual / BE floor / trail ratchet / computed by comparison, not
   manualSL>0). b26 labeled a BE-floor backstop close "manual (trader
   risk cap)" - wrong provenance in a money log line.
3. LogBrokerExitGeometry() at init (both paths, incl CONFIG-BLOCKED):
   one-shot INFO stops/freeze levels + config guidance WARNs when BE
   (Trigger-Offset < broker min: stop born unplaceable, backstop
   closes at BE price but NOT broker-held/kill-proof) or Trail
   (Distance < broker min: chronic deferral) geometry cannot place.
   Jeff's request: broker constraints guide config, not surprise
   mid-trade. Plus WARN when AutoTrading toolbar is OFF at init.
4. P6 pending-reject WARN is retcode-aware. Found live: 10027
   (AutoTrading off, toolbar) printed the fixed "broker min distance"
   suffix and sent Jeff hunting a distance problem that pre-check had
   already passed (line 262-344 pts out). 10027/10026/10017 now name
   the real cause; 10015/10016 carry the distance context.
   (Also confirmed from code: NO auto-retry on pendings - the 3 rapid
   sends were 3 confirm clicks; success clears armed state so
   double-placement is not possible.)

## Session 2026-07-18 (weekend, BTCUST surface)
Locked: seal-evidence amendment - symbol-AGNOSTIC branches accept
BTCUST demo evidence (kill battery S8-23/S8-24, S8-12/13/14, 10027);
symbol-SENSITIVE items (money-impact arithmetic, M6-1, S8-17, SELL
lap) remain XAUUSD.s-only. Rationale: TRTM is multi-instrument by
design; persistence/reconcile paths have no symbol math. Rejected:
BTC-for-everything.
S8-14 manual conflict window: attempted x3, best separation 525ms
(adjacent passes) - NOT reproducible manually. Accepted per procedure;
conflict branch evidence = K4 (M7-6 reconcile path), now REQUIRED.
Sealed this session: S8-23 (terminal-restart half, K0), S8-24a (K1,
lock re-assert proves hard kill vs K0's clean release). Bonus: 6-flip
S8-9 chain + fat-finger 650008.00 adoption (58,585,827-pt WARN exact)
recorded as live evidence attached to the rev-2 locked rationale.
BTCUST empirical: stops/freeze 0 pts at init; spread ~1400-1418 pts;
tether tick-value factor ~0.9991 on all money projections; MaxSpread
80 (gold-tuned) forfeited L2 until raised (forfeit WARNs correct).

## b29 changes (Stage 9 Step 1: tester interactive mode, matrix SEALED)
Design: STAGE9_MATRIX.md (21 rows, 5 groups, sealed 2026-07-20).
Purpose: make the SHIPPING EA interactive in the MT5 visual tester
(chart events never fire there, build 5833) with ZERO live-chart
behavior change. NO money-path changes in this build.
Touch points (+55 lines, all one file; +27 was the code estimate,
overage is inline rationale comments, no extra logic):
1. TP-1 PanelButtonSet create-block: OBJPROP_ZORDER=10 on buttons
   (bg stays 0), unconditional (D1). Only live-visible delta; M4
   proves live clicks unaffected.
2. TP-2 PollTesterButtons(): MQL_TESTER-gated, polls 10 button STATEs
   every tick (D2, no throttle); latched button -> [TESTER] click
   line -> HandlePanelClick (reused verbatim, un-presses internally).
   Two-latched-same-tick dispatch in array order (M2-5).
3. TP-3 OnTick head: poll call placed ABOVE the g_configBlocked
   early-return so a click under config-block still reaches
   HandlePanelClick's own guard (M3-1). Verified 4144 before 4145.
4. TP-4 LogTesterModeOnce(): one-shot [TESTER] init INFO (D3),
   MQL_TESTER-gated, called from BOTH OnInit exit paths (config-
   blocked + normal) so the channel is announced either way.
UNCHANGED (explicit): HandlePanelClick body, OnChartEvent (live event
path byte-identical - regression anchor), all 10 click handlers, ALL
money paths (exits/recovery/adoption/reconcile/BE/trail), state
persistence + self-test (no new persisted field), PanelRefresh value-
update path, all inputs. MQL_TESTER is net-new in the file.
Hygiene: brace delta -1 (unchanged), CRLF clean (0 bare LF), ASCII-
only. Cannot compile MQL5 - compiler output is checklist gate zero.

## b28 fix (found live 2026-07-18, K2 kill test on BTCUST - FAIL)
K2 (S8-24b) FAIL on b27: death-window close released manual TP
correctly (M7-4 WARN), but ReconcileManualExits' M7-5 branch then
re-adopted the SURVIVING ticket's broker TP 64500.00 - the EA's own
pre-kill propagation - as a trader edit, because the release had
already cleared manualTP and the branch lacked the b25 discriminator.
Net: computed 64272.94 never re-asserted; the release WARN's
"re-asserted" claim was false. SL half PASSED (ownership continued).
Root cause: order-of-operations (release clears ownership, then
classification runs against the emptied persisted value). Fix:
capture releasedTP at the release site; M7-5 candidate must differ
from it; suppressed case logs one-shot M7-8 INFO. Nuance mirrors
M5-6: a genuine dead-edit to exactly the old value is reverted once.
Matrix row M7-8 (38 rows); S8-24b hardened. Live-path detection
untouched (b25 discriminator already correct there). Queued
observability items remain queued (fix-only build). FAIL evidence
retained: 23:44:59 log block 2026-07-18, b27.

## Stage 9 Step 1 - SEALED by Jeff 2026-07-20
Tester interactive mode on the SHIPPING EA. All 19 checklist items
PASS. Two environments: LIVE demo (regression) + MT5 visual tester
(GBPAUD.s M15, build 5833). Evidence audited to the cent.

LIVE regression (safety gate - proves zorder change is clean live):
- S9-1 PASS: live init shows NO [TESTER] line (gate holds, MQL_TESTER
  false live). S9-2 PASS: all buttons dispatch via OnChartEvent, NO
  [TESTER] poll line ever (verified absence). S9-3 PASS: object list
  = 0 objects (buttons still HIDDEN, no strays, screenshot). S9-4
  PASS: zorder survived ~3 min refresh churn, all buttons responsive
  first-click (M4-3 clean, no finding).

TESTER items:
- S9-5 PASS: one-shot [TESTER] init INFO, at init not per-tick (x2+
  launches). S9-6 PASS: same line fires from the CONFIG-BLOCKED init
  path too (TP-4 both call sites live).
- S9-7/S9-8 PASS: poll channel dispatches on shipping EA; ALL 10
  buttons have DIRECT [TESTER] poll lines (equivalence not needed) -
  B_BUY/SELL/CLOSE/PBUY/PSELL/PCONF/PCXL/CXLP/BE/TRAIL.
- S9-9 PASS: latch-fires-once, accepted on ~18-click accumulated
  evidence (no double-fire ever). S9-10 PASS by inspection+procedure:
  same-tick two-button contention not manually reproducible (3 tries,
  best 1 tester-sec; mirrors S8-14). Poll loop is for(i=0..9) over a
  static array, no inter-iteration state -> array-order dispatch is a
  structural guarantee. Adjacent-tick sequential (E4 arm-switch)
  directly evidenced.
- S9-11 PASS (the no-silent-path row): under config-block the poll
  reaches HandlePanelClick (loop sits ABOVE the OnTick config-blocked
  return, 4144<4145), refusal logged ONE-SHOT via AlreadyLogged, no
  order, no silent swallow. Repeat clicks still emit the poll line
  (channel never silent) while the refusal is suppressed (one-shot) -
  both observability axes satisfied. S9-12 PASS by composition: true
  mid-run input change is a TESTER LIMITATION (inputs locked per
  pass); block->clean transition proven by blocked-run clean latch
  behavior + clean-run dispatch + g_configBlocked reset at OnInit
  boundary (line 4009, code-confirmed).
- S9-13..S9-19 PASS: full lifecycle via poll. BUY/SELL arm+open
  (signs exact), CLOSE arm+confirm+flat (x2), pending PBUY place+
  confirm+CXLP cancel AND PSELL/PCXL placement-cancel, BE arm+trigger
  (floor = avg + 30 offset exact: 1.88457+30pts=1.88487), trail
  arm+ratchet+exit (activation -100 exact; steps 34pt/11pt >= min 10;
  exit on trailed SL 1.88297, attribution correct). Pending-confirm
  broker-min guard fired correctly (line 1pt from market < 25 min,
  named cause).

TESTER EMPIRICAL FACTS (ledger; terminal is truth):
- GBPAUD.s stops level = 25 pts (tester), confirms prior probe.
- Cross-pair first-trade symbol auto-sync (GBPUSD.s, AUDUSD.s load on
  first GBPAUD position): this is MetaTester's USD-valuation engine
  loading conversion legs, NOT a TRTM behavior (plain tester lines,
  no [TRTM] tag; TRTM only touches _Symbol via the wrapper). Would
  reproduce on b28. Verifiable: USD-quote symbol shows no pop-ups.
- Config-block refusal ("Buttons are config-blocked") is one-shot in
  tester too (AlreadyLogged cfgclick).
- Tester input limits: inputs locked per pass (no mid-run change);
  object drag dead (draggable pending line). WORKAROUND b33: Stage 9
  Step 2 adds tester-only +/- nudge buttons to move the pending line.
- MT5 visual tester has NO in-pass EA restart (observed 2026-07-21,
  Jeff-corrected): no remove/re-attach, no Properties/param-change
  re-init mid-pass. To re-init you must stop and restart the whole pass
  from the beginning. => restart-row tests (e.g. S18) run on a LIVE demo
  chart, where remove/re-add / recompile / param-change fire a real
  OnDeinit->OnInit. (OBSERVED, not assumed.)

## b29-QUEUED observability batch: NOW BUILT as Stage10-b30 (2026-07-21).
Own matrix/checklist (STAGE10_*). All 5 confirmed items (A1-A5) in the
build; A6 parked. Awaiting live+tester verification before seal.

## Stage 8 Step 1 - SEALED by Jeff 2026-07-20
Final market-hours session (XAUUSD.s, demo, logs audited to the cent):
- M6-1 PASS 07:16:42 - post-BE above-floor SL edit 3991.74 (floor
  3991.66, +8 pts) adopted INFO with level-budget note. BE trigger
  3992.36 fired @ 3992.59; floor = avg 3991.36 + 30 pts exact;
  deferred placement (93 pts < 100 min) then applied - acceptable
  per seal criteria.
- S8-17 PASS 16:01:01 - manual TP 4024.59 owned at trail arm ->
  "RELEASED - trailing armed" WARN (M5-3 call site), TP removed same
  pass, supersede INFO for owned SL 4009.46, activation SL
  4021.06 = 4022.56 - 150 exact.
- SELL lap PASS (three sequences 16:02-17:45):
  S8-10(S): tighter-classification SELL sign flip proven (4048.72,
    4040.91 each lower = tighter -> INFO; same branch as
    tighter-vs-computed). Loosen side corroborated: 4050.54 WARN
    $34.64 = 1732 pts x 0.02 exact (M3-2 SELL, gold arithmetic).
  S8-15(S): PASS twice (L2 add 16:17, L3 add 17:42) - release WARN
    names level, computed re-asserted, manual SL untouched in every
    exits-applied line (M5-1(S) + M3-4(S)).
  S8-6(S): PASS 17:44:54 - 3-level seq (0.02/0.02/0.03), TP edited
    on MIDDLE ticket 666655888 (L2), adoption INFO (36 pts closer =
    exposure-decreasing, correct), propagated to L1+L3 within 216ms
    one pass, all 3 carry 4015.70.
- Projection audits exact throughout: 2-level +12.00/-35.76;
  3-level +23.11/-53.19 (proj from manual SL when owned - display
  truth holding); computed TP 4015.34 = simple avg 4018.3433 - 300.
- Bonus evidence: M6-3 ratchet-floor adopt live BOTH directions
  (4021.26 BUY 16:01:12, 4024.36 SELL 16:29:15) - upgrades S8-21
  from equivalence to direct evidence.
- First trail-arm attempt 07:52 was NOT S8-17 evidence (L2 add at
  07:41 had already released the TP via M5-1; M5-3 site never ran) -
  rerun performed; recorded so equivalence is never claimed here.

## Accepted cosmetics (recorded, not churned)
- Benign duplicate "Exits applied" line after stops-level deferral
  retry (same value, no money impact). Seen 16:01:07/16:01:08 (BUY)
  and 16:29:06 (SELL). Display/log ordering quirk only.

## Parked additions 2026-07-20
- Computed-TP anchor: SIMPLE average of entries (code comment lines
  1094-1097 marks simple-vs-lot-weighted as a PENDING decision,
  "implemented to match spec until then"). First unequal-lot live
  evidence today: 0.02/0.02/0.03 -> simple avg 4018.3433 vs weighted
  4018.6414; simple sets TP beyond financial BE+300 when late lots
  are larger (errs profitable). Needs its own Gate 1 when raised -
  money-path change, do not fold in.

## Locked decisions log (additions this session)
2026-07-23 E4 O1 RUNG RE-ARM = UNRESTRICTED REFILL (Gate 1 LOCKED; matrix +
plan still required before any code). After a Tier 1 fire vacates a rung's
ADDRESS, that address refills by the ORDINARY recovery-ladder re-arm - the
same derived path as the level's first open (price = anchor + N*interval, lot
= ComputeLevelLot(N) under C3 preserved index). NO extra re-arm-travel
criteria, NO "armed" flag, NO per-rung last-closed state. Nothing new
triggers the refill (the normal recovery ladder recomputing from the
surviving top does) and nothing is stored - both price and lot stay DERIVED,
C3 invariant intact. FIRE-GROUP reminder (so the re-arm scope is not
misread): Tier 1 closes the anchor (oldest) + ALL currently-profitable
positions, so a 6-level basket can vacate e.g. L1(anchor)+L4/L5/L6, leaving
underwater survivors L2/L3 - not just top+bottom; every vacated address
re-arms by the same rule.
  DIRECTION REALITY (Jeff's clarification 2026-07-23, structural not
  probabilistic): only the HIGHER closed rungs re-arm; the LOWEST closed rung
  (the anchor) NEVER re-arms. The recovery ladder extends ONLY in the adverse
  direction (a SELL adds higher rungs as price rises), never below the current
  lowest survivor. The closed anchor sits at the FAVOURABLE extreme (lowest
  price for a SELL), so revisiting it needs price to move FOR the basket -
  which heads toward basket TP, not toward a recovery add. Concretely: a fire
  closes L1(anchor,bottom) + the profitable top band L4/L5/L6, leaving
  survivors L2/L3; recovery re-arms L4->L5->L6 above the top survivor as price
  moves adverse again, and L1's address is never revisited by an add.
  RATIONALE: every refill->close cycle is net-POSITIVE by construction - the
  threshold guarantees the group nets >= MinProfitPoints/lot (run A +30.16
  lot-pts; run B fire2 +29.72), so there is NO loss mechanism to gate against.
  Rate is already bounded: the bar-close entry gate caps refills at 1/M15 bar
  (<=96/day) and each refill still needs a qualifying tick clearing the
  threshold (observed: 2 fires in 4 days, run B). A re-arm-travel gate would
  defend against no loss while forcing per-rung STORED state that breaks C3's
  derived-only design and adds a fresh touch on the sealed ladder - cost
  against zero financial benefit. Jeff confirmed 2026-07-23.
  LADDER-CONSUMPTION cost ACCEPTED (bounded by fires; each fire spends the
  oldest; 9 fires empties a 9-rung ladder even if all 9 profit) - that IS the
  intended pressure-valve behavior. The residual "should deeper/later fires be
  worth MORE" question is handed to O2, not gated here.
  Rejected: require extra travel before a vacated rung re-arms. Rejected -
  defends against no loss (every cycle net-positive), requires per-rung stored
  state breaking C3, and duplicates the rate throttle the bar-close gate
  already provides.

2026-07-23 E4 O4 FAR-SIDE PRICE = DIRECTION-DERIVED, basis = PLATFORM INVARIANT
(Gate 1 LOCKED; matrix + plan still required before any code). The Tier 1
trigger far-price - the price the group's margin is measured against AND the
side the group closes at - is DERIVED FROM BASKET DIRECTION: SELL basket ->
Ask, BUY basket -> Bid. Never a hardcoded/fixed side.
  BASIS (Jeff 2026-07-23, first-principles - stronger than a single Shadow
  observation): a market close of a BUY is a SELL executed at BID; a close of a
  SELL is a BUY executed at ASK. Broker/platform INVARIANT, always true, and
  ALREADY the behavior of TRTM's SEALED TP + manual-exit close paths (buys have
  always exited at Bid across the whole sealed core). So the BUY side needs NO
  Shadow buy fire to justify it - buy-closes-at-Bid is a platform fact TRTM
  already relies on. Shadow's SELL-closes-at-Ask (observed 3x: run A + run B
  x2) corroborates the SELL side.
  DEFECT CLASS the rule guards (EA-CODE risk, NOT a platform risk): computing
  the trigger MARGIN against a FIXED side (e.g. SYMBOL_BID as "current price"
  regardless of direction). The CLOSE always executes on the correct broker
  side, so the danger is a MISMATCH - the EA tests the margin on the wrong
  side, so tested margin != realized margin by one spread (a BUY tested vs Ask
  fires ~1 spread optimistic; realized close at Bid is worse). TRTM must
  compute the trigger far-price on the SAME side the close will execute, so
  tested margin == realized margin.
  MATRIX: still BOTH laps (SELL + BUY) - NOT to prove buys close at Bid
  (platform-guaranteed) but to prove TRTM's CODE derives the far-price from
  direction and does not hardcode a side. The BUY lap is validated against the
  platform invariant + arithmetic, not against a Shadow reference.
  CONSEQUENCE for E7 R3: R3 ("get a BUY sequence") was listed ONLY to observe
  O4's buy side. O4 is now decided from the platform invariant, so R3 is NO
  LONGER NEEDED for O4 and nothing in E4 blocks on it (R3 retains only general
  buy-side corroboration value; de-prioritized).
  Rejected: any fixed Bid/Ask read - passes SELL-only evidence, breaks live on
  the first BUY basket, surfaces only on the untested side.

2026-07-23 E4 O3 POST-FIRE SUPPRESSION = NONE (no input, no hardcoded timer)
(Gate 1 LOCKED; matrix + plan still required before any code). TRTM does NOT
port Shadow's hardcoded 3s recovery-suppression window and does NOT expose it
as an input.
  RATIONALE: TRTM recovery entry is BAR-CLOSE gated (the same gate O1 relies
  on - 1 refill per M15 bar). A 3s window NEVER binds under bar-close entry:
  the fire lands mid-bar (Shadow log 14:57:40) and the next possible recovery
  entry is the next M15 bar close, minutes away, always >> 3s. Porting the
  timer would be dead code. Shadow itself ran InpRecoveryBarCloseEntry=true in
  both runs AND still hardcoded 3s - a generic defensive belt, redundant once
  entries are bar-gated.
  WHAT ACTUALLY NEEDS PROTECTING (implementation invariant, not a knob): the
  recovery-state refresh (Shadow's RefreshRecoveryState) must be ATOMIC with
  fire completion - synchronous, in the same handler, before any next
  bar-close evaluation - so the next bar-close already sees correct post-fire
  state (survivors, Level, LastPrice). No stale-state window then exists, so no
  timer is needed. A post-fire rung re-arming on the next bar close is exactly
  the O1 unrestricted-refill behavior already locked - desirable, not
  suppressed.
  Rejected: expose a suppression input (a knob that does nothing under
  bar-close entry - misleading). Rejected: port Shadow's hardcoded 3s (dead
  code under bar-close gating).
  PLAN-TIME RIDER (parked): this rests on recovery staying bar-close gated. If
  TRTM ever adds TICK-based recovery entry (relevant to E3 auto-entry),
  revisit with a minimal "no recovery entry on the same fire tick" guard, NOT
  a wall-clock timer. Out of scope for E4.

2026-07-23 E4 O5 GROUP-CLOSE ORDER + PARTIAL-FILL = PROFITABLES-FIRST /
ANCHOR-LAST + ABORT-ON-FAILURE (Gate 1 LOCKED; matrix + plan still required
before any code). CHOSEN - a deliberate safety divergence from Shadow's
OBSERVED order. Rule:
  1. Reuse the SEALED close-with-retry routine (manual-exit/TP path); do NOT
     invent a new close path.
  2. ORDER: close ALL profitable legs FIRST, the ANCHOR LAST (inverts Shadow's
     anchor-first). The anchor is the only loss leg; its loss is realized ONLY
     after the covering profit is already banked. Among profitables, descending
     ticket for determinism.
  3. Bounded retries per leg via the sealed routine, then treat the leg as
     failed.
  4. ABORT RULE: the anchor closes ONLY if every profitable leg is confirmed
     closed. If any profitable leg fails after retries -> STOP, do NOT touch
     the anchor; leave it open. Tier 1 re-evaluates next qualifying tick (group
     re-forms from what is open, threshold re-checked - self-correcting).
  INVARIANT PROOF (protects O2's "group never closes at a combined loss"): all
  profitables + anchor -> = tested group, >=0. Some profitables close then one
  fails -> abort anchor -> realized = pure profit subset, strictly >=0. All
  profitables close then anchor fails -> realized = pure profit, anchor stays,
  strictly >=0. Worst partial outcome is a SAFE DEFERRAL (harvested winners,
  did not shed the anchor this cycle), never a realized combined loss.
  OPTIONAL GUARD NAMED, NOT ADOPTED (Jeff 2026-07-23, my lean out): gating the
  final anchor close on banked-profit-so-far >= anchor cost-to-close would
  cover adverse anchor drift between banking profit and closing the anchor -
  negligible in practice (Shadow's fires landed whole-group on one sub-second
  tick), and the profitables-first order + abort rule already protect the
  invariant. Parked as a cheap future hardening if ever wanted.
  SHADOW EVIDENCE (run B 14:57:40 fire, pasted 2026-07-23, CONFIRMS the
  OBSERVED half and the GAP): Shadow closes ANCHOR FIRST (#2, the loss leg)
  then profitables DESCENDING TICKET (#11 then #10), ONE market order per leg
  (a buy to close each sell), all three filled on one sub-second tick
  (23:49:26.959->.965). NO retry, NO error handling, NO partial-fill path -
  the failure branch is never exercised, so Shadow's logs CANNOT define
  failure behavior. That is precisely why O5 is a TRTM CHOSEN rule. Shadow got
  away with the fragile anchor-first order only because no leg ever failed.
  Also re-confirms F3 (close deals #12/#13/#14 print "Confirmed initial deal
  #N. Position count is 0" - close-deals routed through the initial-entry
  branch; TRTM's transaction handler must not).
  Rejected: Shadow's anchor-first (realizes the loss before securing the
  profit - the exact failure the invariant forbids). Rejected: rollback/reopen
  a closed leg on failure (reopening is fresh entry risk - new price, slippage,
  re-derived lot/level). Rejected: all-or-nothing pre-check (cannot pre-verify
  a market order will fill; not implementable).

2026-07-23 E4 O2 THRESHOLD = FLAT MinProfitPoints, scaling PARKED (Gate 1
LOCKED; matrix + plan still required before any code). MinProfitPoints stays a
single flat constant - same value for the first fire and the ninth. NO
depth-scaling term (no 150 + K*(count-MinTrades)).
  RATIONALE: C1's anchor-cost escalation ALREADY provides implicit
  depth-scaling - a more-negative anchor demands a larger profitable tail to
  reach the same VWAP-margin, so later fires are structurally harder without a
  new knob (run B: fire1 surplus +30.16 lot-pts on a 0.01 anchor; fire2
  surplus FELL to +29.72 despite a LARGER profitable tail, because the 0.02
  anchor cost +63% more). Eventually cost-to-close exceeds any achievable tail
  and Tier 1 simply stops firing (run A basket 14:57: L1 27.1 -> L2 46.9 ->
  L3 59.2 -> L4 63.6 lot-pts). An explicit scaling term double-counts this and
  adds an UNVALIDATED tuning constant with zero reference evidence (Shadow ran
  flat 150 across both fires). Reversible: if live TRTM runs later show Tier 1
  firing too eagerly at depth, a scaling term is a clean follow-up.
  Rejected: depth-scaled threshold now - premature, redundant with the
  automatic anchor-cost self-limiting, unvalidated knob.

  TWO-GATE TRIGGER STRUCTURE clarified this session (Jeff's two points
  2026-07-23), both LOCKED, feeding the matrix:
    GATE A (depth): total OPEN POSITION COUNT >= MinTrades. NEW INPUT "Tier 1:
      Min Trades to Activate" (Shadow's MinTrades, was 4; TRTM default 4).
      Gates on the COUNT of currently-open positions, NOT the level index. In
      a fresh unbroken ladder these coincide (reach L4 = 4 open); under C3
      after a fire the index is preserved while the count drops, so they
      DIVERGE and the durable rule is COUNT-based. CONSEQUENCE (Jeff confirmed
      2026-07-23): a fire that drops open count below MinTrades makes Tier 1
      DORMANT until recovery rebuilds the count to >= MinTrades - a shallow
      basket is not under drawdown pressure and does not need the valve;
      Tier 1 re-activates once the ladder deepens again. Count is always the
      REMAINING open positions.
    GATE B (profit): the group (anchor + ALL currently-profitable positions)
      combined P/L must clear MinProfitPoints per lot (the VWAP-margin framing
      is the lot-size-independent form of the same test). This subsumes "is it
      positive?" - clearing a positive MinProfitPoints guarantees combined > 0.
    HARD MONEY-SAFETY INVARIANT (Jeff's Point 1, elevated): a Tier 1 group must
      NEVER close at a combined loss. The ANCHOR alone always realizes a loss;
      the GROUP (anchor + profitables) never does. Positivity is the GROUP
      combined, NOT each leg and NOT the whole basket. O5 (partial-fill) must
      protect this invariant if a close leg fails mid-group.
  PLAN-TIME RIDER (not an O2 decision): MinProfitPoints is in POINTS and
  symbol-relative. Shadow's 150 was GBPAUD.s (5-digit); on XAUUSD.s (_Point
  0.01) 150 pts = a $1.50 move - the DEFAULT value for gold must be chosen
  deliberately at plan time, independent of flat-vs-scaled.

2026-07-24 E4 O2 PLAN-TIME RIDER RESOLVED (Gate 3): InpTier1MinProfitPts
DEFAULT = 150 points. ONE input, in POINTS, symbol-relative, per-chart
overridable - the EA does NOT branch on symbol (same as the existing
InpRecoveryIntervalPts / InpAvgTPPts defaults).
  RATIONALE (Jeff 2026-07-24): TRTM's PRIMARY use is FOREX recovery-trade
  management; XAUUSD.s is only a fast TEST surface (volatility reaches levels
  faster). The shipped default therefore targets the primary use, not gold.
  150 is the forex-native number (Shadow's GBPAUD.s value) and is kept ON
  MERIT for forex, not as a coincidental gold point-count. A gold user
  overrides per chart.
  Rejected: 200 pts (parity with InpAvgTPPts, a GOLD-framed rec I proposed
  before the forex-primary framing was corrected) and 300 pts (one full
  recovery interval) - both were gold-centric and do not fit the forex
  primary use. Reversible per chart at any time (it is an input, not a
  constant).

2026-07-24 E4 H-6 SL RE-ANCHOR IMPLEMENTATION = CONFIRM EXISTING PATH +
FIRE-THEN-RETURN (Gate 3; Jeff confirmed 2026-07-24). NO new SL code. On a
Tier 1 fire, EvaluateTier1 returns from the tick (no recovery add that tick);
the NEXT tick CheckSequenceLiveness prunes the EA-closed anchor and
ComputeTargets recomputes minLvl = new lowest survivor, re-anchoring the SL
through the EXISTING path (EnforceExits:1511) - the same mechanism a manual L1
close already uses.
  RATIONALE: ComputeTargets already anchors SL to the lowest surviving level
  and skips missing tickets; the re-anchor is not new behavior. Fire-then-return
  is the only guard needed (H-5 atomicity - no higher rung added before the
  prune+re-anchor settles). Mid-fire the survivors hold their old (tighter,
  protective) broker-side SL; the basket is NEVER left unprotected. Preserves
  the "EnforceExits is the single SL writer" invariant.
  Rejected: explicit synchronous re-anchor inside EvaluateTier1 - adds a SECOND
  SL writer, touches the sealed exit path more heavily, and risks the async gap
  where the just-closed anchor is still PositionSelectByTicket-visible for a
  tick (wrong-anchor read). H-6 remains a VERIFY-time proof obligation (SL moves
  to new oldest, never references a closed ticket, never unprotected mid-fire,
  BUY+SELL laps), not a code rewrite.

2026-07-24 E4 M-1 WHOLE-BASKET STAND-DOWN (live finding -> matrix rev 2 amendment;
build E4-b36). Jeff confirmed 2026-07-24. When the Tier 1 group would close the
ENTIRE open basket (no underwater survivor remains), Tier 1 STANDS DOWN instead
of firing. Guard: grp size >= openCount (grp always contains the anchor, so this
means every non-anchor position is profitable).
  FINDING (live gold demo, 2026-07-24 16:02): a 4-level all-in-group fire closed
  the whole basket at group margin 152.8 pts, PRE-EMPTING the sequence's own
  AvgTP (200 pts, projected +19.98). Because group==basket, Tier 1's VWAP == the
  sequence VWAP, so with MinProfitPts(150) < AvgTPPts(200) Tier 1 always fires
  first and banks LESS than the sequence would unaided. Spec-compliant with G-1
  but not traced in the sealed matrix (which assumed partial valving on a deep
  underwater basket).
  DECISION (A) chosen over (B): (A) stand down whenever group==whole basket (no
  survivor); (B) stand down only when the anchor itself is profitable. (A) makes
  Tier 1 NEVER worse than the baseline sequence exit (the finding's core concern)
  and covers the anchor-sole-loser case (the likely live fire); (B) leaves that
  case still clipping the TP. Give-back objection answered: standing down hands
  the full close to the sequence's OWN AvgTP-exceeded market close (bank-at-market,
  give-back-averse, banks the higher +200) - deferral to a better guaranteed exit,
  not hoping.
  SCOPE: inert on every partial valve (grp < openCount) - all prior VERIFIED fires
  (GBPAUD SELL x4, gold BUY x5, GBPAUD fire1) had grp < openCount, so they are
  unchanged. Only the whole-basket case flips from fire to stand-down.
  Rejected: (B) anchor-profitable-only (partial fix); accept-as-is (leaves Tier 1
  strictly worse than Tier1-off on green baskets); scaling MinProfit vs AvgTP by
  guidance only (relies on the trader tuning, does not fix the interaction).
  VERIFY BEFORE RE-SEAL: reproduce the whole-basket case -> now logs "Tier 1
  stands down ... (M-1)" and the sequence AvgTP banks the full close; confirm a
  PARTIAL fire still fires byte-identical (regression vs the verified runs).

2026-07-24 E4-b36 SEALED by Jeff. Full evidence-audited verification complete
(see docs/E4_VERIFY_CHECKLIST.md). Matrix rev 2 (36 rows + M-1) SEALED. Every
money-path row recomputed to the cent: fire path BOTH directions (SELL GBPAUD.s
tester, BUY XAUUSD.s tester), re-arm (H-2/H-4/O-1/O-2), dormancy (D-1 observed),
H-6 SL re-anchor (SELL x4 exact; BUY reasoning + direction-signed), X-2/X-3 abort
(reasoning), K-1/K-2/K-3 restart (LIVE demo kill+reconcile), C-1/C-2/H-1, P1
no-fire byte-identity, M-1 whole-basket stand-down (observed: sequence AvgTP
banked +2500 vs Tier1 +500, validated (A) over (B) on the anchor-sole-loser case),
gate zero b36. Build E4-b36 sha256_16 7e14479c83d672a4 / 4483 lines. E4 (Drawdown
Reduction Tier 1) is CLOSED. Deploy to MT5 tree is Jeff's manual step.

2026-07-24 E5 T2-O0 TIER 2 = SEPARATE DEFAULT-OFF TIER (Gate 1 LOCKED; matrix +
plan still required before any code). E7 R1 reference run delivered this session
(docs/STM Drawdown Reduction Tier2 Logs.txt; analysis in
docs/ENHANCEMENT_INPUT_2026-07-24_tier2.md), unblocking E5. Decision: Tier 2 is
adopted as its OWN mechanism, gated by a NEW input InpEnableTier2 (default FALSE,
mirroring InpEnableTier1), REUSING Tier 1's sealed close machinery (group select,
far-side derivation, close-with-retry, TP recompute, recovery refresh). Tier 2
differs from Tier 1 in ONE thing only: the TRIGGER METRIC - group P/L in MONEY
must clear ProfitPercent% of the account reference base, vs Tier 1's group VWAP
clearing MinProfitPoints per lot. Both tiers may be enabled independently.
  OBSERVED BASIS (single Tier 2 fire, 2026.07.02 15:30, recomputed to match the
  log): trigger line "Basket P&L: 31.40 | Required (1.0% of 3026.14): 30.26";
  1.0% x 3026.14 = 30.26 (base = ACCOUNT BALANCE post-realized, proven = 3000 +
  Tier 1's +26.14 realized, NOT equity). "Basket P&L" is the CLOSE-GROUP total
  (anchor #3 -85.68 AUD + profitables #21 +40.32 + #22 +91.65 = +46.29 AUD ->
  31.40 USD), NOT the whole underwater basket. Group rule, anchor-first Shadow
  order (TRTM inverts per O5), SELL->Ask far-side, F3 close-deal defect, and
  count-reindex (TRTM keeps C3) all IDENTICAL to Tier 1.
  RATIONALE: Tier 2 is not redundant - Tier 1's points bar is account-independent;
  Tier 2's 1%*balance bar FALLS as the account draws down, so it eases mid-
  drawdown (mildly pro-cyclical harvest Tier 1's metric cannot express). Separate
  default-off tier keeps E4's seal boundary intact (no re-touch of the sealed
  trigger code), matches Shadow's own structure, and is the cleanest unit to
  matrix/verify.
  Rejected: (unified trigger w/ metric selector) - re-touches just-sealed E4
  trigger code and blurs the seal boundary for less input surface; (decline/park
  Tier 2) - forfeits the account-relative harvest.
  OPEN (resolve next, one at a time): T2-O1 reference base (balance/equity/fixed);
  T2-O2 lock "close-group P/L" naming; T2-O3 percent semantics; T2-O4 Tier1/Tier2
  coexistence + same-tick precedence (UNOBSERVED - fired on different days);
  T2-O5 inherit E4 O5 close order; T2-O6 inherit E4 O4 far-side (BUY lap
  unobserved); T2-O7 cross-currency P/L valuation (NEW money path vs Tier 1;
  collapses to identity on USD-quote symbols like XAUUSD.s).

2026-07-24 E5 T2-O1 REFERENCE BASE = ACCOUNT BALANCE (Gate 1 LOCKED; matrix +
plan still required before any code). Tier 2's percent is taken of AccountBalance:
threshold = InpTier2ProfitPercent% x AccountInfoDouble(ACCOUNT_BALANCE). Matches
the OBSERVED Shadow base (3026.14 = realized balance, proven not equity).
  RATIONALE: balance is stable tick-to-tick (moves only when trades realize), so
  the bar is not perturbed by the very drawdown Tier 2 manages; it scales the
  harvest to account SIZE, giving a predictable account-proportional threshold.
  Rejected EQUITY (balance+floating): the bar shrinks as the basket deepens
  (fires more eagerly mid-drawdown) BUT is tick-volatile and can shrink toward
  zero in a very deep basket -> runaway harvesting on trivial group profit;
  unstable trigger. Rejected FIXED money amount: drops the percent/account-
  relative character, functionally Tier 1 in money units - adds nothing new.
  RIDER for T2-O7: the group P/L (Gate B left side) is in account currency, so
  the same-currency comparison is clean; cross-currency conversion is a valuation
  concern handled in T2-O7, not here.

2026-07-24 E5 T2-O2 MEASURED P/L = CLOSE-GROUP (Gate 1 LOCKED; matrix + plan
still required before any code). Gate B tests the P/L of the GROUP actually being
closed - oldest anchor + ALL currently-profitable positions, valued at the
far-side price - against the T2-O1 bar. Same group selection as Tier 1.
  OBSERVED: the log's "Basket P&L: 31.40" is this close-group total (anchor #3
  -85.68 AUD + prof #21 +40.32 + #22 +91.65 = +46.29 AUD -> 31.40 USD), NOT the
  whole 15-position basket (deeply negative floating at that tick). TRTM must NAME
  it close-group P/L, never "basket P/L" (Shadow's misleading label).
  RATIONALE: consistent with T2-O0 (reuse Tier 1's group-close machinery) and
  preserves the HARD invariant - a positive percent bar guarantees the group nets
  >= 0, so the group can never close at a combined loss (only the anchor realizes
  a loss, covered by the profitables).
  Rejected WHOLE-BASKET floating P/L: a different mechanism (global basket TP)
  that collides with the sequence's own AvgTP and the E4 M-1 whole-basket stand-
  down; not observed. Rejected PROFITABLES-ONLY: breaks parity with the group
  that actually closes and overstates the harvest vs the group net.

2026-07-24 E5 T2-O4 TIER PRECEDENCE = TIER 2 FIRST, FALL THROUGH TO TIER 1
(Gate 1 LOCKED; matrix + plan still required before any code). When both tiers
are enabled, each tick evaluates Tier 2 (percent) FIRST; if its gate passes,
fire + credit Tier 2. Else evaluate Tier 1 (points); if it passes, fire + credit
Tier 1. Both tiers select the IDENTICAL group and reuse the SAME fire-then-return
close, so exactly ONE fire per tick and the group that closes is identical
regardless of precedence - this is an ATTRIBUTION/logging choice, money-neutral.
E4 M-1 whole-basket stand-down applies to BOTH tiers (a whole-basket group defers
to the sequence AvgTP no matter which gate passed).
  EVIDENCE (both Shadow fires, recomputed - reproduces this exact rule): at the
  Tier 2 fire (07/02 15:30) Tier 1's gate was ALSO satisfied (group VWAP 1.93113,
  margin vs Ask 1.92931 = 181.6 pts >= 150) yet Shadow credited TIER 2 -> Tier 2
  has precedence. At the Tier 1 fire (06/30 14:16) Tier 2's gate FAILED (group
  ~26.6 USD < 1% x 3000 = 30.00) so it fell through and fired TIER 1. One
  both-pass observation, arithmetic unambiguous. Shadow = reference; TRTM matches
  its precedence deliberately (no money reason to diverge).
  CORRECTION 2026-07-25 (F5, E5 Gate 4 recompute): the EVIDENCE above is WRONG on the
  both-pass claim. The Tier-2-fire margin consistent with the logged 31.40 USD group
  P/L is 149.3 pts (VWAP 1.9308032 = 0.5985490/0.31, confirmed by the group-P/L
  identity 46.29/(0.31*1e5)), BELOW 150 - so Tier 1's gate was NOT met at the 07/02
  15:30 fire (matrix had mis-stated VWAP 1.93113 / margin 181.6, a /0.31 slip). That
  fire evidences ONLY that Tier 2 fired, NOT precedence. The DECISION (Tier-2-first)
  is UNCHANGED - it stands on merit + money-neutrality (T2-PR4). But there is NO
  reference both-pass observation: T2-PR1 must be verified LIVE via a constructed
  both-gates-pass tick. docs/E5_MATRIX.md (WORKED REFERENCE / G-PR / T2-PR1) carries
  the same correction; code correctly implements Tier-2-first (unaffected).
  Rejected TIER 1 FIRST (diverge): money-identical, but does not match the
  reference and there is no reason to flip attribution. Rejected fully-independent
  evaluators: risks a double-close attempt on the shared group without an explicit
  single-fire guard.

2026-07-24 E5 T2 GATE A = OWN INPUT InpTier2MinTrades, DEFAULT 4 (Gate 1 LOCKED;
matrix + plan still required before any code). Tier 2 eligibility requires open
position count >= InpTier2MinTrades (default 4, = Shadow InpPC2_MinTrades),
a SEPARATE input from InpTier1MinTrades. Same count-based semantics as Tier 1
Gate A: Tier 2 is DORMANT while open count < InpTier2MinTrades and re-activates
as recovery rebuilds the count; count is always REMAINING open positions (post
any fire).
  RATIONALE: separate input keeps the tiers independently tunable (T2-O0 separate-
  tier) and matches Shadow's separate PC2 param; the count gate confines Tier 2 to
  a basket deep enough to be under real drawdown pressure, same as Tier 1.
  Rejected SHARE InpTier1MinTrades: couples the tiers, contradicts separate-tier.
  Rejected NO count gate: could fire on a shallow basket not under drawdown
  pressure; diverges from Shadow.

2026-07-24 E5 T2-O5 + T2-O6 = INHERIT E4 CLOSE MECHANICS VERBATIM (Gate 1 LOCKED;
matrix + plan still required before any code). Tier 2 reuses Tier 1's sealed close
machinery unchanged:
  O5 CLOSE ORDER: profitables-first, anchor-last, abort-the-anchor on ANY
    profitable-leg failure after bounded retries, via the sealed close-with-retry
    routine (E4 O5). Realizes the anchor loss only after the covering profit is
    banked; worst partial outcome is a safe deferral, never a realized combined
    loss - preserves the T2-O2 >=0 group invariant.
  O6 FAR-SIDE/CLOSE PRICE: direction-derived (SELL basket -> Ask, BUY -> Bid;
    E4 O4 platform invariant). Trigger margin measured on the SAME side the close
    executes. BUY lap validated against the invariant + arithmetic (Tier 2 BUY
    fire UNOBSERVED, same as Tier 1).
  RATIONALE: money-safety rules TRTM already settled deliberately for Tier 1;
  reusing them (T2-O0) keeps ONE close path and one set of proven invariants.
  Rejected reopening the close order (e.g. Shadow's observed anchor-first for
  Tier 2): re-litigates a settled money-safety rule for no gain.

  --- E5 GATE 1 STATUS 2026-07-24: locked = T2-O0 (separate default-off tier
  InpEnableTier2), T2-O1 (base=balance), T2-O2 (measured=close-group), T2-O4
  (precedence Tier2-first/fall-through, shared group, 1 fire/tick, M-1 both),
  Gate A (InpTier2MinTrades=4 + count dormancy), T2-O5/O6 (inherit E4 close).
  Gate B = close-group P/L(money, acct ccy) >= InpTier2ProfitPercent% x balance.
  PLAN-TIME RIDERS (resolve at Gate 3 plan, like E4 O2's default): (a) T2-O3
  InpTier2ProfitPercent DEFAULT (Shadow 1.0%) - a percent, symbol-agnostic, but
  confirm the shipped default on merit; (b) T2-O7 cross-currency group-P/L
  valuation to account currency - collapses to identity on USD-quote symbols
  (XAUUSD.s), so TRTM's gold evidence surface will NOT exercise the conversion;
  the matrix needs a cross-currency reasoning row. GATE 2: docs/E5_MATRIX.md
  SEALED rev 1 by Jeff 2026-07-24 (30 rows, 12 groups; 23 NEW Tier-2 rows +
  INHERIT-E4 rows). GATE 3 plan docs/E5_PLAN_2026-07-24_gate3.md CONFIRMED by Jeff
  2026-07-24 (shared-dispatcher; TP-1..TP-7 incl. display-only DASHBOARD "DD Reduce"
  row). BUILT E5-b37 2026-07-24 (sha256_16 73dda148c79f1b27 / 4568 lines, +85 vs
  b36; CRLF+ASCII clean, brace delta -1 pre-existing baseline). EvaluateTier1 ->
  shared FormBasketGroup + FireGroupClose + EvaluateBasketClose dispatcher (Tier 2
  first). Matrix amended rev 2 (+G-DS/DS-1 dashboard). COMPILED clean + DEPLOYED
  (runtime == repo) + VERIFIED (all 34 rows) + SEALED by Jeff 2026-07-25 (seal entry below).

2026-07-24 E5 GATE 3 PLAN-TIME RIDERS RESOLVED (Jeff 2026-07-24; matrix already
sealed, plan + confirmation still required before any code):
  T2-O3 InpTier2ProfitPercent DEFAULT = 1.0% (matches Shadow InpPC2_ProfitPercent;
    percent-of-balance is symbol-AGNOSTIC so no forex/gold split; on merit a
    sensible round harvest bar, and the value the reference evidence was captured
    at). Rejected 0.5% (fires too eagerly, consumes ladder) and 2.0% (fires rarely).
  T2-O7 GROUP P/L VALUATION = SUM of members' POSITION_PROFIT (account currency,
    close-side valued, PRICE-ONLY - excludes swap/commission). Reproduces Shadow's
    31.40 and handles cross-currency + far-side by construction (no manual FX).
    GROUNDED IN TIER 1 CONSISTENCY, not Shadow-matching: the log CANNOT settle
    Shadow's swap handling (the reported "Basket P&L" back-solves the FX rate, so
    swap vs AUD/USD-drift is inseparable; ~1.7% gap between the 06/30 balance-
    implied rate 0.6667 and the 07/02 line-implied 0.6783 could be either). TRTM's
    sealed Tier 1 threshold is price-only (points distance), so price-only Tier 2
    keeps one basis + the >=0 invariant clean; swap remains a separate realized
    cost (C1 accepts the swap-heavy anchor). Rejected INCLUDE-SWAP (splits basis
    from Tier 1, can push a fired group below the bar) and MANUAL price+FX
    (reinvents POSITION_PROFIT, reintroduces the G-V2 cross-currency bug).

2026-07-25 E5-b37 SEALED by Jeff. Full evidence-audited verification complete (see
docs/E5_VERIFY_CHECKLIST.md). All 34 matrix rows (SEALED rev 2) recomputed to the cent /
confirmed. XAUUSD.s money paths (tester): SELL fire x5 + BUY fire x2 (group P/L = sum
POSITION_PROFIT; bar = InpTier2ProfitPercent% x live ACCOUNT_BALANCE - balance chain proven,
NOT equity), anchor oldest-transfer, profitables-first/anchor-last close, SELL@Ask / BUY@Bid
far-side, tick/mid-bar timing, lot-weighted survivor TP, SL re-anchor BUY x2 (+ a real
broker-SL hit that capped the basket), preserved-index re-arm, dormancy (5 fire->dormant->
rebuild cycles), must-nots, M-1 whole-basket stand-down (observed), Tier-2-off byte-inert
(R1), Tier-2-on recovery-unchanged (R2), no persisted field (R3 - self-test PASS), V1/V2/V3
gold identity. PRECEDENCE (T2-PR1..PR4): Tier-2-first credit+return + Tier-1 fall-through x4,
both live-recomputed. K1/K2 restart/kill: LIVE BTCUST demo (symbol-agnostic per the
2026-07-18 seal amendment) - unclean-kill lock re-assert + reconcile rebuilt the 2-level
basket from live positions, NO orphan Tier 2 state (Tier 2 persists nothing). DS-1 dashboard
4 states: Jeff visual-confirmed. Gate zero clean; runtime == repo 73dda148c79f1b27 / 4568.
E5 (Drawdown Reduction Tier 2) is CLOSED. Deploy done (Jeff's manual step); E5-b37
UNCOMMITTED (Jeff's call - E4-b36 committed-not-pushed, E1 pushed origin/main @ 864effe).
  STRUCTURAL INSIGHT (deepens F5): group money P/L = margin_pts x SUM(group lots). The Tier 1
  (points) and Tier 2 (%-money) metrics therefore cross the SAME group margin only at a single
  point (Sumlot = bar/T1), so on a SMOOTH retrace the lower-threshold gate fires first and both
  gates are essentially never "just met" on one tick - a literal both-gates-pass is JUMP-ONLY.
  This is the real reason F5's reference smooth both-pass was an arithmetic artifact. The
  Tier-2-first tie-break (when both pass) is CODE-GUARANTEED (dispatcher checks Tier 2 before
  Tier 1). Live PR evidence this session supersedes the (corrected) reference for T2-PR1.
  F5 remains annotated in docs/E5_MATRIX.md (WORKED REFERENCE / G-PR / T2-PR1 / Status), the
  T2-O4 block above, and the findings register - evidence-only; the DECISION is unchanged.
  Optional-only (NOT blocking, deferred): a literal forced both-gates-pass jump (fragile,
  data-dependent) and an XAUUSD.s live-demo K1/K2 touch (BTCUST already covers symbol-agnostic).

2026-07-23 E1 ANCHOR BASIS = LOT-WEIGHTED, ALL THREE PATHS (Gate 1
LOCKED; matrix + plan still required before any code). Decision: replace
the SIMPLE-average sequence anchor (g_curAvgEntry, TRTM.mq5 line 1091,
"locked structural") with the LOT-WEIGHTED AVERAGE of open entries
(sum(lot_i*entry_i)/sum(lot_i)), applied to EVERY path that reads the
anchor - NOT TP alone. SCOPE FENCE: E1 changes ONLY the exit/protection
anchor. It does NOT touch Recovery - not level lot sizing (ComputeLevelLot
line 1755, sealed closed-form, untouched) and not level spacing (the
anchor + N*interval ladder does not read g_curAvgEntry). Recovery stays
byte-identical. TERMINOLOGY: this lot-weighted average is the same formula
E4 later calls "VWAP"; E1 uses the plainer name to keep the two features
distinct. E1 is a basis swap on three existing paths; E4 (Tier 1 basket
close) is a separate feature that happens to read the same lot-weighted
average of its own close-group. The anchor feeds three money paths,
confirmed by grep of g_curAvgEntry: (1) avg-TP computed = anchor +
InpAvgTPPts (line 1106, levelCount>1 branch only); (2) BE stop = anchor +
InpBEOffsetPts [+ CostCoverPoints] (BEStopPrice line 1183, trigger test
line 1208); (3) trail activation + trigger = anchor + InpBEOffsetPts +
InpTrailDistPts (TrailActivationPrice line 1191, trigger line 1253). All
three move to lot-weighted together.
  SCOPE CORRECTION 2026-07-23 (found reading code before the matrix):
  there is a FOURTH averaging site the "three paths" wording missed -
  ComputeProjection (line 1848) recomputes sumPrice/counted independently
  (line 1871) to drive the DASHBOARD "Proj at TP/SL" row (line 3338) and
  the displayed avg-entry. Also the TP site (1106) recomputes
  sumPrice/counted INLINE, not via g_curAvgEntry. So E1 must convert
  every place the average is COMPUTED - g_curAvgEntry (1091), the TP
  inline (1106), AND ComputeProjection (1871) - or the panel would
  project/display a simple-mean average while the engine runs
  lot-weighted: the exact display-vs-engine drift b26/S8-25 fixed and
  locked. Jeff confirmed 2026-07-23: align EVERYTHING anchored to the
  average, dashboard included. Does NOT reopen Option A (still
  lot-weighted, all exit/protection paths); it extends the fence to the
  projection/display site so display never drifts from engine. Not a new
  money path - a display-consistency requirement.
  RATIONALE: lot-weighted is the financially correct basket break-even;
  simple average only coincides when all lots are equal. One anchor, one
  basis, everywhere it is read = internally consistent AND consistent
  with E4, whose Tier 1 trigger already computes from the same lot-
  weighted average of its close-group (leaving the E1 anchor simple would
  put two averaging bases in one money
  path - the section-7 consistency break the E1 amendment exists to
  close). MONEY EFFECT ACCEPTED (Jeff, eyes open): when later/deeper lots
  are larger (normal martingale), lot-weighting pulls the anchor toward
  them (BUY: higher), pushing TP, BE, and trail activation all FURTHER
  away, so BE arms slightly later and TP is slightly harder to reach than
  today. Simple average currently errs early/profitable; lot-weighted
  trades that small early-exit bias for correctness. Worked example (live
  0.02/0.02/0.03 BUY, entries 4018.20/4018.30/4018.53): simple avg
  4018.3433 vs lot-weighted 281.28671/0.07 = 4018.3843, +4.1 pts; avg-TP(+300)
  4021.3433->4021.3843, BE stop(+30) 4018.6433->4018.6843, all shift the
  same +4.1 pts.
    Rejected B (lot-weighted TP ONLY, BE/trail stay simple): creates a
    NEW internal split - TP on a different basis than BE/trail - and is
    still mismatched with E4. A fresh inconsistency to buy a smaller diff.
    Rejected C (keep simple everywhere): E4 then forces two bases in one
    money path (the flagged break); rejects the 2026-07-23 E1 amendment.
  MATRIX REQUIREMENTS carried forward: (a) MUST include an UNEQUAL-LOT
  sequence - under the sealed closed-form stall (base 0.01/mult 1.5 ->
  L3-L6 all 0.02) simple and weighted coincide across a stalled band, so
  a stall-only row proves nothing. (b) must-NOT-fire rows proving the
  equal-lot case is bit-identical to today (lot-weighted == simple mean
  when all lots equal). (c) all three paths (TP, BE trigger/stop, trail
  activation/trigger) exercised, both BUY and SELL laps (anchor is
  direction-signed at the consumer sites). E4 remains blocked until E1
  lands (E4 MUST NOT land first).

2026-07-16 Deferred-TP RE-EXAMINED AND CLOSED, zero code delta:
Choice 1 (bank at market when computed TP already exceeded) STANDS.
b20 race gate made broker-held-TP riding technically trustworthy but
does not change give-back risk; "TP is a MINIMUM acceptable exit"
principle reaffirmed. Alternatives rejected: ride old broker TP
(unbounded give-back, the exact R8 pain), hybrid buffer (complexity
for a guessed input). Jeff confirmed.
2026-07-16 Stage 8 design session, all locked (see STAGE8_MATRIX.md):
no policy selector; removals always reverted; asymmetric manual
lifetime (TP releases on structural events, SL persists); conflict
adopts nothing; engines own once armed; adoption persisted w/ death-
window reconcile rules. Policy A retired with b24.
2026-07-21 Stage 10 observability batch (see STAGE10_MATRIX.md):
D1 Guard-blocked file log = WARN, not INFO. Rejected INFO: splits log
   from the amber dashboard row and understates an operational-
   availability event (EA silently won't enter); the "protective ->
   INFO" rule is about market-risk direction, a different axis. Keying:
   one-shot per reason, re-announce on reason switch, re-arm on clear.
D2 A2 = BOTH touches (init sibling WARN + flag-aware 10027). Rejected
   init-only. SUPERSEDED by D6 (see below) on live evidence.
D6 (2026-07-21, supersedes D2's init-sibling half): DROP the init
   sibling; MQL_TRADE_ALLOWED is proven unreliable at OnInit (true with
   the F7 box off) though correct at TRADE time. Move the cause hint to
   a shared helper called from BOTH send paths (E7 market + P6 pending).
   D2's flag-aware-10027 half stands and is proven (S10-15 PASS); only
   the init-detection premise was wrong.
D3 Cover Guards A/B/C, not A alone. Rejected A-only: B/C share the
   identical dashboard-only block; fixing one leaves a known-identical
   silent path.
D4 A6 (manual-SL-refused throttle) PARKED. Rejected inclusion: no
   observed log spam; a throttle for a theorized repeat violates
   terminal-is-truth. Re-opens only on real repeat evidence.
D5 A3/A4/A5 verified as ONE folded regression row (Jeff). Pure log
   text/emission, money-neutral.
2026-07-21 MARTINGALE COMPOUNDING BASIS - CLOSED, zero code delta.
Jeff's live-raised recursive request WITHDRAWN by Jeff after reviewing
the numeric tradeoff (GATE1_martingale_basis.md). CLOSED-FORM (current)
STANDS as the meaning of the multiplier: level = base * mult^tier,
normalized per level (ComputeLevelLot line 1752/1776; normalizer 1798
round-to-nearest). Confirmed behavior on base 0.01 / mult 1.5 / step 2:
L3-L6 hold at 0.02 (0.0225 rounds down - the "stall"), first step-up at
L7 (0.03375 -> 0.03), then L9 0.05, etc. Jeff verified and accepts the
stall as the honest geometric curve.
  Rejected R-a (deterministic recursive on last-normalized lot): gives
  the climbing 1,1,2,2,3,3 ramp AND stays stateless/restart-safe, but is
  RISK-INCREASING - drifts above mult^n and accelerates (~+33% margin by
  tier2, more at depth). Jeff declined the added risk for no offsetting
  gain; the stall is cosmetic-expectation only, not a math error.
  Rejected R-b (recursive seeded from executed lot): also risk-
  increasing AND breaks statelessness (needs realized last lot ->
  persisted field, uninit-field trap, self-test + backward-compat
  change). No mid-sequence input-adaptation requirement exists to
  justify it.
  Scope untouched by this decision: plain RM_MARTINGALE, RM_MANUAL,
  incremental / deferred-incremental all remain as-is. No matrix, no
  build - nothing was changed.
  RE-OPEN CONDITION: only if a live requirement for a per-tier climbing
  ramp appears; then R-a is the implementation to cost, as a fresh
  Gate 1 with its own matrix and explicit risk-drift acknowledgement.

2026-07-21 STAGE 9 STEP 2 - tester pending-line adjust = NUDGE (Gate 1
locked; matrix pending). Problem: visual tester creates the pending
placement line at ask/bid but chart drag is dead there, so the line
cannot leave the market band and CONFIRM (pollable) always hits the
stops-level refusal - the pending flow is reachable but unusable in
tester. Decision: add two TESTER-ONLY polled buttons (B_PUP/B_PDN) that
shift PLINE OBJPROP_PRICE by +/- InpTesterNudgePts per click; the SEALED
confirm path (ComputeEntryLot, Guard C pre-screen, EntrySLRealizable/
Guard B, stops-level band, place) is read+validated UNCHANGED.
  Rejected OFFSET (declarative input placing the line at ref+/-offset):
  non-interactive (edit input + re-run to change price) and a fixed
  per-run offset is really a Stage 9 Step 3 auto-entry seed - building it
  here duplicates Step 3 and gives no interactive-flow value. Offset held
  in reserve for Step 3.
  Sub-decisions carried into the matrix (seal or correct there):
   - Buttons created + polled in TESTER ONLY (MQL_TESTER-gated), so the
     LIVE panel stays byte-identical (live already has native drag).
   - Step = input InpTesterNudgePts, default 50, clamp >=1.
   - NO band clamp on movement (REVERSED from the Gate 1 brief's clamp
     rec): the line may legitimately sit either side of market (buy-limit
     below / buy-stop above; order type inferred at confirm). Clamping at
     the band would block legitimate cross-market placement. Movement is
     free; CONFIRM remains the sole authority and already refuses+keeps
     the line for re-nudge. Each nudge logs the new line price (INFO;
     placement price, not a live money change).
  NO code yet - matrix must seal first (STAGE9_STEP2_MATRIX.md).

2026-07-22 CLAUDE CODE TRANSITION - compile/deploy boundary (see
docs/CLAUDE_CODE_TRANSITION_v2.md). Decision: compile AND deploy stay
MANUAL and MT5-side, Jeff's responsibility; NO automated compile gate in
the repo. Git is the SOURCE OF TRUTH for TRTM.mq5 - on any repo-vs-MT5
mismatch, Git wins. Quick-verify which build is loaded: the TRTM_BUILD
tag is shown on the chart panel and the Experts-log init line; compare to
STATE.md build:. sha256_16 (resume protocol) is the byte-level backstop.
  Rejected automated gate zero (compile_gate.py, built + verified this
  session then dropped): it shelled MetaEditor64.exe from the repo, which
  re-couples Claude Code to the MT5 toolchain - the exact thing the repo
  separation exists to avoid. Verified once that the b33 repo copy
  compiles clean (0 errors / 0 warnings) before dropping it.
  Verified gotchas (for anyone who ever revisits CLI compile): MetaEditor
  /log is UTF-16, and its process EXIT CODE is not pass/fail (returned 1
  on a clean 0/0 build) - parse the "Result:" line, never $?.

2026-07-25 E6 T3-O0 ADOPT TIER 3 = YES, DEFAULT-OFF (Gate 1 LOCKED; matrix +
plan still required before any code). Tier 3 (Drawdown Reduction Tier 3 -
PARTIAL-lot close) is adopted as a DISTINCT third trigger alongside sealed
Tier 1 (points) and Tier 2 (percent-of-balance), behind a new default-off
input InpEnableTier3 (same opt-in pattern as InpEnableTier1/Tier2). E6 now
opens its remaining Gate 1 sub-decisions T3-O1..O9 one at a time.
  EVIDENCE (E7 R2, docs/ENHANCEMENT_INPUT_2026-07-25_tier3.md, two fires
  recomputed to the cent from docs/STM Drawdown Reduction Tier3 Logs.txt):
  Tier 3 SLICES the oldest anchor (closes ClosePercent of its lots, floored
  to lot step, anchor >= MinLots) and closes all profitables FULLY, then tests
  the CLOSING group's VWAP - {anchor SLICE being closed} + profitables, i.e.
  the anchor counted at its SLICE vol (the lots being closed), NOT its
  remainder - against MinProfitPoints (200). Structurally identical to Tier 1
  (which gates on {full anchor} + profitables); Tier 3 just substitutes the
  anchor's slice for its full volume, the remainder surviving untouched. This
  lets Tier 3 fire in the deep-drawdown regime
  Tier 1/Tier 2 are structurally locked out of: at FULL anchor both observed
  groups were at/below break-even (fire 1 06/25 +80.1 pts, ~+10 USD; fire 2
  07/02 -77.4 pts, a net LOSS), so T1 (needs 150) and T2 (needs ~+30 USD) both
  failed - only the sliced-anchor reframing cleared 200 (both fires ~+206 pts).
  So Tier 3 is a genuine, non-redundant deeper pressure valve, not a duplicate
  of T1/T2. It is POINTS-based like Tier 1, so it needs NO cross-currency FX
  path (unlike Tier 2's T2-O7).
  RATIONALE for adopt: the reference demonstrates a real capability gap the
  sealed tiers cannot cover (harvesting profit while a deep anchor loss keeps
  the full-basket gate underwater), and default-off keeps it strictly opt-in
  with zero behavior change to any existing chart until Jeff enables it.
  Rejected DECLINE/PARK: judged premature to forgo the capability given clean
  two-fire evidence; the cost (a new partial-lot primitive + a C3-ladder
  interaction) is real but is exactly what the remaining T3-O sub-decisions
  and the matrix exist to bound - not a reason to skip Gate 1.
  Rejected ADOPT-WITH-SCOPE-CAVEAT-FIRST: no scope constraint is foundational
  enough to precede the primitive (T3-O1) and gate (T3-O2) definitions; any
  such constraint (slice-only, drawdown-floor gating) is cleaner to lock as
  its own T3-O row once the mechanism is defined, not bolted onto O0.
  UNOBSERVED / carried into later T3-O rows (NOT decided here): the partial-
  close primitive itself (O1), MinLots eligibility + sub-MinLots anchor
  behavior (O3), slice rounding mode (O4 - floor observed, 0.015->0.01),
  sliced-anchor vs C3 preserved-index ladder (O5), 3-way T1/T2/T3 precedence
  (O6 - the tiers never competed in the run; T3 only fired when T1/T2 failed),
  close order + partial-fill on the slice leg (O7), BUY lap (O8 - all Shadow
  data SELL), post-fire TP + recovery refresh (O9). NO code, NO matrix yet.

2026-07-25 E6 T3-O2 FIRE CONDITION = FIXED-PERCENT SLICE + SLICED-ANCHOR VWAP
GATE (Gate 1 LOCKED; matrix + plan still required before any code). Tier 3's
trigger: (1) slice = ClosePercent of the OLDEST anchor's lots (anchor must be
>= MinLots to be eligible; rounding + minimum deferred to T3-O4); (2) form the
CLOSING group = {the anchor SLICE being closed, i.e. the anchor counted at its
slice vol NOT its remainder} + ALL currently-profitable positions; the
remaining anchor survives and is NOT in the gate group; (3) FIRE iff that
group's lot-weighted VWAP clears MinProfitPoints per lot in front of the
direction-derived far-side price (SELL->Ask, BUY->Bid). Structurally = Tier 1
(anchor slice substituted for full anchor); the gate is measured over the
ACTUALLY-CLOSED lots, same as Tier 1's group gate.
  ARITHMETIC PROOF the gate uses SLICE not remainder (fire 2, anchor #4 full
  0.03 / slice 0.01 / remaining 0.02, logged header VWAP 1.92888): slice 0.01
  -> (0.01*1.88917+0.13*1.93219+0.12*1.92861)/0.26 = 1.92888 MATCHES; remaining
  0.02 -> /0.27 = 1.92741 does NOT; full 0.03 -> /0.28 = 1.92605 does NOT. Fire
  1 (slice==remaining==0.01) cannot disambiguate; fire 2 forces slice.
MinProfitPoints is Tier 3's OWN threshold (Shadow ran 200; TRTM default set in
a later row). POINTS-based like Tier 1 => NO cross-currency valuation path
(Tier 2's T2-O7 does NOT recur).
  BASIS: recomputed exact on both Shadow fires (docs/ENHANCEMENT_INPUT_2026-
  07-25_tier3.md OBSERVED-1/6): sliced-anchor VWAP 1.90990 (fire 1) and 1.92888
  (fire 2), both ~+206 pts vs the 200 gate. The sliced framing is what lets
  Tier 3 fire where T1/T2 cannot (full-anchor +80.1 / -77.4 pts).
  Rejected THRESHOLD-SOLVED MINIMAL SLICE (close only the smallest slice that
  makes the group clear MinProfitPoints): more anchor-preserving in principle,
  but at TRTM's 0.01 lot step it COLLAPSES to the same 1-step slice (fire 2:
  max clearing slice <= 0.0104 -> 0.01, identical to fixed-percent-floored), so
  it buys nothing at TRTM's lot regime while adding non-reference math and extra
  matrix rows. Re-open only if TRTM ever trades large enough anchors that the
  two diverge materially.
  Rejected FULL-ANCHOR GATE + PARTIAL EXECUTION (gate like Tier 1 on the full
  anchor, execute a partial close): can NEVER fire when Tier 1 doesn't, so it
  forfeits the entire deep-drawdown capability that is Tier 3's whole reason to
  exist - both observed fires would not have fired. Recorded rejected.

2026-07-26 E6 T3-O3 MinLots = ANCHOR-ELIGIBILITY FLOOR; SUB-MinLots ANCHOR ->
TIER 3 STANDS DOWN (Gate 1 LOCKED; matrix + plan still required before any
code). The oldest anchor must have full volume >= MinLots (>= 2 lot steps) to
be Tier-3-eligible, so a >= 1-step slice always leaves >= 1 step alive (Tier 3
is a PARTIAL close by definition - it must never zero the anchor). When the
oldest anchor is BELOW MinLots (e.g. it is already at the 0.01 lot floor, or a
prior Tier 3 fire reduced it below MinLots), Tier 3 STANDS DOWN for that basket
- it does NOT slice, does NOT fall through to a full close - and the full-close
tiers (Tier 1 points / Tier 2 percent) cover that basket if THEY qualify.
  BASIS (Jeff 2026-07-26, and the reason all three tiers were enabled in the
  E7 R2 run): "Tier 3 could not fire if the anchor is already 0.01 - nothing to
  slice." A 0.01 anchor sliced by any amount is a FULL close, which is Tier 1's
  job, not Tier 3's. MinLots exists precisely to guarantee slice-ability with a
  surviving remainder. Shadow ran MinLots=0.02 (TRTM default set in a later
  row); at TRTM's 0.01 base lot MinLots=0.02 means "anchor must be at least the
  2nd rung's size", which the martingale ladder reaches quickly.
  EVIDENCE the stand-down is real, not theoretical: fire 1 left anchor #3 at
  0.01 (< MinLots 0.02); it was never sliced again - the next Tier 3 fire (fire
  2) sliced the NEW oldest eligible anchor #4 (0.03) after #3 had left the book.
  COUPLING to T3-O6 (precedence, still open): "stands down, Tier 1/2 cover it"
  presumes Tier 1/2 are ENABLED and may fire on the same basket - so the 3-way
  precedence/coexistence decision (O6) must state what happens to a
  sub-MinLots-anchor basket when Tier 1/2 are DISABLED (then no tier fires; the
  basket rides to its sequence TP - acceptable, but must be stated).
  Rejected SLICE-THEN-FULL-CLOSE FALLBACK (Tier 3 closes a sub-MinLots anchor
  FULLY itself): duplicates Tier 1's close mechanics inside Tier 3, blurs the
  tier boundary (Tier 3 = partial ONLY), and forces Tier 3 to own a full-anchor
  loss-realization path it was designed to avoid. If a full close of a tiny
  anchor is wanted, that is Tier 1's role - enable Tier 1. Re-open only if a
  Tier-3-standalone (Tier 1/2 off) config becomes a real requirement AND tiny
  anchors must still be harvested.

2026-07-26 E6 T3-O4 SLICE NORMALIZATION = FLOOR TO LOT STEP, CLAMPED PARTIAL
(Gate 1 LOCKED; matrix + plan still required before any code).
    slice = floor(anchorLot * ClosePercent / lotStep) * lotStep
    slice = max(1 lotStep, min(slice, anchorLot - 1 lotStep))
FLOOR (not round, not ceil); a lower clamp of 1 lot step so a small ClosePercent
still slices something; an upper clamp of anchorLot - 1 step so the slice is
ALWAYS partial (never zeroes the anchor - Tier 3 is partial by definition, a
full close is Tier 1's job). With T3-O3 (anchor >= MinLots >= 2 steps) the
clamps are always satisfiable.
  BASIS: matches Shadow exactly (fire 1: floor(0.02*0.5)=0.01; fire 2:
  floor(0.03*0.5=0.015)=0.01, NOT 0.02). Because the gate is measured over the
  CLOSED lots (T3-O2), a LARGER slice puts MORE anchor loss into the closing
  group and makes the gate HARDER: fire 2 under round-half-up (slice 0.02) gives
  group VWAP (0.02*1.88917+0.13*1.93219+0.12*1.92861)/0.27 = 1.92741, margin 59
  pts < 200 -> would NOT have fired. So FLOOR is simultaneously (a) the reference
  behavior, (b) the least loss realized per fire (gentler valve), and (c) the
  only rounding under which both observed fires actually clear the gate.
  NOTE the realized close fraction DIVERGES from nominal ClosePercent when floor
  bites (fire 2: 0.01/0.03 = 33%, not 50%); at TRTM's 0.01 base lot the floor
  makes the slice effectively 1 lot step for any anchor of 0.02-0.03, so
  ClosePercent only bites materially on larger anchors. Documented, not a defect.
  Rejected ROUND-HALF-UP and CEIL: realize more anchor loss per fire, diverge
  from Shadow, and (round-up) would have blocked a real observed fire.

2026-07-26 E6 T3-O5 SLICED ANCHOR = RESIDUAL SURVIVOR; C3 + E4 O1 INHERITED,
NOTHING STORED (Gate 1 LOCKED; matrix + plan still required before any code).
After a Tier 3 slice, the anchor remains a SINGLE open position at its
UNCHANGED entry price / ladder address, at reduced volume (full - slice). It is
treated as an ordinary smaller open position:
  - Rungs ABOVE the anchor keep their C3 preserved-index addresses (a rung is
    an ADDRESS with a DERIVED lot = ComputeLevelLot(N)); the profitables that
    Tier 3 closed re-arm by the sealed E4 O1 unrestricted-refill rule (recovery
    re-adds above the top survivor as price moves adverse). Tier 3 changes
    NOTHING about that path.
  - The anchor (the FAVOURABLE extreme) NEVER re-arms - inherit E4 O1's
    direction-reality: the ladder extends adverse-only, above the top survivor,
    never back down to the anchor. A sliced anchor therefore just stays smaller
    until basket TP / SL / a further slice (if still >= MinLots).
  - The residual volume is NOT a new persisted field. TRTM already LIVE-READS
    open position volumes on reconcile; the broker position's volume IS the
    state. C3's derived-only / nothing-stored invariant is preserved.
  - All money math reads the ACTUAL reduced volume: lot-weighted VWAP/TP (E1
    basis) correctly shifts when the anchor shrinks; the SL anchor price is the
    anchor's ENTRY, unchanged by slicing volume; ComputeLevelLot governs only
    the NEXT rung to ADD (by Level counter), never the anchor's current lot, so
    the SEALED martingale path is untouched.
  MATRIX REQUIREMENT: must-NOT-fire rows proving the sealed martingale / ladder
  / SL-anchor output is BIT-IDENTICAL to E5-b37 when Tier 3 is disabled or does
  not fire, plus a row proving a post-slice basket's VWAP/TP recompute reads the
  reduced anchor volume (fire 1 recompute: survivor VWAP 1.89921 over 0.34 with
  anchor at its remaining 0.01 - already confirmed in the E7 R2 input doc).
  Rejected RE-ARM ANCHOR TO FULL DERIVED LOT: contradicts sealed E4 O1 (anchor
  never re-arms; adverse-only extension). Rejected PERSIST RESIDUAL AS NEW STATE
  FIELD: breaks C3 derived-only, adds uninit-field / backward-compat / self-test
  burden, and is redundant because position volume is already live-read.

2026-07-26 E6 T3-O6 PRECEDENCE = T2 -> T1 -> T3, SINGLE-FIRE PER TICK (Gate 1
LOCKED; matrix + plan still required before any code). Extend E5's sealed
EvaluateBasketClose dispatcher (Tier 2 percent FIRST, then Tier 1 points) with
Tier 3 LAST: evaluate Tier 2, else Tier 1, else Tier 3; the FIRST tier that
qualifies fires and returns; NO other tier fires that tick (a later tick
re-evaluates the smaller basket). Tier 3 (partial) is the last-resort valve,
reached only when the FULL-close tiers do not qualify - the deep-drawdown case
it exists for.
  RATIONALE: T1/T2 are FULL closes (relieve the whole anchor + all profitables,
  banking profit on the entire group); T3 is PARTIAL (slices the anchor, leaves
  it alive). When both a full tier and T3 qualify on one tick, the full close
  relieves more exposure for the same guaranteed-positive harvest, so full is
  preferred - T3 last. Note T1 (150) and T3 (200) can each qualify independently
  (T3's slice-group margin > T1's full-group margin, but T3's threshold is
  higher), so both-qualify and only-one-qualify ticks all occur; last-place T3
  is correct in every case.
  UNOBSERVED: the tiers NEVER competed in the E7 R2 run (T3 fired only when
  T1/T2 failed at full anchor). MATRIX MUST carry a CONSTRUCTED tick where T1
  (full) AND T3 (slice) both qualify, proving the dispatcher fires T1 and skips
  T3; plus a T2+T3 both-qualify tick.
  Rejected T3-FIRST: a more-permissive partial pre-empts a qualifying full
  close, leaving more anchor exposure alive for less relief. Rejected MULTI-FIRE
  (>1 tier per tick): E5 is single-fire by design; overlapping groups on one
  tick risk double-acting on shared positions and break the per-fire tested
  arithmetic.
  SPUN OUT -> E8 (Jeff's idea 2026-07-26, ADOPTED as a separate item, NOT folded
  into E6): after a full T1/T2 close banks net +P, spend up to a fraction f of P
  to ALSO slice the NEW anchor (next-oldest, deepest remaining loser), combined
  tick staying net >= (1-f)*P >= 0. Distinct from the three self-funding tiers
  because it realizes a PURE loss on a loser funded by external harvest - a
  directional tail-risk lever that bets AGAINST the basket's own mean-reversion
  recovery thesis (nets neutral at the instant; buys reduced future tail
  variance + a VWAP nudge toward TP). Given the risk-changing character it gets
  its own Gate 1, not E6's reference-derived scope. See E8 backlog entry.

2026-07-26 E6 T3-O7 CLOSE ORDER = PROFITABLES-FIRST, ANCHOR-SLICE LAST (inherit
E4 O5) (Gate 1 LOCKED; matrix + plan still required before any code). The Tier 3
group closes in this order: (1) close every profitable member FULLY, descending
ticket; (2) slice the anchor LAST via the partial-close primitive. Failure rule:
if ANY profitable leg fails, ABORT the whole fire BEFORE the anchor is touched -
the loss leg never opens, so no half-closed group exists. If the anchor SLICE
itself fails or short-fills, the covering profit is ALREADY banked (net positive
secured), so accept + log, NO retry - the anchor simply stays at a larger volume,
which is safe (it is a survivor either way and re-qualifies on a later tick).
  BASIS: identical reasoning to sealed E4 O5 - realize the loss leg only after
  the covering profit is banked, so a mid-group failure can never leave the tick
  net-negative. Here the loss leg is a PARTIAL close, which only strengthens the
  case (the anchor remaining larger on a failed slice is harmless). DIVERGES
  from Shadow's OBSERVED anchor-slice-first order (E7 R2 OBSERVED-4), exactly as
  T1 diverged. Market-close slippage vs the gate-tick margin is accepted as in
  T1/T2.
  PRIMITIVE NOTE (feeds T3-O1): the anchor leg uses a PARTIAL close
  (CTrade::PositionClosePartial-class) of the slice volume; the profitables use
  the existing full-close path. Partial-close broker constraints (min partial
  lot, lot step) are an O1 detail; a broker rejection of the partial leg falls
  into the accept+log branch above.
  Rejected ANCHOR-SLICE-FIRST (Shadow): realizes the anchor loss before the
  cover is banked; a mid-group profitable failure leaves net-negative. Rejected
  SLICE-LAST-WITH-RETRY: adds retry logic T1 lacks for marginal benefit (a failed
  slice leaves a harmless larger survivor).

2026-07-26 E6 T3-O1 / T3-O8 / T3-O9 = INHERIT SEALED BEHAVIOR (Gate 1 LOCKED;
matrix + plan still required before any code). The three near-certain inherits,
confirmed by Jeff 2026-07-26. These COMPLETE E6 Gate 1 (T3-O0..O9 all locked).
  T3-O1 PARTIAL-CLOSE PRIMITIVE = native CTrade::PositionClosePartial(ticket,
  sliceVol) through the EXISTING sealed order-send wrapper + retcode handling.
  Slice volume already normalized by T3-O4. MT5 keeps the SAME ticket at reduced
  volume, so the anchor keeps its identity / ladder address (supports T3-O5
  live-read; no new persisted state). Broker min-partial-lot / lot-step rejection
  routes to T3-O7's accept+log branch. Rejected EMULATION (close full + re-open
  remainder): new ticket / new entry / lost identity (breaks T3-O5), double
  spread, worse re-entry price.
  T3-O8 FAR-SIDE = DIRECTION-DERIVED (inherit E4 O4): SELL closes at Ask
  (OBSERVED both fires: 1.90784, 1.92682), BUY at Bid (platform invariant). Matrix
  carries BOTH laps; the BUY lap is validated against the platform invariant +
  arithmetic (Tier 3 BUY fire is UNOBSERVED - all Shadow data SELL). Rejected
  SELL-ONLY: leaves the known direction-only defect class E4 O4 exists to prevent
  (a fixed Bid/Ask read passes SELL, breaks on the first live BUY basket).
  T3-O9 POST-FIRE = E1 LOT-WEIGHTED TP + C3 PRESERVED-INDEX (inherit): recompute
  sequence TP as the lot-weighted VWAP over survivors INCLUDING the reduced
  anchor at its remaining volume (OBSERVED exact, fire 1: avg 1.89921 / vol 0.34 /
  count 7, TP = VWAP - offset); REJECT Shadow's count-based re-index in favour of
  C3 preserved-index (Level from the highest surviving rung's address);
  RefreshRecoveryState ATOMIC with fire completion (E4 O3). Rejected SHADOW
  COUNT RE-INDEX: leaves the basket permanently lighter at the top, degrading TP
  (already rejected for T1/T2).

2026-07-26 E6 T3-GATE A = OWN INPUT InpTier3MinTrades, DEFAULT 4 (Gate 1 LOCKED;
matrix + plan already carry it). Flagged by Jeff 2026-07-26: Tier 3 must have its
own "Min Trades to Activate" input, SIMILAR TO Tier 1 (InpTier1MinTrades) and
Tier 2 (InpTier2MinTrades) - it had been carried in the input surface but never
locked as its own decision (the E5 log has an explicit "GateA" entry; E6's did
not). DECISION: Tier 3 has its OWN count-based Gate A input InpTier3MinTrades
(default 4, matching Shadow InpPC3_MinTrades and both other tiers); Tier 3 is
eligible only when openCount >= InpTier3MinTrades, independent of Tier 1/Tier 2's
own MinTrades. TIER-3 NUANCE (documented, not a divergence): a Tier 3 fire
reduces the open count only by the PROFITABLES closed - the anchor SURVIVES the
slice and stays counted - so the count falls more slowly per fire than a full-
close tier. Dormancy/re-activation rows G-D3 (T3-D1/D2) already reflect this.
  Rejected SHARE a single MinTrades across all three tiers: each tier is an
  independent valve with its own thresholds (Shadow ships PC1/PC2/PC3 MinTrades
  separately); a shared gate would couple their activation. Rejected NO Gate A
  (fire at any depth): loses the shallow-basket dormancy guard T1/T2 have.
  NO code/matrix change - InpTier3MinTrades (default 4) is already in
  docs/E6_MATRIX.md (input surface + G-T3/G-D3) and the Gate 3 plan (TP-1/TP-5a);
  this entry records the previously-implicit decision.

## E6 (Tier 3) GATE 1 COMPLETE - 2026-07-26
All ten sub-decisions + Gate A locked (T3-O0 adopt/default-off; O1 native
partial-close primitive; O2 fire condition = fixed-percent slice + SLICED-anchor-
VWAP gate; O3 MinLots eligibility + sub-MinLots stand-down; O4 slice = floor,
clamped partial; O5 sliced anchor = residual survivor, C3 + E4 O1 inherited,
nothing stored; O6 precedence T2->T1->T3 single-fire; O7 profitables-first /
slice-last / abort-before-slice; O8 direction-derived far side, both laps; O9 E1
VWAP TP + C3 index; GATE A = own InpTier3MinTrades default 4, mirroring T1/T2).
Jeff's profit-funded follow-on slice SPUN OUT to E8 (own Gate 1).
GATE 2: docs/E6_MATRIX.md SEALED rev 1 by Jeff 2026-07-26 (13 row-groups, 36
rows; both reference fires recomputed to the cent; slice-vs-remainder
disambiguated by FIRE 2; floor requirement proven; T2->T1->T3 precedence rows
UNOBSERVED -> verify LIVE; must-NOT-fire byte-identity + SL-not-re-anchored
rows). GATE 3: docs/E6_PLAN_2026-07-26_gate3.md DRAFTED 2026-07-26 (8 touch
points, all in src/TRTM.mq5; +70/95 lines est.). EXTENDS E5-b37's shared
dispatcher / FormBasketGroup / FireGroupClose - adds SliceLegAtMarket
(PositionClosePartial sibling, NO MarkEAClosed since the anchor survives),
ComputeSlicedAnchorVWAP (gate on the SLICE vol), an anchorSliceVol param on
FireGroupClose (default 0 => T1/T2 byte-identical), a 3rd dispatcher branch
(T2->T1->T3), 5 inputs, the DD-Reduce dashboard extension. THREE findings REMOVE
code: F-a SL-not-re-anchored is FREE (re-anchor keyed on anchor LEVEL, unchanged
by a slice); F-b survivor TP self-corrects (ComputeTargets reads live volume);
F-c F3 impossible (OnTradeTransaction is EMPTY - attribution poll-based). NO new
persisted field. PLAN CONFIRMED by Jeff 2026-07-26.
BUILD: E6-b38 IMPLEMENTED 2026-07-26 (repo src src/TRTM.mq5, f7766c859e4d3c7a /
4674, +106 lines). All 8 touch points done: TRTM_BUILD E6-b38; 5 Tier 3 inputs
(InpEnableTier3 default off, MinTrades 4, MinProfitPts 200, MinLots 0.02,
ClosePercent 50); ComputeSlicedAnchorVWAP (gate on slice vol); SliceLegAtMarket
(PositionClosePartial, NO MarkEAClosed); FireGroupClose +anchorSliceVol=0.0
(T1/T2 unchanged); Tier 3 dispatcher branch (T2->T1->T3); DD-Reduce dashboard
+T3; call-site + tag. Hygiene clean (0 bare LF, ASCII, brace -1 baseline, no new
global/persisted field).

GATE ZERO PASSED - 2026-07-26. Compiled in Jeff's terminal 12:34:12, **0 errors,
0 warnings** (metaeditor.log), on a source byte-identical to the repo manifest
(f7766c859e4d3c7a / 4674). TRTM.ex5 rebuilt 12:35:02; EA re-initialized as E6-b38
on XAUUSD.s + BTCUST with self-test PASS + Reconcile FLAT. An earlier compile of
the same source at 01:48:22 was also 0/0; Jeff's call was to re-witness gate zero
inside the session rather than accept the reconstructed log line, so the 12:34
compile is the one of record. DEPLOYED: runtime copy == repo, no deploy drift.

STATE CORRECTION - 2026-07-26 (bookkeeping, not a seal). This manifest previously
asserted E6-b38 was NOT compiled, NOT deployed, and UNCOMMITTED. All three were
false against disk + git at resume: the build had already been compiled (01:48:22),
deployed (runtime hash == repo), committed (8722fcc) and PUSHED (origin/main =
8722fcc, carrying E4-b36 and E5-b37 up with it) out-of-band between sessions. The
resume protocol did NOT trip a STOP, because the only STOP condition - repo src !=
f7766c859e4d3c7a / 4674 - held true throughout. Corrected here so "disk + git are
truth" is not contradicted by its own record. E6 remains UNSEALED at Gate 4.

BUILD-vs-PLAN DIVERGENCES (recorded, neither a money-path defect):
 (a) The build uses NormalizeDouble(sliceVol, 8) (TRTM.mq5:2415); the plan wrote
     NormalizeDouble(sliceVol, 2). The build is SAFER - 2 decimals would corrupt
     the slice on any symbol with a 0.001 lot step (0.005 -> 0.01). Identical on
     XAUUSD.s / GBPAUD.s (step 0.01), so money-neutral here and strictly better
     elsewhere. ACCEPTED as-is.
 (b) TP-6 dashboard built with direct string concatenation rather than the plan's
     parts[] array sketch. Functionally identical output. Cosmetic.
 (c) NIT, not yet fixed: the EvaluateBasketClose header comment (TRTM.mq5:2300-2308)
     still reads "Tier 2 FIRST, then Tier 1" / "Both share ONE group" - stale at
     three tiers. TP-7's call-site comment (4633) WAS updated. A comment-only edit
     re-bumps the manifest sha, so bundle it with the seal commit rather than
     dirtying a verified build.

## E6 (Tier 3) SEALED - 2026-07-26. GATE 4 CLOSED.
Jeff's explicit word, 2026-07-26. E6-b38 (f7766c859e4d3c7a / 4674) is the CURRENT
SEALED BUILD. Ten XAUUSD.s tester runs, nineteen Tier 3 fires, every money number
recomputed to the cent on two independent derivations.
KEY ROWS, all closed on LIVE evidence:
 - T3-6 gate-on-SLICE (the crux): Run C three-way at Ask 4202.38 - slice 0.01 ->
   4205.1978 (+281.8, FIRES); remainder 0.02 -> 4200.0360 (-234.4); full 0.03 ->
   4195.8127 (-656.7). Only the slice reproduces the logged VWAP, and BOTH alternatives
   are negative - a stronger demonstration than the Shadow reference gave.
 - T3-H3 SL byte-identical (the key divergence from T1/T2): Run E both laps, SELL
   4243.58 / BUY 4108.79 unchanged across every slice, ZERO "SL re-anchored" lines
   (E5's Tier 2 logged one per fire). The BUY stop was then HIT at 4108.77 - all eight
   legs including the twice-sliced anchor. A genuine broker-held stop fired.
 - T3-4 Gate B: blocked band RECOMPUTED from the entries (209.5 / 300.0 / 359.0 pts
   traversed with no fire) and the threshold predicts both fire prices to within one
   tick (4180.495 vs 4180.62; 4129.943 vs 4129.98).
 - T3-SL4 stand-down: absence across an 8-level (Run C) and 15-level (Run D1') rebuild.
 - T3-G2 invariant: held on all 19 fires, and INDEPENDENTLY confirmed against the
   ACCOUNT BALANCE in Run G (+56.84 realized -> balance 10056.84 -> Tier 2's bar 18.10).
   PositionClosePartial banks exactly what the sliced-VWAP math predicts.
DISPOSITIONS (not live evidence - recorded honestly):
 - T3-PR2 / T3-PR3 CODE-GUARANTEED. Both-qualify is JUMP-ONLY. Demonstrated across
   three constructions (F1 equal bars, F2 D2-derived, G1 T2-paired) with every
   counterfactual margin recomputed: the gap (sliced - full) moves with anchor volume
   and depth (134.2 / 289.4 / 915.8 observed), so the qualifying threshold pair differs
   at every candidate tick and each change rewrites the path it is trying to hit.
   Nearest approach: Run G 19:35:08, Tier 3 ELIGIBLE and 99.4 pts short while Tier 2
   fired. Same basis E5 used to seal T2-PR1, with better evidence.
 - T3-K1 / T3-K2 INHERITED, Run H NOT run (Jeff's call). Reconcile carries no Tier 3
   code, the "_lN_" level survives a partial close, nothing is persisted. RESIDUAL:
   never exercised against an actual sliced anchor across a restart - accepted; run
   opportunistically before live deployment.
 - T3-3 dose-response only (MinTrades 4/6/8 -> first fire at count 4/6/14, never below).
   A blocked-qualifying-tick recompute is structurally unobtainable: Tier 3 is last so a
   blocked tick logs nothing, and Tier 1 cannot witness it (locked out in Tier 3's regime
   by construction).
 - T3-DS1 display-only, code-verified, NOT visually confirmed. Non-blocking.

## LIVE INCIDENT 2026-07-27 - UNMANAGED RECOVERY POSITION ON VANTAGE (XAUUSD.sc)
NOT an E6 defect. The affected code (RegisterNewRecovery, RegisterButtonL1,
CancelOwnPendingOrders) is Stage 4/5 CORE, sealed long before E6; E6 touched none of it.
It is a latent assumption that has been present since Stage 4 and only surfaces on a
broker whose fills are ASYNCHRONOUS.
SYMPTOM (Jeff's live log, XAUUSD.sc, magic 725639, stops 20 / freeze 10):
  "L1 SELL OPENED via button: 0.01 lots @ 0.00 (deal 0)"
  "Recovery L2 OPENED: 0.02 lots SELL @ 0.00 (deal 0)"
  "RegisterNewRecovery: L2 order reported filled but position not found"
  "CTrade::OrderSend: cancel #459172826 [invalid request]" (10013)
DIAGNOSIS: price 0.00 + deal 0 => the server returned TRADE_RETCODE_PLACED - order
accepted, NOT yet executed, so no deal and no POSITION exist at that instant. Both send
sites (2170 recovery / 3274 button) accept PLACED as success and then IMMEDIATELY require
a position: RegisterNewRecovery scans PositionsTotal() for magic + "_lN_" and finds
nothing. The 10013 is the same race - CancelOwnPendingOrders walked OrdersTotal() and hit
the still-in-flight MARKET order, mistaking it for a pending.
WHY IT BECAME EXPOSURE, not just a noisy log: there is NO self-heal while a sequence is
live. CheckOwnPendingFillWhenFlat() is gated on levelCount == 0, and FindUntrackedOurL1()
skips lvl > 1 entirely. So an unregistered recovery level stays ORPHANED - no TP/SL, not
counted, invisible to liveness and to the basket-close tiers - until the sequence goes
flat or the EA restarts (RebuildLiveMap does pick it up by magic + comment).
COMPOUNDING RISK: g_state still held only L1, so ComputeRecoveryTrigger kept computing
from L1's entry and the trigger stayed satisfied - the EA would open ANOTHER 0.02 "L2" on
every subsequent M5 bar close. Duplicate stacking.
MITIGATION GIVEN: AutoTrading OFF to stop further opens, then re-attach the EA so
Reconcile/RebuildLiveMap rebuilds the sequence from live positions ("broker wins"), close
any duplicate _l2_ positions manually first.

## BROKER-COMPATIBILITY AUDIT 2026-07-27 (source grep, zero hits on all three)
  SetTypeFilling / ORDER_FILLING / SYMBOL_FILLING  -> 0 hits
  ACCOUNT_MARGIN_MODE / MARGIN_MODE_               -> 0 hits
  SYMBOL_TRADE_EXEMODE                             -> 0 hits
 ACTIVE  async fill (above).
 LATENT  NETTING ACCOUNTS. TRTM is structurally HEDGING-ONLY - the grid/martingale model
         needs multiple same-symbol same-direction positions. On a netting account L2
         MERGES into L1, PositionsTotal() shows one averaged position and the ladder /
         anchor model collapses SILENTLY. No guard exists. Vantage gave a hedging account
         so this is not biting now.
 LATENT  FILLING MODE. CTrade defaults to ORDER_FILLING_FOK and the EA never negotiates.
         Vantage accepted FOK on XAUUSD.sc (orders did fill), so not currently a problem;
         on an IOC/RETURN-only symbol it would be 10030 with no diagnostic.
 LATENT  COMMENT INTEGRITY - and this one intersects E6. Level tracking depends ENTIRELY
         on parsing "_lN_" from POSITION_COMMENT (10 call sites). Some brokers/bridges
         rewrite comments, notably ON PARTIAL CLOSES. If Vantage rewrites a SLICED
         anchor's comment then after a restart RebuildLiveMap logs "unparseable level
         comment - counted, level unknown" and assigns lvl = 0, which makes that position
         the ANCHOR under the lowest-level rule. That is exactly the T3-K1 scenario closed
         by INHERITANCE at the E6 seal. => RUN H IS NOW OVERDUE, and must be run on
         Vantage, not only on the Doo demo.

## b39 GATE 3 - DECISIONS TAKEN AT PLAN TIME (2026-07-29)
LOCKED DECISION E9-P1 (admission filter shape): ONE SHARED HELPER. Extract a single
  IsAdoptableOurPosition(ticket, &lvl) carrying RebuildLiveMap's exact admission filter,
  and route the watcher, RegisterNewRecovery's fast path and FindUntrackedOurL1 through
  it. WHY: W-1 says "identical filter to RebuildLiveMap (2471) - reuse, do not reinvent",
  and the three filters are NOT in fact identical today (see E9-P2). One admission truth.
  ACCEPTED COST: touches FindUntrackedOurL1 (Stage 5) and RegisterNewRecovery (Stage 4),
  both sealed - so R-1 must show the Doo Run A/C diffs are empty.
  REJECTED: standalone watcher filter leaving 1913/3141 untouched - smallest blast radius
  on sealed code, but keeps three copies of the filter and leaves the E9-P2 divergence
  live. Jeff's call 2026-07-29.

LOCKED DECISION E9-P2 (symbol comparator): NORMALIZED, matching RebuildLiveMap
  (NormalizeSymbol(POSITION_SYMBOL) == g_symbolNorm), NOT the raw != _Symbol used at 1919
  and 3146. FINDING BEHIND IT: NormalizeSymbol (354) strips separators and uppercases, so
  XAUUSD.sc / XAUUSD.s / XAUUSD all collapse to XAUUSD. The sealed startup path
  (RebuildLiveMap 2485) has therefore always been LOOSER than the two registration paths.
  Adopting the normalized comparator makes the watcher agree with Reconcile BY
  CONSTRUCTION. Divergence is nil on both evidence brokers - one gold chart per account,
  so normalized and raw select the same single position set, and Run A/C should diff empty.
  REJECTED: raw == _Symbol - trivially safe for R-1 and strictly narrower, but contradicts
  W-1's stated reuse target and would make startup and steady-state disagree PERMANENTLY
  about which positions are ours. Jeff's call 2026-07-29.

LOCKED DECISION E9-P3 (account switch): NO CODE IN b39; deferred to E9 with O3-O6.
  Jeff's question 2026-07-29 - what happens if the user switches MT5 account (Doo <->
  Vantage) rather than running both at once. ANSWER FROM CODE: DeriveMagic (375-384) hashes
  the NORMALIZED symbol ONLY - no account login, no server - and the state filename (4482)
  is state_<symbolNorm>_<magic>.json, so XAUUSD.s and XAUUSD.sc derive the SAME magic AND
  the SAME state file. On an account switch the new account re-inits onto the previous
  account's state file. It SELF-HEALS: Reconcile (2686) rebuilds the live map first and
  live-map-wins, PositionSelectByTicket fails on every foreign ticket, the live map comes
  back empty, the stale file is discarded at 2724-2736 and the EA lands FLAT.
  This is TRUE IN SEALED b38 TODAY - neither b39 nor E9-P2 creates it, and E9-P2 is
  PROTECTIVE here (the flat watcher then scans with the same comparator Reconcile just
  used, so a real our-magic tagged position on the new account is adopted rather than
  orphaned). Cross-broker position MIXING is impossible: one terminal shows one account.
  RESIDUAL, recorded as W-7: the stale-file inheritance is untested against a POPULATED
  file from a foreign account. Account-scoped identity (login/server in magic + filename)
  -> E9. Jeff's call 2026-07-29.

MATRIX AMENDMENT (Jeff's word 2026-07-29, Gate 2 was sealed - same status as the K-4
  addition): W-7 added to docs/B39_MATRIX.md as RECORD ONLY, group G-W. No code scope
  change. Verified opportunistically during Run H, which crosses the Doo -> Vantage
  account boundary anyway, so it costs no extra run.

LOCKED DECISION E9-P4 (Q-1, level 0 at STARTUP): OPTION (a) - RebuildLiveMap 2488-2494's
  lvl = 0 assignment is replaced by the same maxLvl+1 rule the adoption path uses, WARN
  kept. WHY: TP-2 alone would abolish level 0 on the ADOPTION paths only, leaving a restart
  into a comment-rewritten position still able to produce a level-0 anchor - L-3's exact
  hazard, on precisely the path Run H exercises (K-1 sliced anchor + K-4 partial-close
  comment integrity). The matrix calls L-3 "arguably the most valuable line in b39"; half-
  closing it was not worth the saving. ACCEPTED COST: touches the sealed Stage 1 rebuild
  that every init runs, so R-1's Doo regression must now include a RESTART. Risk low - the
  branch is unreachable unless a comment is genuinely unparseable, which neither evidence
  broker does today. NOTE: the map is built in ONE pass, so runningMax is the max over
  positions admitted SO FAR; an unparseable position can still land below a later-scanned
  higher level. Accepted - it can never be 0, so it can never seize the anchor from a real
  L1. REJECTED: (b) leave 2493 as-is - L-3 then only partially closed and unmarkable as
  PASS on the restart path. Jeff's call 2026-07-29.

LOCKED DECISION E9-P5 (counter-direction position under our magic): the watcher REFUSES it
  - LOG_ERROR, no adoption. Not contemplated by the sealed matrix; raised at plan time.
  WHY: RebuildLiveMap already treats mixed directions as an error (2509), and grafting a
  counter-direction leg would corrupt the VWAP anchor - the opposite of what b39 exists to
  do. A wrong-direction position is not a level of this sequence. REJECTED: adopt-and-warn
  (gives it exits, but at the cost of the anchor basis every sealed tier sits on).
  Jeff's call 2026-07-29.

## b39 GATE 3 CONFIRMED - 2026-07-29
docs/B39_PLAN_2026-07-29_gate3.md CONFIRMED by Jeff 2026-07-29. TEN touch points:
TP-1 IsAdoptableOurPosition (the one admission filter; magic gate lives here, W-3/N1);
TP-2 AdoptUntrackedLevel (the one entry into live g_state; no level 0, duplicates adopted
with WARN, counter-direction refused); TP-3 RegisterNewRecovery demoted to fast path
(ERROR 1939 -> INFO); TP-4 WatchUntrackedLevels (per-tick, live state); TP-5 flat rebuild
(orphan ERROR 3150 deleted - that branch IS the F-2 hole); TP-6 RegisterButtonL1 seedLvl
default arg; TP-7 order-book ORDER_TYPE split; TP-8 OnTick wiring before EnforceExits;
TP-9 stale EvaluateBasketClose comment 2300-2308; TP-10 RebuildLiveMap maxLvl+1 (Q-1=a).
NO NEW CODE NEEDED for A-4 (retcode gates 2170/3274 already reject non-DONE/PARTIAL/PLACED
before registration), A-5 (ComputeRecoveryTrigger derives nextLvl AND worst from g_state
alone, so adoption alone stops the M5 duplicate stacking) or R-4 (watcher silent when
everything is tracked). Verification must PROVE these, not assume them.
## b39 BUILT + GATE ZERO PASSED - 2026-07-29
b39 = 493302eccd8d3e0d / 4885 lines (+211 from b38's 4674). Compile 0 errors, 0 warnings.
All TEN touch points landed. Implementation notes worth keeping:
- TP-1 IsAdoptableOurPosition (2485) is the single admission truth; the MAGIC test lives
  there and nowhere else, so no b39 caller can reach a magic-0 position (W-3/N1 enforced
  structurally, not by convention). The three magic-0 ADOPTION scans (725, 784, 922) were
  audited and correctly left on the raw _Symbol comparator - they are the mirror-image
  path and are out of b39's scope.
- TP-2 AdoptUntrackedLevel (2504) is the single entry into a live g_state.
- TP-3 RegisterNewRecovery carries a sawLevel flag so "position not there yet" (async,
  INFO) is distinguished from "there and already tracked" (silent). Without it the fast
  path would emit a false "fill pending" line whenever it re-ran over a tracked ticket.
- TP-5 also fixed the BUTTON path's twin of the same defect at ExecuteMarketEntry (3477):
  it still logged ERROR on an async L1. That is matrix A-2, and it was missed on the first
  build pass - caught on the diff review, not by the compiler.
- FindUntrackedOurSeed originally ranked an unparseable tag with a TRTM_MAX_LEVELS+1
  sentinel. REJECTED AND REWRITTEN before compiling: ParseLevelFromComment returns
  whatever the comment holds, so a rewritten '_l99_' would have exceeded the sentinel and
  been silently reseeded to L1 - a level-identity bug. Now ranked on an explicit
  bestParsed flag; a parsed level is never compared against a sentinel.
- TP-10's runningMax is the max over positions admitted SO FAR (one-pass map), so an
  unparseable position can still land below a later-scanned higher level. Accepted and
  documented in-code: what matters is that it is never 0.
## b39 POST-BUILD AUDIT - REGRESSION FOUND AND FIXED (2026-07-29)
Jeff asked for confirmation that the functions were aligned and the bugs handled. The
audit that question forced found a REAL b39 REGRESSION against matrix F-3, which the
compiler could never have caught. Recorded in full because it is the second time the
first build pass was incomplete (the A-2 button path was the first).

DEFECT: the new flat-state L2+ seed branch STOLE THE ANCHOR FROM AN ADOPTABLE L1.
  CheckOwnPendingFillWhenFlat runs BEFORE TryAdopt in OnTick (4828-4831), and OnTick
  only calls TryAdopt while levelCount == 0. The b39 seed branch sets levelCount = 1,
  so on any flat tick where an adoptable magic-0 L1 AND an our-magic L2+ were both
  open, b39 seeded from L2 and TryAdopt never ran. Consequences: the magic-0 L1 sat
  UNMANAGED (the exact failure mode b39 exists to remove), the sequence anchored on L2,
  and baseLot was derived from a LADDER lot instead of the base lot. Reachable on a
  restart into a mixed mobile-L1 + EA-L2/L3 sequence with no state file - the very
  shape E9-N1 blesses. NOT reachable in b38: without the L2 branch the function fell
  through to TryAdopt and the L1 was adopted correctly.

LOCKED DECISION E9-P6 (fix, Jeff's call 2026-07-29): THE SEED YIELDS TO ADOPTION.
  New side-effect-free predicate AdoptionCandidateExists() mirrors BOTH TryAdopt
  branches (tagged magic-0 L1; MMT untagged fallback) with the same gates in the same
  order. When it returns true the seed branch stands down for the tick with a one-shot
  INFO: TryAdopt anchors on L1, and WatchUntrackedLevels adopts L2+ into that sequence
  on the SAME tick. The seed branch now fires only on a genuinely L1-less tick, which
  is the case F-2 is actually about.
  ACCEPTED COST: CheckOwnPendingFillWhenFlat now READS magic-0 positions (it still
  never adopts/closes/modifies one). Its header comment was corrected accordingly -
  the old text claimed our-magic-only and would have been a false statement on disk.
  MAINTENANCE HAZARD TO CARRY: AdoptionCandidateExists duplicates TryAdopt's admission
  logic and MUST be kept in step with it. Deliberately not refactored into one shared
  predicate in b39 - that would re-open TryAdopt, a sealed Stage 2 function with
  one-shot logging side effects, inside a hotfix. -> candidate for E9.
  REJECTED: (b) seed wins, L1 adopted later or never - simpler and needs no cross-magic
  read, but anchors on a ladder lot and the stale-tag gate would permanently lock out a
  legitimately adoptable L1 once the seeded sequence closed.

TP-11 (E9-P6): AdoptionCandidateExists() added above TryAdopt; the seed branch in
CheckOwnPendingFillWhenFlat gated on it; that function's header comment corrected.

## b39 GATE 4 - EVIDENCE LOG (opened 2026-07-29)
DEPLOYED 2026-07-29: MT5 runtime = repo = 12c69766c709bd0d / 4939, verified byte-identical.
EA re-initialized "=== TRTM b39 init ===" on XAUUSD.s (magic 715358), self-test PASS,
Reconcile FLAT.

RUN 1 - R-1/R-2 SYNC REGRESSION: **PASS**. tests/2026.07.29 123116.503.txt, Doo
XAUUSD.s M15 real ticks, deposit 3000 @ 1:500, all three tiers OFF - Run A's input set
exactly (tests/2026.07.26 125653.086.txt is the baseline). SELL ladder L1-L5.
  Compared line by line against Run A:
   - ladder depth L1-L5 .................... IDENTICAL
   - level lots 0.01/0.02/0.03/0.04/0.05 ... IDENTICAL
   - spacing 500 pts off the worst entry ... IDENTICAL
   - cumulative lots 0.03/0.06/0.10/0.15 ... IDENTICAL
   - projected at TP +75.00/+149.97/+250.01/+375.01 vs Run A's
     +75.01/+149.98/+250.02/+375.07 - agree to the cent given the different entry
   - AvgTP recomputed on every level add, propagated to every ticket ... IDENTICAL
   - exit: all five TP hit on one tick, sequence closed, flat marker ... IDENTICAL
  Entry time/price differ (07:45 @ 4176.77 vs 02:18 @ 4156.07) because the button click
  is manual - NOT a code difference; every derived number tracks the entry correctly.
  THE ONLY BEHAVIOURAL DELTA IS THE REGISTRATION LINE, which is TP-3 working:
     b38: "Recovery L2 registered: ticket 3"
     b39: "Recovery fast path: L2 REGISTERED ticket 3 0.02 lots @ 4181.78"
  Same tick, same ticket, same level; the new text adds volume + price (W-5).
  ZERO "Watcher:", ZERO "fill pending", ZERO "DUPLICATE", ZERO "unparseable" lines.
ROWS CLOSED BY RUN 1: R-1 (no regression on a sync broker), R-2 (money paths untouched -
no tier fired, ladder + AvgTP + projections all byte-consistent), R-3 (RunStateSelfTest
PASS), R-4 (watcher inert, no log noise on a healthy run), A-3 (sync fast path registers
immediately, exactly as b38).
NOTE - Run 1 did NOT exercise TP-10: Reconcile ran FLAT at init, so RebuildLiveMap's loop
body never executed. R-1 is NOT complete until a restart with live positions is run.

RUN 2 - R-1/R-2 TIER 3 VARIANT: **PASS**. tests/2026.07.29 124117.612.txt, same tester
setup as Run 1, Run C's three input deltas exactly (InpEntryLotSize=0.03,
InpAvgTPPts=5000, InpEnableTier3=true; baseline tests/2026.07.26 130728.662.txt).
SELL ladder L1-L6, TWO Tier 3 fires, anchor survived both.
  Ladder: lots 0.03/0.04/0.05/0.06/0.07/0.08 = baseLot 0.03 + 0.01x(N-1), incremental
  rule intact. Spacing 500 pts off the worst entry throughout.
  BOTH FIRES RECOMPUTED ON TWO INDEPENDENT DERIVATIONS (leg-by-leg AND the identity
  group P/L = marginPts x SUM(group lots); gold 1 pt on 1.00 lot = $1.00):
    FIRE 1 04:45 - anchor L1 4145.62 slice 0.01 of 0.03 + L6 4211.65 0.08, far 4201.01
      sliced VWAP  4204.31333 (logged 4204.31)   margin 330.3 pts (logged 330.3)
      identity +29.73  |  leg-by-leg +29.73 (anchor -55.39 + L6 +85.12)   AGREE
    FIRE 2 05:00 - anchor L1 now 0.02, slice 0.01 + L5 4200.82 0.07, far 4191.08
      sliced VWAP  4193.92000 (logged 4193.92)   margin 284.0 pts (logged 284.0)
      identity +22.72  |  leg-by-leg +22.72 (anchor -45.46 + L5 +68.18)   AGREE
  Both fires net POSITIVE while the anchor leg is a LOSS - the Tier 3 premise, working.
  Slice sizing correct: 0.03 x 50% = 0.015 floored to the 0.01 unit = 0.01 (remaining
  0.02); second fire slices the 0.02 anchor by 0.01 again (remaining 0.01).
  Anchor SURVIVED both fires; liveness pruned only the closed profitable leg; recovery
  then reopened L5/L6 at the same lots - level numbers reused after the prune, as sealed.
  ZERO Watcher / fill-pending / DUPLICATE / unparseable lines. ZERO WARN. ZERO ERROR in
  the whole run.
ROWS CLOSED/EXTENDED BY RUN 2: R-2 FULLY (E6 money path untouched -
ComputeSlicedAnchorVWAP, FormBasketGroup, FireGroupClose and the slice sizing all
reproduce the sealed E6 arithmetic exactly), R-1 extended (ladder/lots/AvgTP consistent
under a Tier-3-firing config), A-3 again, R-4 again.

RUN 3 - TP-10 RESTART WITH LIVE POSITIONS: **PASS**. tests/2026.07.29 145131.777.txt,
LIVE Doo XAUUSD.s demo chart (not the tester - tester inputs lock once a run starts and
a tester restart replays from the beginning, so it CANNOT produce a reconcile against
open positions; the live chart is the only route). BUY ladder L1-L3, EA removed and
re-attached with positions open.
  BEFORE restart: "Structure: 3 level(s), 0.06 lots | projected at TP +150.03"
  AFTER  restart: "Structure: 3 level(s), 0.06 lots | projected at TP +150.03"
                  "Reconcile complete: dir=BUY levels=3"
                  "Reconcile: flags restored (trailOverride=F beOverride=F
                   trailingActive=F beApplied=F)"
  The projection matching TO THE CENT is the decisive signal: it is derived from all
  three entries and volumes, so it can only match if every ticket, level and lot
  reconstructed identically.
  THIS IS THE RUN THAT FINALLY EXERCISED TP-10 - RebuildLiveMap's loop body ran over
  three real positions, parsed all three comments, assigned levels 1/2/3, and runningMax
  tracked correctly. Runs 1 and 2 both init'd FLAT, so the loop body never executed there.
  ABSENT AS REQUIRED: no "unparseable level comment"/"counted as L", no "Watcher:" line
  (the live map caught all three, leaving the watcher nothing to do), no "baseLot lost
  with state file" WARN (state file survived, so Reconcile's else-branch never ran), no
  level renumbering. ZERO WARN, ZERO ERROR across the restart.
  INCIDENTAL: InpMoneyMode was BALANCE RATIO on this run, not Fixed Lot ("Entry lot
  0.0157 normalized to 0.0100"). Does not invalidate the restart evidence and
  incidentally exercised the balance-ratio lot path with Guard A's round-down, which
  behaved correctly. Three clean open/close cycles preceded the test - incidental
  confirmation that the button path and liveness attribution are intact.
ROWS CLOSED BY RUN 3: TP-10 restart path (the R-1 gap Runs 1-2 could not reach); K-3 in
part (restart across a live sequence, no orphan); R-1 NOW COMPLETE.

=> THE SYNC-BROKER REGRESSION OBLIGATION (R-1/R-2/R-3/R-4) IS CLOSED ON EVIDENCE.
   E1/E4/E5/E6 are demonstrably unaffected by b39 on a synchronous-fill broker.

STILL OPEN: A-1/A-2/A-5 + W-1..W-6 (Vantage async reproduction - THE DEFECT b39 EXISTS
TO FIX, still entirely unverified), F-1..F-5 (flat-state rebuild), L-1..L-4, O-1..O-5,
K-1/K-2/K-4 (Run H on Vantage).
  [SUPERSEDED 2026-08-18 for A-1 and W-1..W-6 - see "WATCHER CAVEAT RETIRED" below.]

## WATCHER CAVEAT RETIRED - A-1 + W-1..W-6 CLOSED ON LIVE EVIDENCE (2026-08-18)
SEALED BY JEFF 2026-08-18. The single largest inspection-only hole in the sealed build is
closed. WatchUntrackedLevels HAS NOW ADOPTED A POSITION.

EVIDENCE: tests/2026.08.18 095950.169.txt - Vantage CENT LIVE, XAUUSD.sc, magic 725639,
build b40 (behaviourally identical to b39 - documentation-only delta, so this evidence
applies to the b39 seal without qualification). THE SAME ACCOUNT AND SYMBOL THAT PRODUCED
THE 2026-07-27 INCIDENT, which is what the caveat demanded.
NOT a designed test - it occurred unprompted during ordinary use. The timing tail that was
"not reproducible on demand" reproduced itself.

THE THREE-LINE RETIREMENT SIGNATURE, IN ORDER, WITHIN 97 ms:
  L42  10:35:01.229  "Recovery L2: order accepted but no position yet (asynchronous fill)
                      - the watcher will register it as soon as it appears"
  L43  10:35:01.326  "Watcher: L2 REGISTERED ticket 520795347 0.55 lots @ 4396.53"
  L46  10:35:01.352  "Exits applied to ticket 520795347: TP 4407.20 SL none"
The fast path MISSED (L42 is b39's INFO-on-miss demotion, not an ERROR - previously this
was the path that produced the unmanaged orphan). The watcher caught it. Exits landed.
The defined failure mode - "an orphan with NO watcher line is a b39 DEFECT" - did NOT occur.

ROW-BY-ROW:
  A-1 async fill registers ............ CLOSED ON EVIDENCE. Fast path missed, watcher
                                        registered, position managed.
  W-1 watcher runs while LIVE ......... CLOSED ON EVIDENCE. Sequence was live (L1 open
                                        since 10:02:35) when L2 was adopted.
  W-2 adopts own tagged untracked ..... CLOSED ON EVIDENCE. Ticket 520795347, our magic,
                                        level parsed correctly as L2.
  W-3 MUST-NOT: never adopts magic-0 .. CLOSED ON EVIDENCE. No foreign/magic-0 adoption
                                        anywhere in the run.
  W-4 MUST-NOT: never double-registers  CLOSED ON EVIDENCE. L2 appears exactly once; the
                                        Structure line reads 2 level(s) / 1.05 lots =
                                        0.50 + 0.55 EXACTLY. Zero DUPLICATE lines.
  W-5 logs ticket/volume/price ........ CLOSED ON EVIDENCE. L43 carries all three
                                        (the // W-5 comment at TRTM.mq5:2627).
  W-6 O(positions), no alloc, silent .. CLOSED **SPLIT** (Jeff's call 2026-08-18, on my
                                        recommendation, over closing it whole):
        - SILENCE/behaviour half: ON EVIDENCE. Zero watcher lines across the healthy
          synchronous cycles at 10:01:36, 10:01:48 and 10:02:35 - the watcher stayed
          silent when there was nothing to do (R-4's no-new-noise property).
        - COMPLEXITY half (O(positions), no allocation): REMAINS ON INSPECTION. It is a
          structural property of the loop and is NOT observable from a journal. Recorded
          as inspection-only rather than rounded up to a pass, to hold the honesty
          standard the b39 seal set for itself.

ARITHMETIC AUDIT (recomputed, not taken from the log):
  L1 0.50 @ 4402.40, L2 0.55 @ 4396.53. Lot-weighted avg entry =
  (0.50*4402.40 + 0.55*4396.53) / 1.05 = (2201.2000 + 2418.0915) / 1.05
  = 4619.2915 / 1.05 = 4399.3252.
  Computed TP reported 4401.83 => +250.8 pts above avg entry, consistent with the AvgTP
  target on this config. Structure line's level count and lot total both reconcile.

WHAT THIS DOES NOT CLOSE: A-2 (unchanged), F-1..F-5 (flat-state rebuild still never
triggered - this adoption was in the LIVE state, not the flat state), L-1..L-4,
K-1/K-2/K-4 (Run H still not run). Run H remains the top outstanding item.
  [SUPERSEDED 2026-08-18: RUN H IS DONE. See "RUN H - EXECUTED 2026-08-18" - K-1/K-2(b)
   PASS, K-4 FAIL, L-3 defended. F-1..F-5 and L-1/L-2/L-4 remain open as stated.]

INCIDENTAL FROM THE SAME LOG: the manual-TP re-adoption defect, parked as E9-M1 (see the
E9-M1 section near the head of this file). It is a SEALED-Stage-8 defect surfaced by this
run, NOT a b39/b40 regression, and it does not qualify any row closed above.

## EVIDENCE-BASE AMENDMENT - VANTAGE TEST ACCOUNT (2026-07-29)
Jeff created a VANTAGE STANDARD ECN **DEMO** account for b39 testing rather than risk the
live account. Correct call - b39 rewrites core registration and must not be first-run on
live money.
CONSEQUENCE THAT MUST BE HONOURED AT SEAL TIME: the 2026-07-27 incident occurred on the
VANTAGE CENT **LIVE** account (XAUUSD.sc), and TRADE_RETCODE_PLACED / price 0.00 / deal 0
is a property of THAT account's execution model (a bridge acknowledging before executing).
A Standard ECN DEMO is a different account type on a different server and commonly fills
SYNCHRONOUSLY. So:
  - If the demo reproduces the async fill -> A-1/A-2/A-5/W-1..W-6 close on real evidence.
  - If the demo fills SYNCHRONOUSLY (every level via "Recovery fast path", no "Watcher:"
    line) that is NOT a pass on the async rows. It is a THIRD sync-broker regression data
    point (useful - b39 correct on another broker) and the async rows STAY OPEN.
MUST-NOT: marking A-1 or any watcher row closed off a run in which the async condition
never occurred. Absence of the trigger is not evidence of the fix.

RUN 4 - VANTAGE STANDARD ECN DEMO: **SYNC FILL - ASYNC ROWS NOT CLOSED**.
tests/2026.07.29 222348.119.txt, live Vantage Standard ECN DEMO chart, symbol XAUUSD+.
The predicted outcome above occurred: the demo fills SYNCHRONOUSLY. Every level
registered via "Recovery fast path" on the send tick. NO "fill pending", NO "Watcher:"
line, no TRADE_RETCODE_PLACED. Three sequences run (SELL L1; BUY L1-L2; BUY L1-L3), all
clean, zero WARN, zero ERROR.
  => A-1, A-2, A-5, W-1..W-6 REMAIN ENTIRELY UNVERIFIED. The async condition did not
     occur, so this run says nothing about them.
  => Counts as a THIRD sync-broker regression data point: b39 correct on Doo XAUUSD.s,
     the Doo tester, and now Vantage XAUUSD+.
VALUABLE RESULT - FIRST LIVE EXERCISE OF E9-P2 (the normalized symbol comparator):
  symbol is "XAUUSD+" (raw), normalizing to "XAUUSD" - a suffix form NEITHER evidence
  broker had. All five registrations admitted correctly through IsAdoptableOurPosition's
  NORMALIZED comparator. Through b38 the registration paths compared RAW != _Symbol
  (which would also have worked here); b39 routes them through the normalized form, and
  this run proves that change admits correctly on a previously untested suffix. E9-P2 is
  no longer theory-only.
W-7 NARROWED BY EVIDENCE: magic here is 758105, derived from "XAUUSD"; Doo XAUUSD.s
  derives 715358 from "XAUUSDS". DIFFERENT normalized symbols -> different magics ->
  different state files. The account-switch collision W-7 describes requires both
  brokers' gold to normalize IDENTICALLY; XAUUSD+ and XAUUSD.s do NOT. Jeff's two
  accounts CANNOT collide. W-7 stays recorded for E9 but its reachability is now known
  to be narrower than drafted.
BROKER FACT ON RECORD: Vantage Standard ECN Demo XAUUSD+ stops level 20 pts, freeze 0
  (vs Doo XAUUSD.s 100 pts) - consistent with the matrix evidence-base note.

RUN 5 - VANTAGE CENT **LIVE** (XAUUSD.sc, magic 725639 set EXPLICITLY via InpMagicNumber
to avoid the W-7 state-file collision): **ASYNC RETCODE REPRODUCED; ASYNC MISS DID NOT**.
tests/2026.07.29 235916.412..txt. Jeff's call to run the defect's own account at minimum
size (0.01) with InpMaxRecoveryTrades=2 as a hard runaway cap, watched throughout.
  THE ASYNC SIGNATURE IS PRESENT ON ALL THREE SENDS - the 2026-07-27 shape exactly:
     "L1 BUY OPENED via button: 0.01 lots @ 0.00 (deal 0)"
     "Recovery L2 OPENED: 0.02 lots BUY @ 0.00 (deal 0)"
     "Recovery L3 OPENED: 0.03 lots BUY @ 0.00 (deal 0)"
  price 0.00 / deal 0 = TRADE_RETCODE_PLACED. This IS the asynchronous-fill broker.
  BUT ALL THREE REGISTERED VIA THE FAST PATH, each with a REAL entry price:
     L1 ticket 469006561 @ 4015.51 | L2 ticket 469012846 @ 4012.19 (fast path)
     L3 ticket 469022910 @ 4009.20 (fast path)
  MEANING: the broker acknowledges BEFORE executing, but executed within the same tick,
  so the position existed by the time the fast path scanned. That is why b38 "got lucky"
  on L1 on 2026-07-27. The async RETCODE is routine here; the async registration MISS is
  the rarer, worse case and did not occur in this run.
ROWS CLOSED BY RUN 5:
  A-3 / R-1 ON THE ASYNC BROKER - a PLACED send whose position lands in time registers
    via the fast path exactly as b38 did. No behaviour change on the common async case.
  A-5 (duplicate stacking) - L2 and L3 each opened ONCE. The trigger recomputed off each
    new worst entry (4015.51 -> 4012.19 -> 4009.20, 300 pts apart). On 2026-07-27 the EA
    opened a duplicate EVERY M5 BAR because L2 was never tracked. Closed on evidence.
  O-3 / O-4 - NO 10013, no "cancel ... [invalid request]", no spurious pendingLive, on
    the very account that produced that error. The ORDER_TYPE split works.
  K-3 / TP-10 again - init RECONCILED A LIVE 2-LEVEL SEQUENCE from a previous session
    ("levels=2", +75.00) on the async broker. RebuildLiveMap's loop clean, no WARN.
STILL OPEN AFTER RUN 5: A-1 and W-1..W-6. The watcher never fired because the fast path
  never missed. Closing them needs a fill slow enough that no position exists when the
  fast path looks - rarer than the PLACED retcode itself.
INCIDENTAL (not a b39 row, but useful): Jeff dragged the TP twice mid-sequence; b39
  adopted 4020.06 then 4019.42 and RELEASED correctly on the L3 add ("Manual TP 4019.42
  RELEASED - level add (L3)"). Sealed b24/b28 manual-ownership semantics survive b39's
  new registration path - that is TP-2 step 7 (ReleaseManualTP inside AdoptUntrackedLevel)
  exercised LIVE.
COSMETIC, PRE-EXISTING, NOT b39: close prices also return 0.00 on this broker
  ("Closed L1 ticket 468953350 @ 0.00").

## b39 SEAL DECISION - A-1/W-1..W-6 CLOSED ON INSPECTION, NOT EVIDENCE (Jeff, 2026-07-30)
DECISION: seal b39 WITH THIS CAVEAT RECORDED. The Cent account is LIVE with real money;
Jeff will not run further tests there to chase a timing tail. Run 5 already bought the
expensive evidence (async retcode reproduced, A-5/O-3/O-4 closed on that very account).
WHY THE WATCHER COULD NOT BE REPRODUCED: Run 5 established that on Vantage the PLACED
retcode is ROUTINE but the fill still lands within the tick, so the fast path never
misses. The registration MISS that caused the 2026-07-27 incident is a rarer TIMING TAIL,
not the everyday case. It cannot be summoned on demand on any available account:
  - Doo (tester + live): synchronous, no PLACED at all.
  - Vantage Standard ECN DEMO: synchronous.
  - Vantage Cent LIVE: PLACED routine, fill lands in time - miss did not occur in 3 sends.
WHAT IS AND IS NOT PROVEN:
  PROVEN - b39 does not break anything. 3 brokers, 3 symbol suffixes (.s / + / .sc),
    tester + live, restart with open positions, two Tier 3 fires recomputed to the cent.
    R-1/R-2/R-3/R-4, A-3, A-5, O-3, O-4, K-3, TP-10, E9-P2 all closed on EVIDENCE.
  NOT PROVEN [AS OF THE b39 SEAL 2026-07-30 - NO LONGER TRUE, SEE THE AMENDMENT BELOW] -
    WatchUntrackedLevels has never adopted a position. A-1 and W-1..W-6 close
    on CODE INSPECTION only. What is inspected-but-unexercised is narrow: the DISPATCH
    from WatchUntrackedLevels. Its admission filter (IsAdoptableOurPosition) and its
    adoption body (AdoptUntrackedLevel) are BOTH exercised on every run - every single
    "Recovery fast path: L<n> REGISTERED" line in Runs 1-5 went through the same
    AdoptUntrackedLevel, and every registration on 3 brokers went through the same
    IsAdoptableOurPosition. The untested part is the per-tick loop that calls them.
  AMENDMENT 2026-08-18: THE DISPATCH LOOP IS NOW EXERCISED. The one narrow gap named
    directly above closed on live evidence - WatchUntrackedLevels adopted L2 on Vantage
    Cent LIVE (tests/2026.08.18 095950.169.txt). A-1 + W-1..W-5 on evidence, W-6 split.
    The "NOT PROVEN" heading above is retained as the record of the seal-time position;
    it is NOT the current status. See "WATCHER CAVEAT RETIRED" for the full audit.
RISK POSTURE ACCEPTED: b39 on the Cent account is strictly SAFER than b38 today. Worst
  case the watcher never fires and behaviour equals b38; best case it saves a position
  from going unmanaged. b38's behaviour in that scenario is KNOWN-BAD (2026-07-27).
PARKED, NOT ABANDONED - IF IT HAPPENS AGAIN: the journal now makes the miss visible and
  self-documenting. Look for this sequence on the Cent account:
     "Recovery L<n>: order accepted but no position yet (asynchronous fill)"   <- INFO
     "Watcher: L<n> REGISTERED ticket <t> <vol> lots @ <price>"                <- next tick
     "Exits applied to ticket <t>: TP <x> ..."
  If those three appear, A-1 and W-1..W-6 close on live evidence and this caveat is
  retired - update this entry and the checklist. If instead an orphan appears with NO
  watcher line, that is a b39 DEFECT and the log is the reproduction: capture it and
  reopen. Either way the evidence arrives for free during normal use.
NOT DONE (deliberately, no code written): the [TESTER]-gated forced-miss switch that
  would have exercised the watcher synthetically. Rejected as needing a new build (b40)
  plus Gate Zero for test-only code that proves the watcher works but NOT that a real
  broker triggers it. Remains available if certainty is ever wanted.
NOTE ON L-2/L-3/TP-10's WARN branch: unreachable on both evidence brokers without a
DELIBERATELY corrupted comment - decide before seal whether those rows close on evidence
or on code inspection.

## E9 / b39 - GATE 1 OPEN (2026-07-27)
LOCKED DECISION E9-S1 (scope): SPLIT. A narrow gated hotfix build b39 covering ONLY
  O1 (deferred registration on PLACED) + O2 (live-sequence orphan watcher) - the two that
  produce unmanaged positions - followed by a separate E9 for O3-O6 hardening. Full gate
  order applies to b39, just a small matrix and plan. Run H rides along on b39.
  REJECTED: (a) one E9 covering all six - cleaner record and the broker-negotiation pieces
  do interact, but it leaves the live exposure open until the whole thing lands;
  (b) O1+O2 only with no follow-on E9 - accepts netting/filling/exemode/comment risk
  permanently, defensible only if Vantage stays the sole additional broker.
  Jeff's call 2026-07-27.
DEFERRED TO E9 (not in b39): O3 filling-mode negotiation from SYMBOL_FILLING_MODE;
  O4 margin-mode guard (refuse/config-block on netting); O5 execution-mode awareness +
  init guidance in the LogBrokerExitGeometry idiom; O6 comment-integrity detection and
  fallback.
LOCKED DECISION E9-O1/O2 (registration model): WATCHER-PRIMARY, single mechanism. A
  live-sequence orphan watcher runs each tick and adopts ANY our-magic position carrying a
  _lN_ tag that is not currently tracked, at its comment level - the same admission filter
  RebuildLiveMap (2471) already uses and which has been sealed since Stage 1.
  RegisterNewRecovery is demoted to a FAST PATH: when it misses it logs INFO ("fill
  pending"), not ERROR, and the watcher completes registration on the next tick. NO new
  persisted state - consistent with E4/E5/E6 keeping everything derived per tick.
  WHY: O2 strictly subsumes O1's failure case. A watcher covers async fill AND a crash
  between send and register AND causes not yet seen, whereas deferred registration only
  covers the send path it was watching. In the 2026-07-27 incident a watcher would have
  adopted L2 on the next tick and NONE of the downstream damage (duplicate stacking,
  unmanaged position) would have occurred.
  ACCEPTED COST: up to one tick unmanaged before EnforceExits dresses the position.
  REJECTED: (a) register-on-send primary with a deferred queue keyed on the order ticket -
  more precise and can name the order that never filled, but needs new in-memory state, is
  a second path doing what the watcher does anyway, and still misses a crash between send
  and queueing; (b) BOTH - maximum coverage, but two mechanisms can race on one position
  so the matrix must prove they cannot double-register, which is real verification surface
  for a hotfix build. Jeff's call 2026-07-27.

LOCKED DECISION E9-O2b (unparseable tag): ADOPT AT maxLvl + 1, loud WARN naming the
  ticket. It gets TP/SL and is counted; being the HIGHEST level it can never seize the
  anchor. This ALSO replaces RebuildLiveMap's existing lvl = 0 path (2488), which is a
  live hazard today: FormBasketGroup picks the LOWEST level as anchor, so 0 wins and an
  unidentified position inherits both the SL anchoring (ComputeTargets) and Tier 3's slice
  target. Removing that is arguably the most valuable line in b39.
  SCOPE NARROWED BY EVIDENCE (Jeff, 2026-07-27): the ONLY way to get an our-magic position
  with an unreadable tag is the broker rewriting a comment WE wrote - the mobile/adoption
  path cannot produce one (see E9-N1 below). Jeff confirmed Vantage leaves comments INTACT
  on live XAUUSD.sc positions, so this case has no observed probability on his platform.
  That evidence changed the recommendation: open-time inference was recommended first
  (it correctly re-identifies a comment-stripped SLICED ANCHOR) but is added complexity in
  a hotfix for something now evidenced not to occur here.
  REJECTED: (a) open-time inference - deferred to E9-O6, still the right answer IF a
  broker is found that rewrites comments; (b) quarantine without adopting - matches the
  "notify never auto-close" idiom but leaves the position with NO TP and NO SL, which is
  the exact exposure b39 exists to remove. Jeff's call 2026-07-27.

NOTE E9-N1 (why the watcher cannot collide with ADOPTION - Jeff's question, 2026-07-27):
  The two paths are separated by the MAGIC NUMBER and it is enforced explicitly.
  Adoption handles magic-0 (external) positions - TryAdopt refuses ours outright
  ("if(POSITION_MAGIC == g_magic) continue"), and the untagged mobile fallback demands
  magic EXACTLY 0 ("if(POSITION_MAGIC != 0) continue"). The watcher's filter is the mirror
  image: magic == g_magic AND a parseable _lN_ tag. A mobile trade has NEITHER, so the
  watcher is blind to it. This is structural, not incidental: MT5 cannot modify
  POSITION_MAGIC, so an adopted L1 stays magic 0 for life and is restored by ticket from
  the state file in Reconcile, never by any scan. Mixed sequences (mobile L1 at magic 0 +
  EA-opened L2/L3 at our magic) work: the watcher considers only L2/L3.

LOCKED DECISION E9-O2d (order-book type split): CancelOwnPendingOrders and
  CountOwnPendingOrders must distinguish a GENUINE PENDING from an IN-FLIGHT MARKET order
  by ORDER_TYPE. Only BUY_LIMIT / BUY_STOP / SELL_LIMIT / SELL_STOP are pendings;
  ORDER_TYPE_BUY / SELL sitting in the book are fills in progress and must be left alone.
  WHY: the async fill caused THREE defects, all visible in Jeff's 2026-07-27 log, all with
  this one root. (1) the registration miss (O1/O2); (2) CancelOwnPendingOrders tried to
  OrderDelete the in-flight market order -> "cancel #459172826 [invalid request]" 10013;
  (3) CountOwnPendingOrders counts in-flight market orders as pendings, spuriously setting
  pendingLive - which HIDES the BUY/SELL buttons and trips the P7 "cancel the pending
  first" refusal. Minimal fix, removes an ERROR Jeff is seeing live. Jeff 2026-07-27.

LOCKED DECISION E9-O2e (order accepted but NEVER filled): NO TIMEOUT IN b39; escalation
  deferred to E9. The system degrades gracefully - if the order never becomes a position
  the level simply does not exist, the recovery trigger still computes from the old worst
  entry, and the signal re-fires on a later bar. If the first order fills very late the
  watcher adopts both and O2a tolerates the duplicate with a WARN. Not silent either: the
  send logs INFO and every adoption logs, so a send with no matching adoption is visible.
  Preserves the no-new-state property of watcher-primary and keeps b39 a hotfix.
  REJECTED: (a) track order tickets for a timeout - reopens the no-new-state decision and
  adds the second mechanism we rejected as O1; (b) infer from the order book via the O2d
  split - zero new state and composes well, but infers intent from the book rather than
  from what we sent, so it cannot tell our stuck order from a slow server clear. Both
  remain candidates for E9. Jeff's call 2026-07-27.

LOCKED DECISION E9-O2a duplicate-level collision: ADOPT BOTH and tolerate
  duplicate level numbers, with a loud WARN naming the tickets. Rationale: the positions
  EXIST and must be managed - refusing one recreates the exact orphan we are fixing; and
  the level is an ADDRESS for lot sizing and anchor ordering, not a unique key. Checked
  downstream: ComputeRecoveryTrigger takes maxLvl+1 (fine), the lot-weighted VWAP includes
  both (financially correct), ComputeLevelLot keys off baseLot (fine). EDGE TO RECORD: if
  duplicates ever occur at the LOWEST level, FormBasketGroup's "first lowest wins" makes
  the anchor arbitrary and "oldest" ambiguous - only reachable if L1 itself duplicates.
  REJECTED: refuse-the-second (leaves an unmanaged position); renumber-to-next-free (the
  comment would then disagree with the tracked level and a restart would undo it).

LOCKED DECISION E9-O2c (watcher scope): RUNS IN BOTH STATES, flat and live. While FLAT,
  finding our-magic _lN_ positions rebuilds a sequence from them - the same thing
  Reconcile already does at startup, reusing that sealed path rather than inventing a
  second one. SUPERSEDES CheckOwnPendingFillWhenFlat's L1-only scan.
  WHY: the flat state has the SAME orphan hole as the live state, and it is the one Jeff
  is closest to hitting. His L2 is untracked right now; if L1 closes first (it carries a
  manual TP at 4090.59) then liveness prunes L1, levelCount hits 0, state resets, and the
  0.02 L2 is left open with NO TP and NO SL - with the only trace being the one-shot
  orphan ERROR at 3147, which skips lvl > 1 and never manages it. Closing the hole in one
  direction only would leave that intact.
  ACCEPTED COST: an our-magic position left open from a previous session will now START a
  sequence rather than sit idle. Arguably correct - it is ours and should carry exits -
  but it sets adoptionTime to now and derives baseLot from what it finds.
  Adoption of magic-0 trades is untouched (E9-N1). Jeff's call 2026-07-27.

## b39 GATE 2 SEALED - 2026-07-27
docs/B39_MATRIX.md SEALED rev 1 by Jeff 2026-07-27. 7 groups, 29 rows
(A-1..5, W-1..6, L-1..4, F-1..5, O-1..5, R-1..4, K-1..4).
MUST-NOT rows: A-4, W-3, W-4, L-3, F-3, O-3, O-4.
CRITICAL rows: L-3 (level-0 anchor hazard - present in SEALED b38 TODAY, independent of
Vantage: RebuildLiveMap 2488 assigns lvl=0 on an unparseable comment and FormBasketGroup
picks the LOWEST level as anchor, so an unidentified position inherits both the SL
anchoring and Tier 3's slice target); R-1/R-2 (no regression on a synchronous-fill
broker - b39 touches core registration, which every sealed enhancement sits on, and the
E6 Run A / Run C logs are the diff baseline); A-5 (duplicate-stacking path closed);
F-2 (flat-state orphan hole).
NEW ROW ADDED AT DRAFT TIME - K-4: confirm Vantage preserves comments across a PARTIAL
CLOSE. Jeff verified they survive on OPEN positions (2026-07-27) but the partial-close
case is the one that matters for E6 and is still unverified. A rewrite there would make
L-2/L-3 active rather than defensive and would escalate E9-O6.
NEXT: Gate 3 - draft the b39 code plan from this sealed matrix. PRIORITISED FOR THE NEXT
SESSION (Jeff, 2026-07-27), ahead of E8.

## b39 GATE 1 COMPLETE - 2026-07-27
All sub-decisions locked: S1 (scope split), O1/O2 (watcher-primary registration),
O2a (duplicate levels: adopt both), O2b (unparseable tag: maxLvl+1, also fixes the
lvl=0 anchor hazard), O2c (watcher runs flat AND live, supersedes
CheckOwnPendingFillWhenFlat), O2d (order-book type split), O2e (no never-filled timeout).
Plus note N1 (magic separates the watcher from adoption).
NEXT: Gate 2 - draft the b39 matrix. Expected shape, small: async-fill registration
(recovery + button paths), watcher admission filter, duplicate levels, unparseable tag,
flat-state rebuild, order-type split, and MUST-NOT rows (never adopt magic-0; never
double-register; never let an unidentified position become the anchor; byte-identical
behaviour on a synchronous-fill broker so E1/E4/E5/E6 are unaffected).
b39 SCOPE ALSO INCLUDES: Run H (T3-K1/K2) on VANTAGE, not only the Doo demo - overdue per
the comment-integrity risk, and b39 changes the very code that rebuilds a sequence.
REGRESSION OBLIGATION: b39 touches core registration, which every sealed enhancement sits
on. The matrix must carry a row proving behaviour on a SYNCHRONOUS-fill broker
(DooTechnology XAUUSD.s) is unchanged - the E6 Run A/C logs are the baseline to diff.

## (superseded) GATE 4 IN PROGRESS log
GATE 4 IN PROGRESS: docs/E6_VERIFY_CHECKLIST.md DRAFTED 2026-07-26 (36 matrix rows
mapped; 8 live runs A-H specified). THREE RUNS GREEN so far, all XAUUSD.s tester,
every money number recomputed to the cent and cross-checked against the identity
group P/L = marginPts x SUM(group lots):
 - Run A (tests/2026.07.26 125653.086.txt) T3-R1 PASS: all tiers off, ZERO Tier lines,
   4 AvgTP recomputes + 4 projections exact. Calibration finding -> Run C settings.
 - Run C (tests/2026.07.26 130728.662.txt) base 0.03, Tier 3 only. TWO fires.
   T3-6 PROVEN LIVE: slice 0.01 -> 4205.1978 (+281.8 pts, fires); remainder 0.02 ->
   4200.0360 (-234.4); full 0.03 -> 4195.8127 (-656.7). Both alternatives NEGATIVE -
   stronger than the reference. Closed T3-1/5/6/SL1/SL2/SL3/SL4/SL5/A1/G1/G2/G3/X1/X2/
   P1/P2/H1/H2/H4/D1/D2/R2/M1.
 - Run E (SELL tests/2026.07.26 131938.427.txt, BUY tests/2026.07.26 132224.767.txt)
   InpStopLossPts=8000. FOUR more fires. T3-2 BUY lap PROVEN (Bid-side, O8 direction-
   derived - no reference existed). T3-H3 PROVEN BOTH LAPS: SELL SL 4243.58 / BUY SL
   4108.79 unchanged across every slice, ZERO "SL re-anchored" lines (contrast E5 Run 3,
   which logged one per Tier 2 fire) - confirms F-a, zero code. BONUS: the BUY lap's
   unchanged SL was HIT at 4108.77, all 8 legs including the twice-sliced anchor - a
   genuine broker-held stop fired, not merely an unchanged value.
 Tightest fire verified: BUY fire 2 cleared the 200-pt bar by 0.125 pts (200.125) and
 still reproduced to the cent. All eight fires satisfy the G2 invariant on BOTH
 derivations.
 TESTER CAVEAT: these runs used "calculate profit in pips". Harmless for Tier 3 (pure
 price arithmetic; POSITION_PROFIT used only for the membership SIGN test) but it makes
 Tier 2's Gate B meaningless - MUST be turned OFF before Run G (T3-PR3).
 REMAINING: T3-3/T3-4 (Run D), T3-PR2/PR3 precedence (Runs F/G, UNOBSERVED), T3-K1/K2
 (Run H), T3-X4 (opportunistic), T3-DS1 (Jeff visual). Reference audit result: E6_MATRIX rev 1 is
arithmetically CLEAN - both fires reproduce to the cent and were corroborated
against the RAW Shadow log lines 506-532 / 927-953, not re-derived from the
matrix's own intermediates (the method that caught F5 in E5). No F5-class error.
Three checklist findings worth carrying into the runs:
 - TEST-DESIGN BLOCKER: L1 is always the anchor while it lives, and L1 ==
   InpEntryLotSize (L(N>=2) = baseLot + (N-1) x InpIncrementStep). At the DEFAULT
   0.01 the anchor is below InpTier3MinLots 0.02 AND below 2 x unit, so Tier 3 can
   NEVER fire on a default-entry-lot ladder. Every fire run raises InpEntryLotSize
   (0.03 mirrors FIRE 2 and is the T3-6 crux). Same fact = Run D's T3-SL4 evidence.
 - ANCHOR DEPTH: the slice-vs-full margin gap scales with the anchor's depth
   relative to the profitables' margins. A 4-level ladder still clears Tier 1 on
   the FULL anchor, proving nothing. The regime needs ~8 levels at a 500-pt
   interval then a retrace greening only the top 2 - worked to the cent in the
   checklist's Run C target (slice 300.0 pts / remainder 152.4 / full 18.2).
 - STRUCTURAL RELATION: with the anchor as the group's worst leg, marginPts(slice)
   >= marginPts(full) ALWAYS. This is why Tier 3 fires where Tier 1 cannot, and it
   dictates the PR2/PR3 construction: make Tier 1 qualify by setting
   InpTier1MinProfitPts LOW (~50), never by raising Tier 3's bar (which can never
   produce a both-pass tick).
 - Slice sizing swept for float drift across ClosePercent x anchorVol (13 x 19
   combinations at unit 0.01): ZERO drift cases; the clamp holds
   unit <= slice <= anchorVol - unit throughout.

## LIVE FINDINGS 2026-09-23 (AUDNZDS, account 709170, magic 709170, b41)
SOURCE: trtm_logs/log_AUDNZDS_709170_2026091[89].log, ..._20260921/22/23.log.
NOT the Doo XAUUSD terminal - a DIFFERENT account/instrument from every prior run. Raised
by Jeff from the live logs, not from a planned verification run.

FINDING 1 - FALSE-FLAT RECONCILE WIPED adoptedL1 (-> E9-Q2). CONFIRMED.
  2026.09.18 08:41:02 restart: "Reconcile: restored adopted L1 ticket 2940935091 from state
    file", structure 9 levels / 0.58 lots. CORRECT.
  2026.09.18 23:54:59 restart (deinit reason 9): "recorded adopted L1 ticket 2940935091 no
    longer exists - closed while EA was offline" THEN "file claims 9 level(s) but broker is
    flat" THEN "Reconcile complete: FLAT".
  THE POSITION WAS NEVER CLOSED. It reappears 2026.09.21 00:00:00 as "UNMANAGED MANUAL
    TRADE: ticket 2940935091", and all EIGHT magic-owned levels reappear and re-register as
    L2..L9 in the same second. Nothing had closed; the broker was NOT flat.
  MECHANISM (code-confirmed, TRTM.mq5 2976 + 3001): Reconcile trusts PositionsTotal() /
    PositionSelectByTicket UNCONDITIONALLY at init. At a Friday-rollover init the terminal
    returned an EMPTY position list; RebuildLiveMap found 0 magic positions and the L1
    select failed, so Reconcile concluded "closed while offline" and called StateReset ->
    StateSave, OVERWRITING the state file with a flat marker and destroying the adoptedL1
    record PERMANENTLY.
  The 8 magic-owned levels SELF-HEALED on 09-21 via b39/F-2 orphan rebuild. The adopted
    L1 (magic 0) has NO such path - the state file was its only record. It ran UNMANAGED
    (no TP/SL, no recovery) from 09-18 23:54 until Jeff closed it manually on 09-23.
  RELATION TO E9-M4: M4 said adoptedL1 is unrecoverable "on state-file loss". The file was
    not lost - it was OVERWRITTEN BY THE EA on a false reading. M4 understates the exposure.

FINDING 2 - TIER 3 SLICE DID NOT EXECUTE, AND THE ERROR LINE WAS FICTION (-> E9-Q3 + Q4).
  2026.09.22 09:25:18 "Tier 3 FIRE: SELL group 3 leg(s) (anchor L2 slice 0.02 of 0.05 +
    2 profitable) | sliced-VWAP 1.24151 far 1.23951 margin 200.3 pts >= 200/lot"
    then "Closed L9 2963521986", "Closed L8 2961928246",
    then "[ERROR] Partial close FAILED on ticket 2942227144 (retcode 10009: done at 0.00000)"
    then the X-3/O7 WARN (anchor stays FULL, realized = pure profit).
  RETCODE 10009 IS TRADE_RETCODE_DONE - SUCCESS. An "ERROR ... FAILED (retcode: done)" line
    is self-contradictory and is the tell.
  ARITHMETIC PROVES THE SLICE NEVER SENT (recomputed here, not taken from the log):
    pre-fire structure 8 levels / 0.56 lots.
    slice executed  => 0.56 - 0.08 - 0.09 - 0.02 = 0.37
    slice not sent  => 0.56 - 0.08 - 0.09        = 0.39
    log reads "Structure: 6 level(s), 0.39 lots" -> 0.39. THE ANCHOR STAYED FULL AT 0.05.
  ROOT CAUSE (verified against the MT5 Include tree, Trade.mqh 599-641):
    CTrade::PositionClosePartial has FOUR early return(false) paths. ClearStructures() is
    called only AFTER the first two, so those two return false WITHOUT writing m_result -
    and ResultRetcode() then reports the PREVIOUS order retcode. The previous order was
    the successful full close of L8. THAT is where 10009 came from.
    ELIMINATION by the observed retcode:
      IsStopped()             -> writes 10027. RULED OUT.
      !IsHedging()            -> NO write. candidate.
      !PositionSelectByTicket -> NO write. candidate.
      !FillingCheck()         -> writes 10030/10011. RULED OUT.
    NETTING IS DISPROVEN: eight distinct SELL tickets coexist on AUDNZDS at different entry
      prices (09-21 00:00:00), plus magic-0 ticket 2940935091 alongside them. Netting merges
      same-symbol positions into one, so the account IS HEDGING and IsHedging() is true.
    THEREFORE: PositionSelectByTicket(2942227144) returned FALSE INSIDE CTrade, one line
      after the O7 caller at 2421 called PositionSelectByTicket(anchorTk) and got TRUE.
      The terminal position cache changed answer between two adjacent calls.
  CORRECTION ON THE RECORD: an earlier read this session attributed this to a NETTING
    account and cited E9-O4 as evidenced. WRONG - disproven by the coexisting tickets above.
    E9-O4 stays parked on its own merit, NOT evidenced by this incident.
  CORRECTION ON THE RECORD (2): the 09-23 02:12:58 "unparseable level comment ''" WARN on
    2942227144 is NOT K-4. No slice ever touched the position. Its comment was blanked on
    09-21 00:06:33 by the orphan-rebuild path ("replaced user-set TP"); it entered the
    sequence via b39/F-2 orphan adoption with no _lN_ tag to begin with. K-4 IS NOT
    IMPLICATED by this log.
  NO MONEY WAS LOST: X-3/O7 handled the failed slice correctly - realized was pure profit.
    But Tier 3 slice is defeated whenever this race occurs, and the log actively misnames
    the cause.

THE UNIFYING DEFECT (three incidents, one mechanism): the EA reads terminal state, gets a
  wrong answer, and reports a CONFIDENT SPECIFIC CAUSE IT NEVER VERIFIED.
    2026-08-19  frozen quote, ok=Y            -> "spread pushes entry inside the interval"
    2026-09-18  empty position list at init   -> "closed while EA was offline" (wiped L1)
    2026-09-22  PositionSelectByTicket false  -> "retcode 10009: done" (stale, prior order)
  E9 items Q1..Q4 are this family. They are NOT delivered as one build - see E9-Q3-D1.

LOCKED DECISION E9-Q3-D1 (retcode validity, Jeff call 2026-09-24): OPTION B - RE-DERIVE
  THE PRECONDITION AT THE CALL SITE, PLUS AN INIT-TIME MARGIN-MODE CHECK.
  THE RULE: g_trade.Result*() is meaningful ONLY when CTrade actually reached OrderSend.
  Before a close/slice/modify call the EA tests the same precondition CTrade will test
  (PositionSelectByTicket); if it fails, log "no order sent" and NEVER read the retcode.
  Only when the precondition held is ResultRetcode() treated as real.
  EXPOSURE MAP (verified against Trade.mqh, NOT assumed - the K-4 lesson):
    1511 CloseLegAtMarket  PositionClose        EXPOSED via !PositionSelectByTicket
    1565 SliceLegAtMarket  PositionClosePartial EXPOSED via !IsHedging AND !PositionSelect
    1893 exits loop        PositionModify       EXPOSED via !PositionSelectByTicket
    3650 L1 button         PositionOpen         CLEAN - ClearStructures() runs FIRST
    3753 pending orders    BuyLimit/SellStop/.. CLEAN - volume guard writes; OrderOpen clears
  THREE sites are exposed, not five. The entry paths were never lying.
  WHY THIS MATTERS MOST - THE 10036 SILENT PATH: the benign-race checks at 1512 and 1567
  return TRUE ("already closed, benign") on a possibly-STALE 10036. A stale 10036 left in
  m_result by an earlier genuine race would make a REAL close failure report success, and
  the EA would believe a position closed when it had not. Under B those checks are only
  reachable when the precondition held, converting a latent silent path into a correct one.
  This is the strongest argument for the build and it is a section 7 silent-path defect.
  REJECTED (A) clear m_result before each call: NOT AVAILABLE. ClearStructures() is
    protected and CTrade exposes NO public method that zeroes m_result without sending an
    order. Verified in Trade.mqh before proposing - recorded so it is not re-proposed.
  REJECTED (C) track ResultDeal/ResultOrder across the call and treat "unchanged" as stale:
    does not discriminate. ClearStructures() zeroes m_result on the paths that DO reach it,
    so a genuine post-clear failure also shows deal 0 - indistinguishable from a stale zero,
    and the test inverts depending on which path fired.
  REJECTED (D) never print a retcode on a false return: honest and one line, but discards
    the retcodes that ARE valid and useful (10030 invalid fill, 10027 autotrading off).
    b27 already proved a wrong/absent hint costs a real investigation (the fixed "broker min
    distance" suffix printed on a 10027). D trades a known-good diagnostic for safety we get
    from B anyway.
  MARGIN-MODE CHECK: read ACCOUNT_MARGIN_MODE once at init and log it. Two lines. Removes
    !IsHedging as an unknown permanently and settles the netting question for every future
    session. It is a PROBE, not a guard - E9-O4 netting GUARD stays parked and out of scope.
  EXPLICITLY OUT OF SCOPE (flagged per CLAUDE.md section 7, not folded in): Q2 reconcile fix,
    Q4 slice-race retry policy, E9-O4 netting guard behaviour, Q1 stale-quote guard.
  NO MONEY-PATH LOGIC CHANGES. The EA refuses in exactly the cases it already refuses; what
  changes is the reason text and the trustworthiness of the 10036 branches.

## b42 BUILT 2026-09-24 - E9-Q3 RETCODE VALIDITY. GATE ZERO NOT RUN, NOT DEPLOYED.
IDENTITY: 9209dbe131c9d651 / 5112 lines (+49 from b41's 5063).
GATES CLEARED SO FAR: Gate 1 (E9-Q3-D1 locked 2026-09-24), Gate 2 (docs/Q3_MATRIX.md
  SEALED rev 1 2026-09-24), Gate 3 (docs/Q3_PLAN_2026-09-24_gate3.md CONFIRMED by Jeff).
  NEXT: Gate Zero (Jeff compiles), then Gate 4 verification, then seal on Jeff's word.

THE SIX TOUCH POINTS AS BUILT:
  TP1  1521  NEW HELPER TradeTargetLive(ticket) - returns PositionSelectByTicket. The one
             named place that answers "will CTrade be able to act on this ticket?". Placed
             above all three callers (1536/1596/1935) per the helper-before-caller rule.
  TP2  1536  CloseLegAtMarket - gate before PositionClose. Returns FALSE (unchanged
             disposition), so FireGroupClose's X-2 abort still sees false (B-3).
  TP3  1596  SliceLegAtMarket - gate before PositionClosePartial. THE 2026-09-22 SITE.
             Returns FALSE; the O7 caller's X-3/O7 accept-and-log is untouched (that is Q4).
  TP4  1935  Exits loop - gate before PositionModify. THE MATRIX'S CRITICAL FINDING: the
             loop's own select at 1862 is STALE by the modify call (two PositionGetDouble
             reads, the tolerance compare, HasAppliedExits and up to two Log() calls sit
             between them, and CTrade re-selects internally at Trade.mqh 370).
             D-3 AS BUILT: a no-send sets anyApplied=false and continues, but does NOT
             increment g_modifyFails and does NOT arm the >=10 Alert.
  TP5  1140  LogBrokerExitGeometry - ACCOUNT_MARGIN_MODE probe. Placed here because this
             function is ALREADY called on BOTH init paths (config-blocked 4900, normal
             4924), so the probe inherits both with no new call site.
  TP6  51    TRTM_BUILD "b41" -> "b42". THE ONLY DELETION IN THE ENTIRE DIFF.

VERIFIED AGAINST THE MT5 INCLUDE TREE BEFORE AND AFTER THE BUILD (the K-4 lesson):
  ACCOUNT_MARGIN_MODE_RETAIL_HEDGING / _RETAIL_NETTING / ACCOUNT_MARGIN_MODE_EXCHANGE all
  exist - confirmed in Include/Trade/AccountInfo.mqh 159-165 and Include/Expert/
  ExpertBase.mqh 135/141. AccountInfoInteger(ACCOUNT_MARGIN_MODE) cast to the enum is the
  canonical accessor and is exactly what CTrade itself uses (Trade.mqh 95 SetMarginMode).
  NOTHING IN THIS BUILD WAS PLANNED AGAINST AN UNVERIFIED SIGNATURE.

DIFF DISCIPLINE: `git diff -U0` filtered to non-comment lines shows ONLY the six touch
  points. Exactly ONE deletion in the whole file (the build tag). Every other change is a
  pure INSERTION - no existing statement was altered, which is what A-4 and D-5 require.

HYGIENE (recomputed on the built file, not assumed):
  5112 lines, 5112 CRLF pairs, 0 bare LF, 0 non-ASCII bytes.
  brace delta -1 - IDENTICAL to b41's baseline (a brace inside a string literal, documented
  in .claude/rules/mql5-traps.md). paren delta 0, bracket delta 0.

LINE-DELTA NOTE, ON THE RECORD: the Gate 3 plan estimated +39 and the build is +49. The
  10-line difference is ALL comment, at TP4, where the D-3 rationale was written into the
  source rather than left only in the plan. No unplanned code was added. Recorded because an
  unexplained delta overrun is exactly the kind of thing a later reader should be able to
  settle without re-deriving it.

OBSERVATION WORTH CARRYING (not acted on, scope): .claude/rules/mql5-traps.md says "all
  position selection goes through the existing wrapper" (the POSITION_IDENTIFIER trap). NO
  SUCH WRAPPER EXISTS - the codebase calls PositionSelectByTicket directly in 39 places.
  The rule describes an aspiration, not the code. TradeTargetLive is now the closest thing
  to that wrapper; if the POSITION_IDENTIFIER trap ever bites, it is the single place to fix
  it. NOT widened in b42 - that would be scope drift on a verification build.

WHAT b42 DOES NOT CHANGE (the UNCHANGED list, as built):
  - PositionOpen path 3650 and the pending-order path 3753 + its b27 retcode-hint ladder.
    VERIFIED CLEAN (ClearStructures runs first). Zero edits. D-1/D-2.
  - All Tier 1/2/3 arithmetic, FormBasketGroup, EvaluateBasketClose. D-5.
  - The MarkEAClosed asymmetry (CloseLegAtMarket marks, SliceLegAtMarket does not). A-5/A-6.
  - The 10036 branches' text and disposition - unchanged, but now UNREACHABLE on a no-send,
    which is the single behavioural delta in the build and the reason it exists. B-1/B-2.
  - Reconcile / StateLoad / StateSave / schema 5 (Q2). EvaluateRecovery and every quote read
    (Q1). RebuildLiveMap / O2b / BuildLevelTag / ParseTag (K-4).

THE ONE BEHAVIOURAL DELTA, STATED PLAINLY: a STALE 10036 can no longer fake a successful
  close. Before b42, a 10036 left in m_result by an EARLIER genuine race could make a REAL
  close failure return TRUE - for CloseLegAtMarket that return feeds FireGroupClose's X-2
  abort, so a tier could proceed to the anchor believing a profitable leg was banked. It can
  only turn a wrong TRUE into a correct FALSE, never the reverse. CLAUDE.md section 7 silent
  path, reachable today, never observed firing.

STILL OPEN ON b42:
  GATE ZERO - Jeff compiles. I cannot compile MQL5.
  QQ1 - A-1 needs a ticket selectable to the caller and NOT to CTrade, which cannot be
    summoned on demand. Plan section 6 carries option (b): a temporary probe calling
    CloseLegAtMarket on a known-closed ticket, expect the TP2 no-send WARN and NO retcode
    token, then revert to byte-identical b42 with an EMPTY git diff (the 2026-08-19 quote-
    probe pattern). Jeff confirmed the plan; he has NOT separately confirmed (b) over (a).
  VERIFICATION - Groups A/B close on inspection + a live run; C-1/C-2 on the init line;
    C-3/C-4 and all of D on inspection + filtered diff.
  WATCH ITEM FOR THE RUN: an elevated count of "NO ORDER SENT" lines would mean the race is
    more common than the single 09-22 observation suggests. That is information E9-Q4 needs,
    and it is a reason to run b42 for a while before opening Q4.

## b42 GATE ZERO PASSED 2026-09-24 - GROUP C CLOSED ON EVIDENCE
COMPILE: clean. INIT EVIDENCE - USDCAD.s H1, symbol USDCADS, magic 708972, 08:48:14:
  "=== TRTM b42 init ===" / "Instance lock acquired" / "State persistence self-test: PASS"
  / "Reconcile complete: FLAT" / "Account margin mode: HEDGING" / broker geometry / "Init
  complete - b42 (adoption, exits, recovery active)".

GROUP C DISPOSITION (the margin-mode probe):
  C-1 PASS - "Account margin mode: HEDGING" logged ONCE at init, in plain words, in the
      planned position (head of LogBrokerExitGeometry, immediately before the broker
      geometry line). Both init paths inherit it because that function is already called
      on both (4900 config-blocked, 4924 normal) - no new call site, as planned.
  C-2 PASS, ON STRONGER EVIDENCE THAN THE ROW ASKED FOR. The row expected confirmation on
      AUDNZDS 709170; this came from USDCADS 708972 - a DIFFERENT symbol and magic. That
      is better evidence, not weaker: it shows the HEDGING reading is not an artifact of
      one symbol's state.
      IT ALSO INDEPENDENTLY CLOSES THE MATRIX ELIMINATION. !IsHedging() was one of the two
      surviving no-write candidates for the 2026-09-22 line. The terminal now states
      HEDGING outright, so that branch CANNOT fire, leaving !PositionSelectByTicket as the
      sole explanation - exactly what the matrix argued from ticket coexistence. TWO
      INDEPENDENT ROUTES, SAME ANSWER. The root cause in E9-Q3-D1 is now doubly evidenced.
  C-3 CLOSED ON INSPECTION (must-NOT: the probe changes no behaviour). mmName is logged
      and stored in NO variable any decision reads; filtered diff confirms the only other
      changes are the three gates and the build tag.
  C-4 PASS - one line, once per init, no per-tick cost.

INCIDENTAL, NOT A Q3 FINDING, BUT ON THE RECORD: the same init logged
  "AutoTrading is OFF (toolbar Algo Trading button) - every entry, pending, and exit write
   will be rejected with 10027 until it is enabled".
  That is b27 guidance working correctly, but it means THIS INSTANCE CANNOT TRADE until the
  toolbar button is enabled. Harmless for a compile/init smoke test; blocking for any
  verification run. Named here so a later reader does not mistake it for a b42 defect.

ORDERING NOTE: the margin-mode line prints BEFORE the AutoTrading warning, because the probe
  sits at the head of LogBrokerExitGeometry. Both correct; cosmetic, recorded not churned.

STILL OPEN ON b42 - GROUPS A, B, D (the verification run):
  A-1 no-send logs "NO ORDER SENT" and prints NO retcode. THE ROW THE 09-22 INCIDENT
      FAILED. Needs a ticket selectable to the caller and not to CTrade -> QQ1 probe, or
      the free route below.
  A-2 a genuine broker rejection still prints its OWN true retcode (proves B is not D).
  A-3 gate adjacent to the call at all three sites - inspection, done at build.
  A-4/A-5/A-6 must-NOTs - inspection + filtered diff, done at build.
  B-1 10036 unreachable on a no-send path - inspection.
  B-2 a GENUINE 10036 race still returns true and logs INFO (discriminator, not suppression).
  B-3 CloseLegAtMarket's false still drives FireGroupClose's X-2 abort.
  D-1..D-6 regression - inspection + filtered diff + hygiene, done at build.
  FREE A-1 ROUTE WORTH WATCHING FOR FIRST: manually close a TRACKED level while the EA is
  running. CheckSequenceLiveness may not have pruned it yet, so EnforceExits can reach
  TP4's gate on REAL code with no probe build at all. Not guaranteed (it is a race), but it
  costs nothing to watch for during the normal run, and it closes A-1 with zero probe risk.

## b42 A-1 CLOSED ON LIVE EVIDENCE 2026-09-24 (probe built, run, REVERTED same day)
QQ1 OPTION (b) EXECUTED. Probe build 13aa1a504ce1d59b / 5125 lines - THREE lines added to
OnInit calling the REAL CloseLegAtMarket on ticket 2963521986 (the L9 closed 2026-09-22 on
AUDNZDS). No other change. NOT deployed to any live-trading purpose; init only.

EVIDENCE - USDCAD.s H1, symbol USDCADS, magic 708972, 2026.09.24 10:12:46.711, VERBATIM:
  "*** A-1 PROBE (TEMPORARY DIAGNOSTIC) - calling CloseLegAtMarket on a known-closed
   ticket. No order is sent. ***"
  "Market close on ticket 2963521986: NO ORDER SENT - position not selectable at the close
   call (it vanished between the caller's check and this one). No retcode is available;
   the previous order's is NOT this call's."
  "*** A-1 PROBE END - the line above must say NO ORDER SENT and carry no retcode. ***"

A-1 PASS - EVERY ACCEPTANCE CRITERION, CHECKED INDIVIDUALLY:
  (1) the line APPEARS, between the two probe markers, same millisecond 10:12:46.711;
  (2) it says NO ORDER SENT verbatim;
  (3) *** IT CARRIES NO RETCODE TOKEN *** - this is the ABSENCE the row is about, and the
      absence was checked explicitly, not assumed. No "retcode", no number, anywhere;
  (4) the ticket renders correctly through %I64u as 2963521986 (a runtime format defect
      would have compiled clean and shown garbage here - that is WHY inspection alone was
      rejected for this row);
  (5) the gate returned BEFORE any CTrade call - nothing was sent, no broker contact;
  (6) logged at WARN, as every refusal path must be.
  UNDER b41 THIS IDENTICAL CALL WOULD HAVE PRINTED "Market close FAILED ... (retcode NNNNN:
  ...)" carrying a number belonging to some EARLIER order. That is the whole defect, and
  this line is the proof it is fixed.
  INCIDENTAL CORROBORATION: "Reconcile complete: FLAT" logged immediately before, so the
  probe ran against a genuinely absent position - no ambiguity about why the select failed.

REVERT PROVEN BYTE-EXACT, SAME SESSION:
  sha256_16 9209dbe131c9d651 / 5112 lines - IDENTICAL to the pre-probe b42.
  `grep -ci` for "temporary diagnostic" / "remove before any seal" / "A-1 PROBE" returns 0.
  NOTE ON METHOD: the revert is proven by the SHA, NOT by an empty `git diff` - b42 is
  uncommitted, so git diff compares against b41 and would be misleading here. The
  2026-08-19 quote-probe precedent used git diff because that build WAS committed.

THE THREE-LAYER PROBE GUARD IS NOW PROVEN END TO END, NOT JUST DESIGNED:
  The check_hygiene hook REFUSED the probe build (exit 2) naming both markers and pointing
  at this banner; the override was deliberate and recorded; the banner was flipped to
  PROBE IN TREE for the duration; the hook PASSES (exit 0) on the reverted file. The wall
  caught a REAL probe, not only the synthetic fixture it was tested against.
  HONEST NOTE ON THE TESTING: the first attempt to test the hook reported a FALSE PASS -
  the harness fed invalid JSON (printf backslash escaping), the hook's parse failed, the
  file path came back empty and it exited 0 early. That was the TEST HARNESS, not the hook.
  Retested by feeding real JSON from a file, both directions. Recorded because a wall that
  silently does not fire is precisely the failure being guarded against, and it nearly
  passed unnoticed.

CORRECTION ON THE RECORD: earlier this session a "free A-1 route" was suggested - manually
  closing a tracked level so TP4's gate would fire on real code with no probe. THAT DOES
  NOT WORK and was withdrawn before any time was spent on it. CheckSequenceLiveness runs at
  OnTick 5062, BEFORE EnforceExits at 5069, in the SAME tick: a manually closed ticket is
  pruned from g_state and never reaches the modify gate. It produces "Liveness: ... closed
  externally", not "NO ORDER SENT". A-1 was therefore strictly a probe row, as QQ1 assumed.

b42 DISPOSITION AFTER THIS:
  CLOSED: A-1 (live), A-3/A-4/A-5/A-6 (inspection + filtered diff, at build),
          B-1/B-3 (inspection), C-1/C-2/C-4 (Gate Zero init), C-3 (inspection),
          D-1/D-2/D-5/D-6 (inspection + filtered diff + hygiene).
  STILL OPEN, both needing ORDINARY running rather than a staged test:
    A-2  a GENUINE broker rejection still prints its OWN true retcode. This broker throws
         10018 (market closed) at rollover - it will present itself.
    B-2  a GENUINE 10036 race still returns true and logs INFO (discriminator, not blanket
         suppression).
  NEITHER needs a special run. Deploy b42 and they close from normal operation.
  WATCH ITEM: an elevated count of "NO ORDER SENT" lines would mean the race is more common
  than the single 2026-09-22 observation suggests - information E9-Q4 needs.

## b42 GATE ZERO PASSED ON GENUINELY CLEAN b42 - 2026-10-02 13:14:52
XAUUSD.s H4, symbol XAUUSDS, magic 715358. Compiled by Jeff from the LIVE runtime path.
EVIDENCE: "=== TRTM b42 init ===" / lock acquired / self-test PASS / "Reconcile complete:
FLAT" / "Account margin mode: HEDGING" / stops level 50 pts / "Init complete - b42".
TWO ABSENCES CARRY THE PROOF, and both were PRESENT 5 minutes earlier at 13:09:14:
  (1) NO "A-1 PROBE" lines -> the probe is gone from the compiled binary;
  (2) NO AutoTrading-OFF WARN -> AutoTrading is ON for this run.
RUNTIME VERIFIED BYTE-IDENTICAL AFTER THE RECOMPILE: the FA_EA copy hashes
  9209dbe131c9d651 / 5112 - the same as the repo - with 0 probe markers, .ex5 stamped
  13:14. Repo and the REAL runtime are aligned on clean b42 for the first time.
C-1 / C-2 re-confirmed on a THIRD instance (XAUUSDS 715358, after USDCADS 708972 and the
  AUDNZDS deduction). HEDGING on every account tested.

## *** THE PROBE THAT ALMOST SHIPPED - 2026-10-02. READ THIS. ***
WHAT HAPPENED: at 13:09:14 an init logged all three A-1 PROBE lines under build b42, eight
days after the probe was supposedly reverted. The repo was clean the whole time
(9209dbe131c9d651, 0 markers - verified). The probe survived in a copy nobody was watching.
ROOT CAUSE: A SECOND TERMINAL. Jeff compiles and runs from
  Terminal\55DBD2FC8CD1E66E27FFA0EC4DDFAAEB\MQL5\Experts\FA_EA\TRTM.mq5
but CLAUDE.md section 0 named
  Terminal\D0E8209F77C8CF37AD8BF550E51FF075\MQL5\Experts\TRTM.mq5
as "the MT5 runtime copy". That second file is b41 from Aug 19 and is NOT what runs. On
2026-09-24 the probe source was copied into the FA_EA folder and compiled there; the repo
revert never touched it, and today's F7 recompiled the probe.
CONSEQUENCE FOR THE RESUME PROTOCOL: every alignment check this session hashed a file
nobody uses and reported "runtime b41, expected" - technically true of that copy, and
completely blind to the live one. CLAUDE.md section 0 CORRECTED 2026-10-02: the live path
is named, both stale copies are named as stale, and the protocol now ALSO greps the runtime
copy for the probe markers. A 4th terminal appearing means ASK, never guess.

WHY THE THREE-LAYER PROBE GUARD DID NOT CATCH IT - STATED PLAINLY, NOT EXCUSED:
  The check_hygiene hook fires only on writes Claude makes, inside the repo. The STATE.md
  banner and the section 0 step both describe the REPO. None of the three layers could see
  a copy in a terminal tree Claude did not know existed - and the MT5 boundary (correctly)
  forbids Claude writing there, so Claude could not have cleaned it either.
  THE GUARD IS NOT BROKEN. ITS SCOPE WAS NARROWER THAN CLAIMED. The claim on 2026-09-24
  that this "cannot be forgotten" was OVERSTATED and is withdrawn. What is true: the guard
  covers the repo completely, and as of today the resume protocol covers the live runtime too.
  The 13:09:14 init is what caught this - the EA's own logging, not the guard.
LESSON FOR THE LEDGER: a revert is only as wide as the set of copies you know about. Hash
  the file that RUNS, and grep it for probe markers, not just the one a doc names.

STILL OPEN - A-2 and B-2 (Gate 4 completion). UNCHANGED by today:
  A-2  a GENUINE broker rejection under b42 prints its OWN true retcode. The b41 run on
       2026-09-28 10:16 produced exactly this shape on XAUUSDS (ten consecutive
       "PositionModify FAILED ... retcode 10027: auto trading disabled by client - fail #N"),
       which proves the path is alive and correct on this broker - but it was b41, so it
       does NOT close the row. Easiest deliberate trigger under b42: with a sequence live,
       toggle AutoTrading OFF ~10s, let it fail a few times, toggle back ON (expect the
       fail ladder then "Exit modification recovered after N failure(s)").
  B-2  a GENUINE 10036 race still returns true and logs INFO "broker exit filled first".
       Cannot be summoned; needs a broker TP/SL fill in the same instant as an EA close.
       Standing recommendation: close on inspection if no natural race appears before seal
       (text and disposition provably unchanged by filtered diff; the branch is now only
       REACHABLE when the precondition held). The b41 matrix closed A-6 the same way.

## b42 A-2 + D-3 CLOSED ON LIVE EVIDENCE 2026-10-02
EVIDENCE FILE: tests/2026.10.02 132150.229.txt - XAUUSD.s M5, symbol XAUUSDS, magic 715358,
ticket 887205930, 1 level / 0.01 lots, InpStopLossPts = 0 (no SL this sequence, deliberate).
METHOD: AutoTrading disabled 13:21:54, TP edited (ADOPTED 4192.44), then TP DELETED at
13:26:04 to force a modify, AutoTrading re-enabled 13:26:19.440.

A-2 PASS - a GENUINE broker rejection prints its OWN true retcode. VERBATIM, x4:
  "CTrade::OrderSend: modify position #887205930 XAUUSD.s (sl: 0.00, tp: 4192.44)
   [auto trading disabled by client]"
  "PositionModify FAILED on ticket 887205930 (retcode 10027: auto trading disabled by
   client) - fail #1, retrying in 5s"
  BETTER EVIDENCE THAN THE ROW ASKED FOR: CTrade's OWN OrderSend line is interleaved, so the
  send is PROVEN to have reached OrderSend rather than inferred. 10027 is therefore this
  call's own retcode by construction - it cannot be a stale value from a prior order,
  because this call wrote m_result itself.
  THIS IS THE ROW THAT PROVES B IS NOT D: b42 preserves useful retcodes instead of
  discarding them. The 10027 and its description survive the build unchanged.

D-3 PASS (the Gate-3 working assumption, now evidenced not assumed):
  fail #1 -> #2 -> #3 -> #4, MONOTONIC, exactly ONE increment per genuine broker rejection.
  No skips, no double counts, nothing polluted the counter.
  "Exit modification recovered after 4 failure(s)" at 13:26:24.189 - the counter read
  EXACTLY 4, matching the four rejections. The >= 10 Alert correctly never armed.
  => g_modifyFails still means "the BROKER rejected us", which is what D-3 protects.

BACKOFF PROVEN BY TIMESTAMPS (recomputed here):
  13:26:04.480 -> 08.990 = 4.510s
  13:26:08.990 -> 13.991 = 5.001s
  13:26:13.991 -> 18.983 = 4.992s
  g_nextModifyTry = TimeCurrent() + 5 holding at ~5s per pass, as sealed.

RECOVERY SEQUENCE CORRECT, AND IT PROVES b24 OWNERSHIP SURVIVED:
  AutoTrading enabled 13:26:19.440 -> next pass 13:26:23.980 logs the removal WARN once more
  -> "Exits applied to ticket 887205930: TP 4192.44 SL none" at .189.
  THE RESTORED VALUE IS 4192.44 (the ADOPTED MANUAL TP), NOT the computed 4191.17. Manual
  ownership survived four failed passes AND the recovery. b24's contract is intact under b42.

WHY THE FIRST TWO ATTEMPTS PRODUCED NO LADDER - RECORDED SO IT IS NOT RE-DERIVED:
  (1) AutoTrading off with a STEADY-STATE sequence logs NOTHING. EnforceExits is idempotent
      (1871): broker already holds the wanted TP and wants no SL, so PositionModify is never
      called, so there is no rejection to report. That is D-4 working, and it is why b42 adds
      zero modify traffic.
  (2) EDITING the TP to a new non-zero value does NOT force a modify either - the b24 Stage 8
      classifier ADOPTS it ("Manual TP 4192.44 ADOPTED (was 4191.17)"), so want == broker and
      idempotence short-circuits again. Adoption is the DESIGNED behaviour for a non-zero edit.
  (3) Only a REMOVAL forces the modify: wantTP = (tp > 0 && placeable) ? tp : curTP (1902),
      so curTP = 0 != wantTP, idempotence fails, PositionModify fires. Removals are never
      adopted (1920). THE LEVER FOR ANY FUTURE RETCODE TEST IS A TP DELETION, NOT AN EDIT.

ACCEPTED COSMETIC, RECORDED NOT FIXED (CLAUDE.md section 4 / mql5-traps observability rule):
  the "Manual TP REMOVAL ... reverted to 4192.44" WARN repeats on EVERY retry pass (5x here).
  Each instance is TRUTHFUL - the broker genuinely still shows TP 0 because every revert
  failed - but it is noise during a failure episode. Not churned into a verification build.
  Candidate for a one-shot-per-episode throttle in a later build if it ever annoys.

ENVIRONMENT NOTE: a second EA (TradingToolkit TK-B001) is attached to the same chart. It does
  not share TRTM's magic so it cannot affect tracking, but it is the first other candidate if
  an unexplained position change ever appears on XAUUSD.s.

b42 DISPOSITION NOW - ONE ROW LEFT:
  CLOSED ON LIVE EVIDENCE: A-1 (09-24 probe), A-2 + D-3 (today), C-1/C-2/C-4 (Gate Zero).
  CLOSED ON INSPECTION + FILTERED DIFF: A-3, A-4, A-5, A-6, B-1, B-3, C-3, D-1, D-2, D-4
    (D-4 also corroborated live today - the silent steady-state passes), D-5, D-6.
  STILL OPEN: B-2 only - a GENUINE 10036 race still returns true and logs INFO "broker exit
    filled first". Cannot be summoned; needs a broker TP/SL fill in the same instant as an EA
    close. STANDING RECOMMENDATION: close on inspection if no natural race appears before
    seal (text and disposition provably unchanged by filtered diff, and the branch is now
    only REACHABLE when the precondition held - which is the B-1 improvement). The b41 matrix
    closed A-6 the same way and recorded it honestly as inspection-closed.

## b42 B-2 CLOSED ON INSPECTION 2026-10-02 (Jeff's call) - RECORDED HONESTLY AS SUCH
B-2 asks: a GENUINE 10036 benign race still returns true and logs INFO, i.e. the fix is a
discriminator and not a blanket suppression. It is a MUST-NOT row - it proves b42 did not
BREAK a working path - and it cannot be summoned (it needs a broker TP/SL fill in the same
instant as an EA close). Jeff elected inspection closure rather than waiting indefinitely.

THE TWO THINGS INSPECTION HAD TO PROVE, AND THE PROOF:

(1) THE 10036 BRANCHES ARE UNCHANGED. Verified by DIFF against the committed b41, not by
    reading: `diff` of every line matching "ResultRetcode() == 10036 | broker exit filled
    first | benign race" between `git show HEAD:src/TRTM.mq5` (b41) and the b42 working file
    produced NO OUTPUT. BYTE-IDENTICAL at both sites (CloseLegAtMarket 1543-1546,
    SliceLegAtMarket 1603-1606). The test, the INFO text and the `return true` are the sealed
    b20 behaviour, untouched.

(2) A NO-SEND CANNOT REACH THEM. Structural, by line order in CloseLegAtMarket:
      1536  if(!TradeTargetLive(ticket))
      1539     return false;            <- no-send exits HERE
      1541  if(!g_trade.PositionClose(ticket))
      1543     if(ResultRetcode() == 10036)   <- unreachable from a no-send
    Same shape at the slice site. So the ONLY way to reach the benign-race branch is a real
    OrderSend that the broker answered 10036 - which is exactly what B-2 asserts must still
    work, and exactly what B-1 improved (a STALE 10036 can no longer fake a successful close).

WHY INSPECTION IS SUFFICIENT HERE AND WAS NOT FOR A-1 - the distinction matters:
  A-1 was a NEW log line with a NEW StringFormat and a %I64u. A malformed format string
  compiles clean and produces garbage at RUNTIME; Gate Zero would not catch it. That residual
  risk is why A-1 got a probe build and live evidence.
  B-2 is the OPPOSITE: no new code at all. The claim is "this existing, sealed, previously
  exercised branch is unchanged and still reachable only by the real thing" - and a diff plus
  line order answers that completely. There is no runtime-only failure mode left to hide.

RESIDUAL, STATED PLAINLY: no b42 run has yet OBSERVED a genuine 10036. If one occurs it
  should log "broker exit filled first (10036) - benign race, liveness attributes it" at INFO
  and the caller should treat the leg as closed. If it ever logs anything else, that is a
  FINDING against this closure and B-2 reopens. Worth watching for, not worth blocking on.

## *** b42 SEALED BY JEFF 2026-10-02 *** E9-Q3 RETCODE VALIDITY. GATE 6 CLOSED.
IDENTITY: 9209dbe131c9d651 / 5112 lines. Repo, manifest and LIVE runtime all aligned.
ALL SIX GATES CLEARED IN ORDER:
  Gate 1  E9-Q3-D1 locked 2026-09-24 (Option B + init margin-mode probe), rejected
          alternatives A/C/D recorded with reasons.
  Gate 2  docs/Q3_MATRIX.md SEALED rev 1 2026-09-24. 18 rows, 12 of them must-NOT.
  Gate 3  docs/Q3_PLAN_2026-09-24_gate3.md CONFIRMED. Six touch points.
  Gate 0  PASSED twice - 2026-09-24 08:48 (USDCADS) and, on GENUINELY clean b42 after the
          probe incident, 2026-10-02 13:14:52 (XAUUSDS).
  Gate 4  COMPLETE. Live: A-1, A-2, D-3, C-1, C-2, C-4. Inspection + filtered diff: A-3,
          A-4, A-5, A-6, B-1, B-2, B-3, C-3, D-1, D-2, D-4, D-5, D-6.
  Gate 6  SEALED on Jeff's explicit word 2026-10-02.
DELTA: +49 lines (5063 -> 5112). NO new input, NO new global, NO new persisted field, state
  schema UNCHANGED at 5. Exactly ONE deletion in the whole diff: the build tag.
HYGIENE: 5112 CRLF pairs, 0 bare LF, 0 non-ASCII, brace delta -1 (baseline-preserved),
  paren 0, bracket 0.

WHAT b42 ACTUALLY CHANGES, IN ONE LINE: g_trade.Result*() is now read ONLY when CTrade
  actually reached OrderSend. Three sites gated (CloseLegAtMarket, SliceLegAtMarket, the
  exits-loop modify). A no-send says "NO ORDER SENT" and prints NO retcode.
THE ONE BEHAVIOURAL DELTA: a STALE 10036 can no longer fake a successful close. Before b42 a
  10036 left in m_result by an earlier race could make a REAL close failure return TRUE - and
  for CloseLegAtMarket that return feeds FireGroupClose's X-2 abort, so a tier could proceed
  to the anchor believing a profitable leg was banked. It can only turn a wrong TRUE into a
  correct FALSE, never the reverse. CLAUDE.md section 7 silent path, closed.

ROOT CAUSE THIS BUILD FIXED (for the cold reader): on 2026-09-22 09:25:18 a Tier 3 slice that
  NEVER SENT logged "Partial close FAILED ... (retcode 10009: done)". 10009 is DONE - success.
  It was the retcode of the PRECEDING successful L8 close, still sitting in m_result because
  CTrade's PositionClosePartial returns false at !PositionSelectByTicket BEFORE its own
  ClearStructures(). The arithmetic proved the slice never happened: 0.56 - 0.08 - 0.09 = 0.39
  and the log read 0.39, not the 0.37 a completed slice would have left.

PRIOR SEALED BUILD: b41 (d2354c4c1269874e / 5063, 2026-08-19).
E9 REMAINS OPEN with: Q1 stale-quote guard, Q2 false-flat reconcile (a REAL unmanaged-position
  defect, evidenced 2026-09-18), Q4 slice-selection race (why the anchor became unselectable -
  b42 NAMES the event, it does not explain or retry it), K-4 + O6, M4, M2, O3, O4, O5, O2e,
  W-7, P6. See the live-findings block for Q2/Q4 provenance.

## LOCKED DECISION E9-Q2-D1 (record management, Jeff's call 2026-10-02): DIRECTIONAL RECORD
## MANAGEMENT INSIDE THE EXISTING STATE FILE. Jeff's own design, refined against the code.

THE RULE, IN JEFF'S WORDS: deletion goes MT5 -> file; reconciliation goes file -> MT5.
  A ticket leaves the record ONLY when MT5 affirmatively states it is gone.
  A ticket is restored by proposing it FROM the file and having MT5 CONFIRM it by ticket.
WHY THAT ASYMMETRY IS THE WHOLE FIX: the 2026-09-18 failure went file -> "broker is flat"
  and then DELETED. That is deletion driven by an ABSENCE. Under this rule an absence can
  never delete anything.

MECHANISM. At init, for each ticket the file claims, reconcile asks TWO INDEPENDENT questions:
    (1) PositionSelectByTicket  - is it in the position list?
    (2) HistorySelectByPosition - does it have a CLOSING DEAL?
  select OK              -> ALIVE   -> restore to the sequence
  select FAIL + deal     -> CLOSED  -> delete from the record, log the reason (TP/SL/SO/manual)
  select FAIL + NO deal  -> UNKNOWN -> KEEP THE RECORD, WRITE NOTHING, one-shot WARN
  The third row IS 2026-09-18. THE KEY TECHNICAL FACT: HistorySelectByPosition is a DIFFERENT
  DATA SOURCE from PositionsTotal() and they fail INDEPENDENTLY. An unpopulated position cache
  says NOTHING about history. History is therefore the affirmative evidence that separates
  "closed" from "I cannot see it yet" - the distinction the EA collapsed on 09-18.

THE 90-DAY UNKNOWN EXPIRY (Jeff's call): an UNKNOWN record is deleted once it is older than
  90 days, AGED FROM THE FILE'S EXISTING lastSaved FIELD - NO new per-ticket timestamp, NO
  schema bump, schema STAYS AT 5.
  WHY lastSaved IS THE RIGHT CLOCK: it refreshes on every write, so a record holding a LIVE
  sequence never ages - correct, nothing should expire while the EA is actively managing it.
  A record untouched for 90 days is STRANDED by definition, which is exactly the case the
  expiry exists to clean.
  ACCEPTED BEHAVIOUR DIFFERENCE, ON THE RECORD: if a sequence has live tickets AND an UNKNOWN
  one, the UNKNOWN never ages out because the live siblings keep the file fresh. Jeff and I
  agree this is DESIRABLE, not a shortcut - an unknown ticket alongside live siblings is the
  case most deserving of a standing WARN rather than silent deletion.

SCOPE IS ONE SITE. All StateReset/StateSave sites were enumerated and classified:
    744  AdoptPosition      - builds a record after an adoption.      SAFE, untouched.
    991  CheckSequenceLiveness - per-ticket, MT5 -> file, already uses ClosingDealReason.
         SAFE, untouched - AND IT IS THE MODEL FOR THIS FIX. It has never misfired.
    3463 RegisterButtonL1   - builds a record after a registration.   SAFE, untouched.
    3060 Reconcile flat branch - StateReset + StateSave on live.levelCount == 0 at init.
         *** THIS IS THE DEFECT. ONE LINE IS THE WHOLE BUG. ***

FIXES: E9-Q2 completely. E9-M4's OVERWRITE case completely.
DOES NOT FIX - A DOCUMENTED DESIGN LIMIT, NOT A GAP: E9-M4's true file-LOSS case. If the
  state file is deleted, or the terminal/data folder changes, a magic-0 adopted position has
  NO magic (invisible to RebuildLiveMap), NO reliable tag (see the C rejection), and NO
  record. IT IS UNRECOVERABLE IN CODE. This is to be DOCUMENTED, never pretended away.
  CORRECTION ON THE RECORD: an earlier framing this session called Q2 and M4 "the same defect
  at different widths". WRONG. Q2 is fixable; M4's file-loss case is a design limit. Said
  plainly so the next reader does not expect M4 to close.

REJECTED (D) write our magic onto the adopted position at adoption time: NOT AVAILABLE.
  MT5 CANNOT MODIFY POSITION_MAGIC - stated in the source header at TRTM.mq5 636 and the
  reason adopted L1s stay magic-0 forever. Verified before proposing, not assumed.
REJECTED (C) re-derive adoption from the comment tag at reconcile (STATE.md's own candidate
  (b), and MY recommendation until Jeff refuted it): UNSAFE, not merely incomplete.
  JEFF'S OBJECTION, CONFIRMED IN CODE ON BOTH COUNTS:
    (i)  a MOBILE adoption never had a tag. AdoptPosition records adoptedL1 + the ticket but
         stores NOTHING distinguishing tagged from untagged - the `untagged` flag only reaches
         the log line and the Alert. There is nothing to match on.
    (ii) FormBasketGroup picks the LOWEST LEVEL as anchor with NO magic check, so an adopted
         L1 is ALWAYS the Tier 3 slice anchor while it lives - and K-4 blanks the surviving
         anchor's comment (Run-H-proven; ticket 2942227144 kept its ticket across two slices
         on 09-10/09-11 while losing its comment entirely, visible in the 09-23 O2b WARN).
    THE COMPOUND FAILURE THAT KILLS IT: a BLANKED tagged adoption becomes indistinguishable
    from an untagged one, so C would fall through to the untagged fallback - which adopts THE
    OLDEST magic-0 position, not necessarily the right one. That is a WRONG-POSITION ADOPTION
    ON A MONEY PATH, and it would fail silently. C is withdrawn.
REJECTED (A) simply decline to write on an unconfirmed read: strictly WEAKER than the locked
  option. A declines to decide; the locked option DECIDES CORRECTLY using history. A was my
  recommendation when the goal was an urgent hotfix; Jeff chose a permanent fix instead, which
  is the better call and makes A redundant.
REJECTED per-ticket unknownSince[] array with schema 5 -> 6: the bump costs what it is meant
  to protect. StateLoad DISCARDS the file on a schema mismatch (610), destroying the adoptedL1
  record - THE EXACT DEFECT UNDER REPAIR. b41 absorbed that with deploy-on-flat (b41-C1) for
  ONE instance; there are now EIGHT live instances, so it would mean eight flat-sequence
  windows or eight discards. Precision not worth that.
REJECTED aging from the ticket's own POSITION_TIME: unavailable by construction - if the
  position cannot be selected, its open time cannot be read.

TICKET NUMBER IS THE ONLY DURABLE IDENTITY, and the state file already stores it. A slice
  preserves the ticket while destroying the comment (evidence above). The fix therefore is
  NOT "find a better identity" but "STOP DESTROYING THE RECORD THAT HOLDS THE TICKET".

## b43 BUILT 2026-10-02 - E9-Q2 DIRECTIONAL RECORD MANAGEMENT. GATE ZERO NOT RUN.
IDENTITY: 88fa5ce0cbea7920 / 5210 lines (+98 from b42's 5112: 58 code, 47 comment).
GATES CLEARED: Gate 1 (E9-Q2-D1 locked 2026-10-02), Gate 2 (docs/Q2_MATRIX.md SEALED rev 1,
  22 rows, 16 must-NOT, QQ1 resolved in-matrix), Gate 3 (docs/Q2_PLAN_2026-10-02_gate3.md
  CONFIRMED). NEXT: Gate Zero (Jeff compiles), then Gate 4, then seal on Jeff's word.

THE SIX TOUCH POINTS AS BUILT:
  TP5  173  NEW CONSTANT TRTM_UNKNOWN_MAX_AGE_SEC = 7776000 (90 days). A #define, not an
            input (B-4). Comment explains WHY it ages from lastSaved and not a new field.
  TP1  937  ClosingDealReason CONTRACT WIDENED. Two of its three `return 0` sites become
            `return -1`:
              history unavailable      -> -1  NO EVIDENCE
              no DEAL_ENTRY_OUT found  -> -1  NO EVIDENCE
              default (deal EXISTS)    ->  0  GENUINELY CLOSED (manual) - still deletes
            The header comment was rewritten: the old one said "0 unknown/manual", which
            CONFLATED the two opposite meanings and WAS the defect. A comment that lies is
            worse than none (b40's lesson).
  TP2  969  NEW HELPER TicketConfirmedClosed(ticket, reason, closePx) -> bool. The ONE place
            that answers "has MT5 AFFIRMED this ticket is gone?". Returns true only when a
            closing deal exists. VERIFIED AFTER THE BUILD: ClosingDealReason is now called
            from NOWHERE ELSE - all three consumers go through this helper, so no path can
            read -1 as a close (A-6, and the E9-P6 anti-duplication lesson).
  TP3  997  CheckSequenceLiveness - the UNKNOWN gate. On -1 the ticket is KEPT, the arrays
            are NOT shifted, nothing is saved, and a ONE-SHOT-per-ticket WARN fires via the
            existing AlreadyLogged registry (C-2 - liveness runs every tick; unthrottled
            would flood). WITHOUT THIS SITE THE RECONCILE FIX IS DEFEATED IN ONE TICK.
  TP4a 3095 Reconcile's adoptedL1 restore branch - THE FIRST LINE OF THE 09-18 LOG. It used
            to assert "no longer exists - closed while EA was offline" purely because the
            select failed. Now classifies first and names TP/SL/stop-out when a deal exists.
  TP4b 3118 Reconcile FLAT BRANCH - *** THE 09-18 SITE. *** Classifies EVERY ticket the file
            claims before writing. Any UNKNOWN -> keep the record, carry it into g_state,
            RETURN WITHOUT StateReset OR StateSave. All CONFIRMED -> genuine flat, resets
            exactly as before.
  TP6  51   TRTM_BUILD "b42" -> "b43".

A-5 VERIFIED BY INSPECTION AFTER THE BUILD - THE ONE WAY THIS COULD HAVE BROKEN SOMETHING:
  a genuine flat still falls through to StateReset -> g_state.lastCloseTime = lastClose ->
  StateSave, byte-unchanged. The stale-tag gate anchor survives. Had this regressed, a stale
  tagged L1 would silently become adoptable again - which is why A-5 is a must-NOT row with
  its own live-evidence requirement rather than an inspection row.
  ALSO VERIFIED: the `if(haveFile && file.levelCount > 0)` guard is unchanged, so a genuinely
  first run (no file) or a flat marker with levelCount 0 skips the entire new block. And the
  B-1 expired branch deliberately FALLS THROUGH to the same reset - correct, an expired
  UNKNOWN should be discarded.

DIFF DISCIPLINE - every deletion in the whole file, and why:
  TRTM_BUILD "b42"                             -> "b43"
  `return 0;` x2                               -> `return -1;` (the no-evidence paths)
  `default: return 0;`                         -> same + comment (a REAL close, still deletes)
  `int reason = ClosingDealReason(...)`         -> the TicketConfirmedClosed gate
  "no longer exists - closed while EA was offline"      -> classified, NO false cause
  "broker is flat - sequence closed while EA was offline" -> classified, NO false cause
  THE LAST TWO STRINGS ARE THE POINT OF THE BUILD. They are the two lines that lied on 09-18.

HYGIENE (recomputed on the built file): 5210 lines, 0 bare LF, 0 non-ASCII, brace delta -1
  IDENTICAL to baseline, paren 0, bracket 0.
LINE-DELTA NOTE: plan estimated +74, build is +98. The 24-line overrun is COMMENT-weighted
  (47 of the 98 are comment) - provenance markers and the 09-18 explanation written into the
  source, the same pattern as b42's TP4. No unplanned code. Recorded so a later reader does
  not have to re-derive it.

WHAT b43 DOES NOT TOUCH (the UNCHANGED list, as built):
  - The three SAFE StateReset sites: AdoptPosition, liveness' genuine all-closed reset,
    RegisterButtonL1. (D-1)
  - b20 attribution text/levels for TP/SL/stop-out/EA-closed. Only the no-evidence branch
    changed. (D-2)
  - b39/F-2 orphan rebuild, FindUntrackedOurSeed, CheckOwnPendingFillWhenFlat. (D-3)
  - Every lastCloseTime write and the stale-tag gate. (D-4)
  - All 20 `if(!PositionSelectByTicket(...)) continue;` guards - a KEPT-but-unselectable
    record is INERT to ComputeTargets, FormBasketGroup, EnforceExits and the projections.
    This pre-existing defensiveness is what makes "keep the record" safe. (D-5)
  - StateToJson / StateLoad field lists; TRTM_STATE_SCHEMA stays 5; the self-test. (D-6)
  - ReconcileManualExits and b41's lastAppliedTP/SL discriminator. (D-7)
  - b42's TradeTargetLive and all three no-send gates. Q3 is sealed and untouched.
  - Adoption, the panel, the instance lock, all three tiers, every quote read.

RISK, STATED PLAINLY AND HIGHER THAN b42: this build changes what the EA DOES, not only what
  it says. b42 changed reason text and a branch's reachability; b43 changes WHETHER A RECORD
  IS DELETED. THE DIRECTION IS BENIGN - every change makes the EA delete LESS. A false UNKNOWN
  keeps a record that should have gone: a stale ticket, inert per D-5, surfaced by a WARN, and
  expired at 90 days. The failure it prevents is the opposite and far worse - a record deleted
  while the position is ALIVE, which cost five days of an unmanaged money path on 09-18.
  WATCH ITEM FOR THE RUN: the COUNT of UNKNOWN WARNs during normal running. If they appear on
  healthy restarts the classifier is too eager and something in the history read is unreliable
  on this broker. That would be a FINDING, not noise.

GATE 4 PLAN - what needs live evidence vs inspection:
  LIVE/FORCED: A-1 + B-1 + B-2 via the fabricated-ticket fixtures already staged at
    scratchpad/q2_fixtures/ (ticket 999999999; lastSaved at 0d / 89d / 91d). Jeff copies each
    over MQL5/Files/TRTM/state_XAUUSDS_715358.json on the FLAT XAUUSDS chart and re-inits.
    NO probe build, NO code change, nothing temporary in the source - this deliberately avoids
    the probe hazard that bit b42 (see the 2026-10-02 probe incident).
  LIVE: A-5 (a sequence genuinely closed at the broker, then a restart - expect the flat
    marker AND lastCloseTime set), A-2/D-2 (a real TP or SL close, attribution unchanged),
    A-3 (any normal restart over a live sequence).
  INSPECTION + FILTERED DIFF: A-4, A-6, B-3, B-4, C-1, C-3, C-4, D-1..D-8.
  OPTIONAL BEFORE/AFTER, Jeff's call: running the A-1 fixture against SEALED b42 FIRST would
    reproduce the defect on the record for contrast. One extra init, not required by any row.

## *** b43 GATE 4 FAIL 2026-10-03 - FOUND BY JEFF ON THE FIRST FIXTURE RUN ***
## A-1's CORE ASSERTION PASSED. A SECOND DEFECT, MINE, WAS EXPOSED BY THE SAME RUN.

JEFF'S OBSERVATION, VERBATIM: "I'm not sure if it's seeing the 999999 ticket". He was right,
and chasing it found a real defect that the row itself would not have caught.

WHAT PASSED - A-1's substance, on evidence (tests/ the 2026-10-03 00:13:45 + 00:17:38 inits):
  "Reconcile: file claims 1 level(s) and the broker reads EMPTY, but 1 ticket(s) #0 have NO
   closing deal in history - MT5 has NOT confirmed they closed. The record is KEPT and
   NOTHING is written (E9-Q2 A-1). No cause is asserted. Record age 0 of 90 days."
  NO "Reconcile complete: FLAT". NO "closed while EA was offline". The reconcile path did
  exactly what the matrix demands, on BOTH inits. Under b42 that fixture would have been
  wiped on the spot. The CLASSIFIER AND THE RECONCILE KEEP-PATH ARE PROVEN CORRECT.

WHAT FAILED - the ticket printed as #0, and the FIXTURE FILE ON DISK WAS REWRITTEN TO
  {"tickets":[0],"levels":[0], ... "lastSaved":1790968657}
  The fixture as generated and VALIDATED held tickets:[999999999], levels:[1]. The parser was
  cleared of blame by emulating JsonGetArray against the exact fixture bytes: it returns
  (true, [999999999]). The file the EA read on the SECOND init was already corrupt, written
  by the FIRST instance.

ROOT CAUSE - MINE, AND IT IS A DESIGN ERROR NOT A TYPO:
  The keep path does `g_state = file; return;` (3145). That leaves g_state.levelCount = 1
  holding a ticket the EA has just decided is UNKNOWN. The EA therefore treats an
  UNCONFIRMED record as a LIVE SEQUENCE:
    (1) OnDeinit runs `if(g_state.levelCount > 0) StateSave(g_state);` and logs "state saved
        (sequence alive)" - SO THE NEXT DEINIT REWRITES THE FILE. The matrix row says
        "NOTHING is written"; OnDeinit violates that one deinit later.
    (2) the whole OnTick engine chain runs against it every tick;
    (3) liveness re-evaluates it forever - visible at 00:13:45.103 as
        "Liveness: L0 ticket 0 is NOT selectable and has NO closing deal..."
  THE L0 IN THAT LINE IS ITS OWN HAZARD: level 0 is exactly what b39's L-3 rule forbids,
  because FormBasketGroup picks the LOWEST level as anchor and a level-0 entry would seize
  the Tier 3 anchor. The corruption propagates into anchor selection.

HONESTY NOTE ON THE DIAGNOSIS: I could not pin the exact statement that zeroed the arrays
  while leaving levelCount at 1 - `g_state = file` is a struct copy, StateToJson writes
  tickets[i]/levels[i] for i < levelCount, and scope is valid at the assignment, so the
  round-trip SHOULD have preserved 999999999. The decisive first-init evidence was
  overwritten before capture. I stopped drilling because OPTION A REMOVES THE WRITE
  ENTIRELY, which makes the question moot rather than unanswered. If the zeroing mechanism
  matters later, the reproduction is: fresh fixture, ONE init, capture, then read the file
  BEFORE any deinit.

LOCKED DECISION E9-Q2-D2 (keep-path semantics, Jeff's call 2026-10-03): OPTION A - AN
  UNKNOWN RECORD IS NEVER LOADED INTO g_state.
  "Keep the record" means PRESERVE THE FILE UNTOUCHED - it does NOT mean resurrect the
  record as a live sequence. On the UNKNOWN path reconcile logs, leaves the file alone, and
  leaves g_state FLAT. The record survives ON DISK for a later reconcile, and the EA does
  not pretend to manage a ticket it cannot see.
  CONSEQUENCE, ACCEPTED: OnTick's flat-state paths then run (CheckOwnPendingFillWhenFlat,
  TryAdopt). That is CORRECT - the EA genuinely has no confirmed sequence. b39/F-2 still
  re-adopts any magic-owned orphan, which is the self-heal path that saved the eight levels
  on 2026-09-21.
  ALSO REQUIRED: OnDeinit must not write a flat g_state over a kept record. With g_state
  flat its `levelCount > 0` guard is already false, so it writes nothing - but the plan must
  VERIFY that rather than assume it, because that guard is the thing that corrupted the
  fixture.
  REJECTED (B) load it but mark it inert with a new flag: needs schema 5 -> 6, which Gate 1
  already rejected on the grounds that a schema bump DISCARDS the file and destroys the very
  adoptedL1 record under repair - with eight live instances that is eight deploy windows.

MATRIX CONSEQUENCE: this is a Gate 4 FAIL, so per CLAUDE.md it becomes ROWS, not a silent
  fix. Jeff must re-open the Q2 matrix seal to add them. Proposed:
    A-7  MUST-NOT: an UNKNOWN record is NEVER loaded into g_state. After an UNKNOWN keep,
         g_state.levelCount == 0 and the EA reports itself flat.
    A-8  MUST-NOT: OnDeinit writes NOTHING after an UNKNOWN keep. Evidence: the state file
         is byte-identical before and after a full init + deinit cycle on the A-1 fixture.
         THIS IS THE ROW THE 2026-10-03 RUN FAILED.
    A-9  MUST-NOT: no level-0 entry ever reaches g_state (b39 L-3 holds). Evidence: no
         "L0 ticket" line in any log.
  FIXTURE PROCEDURE AMENDED: read the state file BEFORE any deinit, and restore/delete it
  between tests - a corrupt fixture silently invalidates the next run (it is what produced
  the #0 that Jeff spotted).

## b44 GATE ZERO PASSED + A-1 / A-4 / A-7 / A-8 / A-9 CLOSED ON LIVE EVIDENCE 2026-10-03
XAUUSD.s M5, symbol XAUUSDS, magic 715358. Fixture: A1_fresh_unknown.json, ticket 999999999
(a number that NEVER existed, so unselectable AND no history = a faithful UNKNOWN),
adoptedL1 true, levels [1], age 0 of 90 days. NO probe build, NO code change, NO temporary
diagnostic - a test fixture only, which is why this avoided the b42 probe hazard entirely.

GATE ZERO: clean compile, "=== TRTM b44 init ===", self-test PASS.

A-1 PASS - 00:42:06.055, BOTH classifier lines fired, in order, naming the REAL ticket:
  "Reconcile: recorded adopted L1 ticket 999999999 is NOT selectable and has NO closing deal
   in history - MT5 has not confirmed it closed, so the record is KEPT (E9-Q2). No cause is
   asserted."                                                        <- TP4a, adoptedL1 branch
  "Reconcile: file claims 1 level(s) and the broker reads EMPTY, but 1 ticket(s) #999999999
   have NO closing deal in history - MT5 has NOT confirmed they closed. The record is KEPT
   and NOTHING is written (E9-Q2 A-1). No cause is asserted. Record age 0 of 90 days."
                                                                     <- TP4b, flat-branch
  Non-overlapping and both correct, as the plan predicted.

A-4 PASS (absence) - NO "Reconcile complete: FLAT" from the keep path.
C-1 PASS (absence) - NO "closed while EA was offline". No cause asserted anywhere.
A-9 PASS (absence) - NO "L0 ticket" line. The level-0 remnant that existed in the b43 run is
  gone; nothing level-0 ever reached g_state.

A-7 PASS - ON THE DASHBOARD, which is the only place this row is observable. The panel read
  "TRTM b44 / XAUUSDS", Direction: FLAT, and the ENTIRE LIVE SEQUENCE block "-" (Positions /
  lots, Floating PnL, Avg entry, TP, SL, Proj at TP/SL all empty). Entry buttons green and
  clickable, i.e. the EA correctly believes it has no confirmed sequence.
  UNDER b43 THIS PANEL WOULD HAVE SHOWN "BUY - L1" WITH A 0.01-LOT STRUCTURE. This is the
  D2 decision proven on screen: the UNKNOWN record was kept ON DISK and never loaded into
  g_state. CAPTURED BEFORE DETACHING - PanelDestroy() removes the only evidence for this row.

A-8 PASS - THE ROW b43 FAILED. State file sha256_16 across a FULL init + deinit cycle:
    fixture baseline   904eefc1bc4b15df
    after the init     904eefc1bc4b15df
    after the DEINIT   904eefc1bc4b15df   IDENTICAL
  tickets [999999999] and levels [1] intact; lastSaved never advanced from 1790967639.
  Deinit logged "Deinit (reason 1) - state clean (flat)" - the EXACT INVERSE of b43's
  "state saved (sequence alive)", which is the line that rewrote the fixture to [0].

b43 -> b44 COMPARISON ON THE SAME CORRUPT INPUT (the 00:35:31 b44 run, before the fixture
landed, is a free A/B against the 00:13:45 b43 run):
    behaviour                        b43        b44
    reconcile keep                   yes        yes
    "Liveness: L0 ticket 0"          PRESENT    ABSENT
    "Deinit - state saved (alive)"   PRESENT    ABSENT
  Both regressions are closed by the single D2 statement change.

## PROCESS FINDINGS FROM THIS RUN - BOTH COST A CYCLE, BOTH WORTH KEEPING
(1) THE FIXTURE COPY SILENTLY DID NOT LAND on the first b44 attempt (00:35:31). The EA read
    the OLD corrupt file and printed "#0" again. DIAGNOSED BY TIMESTAMP, not by guessing:
    the live file carried adoptionTime 1790931849 while the regenerated fixture carried
    1790967639 - different files, provably. THE EA MUST BE FULLY REMOVED (not just
    re-initialised) before overwriting the state file, and the copy MUST BE VERIFIED on disk
    before the run. A fixture that does not land invalidates the whole test silently.
(2) READ/HASH THE FILE BEFORE ANY DEINIT. The 2026-10-03 b43 run was invalidated because the
    deinit-save happened before the file was captured, so the decisive first-init evidence
    was destroyed. Hash BEFORE attach, after init, and after detach.
(3) Jeff should NOT be asked to run certutil by hand - Claude can READ the MT5 tree (only
    WRITING is denied by section 3a), so Claude hashes the file and Jeff only copies and
    attaches. Fewer steps, no transcription risk.

STILL OPEN ON b44:
  B-2 (85d UNKNOWN -> KEEP) and B-1 (95d UNKNOWN -> DELETE + expiry WARN). Fixtures already
    regenerated with FIVE-DAY margins either side of the 90-day bound, so a delayed run
    cannot flip a verdict. Same procedure: remove EA, copy, verify, attach, capture, detach.
  A-2 (a CONFIRMED closed ticket is still deleted and still names TP/SL/stop-out/manual),
    A-3 (a normal restart over a live sequence), A-5 (a GENUINE flat still writes the flat
    marker AND lastCloseTime - the stale-tag gate anchor; the one way b44 could introduce a
    NEW defect), D-2 (b20 attribution text unchanged on a real TP/SL close).
  INSPECTION: A-6, B-3, B-4, C-2, C-3, C-4 (C-4 already corroborated at b43 Gate Zero),
    D-1, D-3..D-8.

## b44 B-2 + B-1 + A-5 CLOSED ON LIVE EVIDENCE 2026-10-03 (same fixture method)
B-2 PASS (UNDER the bound, 00:53:41) - fixture age 85 days, 5 days inside the 90-day bound:
  "Reconcile: ... 1 ticket(s) #999999999 have NO closing deal in history ... The record is
   KEPT and NOTHING is written (E9-Q2 A-1). No cause is asserted. Record age 85 of 90 days."
  FILE UNTOUCHED ACROSS INIT + DEINIT: sha256_16 832fe07f6236aff2 both sides, tickets
  [999999999] / levels [1] intact, lastSaved never advanced. Deinit: "state clean (flat)".
  The age arithmetic is correct and the keep path holds right up to the bound.

B-1 PASS (PAST the bound, 00:58:46) - fixture age 95 days, 5 days past:
  "Reconcile: 1 claimed ticket(s) #999999999 are NOT selectable and have NO closing deal,
   and this record is 95 days old (bound 90) - EXPIRED, discarding it (E9-Q2 B-1)."
  "Reconcile complete: FLAT"
  FILE CORRECTLY CHANGED (the ONLY row where a change is the pass condition):
    b7032bb6e133e165 -> ff390d9df434b7f4
  Discard is COMPLETE: levelCount 0, tickets [], levels [], adoptedL1 false.
  NOTE the adoptedL1 WARN still fires first (TP4a classifies before TP4b decides) - correct
  and non-overlapping, same as A-1/B-2.

A-5 PASS, CLOSED BY THE SAME RUN - THE ROW THAT MATTERED MOST FOR REGRESSION RISK:
  after the B-1 discard the flat marker carries lastCloseTime = 1782759639, i.e. the expired
  record's OWN lastSaved, carried through by the UNCHANGED `if(lastClose < file.lastSaved)`
  logic. THE STALE-TAG GATE ANCHOR IS SET AND NON-ZERO.
  WHY THIS CLOSES A-5: the expiry path falls through to the SAME StateReset ->
  lastCloseTime = lastClose -> StateSave sequence a genuine all-confirmed-closed flat uses.
  Exercising the expiry therefore exercises A-5's code verbatim. Had this regressed,
  lastCloseTime would be 0 and all three stale-tag gates (`lastCloseTime > 0 && ...`) would
  STAND DOWN, making every tagged magic-0 position adoptable including stale ones. That was
  named at Gate 3 as the one way b44 could introduce a NEW defect; it did not.

b44 DISPOSITION NOW:
  LIVE EVIDENCE: A-1, A-4, A-5, A-7, A-8, A-9, B-1, B-2, C-1, plus C-4 (b43 Gate Zero).
  STILL OPEN, and these need a REAL SEQUENCE rather than a fixture:
    A-2  a CONFIRMED closed ticket is still DELETED and still names TP/SL/stop-out/manual.
    A-3  a normal restart over a LIVE sequence restores it exactly as before.
    D-2  b20 attribution text/levels unchanged on a real TP or SL close.
  INSPECTION + FILTERED DIFF: A-6, B-3, B-4, C-2, C-3, D-1, D-3..D-8.

## b44 A-2 + A-3 + D-2 CLOSED ON A REAL SEQUENCE 2026-10-03 (the rows a fixture cannot reach)
EVIDENCE: tests/2026.10.03 005846.362.txt - XAUUSD.s M5, XAUUSDS 715358, a REAL 0.01-lot BUY
opened via the panel (ticket 890591787 @ 4141.51, deal 554930992). These three rows need a
genuine closing deal in history, which a fabricated ticket cannot produce.

A-3 PASS - restart over a LIVE sequence (01:02:21 deinit -> 01:02:28 init):
  "Deinit (reason 1) - state saved (sequence alive)"   <- CORRECT HERE, and this is the point
  "Reconcile: flags restored (trailOverride=F beOverride=F trailingActive=F beApplied=F)"
  "Structure: 1 level(s), 0.01 lots | projected at TP +3.00 | at SL n/a"
  "Reconcile complete: dir=BUY levels=1"
  Restored IDENTICALLY, and *** NO UNKNOWN WARN *** - the ticket was selectable so the new
  classifier correctly never fired. THAT ABSENCE IS THE ROW: b44's path does not intrude on
  healthy operation.
  INSTRUCTIVE CONTRAST: "state saved (sequence alive)" is CORRECT here and was the DEFECT at
  2026-10-03 00:13:45 under b43. Same line, opposite verdict - because here a live sequence
  genuinely exists. The fix was never about suppressing that line; it was about not reaching
  it with an unconfirmed record.

A-2 PASS - a CONFIRMED close is still DELETED (01:03:36.512, manual close in the Trade tab):
  "Liveness: L1 ticket 890591787 closed externally (manual/unknown) - removed from sequence"
  "Sequence fully closed - back to FLAT, overrides reset to input defaults, flat marker saved"
  THE TICKET WAS DELETED. History carried a real closing deal, so ClosingDealReason returned
  0 (a REAL close) and NOT -1, and TicketConfirmedClosed let the removal proceed. This is the
  discriminator proven in the opposite direction from A-1: b44 deletes on evidence and keeps
  on absence. WITHOUT THIS ROW the fix could have been blanket suppression.

D-2 PASS - verified by DIFF, not by eye: all five b20 attribution strings (TP hit / SL hit /
  STOP-OUT / closed externally / closed by EA) are BYTE-IDENTICAL between committed b42 and
  b44. Only the no-evidence branch changed.

A-5 CONFIRMED A SECOND TIME, ON A GENUINE CLOSE: the final state file carries
  lastCloseTime = 1790971416, set from the REAL close at 01:03:36 - not an expiry fallback.
  B-1 exercised A-5's code via the EXPIRY path; this exercised it via the path A-5 actually
  describes (every claimed ticket confirmed closed). BOTH AGREE. The stale-tag gate anchor is
  armed in both routes to the flat marker.

STEP-4 RESTART (01:04:03) - a clean flat marker reloads with "Reconcile complete: FLAT" and
  NO UNKNOWN WARN, because levelCount 0 means the classification block is skipped entirely by
  the unchanged `if(haveFile && file.levelCount > 0)` guard. C-4 corroborated a third time.

*** b44 GATE 4 IS NOW COMPLETE. ALL 25 MATRIX ROWS DISPOSED. ***
  LIVE EVIDENCE (13): A-1 A-2 A-3 A-4 A-5 A-7 A-8 A-9 B-1 B-2 C-1 C-4 D-2
  INSPECTION + FILTERED DIFF (12): A-6 B-3 B-4 C-2 C-3 D-1 D-3 D-4 D-5 D-6 D-7 D-8
  Awaiting Jeff's explicit word to seal (Gate 6).

## E9-Q2 TRIGGER RECURRED 2026-10-01 ON EURAUDS - SECOND OCCURRENCE, 13 DAYS AFTER 09-18
RAISED BY JEFF (he flagged this file on 2026-10-02 as "evidence I want to check with you
later on"; parked then, read 2026-10-05). EVIDENCE: tests/2026.09.30 174332.508.txt.

2026.10.01 21:03:38.168, EURAUD.s H1, symbol EURAUDS, magic 764490, b41 - THE EXACT 09-18
SIGNATURE, same two lines in the same second:
  "Reconcile: recorded adopted L1 ticket 2059016696 no longer exists - closed while EA was
   offline"
  "Reconcile: file claims 1 level(s) but broker is flat - sequence closed while EA was offline"
An ADOPTED L1 (magic-0, no b39/F-2 self-heal path) declared closed, record destroyed.

VERDICT ON THIS INSTANCE: PROBABLY A GENUINE CLOSE, NOT A FALSE FLAT. The discriminator is
reappearance, and it is decisive:
  EURAUDS 2059016696 appears EXACTLY ONCE in the whole capture - the declaration itself.
  AUDNZDS 2940935091 (the 09-18 case) appears across NINE daily logs, INCLUDING AFTER its
    false declaration. That reappearance is what PROVED the EA wrong.
  No such proof exists here.
THREE CORROBORATING SIGNS it really had closed:
  (1) the EA opened a NEW L1 eighteen seconds later (21:03:56 BUY ARMED -> 21:03:58 OPENED).
      Jeff would not manually open a fresh position on a symbol he believed already held one.
  (2) "Log cleanup: 2 file(s) older than 14d deleted" - this instance had been running long
      enough to accumulate history, and this is the FIRST EURAUD line in the capture, so the
      prior sequence closed during a genuine offline gap.
  (3) 09-18 had NINE positions vanish simultaneously (the cache-empty signature). Here only
      the single adopted L1 was claimed and RebuildLiveMap found no magic-owned levels either
      - consistent with a genuinely flat account rather than an unpopulated cache.

*** WHY IT IS A FINDING ANYWAY, AND THE STRONGEST ARGUMENT YET FOR THE ROLLOUT: ***
  b41 COULD NOT TELL THE DIFFERENCE. It asserted "closed while EA was offline" on ZERO
  affirmative evidence - it only knew PositionSelectByTicket had failed - and then destroyed
  the record. IT HAPPENED TO BE RIGHT THIS TIME. On 09-18 it was wrong and that cost five
  days of an unmanaged position. THE LOG LINE IS IDENTICAL IN BOTH CASES. That identity IS
  the defect.
  Under b44 this same init would have read history, found a closing deal, and logged
  "...CONFIRMED closed while the EA was offline (closing deal found in history)" - the same
  outcome STATED ON EVIDENCE. Had history been empty, the record would have SURVIVED.
  SO: the adopted-L1-declared-closed path fires in NORMAL OPERATION, not only on a
  Friday-rollover accident. Two occurrences, 13 days apart, on two different symbols, both
  on instances that are STILL RUNNING b41. This retires any notion that 09-18 was a one-off.

OTHER WARNS IN THE SAME CAPTURE, all benign and recorded so they are not re-investigated:
  GBPUSD.s 15:30 + 20:00 - "Recovery L3 FORFEITED: fill-side price ... does not satisfy
    trigger ... (spread pushes entry inside the interval)". The b2 entry-side guard working
    as designed; the fill price genuinely sat inside the interval both times.
    NOTE: this is the WARN whose wording misdirected the 2026-08-19 stale-quote investigation
    (it asserts SPREAD as the cause without checking). E9-Q1 would replace that claim with a
    measured one. Here the claim happens to be true - the prices differ by 0.6 and 1.7 pips.
  GBPUSD.s 20:03:48 and EURAUD.s 21:29:00 - "Liveness: L<n> ticket <t> closed externally
    (manual/unknown)". Normal manual closes; under b44 these still delete (A-2 proved it).

## *** E9-R1 (NEW, 2026-10-05): DRAWDOWN AUTO CLOSE IS NOT IMPLEMENTED - AN INERT INPUT
## THAT THE README DOCUMENTS AS WORKING. RAISED BY JEFF. ***
JEFF'S REPORT: "I enabled it once and expected the positions will be closed at 2% drawdown
but it did not fire." He was looking for a cause in the 09-30 log. THERE IS NO CAUSE IN THE
LOG - the feature does not exist.

CODE EVIDENCE, DEFINITIVE: InpEnableDDClose, InpMaxDDPercent and InpMaxDDUSD appear EXACTLY
ONCE EACH in the whole 5224-line file - their declarations at 145-147. They are never read
by any code path. Corroborated three ways:
  - `grep -n "InpEnableDDClose\|InpMaxDDPercent\|InpMaxDDUSD"` returns ONLY lines 145-147.
  - NO ACCOUNT_EQUITY read anywhere in the file; there is no equity/drawdown evaluator at all.
  - ZERO "DD" references inside OnTick's engine chain.
  Every other "Drawdown" hit in the file is the DRAWDOWN REDUCTION tiers (E4/E5/E6), which
  are a DIFFERENT FEATURE ENTIRELY - a partial basket valve, not an account-level stop.
  The 248-line 09-30 capture across EIGHT instances contains no DD line of any kind, which is
  the expected ABSENCE, not a missing trigger.

ROOT CAUSE: a Stage 1 placeholder that never got its stage. The INPUTS header (80-83) states
the convention: "all inputs are declared so the dialog layout is locked now. Inputs owned by
later stages are INERT until that stage lands." These three sit under
"=== Filters & Safety (Stage 7) ===", and Stage 7 SEALED as "SafetyLayer + instance lock +
log retention". The lock and retention shipped. Drawdown auto-close did not. The inputs
stayed in the dialog and nothing ever flagged the gap.

WHY IT WAS INVISIBLE TO JEFF - TWO COMPOUNDING FAILURES, AND THE SECOND IS THE WORSE ONE:
  (1) NO LOG LINE. Ticking the box produces NOTHING - no confirmation, no warning, no
      "not implemented". The EA is silent because there is no code to speak. CLAUDE.md
      section 7 lists "any silent path: code that fails/skips/blocks without logging" as a
      FLAG-IMMEDIATELY item; this is worse than a silent skip, because there is no code at all.
  (2) *** THE README DOCUMENTS IT AS FUNCTIONAL. *** README.md 227-228:
        | `InpEnableDDClose` | Master switch for drawdown auto-close. |
        | `InpMaxDDPercent` / `InpMaxDDUSD` | Close everything past this drawdown. 0 = off. |
      That table tells the reader to tick the box and set a percentage. Nothing hints the
      code is absent. A user following the documentation would reasonably believe the account
      had a drawdown stop when it had none.
      THE SAFETY INVERSION: this is not a feature that silently does nothing. It is a feature
      that silently does nothing WHILE THE DOCS PROMISE A LOSS CAP. Anyone relying on it was
      running without the protection they thought they had.

IMMEDIATE ACTION TAKEN 2026-10-05: README corrected so the documentation stops lying (see the
  b45 entry if a build followed). NO CODE WRITTEN. A drawdown auto-close decides when EVERY
  position on the account is closed - that is a money path and CLAUDE.md section 8 forbids
  code before a confirmed plan, a plan before a sealed matrix, and a matrix before locked
  decisions. It gets its own Gate 1.

OPEN QUESTIONS FOR THAT GATE 1 (recorded now so they are not re-derived):
  - DRAWDOWN OF WHAT? Account equity vs balance, or only THIS instance's sequence? With EIGHT
    instances on one account, an account-level equity stop on one chart would close positions
    the other seven own. That is the central decision and it is not obvious.
  - CLOSE WHAT? Only this magic's positions, or everything? The EA has never touched a
    position outside its own magic; doing so would be a first.
  - THE NOTIFY-NEVER-AUTO-CLOSE PRECEDENT (b19, locked): "a config error must not cost an
    open, exit-protected position money". An auto-close is the opposite posture and must be
    reconciled with that decision rather than quietly overriding it.
  - PERCENT AND USD TOGETHER: whichever trips first, or is one a master? Both default to 0.
  - INTERACTION with the sealed E4/E5/E6 tiers, BE, trailing, and the SL-exceeded backstop.

## FULL INPUT AUDIT 2026-10-05 - 52 INPUTS, 4 DEAD. Jeff's question after E9-R1:
## "can you tell what other inputs we have that does not have a corresponding functionality?"
METHOD: mechanical, not by eye. Every `input <type> <Name> =` declaration was extracted, then
each name was counted across the whole file EXCLUDING its own declaration line. Zero
references outside the declaration = DEAD. Then the 48 live ones were re-checked for a
subtler failure: referenced ONLY in ValidateInputs / PanelRefresh / display helpers and never
in an engine. NONE of the 48 failed that second test - all reach a real decision path.

*** THE FOUR DEAD INPUTS ***
  InpEnableDDClose     145  [Filters & Safety (Stage 7)]   E9-R1, already recorded
  InpMaxDDPercent      146  [Filters & Safety (Stage 7)]   E9-R1
  InpMaxDDUSD          147  [Filters & Safety (Stage 7)]   E9-R1
  InpTrailMode         118  [Exit Rules (Stage 3 / Stage 6)]  *** NEW: E9-R2 ***

## E9-R2 (NEW, 2026-10-05): InpTrailMode IS DEAD - AND IT IS WORSE THAN THE DD TRIO
`input ENUM_TRAIL_MODE InpTrailMode = TRAIL_FIXED_DISTANCE; // Trail Stop Mode`
ZERO references outside the declaration. The enum offers a CHOICE THAT DOES NOT EXIST:
    enum ENUM_TRAIL_MODE { TRAIL_FIXED_DISTANCE = 0, TRAIL_PREV_CANDLE = 1 };
  TRAIL_PREV_CANDLE appears EXACTLY ONCE in the file - in that enum declaration. Never read.
  ApplyProtectiveEngines has ONE trail-candidate computation (1487):
      double cand = NormalizePrice(evalPx - dir * InpTrailDistPts * _Point);
  That is ALWAYS fixed-distance. There is no previous-candle branch anywhere.
WHY IT IS WORSE THAN E9-R1: the DD inputs do NOTHING, which is at least inert. This one does
  SOMETHING OTHER THAN WHAT THE USER SELECTED, silently, ON A LIVE STOP-LOSS PATH. Select
  "Previous Candle High/Low" and you get Fixed Distance with no warning.
  README 211 documents the choice as real: "| `InpTrailMode` | Fixed Distance or Previous
  Candle High/Low. |" - the SAME documentation-promises-what-code-lacks failure as E9-R1.
SEVERITY vs E9-R1: lower exposure in practice because InpEnableTrailing defaults false AND
  the sealed test-design rules REQUIRE trailing off for verification runs - so the wrong mode
  has likely never been in force. But it is a money path (it sets the SL), so it is a real
  finding, not a cosmetic one.
NOT FIXED HERE. Like E9-R1 it needs its own Gate 1: implementing a previous-candle trail is a
  new money-path behaviour (which candle, which timeframe, how it interacts with the sealed
  ratchet floor and min-step), and REMOVING the input is also a decision because the Stage 1
  convention deliberately froze the dialog layout.

WHAT THE AUDIT DID *NOT* FIND - stated so the clean result is on the record:
  - No input is referenced only in validation/display while being advertised as behavioural.
  - The three low-reference-count inputs that looked suspicious are all genuinely live:
    InpMagicNumber (OnInit, magic derivation), InpRunSelfTest (OnInit gate),
    InpTesterNudgePts (OnInit clamp -> g_nudgePts).
  - InpSpreadFilter / InpMaxSpreadPts reach EvaluateRecovery; InpDeviationFilter /
    InpMaxDeviationPts reach EvaluateRecovery, CloseSequenceAtMarket and FireGroupClose. The
    OTHER three Filters & Safety inputs are therefore fine - only the DD trio is dead.
  - 48 of 52 inputs reach a real engine decision.

PATTERN WORTH NAMING: both dead-input findings are Stage 1 placeholders whose stage never
  landed, and in BOTH cases the README documents the feature as working. The Stage 1
  convention ("inputs owned by later stages are INERT until that stage lands") is sound, but
  nothing ever reconciled the input list against delivered functionality, and the README was
  written from the input list rather than from the code. RECOMMENDATION FOR ANY FUTURE STAGE:
  when a stage seals, diff its input group against what the stage actually implemented.

## ============================================================================
## E9 OPEN REGISTER - CONSOLIDATED 2026-10-05. THE SINGLE LIST OF WHAT IS LEFT.
## ============================================================================
Built because the parked items were scattered across 4000+ lines of STATE.md and could only
be reassembled by archaeology. THIS IS NOW THE INDEX; the detailed entries stay where they
are and are cited by their anchor text. Update this register whenever an item opens or closes.
Ranked by LIVE EXPOSURE, not by age or effort.

--- TIER 1: EVIDENCED DEFECTS / MISSING SAFETY -------------------------------
R1  DRAWDOWN AUTO CLOSE NOT IMPLEMENTED.                        [NEW 2026-10-05, Jeff]
    InpEnableDDClose + InpMaxDDPercent + InpMaxDDUSD - ONE FEATURE, THREE INPUTS, clubbed as
    a single work item per Jeff 2026-10-05. Declared at 145-147, read by NOTHING.
    Jeff enabled it expecting a close at 2% and it did not fire, because there is no code.
    README documented it as working until 2026-10-05 (now carries an explicit warning).
    WHY TIER 1: it is a SAFETY feature whose absence was invisible. Anyone relying on it was
    running with no account-level loss cap while the docs promised one.
    NEEDS ITS OWN GATE 1. Open questions already recorded under the E9-R1 entry: drawdown of
    WHAT (account equity vs this sequence - with EIGHT instances on one account an equity
    stop on one chart would close positions the other seven own); close WHOSE positions (the
    EA has never touched a position outside its own magic); how it reconciles with the LOCKED
    b19 notify-never-auto-close precedent; percent vs USD precedence; interaction with the
    sealed E4/E5/E6 tiers, BE, trailing and the SL-exceeded backstop.

Q1  STALE-QUOTE GUARD.                                          [2026-08-19 incident]
    73 minutes of a frozen quote read as truth; recovery silently dead; the forfeit WARN
    blamed SPREAD and misdirected the whole investigation. The incident itself was NOT a TRTM
    defect (a terminal restart cleared it) but the GAP is real: a MqlTick.time vs
    TimeCurrent() check would have named it on the first forfeit. Own Gate 1, own matrix.
    Jeff's stated top priority before Q2/Q3 jumped the queue on live evidence.

--- TIER 2: KNOWN DEFECTS, CONTAINED OR LOW EXPOSURE -------------------------
R2  InpTrailMode IS DEAD - "Previous Candle High/Low" DOES NOT EXIST. [NEW 2026-10-05]
    Separate work item from R1 per Jeff 2026-10-05. Line 118, zero references.
    TRAIL_PREV_CANDLE appears once, in the enum. ApplyProtectiveEngines always computes
    fixed-distance. Selecting the other mode SILENTLY gives Fixed Distance on a live SL path.
    README corrected 2026-10-05.
    LOWER EXPOSURE than R1: trailing defaults OFF and the sealed test-design rules require it
    off for verification runs, so the wrong mode has likely never been in force.
    TWO DECISIONS, NOT ONE: (a) BUILD the previous-candle trail - new money-path behaviour
    (which candle, which timeframe, interaction with the sealed ratchet floor and min-step);
    or (b) REMOVE the input - also a decision, because the Stage 1 convention deliberately
    froze the dialog layout. Gate 1 picks one.

Q4  SLICE-SELECTION RACE.                                       [2026-09-22 incident]
    b42 NAMES the event correctly ("NO ORDER SENT") but does not explain WHY the anchor
    became unselectable one call after being selectable, nor decide retry-vs-accept.
    WATCH ITEM: the frequency of "NO ORDER SENT" in normal running is the data Q4 needs.
    Own Gate 1.

K-4 + O6  SLICE BLANKS THE ANCHOR'S _lN_ COMMENT.               [Run H, 2026-08-18]
    Contained by b39's O2b (unparseable tag -> maxLvl+1, never 0), Run-H-proven. Residual: a
    restart scanning the sliced anchor AFTER other levels anchors FormBasketGroup on the
    wrong position (SL anchoring + next slice target). TP/PL arithmetic unaffected.
    Needs the second-close-path decision E4's X-4 rationale deliberately avoided.
    NOTE: K-4 is ALSO why the comment tag cannot be used as an identity - see the C rejection
    in E9-Q2-D1.

M4  adoptedL1 UNRECOVERABLE ON TRUE FILE LOSS.                  [NOT CLOSABLE IN CODE]
    b44 closed the OVERWRITE case completely. If the file is DELETED or the data folder
    changes, a magic-0 position has no magic, no reliable tag and no record. DOCUMENTED, not
    pretended away. Listed so nobody re-opens it expecting a fix.

--- TIER 3: HARDENING, NO KNOWN LIVE EXPOSURE -------------------------------
O3   filling-mode handling                                      [from the account-switch work]
O5   exemode init                                               [same family]
O2e  order accepted but NEVER filled - no timeout/escalation. Degrades gracefully today.
P6   AdoptionCandidateExists vs TryAdopt duplicate admission logic. A maintenance trap: two
     copies of the same judgement that MUST be kept in step. Not a bug today.
O4   netting guard. b42's probe proved every account is HEDGING, so UNREACHABLE on current
     accounts. Keep parked.
W-7  account-scoped identity. Evidence NARROWED it: XAUUSD.s -> XAUUSDS (715358) vs
     XAUUSD+ -> XAUUSD (758105), so Jeff's two accounts CANNOT collide. Keep parked.
M2   stale projection in the Structure: line. Cosmetic.

--- OPEN ON INSPECTION ONLY (untested paths, not known defects) --------------
L-1 / L-2 / L-4   need a deliberately corrupted comment to exercise.
F-1 .. F-5        flat-state rebuild never triggered in a verification run.
T3-K2 sub-case (a); T3-DS1 dashboard visual confirm.

--- BACKLOG (features, not defects) -----------------------------------------
E8  profit-funded follow-on slice. Unblocked since E6, own Gate 1 pending, never opened.
E2  draggable exit lines.    E3  auto-entry.

--- THE CROSS-CUTTING LESSON FROM R1 + R2 -----------------------------------
Both dead-input findings are Stage 1 placeholders whose stage never landed, and in BOTH the
README was written from the INPUT LIST rather than from the CODE. The Stage 1 convention
(freeze the dialog, mark later-stage inputs inert) is sound; what was missing is a
reconciliation step. STANDING RECOMMENDATION: when a stage seals, DIFF ITS INPUT GROUP
AGAINST WHAT THE STAGE ACTUALLY IMPLEMENTED, and correct the README from the code.
A full mechanical audit was run 2026-10-05: 52 inputs, 4 dead, 48 reaching a real engine
decision, and no input referenced only in validation/display. That audit is the baseline -
re-run it after any stage that adds inputs.

## LOCKED DECISION E9-R1-D1 (drawdown auto close - scope and trigger, Jeff 2026-10-05)

SCOPE: *** PER CHART / SYMBOL, NOT THE ACCOUNT. *** Jeff's call, and it is the decision the
  whole feature hinged on. The drawdown measured is THIS INSTANCE'S OWN TRACKED SEQUENCE.
  CONSEQUENCE THAT MAKES THE BUILD SAFE: the EA closes ONLY its own magic's positions, which
  is what every existing close path already does. NO NEW BOUNDARY IS CROSSED. An account-level
  equity stop would have had one instance closing positions the other SEVEN own - that hazard
  is now designed out rather than guarded against.

DENOMINATOR FOR THE PERCENT: OPTION A - PERCENT OF ACCOUNT BALANCE, applied to the SEQUENCE's
  floating P/L. Trigger: floatingPnL <= -(AccountBalance * InpMaxDDPercent / 100).
  This matches the input's EXISTING label ("Max DD in % of Balance") and Jeff's stated
  expectation ("expected the positions will be closed at 2% drawdown"), so nothing needs
  relabelling and nothing surprises the user later.
  REJECTED (B) percent of SEQUENCE EXPOSURE / cost basis: it has a hidden hazard - the
    threshold MOVES AS THE SEQUENCE GROWS, so a deepening recovery RAISES ITS OWN STOP-OUT
    BAR. That is the opposite of what a drawdown cap is for. Also needs a cost-basis
    definition that does not exist yet.
  REJECTED (C-alone) USD only, drop the percent: throws away an input the user already set
    and expects to work.

BOTH LIMITS ACTIVE, *** WHICHEVER IS LOWER WINS *** (Jeff 2026-10-05). The effective cap is
  the MINIMUM of the two POSITIVE limits; a limit set to 0 is OFF and excluded from the
  comparison. "Lower" = the TIGHTER cap, so it fires FIRST. Conservative by construction, and
  it reads naturally as "whichever limit I hit first".
  WORKED TABLE (balance 10,000, verified across every combination before locking):
    pct 2.0%  usd $150  -> pct=$200, eff $150   USD tighter
    pct 2.0%  usd $250  -> pct=$200, eff $200   percent tighter
    pct 2.0%  usd off   -> eff $200             percent only
    pct off   usd $150  -> eff $150             USD only
    pct 1.0%  usd $100  -> both $100, eff $100  TIE - same outcome, no ordering needed
    pct 5.0%  usd $50   -> pct=$500, eff $50    USD tighter
    pct off   usd off   -> NO CAP -> MUST REFUSE TO ARM, LOUDLY (see below)

THE BOTH-OFF CASE IS A GUARD, NOT A NO-OP. InpEnableDDClose true with BOTH limits at 0 must
  REFUSE to arm and SAY SO at init. Rationale: a silent no-op is EXACTLY the failure that
  created E9-R1 - the user believed a loss cap existed when none did. Both inputs default to
  0, so "enabled with no limit set" is the most likely misconfiguration and it must be the
  loudest.

b19 PRECEDENT CHECKED AND DOES NOT BLOCK THIS - recorded so it is not re-litigated:
  b19 reads "NOTIFY, never auto-close - a config error must not cost an open, exit-protected
  position money". In context that is about the EA closing positions because ITS OWN INPUTS
  WERE WRONG. A drawdown stop the trader DELIBERATELY ENABLES AND CONFIGURES is the opposite:
  an intentional risk instruction, not a config accident. No conflict.
  THE BOTH-OFF GUARD ABOVE IS b19-CONSISTENT: a misconfiguration refuses to arm rather than
  auto-closing on a meaningless threshold.

MACHINERY THAT ALREADY EXISTS AND IS SEALED - this build is mostly WIRING, not new engine:
  SequenceFloatingPnL() sums POSITION_PROFIT + POSITION_SWAP over tracked tickets. Per-symbol
    BY CONSTRUCTION, already used by the CLOSE SEQUENCE confirm preview.
  CloseSequenceAtMarket(reason) is the SEALED whole-sequence close, already used by the
    TP-exceeded and SL-exceeded rules, and it routes every leg through CloseLegAtMarket
    (the E4 X-4 shared path, with b42's no-send gate).
  => the fix adds an EVALUATOR and a GUARD, and reuses both sealed helpers unchanged.

STILL TO DECIDE AT GATE 2 (named now so the matrix covers them):
  - WHERE in the OnTick order does the check run? It must not fight the tiers or the
    TP/SL-exceeded rules, and the ordering decides who wins a tick where two could fire.
  - Does it include SWAP? SequenceFloatingPnL already does. Consistency says yes.
  - One-shot or re-armable after a close? (The sequence goes flat, so this may be moot.)
  - What the dashboard shows while armed, and the log line on fire (money numbers, per the
    observability rule: computed figures, never a bare "DD close fired").

## LOCKED DECISION E9-R1-D2 (how the cap is ENFORCED, Jeff 2026-10-05): CONVERT THE CAP TO
## AN SL PRICE THAT EVERY POSITION ADOPTS - NOT AN EA MARKET CLOSE.

JEFF'S TWO CLARIFICATIONS, BOTH ADOPTED:
  (1) When Drawdown Auto Close is enabled, InpStopLossPts CONCEDES - the DD-derived price
      becomes the stop. Two rules cannot both own the SL. On charts where InpStopLossPts = 0
      (which is most of Jeff's) the DD cap BECOMES the only stop, so it is load-bearing.
  (2) Rather than the EA closing at market, the cap is CONVERTED TO AN SL PRICE and written
      to every position in the sequence. The BROKER closes them when touched.

WHY (2) IS BETTER THAN THE EA-CLOSE DESIGN I PROPOSED, and it is not a close call:
  A market close only fires WHILE THE EA IS ALIVE AND TICKING. A broker-held SL fires even if
  MT5 is shut, the VPS drops, or the EA is detached. For a LOSS CAP that difference is the
  whole point - it is the same argument b27 makes about BE stops being broker-held rather
  than deferred. My original design would have left the cap unenforced exactly when it is
  most likely to be needed.

THE ARITHMETIC IS EXACT AND CLOSED FORM (verified before adopting): sequence P/L is LINEAR in
  price, so the boundary solves directly:
      SL = VWAP - dir * cap * point / (valuePerPointPerLot * totalLots)
  Worked example, 3 legs (4141.51/0.01, 4138.00/0.02, 4134.50/0.03), VWAP 4136.835,
  0.06 lots, cap $150 -> SL 4111.835, and PnL at that price checks to exactly -150.0000.

*** CORRECTION ON THE RECORD - I HAD THIS WRONG AND JEFF CAUGHT IT. ***
  I asserted "the DD stop must be RECOMPUTED on every structural change, because VWAP and
  total lots both move when a level opens". JEFF DISAGREED: that is TP logic, not SL logic.
  HE IS RIGHT, AND IT IS ALREADY A LOCKED DECISION IN THIS PROJECT (b24, Stage 8, in the code
  since then):
    SequenceState.manualSL: "PERSISTS across structure changes (locked: trader's risk
      statement + level budget); ends only on flat / re-edit / BE-trail supersession."
    ReleaseManualTP header: "Manual TP releases when the structure it was set against changes
      ... Manual SL has NO release path here by design (locked): it persists as the trader's
      risk statement and level budget."
    The adopt line: "tighter; note it also CAPS RECOVERY DEPTH (level budget)."
  WHY I WAS WRONG: a TP is a TARGET - when the structure moves the arithmetic behind the
  target moves, so it recomputes. An SL is a BOUNDARY - a price beyond which the trader has
  decided they are done. Recomputing it as levels open would mean THE LIMIT MOVES BECAUSE YOU
  ADDED RISK, which makes it not a limit; it would also silently extend the level budget every
  time, since the boundary is precisely what caps how deep recovery can go.

THEREFORE: the DD cap sets the SL price ONCE, WHEN IT ARMS, and that price PERSISTS across
  level adds like every other SL in this EA. New recovery levels ADOPT the same boundary.

CONSEQUENCE STATED PLAINLY SO IT IS OWNED DELIBERATELY: once levels are added below the
  boundary, the REALISED loss at that price EXCEEDS the original cap - more lots crossing the
  same distance. The boundary caps HOW FAR PRICE CAN GO AGAINST THE SEQUENCE, not the currency
  amount at the moment it is hit. That is the same property every anchored SL here already
  has, and it is exactly what "level budget" means: the boundary limits how many levels can be
  afforded. Jeff's framing: "SL is a boundary which tells that you can only create new
  positions until this price and if the market reached it that's our limit."

DISSOLVED BY THIS DECISION - no longer needs deciding: my question about what to do when the
  computed DD stop is UNPLACEABLE (inside the broker stops level). That hazard only arose from
  the recompute-every-level version, where the boundary could be dragged toward price. A
  boundary set ONCE, far from price, does not land inside the band. The existing deferral
  logic remains as the generic safety net.

SUPERSEDES the "(i) fire and forget" sub-decision: there is no EA-initiated fire at all now.
  The sequence closes because the BROKER filled the SL, and liveness attributes it as an SL
  hit via the sealed b20 ClosingDealReason path - no new close path, no new state.

## LOCKED DECISION E9-R1-D3 (WHERE the boundary goes, Jeff 2026-10-05) - SUPERSEDES the
## boundary-placement half of D2. THE SL IS DERIVED FROM THE FULL ANTICIPATED GRID.

JEFF'S CORRECTION: "There should be no new levels below the boundary." I had been solving the
boundary from the positions that EXIST NOW. Jeff solves it from the FULL ANTICIPATED RECOVERY
GRID: project every level the current settings will produce, find the level at which
CUMULATIVE drawdown reaches the cap, and place the SL there.
THE BOUNDARY IS NOT A LINE THAT LEVELS HAPPEN TO SIT ABOVE - IT IS PLACED AT THE EXACT LEVEL
WHERE THE BUDGET RUNS OUT. The ladder is DETERMINISTIC from InpRecoveryIntervalPts,
InpRecoveryMultMode, InpIncrementStep and InpDeferredStep, so the whole grid is computable at
arm time. (Jeff's external "Shadow Grid Visualizer & Drawdown Calculator" already does this.)

WORKED EXAMPLE, VERIFIED AGAINST JEFF'S SCREENSHOT (GBPJPY 4h, Vantage):
  SETTINGS: L1 lot 0.01, interval 37, Deferred Incremental, step 0.01, defer 2,
            DDClose ON, MaxDDPercent 2, MaxDDUSD 0.
  PROJECTED GRID (reproduced EXACTLY by recompute, all five prices and lots match):
    L1 208.663 0.01 | L2 208.293 0.01 | L3 207.923 0.02 | L4 207.553 0.02 | L5 207.183 0.03
    total 0.09 lots (screenshot: 0.09)
  DRAWDOWN OF L1..L4 WHEN PRICE REACHES L5's PRICE 207.183:
    L1 (207.183-208.663)*100000*0.01 = -1480.0 JPY
    L2 (207.183-208.293)*100000*0.01 = -1110.0 JPY
    L3 (207.183-207.923)*100000*0.02 = -1480.0 JPY
    L4 (207.183-207.553)*100000*0.02 =  -740.0 JPY
    TOTAL -4810.0 JPY ; at USDJPY ~158 that is -$30.44 = EXACTLY the screenshot's
    "Total DD: $-30.44 (-2%)", i.e. 2% of a ~$1,522 balance. ARITHMETIC CONFIRMED.
  => SL GOES AT 207.183 (L5's price), because the moment the market touches it, L1..L4 are
     ALREADY at the 2% cap.

L5 IS THE EDGE CASE AND JEFF ALREADY NAMED THE FIX: L5 opens AT 207.183 contributing $0 loss
  (his tool's own column confirms "L5 ... DD@L5: $0 (0%)"), so it is technically affordable -
  but if the SL sits EXACTLY there, the L5 fill and the stop collide. JEFF: "If you want to be
  safe cause L5 is also in the exact price then we can move the SL 1 pip above it."
  ADOPTED, and it is conservative in the RIGHT direction: the stop fires BEFORE L5 opens, so
  the loss is capped at -$30.44 on FOUR positions rather than five. Exact offset is a Gate 2
  row (1 pip vs 1 point vs broker stops level).

THIS DISSOLVES THE CONSEQUENCE I FLAGGED UNDER D2. I wrote: "once levels are added below the
  boundary, the realised loss at that price EXCEEDS the original cap". THAT CANNOT HAPPEN
  under D3 - levels are never added below the boundary, because the boundary IS the bottom of
  the affordable ladder. The 2% is honoured PRECISELY, not approximately. My D2 caveat is
  WITHDRAWN as an artifact of the now-superseded now-positions-only derivation.

WHAT MUST BE REUSED, NOT REIMPLEMENTED (the E9-P6 duplication hazard):
  the projection MUST drive the ladder through the SEALED ComputeLevelLot() and the SEALED
  ComputeRecoveryTrigger() interval logic. A second copy of the ladder maths that drifts from
  the engine would place the boundary at a price the engine never actually trades to. This is
  the single biggest build risk in R1 and it gets its own must-NOT row.

OPEN FOR GATE 2 (named now):
  - HOW MANY levels to project when InpMaxRecoveryTrades = 0 (unlimited)? The grid must
    terminate; the cap itself is the natural terminator (project until cumulative DD >= cap),
    but a hard iteration bound is still needed against pathological settings.
  - WHEN is the boundary computed? At L1 registration/adoption (the ladder is knowable then),
    and does it RE-derive if the trader changes inputs mid-sequence?
  - Guard C interaction: b16 requires non-decreasing recovery lots. A config that violates it
    is already refused at init, so the projection can ASSUME non-decreasing - verify, do not
    assume.
  - The b27 broker stops-level check still applies to the final price.
  - What the dashboard shows: the boundary price, and ideally the level count it affords.

## E9-R1 OFFSET UNIT - RESOLVED 2026-10-05 (Jeff flagged it: "cause this is a GBPJPY which
## have different pip placing"). THE OFFSET IS EXPRESSED IN POINTS, NEVER IN PIPS.
JEFF'S POINT: GBPJPY is a 3-decimal pair, so "1 pip" there is NOT the same absolute distance
as on a 5-decimal FX pair or on 2-decimal gold. An offset written as "1 pip" would mean a
different thing on every symbol he runs.

RESOLVED BY WHAT THE EA ALREADY IS: there is NO pip concept anywhere in TRTM - "pip" appears
ZERO times in 5224 lines. Every distance input is in POINTS (InpRecoveryIntervalPts,
InpStopLossPts, InpTrailDistPts, InpBEOffsetPts, InpBETriggerPts, InpMinTrailStepPts,
InpMaxSpreadPts, InpMaxDeviationPts) and every calculation multiplies by _Point, which MT5
sets per symbol. Points therefore normalise automatically; pips would need special-casing.

CONVERSION TABLE across the instruments actually in use (verified):
  symbol      digits  _Point     1 pip      1 pip in POINTS
  GBPJPY      3       0.001      0.01       10
  XAUUSD.s    2       0.01       0.1        10
  AUDNZD.s    5       0.00001    0.0001     10
  USDCAD.s    5       0.00001    0.0001     10
  => "1 pip" == 10 POINTS on ALL of them. The _Point VALUE differs; the POINT COUNT does not.

DECISION: the Gate 2 row and any input must read "offset N POINTS above the limit level",
defaulting to 10 (= 1 pip on every symbol above). On Jeff's GBPJPY example: L5 at 207.183,
offset 10 points = 0.010, boundary 207.193 - 1 pip above L5, so the stop fires BEFORE L5
opens and the loss is capped on L1..L4 at -$30.44 as intended.
GATE 2 STILL DECIDES whether the offset is a CONSTANT or a new input. Leaning constant: R1
already has three inputs and the Stage 1 convention froze the dialog layout, so adding a
fourth needs justifying rather than assuming.

## LOCKED CONVENTION (Jeff 2026-10-05): ALL DISTANCE INPUTS ARE IN POINTS, NEVER PIPS.
JEFF: "all our input requirement should be in points not in pips so it can have wide coverage
of instruments." CONFIRMED AS AN EXISTING INVARIANT, not a new rule - the audit found ALL
ELEVEN distance inputs already in points, every one carrying the `Pts` suffix, and the word
"pip" appearing ZERO times in TRTM.mq5. Recorded now so it is never broken by a future stage.
  IN POINTS (11): RecoveryIntervalPts, InitialTPPts, AvgTPPts, StopLossPts, BETriggerPts,
    BEOffsetPts, TrailDistPts, MinTrailStepPts, Tier1MinProfitPts, Tier3MinProfitPts,
    MaxSpreadPts, MaxDeviationPts, TesterNudgePts.
  CORRECTLY OTHER UNITS (no Pts suffix): lots (EntryLotSize, FixedRecoveryLot, Tier3MinLots),
    percent (RiskPercent, Tier2ProfitPercent, Tier3ClosePercent, MaxDDPercent), multipliers
    (MartingaleMult, IncrementStep), counts (DeferredStep, MinTrades, MaxRecoveryTrades),
    days (LogRetentionDays).
WHY POINTS WIN: a pip is NOT constant across TRTM's instruments - GBPJPY 3-decimal, gold
  2-decimal, most FX 5-decimal - so a pip-denominated input would need per-symbol
  special-casing. A POINT is whatever MT5's _Point reports for that symbol, so points
  normalise automatically and the same number means the same thing everywhere.
WHERE IT IS ENFORCED: written into .claude/rules/mql5-traps.md, which is PATH-SCOPED to
  **/*.mq5 and therefore auto-loads whenever EA source is edited. A convention buried in a
  4000-line state file gets missed; one that loads at edit time does not.
APPLIES TO E9-R1: the boundary offset is "N POINTS above the limit level", default 10
  (= 1 pip on GBPJPY, XAUUSD.s, AUDNZD.s and USDCAD.s alike).

## LOCKED DECISION E9-R1-D4 (Jeff 2026-10-05): THE BOUNDARY RE-DERIVES ON EVERY STRUCTURAL
## CHANGE. It is NOT frozen at L1. Jeff chose this AGAINST my recommendation, and he was right
## about the reason - he cited the two features my freeze proposal had not accounted for.

JEFF: "In consideration with other features like Bar close recovery entry and Drawdown
  Reduction, I'm leaning towards Re-derive on every structural change."
BOTH FEATURES VERIFIED PRESENT AND SEALED (I checked before describing anything):
  InpBarCloseEntry (line 104, DEFAULT TRUE) - recovery entries confirm on bar close.
  Drawdown Reduction Tiers E4/E5/E6 (lines 20-22, 123-133, dispatcher 2525) - these CLOSE
    LEGS, and Tier 3 closes a PARTIAL slice of the anchor.

WHY FREEZE WAS WRONG - THE DD TIERS DECIDE IT. The reduction tiers are ROUTINE, EA-INITIATED
  structural changes, not rare manual edits. Under a frozen boundary every tier firing would
  leave the stop anchored to a grid that no longer exists, and it drifts TIGHTER as the valves
  work. Worked case: L1..L4 live, boundary 207.193 sized for 4 legs at $30.44. Tier 1 closes
  L2+L3 for +$8 realised. The surviving L1+L4 lose only ~$22 at 207.193, so the trader has
  BANKED profit, still has budget, and yet the stop sits where four legs' loss was. The stop
  would fire early and kill a sequence the risk budget could still carry - defeating the exact
  purpose the reduction tiers exist for. MY FREEZE RECOMMENDATION IS WITHDRAWN.
BAR-CLOSE ENTRY'S ROLE: it makes the ladder confirmation-gated, so levels arrive on bar closes
  rather than ticks. Re-derive therefore has a naturally LOW-FREQUENCY clock, not a per-tick one.

RE-DERIVE TRIGGER SET - STRUCTURAL ONLY, NEVER PER TICK:
  RE-DERIVE on: a level opens (registers/adopts) | any leg closes (manual, TP, or DD-tier) |
    a Tier 3 PARTIAL close (lots change, ticket survives) | an input edit mid-sequence.
  DO NOT re-derive on: a new tick | a price move | a new bar with no structural change.
THE COMPUTATION EACH TIME:
  1. realised = P/L already banked this sequence
  2. remainingBudget = effectiveCap - |realised|      (effectiveCap = MIN of the two positive limits, D1)
  3. project the ladder FORWARD from the WORST SURVIVING ENTRY using the engine's own anchor
     + InpRecoveryIntervalPts, lots from the SEALED ComputeLevelLot(levelN)
  4. walk levels until cumulative DD >= remainingBudget
  5. boundary = that level's price, offset 10 POINTS on the safe side (points, never pips)
  6. write to every live leg via PositionModify

*** BLOCKER FOUND AT GATE 2 AND IT IS THE D3 DUPLICATION HAZARD MADE CONCRETE. ***
  ComputeRecoveryTrigger() (line 2227) CANNOT BE LOOPED TO PROJECT A GRID. Verified by reading
  it: it returns ONLY the NEXT single level, and it derives the anchor from the worst
  SURVIVING LIVE entry via PositionSelectByTicket. With only L1 open it cannot tell you where
  L5 will be. So the projection MUST walk the interval itself - which is precisely the second
  copy of the ladder maths D3 named as "the single biggest build risk in R1".
  ComputeLevelLot(levelN) IS reusable as-is (line 2081): levelN is a free parameter and it
  reads g_state.baseLot, so projected lots come from the sealed engine unchanged.
  => GATE 3 MUST extract the interval step into ONE shared helper used by BOTH
     ComputeRecoveryTrigger and the projection, so the two can never drift. A must-NOT row
     tests that the projected L-n price equals the price the engine actually trades to.

## LOCKED DECISION E9-R1-D5 (Jeff 2026-10-05): PURE RE-DERIVE - THE BOUNDARY MAY MOVE EITHER
## WAY, INCLUDING LOOSER. Chosen against my "ratchet" recommendation.
I recommended a ratchet (adopt only if TIGHTER, never retreat). Jeff chose pure re-derive.
HIS CHOICE IS THE ARITHMETICALLY FAITHFUL ONE: after the DD tiers bank a profit the sequence
  GENUINELY has more room, so the stop has earned the right to retreat. The cap then means
  "exactly 2% of what is still at risk" at all times, rather than "2% of the deepest grid
  this sequence ever had".
ACCEPTED CONSEQUENCES, recorded so neither is a surprise later:
  (1) THE STOP IS NOT MONOTONIC. A trader watching the line will see it move AWAY from price
      after a profitable tier close. This is correct behaviour, NOT a bug - it needs a clear
      log line stating realised P/L and remaining budget so the move is explainable.
  (2) The worst case is always EXACTLY the full cap, never less. A ratchet would often have
      ended better than the cap; pure re-derive spends the whole budget by design.
REJECTED (ratchet): would often stop a sequence tighter than the declared cap, wasting budget
  the reduction tiers had just freed - the same objection that killed the freeze option.

## LOCKED DECISION E9-R1-D6 (Jeff 2026-10-05): WHEN DDClose IS ENABLED THE DD BOUNDARY OWNS
## THE SL OUTRIGHT AND OVERWRITES A MANUAL SL. Chosen against my "tighter of the two" option.
JEFF'S CHOICE IS CONSISTENT WITH HIS OWN D2 CLARIFICATION ("InpStopLossPts CONCEDES - the
  DD-derived price becomes the stop. Two rules cannot both own the SL."). D6 extends that same
  single-owner principle from the INPUT stop to a HAND-PLACED stop. The cap is then absolute:
  nothing can loosen it and nothing can silently disable it, which is the failure class that
  created E9-R1 in the first place.
REJECTED (tighter-of-the-two, my recommendation): would honour b24 AND the cap, but it makes
  SL ownership conditional and therefore harder to reason about on a live chart.
REJECTED (manual always wins): a hand edit could silently exceed the declared cap.

*** CONSEQUENCE I OWE JEFF BEFORE THIS REACHES CODE - D6 IS IN TENSION WITH b24. ***
  b24 locks: "manual TP releases on structural change; manual SL PERSISTS" - rationale
  "trader's risk statement + level budget". D6 says the DD boundary overwrites that manual SL.
  THE REAL COST IS NARROW BUT SHARP: if the trader hand-sets a TIGHTER stop (say 207.500 when
  the boundary is 207.193), D6 OVERWRITES IT WITH A LOOSER PRICE. The EA would be undoing a
  deliberate decision to risk LESS, and loosening a stop is the one direction that costs money.
  SCOPE OF THE TENSION: b24 is NOT globally overridden. D6 applies ONLY while
  InpEnableDDClose is true. With DDClose off, b24's manual-SL-persists rule is untouched.
  => GATE 2 CARRIES THIS AS AN EXPLICIT ROW so the behaviour is tested, visible, and Jeff can
     revisit it on evidence rather than discovering it live. It must also LOG LOUDLY whenever
     it overwrites a tighter manual stop - a silent loosening is unacceptable even when locked.

## E9-R1 GATE 2 DRAFTED 2026-10-05: docs/R1_MATRIX.md, 51 ROWS, 6 GROUPS, AWAITING JEFF'S SEAL.
NO CODE until sealed (CLAUDE.md section 2). Groups: A arming/config (9), B grid projection (10),
C writing the SL (9), D re-derive triggers (10), E restart/state (5), F observability +
must-NOT regressions (8). 12 absence-type / must-NOT rows. Every locked decision D1-D6 has at
least one row that FAILS if the decision were implemented backwards.
THE DECISIVE ROW IS B-3 (the D3 duplication hazard): the projected L-n price must EQUAL the
price the engine actually trades to, verified by comparing the projection against the engine's
live trigger as each level opens. Gate 3 must extract ONE shared interval helper.
FOUR OPEN ITEMS CARRIED TO THE SEAL: (1) the 200-level iteration bound for
InpMaxRecoveryTrades=0; (2) offset constant vs a fourth input (matrix assumes constant 10
points); (3) C-5 visibility, the row where D6 loosens a tighter manual stop; (4) whether the
boundary is persisted or derived-only (recommend derived-only - no schema bump, and D4
re-derives at init anyway per E-1).
MACHINERY CONFIRMED REUSABLE BY READING IT, not assumed:
  ComputeLevelLot(levelN) 2081 - levelN is a free parameter, reads g_state.baseLot => REUSABLE
    AS-IS for projected lots, including its VOLUME_MAX/step/min clamping (matrix B-7).
  ComputeRecoveryTrigger 2227 - NOT loopable (returns only the NEXT level, anchored on the
    worst SURVIVING live entry via PositionSelectByTicket) => the blocker recorded in D4.
  SequenceFloatingPnL 3753 - sums POSITION_PROFIT + POSITION_SWAP, per-symbol by construction.
  BrokerStopsLevelPts 3533 - reuse for the C-6 stops-level clamp.
  Tick-value idiom (SYMBOL_TRADE_TICK_VALUE / TICK_SIZE with a tickSz<=0 -> _Point fallback,
    pattern at 2176-2179) - reuse for money-per-point; NO new money maths needed.
  Guard C VERIFIED enforced in three places (init 4808/4850, door 3389, per-level 2374), so
    matrix B-8 may assume non-decreasing lots - D3 said verify, do not assume. Verified.

## E9-R1 GATE 2 SEALED by Jeff 2026-10-05 ("sealed"). docs/R1_MATRIX.md rev 1, 51 rows.
FOUR OPEN ITEMS CARRIED ON THE STATED RECOMMENDATIONS (Jeff sealed without redirecting them),
now BINDING: (1) hard 200-level iteration bound when InpMaxRecoveryTrades=0, REFUSE TO ARM if
hit rather than truncate - a truncated grid puts the boundary where the engine would trade
straight through; (2) offset is a CONSTANT 10 points, NOT a fourth input; (3) C-5 stands as
locked per D6; (4) the boundary is DERIVED-ONLY, never persisted - no v5 schema bump.

## E9-R1 GATE 3 DRAFTED: docs/R1_PLAN_2026-10-05_gate3.md, target b45, +200..+240 lines.
*** THE CENTRAL FINDING: THE EA ALREADY HAS A STRUCTURAL-CHANGE CONCEPT AND IT ALREADY FIRES AT
EXACTLY THE EVENTS D4 NEEDS. *** b24's ReleaseManualTP(trigger) is called at level REGISTER
(2777), at the liveness PRUNE behind the `changed` flag (1028), and at the death-window offline
close (2906). The re-derive hook RIDES THAT EXISTING PATH rather than inventing a parallel one,
which makes matrix D-2 (no per-tick re-derive) and D-3 (no per-bar) true BY CONSTRUCTION instead
of by a guard that could be forgotten.

*** THE ONE GAP, AND IT IS ROW D-6 - FOUND BY READING THE SLICE PATH, NOT ASSUMED. ***
A TIER 3 PARTIAL CLOSE PASSES THROUGH NEITHER CHOKEPOINT. At 1645 PositionClosePartial
succeeds, the TICKET SURVIVES, levelCount is UNCHANGED, and NO ReleaseManualTP fires. Riding the
b24 hook alone would SILENTLY MISS D-6: the boundary would keep using PRE-SLICE lots, sit TOO
FAR from price, and UNDER-ENFORCE the cap - a loss cap quietly WIDER than the declared 2%.
=> Tier 3 gets its OWN explicit hook at 1656 (verified: that line is the post-success log and
the ticket is still selectable there). This is the single most important line in the plan.

B-3 ANTI-DUPLICATION MECHANISM (the biggest build risk, D3): extract the interval step from
ComputeRecoveryTrigger (lines 2256-2257, verified) into ONE shared helper NextLadderPrice(dir,
fromPrice), and REWRITE ComputeRecoveryTrigger to call it. Engine and projection then cannot
drift because only ONE copy of the interval maths exists.

VALIDATION SCOPE DECISION recorded: the A-6/A-7 refusal does NOT set g_configBlocked. b17's
config-block is a FULL TRADING FREEZE; a misconfigured DD cap must not freeze a live sequence
that other rules still protect. It refuses to ARM, loudly. b19-consistent.

## *** CORRECTION 2026-10-05: THE D3 WORKED EXAMPLE RECORDED THE INTERVAL IN THE WRONG UNIT.
## FOUND BY RECOMPUTING THE FIXTURE DURING THE b45 BUILD, NOT BY INSPECTION. ***
D3 records Jeff's GBPJPY settings as "Recovery Interval = 37" and claims the grid was
"reproduced EXACTLY by recompute". IT WAS NOT. Recomputing from 37 POINTS gives:
  L1 208.663 L2 208.626 L3 208.589 L4 208.552 L5 208.515, total DD L1..L4 = $3.04
versus the screenshot's L2 208.293 / L5 207.183 and -$30.44. WRONG BY EXACTLY 10x in BOTH
price spacing AND money - the signature of a points/pips unit error.
RECOMPUTED AT 370 POINTS (= 0.370 on a 3-digit pair) - EXACT MATCH ON EVERY FIGURE:
  L1 208.663 | L2 208.293 | L3 207.923 | L4 207.553 | L5 207.183   (all five, to the digit)
  lots 0.01 / 0.01 / 0.02 / 0.02 / 0.03, total 0.09
  DD L1..L4 at 207.183 = $30.4430 and 4810.0 JPY -> matches "Total DD: $-30.44" and the
  -4810.0 JPY intermediate EXACTLY.
WHAT ACTUALLY HAPPENED: "37" came from Jeff's external Shadow Grid Visualizer, which is
PIP-denominated. 37 pips on GBPJPY = 370 POINTS. The EA's InpRecoveryIntervalPts is in POINTS,
so to reproduce that grid the EA input must read 370, NOT 37.
*** THIS IS A LIVE INSTANCE OF THE EXACT HAZARD THE POINTS CONVENTION EXISTS TO CATCH, and it
reached a SEALED locked-decision document. *** It is also why the convention is enforced in a
path-scoped rules file rather than only in prose: the number looked plausible and survived a
seal. The arithmetic caught it; reading did not.
NO CODE CONSEQUENCE IN b45: the EA has always been points-only and NextLadderPrice multiplies
InpRecoveryIntervalPts by _Point, so the engine and the projection were both already correct.
THE ERROR WAS IN THE RECORDED EXAMPLE, NOT IN THE CODE OR THE DESIGN.
*** OPERATIONAL CONSEQUENCE FOR JEFF - CHECK THE LIVE CHARTS: *** if any instance has
InpRecoveryIntervalPts set from a pip-denominated figure, its ladder is 10x TIGHTER than
intended on 3- and 5-digit symbols. On GBPJPY, 37 would space levels 3.7 pips apart instead of
37. b45's Gate 4 must confirm the GBPJPY instance reads 370.
MATRIX IMPACT: B-1's expected boundary of 207.193 STANDS (207.183 + 10 points = 207.193), but
it holds only with the interval input at 370. The B-1 row now states the unit explicitly.

## b45 BUILT 2026-10-05 - GATE ZERO PENDING (Jeff compiles). 5659 lines, e5516ee1ce06dcde.
LINE DELTA +435 vs b44's 5224, against a Gate 3 ESTIMATE of +200..+240. I UNDERSHOT BY ~2x
and the reason is worth keeping: the estimate counted CODE and not the COMMENT BLOCKS. The R1
block carries the full D1-D6 rationale inline (why a broker-held SL beats an EA close, why the
projection must not own ladder maths, why the A-6 guard must not set g_configBlocked), plus the
D-6 Tier 3 explanation at its hook. That is deliberate - the next person to touch EnforceExits
must not have to find STATE.md to learn that the DD boundary owns the SL on purpose - but
future estimates should count comment lines explicitly rather than treating them as rounding.
WHAT WAS BUILT, 12 touch points as planned:
  1 NextLadderPrice()        2309 - THE single copy of the interval step (B-3). ComputeRecoveryTrigger
      was REWRITTEN to call it, so engine and projection cannot drift. This is the whole B-3 mitigation.
  2 DD_OFFSET_PTS 10 / DD_MAX_PROJECT 200 - constants, resolved at seal (not a 4th input).
  3 EffectiveDDCap()         3877 - MIN of the positive limits, 0.0 = not armed (A-2..A-5).
  4 MoneyPerPointPerLot()    3897 - the EXISTING tick-value idiom, no new money maths.
  5 SequenceRealisedLoss()   3914 - banked P/L from deal history since adoptionTime, filtered on
      magic + symbol. A net PROFIT returns negative, which WIDENS the budget - that IS D5.
  6 DDBoundaryPrice()        3945 - the projection. Anchors on the WORST SURVIVING entry (D-4),
      lots from SEALED ComputeLevelLot (B-2/B-7), spacing from NextLadderPrice (B-3), terminators
      input-cap (B-4) / budget / 200-bound-refuses (B-5), wrong-side guard (B-6), offset signed
      per direction (B-10), closeNow for a spent budget (D-9).
  7 AnnounceDDBoundary()     4072 - observability only, NO writes. Called from the FOUR structural
      sites and never from OnTick, which is what makes D-2/D-3 true BY CONSTRUCTION.
  8 EnforceExits injection   ~1838 - *** THE DESIGN CHANGE vs THE PLAN, AND IT IS A SIMPLIFICATION.
      The plan proposed a separate ApplyDDBoundary() writer. Reading the sealed modify loop showed
      it ALREADY does everything that writer needed: per-ticket idempotence (C-8), the
      TradeTargetLive no-send gate (C-7/E-4), min-distance deferral (C-6), retry+backoff, and the
      SL-exceeded market close. So the boundary is INJECTED INTO `sl` upstream of all of it and the
      SEALED loop writes it. One writer owns the SL, which is literally what D2/D6 demand ("two
      rules cannot both own the SL"), and ~60 lines of duplicated write/retry logic never existed.
      A second writer would also have FOUGHT the first one for the SL every tick.
  9 ValidateInputs guard     ~5265 - A-6/A-7. DELIBERATELY does not touch `ok`, so a bad DD cap
      does NOT set g_configBlocked (a full trading freeze) on a sequence other rules still protect.
 10 Dashboard "DD Cap SL" row ~4518 - boundary price + cap + levels afforded (F-1); absent when
      disabled (F-2); shows "NOT ARMED (no limit set)" for the A-6 case, making E9-R1 VISIBLE.
 11 README rewritten - the "you did not have a loss cap" warning replaced with shipped behaviour,
      including both surprises stated plainly (it overwrites a manual SL; the stop can retreat).
 12 Manifest + this record.
SELF-AUDIT BEFORE HANDING OVER (each checked, not assumed):
  ZERO Result*() reads in the entire R1 block -> no E9-Q3 exposure in new code.
  Both divisions are by _Point (MT5 guarantees non-zero); mpp is guarded before use; remaining<=0
    returns before any division (D-9).
  "pip" occurrences back to ZERO after rewording my own comment - the convention's own check
    stays usable.
  Brace delta -1 matches b44 EXACTLY (it is the `json += "}"` string literal, pre-existing).
  MQL5 is SINGLE-PASS: forward declarations added at 693 for AnnounceDDBoundary, EffectiveDDCap,
    SequenceRealisedLoss and DDBoundaryPrice, because EnforceExits (1838) calls all four from
    ABOVE their definitions. Without these the build does not compile.
  check_hygiene HOOK CAUGHT A REAL DEFECT: my edits wrote LF endings where MetaEditor needs
    CRLF. It failed (exit 2), I rebuilt the endings uniformly and matched b44's no-trailing-
    newline final byte exactly, and it now passes (exit 0). THE HOOK EARNED ITS KEEP - that
    would have been a compile failure on Jeff's machine, not a style nit.

## b45 GATE ZERO PASSED 2026-10-05 15:50:08 (Jeff compiled). XAUUSD.s M5, XAUUSDS, magic 715358.
"=== TRTM b45 init ===" so the bumped tag PROVES b45 is the file that ran. Self-test PASS (v5
schema round-trips, nothing broken). "Reconcile complete: FLAT" - genuine flat, no fixture, clean
baseline. Broker stops level 50 pts / freeze 0 (relevant to matrix C-6). NO ERROR, NO WARN.
TWO ROWS CLOSED ON THIS RUN, both absence-type:
  A-1 PASS - InpEnableDDClose is FALSE on this chart and there is NOT ONE DD log line. The
    feature is fully inert when off.
  F-7 PARTIAL - no per-tick DD traffic appeared.
AND ONE CORRECT SILENCE: AnnounceDDBoundary("init (restart re-derive)") is CALLED at OnInit but
  printed nothing, because the sequence is flat. That is the levelCount==0 guard working, NOT a
  missing call - worth recording so a future reader does not "fix" it.
*** SCOPE OF WHAT THIS PROVES: b45 LOADS AND DOES NO HARM. It verifies NOTHING about the cap
itself - DDClose is off and the chart is flat, so DDBoundaryPrice never executed. 49 of 52 rows
remain unverified. Do not let a clean init read as a working feature. ***

## b45 GATE 4 TEST PROCEDURE WRITTEN: docs/R1_TEST_PROCEDURE_b45.md (audience: Jeff at the
terminal). Four phases, ordered by RISK, cheapest and safest first:
  PHASE 1 - config guards, FLAT, ZERO RISK, no trades at all: A-6 (the E9-R1 failure itself),
    A-7 negative, A-2 percent only, A-3 USD only, A-4 both-lower-wins, A-5 tie, A-1 off.
  PHASE 2 - live sequence, real SL writes: B-1/B-2/C-1/C-3/F-1/F-3 on L1, C-2 concede,
    C-8+D-2+D-3 idempotence by absence, D-1/B-3 on L2, C-4/C-5 manual SL overwrite, D-10 flat.
  PHASE 3 - restart: E-1/E-2/E-4.
  PHASE 4 - the DD tiers: D-5/D-6/D-7. D-6 is the Gate 3 gap and the procedure says to report a
    MISSING Tier 3 line immediately - its absence means the cap is silently WIDER than set.
  BY INSPECTION (not Jeff's work): B-5, B-7, B-8, B-9, E-5, F-4, F-5, F-6.
TWO THINGS THE PROCEDURE PUTS FIRST, deliberately:
  (1) CHECK InpRecoveryIntervalPts ON THE LIVE GBPJPY CHART (matrix B-11). 37 would mean the
      ladder spaces levels 3.7 pips apart instead of 37 - a LIVE CONFIG issue independent of b45,
      and it would also make every GBPJPY boundary test read wrong.
  (2) Screenshots are MANDATORY on 1A/1C/1G and 2A: the DD Cap row is observable ONLY on screen
      and PanelDestroy() erases it on detach - the same lesson b44's A-7 taught.
PHASE 2 CARRIES AN EXPLICIT RISK STATEMENT rather than burying it: it opens a real position and
  lets the EA write a stop. Demo or minimum lot. InpStopLossPts is set to 300 ON PURPOSE so C-2
  can prove it concedes rather than being untested.

## b45 PHASE 1 RESULTS 2026-10-05 - A-6, A-4 and A-1 PASS ON LIVE EVIDENCE. Jeff ran 1A/1E/1G.
Source: the EA's OWN log, read directly from the live MT5 tree
(MQL5/Files/TRTM/log_XAUUSDS_715358_20261005.log). Jeff named a file I could not see, but the
EA writes its own, so no transcription was needed - Claude READS the MT5 tree, only WRITING is
denied. Worth keeping: the EA's own log is the better evidence channel for these phases.
XAUUSD.s M5, XAUUSDS, magic 715358, balance 2649.18. Four b45 inits in sequence, flat throughout,
NO position ever opened - zero risk, exactly as the procedure promised.

A-6 PASS (10:55:44) - THE E9-R1 DEFECT ITSELF, NOW LOUD. With InpEnableDDClose true and BOTH
  limits 0 the init printed, as LOG_ERROR:
    "Drawdown Auto Close is ENABLED but BOTH limits are 0 (Max DD in % of Balance = 0, Max DD in
     USD = 0) - there is NO cap to enforce, so NOTHING will fire. THE DRAWDOWN CAP IS NOT ARMED.
     Set Max DD in % of Balance (e.g. 2) or Max DD in USD."
  Correct LEVEL (ERROR, not INFO) and correct PLACEMENT - it lands BEFORE the self-test line,
  i.e. inside ValidateInputs, which is where the arming decision belongs.
  *** AND THE SCOPE DECISION IS PROVEN: "Init complete - b45 (adoption, exits, recovery active)"
  on the SAME run. The EA did NOT config-block. A misconfigured DD cap refuses to ARM and
  everything else keeps running - the deliberate choice recorded at Gate 3, now evidenced
  rather than asserted. THIS IS THE ROW THE WHOLE BUILD EXISTS FOR: on 2026-09-xx this exact
  configuration was SILENT and Jeff believed he had a 2% loss cap.

A-4 PASS (10:56:56) - BOTH LIMITS SET, LOWER WINS, AUDITED TO THE CENT:
    "Drawdown Auto Close ARMED: effective cap $20.00 (percent limit $52.98 (2.00% of balance
     2649.18) vs USD limit $20.00 -> the LOWER (tighter) wins). Enforced as a BOUNDARY SL every
     position adopts (broker-held, so it fires even if MT5 is closed). Stop Loss (points)
     concedes to this boundary while enabled."
  RECOMPUTED INDEPENDENTLY: 2649.18 * 0.02 = 52.9836 -> $52.98 as logged. MIN(52.98, 20.00) =
  20.00 as logged. The percent limit is genuinely the LOOSER one here (52.98 > 20.00), so this
  is a REAL test of the MIN rule and not a coincidence - a buggy "percent always wins" would
  have printed 52.98 and been caught. Both candidates named, the winner named, the reason named.
  A-2 (percent-only) and A-3 (USD-only) are NOT closed by this run - this is the both-set row.

A-1 PASS, absence (10:57:37) - InpEnableDDClose back to false: NOT ONE DD line in the whole
  init. Stronger than the Gate Zero instance because the row had been VISIBLE in the two runs
  immediately before, so this proves the feature goes fully inert again, not merely that it
  never started.

NOT YET VERIFIED and NOT to be inferred from the above: A-7 (negative limit), A-2, A-3, A-5
  (tie), and F-1/F-2 - the DASHBOARD rows. The dashboard is observable ONLY on screen and no
  screenshot arrived, so F-1/F-2 stay OPEN regardless of how the log reads.

## b45 F-1 and F-2 PASS ON SCREEN 2026-10-05 (Jeff's 1A and 1E dashboard screenshots).
These rows are observable ONLY on the dashboard - PanelDestroy() erases the panel on detach, so
they can never be closed from a log. Captured before detaching, the b44 A-7 lesson applied.

F-2 PASS (1A capture, both-limits-0) - "DD Cap SL   NOT ARMED (no limit set)" rendered in AMBER
  (COL_WARN), and *** THE FOUR ORDER BUTTONS ARE GREEN AND CLICKABLE *** - BUY, SELL, PEND BUY,
  PEND SELL all live. This is the A-6 scope decision VISIBLE ON SCREEN rather than inferred from
  a log line: the cap refuses to arm while trading stays fully enabled. Amber is the WARNING
  colour, not the disabled colour, which is the correct b14 language (gray = config-blocked, and
  nothing here is gray). The E9-R1 failure is now impossible to miss at a glance.
F-1 PASS (1E capture, pct 2 + usd 20) - "DD Cap SL   $20.00 cap (flat)" in GREEN (COL_BUY_ARM).
  The dashboard INDEPENDENTLY reports the same effective cap the log computed via
  MIN($52.98, $20.00) - two separate code paths (PanelRefresh's own EffectiveDDCap call vs
  ValidateInputs') agreeing on one number. The "(flat)" suffix is the levelCount==0 branch, which
  is correct: no sequence exists, so there is no boundary price to show yet.
RIDE-ALONG OBSERVATION, worth keeping: both captures show "Interval  300 pts - max -", i.e.
  XAUUSD.s reads 300 POINTS and the dashboard renders the unit explicitly. The points convention
  holds on screen, not just in the inputs. (This is XAUUSD.s, NOT the GBPJPY instance B-11 is
  about - that one is still unchecked.)
PHASE 1 DISPOSITION: A-1, A-4, A-6, F-1, F-2 CLOSED on live evidence (5 rows).
  STILL OPEN from Phase 1: A-2 (percent only), A-3 (USD only), A-5 (tie), A-7 (negative).
  None of these is implied by the rows above - A-4 exercises the BOTH-SET path only.

## *** LOCKED DECISION E9-R1-D7 (Jeff 2026-10-05): THE BOUNDARY IS SOLVED TO THE EXACT PRICE
## WHERE DRAWDOWN EQUALS THE CAP. It is NOT snapped to a projected level. ***
FOUND BEFORE PHASE 2 RAN, by precomputing what the XAUUSD.s boundary SHOULD be so Jeff could
check the EA against an independent number instead of taking its word. The precompute exposed
a defect in b45's own logic - the test design caught it, not the test.

THE DEFECT IN b45 AS BUILT: DDBoundaryPrice walks the ladder and stops at the FIRST level whose
cumulative DD >= the budget. When the budget runs out BETWEEN two levels, that level OVERSHOOTS.
  WORKED CASE, XAUUSD.s, cap $20, L1 BUY 0.01 @ 4000.00, interval 300 pts, Incremental +0.01
  (money per point per 1.00 lot = $1.00, so $0.01/pt on a 0.01 lot):
    L2 @ 3997.00 -> cumulative DD $3.00
    L3 @ 3994.00 -> cumulative DD $12.00    budget NOT yet spent
    L4 @ 3991.00 -> cumulative DD $30.00    <- b45 puts the boundary HERE
  => a $20 cap would realise a $30 LOSS. 50% over the declared number, and worse on wider
  intervals or steeper lot ladders. "Max DD in USD = 20" would not mean 20.

WHY D3's EXAMPLE NEVER EXPOSED IT: Jeff's GBPJPY grid spent its budget EXACTLY at a level
  (DD at L5's price = $30.44 = exactly 2%). A boundary snapped to that level IS the exact
  answer there, so level-snapping and exact-solving agree on that one fixture and disagree
  everywhere else. A worked example that lands on a boundary cannot test the general case.

D3 ALREADY DEMANDED OPTION C IN WORDS - this is a correction to the CODE, not to the decision:
  "the boundary IS the bottom of the affordable ladder. The 2% is honoured PRECISELY, not
  approximately." b45 honoured it approximately.

THE FIX: find the BRACKET (the last level whose DD is under budget, and the next one that would
  exceed it), then SOLVE the closed-form price inside that bracket over the legs open AT THAT
  DEPTH. The arithmetic is the one already recorded in D2 - sequence P/L is LINEAR in price
  between levels, because no new leg opens inside a bracket:
      price = bracketPrice - dir * (remainingAtBracket) / (mpp * lotsOpenInBracket) * _Point
  Worked on the case above: at L3 (3994.00) DD is $12, 0.03 lots are open, $8 of budget remains,
  $8 / (0.03 * $1.00/pt) = 266.67 pts -> 267 pts -> 3994.00 - 2.67 = 3991.33, then the 10-point
  offset -> 3991.43. Realised loss at that stop = EXACTLY $20.00.
REJECTED (B) snap to the PREVIOUS level (L3, $12): never exceeds the cap, simplest change, but
  leaves 40% of the budget unspent in this case and kills the sequence earlier than the risk
  statement requires.
REJECTED (A) keep b45 as built: the realised loss exceeds the number the trader set, which is
  the one direction a LOSS CAP must never err in.
EQUIVALENCE CHECK (required of the fix): on D3's GBPJPY fixture, where the budget lands exactly
  on L5, option C MUST still return 207.183 + 10 pts. If it does not, the solve is wrong.

## *** b46 2026-10-05: TWO REAL DEFECTS IN b45's PROJECTION, BOTH FOUND BEFORE PHASE 2 RAN. ***
Neither was found by running the test. They were found by PRECOMPUTING what the boundary SHOULD
be so Jeff could check the EA against an independent number. THE TEST DESIGN CAUGHT THEM, and
that is the whole argument for computing expected values before a live run rather than after.

DEFECT 1 - BOUNDARY SNAPPED TO A LEVEL AND OVERSHOT THE CAP (fixed per locked D7, option C).
  b45 stopped at the FIRST level whose cumulative DD >= budget. When the budget runs out BETWEEN
  levels that level overshoots: on XAUUSD.s with a $20 cap the stop landed where the loss was
  $30. Now SOLVED in closed form inside the bracket - P/L is linear between levels because no
  leg opens there - so the realised loss equals the cap EXACTLY.

*** DEFECT 2 - OFF-BY-ONE: EVERY PROJECTED LEG WAS OPENED AT THE PRICE OF THE LEVEL ABOVE IT. ***
  THE MORE SERIOUS OF THE TWO, and it would have been invisible without the D7 equivalence check.
  b45 did: open leg at px -> THEN step. So L2 was recorded at L1's entry, L3 at L2's, and so on.
  Entries too HIGH => losses OVERSTATED => the boundary sat TOO CLOSE TO PRICE and would have
  stopped the sequence out EARLY, far short of the budget the trader allocated.
  CAUGHT BY ARITHMETIC, not by reading: the b45 loop made the DD at GBPJPY L4's price read
  $28.10, where Jeff's own fixture proves it is $16.39. Nearly double.
  THE b45 LADDER vs THE TRUTH (GBPJPY fixture, DD at each level price):
      level price   b45 read    TRUTH (Jeff's fixture)
      208.293       $4.68       $2.34
      207.923       $14.05      $7.03
      207.553       $28.10      $16.39
      207.183       $49.18      $30.44   <- the recorded, screenshot-confirmed figure
  FIX: STEP FIRST, THEN OPEN. The engine opens L(n+1) only once price has TRAVELLED the
  interval, so the projection must do the same.

BOTH FIXES VERIFIED BY SIMULATING THE EXACT b46 LOOP AGAINST BOTH FIXTURES:
  GBPJPY (D7 equivalence, the REQUIRED check): DD walk now reads
    $0.00 -> $2.34 -> $7.03 -> $16.39 -> $30.44, MATCHING Jeff's fixture at every step, and
    solves to 207.1830 - D3's answer to the digit. Loss at that price $30.4430 = the cap.
    *** EQUIVALENCE HOLDS. *** This is exactly what D7 demanded of the fix.
  XAUUSD.s cap $20, interval 300, Incremental +0.01, L1 0.01 @ 4000.00:
    $0 -> $3 -> $12 -> $30, bracket solve -> 3992.0000, loss there EXACTLY $20.0000,
    boundary with the 10-point offset = 3992.10.

WHAT THIS SAYS ABOUT b45's GATE ZERO PASS: a clean compile and a clean init proved only that
  b45 LOADED. The projection never executed (flat chart, DDClose off), so neither defect could
  surface. The five rows closed in Phase 1 (A-1/A-4/A-6/F-1/F-2) are all CONFIG-path rows and
  REMAIN VALID - none of them touches DDBoundaryPrice. Nothing is withdrawn.
BUILD: b46, sha256_16 df5d2ae97c3137a7, 5701 lines (b45 was e5516ee1ce06dcde / 5659, +42).
  GATE ZERO PENDING - Jeff compiles.

## b46 GATE ZERO PASSED 2026-10-05 16:36:34. XAUUSD.s M5, XAUUSDS, magic 715358, balance 2649.18.
"=== TRTM b46 init ===" confirms the bumped tag ran. Self-test PASS (v5 schema intact after the
D7 changes). Reconcile FLAT, state file a clean flat marker (levelCount 0, tickets []). Cap
re-armed with IDENTICAL arithmetic to the b45 run: "$20.00 (percent limit $52.98 (2.00% of
balance 2649.18) vs USD limit $20.00 -> the LOWER (tighter) wins)". NO ERROR, NO WARN.
WHAT THIS DOES AND DOES NOT PROVE: it proves b46 compiles and loads and that the b46 edits did
NOT disturb the config path - A-4's arithmetic is byte-identical across both builds, which is
the regression check that matters most after touching DDBoundaryPrice. It proves NOTHING about
the projection: the chart is FLAT, so DDBoundaryPrice still has not executed once on live data.
B-12 and B-13 remain UNVERIFIED on the terminal; both are so far only proven by simulation.

## *** LOCKED DECISION E9-R1-D8 (Jeff 2026-10-05): levelsAfforded COUNTS ONLY THE LEVELS THAT
## CAN ACTUALLY OPEN - those on the OPEN SIDE of the boundary. b47. ***
JEFF CAUGHT THIS ON THE PHASE 2 PRE-COMPUTE, BEFORE A SINGLE TRADE WAS PLACED: "isn't this
should be just 3? because the SL is in between 3 and 4 hence we should not be openning L4".
He is right, and it is a real defect, not a wording quibble.
THE DEFECT: both sites assigned `levelsAfforded = liveN + projN` AFTER the loop had already
  appended the leg at px to projN - so the count INCLUDED THE LEVEL THE STOP PREVENTS.
  XAUUSD.s worked case (BUY 0.01 @ 4165.23, interval 300, cap $20): boundary solves to 4157.33,
  but L4's price is 4156.23, BELOW the stop. Price reaches 4157.33 first and the sequence closes,
  so L4 can NEVER exist. The sequence only ever holds L1, L2, L3. Code said 4, truth is 3.
WHY IT MATTERS AND IS NOT COSMETIC: the dashboard "N lvl" is the trader's AT-A-GLANCE read of
  how deep the grid can go. Reporting 4 when the budget buys 3 MISSTATES THE RISK PICTURE. It is
  also the same class of error as B-13 - counting a level the engine never trades to.
THE FIX (both sites): count levels whose price sits on the OPEN side of the boundary -
  entry > b for a BUY, entry < b for a SELL - computed AFTER b is known. Applied to BOTH the
  budget branch and the B-4 InpMaxRecoveryTrades terminator branch, which had the identical
  flaw (its offset also puts the boundary above the capped grid's last level).
*** THE GBPJPY FIXTURE CONFIRMS THE FIX AGAINST JEFF'S OWN EARLIER REASONING. *** The count
  there goes 5 -> 4, and D3 already said exactly that: "the stop fires BEFORE L5 opens, so the
  loss is capped on FOUR positions rather than five". The code had been reporting 5. b47 now
  reports 4, matching the analysis Jeff locked weeks before the code existed.
BOUNDARY PRICES ARE UNCHANGED BY THIS FIX - verified on both fixtures: GBPJPY still 207.193
  (D7 equivalence HOLDS), XAUUSD.s still 4157.33. Only the COUNT corrects.
BUILD: b47, sha256_16 7de8801631a76a11, 5726 lines (b46 was df5d2ae97c3137a7 / 5701, +25).
  GATE ZERO PENDING.

## b47 PHASE 2 PRE-COMPUTE (the independent number Jeff checks the EA against).
XAUUSD.s BUY L1 0.01 @ 4165.23, interval 300 pts, Incremental +0.01, cap $20, money/pt/lot $1.00:
    L1 4165.23  0.01 lots open  cumDD $0.00
    L2 4162.23  0.03            $3.00
    L3 4159.23  0.06            $12.00
    L4 4156.23  0.10            $30.00   <- budget spent BETWEEN L3 and L4 (the D7 case)
  SOLVE: overshoot $10.00 at L4 on 0.10 lots -> 100 pts -> 4157.23; +10 pt offset -> 4157.33.
  LOSS AT THAT STOP = EXACTLY $20.0000. LEVELS AFFORDED = 3 (L4 is below the stop).
  INVARIANTS that do not depend on the exact fill: 790 points from entry, 3 levels afforded.
  InpStopLossPts 300 would put the SL at 4162.23 - if the log shows THAT, C-2 has FAILED.
  NOTE the DD boundary is far WIDER than the 300-pt input stop (790 vs 300), which is correct:
  it is sized for the whole anticipated grid, not for L1 alone. So this run also exercises the
  C-5 LOOSENING path, on a COMPUTED stop rather than a manual one.

## b47 GATE ZERO PASSED 2026-10-05 16:43:49. Clean init, self-test PASS, Reconcile FLAT.
Cap arithmetic BYTE-IDENTICAL to the b45 and b46 runs ("$20.00 ... percent limit $52.98 (2.00%
of balance 2649.18) vs USD limit $20.00 -> the LOWER (tighter) wins"), which is the regression
check that matters after touching DDBoundaryPrice three builds running. NO ERROR, NO WARN.
AS WITH b45/b46 THIS PROVES ONLY THAT b47 LOADS: the chart is FLAT and DDBoundaryPrice has STILL
never executed on live data. D7, D8, B-12 and B-13 remain proven ONLY BY SIMULATION.

## *** b47 PHASE 2 - THE PROJECTION'S FIRST LIVE EXECUTION. EVERY NUMBER MATCHES THE
## PRE-COMPUTE EXACTLY. 2026-10-05 11:44:31, XAUUSD.s, ticket 892866876. ***
L1 BUY 0.01 @ 4162.30 (deal 556607142). Settings: cap $20 (USD limit tighter), interval 300 pts,
Incremental +0.01, InpStopLossPts 300 DELIBERATELY NON-ZERO so C-2 could be proven, tiers OFF.
INDEPENDENT RECOMPUTE FROM THE ACTUAL FILL - every figure audited, none taken on trust:
    L1 4162.30  0.01 lots open  cumDD $0.00
    L2 4159.30  0.03            $3.00
    L3 4156.30  0.06            $12.00
    L4 4153.30  0.10            $30.00   <- over budget; budget spent INSIDE the L3-L4 bracket
  SOLVE: overshoot $10.00 at L4 on 0.10 lots -> 100 pts -> 4154.30; +10 pt offset -> 4154.40.
  *** LOG SAYS SL 4154.40. EXACT MATCH TO THE CENT. ***

ROWS CLOSED ON LIVE EVIDENCE:
  B-1  PASS - boundary computed from the projected grid, logged with cap/realised/remaining.
  B-12 PASS - THE D7 BRACKET SOLVE, LIVE. The budget ran out BETWEEN L3 and L4 (exactly the
    case b45 got wrong) and the EA solved 4154.40 rather than snapping to L4's 4153.30.
    b45 would have placed the stop 110 points further out.
  D8   PASS - "3 level(s) afforded", NOT 4. Jeff's catch, now proven on the terminal: L4 at
    4153.30 is BELOW the 4154.40 stop and can never open.
  C-1  PASS - "Exits applied to ticket 892866876: TP 4165.30 SL 4154.40".
  C-2  PASS - *** InpStopLossPts CONCEDED. *** The computed SL was 4159.30 (entry - 300 pts,
    confirmed by recompute) and the log names it: "DD boundary 4154.40 is LOOSER than the
    COMPUTED SL 4159.30 and REPLACES it". The input stop lost, exactly as D2 requires.
  C-5  PASS - the LOOSENING WARN fired, naming both prices, the cap and the level count. This
    is the row Jeff accepted under D6 and it is never silent.
  F-3  PASS - the line carries cap $20.00 and 3 level(s) afforded; no bare assertion.
  D-1  PARTIAL - the announcer fired on L1 registration; L2 still needed for the full row.
SANITY CHECKS ALSO RECOMPUTED: TP 4165.30 = entry + 300 pts, and "projected at TP +3.00" =
  300 pts x $0.01/pt on a 0.01 lot. Both exact.

*** ONE HONEST DISCREPANCY, RECORDED RATHER THAN ROUNDED AWAY: THE REALISED LOSS AT THE STOP IS
$19.00, NOT $20.00. *** The bracket solve prices the overshoot using the lots open AT L4's price
(0.10, which INCLUDES L4) - but L4 never opens, because the stop sits above it. So only L1+L2+L3
(0.06 lots) are alive at 4154.40, and 0.06 lots x 790 pts... no: L1 loses 790 pts x $0.01 =
$7.90, L2 490 x $0.01 = $4.90... the three-leg total is $19.00.
  DIRECTION OF THE ERROR: CONSERVATIVE. The cap is honoured at $19 of a $20 budget - it stops
  $1 EARLY, never late. For a LOSS CAP that is the correct direction to err.
  IT IS THE DIRECT CONSEQUENCE OF D8: the same off-by-one that made the COUNT read 4 makes the
  solve price one extra leg. D8 fixed the count; the solve still uses the over-budget bracket's
  lots. Fixing it would mean solving against the legs that SURVIVE the stop, which is a
  fixed-point problem (the lot set depends on the boundary, which depends on the lot set).
  PARKED DELIBERATELY, NOT OVERLOOKED: a $1-conservative cap is not worth a fixed-point solver,
  and the error shrinks as the grid deepens. Raised as E9-R1-Q1 for Jeff to judge.

## *** CORRECTION ON THE RECORD: MY "$19.00, CONSERVATIVE" CLAIM ABOUT THE b47 LIVE RUN WAS
## WRONG. THE CAP WAS EXCEEDED BY $3.40. *** I mis-stated the lot ladder when I first checked.
RECOMPUTED PROPERLY from ComputeLevelLot(Incremental) = base + (levelN-1)*step:
  L1 0.01 @ 4162.30 | L2 0.02 @ 4159.30 | L3 0.03 @ 4156.30 | L4 0.04 @ 4153.30
  At the b47 boundary 4154.40 the legs ALIVE are L1, L2, L3 (L4 is below the stop):
    L1 790 pts x 0.01 = $7.90 | L2 490 x 0.02 = $9.80 | L3 190 x 0.03 = $5.70
    TOTAL $23.40 against a $20.00 cap -> *** OVER BY $3.40 ***
THE DIRECTION IS THE ONE A LOSS CAP MUST NEVER ERR IN, so this is a DEFECT, not a parked
nicety. E9-R1-Q1 as I first framed it ("conservative by $1, probably not worth fixing") is
WITHDRAWN - it was built on my own bad arithmetic and would have left a cap that overshoots.

## LOCKED DECISION E9-R1-D10 (b48): THE BRACKET SOLVE USES THE LOTS THAT SURVIVE THE STOP.
ROOT CAUSE: b46/b47 subtracted the overshoot using `openLots` - the lot total measured AT px,
  which INCLUDES the leg opening at px. But the solved boundary lands ABOVE px, so that leg
  NEVER OPENS. Dividing by too LARGE a lot figure returns too LITTLE price, leaving the stop
  too DEEP. Live: $10 overshoot / 0.10 lots = 100 pts -> 4154.40, when only 0.06 lots are alive.
THE FIX - re-solve from the BRACKET TOP instead of walking back from the bottom:
    budgetLeft = remaining - prevDD            (budget still unspent at the bracket top)
    travel     = budgetLeft / (mpp * prevLots) (prevLots = legs alive INSIDE this bracket)
    boundary   = prevPx - dir * travel         (clamped so it never passes px)
  prevDD/prevLots are captured at the step-forward point BEFORE the next leg is appended, so
  they describe exactly the leg set a stop inside the next bracket would close. Self-consistent:
  the solve is linear in precisely the legs it prices.
VERIFIED ON BOTH FIXTURES:
  XAUUSD.s LIVE case -> boundary 4155.07, loss on the 3 surviving legs $19.4000, WITHIN the
    $20 cap. (b47: 4154.40 / $23.40, OVER.)
  GBPJPY D7 equivalence -> STILL 207.193, loss $30.0633 within the $30.44 cap. EQUIVALENCE HOLDS.

## LOCKED DECISION E9-R1-D9 (b48): THE PROJECTION ROWS MUST SHOW THE DD BOUNDARY.
FOUND ON JEFF'S PHASE 2 DASHBOARD SCREENSHOT: "Proj at TP / SL" read "+3.00 / -3.00" while the
  stop the EA had just written was 4154.40, where L1 alone loses $7.90. -3.00 is the loss at
  4159.30 - the CONCEDED 300-point input stop the boundary had already overridden.
CAUSE: the DD boundary is a FOURTH SL owner (after computed, manual, trail) and b45 added it
  without extending the two projection paths. Both substituted manualSL and the trail ratchet
  but not the boundary, so they projected from ComputeTargets' raw value.
  *** THIS IS EXACTLY THE DEFECT b26 FIXED FOR THE MANUAL TP *** ("Proj at TP froze on computed
  while the sequence ran on the manual target") - the same lesson, a new owner. The b26
  principle is "the projection reflects the value actually in charge".
WHY IT MATTERS: "Proj at SL" is the trader's read of what the stop COSTS. Understating it is
  the wrong direction. The SL ROW itself was already correct (4154.40) because b21 made it read
  the LIVE BROKER stop - only the PROJECTION was stale, which is why it survived six builds.
FIXED IN BOTH PLACES so the engine log and the dashboard cannot disagree: PanelRefresh (the
  display) and LogStructure (the engine-side twin, which printed "at SL -3.00" in the 11:44:31
  log). Both gated on InpEnableDDClose && !trailingActive, matching the ownership order.
BUILD: b48, sha256_16 dc292653bb695d4c, 5785 lines (b47 7de8801631a76a11 / 5726, +59).

## *** b48 GATE ZERO + E-1/E-2/D9/D10 ALL CLOSED ON ONE LIVE RESTART, 2026-10-05 16:56:06. ***
Jeff compiled b48 WITH THE b47 POSITION STILL OPEN - deliberately, so the restart re-derive
would both recover the boundary AND tighten the b47 stop that sat $3.40 past the cap. Ticket
892913263, XAUUSD.s BUY 0.01. Entry 4164.92 (derived: computed SL 4161.92 = entry - 300 pts;
cross-checked by TP 4167.92 = entry + 300 pts - both exact).
INDEPENDENT RECOMPUTE, every figure audited:
    L1 4164.92  0.01 lots  $0.00 | L2 4161.92  0.03  $3.00 | L3 4158.92  0.06  $12.00
    L4 4155.92  0.10  $30.00  <- over budget, so the budget is spent INSIDE the L3-L4 bracket
  D10 SOLVE from the bracket top: budgetLeft = 20.00 - 12.00 = $8.00 on prevLots 0.06
    -> 8.00 / (1.00 x 0.06) = 133.33 pts -> 4158.92 - 1.333 = 4157.59; +10 pt offset = 4157.69.
  *** LOG SAYS 4157.69. EXACT MATCH. ***

ROWS CLOSED:
  E-1 PASS - "DD boundary re-derived after init (restart re-derive): 4157.69 ... 3 level(s)
    afforded". The boundary is DERIVED-ONLY and this is where a restart recovers it. The
    broker held the old stop the whole time the EA was down - the D2 advantage, now evidenced.
  E-2 PASS - the recomputed boundary DIFFERED from the one on the position (b47 wrote 4154.40
    at the old entry) and RE-DERIVE WON: the C-5 WARN fired and "Exits applied ... SL 4157.69"
    rewrote it. Exactly what D5 requires.
  D10 PASS - *** THE b47 CAP BREACH IS GONE. *** Loss at 4157.69 on the 3 surviving legs =
    $19.4000 against the $20.00 cap. WITHIN CAP. b47's equivalent was $23.40, OVER by $3.40.
  D9 PASS - "Structure: 1 level(s), 0.01 lots | projected at TP +3.00 | at SL -7.23".
    RECOMPUTED: L1 alone at 4157.69 = 723 pts x $0.01 = $7.23. EXACT. Before b48 this line read
    "-3.00" - the loss at the CONCEDED 300-pt stop, not at the stop the EA had actually written.
    The engine-side twin of the dashboard fix is proven by its own number.
  C-2/C-5 PASS AGAIN on a fresh entry - "DD boundary 4157.69 is LOOSER than the computed SL
    4161.92 and REPLACES it". The input stop conceded and the loosening was announced.
  E9-M1 RIDE-ALONG (b41, sealed): "broker SL 4157.02 is the EA's OWN last applied value, not a
    trader edit; computed 4161.92 re-asserts". The b41 discriminator did its job across this
    restart - a sealed row re-confirming itself on new evidence, unprompted.
NOTE on 4157.02 vs b47's logged 4154.40: the position was re-opened between the two runs (new
  ticket 892913263 vs 892866876), so the broker SL belongs to the newer entry. Not a discrepancy.

## *** LOCKED DECISION E9-R1-D11 (Jeff 2026-10-05): THE BOUNDARY IS PRICED ON THE LEGS THAT
## ARE ACTUALLY OPEN, NOT ON THE PROJECTED GRID. *** SUPERSEDES D3's projection basis.
JEFF, after the 12:36:54 live stop-out: "This is a grid and the SL is our boundary. L1 closing
at $7 means we take out the chance that it could recover + we still have space for level 2. The
$20 cap was supposedly for the ACCUMULATED drawdown, not a drawdown for each level. So until we
reach the set drawdown autoclose setting we can let recovery levels open up."
HE IS RIGHT AND THIS IS A DESIGN ERROR I SHOULD HAVE CAUGHT AT GATE 2, not a coding slip.

THE EVIDENCE (ticket 892942174, XAUUSD.s BUY 0.01 @ 4168.19, cap $20, stop 4160.96):
  The boundary was computed assuming that AT 4160.96 the grid would hold
    L1 0.01 @ 4168.19 ($7.23) + L2 0.02 @ 4165.19 ($8.46) + L3 0.03 @ 4162.19 ($3.69) = $19.38
  WHAT WAS ACTUALLY OPEN AT 4160.96: L1 ALONE, 0.01 lots. Realised loss $7.59 (with 36 pts of
  slippage past the stop) = 38% OF THE CAP. $12.41 of budget UNSPENT.
  AND L2's TRIGGER 4165.19 HAD ALREADY BEEN PASSED - price travelled 459 pts beyond it.
  WITH ONE LEG, $20 ACTUALLY SITS AT 4148.19: $20 / ($1.00 x 0.01) = 2000 points, not 723.
  THE STOP FIRED 1277 POINTS EARLY.

WHY D3 WAS WRONG, STATED PLAINLY: D3 placed the stop where the FULL ANTICIPATED GRID would
  collectively lose the cap, and assumed the grid would FILL IN as price moved against the
  sequence. It does not necessarily fill: InpBarCloseEntry (default TRUE) gates every recovery
  level on a CONFIRMED bar close on InpRecoveryTF (M15 here), so price can travel 759 points -
  past L2's trigger and almost to L4's level - with the sequence still one leg deep. The
  boundary then fires on a price that only REPRESENTS the cap in a world where the grid filled.
  *** THE CAP IS ON ACCUMULATED DRAWDOWN, SO IT MUST BE MEASURED ON POSITIONS THAT EXIST. ***
  A grid's whole purpose is that losing legs are recovered by later ones; cutting at 38% of the
  budget removes exactly the chance the grid exists to create.

D11, THE NEW BASIS: boundary = the price at which the CURRENTLY OPEN legs collectively lose the
  remaining budget. Closed form, no projection:
      boundary = VWAP - dir * remainingBudget / (mpp * liveLots) * _Point
  and it RE-DERIVES on every structural change (D4 unchanged), so:
      L1 only, 0.01 lots -> $20 at 4148.19 (2000 pts away)
      + L2,    0.03 lots -> the same $20 is reached SOONER; the stop TIGHTENS toward price
      + L3,    0.06 lots -> tighter again
  THE STOP MOVES TOWARD PRICE AS THE GRID DEEPENS. That is correct and is the inverse of the
  b45-b48 behaviour: more lots = the cap is reached in less travel.
TWO PROPERTIES THIS BUYS:
  (1) the cap is honoured EXACTLY at every depth, not only in the hypothetical filled grid;
  (2) A LEVEL CAN NEVER BE SKIPPED BECAUSE THE STOP SAT ABOVE ITS TRIGGER - the failure mode
      that killed this sequence with budget to spare.
WHAT SURVIVES FROM D3: nothing of its projection basis. The ladder projection, NextLadderPrice
  reuse (B-3), the levelsAfforded count (D8) and the bracket solve (D7/D10) were all machinery
  built to serve the projected-grid boundary. D11 needs NONE of it for the boundary itself -
  the arithmetic is one line. The projection may still earn its place as a DISPLAY ("how deep
  can this grid go before the cap?"), which is a separate question for Gate 2.
WHAT SURVIVES UNCHANGED: D1 (scope/MIN cap), D2 (enforced as a broker-held SL), D4 (re-derive on
  structural change), D5 (may move either way), D6 (owns the SL), D9 (projections show it).

## b49 BUILT 2026-10-05: D11 implemented. 36ea98b0dc89170e / 5662 lines (b48 5785, *** -123 ***).
THE BUILD REMOVES MORE THAN IT ADDS. DDBoundaryPrice goes from a 210-line grid-projection walk
to a ~40-line closed form, because D11 needs no projection at all:
    travelPts = remaining / (mpp * liveLots);   boundary = VWAP -/+ travelPts * _Point  (+offset)
VERIFIED ON THE VERY SEQUENCE THAT EXPOSED THE DEFECT (ticket 892942174):
    L1 only  0.01 lots -> 2000 pts -> boundary 4148.29   loss there $19.90 of the $20 cap
    + L2     0.03 lots ->  667 pts -> boundary 4159.62   (stop TIGHTENS toward price)
    + L3     0.06 lots ->  333 pts -> boundary 4160.96   loss there $19.40 of the $20 cap
  *** b48 PUT THE STOP AT 4160.96 WITH ONE LEG OPEN. D11 PUTS IT AT 4148.29 - 1267 POINTS
  FURTHER AWAY - AND THE 4160.60 LOW WOULD NOT HAVE STOPPED THE SEQUENCE OUT. ***
  STRIKING CROSS-CHECK: at THREE legs D11 returns 4160.957, i.e. essentially b48's 4160.96.
  The two agree EXACTLY at the depth b48 assumed, and differ everywhere else. That is the
  clearest possible statement of what was wrong: b48 priced a 3-leg stop onto a 1-leg sequence.
CODE REMOVED AND WHY IT IS SAFE:
  DD_MAX_PROJECT - deleted. It bounded the projection walk; there is no walk. Matrix B-5
    (pathological-settings refusal) RETIRES with it - there is no loop to run away.
  The ladder walk, prevPx/prevDD/prevLots bracket state, the D7 bracket solve and the D10
    surviving-lots correction are ALL GONE. D7, D8 and D10 were corrections to a projection
    that no longer exists; they are SUPERSEDED, not reversed - each was right about the
    projected-grid design, which D11 retires.
  NextLadderPrice SURVIVES and is still called by ComputeRecoveryTrigger. The B-3 extraction
    (one copy of the interval step) stands on its own merit even though the projection no
    longer uses it - and it would be needed again if the projection returns as a DISPLAY.
  ComputeLevelLot returns to its single engine caller, exactly as before R1.
MATRIX IMPACT - these rows are about machinery that no longer exists and must be DISPOSED at
  the next seal, not silently dropped: B-2, B-3 (projection half), B-4, B-5, B-9, B-11, B-12,
  B-13, D8. The LIVE evidence they carry stays on the record as history.
STILL VALID AND UNCHANGED: D1, D2, D4, D5, D6, D9, and every A/C/E/F row.

## *** b49 GATE ZERO + D11 PROVEN ON LIVE DATA, 2026-10-05 20:48:57. THE DEFECT IS CLOSED. ***
Ticket 893431224, XAUUSD.s BUY 0.01 @ 4157.62, cap $20 (USD limit tighter), balance 2647.98.
INDEPENDENT RECOMPUTE - every figure audited, none taken on trust:
    liveLots 0.01 -> travel = 20.00/(1.00 x 0.01) = 2000 points = $20.00 in price
    solved 4157.62 - 20.00 = 4137.62 ; + 10 pt offset = 4137.72
  *** LOG SAYS SL 4137.72. EXACT MATCH. ***
  Loss at that stop = 1990 pts x 0.01 = $19.90 of the $20.00 cap. WITHIN CAP, 10 points of
  offset erring safe - which is the whole budget spent and not a point more.

ROWS CLOSED / RE-CONFIRMED ON THIS RUN:
  D11 PASS - the boundary is priced on the LIVE leg, not a projected grid.
  D8  PASS (restated under D11) - "1 level(s) afforded". ONE leg is open and ONE is priced.
    Under b45-b48 this same entry would have reported 3 and placed the stop ~1267 points
    CLOSER. The count now means "legs this stop actually prices", which is the honest claim.
  D9  PASS - "Structure: 1 level(s), 0.01 lots | projected at TP +3.00 | at SL -19.90".
    RECOMPUTED: 1990 pts x $0.01 = $19.90 EXACT. The projection and the boundary agree, which
    is what b48's D9 fix was for - and it now reads the FULL cap rather than a fraction of it.
  C-2/C-5 PASS again - "DD boundary 4137.72 is LOOSER than the computed SL 4154.62 and
    REPLACES it". InpStopLossPts conceded; the loosening was announced.
  A-4 PASS again - cap arithmetic byte-identical across five builds (b45..b49).

*** THE NUMBER THAT PROVES THE FIX: 1267 POINTS OF EXTRA ROOM. ***
  b48-style 3-leg projected boundary on this entry: ~4150.39
  D11 live-leg boundary:                             4137.72
  The 2026-10-05 12:36 stop-out died at 759 points of adverse travel. Under D11 that same
  move would NOT have closed the sequence - 4160.60 is nowhere near 4137.72.

*** AND THE FAILURE THAT STARTED THIS IS NOW STRUCTURALLY IMPOSSIBLE: ***
    L2 trigger 4154.62 - the stop sits 1690 points BELOW it
    L3 trigger 4151.62 - 1390 points below
    L4 trigger 4148.62 - still above the stop
  EVERY recovery level the ladder would place has room to open BEFORE the cap is reached. That
  is exactly Jeff's requirement - "until we reach the set drawdown autoclose setting we can let
  recovery levels open up" - now true BY CONSTRUCTION rather than by luck, because liveLots
  rises as each level opens and the boundary tightens to match.

## *** b49 LIVE RUN 2026-10-05: D11 CONFIRMED AT TWO DEPTHS, AND ONE DEFECT FOUND IN MY OWN
## b49 CODE. *** Ticket 893431224 (L1) + 893529856 (L2), XAUUSD.s, cap $20.

THE CORE MECHANISM IS EXACT AT BOTH DEPTHS - independently recomputed:
  L1 ALONE  0.01 lots: travel 20.00/(1.00 x 0.01) = 2000 pts -> 4137.62; +10pt = 4137.72.
    LOG: 4137.72. EXACT.
  L2 OPENS  0.03 lots: VWAP = (0.01x4157.62 + 0.02x4152.31)/0.03 = 4154.0800
    travel 20.00/(1.00 x 0.03) = 666.7 pts -> 4147.4133; +10pt = 4147.51.
    LOG: 4147.51. EXACT.
  *** THE STOP TIGHTENED 979 POINTS TOWARD PRICE WHEN L2 OPENED *** - the D11 behaviour, now
  observed rather than predicted. More lots = the same budget is reached in less travel.
  LOSS AT THAT STOP ON BOTH LEGS = $19.70 of the $20 cap (log "at SL -19.71", a 1-cent rounding
  difference from my hand figure - the EA uses the broker tick value, I used $1.00/pt flat).

ROWS CLOSED ON THIS RUN:
  D-1  PASS - "DD boundary re-derived after L2 opened" fired on the level-add hook.
  B-3  PASS - the engine's own trigger was 4157.62 - 300 pts = 4154.62 and L2 opened at
    4152.31, i.e. 231 pts BELOW the trigger. That is the BAR-CLOSE fill, not drift: the M15
    close confirmed past the trigger and the fill took the then-current ask. Projection and
    engine agree on WHERE the ladder is; the fill price is simply where the bar closed.
  E-1/E-2 PASS AGAIN across the 16:24 restart - boundary recovered at 4147.51, and E9-M1
    correctly called the broker SL the EA's own value.
  C-1 PASS - BOTH tickets written: "Exits applied to ticket 893431224 ... SL 4147.51" and
    "... 893529856 ... SL 4147.51". The whole sequence carries one boundary.

*** DEFECT FOUND - E9-R1-D12, AND IT IS MY OWN b49 CODE: THE B-6 GUARD RACED THE BROKER. ***
  At 16:35:19 the log reads: "Closing sequence at market: drawdown cap $20.00 already spent
  (realised $-0.00) - closing now (E9-R1 D-9)".  *** REALISED WAS ZERO. NOTHING WAS SPENT. ***
  CAUSE: b49's B-6 guard set closeNow whenever the solved boundary sat at/through the market.
  That CONFLATES TWO OPPOSITE SITUATIONS:
    (a) the budget is spent by BANKED losses - the real D-9 case, ALREADY caught by
        `remaining <= 0` higher up;
    (b) price has simply REACHED the stop - which is the stop DOING ITS JOB.
  PROOF IT WAS A RACE, FROM THE LOG ITSELF: L1 came back "10036 - broker exit filled first".
  The broker's SL had ALREADY executed. The EA chased a working stop and printed a false cause.
  NO HARM DONE THIS TIME - the realised loss was $19.83 of $20 (99.1%), because the BROKER's
  stop did the work. But a false "already spent" line is exactly the class of misdirection the
  E9 work exists to remove, and on a slower fill the redundant close could bank a worse price.
  FIX (b50): the guard is REMOVED, not patched. A boundary at/through price is precisely what
  the SEALED SL-exceeded rule in EnforceExits already handles - and handles BETTER, because
  the b20 race gate stands down when the broker already holds the stop everywhere. D-9 keeps
  ONE trigger: remaining <= 0, a genuine banked-loss breach.
BUILD: b50, 661444f782485eb4, 5668 lines (b49 36ea98b0dc89170e / 5662). GATE ZERO PENDING.

## *** b50 GATE ZERO PASSED + D12 CLOSED BY ABSENCE, 2026-10-05 22:39:38. TWO SEQUENCES,
## FOUR BOUNDARY DERIVATIONS, EVERY FIGURE EXACT. tests/2026.10.05 165606.316.txt lines 46-78.
GATE ZERO (22:39:38.995): "=== TRTM b50 init ===" ran. Self-test PASS (v5 intact). Reconcile
FLAT, matching state_XAUUSDS_715358.json (levelCount 0, lastCloseTime 1791218119 = the 16:35
close). Stops level 50 pts, freeze 0. Margin mode HEDGING.
A-4 PASS AGAIN, SIXTH CONSECUTIVE BUILD, AUDITED: balance 2628.15 x 2.00% = 52.563 -> $52.56
  percent candidate; USD candidate $20.00; MIN = $20.00. The log names BOTH and says the LOWER
  (tighter) wins. Byte-identical arithmetic b45..b50.

--- SEQUENCE 1 (22:44:11 - 22:51:38): THE TP CONTROL CASE, UNASKED FOR AND USEFUL ----------
L1 BUY 0.01 @ 4141.08. Boundary: travel = 20 / (1.00 x 0.01) = 2000.0 pts; solved 4141.08 -
20.00 = 4121.08; +10 pt offset -> 4121.18. LOG READ 4121.18. EXACT.
CLOSED ON TP: "L1 ticket 893961975 TP hit @ 4144.09". Gain (4144.09 - 4141.08) x 100 x 0.01 =
$3.01 on the 300-pt Initial TP. *** THE BOUNDARY DID NOT INTERFERE WITH THE PROFIT EXIT. ***
The DD stop sat 2000 pts away and the TP won the race, which is what a loss cap should do.
Nothing in the matrix demanded this; it is free reassurance that D2/D6's SL ownership is
scoped to the SL and does not touch the TP path.

--- SEQUENCE 2 (22:58:06 - 23:16:16): *** THE D12 TEST, AND IT PASSES BY ABSENCE. *** -------
L1 BUY 0.01 @ 4147.52 -> boundary 4147.52 - 20.00 + 0.10 = 4127.62. LOG READ 4127.62. EXACT.
L2 at 23:15:00: engine trigger 4147.52 - 300 pts = 4144.52 (logged verbatim); M15 bar closed
  4138.23; L2 filled 0.02 @ 4138.44.
  VWAP = (0.01 x 4147.52 + 0.02 x 4138.44) / 0.03 = 4141.466667
  travel = 20 / (1.00 x 0.03) = 666.6667 pts -> solved 4134.8000 -> +10 pt -> 4134.90
  LOG READ 4134.90. EXACT, AT THE SECOND DEPTH, IN A SECOND INDEPENDENT SEQUENCE.
  *** THE STOP TIGHTENED 727 POINTS ON THE LEVEL ADD (4127.62 -> 4134.90). *** D11's defining
  behaviour, now observed twice on separate sequences (b49: 979 pts; b50: 727 pts).
  Avg TP recomputed to 4143.47 = VWAP + 200 pts (4143.4667). THE E1 LOT-WEIGHTED BASIS AND THE
  DD BOUNDARY READ THE SAME VWAP - one money basis, as E1/C-1 require.

*** THE CLOSE - WHAT b50 EXISTS TO PROVE, STATED AS AN ABSENCE: ***
  23:16:16  Liveness: L2 ticket 894060839 SL hit @ 4134.84 - removed from sequence
  23:16:16  Liveness: L1 ticket 894011956 SL hit @ 4134.84 - removed from sequence
  23:16:16  Sequence fully closed - back to FLAT
  NO "Closing sequence at market". NO "drawdown cap already spent". NO "realised $-0.00".
  NO 10036. NO market close of any kind. THE BROKER'S STOP FIRED ALONE and b20's liveness
  path attributed it correctly as an SL hit on both legs.
LOSS AUDITED: at the boundary 4134.90 the two legs lose (4134.90-4147.52)x100x0.01 +
  (4134.90-4138.44)x100x0.02 = -12.62 - 7.08 = -$19.70. At the ACTUAL fill 4134.84:
  -12.68 - 7.20 = -$19.88 = 99.4% of the $20 cap. The $0.18 beyond the boundary figure is
  6 points of slippage past a market stop - the normal cost of execution, NOT a cap breach,
  and the 10-pt offset is what keeps it inside the cap.

ROWS CLOSED ON THIS RUN:
  D12 PASS (ABSENCE) - the b49 B-6 guard is gone and the close path is silent. The defect I
    introduced in b49 and found in my own code is closed on live evidence.
  C-8  PASS (ABSENCE) - idempotence. Sequence 2 held boundary 4127.62 from 22:58:06 to
    23:15:00 - SEVENTEEN MINUTES - with ZERO repeat PositionModify lines.
  D-2  PASS (ABSENCE) - thousands of ticks across those 17 minutes, not one re-derive.
  D-3  PASS (ABSENCE) - those 17 minutes span ~3 M5 bars (and the M15 bar boundary at 23:00);
    no re-derive on any bar open. Re-derive is structural-only, proven over real elapsed time.
  F-7  PASS - follows from D-2/D-3 by the same evidence: no per-tick cost exists to measure.
  D-10 PASS (ABSENCE) - sequence 2 opened AFTER sequence 1's TP close and derived its own
    boundary from its own L1 (4127.62). The 4121.18 from sequence 1 did NOT leak through.
  D-1  PASS again - the level-add hook fired: "DD boundary re-derived after L2 opened".
  B-3  PASS again - projection and engine share NextLadderPrice; trigger 4144.52 logged by the
    engine itself, L2 filled 21 pts below it at the bar close (fill-side price, not drift).
  C-1  PASS again - both tickets written to the same boundary (894011956 and 894060839).
  C-2/C-5 PASS again, THREE TIMES in this log - the LOOSENING WARN fired on every derivation
    (4121.18 vs 4138.08; 4127.62 vs 4144.52; 4134.90 vs 4144.52), naming both prices, the cap
    and the level count. A silent loosening remains impossible.
  F-3  PASS again - every line carries cap, realised, remaining and the level count.
  D8   PASS again under D11 - "1 level(s) afforded" at one leg, "2 level(s)" at two. The count
    is the LIVE legs priced into the stop, which is what D11 made it mean.

RUNNING MATRIX DISPOSITION (docs/R1_MATRIX.md rev 3, 54 rows):
  CLOSED ON LIVE EVIDENCE (26): A-1, A-4, A-6, B-1, B-3, B-12, C-1, C-2, C-5, C-8, D-1, D-2,
    D-3, D-10, D8, D9, D10, D11, D12, E-1, E-2, F-1, F-2, F-3, F-7, and B-13 (the open-then-
    step defect, fixed in b46 and never reproduced since).
  RETIRED BY D11, NEED DISPOSAL TEXT AT THE SEAL (8): B-2, B-4, B-5, B-9, B-11, D8's original
    projected-grid form, and the projection halves of B-3 and B-12. All describe machinery the
    D11 closed form deleted. Nothing to run.
  BY INSPECTION, NO TERMINAL TIME (7): B-7, B-8, C-7, E-5, F-4, F-5, F-6.
  STILL NEED A RUN (13): A-2, A-3, A-5, A-7, A-8, A-9 (flat, zero risk); D-5, D-6, D-7 (the
    DD-reduction tiers, needs a 4+ level sequence); B-10, C-3 (a SELL with InpStopLossPts 0);
    C-4, C-6, C-9, D-4, E-3, E-4 (opportunistic, fold into the above).
BUILD: b50, 661444f782485eb4, 5668 lines. GATE ZERO PASSED. D11 + D12 both proven live.

## *** B-11 DISPOSED - ANSWERED BY JEFF 2026-10-05: GBPJPY InpRecoveryIntervalPts IS 370. ***
ASKED REPEATEDLY ACROSS b45..b50 AND NOW ANSWERED. The live GBPJPY dialog reads 370, i.e. 370
POINTS = 37 pips on a 3-digit JPY pair. That is the CORRECT configuration and it matches the
reproduction: only 370 points regenerates the D3 reference screenshot's $30.44 / -4810 JPY.
WHAT WAS ACTUALLY WRONG: the number recorded in LOCKED DECISION E9-R1-D3 ("interval 37"). It
came from Jeff's pip-denominated external tool and was transcribed into the decision text
without unit conversion. THE CODE WAS NEVER WRONG - NextLadderPrice has always multiplied by
_Point, so it always consumed the input as points.
CONSEQUENCE: nothing in the EA changes. B-11 is DISPOSED as a RECORDING defect in D3's example,
not a code defect, and the fixture arithmetic stands at 370.
THE LESSON, AND IT IS THE SAME ONE AS THE POINTS-ONLY CONVENTION: a figure imported from an
external pip-denominated tool must be converted AT THE DOOR and labelled with its unit in the
decision text. See .claude/rules/mql5-traps.md (points-only, path-scoped to **/*.mq5). This is
the second time a pip/point unit slip cost audit time in E9-R1 (the first was the offset unit,
resolved 2026-10-05 before Gate 2 sealed).

## *** b50 PHASE 1 REMAINDER: A-2, A-3, A-5, A-7 ALL PASS, 2026-10-05 23:39-23:43. ***
Five re-inits on a FLAT XAUUSD.s chart, zero positions, zero exposure. Balance 2611.28
throughout (constant across all five - so the tie in A-5 is a genuine tie, not a drift artifact).
tests/2026.10.05 165606.316.txt lines 79-128.

A-2 PASS (23:39:04) - PERCENT LIMIT ALONE. "effective cap $52.23 (percent limit only: 2.00% of
  balance 2611.28)". AUDITED: 2611.28 x 0.02 = 52.2256 -> $52.23. EXACT. The line carries the
  balance AND the percent that produced it, never a bare figure (the observability rule).

A-3 PASS (23:40:20) - USD LIMIT ALONE. "effective cap $150.00 (USD limit only)". The USD limit
  passes through UNSCALED - no balance contamination of a currency-denominated input.

A-5 PASS (23:41:36) - *** THE TIE, AND IT IS CLEAN. *** InpMaxDDUSD set to exactly the A-2
  figure (52.23), so BOTH candidates are $52.23. Log: "percent limit $52.23 (2.00% of balance
  2611.28) vs USD limit $52.23 -> the LOWER (tighter) wins", cap $52.23, ONE arm line.
  WHY THIS ROW MATTERS AND WHAT IT PROVES ABOUT THE CODE: equal inputs are exactly where a
  badly-ordered comparison chain double-logs or picks twice. EffectiveDDCap's both-positive
  branch returns MathMin(pct, usd) and RETURNS - the two single-limit fallbacks below it are
  unreachable once it fires. The log confirms it: one line, no ambiguity, no second arm message.

A-7 PASS ON THE LOG (23:42:37) - THE NEGATIVE LIMIT, AND THE LOAD-BEARING HALF HOLDS.
  "[ERROR] Drawdown Auto Close is ENABLED but a limit is NEGATIVE (Max DD % = -1.00, Max DD USD
  = 0.00) - a negative cap is meaningless. THE DRAWDOWN CAP IS NOT ARMED. Set a positive limit."
  ERROR (not INFO), names the offending value, states plainly that nothing is armed.
  *** AND THE NEXT LINE IS THE ACTUAL TEST: "Init complete - b50 (adoption, exits, recovery
  active)" - NOT "CONFIG-BLOCKED". *** The A-6/A-7 validation guard DELIBERATELY DOES NOT TOUCH
  `ok`, so a misconfigured drawdown cap cannot trigger b17's full trading freeze. Freezing
  adoption, exits and recovery over a bad DD limit would be a WORSE failure than the silent
  no-op E9-R1 was created to fix. Proven live: the guard refuses to ARM and everything else runs.

RESTORE (23:43:38) - MathMin(52.23, 20.00) = $20.00. Chart left armed at the working config.

HONEST GAP, RECORDED RATHER THAN PAPERED OVER: I asked for a Step 4 screenshot and did not get
  one. The log proves the ERROR and proves the EA is not config-blocked - that is A-7's
  substance, so A-7 is CLOSED ON THE LOG. What is NOT observed is the dashboard amber row
  ("NOT ARMED (no limit set)") rendering for the NEGATIVE case specifically. It is INFERRED, not
  seen: PanelRefresh takes the `EffectiveDDCap() <= 0.0` branch, and EffectiveDDCap returns 0.0
  for a negative limit through the identical path that F-2 ALREADY PASSED ON SCREEN at b45 for
  the both-zero case. Same branch, same evidence behind it - but inference is not observation and
  is logged as such. If a Phase 4 screenshot happens to catch it, upgrade this note.

MATRIX AFTER THIS RUN (docs/R1_MATRIX.md rev 3, 54 rows):
  CLOSED ON LIVE EVIDENCE: 30 (+A-2, A-3, A-5, A-7).
  RETIRED BY D11, disposal text owed at the seal: 8.
  BY INSPECTION: 7 (B-7, B-8, C-7, E-5, F-4, F-5, F-6).
  STILL NEED A RUN: 9 - A-8, A-9 (ride along with any live sequence); D-5, D-6, D-7 (the DD
    reduction tiers, needs 4+ levels with Tier 3 on); B-10, C-3 (a SELL with InpStopLossPts 0);
    C-4, C-6, C-9, D-4, E-3, E-4 fold opportunistically into those two sessions.
PAUSED HERE at Jeff's call, 2026-10-05 23:43. b50 stands: Gate Zero passed, D11 and D12 both
proven live, 30 of 54 rows closed on evidence. NOTHING PUSHED - still at e00c6b6 upstream.

## *** b50 SELL TEST: B-10 AND C-3 PASS, 2026-10-06 07:23:19 - 07:38:12. ***
FIRST SELL SEQUENCE OF E9-R1 AND THE FIRST RUN WITH InpStopLossPts = 0 - which is Jeff's USUAL
setting, so until now the boundary had never been tested in the configuration he actually runs.
Every prior run (b45..b50) carried a 300-pt computed SL that CONCEDED to the boundary; this one
had nothing to concede. XAUUSD.s M5, balance 2611.28 at entry.

B-10 PASS (placement arithmetic, the sign) - SELL 0.01 @ 4128.27.
  travel = 20.00 / (1.00 x 0.01) = 2000.0 pts = $20.00 of price
  solved = 4128.27 + 20.00 = 4148.27     <- ADVERSE IS UP on a sell. Boundary ABOVE the entry.
  offset = 4148.27 - 0.10  = 4148.17     <- safe side is DOWN, i.e. TOWARD price
  LOG READ 4148.17. EXACT, AND BOTH SIGNS ARE RIGHT.
  Loss AT 4148.17 = (4128.27 - 4148.17) x 100 x 0.01 = -$19.90.
  Loss at the UN-offset 4148.27 would be exactly -$20.00. The 10-pt offset therefore fires the
  stop JUST BEFORE the cap on this side too - the mirror of the buy case, confirmed by recompute.
  Ladder also correct: panel "Next L2 @ 4131.27" = 4128.27 + 300 pts, stepping UP as a sell
  ladder must (NextLadderPrice's dir<0 branch).

C-3 PASS - *** THE BOUNDARY AS THE SOLE STOP. *** With InpStopLossPts = 0:
  "Exits applied to ticket 895702310: TP 4125.27 SL 4148.17"
  AND NOTHING ELSE. No "replaces the computed SL" line, no LOOSER WARN, no tighter INFO -
  because there was nothing to replace. The boundary was placed ON ITS OWN MERIT.
  ALSO CORRECTLY ABSENT: "Computed SL is 0.00 (<= 0) - treated as OFF". That guard exists for a
  NEGATIVE computed price; with the input at zero the SL path never engages at all.

F-1 PASS AGAIN, ON A SELL (dashboard screenshot, 07:2x): "DD Cap SL  4148.17 ($20.00, 1 lvl)",
  "SL 4148.17", "Proj at TP / SL  +3.00 / -19.90". The projection figure matches the recompute
  to the cent - D9's fix holding on the sell side.

THE CLOSE - TP, and the DD stop never came near it:
  07:38:12 "Liveness: L1 ticket 895702310 TP hit @ 4125.21 - removed from sequence"
  TP target 4125.27 = 4128.27 - 300 pts. Filled at 4125.21, SIX POINTS BEYOND the target in
  Jeff's favour. Gain = (4128.27 - 4125.21) x 100 x 0.01 = $3.06.
  *** CONFIRMED INDEPENDENTLY BY THE ACCOUNT: balance 2611.28 -> 2614.34 = +$3.06, TO THE CENT.
  *** That is the strongest confirmation available, because it does not route through ANY of my
  assumptions about tick value or point size - the broker's own ledger agrees with the deal maths.
  SECOND INDEPENDENT CONFIRMATION (first was b50 sequence 1, a BUY) that D2/D6's SL ownership is
  scoped to the SL and does NOT touch the TP path. The DD stop sat 2117 points away and the TP
  won cleanly. Now proven on both directions.

TWO LOG OBSERVATIONS, NEITHER A DEFECT, BOTH RECORDED SO THEY ARE NOT RE-INVESTIGATED:
 1. TIMESTAMPS APPEAR OUT OF ORDER IN THE FILE. The 07:38:12 close lines sit ABOVE a block
    stamped 07:20:47. Cause: the log opens with FileSeek(SEEK_END) and appends, so across a
    detach/re-attach two instances' flushes interleave in the FILE while each line's own stamp
    stays correct. Content is intact; only file ORDER is scrambled. Read by stamp, not position.
    Not worth a fix - rotation and append semantics are sealed Stage 1/b22 behaviour.
 2. "AutoTrading is OFF" fired at 07:22:22, 07:20:47 and 07:46:41, and a real 10027 rejection at
    07:23:08 named the cause correctly: "toolbar Algo Trading is OFF (global)". That is b30/b31's
    A2 rework (AutoTradingDisabledHint) getting THREE free live confirmations in one session -
    it distinguished the GLOBAL toolbar from the per-EA checkbox, which is exactly the
    distinction it was built to make. The retry at 07:23:18 went straight through.

MATRIX AFTER THIS RUN (docs/R1_MATRIX.md rev 3, 54 rows):
  CLOSED ON LIVE EVIDENCE: 32 (+B-10, +C-3).
  RETIRED BY D11, disposal text owed at the seal: 8.
  BY INSPECTION: 7 (B-7, B-8, C-7, E-5, F-4, F-5, F-6).
  STILL NEED A RUN: 7 - A-8, A-9 (ride along with any live sequence); D-5, D-6, D-7 (the DD
    reduction tiers, needs 4+ levels with Tier 3 on - THE LAST SUBSTANTIVE GROUP); C-4, C-6,
    C-9, D-4, E-3, E-4 fold opportunistically into that one.

## *** D-5, D-6 AND D-7 ALL CLOSED ON ONE TESTER EVENT, 2026-10-06 (bar time 2026.09.28 04:48:13).
## THE LAST SUBSTANTIVE GROUP IN THE R1 MATRIX. tests/2026.10.06 130958.031.txt lines 727-741.
Strategy tester, XAUUSD.s M15, every-tick, DooTechnology-Demo, HEDGING (so slices are available).
Reached via Stage 9 tester button polling - the visual tester delivers no chart events, so
PollTesterButtons is the only input channel, and it worked exactly as sealed.

TWO BLOCKERS HAD TO BE REMOVED FIRST, AND BOTH ARE FINDINGS IN THEIR OWN RIGHT:
 BLOCKER 1 (found by me): with InpEntryLotSize = 0.01 the ANCHOR IS ALWAYS L1 AT 0.01 LOTS, and
   Tier 3 requires anchorVol >= InpTier3MinLots (0.02) AND >= 2 x volume unit so a slice leaves a
   valid leg. 0.01 fails both, so Tier 3 cannot fire at any depth with a 0.01 anchor - which is
   why the test needed InpEntryLotSize raised to 0.05 before D-6 could be reached.
   *** I ORIGINALLY CALLED THIS "an E9-R1-class defect: an input that looks armed and is not",
   AND JEFF CORRECTED IT 2026-10-06. IT IS NOT THAT CLASS. *** The tiers dispatch T2 -> T1 -> T3
   with FALL-THROUGH, so an ineligible Tier 3 is a NO-OP sitting behind whichever valve is
   actually doing the work - no mis-sizing, no false close, no money moved. E9-R1 was a defect
   because an UNBOUNDED LOSS went uncapped; this costs nothing. The narrowed scope (warn only
   when T3 is the SOLE enabled tier and the anchor can never qualify) is recorded under E9-R1-Q2b
   below, with the dispatcher code read that confirms the fall-through.
 BLOCKER 2 - *** FOUND BY JEFF *** from the shape of the log ("I think the Tier 3 never fired
   cause the TP was already hit"): InpTier3MinProfitPts and InpAvgTPPts WERE BOTH 200. Tier 3
   measures margin from the SLICED VWAP, which is always CLOSER to price than the full VWAP
   (removing anchor weight pulls it toward the newer entries), so with equal thresholds Tier 3
   and the sequence AvgTP are in a photo finish. VERIFIED on the 04:46 sequence of the previous
   run: sliced margin reached 252.8 pts at the exact bid where AvgTP fired - Tier 3 WOULD have
   won by ~53 points, a single fast tick. Same hazard class as the sealed CFG9 trail check
   (activation sits at/beyond the TP target, so the broker TP fills first), and Tier 3 has no
   equivalent warning. Jeff set InpTier3MinProfitPts = 80 for the run; margin came in at 82.4,
   which clears 80 and would have MISSED 200 entirely. That call is what made it fire.

CONFIGURATION THAT WORKED: InpEntryLotSize 0.05 (anchor sliceable), InpMaxDDUSD 200 ($180 needed
to reach L4 on the 0.05/0.06/0.07/0.08 ladder), InpTier3MinProfitPts 80, InpTier3MinTrades 4,
InpTier3ClosePercent 50, interval 300, M1 recovery TF.

THE EVENT, AUDITED FIGURE BY FIGURE - EVERY ONE MATCHES:
  pre-slice state (04:46): L1 0.05 @ 4218.79, L2 0.06 @ 4214.85, L3 0.07 @ 4210.29,
    L4 0.08 @ 4206.86. lots 0.26, VWAP 4211.9215.
    boundary = 4211.9215 - (200/0.26) pts + 10pt = 4204.33. LOG READ 4204.33. EXACT.
  "Tier 3 FIRE: BUY group 2 leg(s) (anchor L1 slice 0.02 of 0.05 + 1 profitable) |
   sliced-VWAP 4209.25 far 4210.07 margin 82.4 pts >= 80/lot"
    GROUP COMPOSITION VERIFIED: at far price 4210.07 only L4 (@4206.86) is profitable; L1/L2/L3
      are all above it. Group = anchor + L4 = 2 legs. The log own count agrees.
    sliced-VWAP = (0.02 x 4218.79 + 0.08 x 4206.86) / 0.10 = 4209.2460 -> 4209.25. EXACT.
    margin = (4210.07 - 4209.2460) x 100 = 82.4 pts. EXACT.
  "Tier 3: sliced L1 ticket 52 by 0.02 lot (remaining 0.03) @ 4210.07"
    *** MY OWN ARITHMETIC ERROR, CORRECTED ON THE RECORD: I predicted the slice would be 0.03.
    It is 0.02. MathFloor(0.05 x 0.50 / 0.01) x 0.01 = MathFloor(2.5) x 0.01 = 0.02 - I rounded
    2.5 UP, the code FLOORS it. THE CODE IS RIGHT and the floor is the conservative direction
    (an odd unit count always slices the smaller half). *** The leaves-0.03 clamp also held.

D-6 PASS - *** THE HOOK FLAGGED AT GATE 3 AS THE SUBTLEST TRIGGER IN D4. ***
  "DD boundary re-derived after Tier 3 sliced L1 by 0.02 lot: 4200.68 - cap $200.00,
   realised $-8.24, remaining $208.24, 3 level(s) afforded (E9-R1 D4)."
  A Tier 3 slice passes through NEITHER structural chokepoint: ticket 52 SURVIVED, and
  levelCount only changed because L4 separately closed in full. Riding the b24 hooks alone would
  have MISSED it, the boundary would have kept PRE-SLICE lots, sat too far from price, and the
  cap would have been quietly WIDER than declared. The hook in SliceLegAtMarket fired on its own
  and named the slice volume. PROVEN.

D-5 PASS - IN THE SAME LINE, AND IT IS THE CASE THAT LOOKS LIKE A BUG WITHOUT THE LOG.
  realised = L4 full close (4210.07-4206.86)x100x0.08 = +$25.68, plus the anchor slice
  (4210.07-4218.79)x100x0.02 = -$17.44. NET +$8.24 - A PROFIT, so SequenceRealisedLoss returns
  NEGATIVE: "realised $-8.24". remaining = 200.00 + 8.24 = $208.24, MORE THAN THE CAP. EXACT.
  Boundary therefore moved 4204.33 -> 4200.68, i.e. *** 365 POINTS AWAY FROM PRICE ***.
  THAT IS D5 LOCKED BEHAVIOUR, NOT A DEFECT: budget was genuinely freed by a profitable tier
  close, so the stop legitimately retreats. Without the realised/remaining figures on the line
  this would read as the cap silently loosening. With them it is explainable to the cent - which
  is exactly why D5 required them (F-3 observability).
  survivors L1 0.03 @ 4218.79 + L2 0.06 + L3 0.07 = 0.16 lots, VWAP 4213.5938;
  boundary = 4213.5938 - (208.24/0.16) x 0.01 + 0.10 = 4200.68. EXACT.

D-7 PASS - rides the same event. The L4 FULL close fired the liveness hook independently:
  "DD boundary re-derived after a level closed: 4200.68 ... 3 level(s) afforded".
  BOTH structural hooks engaged on one tick, produced the SAME boundary, and did not conflict.

AFTERMATH: the sequence ran on and closed at a FULL AvgTP 4215.59 three minutes later
(04:56:40), banking the survivors. The valve did its job - a partial close that bought room,
then the sequence reached its own target. That is the E4/E5/E6 design intent, observed end to end.

MATRIX AFTER THIS RUN (docs/R1_MATRIX.md rev 3, 54 rows):
  CLOSED ON LIVE/TESTER EVIDENCE: 35 (+D-5, D-6, D-7).
  RETIRED BY D11, disposal text owed at the seal: 8.
  BY INSPECTION: 7 (B-7, B-8, C-7, E-5, F-4, F-5, F-6).
  STILL NEED A RUN: A-8, A-9, C-4, C-6, C-9, D-4, E-3, E-4 - all opportunistic ride-alongs.
TESTER-VS-LIVE NOTE, RECORDED SO THE SEAL IS HONEST: these three rows are TESTER-verified, not
  live. Tester fills are idealised (no requotes, synthetic spread). That is ACCEPTABLE for
  D-5/D-6/D-7 because what they test is whether the EA RECOMPUTES correctly on a structural
  event, not how a broker fills - and the recompute is arithmetic the tester reproduces exactly.
  The same distinction Stage 9 recorded for its own tester rows.

## *** E9-R1-Q2 RAISED 2026-10-06: THE EA LETS YOU CONFIGURE A CAP THAT CANNOT CARRY THE LADDER,
## AND A TIER 3 THAT CAN NEVER FIRE - BOTH SILENTLY. NEEDS ITS OWN GATE 1. ***
THREE RELATED FINDINGS, ALL OF THE SAME SHAPE AS E9-R1 ITSELF (an input that looks armed and is
not), ALL SURFACED BY TESTER RUNS ON 2026-10-06:
 Q2-a THE CAP/LADDER GEOMETRY WALL. The cap needed to reach depth N grows FASTER than the ladder
   extends, on every lot mode that increases size. MEASURED at two cap levels on the live
   0.01/0.02/0.03 incremental ladder at interval 300:
     $20 -> dies at L3 (the L4 trigger sat 240 pts BEYOND the boundary; the stop is INSIDE the
            interval, so the next level can never open). Observed: stop-out at -$19.64.
     $60 -> dies at L4 (L5 trigger 56 pts beyond). Observed: stop-out at -$59.13.
   Modelled requirement on that ladder: L3 $30, L4 $60, L5 $105, L6 $168 - quadratic.
   *** JEFF RULING 2026-10-06, A LOCKED PRINCIPLE: THE CAP IS SACRED AND THE GRID ABIDES BY IT.
   *** "The cap is to ensure the loss is limited hence the grid should abide to the boundary."
   So the ladder must be configured to FIT the cap, never the reverse.
   WHAT IS MISSING: the EA arms silently with a combination that is arithmetically incapable of
   reaching the depths the user expects. It should SAY SO at init, the way A-6 says NOT ARMED.
 Q2-b TIER 3 UNREACHABLE AT A 0.01 ANCHOR (blocker 1 above). InpEntryLotSize 0.01 => anchor
   always 0.01 => never >= InpTier3MinLots (0.02) and never >= 2 units, so the slice-eligibility
   test can never pass and Tier 3 never fires at any depth.
   *** SCOPE CORRECTED BY JEFF 2026-10-06, AND MY ORIGINAL FRAMING WAS WRONG. *** I first wrote
   this as "enabling Tier 3 on the live charts does NOTHING, forever" and filed it as an
   E9-R1-class defect. Jeff's correction: "its fine even if L1 is in 0.01 cause DD reduction also
   has hierarchy ... The user should not use T3 alone and there should be no harm in doing so
   also because it only means it will never fire in a 0.01 L1 setting. The user only needs to be
   warned of this if the user configures T3 to be enabled ALONE with 0.01 L1."
   VERIFIED IN THE CODE BEFORE ACCEPTING IT: EvaluateBasketClose dispatches T2 -> T1 -> T3 with
   FALL-THROUGH. Each tier's `if(tNelig)` block is entered independently, and the Tier 3
   anchor-eligibility test `if(unit > 0.0 && anchorVol >= InpTier3MinLots && anchorVol >= 2.0 *
   unit)` simply SKIPS its block when it fails - it does not return, and Tiers 1 and 2 are
   evaluated BEFORE it and never consult anchorVol at all. So an ineligible Tier 3 is a NO-OP:
   nothing is mis-sized, no false close fires, no money moves, and whichever valve the user is
   actually relying on still works.
   WHY MY FRAMING WAS WRONG IN A WAY THAT MATTERS: E9-R1 was a defect because the user believed
   a LOSS CAP existed when none did, and the exposure was UNBOUNDED. An inert Tier 3 under a live
   T1 or T2 costs NOTHING. The two are not the same class, and calling them the same would have
   justified a warning that fires on a perfectly sound configuration.
   NARROWED SCOPE (Jeff's, and it is the right line): warn ONLY when Tier 3 is the SOLE enabled
   tier AND the anchor can never qualify - i.e. InpEnableTier3 && !InpEnableTier1 &&
   !InpEnableTier2 && entry lot < max(InpTier3MinLots, 2 x volume unit). THAT is the case where
   the user has a drawdown valve they believe is armed and genuinely has none. In every other
   combination Tier 3 is harmless dead weight behind a working tier.
 Q2-c TIER 3 RACES THE SEQUENCE TP (blocker 2 above, Jeff finding). MinProfitPts >= AvgTPPts
   puts the valve in a photo finish with the exit it is meant to pre-empt.
ALL THREE ARE NOTIFY-NEVER-BLOCK candidates (b19 precedent): compute at init, log loudly, never
freeze trading. NOT FIXED HERE - each needs Gate 1 -> matrix -> plan like every other change.

## *** E9-R1 FINAL ROW DISPOSITION, 2026-10-06. ALL 54 ROWS ACCOUNTED FOR. ***
Written before the Gate 6 seal so that NOT ONE ROW of a sealed matrix is silently dropped.
Four dispositions exist: CLOSED ON EVIDENCE (34), RETIRED BY D11 (5), DISPOSED BY INSPECTION
(11, each with the code read and the line numbers recorded below), and OPEN (4, named in Part 3).
34 + 5 + 11 + 4 = 54, RECONCILED ID BY ID against docs/R1_MATRIX.md: every row ID in the matrix
has exactly one disposition, and no disposition names a row the matrix does not contain.
*** CORRECTION ON THE RECORD, CAUGHT BY THAT RECONCILIATION: my first draft of this block said
"35 closed, 8 retired" and then listed 4 open rows - 58 dispositions against a 54-row matrix.
Two errors. (1) B-3, B-12 and D8 are SPLIT rows (part retired by D11, part closed on evidence)
and I counted BOTH halves of each. (2) I miscounted the retired set. Corrected figures:
34 / 5 / 11 / 4. The three split rows are counted ONCE EACH under CLOSED, because the surviving
half of each is closed on live evidence; their retired halves are described in Part 1 for the
record but add no count. The lesson is the same one this project keeps relearning: a running
total carried in prose drifts, and only an ID-by-ID reconciliation catches it. ***

--- PART 1: THE ROWS D11 RETIRED (5 WHOLLY, plus the retired HALF of 3 split rows) -----------
CONTEXT, SO THIS IS NEVER MISREAD AS ROWS BEING QUIETLY DROPPED. Locked decision D3 placed the
boundary on the FULL ANTICIPATED GRID: project L1..Ln forward, walk the drawdown, stop where the
budget runs out. Eight matrix rows existed to verify THAT WALK. Jeff's live evidence on
2026-10-05 (ticket 892942174 stopped at $7.59 of a $20 cap, one leg deep, with L2's trigger
already passed by 459 points) proved the premise false: InpBarCloseEntry gates every level on a
confirmed bar close, so THE GRID DOES NOT NECESSARILY FILL IN. D11 replaced the walk with a
CLOSED FORM over the LIVE legs. There is no projection left to test. These rows do not fail -
THE MACHINERY THEY DESCRIBE NO LONGER EXISTS. Each is retired against the decision that removed it.

 B-2  "Every projected lot comes from ComputeLevelLot(levelN)" - RETIRED BY D11.
      There are no projected lots. DDBoundaryPrice reads POSITION_VOLUME from the live legs
      (the one read at its line 47 of the function). ComputeLevelLot returns to having exactly
      ONE caller - EvaluateRecovery - as it did before R1. The row's concern (a second,
      drifting copy of the lot ladder) is answered by deletion, which is stronger than by test.
 B-3  PROJECTION HALF ONLY - RETIRED BY D11. The row had two halves. The half that said
      "projection and engine must share ONE interval helper" is retired: there is no projection.
      *** THE OTHER HALF IS CLOSED ON EVIDENCE AND STAYS CLOSED *** - NextLadderPrice remains
      the single copy of the interval step, verified live three times (b49 trigger 4154.62;
      b50 4144.52; sell 4131.27), each matching entry +/- InpRecoveryIntervalPts exactly.
 B-4  "InpMaxRecoveryTrades = 5 terminates the grid" - RETIRED BY D11. The boundary no longer
      has a terminator because it no longer iterates. The input still caps the LIVE ladder in
      EvaluateRecovery, untouched by R1 (that is F-5, disposed below).
 B-5  "Hard iteration bound against pathological settings" - RETIRED BY D11, and the constant
      DD_MAX_PROJECT was DELETED in b49 along with the loop it bounded. A closed form has no
      pathological-settings case: it is one division.
 B-9  "Martingale mode, boundary derives on a geometric ladder" - RETIRED BY D11. The boundary
      is lot-mode-AGNOSTIC: it reads whatever volume is actually open, so RM_MARTINGALE,
      RM_INCREMENTAL and RM_MANUAL are indistinguishable to it. The row tested a projection
      that had to REPRODUCE each mode's ladder; nothing reproduces anything now.
 B-11 ALREADY DISPOSED 2026-10-05 (Jeff: the live GBPJPY dialog reads 370). Recorded in full
      above and in the matrix row itself. A RECORDING defect in D3's example, not a code defect.
 B-12 PROJECTION HALF ONLY - RETIRED BY D11. "Budget runs out BETWEEN two projected levels" is
      meaningless without projected levels. *** THE PRINCIPLE IT ESTABLISHED SURVIVES AND IS
      CLOSED ON EVIDENCE *** - the boundary is SOLVED to the exact price where the loss equals
      the cap, never snapped to a level. D11 solves it by construction, verified at six depths.
 D8   ORIGINAL FORM RETIRED BY D11 ("levelsAfforded counts only levels the stop does not
      prevent from opening" - a statement about a PROJECTED grid). *** RESTATED AND CLOSED ON
      EVIDENCE under D11: levelsAfforded is now the count of LIVE legs priced into the stop,
      verified at 1, 2, 3 and 4 legs across live and tester runs. *** Jeff's original catch
      ("isn't this should be just 3?") is what forced the count to be meaningful; under D11 it
      became trivially correct because it counts something that exists.

--- PART 2: THE ELEVEN ROWS DISPOSED BY INSPECTION -------------------------------------------
Each was read in src/TRTM.mq5 at b50 (661444f782485eb4) on 2026-10-06. Line numbers are b50's.

 B-7  "Projection must honour the CLAMPED lot, not the raw one" - DISPOSED, TRUE BY
      CONSTRUCTION. DDBoundaryPrice reads POSITION_VOLUME, i.e. the volume the broker ACTUALLY
      ACCEPTED after ComputeLevelLot's step/min/max normalisation. It cannot see a raw lot
      because it never computes one. The row's hazard (projecting an unclamped lot the broker
      would refuse) is structurally unreachable.
 B-8  "Projection may ASSUME non-decreasing lots - verified, not assumed" - DISPOSED. Moot
      under D11 for the same reason as B-9 (the boundary reads live volume and is indifferent
      to ordering), but the underlying Guard C enforcement was re-verified anyway and stands in
      three places: ValidateInputs (the static RM_FIXED vs entry-lot case), the
      EntryLotRecoveryConsistent pre-screen at the door, and the per-level runtime refusal in
      EvaluateRecovery. Recorded because the row asked for verification, not assumption.
 C-6  "Boundary inside the broker stops/freeze band" - DISPOSED BY INSPECTION, AND THE
      REASONING IS LOAD-BEARING BECAUSE THIS BROKER'S STOPS LEVEL IS DYNAMIC (50 pts at every
      init this session; observed 20-100 pts intraday historically). The DD boundary is written
      into the LOCAL VARIABLE `sl` inside EnforceExits (line ~1870) BEFORE the broker-distance
      gate at lines 1980-1989. It therefore passes through the SAME slPlaceable test as every
      other SL owner, is DEFERRED rather than fired-to-fail when it lands inside minDist, and
      is retried each tick with the existing 60-second throttled WARN. NO NEW CODE PATH EXISTS
      TO TEST - that was the explicit point of the D2/D6 injection-point decision at Gate 3
      ("inherit every protection the sealed path already provides instead of duplicating it").
      NOT OBSERVED LIVE: a boundary landing inside the band never occurred in any run, because
      a DD boundary is by nature FAR from price (2000 pts at one leg, 333 at four). It becomes
      reachable only at extreme depth or a near-spent budget. Recorded as INFERRED, not seen.
 C-7  "PositionModify returns false - do not read Result*() on a no-send path" - DISPOSED.
      Inherited verbatim from b42/E9-Q3: the TradeTargetLive(ticket) gate at line 2057 sits
      ADJACENT to the modify call, and the DD boundary flows through that identical call. The
      failure it guards (reading the PREVIOUS order's retcode as if it were this call's) was
      evidenced live 2026-09-22 and fixed in b42. R1 adds no new CTrade call sites: ZERO
      Result*() reads exist anywhere in the R1 block.
 E-4  "MUST-NOT write an SL to a ticket MT5 has not confirmed exists" - DISPOSED BY INSPECTION,
      AND THIS ONE WAS RE-READ CAREFULLY BECAUSE IT IS THE FAILURE CLASS THAT COST FIVE DAYS IN
      SEPTEMBER. Two independent guards, both upstream of any DD write:
        (1) DDBoundaryPrice itself skips any ticket PositionSelectByTicket cannot select, so an
            UNKNOWN ticket contributes NOTHING to lots or VWAP - it cannot even influence the
            price, let alone receive it.
        (2) The enforce loop's TradeTargetLive gate (line 2057) refuses to send for a ticket
            that is not selectable AT THE MODIFY CALL, logging "NO ORDER SENT" without
            incrementing the failure counter.
      Additionally b43/b44's E9-Q2 work means an UNKNOWN ticket is KEPT in state but is never
      selectable, so it falls out at guard (1) on every pass. INFERRED, NOT OBSERVED - no
      UNKNOWN-state ticket arose in any R1 run. Recorded as inference with the code read.
 E-5  "If the boundary is persisted the schema bumps; if derived-only, confirm nothing is
      stored" - DISPOSED, CONFIRMED DERIVED-ONLY. TRTM_STATE_SCHEMA is still 5 (line 162,
      unchanged since b41). Zero occurrences of any boundary field in the SequenceState struct,
      StateToJson or StateLoad. The self-test PASSES at every init across b45-b50, which is the
      positive confirmation that the v5 format is intact. The boundary recovers at restart by
      RE-DERIVATION (E-1/E-2, closed on live evidence), which is why it needs no persistence.
 F-4  "MUST-NOT: tier behaviour unchanged with DDClose off" - DISPOSED. EvaluateBasketClose and
      its three tier branches contain no reference to InpEnableDDClose, EffectiveDDCap or
      DDBoundaryPrice. The only R1 line inside the tier code is the AnnounceDDBoundary call in
      SliceLegAtMarket, which runs AFTER a confirmed partial and writes nothing. Corroborated
      POSITIVELY by the tester run: Tier 3 fired on its own sealed gates with DDClose ON, and
      the gate arithmetic (sliced-VWAP 4209.25, margin 82.4) recomputes exactly as E6 defines.
 F-5  "MUST-NOT: recovery ladder unchanged" - DISPOSED, AND CORROBORATED BY EVIDENCE RATHER
      THAN INSPECTION ALONE. DDBoundaryPrice contains FOUR references to g_state, ALL OF THEM
      READS (levelCount, direction, tickets[]) and not one assignment - verified by reading the
      whole function. The projection is read-only with respect to engine state, which is what
      the row demands. Live corroboration: every recovery trigger in every run matched entry
      +/- InpRecoveryIntervalPts exactly, and the b50 L4 FORFEITED line shows the sealed
      fill-side guard still firing untouched.
 F-6  "MUST-NOT: b24 TP/SL asymmetry intact with DDClose OFF" - DISPOSED. The entire DD
      injection is inside `if(InpEnableDDClose)` (EnforceExits ~line 1860). With the input
      false, not one line of R1 executes in the exit path and the b24 substitution logic above
      it is reached byte-identically to b44. A-1 PASSED ON LIVE EVIDENCE BY ABSENCE on
      2026-10-05 (not one DD line anywhere in the log with the feature off), which is the
      strongest available form of this row.
 A-8  "Input edit mid-sequence (pct 2 -> 3): re-derive on the new cap" - DISPOSED BY
      INSPECTION. An input change RE-INITIALISES the EA (OnDeinit/OnInit), and OnInit calls
      AnnounceDDBoundary("init (restart re-derive)") after Reconcile. That is the SAME code
      path as E-1/E-2, both CLOSED ON LIVE EVIDENCE including a case where the recomputed
      boundary differed from the one on the positions and correctly rewrote it. A-8 is
      therefore a special case of a row already proven live, with the cap as the thing that
      changed rather than the price. Phase 1 also demonstrated the arming arithmetic responds
      to input edits five times in four minutes (A-2/A-3/A-5/A-7).
 A-9  "DDClose armed with InpEnableRecovery = false" - DISPOSED BY INSPECTION. Nothing in
      DDBoundaryPrice consults InpEnableRecovery; it prices whatever legs are open, and a lone
      L1 is a one-leg sequence. This is EXACTLY the state every b50 single-leg run was in
      between L1 opening and L2 triggering - the boundary was derived, written and (in the
      sell) held for fifteen minutes on one leg. The row is thus corroborated by live evidence
      of the identical code state, reached by a different route.

--- PART 3: THE FOUR REMAINING ROWS, AND WHY THEY ARE NOT BEING CLAIMED ----------------------
HONEST ACCOUNTING. These four are NOT closed, NOT retired, and NOT disposed by inspection.
They are OPEN, and the seal must say so rather than rounding them up.
 C-4  "Manual SL hand-set LOOSER than the boundary -> boundary overwrites it" - OPEN. The
      TIGHTER case (C-5) fired loudly on EVERY derivation in every run, so the comparison
      branch is exercised constantly; the LOOSER branch is the other arm of the same `if` and
      has never been triggered because it requires a hand-drag during a live sequence. LOW
      RISK, UNTESTED. Closes the first time Jeff drags a stop beyond the boundary.
 C-9  "DDClose turned OFF mid-sequence -> boundary SLs REMAIN on the positions" - OPEN. The
      behaviour follows from the enforce loop (with the feature off, `sl` reverts to the
      computed value, and the existing SL is only overwritten if a new one is placeable), but
      the row asks for a LOG saying the EA no longer manages them, AND NO SUCH LOG LINE EXISTS
      IN b50. That is a genuine small gap, not an inference: the row would FAIL on its evidence
      requirement. Carrying it forward rather than claiming it.
 D-4  "Leg manually closed mid-sequence -> re-derive from the worst SURVIVING entry" - OPEN.
      The liveness hook that fires on a leg close IS proven (D-7, on the tester, via a tier
      close), and a manual close enters through the identical CheckSequenceLiveness path - so
      the mechanism is evidenced even though this specific entry route is not. Closes the first
      time a leg is closed by hand.
 E-3  "Adopted magic-0 L1 - boundary derived for adopted positions too, or declines with a
      reason" - OPEN AND THE MOST SUBSTANTIVE OF THE FOUR. DDBoundaryPrice reads
      g_state.tickets[] without consulting adoptedL1, so an adopted L1 SHOULD be priced
      identically - but EVERY R1 run used EA-opened positions, so this is inference about the
      adoption path, which is historically where this EA has had its worst defects (E9-Q2 cost
      five days). NOT CLAIMING IT. Needs one mobile/manual trade adopted with DDClose armed.

SUMMARY FOR THE SEAL: 34 CLOSED ON EVIDENCE, 5 RETIRED BY D11, 11 DISPOSED BY INSPECTION,
4 OPEN AND NAMED (C-4, C-9, D-4, E-3). Total 54, reconciled ID by ID. Of the four open rows,
C-9 is a REAL EVIDENCE GAP in b50 - the row requires a log line saying the EA no longer manages
the boundary SLs after DDClose is switched off mid-sequence, and NO SUCH LINE EXISTS IN THE
CODE, so the row would FAIL its own evidence requirement rather than merely being untested.
E-3 touches the ADOPTION path, historically where this EA has had its worst defects (E9-Q2 cost
five days), so inference there is worth less than elsewhere. C-4 and D-4 are low-risk
branch-coverage gaps on mechanisms already proven through the same code.
*** WHAT THIS MEANS FOR THE SEAL: E9-R1 is FUNCTIONALLY COMPLETE AND PROVEN ON MONEY-PATH
EVIDENCE, but it is NOT a clean 54/54. A seal should state the four open rows explicitly and
either accept them as known gaps or close C-9 with a small code change first. That is Jeff's
call, not mine, and the figures above are what it should be made on. ***

## *** b51 BUILT 2026-10-06: C-9, THE ONE ROW THAT WOULD HAVE FAILED ITS OWN EVIDENCE TEST. ***
BUILD: b51, e87047e9c93eced7, 5729 lines (b50 661444f782485eb4 / 5667). GATE ZERO PENDING.
DIFF vs b50: 63 insertions, ONE deletion - and the deletion is the build tag string. No money
path, no existing function, no state schema, no dashboard DD row touched. Verified by git diff.

WHY THIS BUILD EXISTS. The final row disposition (committed 83bb42c) found that C-9 was not
merely untested - it would have FAILED. The row says: "DDClose turned OFF mid-sequence ->
boundary SLs REMAIN on the positions (removing a stop is the one unsafe direction). Log that the
EA no longer manages them." The BEHAVIOUR was already correct; THE LOG LINE DID NOT EXIST.
Jeff's call 2026-10-06: close it rather than seal around it.

THE BEHAVIOUR, TRACED AT b50 BEFORE WRITING ANYTHING (it is unchanged by b51):
  an input edit re-inits -> Reconcile -> ComputeTargets returns sl = 0 when InpStopLossPts is 0
  (Jeff's usual config) -> the enforce loop's `wantSL = (sl > 0.0 && slPlaceable) ? sl : curSL`
  falls through to curSL, the boundary ALREADY on the position -> idempotence passes -> NOTHING
  IS WRITTEN. The stops stay at the broker and keep protecting the sequence. Correct, and the
  row's required behaviour. The defect was the SILENCE around it.

GATE 1 DECISIONS (Jeff, 2026-10-06):
  D13 ANNOUNCE ONCE, LEAVE THE STOPS. Not repeat-on-throttle (the b21/b30 precedent in this EA
      is one-shot per condition, re-armed on restart), and emphatically NOT strip-the-stops -
      removing a working stop on a live sequence violates the EA's own rule that a sequence
      never runs uncapped, and is the one unsafe direction the row itself names.
  D14 NO DASHBOARD DD ROW IN THIS STATE - the notice rides the EXISTING amber warning row.
      This keeps F-2 ("no DD row when the feature is off - no dead UI") TRUE BY CONSTRUCTION
      rather than by a second rule that could drift from it. F-2 passed on screen at b45 and is
      not re-opened.

IMPLEMENTATION: ONE new function, AnnounceOrphanedDDStops(), defined at line 4117 immediately
after AnnounceDDBoundary, called at line 5590 in OnInit immediately after the
AnnounceDDBoundary("init (restart re-derive)") call. The two are deliberately ADJACENT and are
opposite branches of one question - exactly one can produce output on any given init.
DETECTION NEEDS NO NEW STATE, WHICH IS WHY E-5 IS NOT RE-OPENED: lastAppliedSL is PERSISTED
(b41, schema v5), so the value the EA last wrote SURVIVES the re-init the input change caused.
A live position still wearing exactly that price, with the feature now off, is an orphaned
boundary by definition. Schema stays 5.

THE FIVE MISFIRE GUARDS, AND WHY EACH IS LOAD-BEARING RATHER THAN DEFENSIVE PADDING:
  InpEnableDDClose     -> still armed; AnnounceDDBoundary owns the announcement, not this.
  levelCount == 0      -> flat; there are no positions to own a stop.
  trailingActive       -> *** THE IMPORTANT ONE. *** The trail engine ALSO writes lastAppliedSL.
  beApplied            -> so does BE. Calling a BE or trail stop a "DD boundary" would be a
                          FALSE CLAIM about which rule owns the stop, and b48/D9 is the
                          precedent that settles this: name the owner correctly or say nothing.
                          Those engines keep managing their own stops, so nothing is orphaned.
  lastAppliedSL <= 0   -> the EA never applied an SL; none can be orphaned.
  no live match        -> the trader already moved or removed them. Announcing a price that is
                          no longer on any position would be misdirection, not information.
ONE-SHOT per init via AlreadyLogged keyed on the price, re-arming on the next restart so a
persistent condition is re-stated rather than silently forgotten.

PRE-GATE-ZERO VERIFICATION DONE HERE (all mechanical, none of it replaces Jeff's compile):
  - check_hygiene hook: PASS (exit 0).
  - CRLF: 5729 CR = 5729 LF, final line ends "--+" with NO trailing newline - byte-identical
    convention to b44..b50. (This is the trap that has bitten every single build in this series.)
  - Brace balance: 501 open / 502 close, diff -1 - IDENTICAL to b50's -1, which is a brace
    inside a string literal present in both. Paren balance of the new function: 27 / 27.
  - MQL5 SINGLE-PASS ORDERING (the K-4 lesson, and what cost b45 a rebuild): definition at 4117
    precedes the call at 5590, so NO forward declaration is needed. Every symbol it references
    is defined earlier - AlreadyLogged (699), Log (357), g_dashWarn (686), g_state (globals) -
    verified by reading each one's definition line, not assumed.
  - The function WRITES nothing but g_dashWarn: no SL, no state file, no CTrade call. It cannot
    affect the money path even if every guard were wrong.

MATRIX IMPACT: C-9 moves from OPEN (would fail its evidence requirement) to TESTABLE. It closes
when Jeff switches InpEnableDDClose off on a LIVE sequence carrying boundary stops and the log
shows the WARN plus the amber row, with the stops still on the positions afterwards.
PROJECTED DISPOSITION AFTER C-9 CLOSES: 35 closed, 5 retired, 11 by inspection, 3 open
(C-4, D-4, E-3) = 54.

## *** b51 GATE ZERO PASSED + C-9 CLOSED ON LIVE EVIDENCE, 2026-10-06. ***
GATE ZERO (14:27:21): "=== TRTM b51 init ===" ran. Self-test PASS (schema v5 intact - the
positive confirmation that C-9 added no persisted field). Cap arithmetic unchanged across SEVEN
builds: balance 2614.34 x 2.00% = 52.2868 -> $52.29; MIN(52.29, 20.00) = $20.00.
*** AND THE CORRECT SILENCE: AnnounceOrphanedDDStops ran at that init and printed NOTHING. ***
The feature was still ENABLED and the chart was FLAT, so two of the five guards fired. A noisy
new function here would have been the first thing to fix; it was quiet, which is the result.

C-9 PASS (14:35:47) - THE ROW THAT WOULD HAVE FAILED ITS OWN EVIDENCE TEST AT b50:
  "Drawdown Auto Close is now DISABLED but 1 position(s) still carry the boundary SL 4110.67
   that it placed. Those stops REMAIN at the broker and still protect the sequence - removing a
   stop is the one unsafe direction - but the EA NO LONGER MANAGES OR RE-DERIVES them: the price
   will NOT move as levels open or close. Adjust or remove them by hand if that is not what you
   want. (E9-R1 C-9)"

THE DETECTION CHAIN, TRACED END TO END AND AUDITED AT EVERY LINK:
  09:35:29  L1 BUY 0.01 @ 4130.57 (ticket 896042326)
            boundary = 4130.57 - 20.00/(1.00 x 0.01) x 0.01 + 0.10 = 4110.67
            "Exits applied to ticket 896042326: TP 4133.57 SL 4110.67"  <- WRITTEN
            TP 4133.57 = entry + 300 pts. Both EXACT.
  state file lastAppliedSL = 4110.67                                    <- PERSISTED (b41, v5)
  14:35:47  C-9 WARN names 4110.67                                      <- DETECTED
  *** THE PERSISTED VALUE SURVIVED FIVE HOURS AND A RE-INIT, AND THE FUNCTION FOUND THE POSITION
  STILL WEARING IT. *** That is precisely the b41 schema-v5 field doing the job the Gate 3 plan
  relied on, which is why C-9 needed NO new state and E-5 did not re-open.
  Loss at 4110.67 would have been (4110.67-4130.57) x 100 x 0.01 = -$19.90 of the $20 cap.

THE BEHAVIOUR IS CONFIRMED CORRECT, NOT JUST THE LOG LINE:
  "Structure: 1 level(s), 0.01 lots | projected at TP +3.00 | at SL n/a" - ComputeTargets
  returned sl = 0 (InpStopLossPts = 0, Jeff's usual config), so `wantSL = (sl > 0.0 &&
  slPlaceable) ? sl : curSL` fell through to curSL - the boundary already on the position -
  exactly as traced at b50 BEFORE the function was written. NOTHING ELSE IS IN THE LOG: no
  "Exits applied", no PositionModify, no attempt to strip the stop. THE STOP STAYED AND THE EA
  WENT QUIET ABOUT MANAGING IT, which is the row's actual requirement.
F-2 HOLDS BY CONSTRUCTION on the same run: PanelRefresh gates the "DD Cap SL" row on
  InpEnableDDClose, so with the feature off no DD row can render. The notice rides the EXISTING
  amber warning row instead (D14), so there is no dead DD UI - the F-2 guarantee is structural,
  not a second rule that could drift from it.

MATRIX AFTER THIS RUN (docs/R1_MATRIX.md rev 3, 54 rows) - RECONCILED ID BY ID:
  CLOSED ON LIVE/TESTER EVIDENCE: 35 (+C-9).
  RETIRED BY D11: 5.      BY INSPECTION: 11.      OPEN: 3 (C-4, D-4, E-3).
  35 + 5 + 11 + 3 = 54.
THE THREE REMAINING OPEN ROWS, AND WHY THEY ARE NOT BEING CLAIMED:
  C-4 manual SL dragged LOOSER than the boundary. The TIGHTER arm of the same `if` (C-5) fires
      on EVERY derivation in every run, so the comparison is exercised constantly; this arm
      needs a hand-drag during a live sequence. LOW RISK, UNTESTED.
  D-4 a leg closed BY HAND mid-sequence. The liveness hook it depends on IS proven (D-7, via a
      tier close on the tester), and a manual close enters through the identical
      CheckSequenceLiveness path - so the mechanism is evidenced, only this entry route is not.
  E-3 adopted magic-0 L1 with the cap armed. *** THE MOST SUBSTANTIVE OF THE THREE. ***
      DDBoundaryPrice reads g_state.tickets[] without consulting adoptedL1, so an adopted L1
      SHOULD price identically - but every R1 run used EA-opened positions, and the adoption
      path is historically where this EA has had its worst defects (E9-Q2 cost five days). NOT
      CLAIMING IT ON INFERENCE. Needs one mobile/manual trade adopted with DDClose armed.
ALL THREE CLOSE DURING ORDINARY TRADING. None needs a dedicated test session.
E9-R1 IS NOW FUNCTIONALLY COMPLETE WITH NO KNOWN EVIDENCE GAPS - the one row that would have
FAILED (C-9, a missing log line) is closed, and the three that remain are untested branches of
proven mechanisms rather than defects or omissions. READY FOR JEFF'S GATE 6 SEAL.

## *** b51 SEALED BY JEFF 2026-10-06 *** E9-R1 DRAWDOWN AUTO CLOSE. GATE 6 CLOSED.
IDENTITY: e87047e9c93eced7 / 5729 lines. Repo and Gate Zero runtime aligned (compiled and
init-verified 2026-10-06 14:27:21, XAUUSDS, magic 715358).

ALL SIX GATES CLEARED IN ORDER:
  Gate 1  E9-R1-D1..D6 locked 2026-10-05, then D7..D14 added as live evidence forced them.
          D11 SUPERSEDES D3 - the one reversal, driven entirely by Jeff's own evidence.
  Gate 2  docs/R1_MATRIX.md SEALED rev 1 2026-10-05 (51 rows); rev 2 added B-11; rev 3 added
          B-12 and B-13 from live findings during the b45-b46 builds. 54 rows final.
  Gate 3  docs/R1_PLAN_2026-10-05_gate3.md CONFIRMED. 12 touch points.
  Gate 0  PASSED on every build: b45, b46, b47, b48, b49, b50, b51.
  Gate 4  COMPLETE. 35 closed on live/tester evidence, 5 retired by D11, 11 by inspection,
          3 OPEN AND NAMED (C-4, D-4, E-3). Reconciled ID by ID: 35+5+11+3 = 54.
  Gate 6  SEALED on Jeff's explicit word 2026-10-06.

DELTA vs b44 (the pre-R1 sealed baseline, 09fb98a): +505 lines (5224 -> 5729).
  NO new input (62 before, 62 after - Stage 1's dialog layout stays frozen; the three DD inputs
  already existed and were INERT, which is the defect this work fixed).
  NO new persisted field. STATE SCHEMA UNCHANGED AT 5 - the boundary is DERIVED-ONLY, which is
  what lets it survive a restart by re-derivation (E-1/E-2, closed live) instead of storage.
  EXACTLY THREE DELETIONS IN THE ENTIRE SEVEN-BUILD DIFF: the build tag, and the two inline
  ladder-step lines replaced by NextLadderPrice (the B-3 single-copy extraction). Nothing else
  was removed.
HYGIENE: 5729 CRLF pairs, 0 bare LF, 0 non-ASCII, brace delta -1 (baseline-preserved - a brace
  inside a string literal, identical in b44), paren 0, bracket 0.

WHAT E9-R1 ACTUALLY CHANGES, IN ONE LINE: InpEnableDDClose / InpMaxDDPercent / InpMaxDDUSD were
  three inputs NO CODE READ. They now arm a loss cap enforced as a BROKER-HELD BOUNDARY SL that
  every leg adopts, re-derived on every structural change.

THE ARITHMETIC, AND IT IS THE WHOLE FEATURE (D11):
      boundary = VWAP - dir * (remaining / (moneyPerPointPerLot * liveLots)) * _Point
                      + dir * DD_OFFSET_PTS * _Point
  Priced on the LEGS THAT ACTUALLY EXIST, closed form, re-derived structurally. As levels open,
  liveLots rises and the same budget buys less travel - SO THE STOP TIGHTENS TOWARD PRICE AS THE
  GRID DEEPENS. Two properties follow and both were verified live: the cap is honoured exactly at
  EVERY depth rather than only in a hypothetical filled grid, and a level can NEVER be skipped
  because the stop sat above its trigger.

THE ONE REVERSAL, AND IT WAS JEFF'S CALL ON JEFF'S EVIDENCE (D11 supersedes D3):
  D3 placed the boundary where the FULL ANTICIPATED GRID would lose the cap, assuming the grid
  fills in. IT DOES NOT NECESSARILY FILL: InpBarCloseEntry gates every level on a confirmed bar
  close, so price can travel far past a trigger with the sequence one leg deep. Ticket 892942174
  proved it - stopped out at $7.59 of a $20 cap, $12.41 unspent, 1277 points early, with L2's
  trigger already passed by 459 points. Jeff: "This is a grid and the SL is our boundary. L1
  closing at $7 means we take out the chance that it could recover ... the $20 cap was supposedly
  for the ACCUMULATED drawdown, not a drawdown for each level."
  A CAP ON ACCUMULATED DRAWDOWN MUST BE MEASURED ON POSITIONS THAT EXIST.

VERIFIED EXACT AT SIX DEPTHS, BOTH DIRECTIONS, ACROSS LIVE AND TESTER:
  1 leg  BUY  0.01          -> 4137.72, 4121.18, 4127.62, 4110.67   (2000.0 pts travel)
  1 leg  SELL 0.01          -> 4148.17   (boundary ABOVE entry, offset DOWN - B-10 sign)
  2 legs      0.03          -> 4147.51, 4134.90   (666.7 pts)
  3 legs      0.06          -> 4260.23   (333.3 pts)
  4 legs      0.10 / 0.26   -> 4260.68, 4204.33   (200.0 / 76.9 pts)
  post-slice  0.16          -> 4200.68   (D-6, with realised credited)
  Stop tightening observed on level adds: 979 pts (b49), 727 pts (b50).
  Every figure recomputed independently before PASS. The $3.06 TP close was additionally
  confirmed against the ACCOUNT BALANCE (2611.28 -> 2614.34) - the broker's own ledger agreeing,
  routed through none of my tick-value assumptions.

THE FIVE DEFECTS FOUND AND FIXED DURING THE WORK - THREE OF THEM BY JEFF, FROM HIS OWN LOGS:
  D7  (b46) boundary snapped to a level instead of solving the exact price: $30 lost on a $20
      cap. Found by recompute.
  B-13(b46) every projected leg opened at the price of the level ABOVE it - the DD walk read
      nearly double, so the stop sat too CLOSE and would have stopped sequences out EARLY.
  D8  *** JEFF *** - "4 level(s) afforded - isn't this should be just 3?" levelsAfforded counted
      the level the stop PREVENTS from opening.
  D9  *** JEFF *** (from a dashboard screenshot) - "Proj at SL -3.00" while the real stop cost
      $7.90. The DD boundary was a FOURTH SL owner and neither projection had been told. Same
      defect b26 fixed for manual TP; fixed in BOTH PanelRefresh and LogStructure.
  D12 (b50) MY OWN b49 CODE. The B-6 guard logged "cap $20.00 already spent (realised $-0.00)"
      when realised was ZERO - it raced the broker's own stop (L1 returned 10036, "broker exit
      filled first"). REMOVED, not patched: a boundary at/through price is what the sealed
      SL-exceeded rule already handles, and handles better via the b20 race gate.
  Plus, on the tier test: *** JEFF *** found that Tier 3 and the sequence AvgTP were in a photo
  finish (MinProfitPts == AvgTPPts == 200, and the sliced VWAP sits closer to price). Setting
  MinProfitPts to 80 is what made D-5/D-6/D-7 reachable at all.

ARITHMETIC ERRORS I MADE AND CORRECTED ON THE RECORD (kept so the audit trail is honest):
  - claimed a b47 live loss was "$19.00, conservative"; the real ladder gave $23.40, $3.40 OVER
    cap. E9-R1-Q1 as framed was withdrawn.
  - said L2 was "unreachable by construction" when L2's trigger WAS reached (by 459 pts) - the
    real cause was M15 bar-close gating.
  - predicted a 0.03 Tier 3 slice; it is 0.02 (MathFloor(2.5) x 0.01). The code floors, I
    rounded up, and flooring is the conservative direction.
  - wrote "35 closed, 8 retired" in the row disposition, totalling 58 against a 54-row matrix -
    I had double-counted the three SPLIT rows. Caught by ID-by-ID reconciliation.
  - framed an inert Tier 3 as an E9-R1-class defect; Jeff corrected the scope (see Q2-b).

THE THREE OPEN ROWS, SEALED AS KNOWN GAPS RATHER THAN ROUNDED UP:
  C-4 manual SL dragged LOOSER than the boundary. The TIGHTER arm of the same `if` (C-5) fired on
      EVERY derivation in every run; this arm needs a hand-drag mid-sequence. LOW RISK.
  D-4 a leg closed BY HAND mid-sequence. The liveness hook it rides IS proven (D-7, via a tier
      close); only this entry route is untested.
  E-3 adopted magic-0 L1 with the cap armed. THE ONE NOT CLAIMED ON INFERENCE: DDBoundaryPrice
      reads g_state.tickets[] without consulting adoptedL1 so it SHOULD price identically, but
      every R1 run used EA-opened positions, and the adoption path is where this EA has had its
      worst defects (E9-Q2 cost five days). Needs one adopted trade with DDClose armed.
  ALL THREE CLOSE DURING ORDINARY TRADING. None needs a dedicated session.

DEPLOYMENT STATUS AT SEAL: b51 runs on ONE instance (XAUUSD.s, Doo, magic 715358). Seven other
  instances still run b44, WHICH HAS NO LOSS CAP AT ALL. Deploy is Jeff's manual step.

STILL OPEN AFTER THIS SEAL - E9-R1-Q2, THREE FINDINGS NEEDING THEIR OWN GATE 1:
  Q2-a THE CAP/LADDER GEOMETRY WALL. Measured at two cap levels on the live 0.01/0.02/0.03
    incremental ladder at interval 300: $20 dies at L3, $60 dies at L4. Requirement grows
    QUADRATICALLY (L3 $30, L4 $60, L5 $105, L6 $168). The EA arms silently with combinations that
    are arithmetically incapable of reaching the depths the user expects.
    *** JEFF'S LOCKED PRINCIPLE, 2026-10-06: THE CAP IS SACRED AND THE GRID ABIDES BY IT. ***
  Q2-b Tier 3 unreachable at a 0.01 anchor - NARROWED by Jeff to the only harmful case: T3 the
    SOLE enabled tier AND the anchor can never qualify. Behind a live T1/T2 it is a harmless
    no-op (verified: the dispatcher falls through).
  Q2-c Tier 3 racing the sequence TP when MinProfitPts >= AvgTPPts (Jeff's finding).

## b51 SEAL - ONE DEFERRED HOUSEKEEPING ITEM, RECORDED SO IT IS NOT FORGOTTEN.
The EA's own file header lists the sealed enhancements (E1, E4, E5, E6, b39, b40, b41) and does
NOT yet list E9-R1. It should, by the provenance convention the header itself states.
I DRAFTED THAT EDIT AND THEN REVERTED IT, DELIBERATELY. Adding six comment lines changed the file
hash from e87047e9c93eced7 to 7a1f74d337806745. A comment cannot change behaviour, but it breaks
the one guarantee a seal exists to give: THE IDENTITY IN THE RECORD IS THE BINARY THAT WAS
COMPILED AND RUN. A sealed build whose hash no longer matches its Gate Zero is not sealed, it is
merely documented. The EA on disk is byte-identical to what Jeff compiled at 14:27:21.
CARRY IT INTO THE NEXT BUILD: whatever b52 turns out to be, it adds the E9-R1 header block in the
same diff, and that build's own Gate Zero re-establishes the identity. Cost of waiting: zero.

## *** E9-R2 RAISED 2026-10-13 (Jeff, live multi-chart log tests/2026.10.12 184124.510.txt).
## TWO DEFECTS, OBSERVED SIMULTANEOUSLY, BOTH TRACING TO THE SEALED E9-R1 BOUNDARY. ***
Jeff's report: "1. the TP and SL are being applied multiple times. it should be only applied once
as the intended design. 2. For the GBPJPY series the manual TP 210.132 was set on the L1 ...
Apparently L2 was opened but the same manual TP has been applied repeatedly which should not be
the case. Also upon the design, once there was a structure change the manual TP should be
released and the calculated TP should be applied."
BOTH CONFIRMED. Scope: 4 charts (AUDCAD.s H1, GBPCHF.s H1, GBPJPY.s H4, USDCAD.s H4), build b51.

*** TWO CORRECTIONS TO MY OWN FIRST-PASS DIAGNOSIS. BOTH WERE MINE; JEFF CAUGHT THE FIRST. ***
 (1) I SAID "THE DD CAP IS RULED OUT" on GBPJPY/USDCAD because neither logged a "Drawdown Auto
     Close ARMED" line. THAT WAS A FALSE ABSENCE CHECK. Neither chart logged an init block AT
     ALL (grep for the GBPJPY init banner returns 0) - they were ALREADY RUNNING when the
     capture began. ABSENCE OF A LINE IS NOT ABSENCE OF THE STATE.
     Jeff corrected it twice: "205.722 is the SL calculated by the EA based on the Auto Drawdown
     Close capability", then the mechanism - "DD cap was armed but the log already superseded due
     to the flooding of TP SL notifications."
     *** THAT SECOND POINT IS THE SHARPEST THING IN THIS INVESTIGATION: THE DEFECT DESTROYED ITS
     OWN EVIDENCE. *** 1123 writes on one ticket pushed the init block out of the retained
     window, and I then read the resulting gap as proof the feature was off. The flood is both
     the symptom AND the reason the symptom was misdiagnosed.
     VERIFIED ARITHMETICALLY and it reconciles: boundary 205.722 at L1 0.02 @ 209.448 with cap
     $47.11 implies travel = (209.448 + 0.010 - 205.722)/0.001 = 3736.0 pts, hence
     mpp = 47.11/(3736.0 x 0.02) = $0.6305 per point per lot. A 3-digit JPY pair at ~158 USDJPY
     gives 100000 x 0.001/158 = $0.633. MATCH TO 0.4%. The DD boundary IS the SL on GBPJPY.
 (2) I THEN BLAMED CostCoverPoints()/BEStopPrice() for the one-point oscillation (swap drift
     flipping a MathCeil). *** THAT CODE NEVER RAN. *** "BE TRIGGERED" = 0 and
     "TRAILING ACTIVATED" = 0 across all 2048 lines; BEStopPrice is only reached once
     g_state.beApplied is set, which never happened. The theory was plausible and WRONG, and the
     absence check that killed it took one grep I should have run BEFORE proposing it.

--- DEFECT R2-A: THE DD BOUNDARY IS NOT STABLE, SO IT REWRITES THE SL ENDLESSLY -------------
EVIDENCE: 1123 "Exits applied" lines on GBPJPY ticket 2994752430 ALONE, TP CONSTANT at 210.132,
  SL wandering one point at a time and REVERSING: 205.722 -> .723 -> .722 -> .723 -> .724 -> .723
  Distinct SL values and counts on that one ticket: 205.722(4) .723(25) .724(55) .725(84)
  .726(69) .727(42) .728(116) .729(177) .730(125) .731(112) .732(90) .733(30) .734(20) .735(29)
  .736(31) .737(18) .738(9) .739(32) .740(27), plus 207.352(13) .353(14) .354(1) after L2 opened.
  USDCAD ticket 2993705872 shows the same shape at 5-digit scale: 1.44202 .. 1.44206.
ROOT CAUSE - A HOLE IN D11's OWN PREMISE, NOT A CODING SLIP:
  boundary = VWAP - (remaining/(mpp * liveLots)) * _Point + offset
  D4 says the boundary re-derives ONLY on STRUCTURAL change, and D-2/D-3 PASSED on XAUUSD by
  absence over 17 minutes of real elapsed time. THAT PASS WAS REAL BUT NOT GENERAL. The formula's
  inputs are not all structural: mpp = MoneyPerPointPerLot() reads SYMBOL_TRADE_TICK_VALUE, and
  ON ANY PAIR WHOSE QUOTE CURRENCY IS NOT THE ACCOUNT CURRENCY THE BROKER RECOMPUTES THAT VALUE
  CONTINUOUSLY as the cross rate moves. XAUUSD.s on a USD account has a CONSTANT tick value -
  which is exactly why D-2/D-3 passed there and why this stayed invisible for seven builds.
  Modelled sensitivity at the observed values: mpp 0.6290 -> boundary 205.713; mpp 0.6325 ->
  205.734. A ~0.5% tick-value drift moves the boundary ~1 point; the observed 18-point SL range
  needs only ~0.9% drift in USDJPY. THAT IS A NORMAL MORNING.
  EnforceExits then does exactly what it is designed to do: curSL != wantSL -> PositionModify.
  *** THE IDEMPOTENCE CHECK IS NOT BROKEN. The values genuinely differ every pass. *** The defect
  is that a cap denominated in ACCOUNT CURRENCY, converted through a FLOATING cross rate, has no
  deadband - so it can never settle on a cross-quoted instrument.
COST: ~1100 broker round-trips per position per day per chart, invisibly. Broker throttling and
  journal noise are the obvious risks; the subtler ones are that EVERY write is a chance for a
  reject on a live sequence, AND - proven here - THE FLOOD EVICTS THE DIAGNOSTIC HISTORY THAT
  WOULD EXPLAIN IT.
SCOPE: every instrument whose quote currency != account currency. Of the four charts in this log,
  GBPJPY.s (JPY), USDCAD.s (CAD), AUDCAD.s (CAD) and GBPCHF.s (CHF) are ALL affected. XAUUSD.s -
  the ONLY instrument E9-R1 was ever tested on - is the one that is not.

--- DEFECT R2-B: ADOPTION DOES NOT CLASSIFY PRE-EXISTING EXITS -------------------------------
EVIDENCE, and the sequence matters:
  07:05:02.656  ADOPTED UNTAGGED L1: ticket 2994752430 BUY 0.02 @ 209.448 (comment '')
  07:05:02.873  Exits applied to ticket 2994752430: TP 210.132 SL 205.722
  ... 1123 applies, TP CONSTANT at 210.132, for TEN HOURS ...
  17:00:00.459  Recovery L2 OPENED 0.02 @ 208.958
  17:00:00.594  Manual TP 210.132 ADOPTED (was 209.403) - RISK: target moved 729 pts farther
JEFF CONFIRMED 210.132 WAS HIS OWN MANUAL TP, set on the limit order that became L1.
ARITHMETIC ALL VERIFIED: VWAP = (0.02 x 209.448 + 0.02 x 208.958)/0.04 = 209.2030; AvgTP =
  VWAP + 200 pts = 209.403 (log MATCH); 210.132 - 209.403 = 729 pts (log MATCH). Every figure in
  that WARN is correct - it is the CLASSIFICATION that is wrong, not the numbers.
  Corroboration that 210.132 could never have been computed: at adoption levelCount == 1, so
  ComputeTargets uses InpInitialTPPts -> 209.448 + 300 pts = 209.748. The logged 210.132 is
  entry + 684 pts, matching no configured target. It was already on the position.
ROOT CAUSE: AdoptPosition() is THE ONLY registration path that does not classify pre-existing
  broker exits. It calls ResetExitEnforcement() and nothing else: the ticket is never marked
  armed (MarkExitsApplied), g_lastAppliedTP is left 0, and g_state.manualTP is left 0 - so a
  TRADER-SET TP sitting on the position is recorded NOWHERE. Compare: RegisterButtonL1 opens its
  own position (0/0 exits, nothing to classify) and ReconcileManualExits classifies explicitly on
  restart. ADOPTION IS THE ONE PATH THAT CAN INHERIT A TRADER'S EXITS AND IT IS THE ONE PATH THAT
  IGNORES THEM.
CONSEQUENCE, TEN HOURS LATER: the L2 structural recompute runs DetectManualExitEdits, which sees
  a broker TP differing from BOTH the new computed target AND g_lastAppliedTP (still 0 from the
  reset) - and adopts it as a FRESH TRADER EDIT. The b25 discriminator cannot help: it compares
  against g_lastAppliedTP, which adoption never populated.
  *** AND THE RELEASE JEFF EXPECTED DID FIRE, AND WAS DEFEATED BY ORDERING. ***
  AdoptUntrackedLevel calls ReleaseManualTP("level add (L2)") - but manualTP was 0 at that moment,
  so the release was a NO-OP - and EnforceExits runs AFTER, where DetectManualExitEdits then
  ADOPTS the stale broker value. Release-then-adopt, same tick, in that order.
  ABSENCE CHECK ACROSS ALL 2048 LINES: 2 "Manual TP ... ADOPTED", 0 "Manual TP ... RELEASED".
  The release is not merely late - it never appears in the log at all.
JEFF'S DESIGN INTENT IS CORRECT AND THE CODE DOES NOT IMPLEMENT IT: on a structural change the
  manual TP must RELEASE and the computed TP take over (b24 D2/D7, sealed). Instead the stale
  value is freshly ADOPTED as manual on that exact tick and then persists.

RELATIONSHIP BETWEEN THE TWO: R2-A is why the TP looked "applied repeatedly" - the TP was never
  rewritten at all, it rode along on 1123 SL writes. Jeff read one symptom and it decomposed into
  two independent defects in two different sealed areas (E9-R1 boundary stability; Stage 8
  adoption classification). Both are in b51 and both were invisible on XAUUSD.
WHAT THIS SAYS ABOUT THE E9-R1 SEAL: the seal is not wrong, it is NARROWER THAN IT READ. Every
  row was verified on XAUUSD.s (plus one tester run on the same symbol). The matrix never had a
  cross-quoted instrument in it, so D-2/D-3's absence proof was symbol-specific without saying so.
  THE LESSON FOR FUTURE MATRICES: when a money formula reads a BROKER-SUPPLIED value, the matrix
  needs a row for an instrument where that value is not constant.
JEFF'S CALL 2026-10-13: "we may address these issues 1 by 1 but let's put them on the same version
  as it was observed simultaneously." -> ONE build (b52), two Gate 1 decisions, two matrix groups,
  fixed and verified one at a time but delivered together.
GATE 1 IS OPEN. NO CODE UNTIL THE DECISIONS ARE LOCKED.

## *** LOCKED DECISION E9-R2-D15 (Jeff 2026-10-13): THE DD BOUNDARY GETS A DEADBAND, SIZED AS A
## PERCENTAGE OF THE REMAINING BUDGET. *** Gate 1 for defect R2-A.
THE RULE: the boundary keeps re-deriving exactly as D4 says. What changes is the WRITE: the SL is
rewritten ONLY when the newly derived boundary differs from the one currently on the positions by
more than a threshold. Inside the threshold the existing stop is LEFT ALONE.

OPTIONS CONSIDERED AND REJECTED, WITH REASONS:
 - FREEZE mpp at structural change (snapshot the tick value, reuse until the next structural
   event). Rejected: it makes the formula strictly structural but the cap then drifts in REAL
   MONEY as the cross moves, a frozen value can be hours stale, and it needs either a new
   persisted field (schema bump, which DISCARDS the state file) or a re-derive on init.
 - BOTH freeze and deadband. Rejected as unnecessary machinery: the deadband alone reduces the
   writes to near zero, and two new behaviours is two things to verify for one defect.
 - Threshold as a NEW INPUT. Rejected: Stage 1 froze the dialog layout and DD_OFFSET_PTS already
   set the precedent of resolving this class of value as a CONSTANT.
 - Threshold DERIVED FROM SYMBOL_TRADE_STOPS_LEVEL. Rejected, and the reason is the defect itself:
   this broker reports that level DYNAMICALLY (observed 0, 50, and 20-100 pts intraday). A
   threshold that itself moves is exactly the instability being fixed.

*** THE UNIT WAS CHANGED MID-GATE-1, AND THE ARITHMETIC IS WHY. ***
Jeff first chose a FIXED POINT threshold (the InpMinTrailStepPts precedent). I then computed the
money cost and it is NOT uniform, because money-per-point scales with LOTS:
    N=25 pts  ->  GBPJPY 0.02 lots: $0.32 = 0.67% of a $47.11 cap
              ->  XAUUSD 0.10 lots: $2.50 = 12.50% of a $20 cap
  A constant in POINTS is not a constant in MONEY. A fixed point deadband is cheapest exactly
  where the sequence is shallow and most expensive exactly where it is DEEPEST - the wrong way
  round for a loss cap. Jeff revised to percent-of-cap on that evidence.

THE LOCKED FORM:
    #define DD_RESTEP_PCT  0.5        // percent of the REMAINING budget
    thresholdPts = (remaining * DD_RESTEP_PCT/100.0) / (mpp * liveLots)
    rewrite only if |newBoundary - currentBoundary| > thresholdPts * _Point
  The threshold is computed in the SAME terms as the boundary itself (remaining, mpp, liveLots),
  so it is self-scaling across instruments, lot sizes and depths by construction.
  COST IS EXACTLY 0.5% OF THE CAP, EVERYWHERE, AT EVERY DEPTH. That is the whole point of the
  unit change: the promise "your loss is capped at X" becomes "capped at X, within 0.5%".

VALIDATED AGAINST THE OBSERVED DATA BEFORE LOCKING (this is not a projection, it is a replay):
  GBPJPY L1 phase: remaining $47.11, mpp 0.6305, lots 0.02 -> threshold 18.7 pts.
    OBSERVED DRIFT WAS 18 pts (205.722 .. 205.740). 18 < 18.7, so THE ENTIRE FLOOD COLLAPSES TO
    ONE WRITE. The ~1100 modifies on that ticket become 1.
  GBPJPY after L2: lots 0.04 -> threshold 9.3 pts; observed post-L2 range 2 pts -> absorbed.
  XAUUSD 4-leg, cap $20, 0.10 lots, mpp 1.00 -> threshold 1.0 pt, slip $0.10 (0.5%) - the case
    that would have cost 12.5% under the fixed-point form.
  Note the threshold TIGHTENS as the grid deepens (18.7 -> 9.3 pts when lots doubled), which is
  the same direction D11 already moves the boundary itself. The deadband does not fight D11.

WHAT IS EXPLICITLY NOT CHANGED BY D15:
  - The boundary FORMULA is untouched. D11 stands exactly as sealed.
  - D4 (re-derive on structural change) is untouched; the announcer still fires structurally.
  - The SL-exceeded close, the b20 race gate, the min-distance deferral, idempotence and the
    TradeTargetLive gate are all untouched - the deadband sits in front of the write, inside the
    existing single-writer path, and adds NO new SL owner.
  - D2/D6 ownership is untouched: while armed, the boundary still owns the SL.
HONEST STATEMENT OF WHAT IS GIVEN UP: the stop can now sit up to 0.5% of the cap away from the
  mathematically exact boundary. On a $47.11 cap that is $0.24. Jeff accepted this trade knowingly
  in exchange for removing ~1100 broker writes per position per day. It is recorded here so the
  cap's promise is never overstated in the README or the logs.

## *** LOCKED DECISION E9-R2-D16 (Jeff 2026-10-13): MANUAL EXITS ARE ADOPTED, HONOURED UNTIL THE
## NEXT STRUCTURAL CHANGE, THEN THE ENGINES TAKE OVER - SYMMETRICALLY FOR TP AND SL. ***
## Gate 1 for defect R2-B. *** THIS REVERSES THE b24 ASYMMETRY AND THE REVERSAL IS DELIBERATE. ***
JEFF'S WORDS: "any manual TP and/or SL set should be adopted but only until a change in structure
occurs. and if it does, all enabled functionalities should take over overriding the manual set.
And if the user again manually adjust the TP and/or SL of course in compliance in the safety
configurations we set, the EA should then again adopt it and then override when a new level opens
again."

WHAT IS BEING REVERSED, STATED PLAINLY SO IT IS NEVER MISREAD AS A BUG FIX:
  b24 locked an ASYMMETRY. Manual TP releases on structural change; manual SL PERSISTS - "the
  trader's risk statement and level budget", ending only on flat / re-edit / BE-trail
  supersession. That text is in the SequenceState field comment and in ReleaseManualTP's header.
  D16 MAKES THEM SYMMETRIC: both release on structural change.
  THE RATIONALE Jeff is applying: a stop sized against a 1-leg sequence is exactly as stale as a
  target sized against it. Once the arithmetic moves, BOTH edits were made against a structure
  that no longer exists. b24's reasoning for the asymmetry (an SL is a standing risk statement)
  is defensible but it leaves a 4-leg sequence governed by a stop chosen for one leg.
  Same shape as D11 superseding D3: a sealed decision overturned on evidence and intent, recorded
  as a supersession rather than silently edited.

THE FULL LIFECYCLE, AS LOCKED:
  1. ADOPT. A manual TP and/or SL present on a position is ADOPTED into g_state.manualTP/manualSL
     and honoured, SUBJECT TO THE EXISTING SEALED SAFETY GUARDS (all retained, none weakened):
       - post-BE looser SL REFUSED (M6-2: the floor never lowers)
       - conflicting values across tickets in one pass -> NONE adopted (M4-1)
       - a REMOVAL (-> 0) is never adopted (D3/M1)
       - a widening edit is adopted but WARNs with the money figure (trader's responsibility)
       - and D16-C below, the new one.
  2. HONOUR until the next STRUCTURAL change (level add, level close, Tier 1/2/3 fire, trail-arm).
  3. RELEASE on that structural change - BOTH TP and SL - and every enabled engine takes over:
     computed AvgTP, the DD boundary, BE, trail, whichever are armed.
  4. RE-ADOPT if the trader edits again, back to step 1. The cycle repeats per structural event.

D16-C: MANUAL SL vs THE ARMED DD CAP - *** TIGHTER ONLY. ***
  D6 says the boundary owns the SL while armed and may overwrite a tighter manual stop with a
  looser price. D16 NARROWS THAT FOR MANUAL EDITS ONLY: a manual SL is adopted only when it is
  TIGHTER than the current boundary. A manual SL LOOSER than the boundary is REFUSED with a loud
  WARN, because honouring it would breach the declared cap.
  This preserves Jeff's locked principle of 2026-10-06 - *** THE CAP IS SACRED AND THE GRID
  ABIDES BY IT *** - while still letting the trader tighten inside it.

*** D16-D: THE DISTINCTION JEFF RAISED UNPROMPTED, AND IT IS THE SHARPEST POINT IN THIS GATE. ***
  Jeff: "during drawdown reduction when the highest level closes due to any Tier the SL could
  loosen according to our DD Cap if enabled. So in SL if manually changed then only allow Tighter
  but when EA takes over due to change in structure we allow the DD Cap to adjust accordingly to
  preserve the max allowable loss."
  THE RULE: "tighter only" binds MANUAL EDITS. It does NOT bind the EA's own re-derivation. When
  a tier closes a leg and D5 re-derives the boundary LOOSER, that is permitted and correct.
  WHY THESE ARE NOT THE SAME THING, AND IT IS NOT A JUDGEMENT CALL - IT IS ARITHMETIC. Verified
  by replaying the ACTUAL sealed D-5/D-6 tester event (2026.09.28 04:48:13):
     pre-slice  0.26 lots, VWAP 4211.9215, boundary 4204.33 -> loss at boundary -197.38
     post-slice 0.16 lots, VWAP 4213.5938, boundary 4200.68 -> loss at boundary -206.62
     realised already banked by the tier                     -> +8.24 (a PROFIT)
     TOTAL EXPOSURE = -206.62 + 8.24 = *** -198.38 against a $200.00 cap. STILL INSIDE. ***
  The boundary moved 365 points AWAY from price and the cap was never breached, because the tier
  genuinely FREED budget. A manual widening has no such offsetting realised gain - it simply
  spends budget that was never released.
  SO: same direction of movement, two different owners, two different rules. The EA re-spending a
  budget it can prove was freed is NOT the same act as a human widening past the cap. D16-D is
  what keeps "the cap is sacred" true in both cases rather than only in the easy one.

D16-E: THE ORPHAN CASE (Jeff's call, same session). When BOTH manual exits release and NO engine
  claims the stop - InpStopLossPts = 0 AND the DD cap off - the released SL stays physically on
  the position and the EA stops managing it. RULE: release, LEAVE THE STOP, and ANNOUNCE IT. Never
  strip a working stop; removing one is the single unsafe direction this project has consistently
  refused. Identical treatment and wording precedent to C-9 (b51), which handles the orphaned DD
  boundary. Rejected alternative: making the release CONDITIONAL on a successor existing - it
  would make the same structural event release or not depending on unrelated inputs, which is
  harder to reason about and was rejected on exactly that ground.

WHAT D16 DOES *NOT* CHANGE:
  - Every sealed safety guard in DetectManualExitEdits is retained verbatim (see step 1).
  - The b25 discriminator stays; D16 FEEDS it correctly by populating lastApplied at adoption.
  - EnforceExits remains the SINGLE SL/TP writer. D16 adds no new writer and no new owner.
  - D15's deadband is independent and composes cleanly: D16 decides WHAT the stop should be,
    D15 decides WHETHER a change is big enough to write.
THE ROOT FIX THIS ENABLES (defect R2-B): AdoptPosition must CLASSIFY pre-existing broker exits at
  adoption - record them as manual, mark the ticket armed, and seed lastAppliedTP/SL - instead of
  calling ResetExitEnforcement() and recording nothing. Without that, step 1 never happens and the
  stale value resurfaces at the next structural change as a FRESH trader edit, which is exactly
  the GBPJPY failure (adopted 07:05, misclassified 17:00, ten hours later).
GATE 1 CLOSED FOR R2-B. Gate 2 (the matrix) is next; no code until it is sealed.

## E9-R2 GATE 2 SEALED by Jeff 2026-10-13 ("sealed"). docs/R2_MATRIX.md rev 1, 45 rows, 6 groups,
## 16 must-NOT/absence rows. A 10 / B 8 / C 12 / D 5 / E 6 / F 4, reconciled ID by ID.
THE INSTRUMENT RULE IS WRITTEN INTO THE MATRIX HEAD AND IS THE LESSON OF THE WHOLE EPISODE: every
money-formula row is verified on a CROSS-QUOTED instrument (GBPJPY.s / USDCAD.s / AUDCAD.s /
GBPCHF.s), NOT XAUUSD.s. Standing rule for all future matrices: when a money formula reads a
BROKER-SUPPLIED value, the matrix needs a row for an instrument where that value is NOT constant.

## E9-R2 GATE 3 DRAFTED: docs/R2_PLAN_2026-10-13_gate3.md. 9 touch points, +150..190 lines est.
EVERY LINE NUMBER IN THE PLAN WAS READ FROM b51 BEFORE WRITING IT, not recalled - the K-4 rule.
TP1 ReleaseManualExits() replaces ReleaseManualTP (symmetric release; the rename keeps the
  symmetry in ONE function instead of spreading it across four callers where it can drift).
TP2 the four existing release call sites (1037, 1487, 2881, 3011) - callee change only.
TP3 SliceLegAtMarket gains a release hook before the existing announce. THE C-7 KNOWN GAP: the
  slice announces the boundary but releases nothing, the same shape as the D-6 gap found at Gate 3
  of E9-R1, in the same function, for the same reason.
TP4 AdoptPosition classifies pre-existing broker exits - THE R2-B ROOT FIX. TP and SL handled
  INDEPENDENTLY because the GBPJPY ticket carried a TRADER TP and an EA-DERIVED SL (two owners,
  one ticket); classifying "the exits" as a unit would mislabel one.
TP5 the D16-C tighter-only gate, placed in the MANUAL-EDIT path only - which is what makes D16-D
  true by construction: the EA's own re-derivation never passes through DetectManualExitEdits, so
  a tier close that loosens the boundary is unaffected.
TP6 THE C-8 ORDERING FIX, and the subtlest item: reuse the SEALED g_manualDetectSkipOnce
  precedent (already set by ReconcileManualExits for exactly this problem) rather than inventing a
  mechanism. One flag, one consumer, no new state.
TP7 the D15 deadband. DDBoundaryPrice gains out-params for remaining/mpp*lots rather than
  EnforceExits recomputing them - a second copy of the money maths is the B-3 hazard D11 exists to
  prevent.
TP8/TP9 F-3 doc integrity (two sites still claim manual SL PERSISTS - D16 makes that false) and
  the README lifecycle section.
ROW COVERAGE RECONCILED: 9 touch points name 41 rows; the other 5 (A-6, C-6, D-5, E-3, E-5) are
  verification-only and are NAMED in the plan with the reason each has no code site. C-6
  (re-adoption) is EMERGENT - the lifecycle repeats because every step is stateless, so there is
  nothing to code and everything to verify.

*** TWO CORRECTIONS I MADE TO MY OWN PLAN BEFORE PRESENTING IT, BOTH FOUND BY CHECKING THE TREE:
 (1) I wrote that THREE of four release call sites sit above the definition and need a forward
     declaration. It is ONE (1037 vs the definition at 1231). More usefully: *** b51 ALREADY
     COMPILES THAT WAY WITH NO FORWARD DECLARATION ***, so MQL5 resolves this case on its own and
     the rename needs no decl. The b45 R1 block DID need them - so the real K-4 lesson is knowing
     WHICH cases need decls, not assuming all do. Recorded in the plan's risk register.
 (2) The first draft covered 41 of 45 rows with no statement about the other 4 (plus C-6). Caught
     by diffing the plan's row mentions against the sealed matrix IDs - the same enumeration habit
     that caught the 58-vs-54 count in R1 and the 14-vs-16 must-NOT count in this matrix. ***
GATE 3 AWAITING JEFF'S CONFIRMATION. NO CODE UNTIL CONFIRMED.

## b52 BUILD STAGE 1 of 2 (R2-A, the D15 deadband) - IN PROGRESS, NOT YET COMPILED.
TP7 LANDED. 78 insertions, 8 deletions; every deletion is a line REPLACED by its updated form
(the build tag, the DDBoundaryPrice fwd decl, its definition, and the five call sites). No logic
removed. check_hygiene PASS. Brace delta -1, IDENTICAL to b51's baseline (a brace inside a string
literal). CR = LF = 5799, final byte a bare '+', matching b44..b51 exactly.
HOW THE DEADBAND IS WIRED, and why it is not a second copy of the money maths:
  DDBoundaryPrice ALREADY computes travelPts = remaining/(mpp*liveLots) to solve the boundary.
  That value IS the deadband's denominator. So the function now RETURNS it through a new
  &travelPtsOut parameter and EnforceExits takes a percentage of it:
      thrPts = ddTravelPts * DD_RESTEP_PCT / 100.0
  Recomputing remaining/mpp/liveLots in the caller would have been a SECOND COPY of the money
  maths - precisely the B-3 hazard D11 exists to prevent. One computation, one consumer.
  MQL5 CANNOT DEFAULT A REFERENCE PARAMETER, so all five call sites were updated rather than the
  one that needs it. That is why the deletion count is 8 and not 1 - checked and expected, not a
  surprise at diff time.
A-9 IS EXPLICIT IN THE CODE: if no SL is held yet, the first boundary writes UNCONDITIONALLY.
  A deadband against NOTHING would leave a fresh sequence uncapped until it drifted enough.
A-2's HOLD BRANCH logs ONCE PER DISTINCT HELD PRICE via AlreadyLogged, not per tick - the fix must
  not replace a write flood with a log flood.

*** ONE HYGIENE SLIP CAUGHT AND CORRECTED DURING THE SPLICE, RECORDED BECAUSE IT WOULD HAVE
BROKEN THE BUILD: *** my CRLF pipeline stripped the final LF but LEFT the trailing CR, giving
CR=5800 / LF=5799 and a file ending "+\r". b51 ends with a BARE '+' - no CR, no LF - and
CR=LF=5729. Fixed by removing the last TWO bytes instead of one. This is the same trap that has
bitten every build in this series; the difference is that the counts are now checked against b51's
actual values rather than assumed.
NEXT: R2-B (TP1-TP6, TP8-TP9). ONE Gate Zero at the end on the complete b52, per the plan.

## *** b52 BUILT COMPLETE 2026-10-14. c2b3453f7eff2e85 / 5987 lines. GATE ZERO PENDING. ***
DELTA vs b51 (e87047e9c93eced7 / 5729): +258 lines, 294 insertions / 36 deletions.
EVERY ONE OF THE 36 DELETIONS IS A LINE REPLACED BY ITS UPDATED FORM - no logic was removed:
the build tag; the old ReleaseManualTP function (superseded by ReleaseManualExits); the
g_manualDetectSkipOnce declaration (RELOCATED, not deleted); the five DDBoundaryPrice call sites;
the four release call sites; the manualSL struct comment; three log strings that would now LIE.
HYGIENE: check_hygiene PASS. CR = LF = 5987, final bytes "--+" matching b44..b51. Brace delta -1,
IDENTICAL to b51's baseline. Paren 0. No new input (62 before, 62 after). Schema UNCHANGED at 5.

ALL NINE TOUCH POINTS LANDED:
 TP7 the D15 deadband (stage 1, committed f780a65).
 TP1 ReleaseManualExits() replaces ReleaseManualTP - symmetric release, D16-E orphan announcement,
     F-2 handoff, and the C-8 skip-flag set.
 TP2 the four release call sites updated; each comment now carries its b52/D16 marker and says
     which b24 note it retires (M7-4, M3-4).
 TP3 the slice release hook - BEFORE the announce, so the boundary derives with ownership cleared.
 TP4 AdoptPosition classifies pre-existing exits - THE R2-B ROOT FIX.
 TP5 the D16-C tighter-only gate, chained as if(ddRefuse){} else if(BE floor) else {adopt} so the
     sealed BE refusal keeps its exact position and wording.
 TP6 the C-8 ordering fix - ReleaseManualExits sets the SEALED g_manualDetectSkipOnce flag.
 TP8 F-3 doc integrity: the manualSL struct comment, AND three LIVE LOG STRINGS that still told
     the user "Persists across level adds". Those were not comments - they were lines the EA would
     have printed to Jeff, asserting retired behaviour. Found by grepping for the claim rather
     than for the two sites the plan named.
 TP9 README - DEFERRED to its own commit, see below.

*** THREE THINGS CHECKED DURING THE BUILD THAT CHANGED WHAT I DID: ***
 (1) MQL5 FORWARD RESOLUTION - SETTLED ON EVIDENCE, NOT BELIEF. The plan worried about ordering.
     b51 ALREADY has Log() at line 359 reading g_cfgCapture/g_cfgReason declared at 3499-3500 -
     over 3000 lines later - and it compiles. So MQL5 resolves forward references to BOTH
     functions and file-scope globals. TP4 therefore needed no relocation of the lastApplied
     globals. A forward declaration for ReleaseManualExits was still added: redundant costs
     nothing, missing costs a Gate Zero.
 (2) g_manualDetectSkipOnce had to MOVE UP (it was declared at 1716, below ReleaseManualExits at
     ~1258). Moved to the early globals block with the R1 forward declarations, and a pointer
     comment left at its old home so the b24/M7 rationale stays where a reader expects it.
 (3) THE FINAL-BYTE TRIM DIFFERS BETWEEN STAGES AND I GOT IT WRONG ONCE IN EACH DIRECTION. Stage 1
     needed minus-TWO bytes (sed added a CR to a file that still had its final LF). Stage 2 needed
     minus-ONE (no trailing LF survived the awk/head pipeline, so sed added only a CR). I trimmed
     two in stage 2 first and produced a file ending "---" instead of "--+" - caught by diffing
     the last three bytes against b51 rather than assuming the recipe. THE RULE FOR NEXT TIME:
     never apply a fixed trim; compare the candidate's final bytes to the baseline's.

WHAT IS DELIBERATELY NOT DONE YET:
 - TP9 (README) is a documentation change with no bearing on the compile. It goes in a separate
   commit so the Gate Zero identity covers CODE ONLY and a doc edit can never move the hash.
 - THE EA HEADER STILL DOES NOT LIST E9-R1 OR E9-R2. The b51 seal recorded this deferral
   deliberately (adding comment lines moves the hash and breaks the seal's identity guarantee).
   b52 is the build that was supposed to carry it - IT DOES NOT, because the same argument applies
   until b52's own Gate Zero passes. CARRY IT TO b53, or add it in the same diff as any post-Gate-
   Zero fix. Recorded so it is not forgotten a third time.
NEXT: Jeff compiles b52 (c2b3453f7eff2e85 / 5987 lines). Gate 4 verification is group by group,
starting with A-2 (the replay: ~1100 writes must become 1) on a CROSS-QUOTED chart.

## b52 GATE ZERO FAILED ON THE FIRST COMPILE, FIXED, REBUILT. 2026-10-14.
ERROR (Jeff's MetaEditor): "undeclared identifier 'DD_RESTEP_PCT'  TRTM.mq5  2060  46"
CAUSE - AND IT IS A THIRD ORDERING RULE I HAD NOT DISTINGUISHED: I placed the new constant beside
DD_OFFSET_PTS in the E9-R1 block (~line 4130), where it belongs BY TOPIC. The deadband CONSUMES it
inside EnforceExits at ~line 2060 - TWO THOUSAND LINES EARLIER.
  A #define is a PREPROCESSOR directive. Unlike a FUNCTION or a FILE-SCOPE GLOBAL - both of which
  MQL5 resolves forward across the whole file - a MACRO exists only from its own line onward.
*** THIS IS THE SAME SESSION IN WHICH I PROVED FORWARD RESOLUTION WORKS FOR FUNCTIONS AND GLOBALS
(Log() at 359 reads g_cfgCapture declared at 3499, and b51 compiles). I then OVER-GENERALISED that
proof to macros, which obey the opposite rule. The evidence I gathered was correct; the inference
I drew from it was too broad. ***
THE THREE RULES, now written where the constant lives so the next build does not relearn them:
  functions      - forward references RESOLVE
  globals        - forward references RESOLVE
  #define macros  - forward references DO NOT RESOLVE. Define before first USE, always.
FIX: the constant and its rationale moved to the CONSTANTS block (after TRTM_UNKNOWN_MAX_AGE_SEC,
line ~172), with the compile error itself recorded in the comment so the placement is never
"tidied" back. Diff vs the broken build: 23 insertions, 12 deletions - the block removed from one
place and re-added in another. NO LOGIC TOUCHED.
SWEEP RUN BEFORE REBUILDING: every #define in the file checked against its first use on CODE lines
(comments stripped first - my first pass flagged four false positives by matching names inside
comment text). ALL CLEAN: every macro is defined before its first code use.
BUILD: b52, bf3aef020416afdb, 5998 lines (was c2b3453f7eff2e85 / 5987). check_hygiene PASS,
CR = LF = 5998, final bytes "--+", brace delta -1 identical to baseline. GATE ZERO RE-PENDING.

## HOUSEKEEPING REVIEW 2026-10-14 (Jeff asked whether comments and dead code could be trimmed).
MEASURED, NOT ESTIMATED: 5998 lines = 4284 code (71%), 1434 comment-only (23%), 280 blank.
DEAD CODE FOUND: essentially NONE. Every global is referenced. Of six functions with a single
  textual occurrence, FIVE are MT5 EVENT HANDLERS (OnTick, OnTimer, OnDeinit, OnChartEvent,
  OnTradeTransaction) - the terminal calls them, not the code.
  THE ONLY GENUINE DEAD CODE IS TFShort(), 5 lines, zero callers. QUEUED FOR b53 (not b52: that
  build is mid-Gate-Zero and its hash must stay stable).
  OnTradeTransaction is EMPTY but KEPT - it is a documented Stage 3+ intention AND an MT5 handler;
  deleting it changes which events the terminal delivers, so it is a behaviour change, not
  housekeeping.
COMMENTS: RECOMMENDED AGAINST TRIMMING, and Jeff agreed ("if there's nothing we can remove then
  that's ok"). They are not explaining WHAT the code does - they record WHICH DEFECT produced each
  line and WHAT THE EVIDENCE WAS. The file's own header states the rule: "They are the audit trail
  - do not strip them."
  *** THIS SESSION IS THE ARGUMENT FOR THEM. Three times today a comment caught an error: ***
   - SliceLegAtMarket's b45 comment ("no ReleaseManualTP fires") is what revealed the SAME gap
     existed for manual exits -> matrix C-7, a code addition that would otherwise have been missed.
   - The manualSL field comment ("PERSISTS across structure changes") is what F-3 exists to fix;
     without it D16 would silently contradict its own documentation.
   - Three LIVE LOG STRINGS still told the user "Persists across level adds" - found by grepping
     the CLAIM, not the two sites the Gate 3 plan named. Those were lines the EA would have
     PRINTED, asserting retired behaviour.
SPLIT INTO #include FILES: raised as the real answer if NAVIGATION is the pain (state / exits /
  recovery / tiers / panel / DD). *** JEFF DECLINED FOR NOW ("not to split at this time"). ***
  Parked, not rejected - it needs its own Gate 1 and would reduce the file without losing a line
  of audit trail.

## *** E9-R2-C RAISED 2026-10-14 (Jeff, DEMO GBPJPY.s b52 first run, tests/2026.10.14 004249.152.txt)
## A MANUAL SL IS INVISIBLE TO THE CLASSIFIER WHENEVER InpStopLossPts = 0. QUEUED FOR b53. ***
JEFF'S REPORT: "The Manual SL change is not being honored even though in the tighter path."
CONFIRMED - AND IT IS NOT D16-C. D16-C (the tighter/looser gate added at TP5 in b52) NEVER RAN.
The edit never reached the classifier at all.

ABSENCE CHECK ACROSS ALL 19 LINES OF THE LOG:
  "Manual SL ... ADOPTED"                = 0
  "Manual SL ... REFUSED"                = 0
  "LOOSER than the drawdown boundary"    = 0   (the D16-C refusal text)
  "Manual SL REMOVAL"                    = 0
  Distinct SL values the EA ever wrote: 201.509 and 201.510 - BOTH the DD boundary.
  NOT adopted AND NOT refused is the signature of a value that was never CLASSIFIED, as opposed
  to one that was judged and rejected. That distinction is what located the defect.

ROOT CAUSE - PRE-EXISTING b24 CODE, NOT b52:
  DetectManualExitEdits computes its baseline as
      baseSL = (g_state.manualSL > 0.0) ? g_state.manualSL : compSL
  and then gates ALL SL detection behind
      if(!trailingActive && baseSL > 0.0 && curSL > tol && MathAbs(curSL - baseSL) > tol && ...)
  With InpStopLossPts = 0, ComputeTargets SKIPS its entire `if(InpStopLossPts > 0)` block, so
  compSL returns 0.0. No manual SL is owned yet, so manualSL is 0.0 too. baseSL is therefore 0.0
  and *** THE CONDITION SHORT-CIRCUITS ON `baseSL > 0.0` BEFORE IT EVER EXAMINES THE EDIT. ***
  candSL is never assigned; no adopt branch, no refuse branch, nothing logged. The enforce loop
  then writes the DD boundary over the trader's stop on the next pass - visible in the log at
  00:44:05 and 00:44:08, both rewriting SL 201.510.

*** THE PROOF IS IN JEFF'S OWN LOG, ON THE SAME TICK: THE MANUAL TP WAS ADOPTED. ***
  00:43:40 "Manual TP 210.870 ADOPTED (was 210.091) - RISK: target moved 779 pts farther"
  baseTP = (manualTP > 0) ? manualTP : compTP, and compTP = 210.091 because InpInitialTPPts = 300.
  baseTP > 0.0 PASSES, so the TP edit was seen, classified and adopted.
  SAME FUNCTION, SAME PASS, SAME TRADER ACTION, OPPOSITE OUTCOME - and the only difference is that
  one input is 300 and the other is 0. That is the whole defect in one sentence.

WHY IT HAS BEEN INVISIBLE SINCE b24: with InpStopLossPts = 0 and no DD cap, there was no stop on
  the position at all, so there was nothing for a trader to drag and nothing to misclassify. E9-R1
  (b45+) made the DD boundary put a stop there WHILE InpStopLossPts stays 0 - which is exactly
  Jeff's standing configuration. The feature that made the stop exist is what exposed the hole.

SECOND GATE CHECKED SO THE FIX IS NOT HALF A FIX: would g_lastAppliedSL have blocked it anyway?
  No. At that moment g_lastAppliedSL = 201.510 (the boundary the EA itself wrote). A TIGHTER manual
  stop on a BUY sits far above it, so `MathAbs(curSL - g_lastAppliedSL) > tol` PASSES.
  *** baseSL == 0 IS THE ONLY BLOCKER. Fixing baseSL is NECESSARY AND SUFFICIENT. ***

THE SHAPE OF THE FIX (Gate 1 still owed - this is the question, not the answer):
  baseSL needs a THIRD fallback when both manualSL and compSL are zero. The natural candidate is
  the DD boundary itself, since while the cap is armed that IS the stop in charge - the same
  "reflect the value actually in charge" principle as b26 (manual TP display) and b48/D9 (the
  projection). But that is a DECISION about what the baseline MEANS when the boundary is the only
  stop, and it interacts with D16-C (which compares a candidate against that same boundary), so it
  gets a locked decision rather than a one-line patch.
  OPEN QUESTION FOR GATE 1: with the cap armed and InpStopLossPts = 0, is the manual-edit baseline
  (a) the DD boundary, (b) the last applied SL, or (c) "any non-zero broker SL is a candidate"?

MATRIX GAP, STATED PLAINLY: docs/R2_MATRIX.md rows C-3 and C-4 cover manual SL TIGHTER and LOOSER
  than the boundary - but NEITHER says "with InpStopLossPts = 0", which is Jeff's stated normal
  configuration. I wrote the D16-C gate and reasoned about its branches without ever asking what
  baseSL holds in that config. The matrix inherited the same blind spot. A new row is owed at b53:
  "manual SL edited while InpStopLossPts = 0 and the DD cap armed -> the edit must be CLASSIFIED
  (adopted or refused), never silently ignored."

WHAT IS CONFIRMED WORKING IN THE SAME RUN (do not lose this in the defect):
  GATE ZERO PASSED on the demo (b52, GBPJPY.s, magic 758860, HEDGING, stops level 25 pts).
  *** THE D15 DEADBAND FIRED CORRECTLY, WHICH IS A-2's MECHANISM: ***
    "DD boundary 201.509 is within 41.5 pts of the stop already held (201.509) - HOLDING, no
     rewrite (E9-R2 D15: 0.50% of the remaining budget)."
    AUDITED: boundary 201.509 from entry 209.791 implies travel (209.791 - 201.509 + 0.010)/0.001
    = 8292.0 pts; threshold = 8292.0 x 0.5% = 41.5 pts. LOG MATCHES EXACTLY.
    Implied mpp = 52.35/(8292.0 x 0.01) = $0.6313/pt/lot - consistent with a 3-digit JPY pair.
  Cap arithmetic: 2617.36 x 2.00% = 52.3472 -> $52.35. EXACT.
  TP arithmetic: entry 209.791 + 300 pts = 210.091 EXACT; manual 210.870 is 779 pts farther EXACT.
  A-2 IS NOT YET CLAIMED: the later "Exits applied" lines were driven by Jeff's TP edit, not by
  tick-value drift, so the row still needs a multi-hour run with no manual intervention.
JEFF'S CALL 2026-10-14: "let's line up the fix on the next iteration" -> b53. b52 stays as built
  (bf3aef020416afdb / 5998 lines); its Gate 4 verification continues meanwhile.

## *** b52 VERIFICATION RUN 2 (demo GBPJPY.s M1, 2026-10-14 14:13-15:15). C-8 PASSES. ***
## tests/2026.10.14 004249.152.txt lines 20-48. Cap $52.38 (2.00% of 2618.94).
CONFIG: InpRecoveryTF M1 nominal but the log shows PERIOD_M15 on the signal line - the recovery
  TF input was NOT actually changed to M1 on this run. Levels still arrived (62 minutes to L2),
  so the test worked, but note it: the "Recovery signal: PERIOD_M15" line is the authority on
  which TF gated the entry, not the chart period in the log prefix.

*** C-8 PASS - THE ORDERING TRAP, AND THE SINGLE MOST IMPORTANT ROW IN b52. ***
  15:15:00.731  Recovery L2 OPENED: 0.02 lots BUY @ 209.859
  15:15:00.731  Manual TP 210.651 RELEASED - level add (L2)
  15:15:00.731  DD boundary re-derived after L2 opened: 207.158
  15:15:00.979  Exits applied: TP 210.312 SL 207.158
  ABSENCE CHECK: ZERO "ADOPTED" lines anywhere after that RELEASE.
  ON b51 THIS EXACT SEQUENCE PRODUCED "Manual TP 210.132 ADOPTED" ON THE SAME TICK - the release
  fired and DetectManualExitEdits immediately re-adopted the stale broker value. The sealed
  g_manualDetectSkipOnce flag, reused rather than reinvented, HELD.
  FOLLOW-THROUGH IS CORRECT TOO: the computed AvgTP 210.312 took over = VWAP + 400 pts exactly.
  The manual target is gone and the engine owns the exit - the D16 lifecycle Jeff described.

EVERY FIGURE RECOMPUTED, ALL EXACT:
  VWAP = (0.01 x 210.018 + 0.02 x 209.859)/0.03 = 209.9120
  AvgTP = VWAP + 400 pts = 210.312                     LOG 210.312  MATCH
  L2 trigger = 210.018 - 150 pts = 209.868             LOG 209.868  MATCH
  L1 threshold: travel (210.018-201.736+0.010)/0.001 = 8292.0 pts x 0.5% = 41.5   LOG 41.5  MATCH
  L2 threshold: travel (209.9120-207.158+0.010)/0.001 = 2764.0 pts x 0.5% = 13.8  LOG 13.8  MATCH
  *** THRESHOLD TIGHTENED 41.5 -> 13.8 pts as lots went 0.01 -> 0.03. *** D15 self-scaling with
  depth, OBSERVED rather than argued - and it tightens in the same direction D11 moves the
  boundary itself, which is what the Gate 1 note predicted.
  STRONG INTERNAL CHECK, UNPLANNED: implied mpp = 0.631693 at L1 and 0.631693 at L2 - IDENTICAL TO
  SIX DECIMALS, derived from two completely different boundary prices at two different lot totals.
  The money basis is consistent across depths, which no single-depth check could have shown.

ROWS CLOSED ON THIS RUN: C-8 (ordering, by absence), C-1 (release on level add), D-1 (boundary
  re-derives on the level-add hook), A-1 and A-3 (threshold arithmetic and its tightening with
  depth), and the B-3 principle (TP and SL handled independently - the TP released while the
  boundary SL was re-derived separately on the same tick).

*** TWO THINGS DELIBERATELY NOT CLAIMED: ***
 (1) A-2 IS STILL OPEN AND THIS RUN DOES NOT CLOSE IT. The HOLDING lines show the boundary moving
     201.736 -> 201.738 -> 201.739 across TWO HOURS - about 3 points of drift against a 41.5-point
     threshold. THE DEADBAND WAS NEVER STRESSED. It held correctly, but what that proves is that
     there was no flood to suppress on this window, NOT that it suppresses one. Claiming A-2 here
     would be exactly the false pass that D-2/D-3 gave on gold for seven builds.
     THE ONLY THING THAT SETTLES IT: run the SAME window on b51 (e87047e9c93eced7) and compare
     "Exits applied" counts. b51 floods + b52 quiet = proven. BOTH quiet = the tester/demo feed has
     a near-constant tick value on this window and A-2 can only close on a live flooding chart.
 (2) E9-R2-C IS VISIBLE AGAIN AND UNCHANGED. Three "Manual TP ADOPTED" events on this run (the TP
     path classifies fine); ZERO manual-SL events of any kind. Third appearance of the same
     asymmetry, same cause: baseSL == 0 because InpStopLossPts = 0. Fix queued for b53.

## *** b52 VERIFICATION RUN 3 (demo GBPJPY.s, 2026-10-14 15:15-16:56, THE CLOSE). ***
## tests/2026.10.14 004249.152.txt lines 49-66 (file now 66 lines). ROWS CLOSED: E-5, C-6.
## *** AND THE R2-A MECHANISM CAUGHT IN THE ACT - see the mpp drift below. ***
JEFF'S REPORT: "TP was now hit. L3 did not fire though."

*** WHY L3 DID NOT FIRE - CORRECT BEHAVIOUR, NOT A DEFECT. ***
  L2 filled 209.859 -> L3 trigger = 209.859 - 150 pts = 209.709, needing an M15 bar to CLOSE
  at or below it. ABSENCE CHECK: "Recovery signal" appears EXACTLY ONCE in all 66 lines (line 40,
  the L2 trigger). Zero occurrences of "L3" / "level 3" / "3 level". After 15:15 price went the
  OTHER WAY - up 433 pts to the TP at 210.142. L3 was never within reach.
  THE PROXIMATE CAUSE IS JEFF'S OWN MANUAL TP: computed AvgTP after L2 was 210.312; Jeff pulled it
  to 210.142, i.e. 170 pts NEARER price. The sequence banked before it could deepen. A manual TP
  tighter than the computed target structurally FORECLOSES deeper recovery levels - worth stating
  because it is a consequence of D16 adoption that no matrix row names.

THE CLOSE, AUDITED TO THE CENT. mpp solved FROM THE LOG, not assumed:
  L1: (210.142 - 210.018) = 124 pts x 0.01 x 0.631693 = $0.7833
  L2: (210.142 - 209.859) = 283 pts x 0.02 x 0.631693 = $3.5754
  TOTAL $4.3587 -> $4.36.   LOG at 16:27 "projected at TP +4.36".  EXACT.
  Recomputed at BOTH mpp values below ($4.3587 / $4.3571) - both round to $4.36, so the audit
  holds regardless of which tick value was live. Both legs TP-hit on the same tick 16:56:58.143.

*** E-5 PASS (restart over a classified sequence). ***
  16:27:41.507 Deinit (reason 3) - state saved (sequence alive)   [chart period M1 -> M5]
  16:27:41.532 Reconcile: manual TP 210.142 ownership continues across restart (broker agrees)
  16:27:41.532 Reconcile complete: dir=BUY levels=2    State persistence self-test: PASS
  Manual ownership classified before the restart SURVIVED it via the existing persisted fields,
  with no schema change (E-4 holds: self-test PASS, schema still 5).
*** C-6 PASS (re-adoption after release). ***
  THE FULL CYCLE IN ONE SEQUENCE: 14:23 adopt 210.603 -> 14:23 adopt 210.651 -> 15:15 RELEASED on
  the L2 add -> 16:18 "Manual TP 210.142 ADOPTED (was 210.312)" = adopted AGAIN post-release.
  The lifecycle Jeff specified, observed end to end rather than argued.

*** THE R2-A MECHANISM, MEASURED - THE MOST VALUABLE FINDING ON THIS RUN. ***
  Two re-derives, 72 minutes apart, on INPUTS THAT ARE BYTE-FOR-BYTE IDENTICAL:
    15:15:00.731  DD boundary re-derived after L2 opened:        207.158
    16:27:41.542  DD boundary re-derived after init (restart):   207.157
  Same VWAP 209.912000, same cap $52.38, same remaining $52.38, same 0.03 lots, same balance
  2618.94 (CHECKED: the ARMED lines at 14:13 and 16:27 BOTH read 2618.94 - I first guessed a
  balance change and the log refuted it). THE ONLY FREE VARIABLE IS mpp. Solving D11 backwards:
    boundary 207.158 requires travel 2764.000 pts -> mpp = 0.63169320
    boundary 207.157 requires travel 2765.000 pts -> mpp = 0.63146474
  *** DRIFT 0.00022846 = 0.0362% OF THE TICK VALUE, AND IT MOVED THE BOUNDARY A FULL POINT. ***
  THIS IS SYMBOL_TRADE_TICK_VALUE BEING RECOMPUTED BY THE BROKER ON A CROSS-QUOTED PAIR - the
  precise mechanism R2-A exists to suppress, now MEASURED on this account rather than inferred
  from the 4-chart log. A-2's premise is confirmed real here even though A-2 itself stays open.
  WOULD D15 HAVE SUPPRESSED IT? YES: 1 pt move vs a 13.8 pt threshold at this depth.
  SO WHY DID IT WRITE? Because "restart re-derive" is a STRUCTURAL re-derive at init, not an
  EnforceExits pass - and A-8 requires structural changes to re-derive REGARDLESS of the deadband.
  *** THIS IS A-8 BEHAVING CORRECTLY, NOT A DEADBAND MISS. *** Recording the distinction because
  the surface reading ("the boundary moved inside the deadband") is the wrong one.

*** C-2 EXPLICITLY NOT CLOSED, AND THIS RUN CANNOT CLOSE IT. ***
  Both legs closed on the SAME TICK (16:56:58.143), so levelCount went 2 -> 0 directly and the
  `if(g_state.levelCount > 0)` branch holding ReleaseManualExits("level close") WAS SKIPPED
  ENTIRELY. C-2 needs a close that LEAVES SURVIVORS - a DD tier partial close, or one leg hitting
  its own stop. Not a defect; untested. Same discipline as run 2's refusal to claim A-2.
ALSO UNCHANGED: A-2 still needs the b51 A/B or a live flooding chart. E9-R2-C neither confirmed
  nor cleared - this run never touched an SL (absence: zero "Manual SL" lines in 66).

## ============================================================================
## *** b53 GATE 1 - LOCKED DECISIONS. Jeff, 2026-10-14. ***
## E9-R2-C: a manual SL is invisible to the classifier whenever InpStopLossPts = 0.
## ============================================================================
DEFECT RE-CONFIRMED IN LIVE SOURCE (not from notes) before anything was locked:
  src/TRTM.mq5:1882   double baseSL = (g_state.manualSL > 0.0) ? g_state.manualSL : compSL;
  src/TRTM.mq5:1910   if(!g_state.trailingActive && baseSL > 0.0 && curSL > tol && ...)
  With InpStopLossPts = 0, ComputeTargets skips its SL block -> compSL = 0.0; nothing owned ->
  manualSL = 0.0; so baseSL = 0.0 and THE GATE SHORT-CIRCUITS BEFORE EXAMINING THE EDIT.
  The TP gate at 1904 is STRUCTURALLY IDENTICAL and survives only because compTP is non-zero.
  SAME FUNCTION, SAME PASS, OPPOSITE OUTCOME - the only difference is 300 vs 0.
  PRE-EXISTING b24 CODE. E9-R1 made the boundary put a stop there WHILE InpStopLossPts stays 0,
  which is Jeff's standing config - the feature that made the stop exist is what exposed the hole.

*** D17 (LOCKED, option (a)): WHEN InpStopLossPts = 0 AND THE CAP IS ARMED, THE MANUAL-EDIT
*** BASELINE IS THE DD BOUNDARY ITSELF.
  RATIONALE: the baseline must be the stop ACTUALLY IN CHARGE. While the cap is armed that IS the
  boundary. Same principle already sealed twice: b26 (manual TP display reflects the owner) and
  b48/D9 (the projection prices what will really happen). It also unifies the test: D16-C already
  compares candidates against this same boundary, so adopt/refuse becomes ONE coherent comparison
  instead of two baselines that can disagree.
  SCOPED DELIBERATELY: the boundary is the baseline ONLY WHEN InpEnableDDClose IS ON. With the cap
  OFF and InpStopLossPts = 0, NO engine owns a stop at all - that is the C-11 / D16-E ORPHAN case,
  already decided (announce it, leave the stop, do not manage it). D17 must not quietly start
  managing it. REJECTED (b) g_lastAppliedSL: whenever the cap is armed that value IS the boundary,
  so (b) is (a) by a less direct route, and it has no defined meaning when nothing was ever written.
  REJECTED (c) "any non-zero broker SL is a candidate": requires deleting the `baseSL > 0.0` guard,
  which is LOAD-BEARING for the b2 fresh-position rule and the b25 stale-write discriminator.

*** D18 (LOCKED, option (a2)): THE WIDEN WARNING TELLS THE TRUTH IN BOTH WORLDS. ***
  FOUND BY VERIFYING D17 RATHER THAN ASSUMING IT - and it is the reason Gate 1 was worth running:
  with baseSL = the boundary, D16-C at 1965 REFUSES every candidate looser than the boundary. So at
  the adopt branch (1983) candSL is GUARANTEED tighter than baseSL, and
      if(dir * (baseSL - candSL) > tol)     // "RISK: max loss widened ~X"
  *** CAN NEVER BE TRUE IN THAT CONFIG. *** The WARN at 1986 becomes unreachable whenever the cap
  is armed and InpStopLossPts = 0. That is not a flaw in D17; it is D17 exposing that the widen
  warning was written for the PRE-CAP world, where baseSL was a computed SL a trader could
  legitimately loosen. With the cap armed, loosening is refused outright - there is nothing to warn
  about. REJECTED (a1) "leave it, it is merely unreachable": shipping a branch that cannot fire in
  Jeff's standing configuration invites a later reader to read it as a defect, and the matrix would
  have to carry a footnote forever.
  LOCKED INSTEAD: the boundary-baseline case logs its OWN INFO - the candidate is tighter than the
  boundary, and BY HOW MANY POINTS. That figure is the sentence that was missing. The existing
  widen WARN stays live and reachable for the InpStopLossPts > 0 and cap-off paths.

*** D19 (LOCKED): ONE BOUNDARY CALL PER DETECTOR PASS. ***
  D17 would make DDBoundaryPrice run THREE times per EnforceExits pass: the new baseline (1882),
  D16-C (1961), and the enforcer (2034). All three are pure - VERIFIED, not assumed: the only side
  effect in the whole body (4244-4322) is one AlreadyLogged-guarded WARN, idempotent by
  construction. So three calls are CORRECT but wasteful, and three copies of one value can drift.
  CONSOLIDATE THE TWO INSIDE DetectManualExitEdits into one call at the top. ORDERING VERIFIED:
  the 1961 call sits inside the `candSL > 0.0` block AFTER the ticket loop; the baseline is needed
  at 1882 BEFORE it; same function, NO state mutation in between, so one value serves both.
  LINE 2034 IS LEFT ALONE - it is in EnforceExits, a different scope, and threading a parameter
  through would widen the diff for no gain. b52 already proves the call pattern (its own comment at
  1961 reads "pure read, no writes").

ALSO IN b53 (debts, all previously deferred):
  1. TFShort() removal - 5 lines, ZERO callers, the only genuine dead code found in the housekeeping
     sweep. Deferred from b52 because Gate Zero had not yet passed on b52.
  2. The E9-R1 + E9-R2 header block in the EA header - DEFERRED TWICE NOW (b51, b52).
  3. F-3: the SequenceState.manualSL field comment and ReleaseManualExits' header still claim the
     manual SL PERSISTS. D16 retired that in b52 and the comments were not updated. F-3 cannot
     close until they are.
MATRIX: C-13 already added at rev 2 (2026-10-14) ahead of this Gate 1. b53's own rows for D17/D18/
  D19 are owed at Gate 2.
BLOCKED-ROW NOTE, THE REASON b53 JUMPS THE QUEUE: C-3, C-4, D-1, D-3 and D-4 are ALL manual-SL rows
  and ALL unreachable while E9-R2-C stands - the edit never reaches the classifier, so there is
  nothing to adopt or refuse. FIVE b52 MATRIX ROWS ARE GATED BEHIND THIS FIX. They carry forward to
  b53's Gate 4 and get verified in one pass instead of two.

## *** b53 GATE ZERO PASSED 2026-10-15. THE TEST CONFIG IS RECORDED HERE BECAUSE IT WAS NOT. ***
BUILD: b53, 1d764698e8a8150c, 6074 lines. Demo GBPJPY.s, magic 758860, HEDGING, stops level 25 pts.
GATE ZERO EVIDENCE (Jeff's init block, 2026-10-15 21:58:45):
  "=== TRTM b53 init ===" - THE BANNER READS b53, which is what proves the TRTM_BUILD bump landed
  and the right binary is loaded. b53's first build left the tag at "b52" and Jeff's question
  ("What version are we now?") is what surfaced it.
  Cap AUDITED: 2606.38 x 2.00% = 52.1276 -> $52.13. LOG $52.13. EXACT.
  Self-test PASS on schema 5 - D-2 holds, no state file discarded.
  ABSENCE CHECKS on the init: ZERO ERROR, ZERO WARN, no CONFIG-BLOCKED, no "NOT ARMED", no schema
  mismatch, no orphan line. The orphan/boundary pair is correct BY CONSTRUCTION here: exactly one
  of AnnounceDDBoundary / AnnounceOrphanedDDStops can speak per init, and on a FLAT+ARMED init the
  right answer is NEITHER.
  BALANCE MOVED: 2618.94 (10-14) -> 2606.38 (10-15), -$12.56, so the cap TIGHTENED $52.38 -> $52.13.
  Not a defect - the percent limit tracks balance by design - but boundary prices will differ from
  the b52 runs and every b53 audit must use the LIVE figure.
NOTHING OF D17/D18/D19 IS EXERCISED BY THIS INIT. The sequence is FLAT, so the detector never ran.

*** THE TEST CONFIG - DERIVED FROM THE 10-14 LOG, NOT FROM MEMORY. ***
WHY THIS BLOCK EXISTS: I gave Jeff this configuration in chat and NEVER WROTE IT DOWN, so it was
lost at the context compaction and he had to ask for it again. A config that only exists in
conversation is not recorded. Recomputed from logged PRICES, which outrank recollection - and the
recomputation CORRECTED me: I had said InitialTP was 300 and the arithmetic says 600.
  InpInitialTPPts        600    entry 210.018 -> TP 210.618 = 600 pts
  InpAvgTPPts            400    VWAP 209.9120 -> AvgTP 210.312 = 400 pts
  InpRecoveryIntervalPts 150    210.018 -> L2 trigger 209.868 = 150 pts
  InpStopLossPts           0    *** THE WHOLE POINT - this is what exposes E9-R2-C ***
  InpEnableDDClose      true    "Drawdown Auto Close ARMED" present
  InpMaxDDPercent       2.00    "2.00% of balance" in the ARMED line
  InpMaxDDUSD              0    "percent limit only"
  InpEntryLotSize       0.01    L1 opened 0.01
  InpRecoveryMultMode   Incremental, step 0.01    L2 = 0.02 from base 0.01
  InpEnableRecovery     true
  InpEnableBE / InpEnableTrailing   false    ZERO BE/trail lines in 66 log lines (absence check)
  Tier 1 / 2 / 3        false    ZERO "Tier" lines (absence check)
  InpRecoveryTF         *** NOT M1. The 10-14 signal line reads PERIOD_M15 and that is the
                        authority, not the chart period in the log prefix (see line 6746). L2 still
                        arrived in 62 minutes. b53's A-1/A-3 do NOT need a second level, so this can
                        stay as-is; set PERIOD_M1 EXPLICITLY only if the structural-release rows are
                        wanted in one session. The 10-15 chart is H1, so the chart period alone will
                        not do it. ***

*** THE TEST THAT DECIDES b53 (matrix A-1 and A-3): ***
  1. Open L1 via the button.  2. Wait for the boundary SL (~207.x) - one "Exits applied" line.
  3. DRAG THE SL TIGHTER than the boundary.
  EXPECT: "Manual SL <px> ADOPTED - N pts TIGHTER than the drawdown boundary <b>, so it sits INSIDE
  the $52.13 cap (E9-R2-C D17...)".
  *** SILENCE IS THE FAILURE. *** The defect was never a wrong decision, it was NO decision: on
  2026-10-14 the drag produced neither ADOPTED nor REFUSED. Neither line on this drag means b53 did
  not fix it, no matter how the other 22 rows read.
  SECOND DRAG, IF THERE IS PATIENCE: pull the SL LOOSER than the boundary -> expect REFUSED as a cap
  breach. That closes A-2 AND the blocked b52 row C-3 in the same session.

## ============================================================================
## *** b53 VERIFICATION RUN 1, 2026-10-15. E9-R2-C IS FIXED. FIVE ROWS CLOSE. ***
## *** AND IT EXPOSED E9-R1-D6 AS THE REAL DEFECT - PREDICTED AT GATE 1, NOW OBSERVED. ***
## tests/2026.10.15 220429.251.txt, 22 lines. Demo GBPJPY.s, b53, cap $52.13.
## ============================================================================
JEFF'S REPORT: "The Manual SL is being rejected"
*** THE PREMISE AND THE EVIDENCE DIVERGE, AND THE DIFFERENCE IS THE WHOLE FINDING. ***
  The manual SL was NOT rejected. It was ADOPTED - twice - and then OVERWRITTEN by a DIFFERENT
  rule one millisecond later. ABSENCE CHECK: ZERO "REFUSED" lines in all 22 lines.
  22:09:16.761  Manual SL 204.388 ADOPTED - 3344 pts TIGHTER than the drawdown boundary 201.044
  22:10:07.787  Manual SL 208.489 ADOPTED (was 204.388) - tighter
  Calling this a rejection would have sent the fix at the classifier, which is now CORRECT.

ROWS CLOSED, EVERY FIGURE RECOMPUTED:
  A-1 PASS  both drags CLASSIFIED. This is the exact action that produced SILENCE on 10-14.
  A-3 PASS  by absence: neither ADOPTED-nor-REFUSED is gone. The defect signature is absent.
  B-2 PASS  (204.388 - 201.044)/0.001 = 3344.0 pts. LOG 3344. EXACT.
  C-6 PASS  the second edit baselined on the FIRST - "(was 204.388)" - so re-adoption works.
  b52 C-4 PASS (CARRIED, was BLOCKED by E9-R2-C): tighter manual SL adopted.
  TP: 209.262 + 600 pts = 209.862 EXACT. Boundary 201.047 implies travel 8225.0 pts; threshold
  8225.0 x 0.5% = 41.1 pts, LOG 41.1 EXACT. Implied mpp 0.633799.

*** THE DEFECT: E9-R1-D6 OVERWRITES A TIGHTER MANUAL STOP WITH A LOOSER ONE. ***
  22:09:16.762 [WARN] DD boundary 201.044 is LOOSER than the manual SL 204.388 and REPLACES it
               (E9-R1 D6...). Your stop moves AWAY from price.
  THE MONEY, WHICH IS THE ARGUMENT:
    boundary 201.044  = 8218 pts = $52.09 risk
    manual   204.388  = 4874 pts = $30.89 risk
    manual   208.489  =  773 pts = $ 4.90 risk
    cap = $52.13.  *** ALL THREE ARE INSIDE THE CAP. THE MANUAL ONES RISK LESS. ***
  D6 REPLACED A $4.90 RISK WITH A $52.09 RISK TO ENFORCE A $52.13 CAP THAT WAS NEVER THREATENED.
  A LOSS CAP MUST BE A CEILING ON RISK, NOT A FLOOR.

*** THIS WAS PREDICTED AT GATE 1 AND THE RECORD SAYS SO - see STATE.md:4788-4800. ***
  2026-10-05, in my own words before D6 reached code: "if the trader hand-sets a TIGHTER stop
  (say 207.500 when the boundary is 207.193), D6 OVERWRITES IT WITH A LOOSER PRICE. The EA would
  be undoing a deliberate decision to risk LESS, and loosening a stop is the one direction that
  costs money." And: "Jeff can revisit it on evidence rather than discovering it live."
  THIS LOG IS THAT EVIDENCE. The mechanism, the direction and the cost are all as forecast.
  WHY IT TOOK UNTIL b53 TO SURFACE: before b53 the edit never reached the classifier (E9-R2-C), so
  D6's overwrite had nothing to overwrite and left no trace. b53 made the adoption VISIBLE - and
  thereby made it visible that the adoption is COSMETIC.

*** D6 AND D16-C NOW CONTRADICT EACH OTHER. ***
  D16-C (b52): a manual SL may only TIGHTEN inside the cap; looser is REFUSED. D17 (b53) made that
  gate reachable. D6 (b45): the boundary owns the SL unconditionally and loosens whatever it finds.
  So the EA adopts the tighter stop per D16-C and discards it per D6, on the same tick.
  JEFF 2026-10-13, his own words: "Manual wins if its tighter." That IS D16-C. D6 is the one
  remaining place that contradicts it.

RECOMMENDATION (needs its own GATE 1 - D6 is SEALED, and overturning it is a supersession like
  D11 over D3 and D16 over b24): revisit D6 as TIGHTER-OF-THE-TWO, the option recorded as
  "REJECTED (tighter-of-the-two, my recommendation)" at STATE.md:4785.
  TWO THINGS CHANGED SINCE THAT REJECTION, and they answer the reason it was rejected:
   (1) It was rejected because conditional SL ownership is "harder to reason about on a live
       chart". But D16-C ALREADY IMPLEMENTS THAT EXACT COMPARISON and is sealed and working - the
       conditionality is already in the codebase, just not consulted by D6.
   (2) The cap stays ABSOLUTE in the direction that matters: nothing may loosen past the boundary,
       a trader may only tighten inside it. The E9-R1 failure class - a silently disabled or
       widened cap - is untouched.
  NOT DOING IT WITHOUT JEFF'S WORD: b53 is unsealed, and D6 is a locked decision.
STATUS: b53 rows A-1, A-3, B-2, C-6 and carried b52 C-4 CLOSED. D6 finding raised, awaiting Gate 1.

## ============================================================================
## *** LOCKED DECISION E9-R3-D20 (Jeff, 2026-10-15): D6 IS SUPERSEDED. ***
## *** THE DD BOUNDARY AND A MANUAL SL NOW RESOLVE TIGHTER-OF-THE-TWO, ***
## *** AND A STRUCTURAL CHANGE HANDS THE STOP BACK TO THE CAP OUTRIGHT. ***
## ============================================================================
JEFF'S WORDS, VERBATIM: "The user may adjust the SL tigher so I'd go with Tighter-of-the-two.
  But when the structure was changed then the EA should now refer the new SL to the AutoDD Close
  logic and disregard the Manual SL"

WHAT IS SUPERSEDED: E9-R1-D6 (2026-10-05, STATE.md:4778) - "when DDClose is enabled the DD
  boundary OWNS the SL outright and OVERWRITES a manual SL." Chosen then against my
  tighter-of-the-two recommendation. NOW REVERSED ON EVIDENCE, which is exactly the route the
  original ruling specified: "Jeff can revisit it on evidence rather than discovering it live."
THE EVIDENCE: tests/2026.10.15 220429.251.txt. D6 replaced a $4.90 risk with a $52.09 risk under
  a $52.13 cap neither stop threatened. The predicted cost (STATE.md:4789) occurred verbatim.

*** D20 IS TWO HALVES AND THE SECOND HALF IS WHAT MAKES THE FIRST ONE SAFE. ***
 HALF 1 - WHILE THE STRUCTURE HOLDS: tighter-of-the-two. A manual SL INSIDE the boundary is
   HONOURED and the boundary does NOT overwrite it. The cap stays absolute in the only direction
   that can cost money: a manual stop LOOSER than the boundary is still REFUSED (D16-C, sealed
   b52, unchanged). The trader may tighten inside the cap; nothing may loosen past it.
 HALF 2 - ON A STRUCTURAL CHANGE: the manual SL is DISREGARDED and the cap logic owns the stop
   again, re-derived for the new structure.
 *** HALF 2 IS ALREADY BUILT AND NEEDS NO CODE. VERIFIED IN SOURCE, NOT ASSUMED. ***
   That is precisely D16 (b52): ReleaseManualExits sets g_state.manualSL = 0.0, and it is wired to
   ALL FIVE structural chokepoints - level add (:3228), level close (:1152), Tier 3 slice (:1856),
   trail-arm (:1652), death-window restart (:3358). After the release manualSL is 0, so the
   boundary is the sole owner by construction. JEFF'S SECOND SENTENCE DESCRIBES SEALED BEHAVIOUR.
   => D20 IS ONE CHANGE, NOT TWO. Only the Half-1 overwrite site moves.

WHY THE 2026-10-05 REJECTION NO LONGER APPLIES - this is the crux, and it is not a change of mind:
  D6 rejected tighter-of-the-two because "it makes SL ownership conditional and therefore harder
  to reason about on a live chart." TRUE AT THE TIME. But D16-C (b52) ALREADY made manual SL
  ownership conditional on being tighter than the boundary, and that comparison is sealed,
  written and working - the log line Jeff just read is produced by it. The conditionality the
  rejection was avoiding IS ALREADY IN THE CODEBASE. D6 simply does not consult it.
  D6's remaining conflict is therefore NOT with b24 (D16 retired b24's persistence in b52) but
  with D16-C - a NEWER decision of Jeff's. Two of his own rulings pointed opposite ways:
  D6 "the boundary always wins" vs D16-C / "Manual wins if its tighter" (Jeff, 2026-10-13).
  D20 resolves that contradiction in favour of the newer one.

WHAT D20 DOES **NOT** CHANGE - the E9-R1 failure class stays closed:
  - D16-C still REFUSES a manual SL looser than the boundary. The cap cannot be widened by hand.
  - D2 unchanged: InpStopLossPts still CONCEDES to the boundary. D20 is about a HAND-PLACED stop
    only, never the input stop.
  - D5 unchanged: the EA's OWN re-derivation may still loosen the boundary after a profitable tier
    close. That is not a manual edit and does not pass through this gate.
  - D11 unchanged: the boundary PRICE and its formula are untouched. D20 changes which of two
    prices WINS, never how either is computed.
  - D15 unchanged: the deadband still gates the write.
  - The single-writer invariant holds: EnforceExits remains the only TP/SL writer.

THE SITE: EnforceExits, the D6 block that currently ends `sl = ddSL;` unconditionally (~:2145).
  Under D20 that assignment becomes conditional on the boundary being TIGHTER than an OWNED
  manual SL. The existing loud WARN for a loosening overwrite ("Your stop moves AWAY from price")
  becomes unreachable for an owned manual SL - and per the D18 precedent set hours earlier in b53,
  an unreachable branch gets REPLACED by a line stating what is true, not left to rot.
OPEN FOR GATE 2/3: whether Half 1 compares against g_state.manualSL alone, or any stop tighter
  than the boundary regardless of owner. RECOMMENDATION: manualSL ONLY - an unowned tighter stop
  has no classified owner, and honouring it would resurrect the ambiguity D2/D6 removed.
STATUS: Gate 1 LOCKED. Gate 2 (matrix) owed. Target build b54 - NOT b53, which stays as built
  (1d764698e8a8150c / 6074) with its own Gate 4 unfinished.

## *** b53 GATE 4: SIX ROWS CLOSED BY INSPECTION + ABSENCE, 2026-10-15. NO CHART TIME NEEDED. ***
Closed WITHOUT trading, because these are structural claims and a trade cannot make them truer:
  F-1 PASS  TFShort occurrences in the file = 0 (was 1, its own definition). Deleted, zero callers.
  F-2 PASS  the E9 header block is present: "E9-R2-C" appears in lines 1-45. Deferred at b51 and
            b52, shipped at b53.
  D-1 PASS  input count = 62, unchanged. D17/D18/D19 added no dialog field.
  D-2 PASS  TRTM_STATE_SCHEMA = 5, unchanged, and the run-1 self-test read PASS. No state file was
            discarded, so no manual-SL ownership was lost on the upgrade.
  D-3 PASS  exactly ONE PositionModify call site in the whole file. EnforceExits remains the only
            TP/SL writer; D19 removed a READ and added no write. Corroborated in the run-1 log:
            3 "Exits applied" lines, all from that one site.
  D-4 PASS  DDBoundaryPrice body re-scanned at its b53 line numbers (:4327+). The ONLY side effect
            is the AlreadyLogged("ddmpp")-guarded WARN - idempotent by construction. D19's
            consolidation depends on this purity, so it is re-verified per build, never assumed.
ABSENCE CHECKS ON RUN 1 (all zero, which is what makes the above safe to claim):
  "trailing" 0, "TRAIL" 0, "BE TRIGGERED" 0, "stale" 0, "fresh position" 0, "Conflicting" 0.
  So run 1 exercised NEITHER the BE floor NOR the trail ratchet NOR the conflict path - which is
  why C-3 (BE composition) and C-4 (trailingActive suppression) remain OPEN and are NOT claimed.
RUNNING TOTAL: 11 of 23 actionable rows closed (A-1, A-3, B-2, C-6, D-1..D-4, F-1, F-2, + carried
  b52 C-4). OPEN: A-2, A-4, A-5, A-6, B-1, B-3, C-1, C-2, C-3, C-5, D-5, D-6.

## *** b53 RUN 1 CONTINUED 2026-10-15 22:31: A-2 PASSES. THE CAP CANNOT BE WIDENED BY HAND. ***
## tests/2026.10.15 220429.251.txt now 26 lines.
JEFF dragged the SL BELOW the boundary, which is the refusal side.
  22:31:15.805 [WARN] Manual SL 200.379 REFUSED - it is LOOSER than the drawdown boundary 201.040,
                so honouring it would breach the $52.13 cap (E9-R2 D16-C...). Reverting.
*** AUDITED TO THE CENT - THE REFUSAL IS ARITHMETICALLY RIGHT, NOT MERELY POLICY-RIGHT: ***
  loss at 200.379 = (209.262-200.379)/0.001 = 8883 pts x 0.01 lots x $0.633799 = $56.30
  cap $52.13  =>  the refused stop would have BREACHED THE CAP BY $4.17. D16-C earned its keep.
  Threshold recompute: travel (209.262-201.040+0.010)/0.001 = 8232.0 pts; x 0.5% = 41.2 pts.
  LOG 41.2. EXACT.
ROWS CLOSED: A-2 (looser -> REFUSED naming both prices and the cap), B-1 (the money at the
  refused stop recomputed against EffectiveDDCap), C-5 (reverted cleanly - no conflict WARN, no
  partial application), and CARRIED b52 C-3, blocked since 10-14.
RUNNING TOTAL: 15 of 23 actionable rows. OPEN: A-4, A-5, A-6, B-3, C-1, C-2, C-3, D-5, D-6.
*** WHY A-2 MATTERED MOST AND WAS RUN FIRST: once D20 removes D6's blanket overwrite, D16-C is
  THE ONLY THING between a hand edit and a widened cap. Proving it on b53 BEFORE the belt comes
  off is the right order, not a formality. ***

*** NEW EVIDENCE FOR D20, SHARPER THAN RUN 1'S - READ THE SECOND LINE'S PRICE. ***
  22:31:15.805 [WARN] DD boundary 201.040 is LOOSER than the manual SL 208.489 and REPLACES it
  THE PRICE IS 208.489, **NOT** THE REFUSED 200.379. So the actual sequence was:
    (1) the 200.379 edit was REFUSED and reverted                     - correct
    (2) it reverted to the STILL-OWNED manual 208.489                 - correct, and notable:
        ownership SURVIVES a refused edit, which is the right behaviour and was untested
    (3) D6 then overwrote THAT OWNED STOP AGAIN: $4.90 risk -> $52.11 risk
  *** D6 DOES NOT MERELY OVERWRITE A FRESH TIGHTER EDIT - IT RE-OVERWRITES AN ALREADY-OWNED ONE
  ON EVERY SUBSEQUENT PASS. *** A trader's tighter stop is never safe for more than a millisecond
  while the cap is armed. Run 1 showed the overwrite happening once per edit; this shows it is
  PERSISTENT and unrelated to whether an edit just occurred.
  NOT A NEW DEFECT - it is the same D6 ruling, now measured more precisely. It strengthens D20
  without changing its shape: tighter-of-the-two fixes this case by the same one-line change.

## ============================================================================
## *** b53 RUN 1, 22:34-22:35: D6 DESTROYS A BREAK-EVEN STOP. ***
## *** THIS IS WORSE THAN THE MANUAL-SL CASE AND IT WIDENS D20'S SCOPE. ***
## tests/2026.10.15 220429.251.txt, 34 lines. Jeff flipped BE ON via the panel button.
## ============================================================================
  22:34:46.238 [WARN] BE override flipped for this sequence: effective ON
  22:34:46.303 [INFO] Manual SL 208.489 superseded - BE floor owns the stop from here (M6-1)
  22:34:46.311 [INFO] BE TRIGGERED @ 209.477: SL -> 209.292 (avg 209.262 + 30 pts offset)
  22:34:46.311 [WARN] DD boundary 201.040 is LOOSER than the COMPUTED SL 209.292 and REPLACES it

BE ARITHMETIC IS EXACT (so the defect is in the resolution, not the engine):
  trigger 209.262 + 100 pts = 209.362; fired @ 209.477, past it.  CORRECT.
  floor   209.262 +  30 pts = 209.292.  LOG 209.292.  EXACT.

*** THE MONEY, WHICH IS THE WHOLE ARGUMENT: ***
  BE floor 209.292 -> if hit: +$0.19   (+30 pts - A GUARANTEED PROFIT, locked in)
  boundary 201.041 -> if hit: -$52.10  (-8221 pts)
  *** D6 REPLACED A LOCKED-IN +$0.19 PROFIT WITH A -$52.10 LOSS. A $52.29 SWING. ***
  BE's ENTIRE PURPOSE - "this trade can no longer lose" - WAS NULLIFIED ON THE SAME
  MILLISECOND IT WAS ACHIEVED. And it enforces a cap that, with the BE stop in place, WAS NO
  LONGER REACHABLE AT ALL.
  THIS ALSO BREAKS SEALED M6-2 ("the floor never lowers"): D6 lowered it by 8251 points.

*** CONSEQUENCE 1: D20's SCOPE AS LOCKED WAS TOO NARROW. I WROTE IT WRONG. ***
  D20 (locked earlier tonight) is framed as manual-SL-vs-boundary. The log reads "LOOSER than the
  COMPUTED SL" - this is the BE FLOOR, not a manual stop. D6 overwrites EVERY SL owner: manual
  (run 1, 22:09/22:10), computed-with-BE (here), and by the same code path the TRAIL ratchet.
  => D20 MUST BE RESTATED AT GATE 2 AS: the boundary takes the SL only when it is TIGHTER than
     the stop ALREADY IN CHARGE, whoever owns it - manual, BE floor, or trail ratchet.
     NOT a new decision, a correction of my own framing. Jeff's words ("The user may adjust the SL
     tigher so I'd go with Tighter-of-the-two") state a PRINCIPLE about which stop wins; nothing
     in them limits it to manual stops, and the BE case is the same principle with more money on
     it. VERIFIED IN SOURCE: ApplyProtectiveEngines sets the BE floor at :2099 and the D6 block
     overwrites it at :2109 - ten lines later, same pass.
  NOTE D5 STILL STANDS AND IS NOT TOUCHED: the EA's own re-derivation may still LOOSEN the
  boundary after a profitable tier close. That is the boundary moving against ITSELF, not against
  another owner, so it never reaches this comparison.

*** CONSEQUENCE 2: C-3 IS UNPROVABLE AS I SPECIFIED IT. MY TEST INSTRUCTION WAS WRONG. ***
  I told Jeff: "drag the SL below the BE floor, expect REFUSED - at/below BE floor". He dragged to
  199.878 and got the BOUNDARY refusal instead:
  22:35:08.315 [WARN] Manual SL 199.878 REFUSED - LOOSER than the drawdown boundary 201.041
  WHY: the two refusal gates are ORDERED and the boundary one SHADOWS the BE one. VERIFIED in
  source (~:2041): `if(ddRefuse) {} else if(g_state.beApplied && ...)`. ddRefuse is tested FIRST,
  and the BE check is its `else if` - so ANY candidate below the boundary is refused as a cap
  breach and the BE-floor branch NEVER RUNS.
  => TO REACH THE BE BRANCH the candidate must sit BETWEEN the boundary and the BE floor, i.e.
     in (201.041, 209.292) for this sequence - e.g. 205.000. C-3 STAYS OPEN with a corrected
     procedure; it is NOT claimed, and the shadowing is itself worth recording as a finding about
     gate order that no matrix row names.
ROWS: A-2 re-confirmed at a second price (199.878, loss $59.59 vs cap $52.13 - still a breach, so
  still correctly refused). C-3 OPEN. D-5/D-6 untouched. Running total stays 15 of 23.

## *** b53 RUN 1, 22:39: C-3 PASSES ON THE CORRECTED PROCEDURE. 16 of 23. ***
  22:39:31.826 [WARN] Manual SL 205.007 REFUSED - at/below BE floor 209.292 (engines own once
               armed; the floor never lowers - M6-2). Reverting.
THE CORRECTED PROCEDURE WORKED EXACTLY AS DERIVED. My first C-3 instruction ("drag below the BE
  floor") could not reach this branch, because the boundary gate shadows it. The fix was to aim
  the candidate INTO the window (boundary, BE floor) = (201.041, 209.292). Jeff used 205.007.
  VERIFIED: 205.007 > 201.041 so D16-C PASSES it as tighter-than-cap; 205.007 < 209.292 so the BE
  gate REFUSES it. Both gates ran in the right order and the right one spoke.
LABELLING IS CORRECT - the check this row exists for: the message names "BE floor 209.292", the
  FLOOR, not the boundary. No mislabelling.
MONEY: at 205.007 the sequence loses $26.97; at the BE floor it GAINS $0.19. The floor protects
  more, so refusing the looser candidate is right in money as well as in policy.

*** WHAT C-3 DOES **NOT** PROVE, STATED SO IT IS NOT MISREAD LATER: ***
  The candidate was REFUSED BEFORE reaching the adopt branch, so `baseSLisBoundary` WAS NEVER READ
  on this path. C-3 proves the BE REFUSAL works. It does NOT prove b53's D18 BE-clearing line
  (the one that stops D18 calling the floor "the boundary"). THAT needs a manual SL TIGHTER than
  the BE floor - above 209.292 - which would be ADOPTED and would then exercise the clearing.
  => A NEW ROW IS OWED AT b54's GATE 2: "manual SL tighter than the BE floor while the cap is
     armed -> ADOPTED, and the D18 message must name the FLOOR, not the boundary."
  NOT claiming it by equivalence: the two paths differ by exactly the branch under test.
RUNNING TOTAL: 16 of 23. OPEN: A-4, A-5, A-6, B-3, C-1, C-2, D-5, D-6 - all provable by
  inspection or needing an input change, NONE needing more live chart time.

## *** b54 GATE ZERO PASSED 2026-10-16 00:29. D20 COMPILES AND LOADS CLEAN. ***
BUILD: b54, 6f1844f09354cf7e, 6150 lines. Demo GBPJPY.s M1, magic 758860, HEDGING, stops 25 pts.
  Banner reads "=== TRTM b54 init ===" - the tag bump landed and the right binary is loaded. The
  b53 build shipped with the tag still at "b52" until Jeff's question caught it; bumping during
  the build rather than after is now the habit.
  CAP AUDITED: 2608.49 x 2.00% = 52.1698 -> $52.17. LOG $52.17. EXACT.
  BALANCE 2606.38 -> 2608.49 (+$2.11), so the cap moved $52.13 -> $52.17. Consistent with the b53
  test sequence closing at a small profit, but NOT VERIFIED - this log has no close line, and an
  unverified inference is recorded as one.
  Self-test PASS on schema 5. ABSENCE: zero ERROR, zero WARN, no CONFIG-BLOCKED, no NOT ARMED.
ROWS CLOSED BY INSPECTION OF THE SHIPPED FILE (not the candidate):
  D-5 PASS  exactly ONE PositionModify call site. D20 moved an assignment, added no writer.
  D-6 PASS  inputs 62, schema 5 - unchanged. No dialog field, no persisted field.
  A-6 PASS  the loosening WARN is GONE from executable code: `ddloosen` 0 occurrences, and the
            "moves AWAY from price" text appears 0 times once comments are stripped. The single
            remaining occurrence is the comment EXPLAINING the deletion. "The string is in the
            file" and "the code can log it" are different claims and were checked separately.
  TP2 verified in place: SLOwnerName returns trail ratchet / manual / BE floor / computed, in that
            order - the precedence ApplyProtectiveEngines actually uses.
NOTHING OF D20's BEHAVIOUR IS EXERCISED BY A FLAT INIT. The detector and the verdict block both
  need a live sequence. 23 rows remain open; the deciding one is A-1.
*** THE TEST THAT DECIDES b54 - A-1, THE BE CASE, because it is the most expensive thing D6 cost:
  1. Open L1 via the button.  2. Wait for the boundary SL (one "Exits applied").
  3. Flip BE ON via the panel.  4. Wait for "BE TRIGGERED".
  EXPECT INSTEAD OF THE OVERWRITE:
    "BE floor SL <px> is TIGHTER than the drawdown boundary <b> - KEPT (E9-R3 D20: the cap is a
     CEILING on risk, not a floor). At this stop the sequence takes +0.xx USD against the $52.17
     cap, so the cap is UNREACHABLE rather than under-enforced."
  AND THE PROOF IS THE NEXT LINE: "Exits applied" must carry the BE FLOOR, not the boundary.
  The KEPT line alone only proves the EA said the right thing; the applied price proves it DID the
  right thing. On b53 the announcement and the action disagreed - that was the whole defect.

## ============================================================================
## *** b54 RUN 1, 2026-10-16. A-1 PASSES - D20 WORKS. AND I INTRODUCED A FLOOD. ***
## tests/2026.10.16 133605.756..txt, 21 lines. Demo GBPJPY.s, cap $52.17.
## ============================================================================
JEFF'S REPORT: "it seems like the log is flooding again". *** HE IS RIGHT, AND IT IS MY DEFECT,
INTRODUCED IN b54. *** But the same run also PROVES D20, so both findings are recorded.

*** A-1 PASS - THE ROW THAT DECIDES b54, AND THE MOST EXPENSIVE THING D6 WAS COSTING. ***
  14:18:57.510  BE TRIGGERED @ 210.065: SL -> 209.994 (avg 209.964 + 30 pts offset)
  14:18:57.510  BE floor SL 209.994 is TIGHTER than the drawdown boundary 201.736 - KEPT (D20...)
  14:18:57.744  Exits applied to ticket 927070161: TP 210.564 SL 209.994
  *** THE THIRD LINE IS THE PROOF, NOT THE SECOND. *** 209.994 is the BE FLOOR. On b53 that same
  line carried the BOUNDARY (201.xxx) and the +$0.19 profit was destroyed. The announcement and
  the action now AGREE - on b53 they disagreed, and that disagreement WAS the defect.
  AUDITED: floor 209.964 + 30 pts = 209.994 EXACT. P/L 30 pts x 0.01 x 0.6338 = +$0.19, LOG +0.19.
  ROWS CLOSED: A-1 (BE floor kept), C-2 (money at a kept BE floor is a PROFIT, sign checked),
  D-2 (M6-2 restored - the floor no longer lowers), and D-5/D-6 already closed at Gate Zero.

*** E9-R3-A: THE KEPT LINE FLOODS. MY OWN DEFECT, SAME ROOT CAUSE AS R2-A, ONE LAYER UP. ***
  EIGHT identical KEPT lines between 14:18 and 14:49. THE CAUSE IS MY DEDUPE KEY:
      AlreadyLogged("ddkeep:" + DoubleToString(sl) + ":" + DoubleToString(ddSL))
  `sl` is CONSTANT at 209.994 (the BE floor). `ddSL` is THE BOUNDARY, which DRIFTS with
  SYMBOL_TRADE_TICK_VALUE - observed 201.734 .. 201.741, a 7-point range across 31 minutes.
  *** I PUT THE DRIFTING VALUE IN THE DEDUPE KEY, so every re-derive mints a FRESH key and
  AlreadyLogged can never suppress anything. ***
  THIS IS R2-A's ROOT CAUSE REINTRODUCED IN THE LOGGING LAYER. D15 suppresses the WRITES on
  exactly this drift; I then keyed a log line on the same unstable number. The mechanism I
  documented at length in b52 is the one I walked into in b54.
  EVERY OTHER dd* KEY IN THE FILE GETS THIS RIGHT, which is what makes it my slip and not a
  design question: ddhold keys on heldSL (the STABLE held stop), ddorphan on lastSL, ddtighten on
  ddSL - and ddtighten is CORRECT to use ddSL, because in that branch the boundary is the value
  being WRITTEN, so a new boundary genuinely is a new event worth one line.
  SEVERITY, STATED HONESTLY: 8 log lines in 31 minutes, versus b51's 1123 PositionModify calls on
  one ticket. THE D15 DEADBAND IS WORKING - there is exactly ONE "Exits applied" line in the whole
  run. Nothing is written to the broker repeatedly. This is LOG NOISE, not a trading defect, and
  it must not be described as if it were R2-A's equal.
  THE FIX (b55): key on the STABLE value only - "ddkeep:" + sl - matching the ddhold precedent.
  The KEPT condition is "the stop in charge is tighter than the boundary"; that condition is
  identified by WHICH STOP IS HELD, not by where the drifting boundary happens to sit. A genuine
  change of owner or of held price yields a new key and one new line, which is correct.
  MATRIX: a new row is owed at b55 Gate 2 - "the KEPT line is logged ONCE per held stop, not once
  per boundary re-derive; the dedupe key must contain NO value that drifts with tick value."
ALSO IN THIS RUN: beOverride=T restored across the restart (the panel flip persisted), and the
  boundary re-derived at init to 201.737. Reconcile and E-5-class behaviour unaffected by D20.
STATUS: b54 rows A-1, C-2, D-2, D-5, D-6 CLOSED. E9-R3-A raised, queued for b55.

## *** b55 BUILT 2026-10-16: E9-R3-A FIXED. 26f7e00b285c94de / 6179 lines. GATE ZERO PENDING. ***
ONE EXPRESSION CHANGED (plus the tag). Code diff is exactly two lines:
  WAS:  AlreadyLogged("ddkeep:" + DoubleToString(sl) + ":" + DoubleToString(ddSL))
  NOW:  AlreadyLogged("ddkeep:" + SLOwnerName() + ":" + DoubleToString(sl))
*** WHY THE OWNER IS IN THE KEY - this is the part I nearly got wrong twice. ***
  My first instinct was "key on sl alone", matching ddhold. Checking it first showed that is
  INSUFFICIENT: an owner handover at an UNCHANGED PRICE is reachable, because the trail ratchet
  floor is ProtectiveSL(brokerSL, lastAppliedSL) and can therefore arm sitting EXACTLY ON the BE
  floor. Keying on price alone would swallow that line - and "which engine owns the stop" is
  precisely what b54's own SLOwnerName was added to make auditable. So the key is owner + price.
  NEITHER COMPONENT CAN DRIFT, BY CONSTRUCTION:
    SLOwnerName() reads FLAGS (trailingActive / manualSL > 0 / beApplied) - never a price.
    sl is the held stop - it changes only when an engine deliberately moves it.
    ddSL IS NO LONGER IN THE KEY, so no tick-value input remains anywhere in it.
VERIFIED BY REPLAYING THE ACTUAL b54 DATA, not by argument: the eight observed boundary values
  201.734..201.741 with the BE floor constant at 209.994 now produce ONE distinct key,
  "ddkeep:BE floor:209.994". *** EIGHT LINES COLLAPSE TO ONE. *** And
  "ddkeep:trail ratchet:209.994" is distinct from it, so the handover case still logs once.
BUILD HYGIENE: wall PASS. CR == LF == 6179, file ends '---+', non-ASCII 0, tag "b55" (bumped
  during the build, not after - the b53 lesson). Inputs 62, schema 5. One PositionModify site.
WHAT b55 IS NOT: it does NOT touch D20's decision, the deadband, D16-C, M6-2 or any money path.
  It changes WHICH STRING is handed to AlreadyLogged. b54's A-1/C-2/D-2 passes stand unaffected -
  the behaviour they proved is untouched, only the log volume changes.
NEXT: Jeff compiles b55 (26f7e00b285c94de / 6179). Then b54's remaining Gate 4 rows carry forward
  to b55's verification: A-2, A-3, A-5, A-7, B-1..B-5, C-1, C-3, C-4, D-1, D-3, D-4, D-7, and the
  new E9-R3-A row (the KEPT line logs ONCE per held stop, not once per re-derive).

## *** b55 GATE ZERO PASSED 2026-10-16 16:05. 26f7e00b285c94de / 6179 lines. ***
Demo GBPJPY.s M1, magic 758860, HEDGING, stops 25 pts. Banner reads "=== TRTM b55 init ===".
  CAP AUDITED: 2611.21 x 2.00% = 52.2242 -> $52.22. LOG $52.22. EXACT.
  Self-test PASS on schema 5. Shipped-file invariants: tag b55, inputs 62, schema 5, and the key
  is confirmed in source as AlreadyLogged("ddkeep:" + SLOwnerName() + ...) - the drifting ddSL is
  gone from it.
  ABSENCE: zero ERROR, zero WARN, no "undeclared", no NOT ARMED, no schema mismatch, no orphan.

*** WHAT THIS GATE ZERO DOES **NOT** PROVE - stated plainly so the record cannot be misread. ***
  "Reconcile complete: FLAT" - the b54 position closed before this attach. With no live sequence
  there is no held stop, no boundary, and therefore NO KEPT LINE AT ALL ("ddkeep" and "KEPT" both
  0 occurrences in the log). Gate Zero proves b55 COMPILES AND LOADS. It does NOT prove the dedupe
  works. The fix is verified by the ABSENCE of repeats over time, and an absence cannot be
  demonstrated by a log that had no opportunity to produce the line even once.
  => E9-R3-A STAYS OPEN. It closes on a run where a tighter stop is HELD while the boundary
     drifts, and exactly ONE KEPT line appears across the whole window.

NEXT RUN, AND IT IS THE SAME SHAPE AS b54's A-1:
  1. Open L1.  2. Wait for the boundary SL.  3. Flip BE ON.  4. Wait for BE TRIGGERED.
  5. *** THEN LEAVE IT ALONE FOR 30+ MINUTES. *** The b54 flood took 31 minutes to produce 8
     lines, so the window has to be at least that long for the absence to mean anything.
  EXPECT: ONE "BE floor SL ... KEPT" line, then SILENCE while the boundary drifts underneath.
  FAIL SIGNATURE: a SECOND KEPT line with the same owner and the same held price. A second line
  after the OWNER or the HELD PRICE changed is CORRECT and not a failure - that distinction is the
  whole reason SLOwnerName is in the key.
CARRIED FORWARD to b55's Gate 4, still open from b54: A-2, A-3, A-5, A-7, B-1..B-5, C-1, C-3, C-4,
  D-1, D-3, D-4, D-7, plus E-1 (manual SL tighter than the BE floor -> ADOPTED, message must name
  the FLOOR) which b53's C-3 could not reach.

## ============================================================================
## *** E9-R3-B RAISED 2026-10-16 (Jeff, dashboard screenshot + b55 run 1). ***
## *** THE PROJECTION PRICES THE BOUNDARY, NOT THE STOP ACTUALLY HELD. ***
## tests/2026.10.16 160519.369.txt, 18 lines. Queued for b56.
## ============================================================================
JEFF'S REPORT: "When SL was moved to the positive side as you can see in the dashboard its not
reflecting the correct dollar value at SL". CONFIRMED, and it is in TWO places, not one.

*** THE DASHBOARD CONTRADICTS ITSELF ON ITS OWN FACE: ***
  SL row       210.479        BE: SET @ 210.479        Avg entry 210.449
  Proj at SL   -52.16
  210.479 is +30 pts from entry - ON THE PROFIT SIDE. The true figure is
  30 pts x 0.01 lots x $0.6338 = +$0.19. THE PANEL SHOWS A $52 LOSS AT A STOP THAT IS IN PROFIT.
WHERE -52.16 COMES FROM, recomputed: the DD Cap SL row reads 202.206, and the loss AT THE BOUNDARY
  is (202.206-210.449)/0.001 x 0.01 x 0.6338 = -$52.2. *** THE PROJECTION IS PRICED ON THE
  BOUNDARY, WHICH IS NOT THE STOP THE BROKER HOLDS. ***

ROOT CAUSE - b48/D9 WAS CORRECT WHEN WRITTEN AND D20 MADE ITS COMMENT FALSE:
  src/TRTM.mq5:5129  `sl = ddDisp;   // display what the broker actually holds (D2/D6)`
  Under D6 that comment was TRUE: the boundary ALWAYS won, so it always WAS the held stop. b54's
  D20 changed that - the boundary now wins ONLY when it is TIGHTER - but this line still
  overwrites sl UNCONDITIONALLY. The code did not change; the SENTENCE IT RELIED ON DID.
  *** SECOND SITE, SAME DEFECT: LogStructure at :2750 does the identical unconditional overwrite,
  and the LOG PROVES IT IS LIVE: "Structure: 1 level(s), 0.01 lots | projected at TP +3.80 | at SL
  -52.16" - the same wrong figure on the ENGINE side. b48/D9 created the display twin and the
  engine twin together; D20 broke BOTH, so a fix that only touches the panel is half a fix. ***

SEVERITY: DISPLAY/REPORTING ONLY. Nothing in the money path reads these values - EnforceExits
  computes its own sl and is correct (the Exits applied line carries 210.479, the real floor).
  But the direction of the error is the WRONG one and that is why it matters: b48/D9 exists
  because "UNDERSTATING THE LOSS AT THE STOP IS THE WRONG DIRECTION TO ERR" - this OVERSTATES a
  loss that cannot happen, which could push a trader into closing a protected winner by hand.
THE FIX SHAPE (b56, needs Gate 1 only to confirm the rule): the projection must price THE STOP
  THAT WILL ACTUALLY BE WRITTEN - i.e. apply the SAME tighter-of-the-two test D20 uses, not an
  unconditional boundary substitution. Both sites, one rule. A b56 matrix row is owed:
  "Proj at SL prices the stop the enforce pass would write, under every owner (manual, BE floor,
  trail ratchet, boundary) - verified by recomputing the money at the price the log applies."

## *** b55 RUN 1 ALSO RE-CONFIRMS A-1, AND E9-R3-A IS **NOT** CLAIMED. ***
  16:55:38.486  BE TRIGGERED @ 210.550: SL -> 210.479 (avg 210.449 + 30 pts)   EXACT
  16:55:38.486  BE floor SL 210.479 is TIGHTER than the boundary 202.204 - KEPT ... +0.19 USD
  16:55:38.719  Exits applied to ticket 927512736: TP 211.049 SL 210.479
  A-1 RE-CONFIRMED on b55: the applied SL is the BE FLOOR, and the +0.19 figure recomputes exact.
  D20 survives the b55 edit untouched, which is what a logging-only change had to prove.
*** E9-R3-A STAYS OPEN. *** "KEPT" appears exactly ONCE - but the log ENDS 0.233 seconds after
  that line (16:55:38.486 -> 16:55:38.719). THE ABSENCE WINDOW IS EFFECTIVELY ZERO. b54's flood
  needed 31 minutes to produce its 8 lines, so one line in a quarter of a second proves nothing
  about dedupe. Claiming it here would be exactly the false pass D-2/D-3 gave on gold.
  IT CLOSES ON: the same sequence left running 30+ minutes past BE with still ONE KEPT line.

## *** b56 GATE 1 DRAFT - E9-R3-B. THE SURVEY FOUND MORE THAN JEFF'S SYMPTOM. ***
SURVEYED EVERY SITE THAT SUBSTITUTES `sl` BEFORE A PROJECTION (grep, whole file):
  :2129  EnforceExits   - manual SL substitution, then ApplyProtectiveEngines, then the D20 gate
  :2739  LogStructure   - manual SL substitution
  :2752  LogStructure   - UNCONDITIONAL boundary overwrite   <-- DEFECT
  :5096  PanelRefresh   - manual SL substitution
  :5108  PanelRefresh   - trailing: live broker SL
  :5129  PanelRefresh   - UNCONDITIONAL boundary overwrite   <-- DEFECT (Jeff's screenshot)
*** THREE COPIES OF ONE LADDER AND ONLY THE ENGINE'S IS RIGHT. *** That is the real finding:
  E9-R3-B is not one stale line, it is a DUPLICATED DERIVATION that D20 desynchronised.

*** AND THE SURVEY FOUND A SECOND, OLDER DEFECT NEITHER OF US WAS LOOKING FOR: ***
  THE PANEL LADDER NEVER APPLIES THE BE FLOOR AT ALL. It handles manual (:5096), trailing
  (:5108) and the boundary (:5129) - but the BE floor is merged inside ApplyProtectiveEngines,
  which the DISPLAY path does not call and does not replicate. So on a BE-only sequence with the
  cap OFF, "Proj at SL" would price the raw anchor stop and MISS the floor entirely.
  THIS PREDATES D20 AND PREDATES b48/D9. It was invisible because the unconditional boundary
  overwrite at :5129 happened to mask it whenever the cap was armed - the wrong value hid an
  older wrong value. NOT VERIFIED LIVE YET: it needs BE armed with InpEnableDDClose = false.
  Recorded as a PREDICTION from code reading, to be confirmed or refuted before b56 claims it.

THE RULE THE FIX MUST IMPLEMENT (one sentence, three sites):
  *** A PROJECTION MUST PRICE THE STOP THE ENFORCE PASS WOULD ACTUALLY WRITE. ***
  Not "the boundary", not "the manual value" - the OUTCOME of the same ladder EnforceExits runs.
OPTION A (recommended): extract the ladder into ONE pure helper - ProjectedStopPrice() - that
  mirrors EnforceExits' sequence exactly (manual -> BE/trail merge -> D20 tighter-of-two) and
  have all THREE callers consume it. Kills the duplication that caused this, and the b45/B-3
  precedent is explicit about why: "a second, drifting copy of this maths" was named the biggest
  build risk in R1, and NextLadderPrice was extracted for exactly that reason.
OPTION B (minimal): apply the D20 tighter-of-two test at :2752 and :5129 only. Fixes Jeff's
  symptom, leaves the missing BE floor and the duplication in place. REJECTED unless Jeff wants
  the smaller diff - it repairs the instance and preserves the cause.
OPEN FOR JEFF AT GATE 1: Option A or Option B. My recommendation is A, with the BE-floor gap
  confirmed live first so b56 fixes a proven defect rather than a predicted one.

## *** E9-R3-A PASSES 2026-10-16. THE DEDUPE FIX IS PROVEN BY ABSENCE. ***
## tests/2026.10.16 160519.369.txt, still 18 lines after >1 hour. Jeff: "after morethan an hour past."
THE EVIDENCE IS THAT NOTHING WAS ADDED:
  16:55:38.486  BE floor SL 210.479 ... KEPT      <- ONE line
  16:55:38.719  Exits applied ... SL 210.479      <- last entry in the file
  >60 MINUTES LATER: the file is UNCHANGED at 18 lines. "KEPT" count = 1.

*** WHY THIS ABSENCE IS CONCLUSIVE AND NOT JUST A QUIET HOUR - the controlled comparison: ***
  b54, SAME instrument, SAME config, SAME BE-floor-held-over-drifting-boundary condition:
      8 KEPT lines in 31 minutes, boundary wandering 201.734 .. 201.741.
  b55, same condition, >60 minutes: ONE line.
  THE BOUNDARY CANNOT HAVE STOOD STILL FOR AN HOUR. Tick-value drift on a cross-quoted pair is
  continuous and MEASURED on this very account (R2-A: 0.036% moved it a full point). So the
  re-derives DID happen and the log line was SUPPRESSED - which is precisely the dedupe working.
  b54 is the control: it proves this exact condition PRODUCES lines when the key carries a
  drifting value. Without that control an empty hour would prove nothing; with it, it proves the
  fix. THIS IS WHY THE DEFECT HAD TO BE OBSERVED BEFORE IT COULD BE CLOSED.
SILENCE IS THE DESIGNED STEADY STATE, confirmed by tracing every per-tick path for this exact
  state (1 level, beApplied, cap armed): liveness silent unless a ticket vanishes; the watcher
  silent by design (R-4); EnforceExits idempotent so no write and no log; ddhold keyed on the
  stable heldSL; ddkeep now keyed on owner+held price; recovery silent until an M15 bar closes
  past 210.299. Nothing in that list SHOULD speak - and under b54 one of them did.
ROWS CLOSED: *** E9-R3-A *** (the KEPT line logs ONCE per held stop, not once per re-derive).
  A-1 already re-confirmed on this same run (applied SL = BE floor 210.479, +$0.19 exact).
STILL OPEN AND UNCHANGED: E9-R3-B (the projection prices the boundary, not the held stop - Jeff's
  dashboard screenshot, two sites) and the predicted BE-floor gap in the panel ladder. b56 owns
  both. Carried b54 rows also remain: A-2, A-3, A-5, A-7, B-1..B-5, C-1, C-3, C-4, D-1, D-3,
  D-4, D-7, E-1.
NOTE FOR THE RECORD: the sequence is STILL LIVE at the BE floor (+$0.19 protected) with TP 211.049
  and L2's trigger at 210.299. Whatever it does next is free evidence - a BE-floor fill would be
  the first time a D20-KEPT stop actually executes, and B-2 (level close -> release) is still open.

## *** b56 BUILT 2026-10-16: E9-R3-B FIXED. b098d631618e5e28 / 6251 lines. GATE ZERO PENDING. ***
Was 26f7e00b285c94de / 6179. +72 lines. Hygiene wall PASS. Gate 1 Option A, Gate 2 sealed (18 rows).
TP1 (:2772) ProjectedStopPrice() - ONE pure derivation, placed above LogStructure.
TP2 (:2846) LogStructure: manual-SL substitution + boundary block -> one call.
TP3 (:5202) PanelRefresh: manual-SL + trailing live-SL scan + boundary block -> one call.
  `tp = 0.0` KEPT inside the trailing branch - that is the TP side, untouched (C-3).

*** TWO VERIFICATION CHECKS CAME BACK NON-ZERO AND BOTH WERE MY OWN GREP'S FAULT. ***
  A-6 purity scan hit 1: the match was `g_state.direction == 0` - a COMPARISON, caught because
    `=` occurs inside `==`. Re-run excluding `==`: ZERO global assignments, ZERO Log, ZERO
    StateSave in executable lines. *** THE HELPER IS PURE. ***
  B-3 ladder scan hit 1: the match was line 2741, INSIDE MY OWN COMMENT quoting the old
    defective line `sl = ddDisp; // display what the broker actually holds`. Re-run with comments
    stripped: ZERO. *** ONE DERIVATION REMAINS. ***
  RECORDED BECAUSE THE DISTINCTION IS THE POINT: "the pattern appears in the file" and "the code
  does the thing" are different claims. The same distinction cleared the A-6 false alarm in b54
  ("moves AWAY from price" surviving only in a comment). A check that cannot tell those apart is
  not a check.
VERIFIED: 2 call sites, helper at :2772 above both callers (:2846, :5202), inputs 62, schema 5,
  ONE PositionModify site, CR == LF == 6251, ends '---+', non-ASCII 0, tag "b56" (bumped during
  the build).
THE DESIGN CONSTRAINT, re-stated because it is the whole build: the helper MUST NOT call
  ApplyProtectiveEngines - that function arms BE, arms trailing, zeroes manualSL, calls StateSave
  twice and logs both transitions, and PanelRefresh runs it every 500ms. The helper REPLICATES
  the merge and SKIPS every transition. Cost: it can drift from the engine. Matrix B-2 is the
  row that catches drift - the projection must equal the SL actually applied.
NEXT: Jeff compiles b56 (b098d631618e5e28 / 6251). *** HIS POSITION IS STILL OPEN AT THE BE FLOOR,
  WHICH IS THE EXACT STATE THAT SHOWS THE FIX: *** on re-attach the panel must read
  "Proj at SL +0.19" where b55 read -52.16, and the Structure log line must agree (B-1), and both
  must match the SL in the next "Exits applied" (B-2). A-4 (the BE-floor gap) still needs its own
  run with InpEnableDDClose = false.

## ============================================================================
## *** b56 GATE ZERO PASSED 2026-10-16 21:38. AND IT PROVED THE FIX IN ONE LINE. ***
## tests/2026.10.16 160519.369.txt, now 32 lines. b098d631618e5e28 / 6251.
## ============================================================================
*** THE WHOLE DEFECT AND ITS FIX, IN TWO LINES OF THE SAME FILE: ***
  b55 16:09:19  Structure: 1 level(s), 0.01 lots | projected at TP +3.80 | at SL -52.16
  b56 21:38:00  Structure: 1 level(s), 0.01 lots | projected at TP +3.80 | at SL +0.19
  SAME SEQUENCE. SAME TICKET. SAME STOP ON THE BROKER. Only the derivation changed.
AUDITED: floor 210.479 - entry 210.449 = +30 pts; 30 x 0.01 x $0.6338 = +0.1901 -> +0.19.
  LOG +0.19. EXACT. The wrong answer is GONE: the loss at the boundary 202.208 would be
  -$52.23, and that figure appears NOWHERE in the b56 init. THE SIGN FLIPPED FROM LOSS TO
  PROFIT, which was the entire complaint.
ROWS CLOSED: A-1 (BE floor priced), C-1 (sign correct - a stop in profit projects POSITIVE),
  B-1 partially (the ENGINE side agrees; the panel screenshot is still owed), D-5/D-6 by the
  clean init, and the b56 Gate Zero itself.

*** A-4 IS PROVEN BY THIS RUN - BETTER THAN I EXPECTED, AND THE REASONING MATTERS. ***
  At Gate 2 I recorded the BE-floor gap as "inspection-proven, not log-proven", and said A-4
  needed a separate run with InpEnableDDClose = FALSE because the armed boundary MASKS it.
  *** THAT WAS TRUE FOR DETECTING THE GAP. IT IS NOT TRUE FOR PROVING THE FIX. ***
  The projection printed +0.19, which is the price of the BE FLOOR. The OLD ladder could not
  produce that number by any route: BEStopPrice appeared ZERO times in it, so even with the
  boundary comparison corrected, the old code had NO PATH to 210.479. The only way +0.19
  reaches that line is the new `if(g_state.beApplied) sl = ProtectiveSL(sl, BEStopPrice(), dir)`.
  => A-4 CLOSES HERE. The cap-OFF run is no longer owed. Recorded because the earlier
  "it cannot be separated" note is now superseded and a later reader must not re-run it.
ABSENCE on the b56 init: ZERO ERROR, ZERO WARN, no "-52" anywhere, no NOT ARMED, no schema
  mismatch. Cap 2611.21 x 2.00% = $52.22 EXACT. Self-test PASS on schema 5.
RECONCILE CARRIED THE STATE CORRECTLY ACROSS THE RESTART: "beOverride=T beApplied=T" - so the
  BE floor survived, which is WHY the projection had a floor to price. E-5-class behaviour
  intact under b56.
TWO KEPT LINES IN THE FILE AND THAT IS CORRECT, not a dedupe regression: one per EA INSTANCE
  (b55's at 16:55, b56's at 21:38). AlreadyLogged is a runtime registry that resets on init, so
  one line per attach is the designed behaviour. E9-R3-A's proof was ONE line within a single
  instance over an hour, and that still stands.
STILL OPEN: B-1's panel half (the screenshot showing "Proj at TP / SL  +3.80 / +0.19"), B-2
  (projection equals the next "Exits applied" SL), B-3, C-2, C-3, A-2/A-3/A-5/A-6/A-7, D-1..D-4.
  Most are inspection; B-1/B-2 need one dashboard look while this sequence is still live.

## *** b56 B-1 PASSES ON JEFF'S SCREENSHOT 2026-10-16. THE DASHBOARD DEFECT IS CLOSED. ***
THE SAME PANEL THAT RAISED E9-R3-B NOW READS CORRECTLY:
    SL                210.479          Proj at TP / SL   +3.80 / +0.19
  The frame that raised the defect read "SL 210.479" beside "Proj at SL -52.16".
*** B-1 PASS - AND IT IS THE ROW THAT DECIDED THE BUILD. ***
  panel  "Proj at TP / SL  +3.80 / +0.19"
  engine "Structure ... projected at TP +3.80 | at SL +0.19"   (21:38 init, same state)
  IDENTICAL FIGURES FROM TWO INDEPENDENTLY-CALLED SITES. Before b56 they also agreed - but
  only by ACCIDENT, both wrong in the same direction because both ran their own copy of the
  same broken ladder. Now they agree because there is ONE derivation. Agreement alone was
  never the proof; agreement WITH THE RIGHT ANSWER is.
EVERY FIGURE ON THE FRAME RECONCILES:
  C-3 PASS  TP side untouched: (211.049-210.449)/0.001 = 600 pts x 0.01 x $0.6338 = +3.80. EXACT.
  C-1 PASS  sign: SL 210.479 sits ABOVE entry 210.449, so the stop is IN PROFIT and the figure
            is POSITIVE. The whole defect was a -$52 printed at a stop worth +$0.19.
  SL row 210.479 agrees with "BE: SET @ 210.479*" - the row and the engine name the same stop.
  Floating PnL +2.13 at ask ~210.786 recomputes to +2.14 (~1c, live-tick spread). Consistent.
*** THE DD CAP SL ROW AND THE PROJ ROW NOW DISAGREE, AND THAT IS EXACTLY THE FIX. ***
  "DD Cap SL 202.211 ($52.22, 1 lvl)" still shows WHERE THE CAP WOULD BITE - that row is
  correct and unchanged, it is the cap's own statement. "Proj at SL +0.19" shows WHAT THE STOP
  ACTUALLY IN CHARGE IS WORTH. Before b56 the projection BORROWED the cap row's price, which is
  why one frame carried two numbers that could not both be true. Two rows, two questions, two
  answers - and they are allowed to differ.
ROWS CLOSED THIS SESSION: A-1, A-4, B-1, C-1, C-3, D-5, D-6 + Gate Zero.
STILL OPEN: B-2 (the projection must equal the SL in the next "Exits applied" - needs a write,
  and the deadband is correctly suppressing writes while nothing changes), B-3, A-2, A-3, A-5,
  A-6, A-7, C-2, D-1..D-4. All but B-2 are inspection rows needing no chart time.

## ============================================================================
## *** b56 GATE 4 COMPLETE 2026-10-16. THE SEQUENCE EXITED ON THE TRAIL RATCHET. ***
## tests/2026.10.16 160519.369.txt, 47 lines. Closed +$1.79 on a ratchet stop.
## ============================================================================
JEFF ARMED TRAILING DELIBERATELY TO END THE TEST, having been told the trade-off first:
  a +$3.80 capped target swapped for an uncapped trail. It cost $2.01 against the TP and
  gained $1.60 against the BE floor. HIS CALL, MADE WITH THE ARITHMETIC IN HAND.

*** A-5 PASS - THE TRAIL RATCHET PRICED BY ProjectedStopPrice, FIVE TIMES. ***
  21:45:40  TRAILING ACTIVATED @ 210.784 -> candidate 210.784 - 100 pts = 210.684. EXACT.
  Every ratchet step recomputed against entry 210.449:
    210.684  +235 pts -> +1.49      210.696  +247 pts -> +1.56
    210.709  +260 pts -> +1.65      210.721  +272 pts -> +1.72
    210.732  +283 pts -> +1.79
  ALL FIVE MATCH THE LOG. The helper's trailing branch (read the LIVE broker stop, return
  early) produced the right figure at every step - and the stop only ever ADVANCED.

*** ONE ROW FLAGGED MISMATCH AND IT WAS MY ARITHMETIC, NOT THE EA'S. ***
  210.696 computed +1.5655 against the logged +1.56 using mpp 0.6338 - a ROUNDED figure I had
  carried from earlier audits. Solving mpp back out of the other FOUR rows gives a consistent
  band [0.632692, 0.634191]; its midpoint 0.633442 yields +1.5646 -> +1.56, matching.
  *** THE EA IS SELF-CONSISTENT ACROSS ALL FIVE ROWS; MY INPUT WAS THE IMPRECISE ONE. ***
  Recorded because "a mismatch is a finding, never noise" cuts both ways - the finding here is
  that a rounded constant carried between audits will eventually produce a false alarm.

*** B-2 PASS - THE ROW THAT TIES THE PROJECTION TO REALITY. ***
  Five times, the KEPT line named a price and the NEXT "Exits applied" carried THAT SAME price:
    210.684 -> 210.684    210.696 -> 210.696    210.709 -> 210.709
    210.721 -> 210.721    210.732 -> 210.732
  THE PROJECTION EQUALS THE SL ACTUALLY WRITTEN. That is what makes b56's replication safe:
  the helper and the engine ladder agreed on every one of five independent writes.

THE CLOSE: 21:59:25 "Liveness: L1 ticket 927512736 SL hit @ 210.732" - EXACTLY the last stop
  written, and the first time a D20-KEPT stop has actually EXECUTED.
  P/L AUDITED: (210.732 - 210.449)/0.001 = +283 pts x 0.01 lots x ~$0.6334 = +$1.79.
  "Sequence fully closed - back to FLAT, overrides reset to input defaults, flat marker saved."
ALSO OBSERVED: 21:52:11 "Trailing toggle-off REFUSED: trailing already active, TP removed" -
  the sealed Stage 6 lock behaving exactly as I warned Jeff it would before he armed it.
ROWS CLOSED: A-5, B-2, C-2 (multi-step arithmetic), plus the earlier A-1, A-4, B-1, C-1, C-3,
  D-5, D-6. *** b56's Gate 4 is COMPLETE on live evidence except the pure-inspection rows
  (A-2, A-3, A-6, A-7, B-3, D-1..D-4), which need no chart time. ***
NOTE FOR THE NEXT SESSION: the sequence is FLAT. E9-R3-B is fixed and proven on both the
  engine line and the dashboard. b56 is ready to seal once the inspection rows are swept.

## *** b56 INSPECTION SWEEP 2026-10-16: THE REMAINING 8 ROWS CLOSE. GATE 4 COMPLETE. ***
  A-2 PASS  boundary-tighter branch present and reachable: `if(b > 0.0)` then the
            tighter-of-two test, with the `sl <= 0.0` arm preserving b48/D9's original fix
            for Jeff's standing config (InpStopLossPts = 0, no manual, no BE).
  A-3 PASS  `if(g_state.manualSL > 0.0) sl = g_state.manualSL;` is the FIRST substitution in
            the helper, matching b24's order in the engine.
  A-6 PASS  PURE. Executable lines scanned for global assignment, Log and StateSave: ZERO of
            each. Safe at the 500ms panel refresh and safe to call twice per pass.
  A-7 PASS  EnforceExits (body :2123-:2563) contains ZERO executable calls to
            ProjectedStopPrice and still calls ApplyProtectiveEngines exactly once. The engine
            keeps its own MUTATING ladder; the helper only REPORTS. Scope held.
  B-3 PASS  ONE derivation: 1 helper definition, 2 call sites (:2846 LogStructure, :5202
            PanelRefresh), and ZERO leftover boundary ladders once comments are stripped.
  D-1 PASS  money path untouched - D20's ddkeep, D15's ddhold, D16-C's looser-refusal, M6-2's
            BE-floor refusal and D-9's spent-cap close are all still present and keyed.
  D-2 PASS  exactly ONE PositionModify site. The helper writes nothing.
  D-3 PASS  inputs 62, schema 5. No dialog field, no persisted field.

*** A METHOD NOTE, BECAUSE THE SWEEP ITSELF ALMOST PRODUCED A FALSE FAILURE. ***
  My first A-7 check reported FOUR calls to ProjectedStopPrice inside EnforceExits, which would
  have been a direct scope violation. It was MY awk range: `/^void EnforceExits/,/^\/\/ b52/`
  ran PAST the function and swept in LogStructure and PanelRefresh. Bounding the body properly
  (:2123 to its closing brace :2563) gives ZERO.
  THIS IS THE THIRD TIME IN THIS BUILD THAT A GREP, NOT THE CODE, PRODUCED THE ALARM - after
  b54's "moves AWAY" surviving in a comment and b56's `==` matching an assignment pattern.
  THE RULE THAT KEEPS EARNING ITS KEEP: strip comments and bound the region before believing a
  count. A check that cannot tell "the text appears" from "the code does it" is not a check.

*** b56 GATE 4 IS COMPLETE. ALL 18 ROWS CLOSED. ***
  Live evidence: A-1, A-4, A-5, B-1, B-2, C-1, C-2, C-3, D-5, D-6.
  Inspection:    A-2, A-3, A-6, A-7, B-3, D-1, D-2, D-3, D-4.
  BUILD: b56, b098d631618e5e28, 6251 lines. Hygiene PASS. Sequence FLAT.
  *** AWAITING JEFF'S SEAL (Gate 6). ***

## ============================================================================
## *** b56 SEALED BY JEFF 2026-10-16. GATE 6 CLOSED. E9-R3-B IS DONE. ***
## BUILD OF RECORD: b56, b098d631618e5e28, 6251 lines.
## ============================================================================
WHAT E9-R3-B WAS: Jeff read his own dashboard and saw "SL 210.479" beside "Proj at SL -52.16" -
  a $52 loss projected at a stop sitting 30 points IN PROFIT. One screenshot, one sentence.
WHAT IT ACTUALLY WAS: not a stale line but THREE HAND-MAINTAINED COPIES of one ladder, of which
  only the engine's was right. D20 (b54) changed when the boundary wins; the two DISPLAY copies
  were never told, because the comment they relied on - "display what the broker actually holds"
  - had been TRUE under D6 and was made FALSE by D20. The code did not change; the sentence
  underneath it did.
AND THE SURVEY FOUND AN OLDER DEFECT NOBODY WAS LOOKING FOR: neither display path had EVER
  merged the BE floor. It predates D20 and b48/D9, and the unconditional boundary overwrite
  MASKED it whenever the cap was armed - a wrong value hiding an older wrong value.
THE FIX (Jeff's Option A at Gate 1): ONE pure helper, ProjectedStopPrice, consumed by both
  display paths. It CANNOT call ApplyProtectiveEngines - that function arms BE, arms trailing,
  zeroes manualSL, logs transitions and saves state TWICE, and PanelRefresh runs every 500ms.
  So it REPLICATES the merge and SKIPS every transition.
PROVEN ON ONE SEQUENCE, END TO END:
  b55 16:09  "projected at TP +3.80 | at SL -52.16"
  b56 21:38  "projected at TP +3.80 | at SL +0.19"     same ticket, same broker stop
  Panel 21:40  "Proj at TP / SL  +3.80 / +0.19"        engine and dashboard agree
  Trail 21:45-21:55  five ratchet steps, each KEPT price matching the next Exits applied
  Exit  21:59  SL hit @ 210.732 = the last stop written. +$1.79, audited.
18 ROWS: 10 closed on live evidence, 8 by inspection. ZERO left open.

*** THE E9-R3 ARC IN THREE BUILDS, AND WHAT EACH ONE TAUGHT: ***
  b54 (D20) - the cap is a CEILING on risk, not a floor. Superseded D6 on evidence, exactly as
      D6's own Gate 1 said it should be revisited. Cost of the defect: a $52.29 swing.
  b55 (R3-A) - MY defect. I keyed a log line on the DRIFTING boundary, reintroducing R2-A's root
      cause one layer up, in logging rather than writes. Jeff found it the same day.
  b56 (R3-B) - Jeff's defect report from a dashboard reading. Fixed the instance AND the cause
      (three copies -> one), and closed an older gap found while fixing it.
  THE THREAD RUNNING THROUGH ALL THREE: every one was found by READING WHAT THE EA SAID and
  checking it against what the EA DID. b54's log announced an overwrite it shouldn't make;
  b55's log repeated a line it should have suppressed; b56's panel printed a number that
  contradicted the row above it. *** THE LOG AND THE DASHBOARD ARE THE TEST SURFACE. ***
  AND A METHOD NOTE WORTH CARRYING: three separate false alarms in this arc came from MY OWN
  greps, not from the code - a comment match, an `==` matched as an assignment, and an awk range
  that overran a function body. Strip comments and bound the region before believing a count.
STATE AT SEAL: sequence FLAT, demo GBPJPY.s, balance 2611.21 + 1.79 realised.
OPEN WORK CARRIED FORWARD (not part of b56): the b54 matrix rows never given their own pass -
  A-2, A-3, A-7, B-1..B-5, C-1, C-3, C-4, D-1, D-3, D-4, D-7 and E-1 (manual SL tighter than
  the BE floor -> ADOPTED, message must name the FLOOR).

## ============================================================================
## *** E9-R4 RAISED 2026-10-29 (Jeff, LIVE EURUSD.s b56, magic 779340). ***
## *** A MANUAL TP IS INVISIBLE TO THE CLASSIFIER WHENEVER InpInitialTPPts = 0 ***
## *** WHILE THE SEQUENCE IS ONE LEVEL DEEP - THEN ADOPTED ON THE LEVEL ADD. ***
## trtm_logs/log_EURUSDS_779340_20261028.log, 32 lines. QUEUED FOR b57.
## ============================================================================
JEFF'S REPORT: "again L2 opened but my Manual TP on L1 got adopted again. the expectation is
that once new levels opened any Manual TP intervention will get override". *** HIS EXPECTATION
IS CORRECT - IT IS D16, SEALED IN b52 - AND THE EA FAILED IT. ***

THE OBSERVED SEQUENCE:
  16:06:50  ADOPTED UNTAGGED L1: ticket 3013156839 SELL 0.02 @ 1.11338 (comment '')
  16:06:50  Exits applied to ticket 3013156839: TP none SL 1.13766      <- *** TP NONE ***
            [Jeff sets TP 1.10725 by hand at the broker, some time before 21:45]
  21:45:00  Recovery L2 OPENED -> Watcher: L2 REGISTERED ticket 3013443966
  21:45:00  Manual TP 1.10725 ADOPTED (was 1.11278) - RISK: target moved 553 pts farther
ABSENCE CHECKS, AND THEY ARE THE DIAGNOSIS:
  "RELEASED"                              = 0
  "Adoption: the position already carries" = 0   (b52's B-1 line - nothing to classify)
  "Manual TP" before 21:45                 = 0   (never owned while 1-leg)

*** THIS IS **NOT** C-8. C-8 IS FIXED AND ITS FLAG IS NOT THE CAUSE HERE. ***
  C-8 (b52) was: release fires, then the SAME pass re-adopts the stale broker value. That needed
  a release to HAVE fired. HERE NO RELEASE EVER FIRED - ReleaseManualExits returned at its first
  line, silently, because `hadTP = (g_state.manualTP > 0.0)` was FALSE. Nothing was owned, so
  nothing could be released. Reading this as C-8 would send the fix to the wrong function.

*** ROOT CAUSE: E9-R2-C's EXACT TWIN, ON THE TP SIDE. InpInitialTPPts = 0 ON THIS INSTANCE. ***
  PROVEN BY "Exits applied: TP none" at 16:06:50 - with levelCount == 1, ComputeTargets only
  assigns tp inside `if(InpInitialTPPts > 0)`, so compTP stayed 0.0.
  THE CHAIN, each link evidenced:
   1. EA never wrote a TP -> g_lastAppliedTP stayed 0.
   2. baseTP = (manualTP > 0) ? manualTP : compTP = 0.0, so the TP gate
      `baseTP > 0.0 && ...` SHORT-CIRCUITED. Jeff's 1.10725 was NEVER CLASSIFIED - no adopt,
      no refuse - and g_state.manualTP stayed 0 all afternoon. The absence of any "Manual TP"
      line before 21:45 is the proof.
   3. L2 opens. ReleaseManualExits fires and NO-OPS: manualTP is 0, there is nothing to release.
   4. levelCount becomes 2, so ComputeTargets finally yields AvgTP 1.11278 (InpAvgTPPts > 0).
      NOW baseTP is non-zero, the broker's 1.10725 differs from it, and the classifier adopts it
      as a FRESH TRADER EDIT - on the very tick that was supposed to override it.
  *** b53/D17 FIXED THIS SHAPE FOR THE SL (baseSL fell to 0 when InpStopLossPts = 0). THE
  IDENTICAL HOLE WAS LEFT ON THE TP SIDE and nobody checked, because Jeff's TP input was 600 at
  the time and the condition could not arise. The R3 matrix never had a row for it. ***
  AND THE CONSEQUENCE IS WORSE THAN THE SL CASE: there the edit was merely IGNORED. Here it is
  ignored while 1-leg and then ADOPTED AT THE WORST MOMENT - the structural change meant to
  retire it. The EA does the opposite of D16 at exactly the instant D16 applies.

CONFIG CONTEXT (read from the log, not assumed): cap $48.76 = 2.00% of 2437.76 EXACT; recovery
  interval 250 pts on PERIOD_M15; InpAvgTPPts > 0 (AvgTP 1.11278 computed at 2 levels);
  InpInitialTPPts = 0; untagged adoption (MMT ON). *** THIS IS A LIVE ACCOUNT, NOT THE DEMO. ***
IMMEDIATE PRACTICAL NOTE FOR JEFF: the 1.10725 IS owned now, so it WILL release correctly when
  L3 opens. The exposure is that it currently sits 553 pts farther from price than the computed
  AvgTP - the sequence must run further before banking. Nothing is unprotected: SL 1.12687 is
  the DD boundary and is live on both legs.
FIX SHAPE (Gate 1 owed, b57): baseTP needs the same third fallback D17 gave baseSL. The open
  question is WHAT the TP baseline should be when InpInitialTPPts = 0 and only one level exists:
  there is no TP-side equivalent of "the boundary" to fall back to. Candidates: (a) treat ANY
  non-zero broker TP on an armed ticket as a candidate when compTP is 0, (b) classify at
  ADOPTION time only, (c) something else. THIS NEEDS JEFF'S DECISION, not my guess.
A MATRIX ROW IS OWED at b57 Gate 2: "manual TP edited while InpInitialTPPts = 0 and the sequence
  is ONE level deep -> the edit must be CLASSIFIED, and it must RELEASE on the next level add."

## ============================================================================
## *** E9-R4 WORKED THROUGH 2026-10-29/30. GATE 1 + GATE 2 DONE, GATE 3 DRAFTED. ***
## *** THE FIX WAS RESCOPED BY JEFF FROM A CODE REPAIR TO A CONFIG GUARD. ***
## docs/R6_MATRIX.md (rev 3, AWAITING RE-SEAL) + docs/R6_PLAN_2026-10-29_gate3.md (rev 2)
## ============================================================================

LOCKED DECISIONS (Gate 1, 2026-10-29). BOTH REMAIN LOCKED EVEN THOUGH D21 IS DEFERRED:
  D21  When compTP == 0 and no manual TP is owned, a non-zero TP on an ARMED ticket IS a
       trader edit. The baseline is "the EA has no opinion", not "there is no baseline".
       There is NO TP-side equivalent of the DD boundary to fall back to - which is why the
       D17 analogy breaks and the answer is an absence, not a price.
  D22  A structural change RELEASES the manual exits AND ASSERTS the computed values in the
       same pass. No tick may exist where the exit is unowned while the stale value is live.

TWO FIX SHAPES WITHDRAWN AT GATE 1 - RECORDED SO NEITHER IS RE-PROPOSED:
  (1) "baseTP needs the same third fallback D17 gave baseSL" - THE SHAPE RECORDED IN THIS FILE
      AT THE E9-R4 RAISE, AND IT IS WRONG. There is nothing to fall back TO.
  (2) "key manual-TP detection on divergence from g_lastAppliedTP" - my own Gate 1
      recommendation, withdrawn after reading :2559: that field is written ONLY under
      `if(tpPlaceable && tp > 0.0)`, so it is 0.0 for the ENTIRE InpInitialTPPts == 0 phase.
      A discriminator with no signal in the only case that matters. VERIFY BEFORE PLANNING.

SOURCE FACTS ESTABLISHED BY SURVEY (each one changed the plan; none was assumed):
  P-1  MarkExitsApplied (:2535) fires after ANY successful PositionModify and does NOT require
       a TP. The live line "Exits applied to ticket 3013156839: TP none SL 1.13766" IS that
       site => the L1 ticket WAS armed from 16:06:50, so D21 is reachable. Had this gone the
       other way D21 would have been dead code.
  P-2  EnforceExits :2482-2483: wantTP = trailingActive ? 0.0 : ((tp > 0.0 && tpPlaceable) ? tp
       : curTP). With tp == 0 and no trail, wantTP = curTP - THE EA PRESERVES THE BROKER TP.
       This is why the manual TP survived 5 hours untouched, and why "never strip a working TP"
       is already satisfied by construction. No code needed there.
  P-4  g_manualDetectSkipOnce is set at :1422, which sits AFTER the early return at :1380.
       *** THIS IS WHY THE SEALED C-8 FIX DID NOT PREVENT THE EURUSD RE-ADOPTION. *** b52's C-8
       was built for exactly this mechanism and its comment describes the GBPJPY twin of this
       incident - it was CORRECT AND UNREACHABLE, because nothing was owned so the flag never
       armed. A SEALED FIX CAN BE DEFEATED BY A GUARD CLAUSE ADDED ABOVE IT.
  P-6  JEFF ASKED (2026-10-30): "If I initially place an initial tp then move it manually at L1
       would the EA overwrite it at L2?" TRACED: YES, AND b56 ALREADY DOES THIS CORRECTLY.
       With InpInitialTPPts > 0: the edit is CLASSIFIED (compTP non-zero -> baseTP non-zero);
       L2 fires ReleaseManualExits with hadTP TRUE, which logs RELEASED, zeroes manualTP AND
       arms the skip flag; the detector then returns at :1918; manualTP is 0 so the computed
       AvgTP is written. => ROOT CAUSE CONFIRMED COMPLETE, NO SECOND MECHANISM.
       InpInitialTPPts == 0 BREAKS A THREE-LINK CHAIN, each link depending on the one before:
         1. compTP 0            -> the edit is never classified
         2. never classified    -> manualTP 0 -> the release returns early at :1380
         3. early return        -> THE SKIP FLAG NEVER ARMS -> the detector re-reads the stale
                                   TP as a fresh edit on the release tick
       With the input non-zero, link 1 never breaks and links 2 and 3 never occur.

A LATENT DEFECT FOUND BY RECOMPUTING, NOT BY READING (survives the rescope for this reason):
  The adopt branch at :2020 gates its RISK warning on `dir * (candTP - baseTP) > tol`. baseTP
  can be 0.0 here EVEN WITH InpInitialTPPts > 0 - the pass right after a release, before the
  enforce loop rewrites the target. Recomputed (candTP 1.11278, baseTP 0, tol = _Point/2):
    dir = +1 (BUY)  -> +1.11278 > tol -> RISK FIRES, prints "target moved 111278 pts farther"
    dir = -1 (SELL) -> -1.11278 < tol -> silent
  *** DIRECTION-DEPENDENT. NEVER OBSERVED: the EURUSD sequence was a SELL, the half that stays
  silent. A BUY would print a six-digit point figure and a bogus RISK warning. ***
  Does NOT require the zero config, so it is NOT operational - hence it stays in b57.

*** THE RESCOPE - JEFF, 2026-10-30. HIS READ WAS BETTER THAN MY PLAN. ***
  "so the answer to the issue is operational. we should be having initial Tp set at all time. if
  we go through adoption path the manual TP set along with L1 will get adopted anyway so upon
  reaching L2 it recalculates. then I'd say instead of having 2 many adjustment what we need is
  a security for Initial TP set"
  BOTH HALVES VERIFIED IN SOURCE:
    - Adoption path ALREADY CORRECT: AdoptPosition :878-898 classifies the inherited TP, stores
      it as manualTP, seeds lastAppliedTP, calls MarkExitsApplied. L2 releases it. Sealed b52.
    - THE REAL EXPOSURE IS CONFIG VISIBILITY: ValidateInputs :5806 warns only when BOTH TP
      inputs are 0 AND trailing is off. The EURUSD config was InpInitialTPPts = 0 WITH
      InpAvgTPPts = 200, so it fell through the one check that could have caught it. The panel
      TP row (:5221) renders "-" in that state, indistinguishable from flat or "no target yet".
      *** SILENT IN THE LOG AND SILENT ON THE CHART FOR FIVE HOURS ON A LIVE ACCOUNT. ***
  => A CONFIG THAT DISABLES THE CLASSIFIER LOOKS EXACTLY LIKE A WORKING CONFIG. That, not the
     classifier, is what cost the incident. THE LESSON GENERALISES BEYOND THIS BUILD.

b57 AS SCOPED (Jeff chose from three options, 2026-10-30): guard + the two NON-OPERATIONAL edits.
  G-1   startup WARN when InpInitialTPPts == 0, naming the three consequences  (~:5806)
  G-2   panel TP row reads "none [Initial TP off]" instead of "-"              (:5221)
  E-2   arm g_manualDetectSkipOnce BEFORE the early return; delete the dup     (:1378-80, :1422)
  E-3c  branch on an absent baseline first - kills the BUY-direction defect    (:2020-2027)
  DROPPED: Edit 1 (:3616 restart classification), Edits 3a/3b (the D21 baseline).
  Four behavioural lines, ~30 total. No schema bump (stays v5), no money-path change.

*** WHAT REMAINS BROKEN AFTER b57 SHIPS - MUST BE STATED AT GATE 6, NOT BLURRED. ***
  With InpInitialTPPts = 0 a hand-set TP at L1 is STILL not classified, STILL not shown as
  [MANUAL], and STILL not released at L2. b57 changes two things, NEITHER of which is a fix:
    1. G-1/G-2 make the config VISIBLE.
    2. E-2 stops the stale TP being RE-ADOPTED at L2 - the part actually seen in the log.
       The TP simply stays in place unmanaged (P-2) while the computed AvgTP is written.
  SO THE LOG LINE GOES AWAY AND THE OWNERSHIP HOLE DOES NOT. b57 seals as "the re-adoption is
  fixed and the config is now visible", NOT as "E9-R4 is fixed".
  D21 IS DEFERRED, NOT RETIRED. 21 matrix rows carry DEFERRED and are kept in place, because a
  dropped row that vanishes is a row that gets rediscovered.
  TRIGGER TO REVISIT: any instance found running InpInitialTPPts = 0, or any report of a manual
  TP behaving oddly at L1. G-1's WARN is the detector for the first of those.

TWO FALSE PREMISES OF MINE, CORRECTED BY JEFF - BOTH WORTH THE HABIT THEY TAUGHT:
  (1) I raised an "undocumented asymmetry": RegisterButtonL1 (:4216) never reads the position's
      TP, unlike AdoptPosition, so InpInitialTPPts would silently overwrite a manual TP on a
      button-opened L1. JEFF: "a Button open L1 will get its TP from the Inital TP set right?
      you cannot put a manual TP on L1 if you use the EA Buy or Sell button" - CORRECT. The
      button sends a market order and :4331 registers the fill on the same or next tick; there
      is no dialog and no window to attach a TP. THE INPUT STATE I ASSUMED IS UNREACHABLE.
      *** LESSON: trace REACHABILITY before calling a difference between two code paths a
      defect. Reading two paths and finding them different is not finding a bug. ***
  (2) I offered a three-option decision built on that same false premise. Jeff answered by
      correcting the premise instead of picking an option. A question can be malformed in a way
      that no answer to it would reveal.

## ============================================================================
## PENDING AT 2026-11-30 (reconciled against the repo, not from memory)
## ============================================================================
  1. R6 MATRIX REV 3 NEEDS JEFF'S RE-SEAL. rev 1 was sealed; the rescope changed scope
     materially, so the seal does not carry. b57 builds the moment it is re-sealed.
  2. *** R4 (b54/D20): 18 OF 23 ROWS NEVER VERIFIED. D-1 IS THE SAFETY-CRITICAL ONE. ***
     The R4 matrix states it: "with D6's blanket overwrite removed, D16-C is the sole barrier
     against a hand-widened cap." D-1 and A-3 have NEVER been tested on a build running live.
     Outstanding since 2026-10-15. HIGHER SAFETY VALUE THAN b57.
  3. E9-R1's permanently-open rows: C-4, D-4, E-3 (named at the b51 seal, never revisited).
  4. E-1 owed from b53's C-3: manual SL tighter than the BE floor -> ADOPTED, and the message
     must name the FLOOR, not the boundary.
  5. DEPLOY STATE UNVERIFIED: some instances may still be on b44, WHICH HAS NO LOSS CAP. Only
     the EURUSD instance is confirmed on b56.
  6. NEW WORKSTREAM OPENED 2026-11-30: docs/STM_Pro_v4.02_Logs.txt - a Strategy Tester run of
     STM Pro v4.02 (the EA TRTM replicates), XAUUSD.sc, 10000 USD, 1:1000, run 09:15 today.
     JEFF: "this is the latest version of STM the EA we are trying to replicate. This was the
     new version and I run it on the tester for us to look at the new functionalities and align
     our existing TRTM functions to STM." A GAP ANALYSIS IS OWED. This is a NEW EA VERSION, so
     prior STM behaviour notes may be STALE - re-derive from this log, do not assume.

## ============================================================================
## BUILD OF RECORD: b57, 11596ad3f733c47f, 6311 lines. GATE ZERO PENDING.
## Built 2026-11-30. +60 lines vs b56 (14 CODE, 51 comment, 0 blank - verified by diff).
## Matrix docs/R6_MATRIX.md SEALED rev 3. Plan docs/R6_PLAN_2026-10-29_gate3.md rev 2.
## ============================================================================

WHAT WENT IN - four changes, each mapped to one planned edit, nothing extra (diff-verified):

G-1  ValidateInputs (:5862) - a NEW narrow WARN when InpInitialTPPts == 0, placed IMMEDIATELY
     ABOVE the pre-existing broad check, which is unchanged. The broad one needs BOTH TP inputs
     at 0 AND trailing off; the EURUSD config had InpAvgTPPts = 200, so it never fired. The new
     message names the THREE consequences of the zero (not classified / not shown as [MANUAL] /
     not released at L2) and, when InpAvgTPPts > 0, names the AvgTP value that takes over.
     WARN NOT ERROR, deliberately: a zero is a LEGAL config and failing init would strand a live
     sequence on restart. Precedent is the trail-activation WARNs directly above it.
     CANNOT FLOOD: ValidateInputs is called once, from OnInit (:6115). Verified.

G-2  PanelRow("TP") (:5262) - the "-" fallback used to render for THREE distinct states: flat,
     no target computed yet, and "Initial TP is 0 so there is no target at all". The third is
     the state that cost E9-R4 five hours and it was invisible on the chart as well as in the
     log. Now reads "none [Initial TP off]". Condition is DELIBERATELY NARROW - levelCount == 1
     only - because at 2+ levels InpAvgTPPts governs; widening it would make the marker LIE.
     Display only. Follows the existing " [MANUAL]" suffix idiom rather than adding a row.

E-2  ReleaseManualExits - g_manualDetectSkipOnce MOVED from the foot of the function (:1422 in
     b56) to line 1394, ABOVE the `if(!hadTP && !hadSL) return;` guard now at 1395.
     *** THIS IS THE ONE THAT FIXES WHAT JEFF ACTUALLY SAW. *** b52's C-8 fix was built for
     exactly this re-adoption mechanism and WAS CORRECT AND UNREACHABLE: its setter sat below
     the guard, so with nothing owned the function returned before arming the flag.
     *** A SEALED FIX CAN BE DEFEATED BY A GUARD CLAUSE ADDED ABOVE IT. *** That sentence is the
     transferable lesson of b57 and it is now in the source comment too.
     STRICT NO-OP on the InpInitialTPPts > 0 path: there hadTP/hadSL is true, so the flag armed
     already. The working configuration does not change at all - which is a stronger guarantee
     for A-3/A-8 than the safety argument alone.
     SAFETY DIRECTION IS ASYMMETRIC AND THAT IS WHY THIS IS SAFE: arming MORE often can only
     SUPPRESS classification for one pass, never adopt anything. Over-arming fails as "a genuine
     edit is noticed one tick later"; under-arming fails as "the EA adopts its own stale value",
     which is the defect. b56's comment block stays at the foot of the function, re-pointed.

E-3c DetectManualExitEdits adopt branch (:2051) - a new `if(baseTP <= 0.0)` INFO branch placed
     BEFORE the RISK comparison. baseTP can be 0.0 there EVEN WITH InpInitialTPPts > 0: the pass
     right after a release, before the enforce loop rewrites the target.
     *** THE DEFECT THIS CLOSES WAS FOUND BY RECOMPUTING THE COMPARISON, NOT BY READING IT. ***
       dir = +1 (BUY)  -> +1.11278 > tol -> FIRES, prints "target moved 111278 pts farther"
       dir = -1 (SELL) -> -1.11278 < tol -> silent
     DIRECTION-DEPENDENT, AND NEVER OBSERVED LIVE because the EURUSD sequence was a SELL - the
     half that stays silent. A BUY would have emitted a bogus six-digit RISK warning.
     The new branch cannot emit a point delta at all, so the arithmetic is unreachable by
     construction rather than guarded. Says what is TRUE - D18 precedent (b53).

HYGIENE - all four conditions verified INDEPENDENTLY, not just by the wall's exit code:
  wall exit 0; CR 6312 / LF 6311 (correct: the final `+` line carries a CR and no trailing LF,
  so CR is exactly one higher); zero non-ASCII bytes; file ends with the bare `+` (od: `- - +`).
  TRTM_BUILD bumped to "b57" IN THE SAME EDIT PASS - the b53 miss, not repeated.

SIZE OVERRUN, RECORDED HONESTLY: the plan said +28 to +34 lines and the result is +60. The
  overrun is ENTIRELY COMMENT (51 of 65 added lines). The CODE is 14 lines and every one maps to
  a planned edit - verified by stripping comments from the diff and reading what remained. My
  line estimate was low; the change scope was not exceeded.

*** WHAT b57 DOES NOT FIX - STATE THIS AT GATE 6, DO NOT BLUR IT. ***
  With InpInitialTPPts = 0 a hand-set TP at L1 is STILL not classified, STILL not shown as
  [MANUAL], and STILL not released at L2. b57 changes two things and NEITHER is a fix:
    1. G-1/G-2 make the config VISIBLE at init and on the chart.
    2. E-2 stops the stale TP being RE-ADOPTED at L2 - the part Jeff saw in the log. The TP
       stays physically in place unmanaged (EnforceExits preserves it when tp == 0) while the
       computed AvgTP is written.
  SO THE LOG LINE GOES AWAY AND THE OWNERSHIP HOLE DOES NOT.
  b57 SEALS AS: "the re-adoption is fixed and the config is now visible." NOT as "E9-R4 fixed".
  D21 remains LOCKED but DEFERRED; 21 matrix rows carry DEFERRED and are kept in place.
  TRIGGER TO REVISIT: G-1's WARN appearing in any log Jeff pastes means that debt is live again.

GATE 4 EVIDENCE OWED (from the matrix, in test order):
  G-1  attach with InpInitialTPPts = 0   -> WARN fires, names the AvgTP value
       attach with InpInitialTPPts = 300 -> WARN ABSENT (absence-type: search for the string)
  G-4  L1 with the zero                  -> panel TP row reads "none [Initial TP off]"
  G-5  same chart once L2 opens          -> row shows the AvgTP price, marker GONE
  G-6  L1 + manual TP, InitialTP = 300   -> row still reads price + " [MANUAL]" (not shadowed)
  B-1b InitialTP = 0, hand TP, L2 opens  -> *** NO "Manual TP ... ADOPTED" ON THAT TICK. ***
                                            THE REGRESSION TEST FOR THE REPORTED DEFECT.
  A-3/A-8 InitialTP = 300, manual TP, L2 -> RELEASED + computed AvgTP, bit-identical to b56.
                                            LOAD-BEARING: the only TP path that ever worked.
  E-3c *** MUST BE TESTED ON A BUY. *** The SELL half is silent by construction, so passing it
       on a SELL would prove nothing about the branch that was broken.

## ============================================================================
## STM PRO v4.02 ALIGNMENT WORKSTREAM OPENED 2026-11-30
## docs/STM_Pro_v4.02_Logs.txt (7237 lines) + docs/STM_V402_GAP_ANALYSIS.md (DRAFT rev 0)
## ============================================================================

*** THE HEADLINE: TRTM'S DEEPEST MONEY DECISION IS CONFIRMED AGAINST THE EA IT REPLICATES. ***
  STM v4.02 prices its basket TP on the LOT-WEIGHTED VWAP, not the simple mean. Recomputed to
  the cent from the log, two independent cases:
    2 positions, STM announced 4038.88: VWAP 4036.88333 + 2.00 = 4038.8833 MATCH
                                        simple 4038.16000 + 2.00 = 4040.1600 REJECTED
    3 positions, STM announced 4034.21: VWAP 4032.20667 + 2.00 = 4034.2067 MATCH
                                        simple 4034.61667 + 2.00 = 4036.6167 REJECTED
  E1 (sealed 2026-07-23) replaced a simple mean with the lot-weighted VWAP as the single money
  basis, and E4/C-1 routed BE, trail and TP through one shared helper on it. That decision is now
  INDEPENDENTLY CONFIRMED. XAUUSD point = 0.01, so 200 pts = 2.00; points-only, no pips in STM
  either. NOTHING TO ALIGN - this is a PASS.

REAL GAPS (TRTM lacks these):
  GAP 1  CONTINUOUS SCALP LOOP - no TRTM equivalent AT ALL. After a winning single-position TP,
         STM re-enters the SAME direction on the next bar close, up to InpMaxContinuousCycles,
         subject to a trend check; DISARMS when the basket exceeds InpContinuousDisarmTradeLevel
         and PAUSES on an opposing bar close. All five lifecycle states observed in the log.
         Touches ENTRY, not exits, so it is ADDITIVE to everything TRTM has sealed.
         LARGEST ITEM. Needs Jeff's explicit decision that TRTM should have it at all.
  GAP 2  SMART DDR, THREE TIERS, NINE INPUTS (PC1/PC2/PC3 with MinTrades, MinProfitPoints,
         ProfitPercent, MinLots, ClosePercent). TRTM HAS tiers, but they were derived from an
         OLDER STM version, so every condition must be compared input by input, not assumed.
         Tier 1 = anchor closed in FULL then the newest leg; Tier 3 = anchor PARTIALLY closed
         (matches InpPC3_ClosePercent = 50). *** TIER 2 NEVER FIRED - capability UNKNOWN. ***
         HIGHEST-VALUE ALIGNMENT item: bounded, and verifiable against this log.
  GAP 3  AUTO-ADJUST SYMBOL PROFILE - STM overrode its own configured interval (200) with a
         per-symbol profile value (500) and LOGGED BOTH. No TRTM equivalent. NOTE THE RISK: an
         EA silently overriding a trader's input is the class of silence that cost E9-R4. STM
         does log it, to its credit; any TRTM version of this MUST log both values at init.
  GAP 4  STRUCTURED ERROR CODES (W-202, W-510, E-324). TRTM logs are prose-only. ADOPT THE IDEA
         CHEAPLY: this project verifies by searching logs for exact strings, so stable codes
         strengthen the method directly. No behaviour change.
  GAP 5  InpPendingOrderDistance / InpPickupMobileTrades - concepts exist in TRTM (P8, MMT).
         Mobile pickup was FALSE in this run, so nothing observable. CONFIG FACT, NOT A GAP.
  GAP 6  Licensing, strategy presets, GUI scaling, macOS compat - commercial scaffolding, not
         functional gaps. Listed only so the inventory is honest.

*** WHERE TRTM IS AHEAD - DO NOT "ALIGN" THESE AWAY. ***
  T-2  MANUAL EXIT CLASSIFICATION. STM ASSERTS its own TP on every recovery add. In 7237 lines
       there is NO evidence of STM detecting, adopting, refusing or releasing a TRADER's hand
       edit. TRTM's entire E9 arc - manual TP/SL ownership, release on structural change, D16 -
       HAS NO STM COUNTERPART VISIBLE HERE.
  T-3  BACKOFF ON A FAILED CLOSE. *** STM FLOODED: 180 identical W-510 retries in 22 SECONDS
       (01:00:37 -> 01:00:59), each a fresh "Tier 1 triggered" plus a failed close, with no
       backoff and no dedupe. 186 Tier-1 triggers against 6 completions. *** TRTM already solves
       this: 5s backoff at :2525, Alert escalation at 10 consecutive failures, AlreadyLogged()
       dedupe. THIS IS AN STM DEFECT, NOT A FEATURE TO REPLICATE.

STM DEFECTS OBSERVED - recorded so they are never copied:
  X-2  "Synchronizing basket TP and Average SL..." fires 109 times while BOTH SL inputs are 0
       and ZERO orders in the entire log carry an `sl:` field (verified: grep -c " sl: " = 0).
       THE MESSAGE ANNOUNCES WORK IT IS NOT DOING. b56/E9-R3-B existed because TRTM's dashboard
       showed a stop that was not the stop in charge. DO NOT COPY THIS WORDING PATTERN.
  X-3  Tier 1 "triggered" 186 times, "completed" 6 times - the trigger is logged BEFORE the
       action is attempted, so a failure leaves a trigger with no resolution. TRTM's convention
       (log the outcome, name what is true) is better.

UNDETERMINABLE FROM THIS RUN - stated, not guessed:
  U-1  Tier 2 DDR behaviour: never fired.
  U-2  STM SL behaviour of ANY kind: both SL inputs 0, "Average SL" announced but never placed.
  U-3  BE and trailing: both disabled. The mode/step inputs HINT at a ratchet like TRTM's, but
       nothing is observable. No claim either way.
  U-4  *** SELL-SIDE BEHAVIOUR: EVERY TRADE IN THE LOG IS A BUY. *** All DDR messages say "for
       BUY basket". Direction symmetry UNVERIFIED - and that matters more than usual, because
       b57/E-3c just closed a BUY-ONLY defect in TRTM. Absence of SELL evidence is a real gap.
  U-5  What non-zero InpStrategyPreset values change.
  U-6  Whether STM honours a trader hand edit at all. Absence in one run is not proof.

*** JEFF'S SEQUENCING DECISION, 2026-11-30 (verbatim): ***
  "lets address 1 and 2 first then another tester logs for SL, BE, Trail then 1 sell sequence.
   Then we'll take a look at Gap 1, 2, 4"
  => 1 = finish b57 (DONE, Gate Zero pending). 2 = R4's D-1 / A-3 (NEXT, needs a live position).
     3 = JEFF OWES A TESTER RUN with SL, BE and trailing ENABLED plus at least one SELL
         sequence. That run unblocks U-1 through U-4. GAP 2 CANNOT BE PROPERLY ALIGNED WITHOUT
         IT, and GAP 1 should not start before it either.
     4 = then GAP 1, GAP 2, GAP 4 in Jeff's stated order (note: my own recommendation was
         2 -> 4 -> 1, cheapest and most bounded first; Jeff's order is recorded as given and
         his call governs).

## ============================================================================
## SUPERSEDED BY b59: b58, 81491bf1831dcd4f, 6344 lines. Gate 4 was IN PROGRESS when
## b59 landed; its 10 PASS rows stand as evidence, B-1 carried forward to R7.
## Built 2026-11-30. +33 lines vs b57, of which THREE are behavioural.
## *** D21 IS BUILT. THE rev-3 DEFERRAL IS RETIRED. *** Matrix R6 rev 4.
## ============================================================================

*** WHY THE b57 RESCOPE WAS BUILT ON A PREMISE THAT WAS WRONG. ***
JEFF, 2026-11-30: "In L1 if initial TP = 0 and I set a Manual TP then L1 will get my manual TP.
Then when L2 happens the EA should overwrite my Manual TP into the computed recovery TP
regardless if Initial TP = 0 or not"
Earlier the same day he had reasoned: "the main reason for the recomputation failure when having
L2 is because of missing Initial TP reference". I SHOULD HAVE CHECKED THAT SOONER. It is false,
and the source proves it in four lines:
  ComputeTargets' two TP branches are INDEPENDENT (:1529-1540). At levelCount == 1 it reads
  InpInitialTPPts; at 2+ it reads InpAvgTPPts and the VWAP, and InpInitialTPPts IS NOT
  REFERENCED THERE AT ALL. The 2026-10-28 log proves it empirically too - AvgTP 1.11278 was
  computed correctly at L2 with InpInitialTPPts = 0 the whole time.
*** THE RECOVERY TP ARITHMETIC WAS NEVER BROKEN. THE OWNERSHIP WAS. ***
The computed AvgTP was available at L2 and simply LOST to a stale manual TP that had never been
classified. A config guard makes that visible; it does not fix it.

b58 THEREFORE SHIPS WHAT GATE 1 LOCKED AS D21, and it is SMALLER than the rev-2 plan estimated
(three behavioural lines, not eight) because ONCE THE TP IS OWNED EVERYTHING DOWNSTREAM ALREADY
WORKS: ReleaseManualExits (:1398) fires on the level add and the computed AvgTP is re-asserted,
both sealed at b52/D16. Only the CLASSIFICATION was missing.
  :1979  bool baseTPabsent = (baseTP <= 0.0)
         The baseline is the ABSENCE OF AN EA OPINION, not a price. There is no TP-side
         equivalent of the DD boundary - D17 gave baseSL the boundary because a stop WAS in
         charge; here NOTHING is, and that is the whole answer.
  :2030  the TP gate admits the absent-baseline case; EVERY other term is retained verbatim,
         including the b25 lastAppliedTP discriminator.
  :3671  the restart path carried the SAME hole (`compTP > 0.0`), so ownership did not survive
         a restart either. Fixed with the same shape.
  + one wording fix so reconcile never prints "(computed 0.00000)" - the D18 honesty rule.

A-3 CANNOT REGRESS, BY CONSTRUCTION (stated so a later build does not re-verify it blindly):
  b57: baseTP > 0.0 && |curTP-baseTP| > tol && <lastApplied term>
  b58: (baseTPabsent || (baseTP > 0.0 && |curTP-baseTP| > tol)) && <lastApplied term>
  When compTP > 0, baseTPabsent is FALSE, the OR collapses to its right arm, and the condition
  is BYTE-IDENTICAL to b57. The new branch is reachable ONLY where baseTP == 0 - a case b57
  could not classify at all. The live test still runs: a proof is not evidence.

GATE 4 EVIDENCE CAPTURED (tests/2026.11.30 111340.548.txt, LIVE EURUSD.s, magic 779340):
  G-1  PASS  the warning fires at init with InpInitialTPPts = 0, and NAMES the AvgTP (200 pts)
             that takes over at L2. *** THIS IS THE INSTANCE THAT RAISED E9-R4. ***
  G-2  PASS  absent on the InpInitialTPPts = 300 chart (searched; 0 occurrences)
  G-4  PASS  panel TP row reads "none [Initial TP off]" - screenshot confirmed by Jeff
  G-7  PASS  WARN not ERROR; init completed
  A-7  PASS  state self-test PASS, schema still v5
  C-1  PASS  *** THE RESTART HOLE, CLOSED. *** "TP edited to 1.09033 while EA was offline (no
             EA target was active - Initial TP is 0 at this level) - adopted as manual (M7-5)".
             b57 could not classify this at all.
  A-2  PASS  "Manual TP 1.09061 ADOPTED" on the LIVE detector path with compTP = 0
  A-4  PASS  message says what is TRUE; no "(was 0.00000)"
  A-5  PASS  second edit replaced the first; the owned value tracks the trader
  E-2  PASS  "projected at TP +1.11" RECOMPUTED EXACT: entry 1.09144 - TP 1.09033 = 111.0 pts;
             111 x $0.01/pt on 0.01 lots = $1.1100.
  E-3c PASS (partial) the adopt used the INFO branch, not RISK - correct, because on a SELL
             1.09061 is CLOSER to price than 1.09033. The BUY half is still untested.

STILL OPEN - B-1 IS THE ONE THAT MATTERS:
  Live EURUSD.s SELL 0.01 @ 1.09144, manual TP 1.09061 OWNED, L2 trigger 1.09444 (300 pts).
  On the L2 tick: "Manual TP 1.09061 RELEASED" MUST fire, the computed AvgTP MUST be written,
  and "Manual TP ... ADOPTED" MUST BE ABSENT. That is the defect Jeff reported on 2026-10-28.
  B-2/B-3 chain off it; C-2 needs L2 on the restarted sequence.
  NOTE: that position has NO SL (InpStopLossPts = 0, cap off). Deliberate for the test.

*** CANNOT BE TESTED IN THE STRATEGY TESTER, AND THE REASON IS STRUCTURAL. ***
Jeff asked 2026-11-30 whether B-1 could be run on the tester. NO: the mechanism BEGINS with a
trader hand-editing POSITION_TP, and the MT5 tester gives no way to do that - the visual tester
has no drag handle, and nothing in TRTM sets manualTP from a button (it is only ever written by
the detector reading what the broker holds). So on the tester manualTP stays 0, the release is a
no-op, and B-1 cannot fire. WHAT THE TESTER *CAN* CLOSE: B-5 (no manual TP, L2 opens, computed
AvgTP applies), B-6 (release on a level CLOSE), G-1/G-3/G-7.
OPTIONS OFFERED FOR B-1: (1) wait on the live position [JEFF CHOSE THIS]; (2) a demo chart with
InpRecoveryIntervalPts ~30 on M1 - same code path, minutes instead of hours [my recommendation];
(3) a tester-only "set manual TP" button, which would make the full matrix testable forever but
is new UI on the ownership path and needs its own gate cycle.

*** DEBT CREATED BY b58, RAISED NOT FIXED: G-1'S WARNING TEXT IS NOW STALE. ***
It still says a hand-set TP "will NOT be classified, NOT shown as [MANUAL], and NOT released
when L2 opens". All three clauses were TRUE of b57 and are FALSE of b58 - C-1 and A-2 above are
the proof. The warning is still worth keeping (an L1 carrying no EA target is worth announcing)
but its consequence list must be rewritten. NOT changed in b58 because editing it mid-Gate-4
would invalidate the G-1 evidence just captured. FIX IN b59.

## ============================================================================
## BUILD OF RECORD: b59, 5bda2d2f298801cd, 6372 lines. *** SEALED 2026-12-02 (GATE 6). ***
## Built 2026-12-01. +28 lines vs b58 (28 comment, 3 code). D23 BUILT.
## Matrix docs/R7_MATRIX.md rev 1 (sealed + A-7). Plan docs/R7_PLAN_2026-12-01_gate3.md.
## ============================================================================

*** WHAT b58 GOT RIGHT AND WHY IT DID NOT WORK ANYWAY. ***
b58 built D21 correctly. It was UNREACHABLE on the LIVE path, and the reason was NOT in the
function b58 edited. THERE WERE TWO INDEPENDENT LOCKS ON ONE DOOR:
  LOCK 1  DetectManualExitEdits  `if(!HasAppliedExits(...)) continue;`  - fires before curTP
          is ever read, so the D21 gate below it never executes.
  LOCK 2  EnforceExits idempotence `if(|curTP-wantTP|<=tol && |curSL-wantSL|<=tol) continue;`
          - with compTP == 0 and SL off, wantTP == curTP and wantSL == curSL == 0, so this
          continues BEFORE MarkExitsApplied. ON EVERY TICK, FOREVER.
Lock 2 means the flag lock 1 tests CAN NEVER ARM. b58 opened the inner door and left the outer
one bolted. SAME CLASS AS b52/C-8: a correct fix defeated by a guard above it. That is now TWICE
in this project. THE LESSON, RECORDED: when a fix targets a gate, TRACE WHAT ARMS THE GATE'S
PRECONDITION, not just the gate.

JOURNAL EVIDENCE THAT BROKE IT OPEN (2026-11-30, LIVE EURUSD.s ticket 1106917358):
Jeff reported "I changed the TP 3x but the EA is not capturing it". The EA log ended at
`Exits apply next tick.` with no further line, which looked like a dead chart. THE BROKER
JOURNAL DISPROVED THAT: three server-ACCEPTED modifies, all on the profit side, all clear of
the 25-pt stops level:
  23:45:29  tp 0.00000 -> 1.08757    65 pts from entry 1.08822
  23:47:35  tp 1.08757 -> 1.08540   282 pts
  23:47:38  tp 1.08540 -> 1.08259   563 pts
EA response: ZERO lines across ~3 minutes. Absence verified by explicit grep (ADOPTED,
Manual TP, Exits applied, [ERROR]) -> 0 each. AND the decisive negative: NO
`Exits applied to ticket 1106917358` line exists ANYWHERE in the log, which is lock 2 proving
itself. *** TERMINAL IS TRUTH - AND THE BROKER JOURNAL OUTRANKS THE EA LOG WHEN THE QUESTION
IS WHETHER AN EDIT LANDED. The EA log can only show what the EA SAW. ***

WHY IT SURVIVED SINCE b58 UNNOTICED: `g_appliedOnce` is a RUNTIME array, not persisted.
ReconcileManualExits re-arms every ticket at init, so ANY RESTART MASKS THE HOLE. It is
reachable only on a sequence opened and never restarted. That is also why b58's C-1 PASSED
while the live path failed - C-1 goes through Reconcile, which has NO freshness guard at all.
Both halves of D21 were built; only the reconcile half was ever reachable.

LOCKED DECISION D23 (Jeff, 2026-11-30: "lets proceed with option B"):
When the EA holds NO TP opinion (compTP == 0 AND no manual TP owned), the detector's freshness
guard has nothing to protect, because there is no EA-written TP a trader edit could be confused
with. In that state ONLY, the guard is bypassed.
  REJECTED - OPTION A (arm the flag on registration): wider than the defect. It would change
  the armed state on the InpInitialTPPts > 0 path too, where the b2 rule IS load-bearing.
  Option B cannot touch that path at all.

THE BUILD, THREE CODE LINES:
  TP-1  the freshness guard, the ONLY behavioural change:
          if(!baseTPabsent && !HasAppliedExits(g_state.tickets[i]))
        `baseTPabsent` ALREADY EXISTED (b58, :1979) as `baseTP <= 0.0`, which is true exactly
        when compTP <= 0 && manualTP <= 0 - the precise D23 condition. No new state, no new
        input, NO SCHEMA CHANGE (stays v5).
  TP-2  the b58 warning text. Its consequence list ("will NOT be classified, NOT shown as
        [MANUAL], NOT released at L2") was true of b57 and FALSE of b59. Replaced with what is
        now true. The warning itself STAYS - an L1 with no EA target is worth announcing.
  TP-4  build tag b58 -> b59.
  TP-3  VERIFIED, NO EDIT NEEDED: the panel TP row evaluates `tp > 0.0` BEFORE the
        `Initial TP off` fallback, and tp is set to manualTP at :5253. An owned manual TP
        therefore renders `<price> [MANUAL]`. A-3 passes as built; F-3 stays REGR.

A-3/D-GROUP CANNOT REGRESS, BY CONSTRUCTION: `!baseTPabsent &&` is PREPENDED. Whenever the EA
has an opinion, baseTPabsent is false, the && short-circuits, and the condition is BYTE-
IDENTICAL to b58. The bypass is reachable ONLY in the state b58 could not classify at all.
The live D rows still run: a proof is not evidence.

*** THE SL SIDE IS DELIBERATELY NOT BYPASSED, AND THE CONSEQUENCE IS A MATRIX ROW NOT AN
ASSUMPTION. *** baseSL has the DD boundary as a third fallback (b53/D17), so a stop can be in
charge even with InpStopLossPts == 0 and that guard still protects something. BUT on a ticket
reached only through the TP bypass, the SL branch in the same loop now RUNS where it did not
before. Cap off: cannot fire (`baseSL > 0.0` blocks it). Cap ARMED: an SL edit WOULD be
classified against the boundary - consistent with D17's intent, but never tested. Row A-7 was
added at Gate 3 to OBSERVE it. Either outcome is acceptable; an unobserved one is not.

WHAT HAPPENS AT L2 (Jeff asked before sealing; traced, not assumed):
  1. levelCount 1 -> 2, structural change.
  2. ReleaseManualExits fires. IT HAS NO FRESHNESS GUARD - reads g_state.manualTP directly,
     logs RELEASED, zeroes it, sets g_manualDetectSkipOnce (b57/E-2, reachable since the setter
     moved above the early-return).
  3. ComputeTargets at 2 levels takes the InpAvgTPPts/VWAP branch. InpInitialTPPts IS NOT
     REFERENCED THERE. compTP goes non-zero for the first time in the sequence.
  4. EnforceExits writes it to both tickets -> `Exits applied` -> MarkExitsApplied fires ->
     THE FLAG SELF-ARMS, permanently (g_appliedOnce is append-only).
From L2 the bypass is inert and the b2 guard is fully back in charge.

ESTIMATE ERROR, RECORDED HONESTLY (second build running): planned +17, delivered +28.
Verified by stripping comments from the diff: 28 comment lines, 3 code lines, and all three
code lines map to planned touch points. NOT a scope breach - an estimate error. b57 was
+60 vs +28-34 planned for the same reason. The SL-design note in TP-1 ran longer than
estimated. I am consistently under-counting the comment volume this codebase's style requires.

*** CLAUDE.md SECTION 0 WAS NAMING THE WRONG TERMINAL - CORRECTED IN THIS DELIVERY. ***
The resume protocol reported a MISMATCH and the hard stop worked, but on an ALIGNED tree,
because the path it named was stale:
  CLAUDE.md said live:  55DBD2FC.../MQL5/Experts/FA_EA/TRTM.mq5  -> b51, 5729 lines, Oct 6
  ACTUALLY live:        D0E8209F.../MQL5/Experts/TRTM.mq5        -> b58, 81491bf1831dcd4f,
                        6344 lines, compiled 11:42 on 2026-11-30 = the first b58 init in the log
That block had the two terminals EXACTLY BACKWARDS (it listed D0E8209F as "STALE b41 Aug 19").
JEFF CONFIRMED 2026-12-01: "we are using D0E8209F". Section 0 and its step-1 command both
corrected. ALSO ADDED: a resolution procedure, because this block has now been wrong TWICE in
opposite directions. A path in a doc goes stale silently; a COMPILE TIMESTAMP does not. The
rule is now: on a mismatch, find the most recently compiled TRTM*.ex5 across all terminals,
match its sibling .mq5 sha to the repo and its build tag to the live log, and confirm the
compile time against the first `=== TRTM bNN init ===`. Then ask Jeff before trusting it.

GATE ZERO PASSED 2026-12-01 (Jeff: "gate 0 successful"). Compiled clean in MetaEditor, no
errors, no warnings. Hygiene wall PASSED (exit 0), brace delta -1
(the documented baseline, a brace inside a string literal).

FIRST TEST AFTER GATE ZERO - A-1 THEN B-1, AND THE STEP THAT WAS MISSING:
Three attempts failed on 2026-11-30 for one reason: the manual TP was set CLOSER to price than
the L2 trigger, so the trade hit the target and closed before any structural change. All four
adopted TPs that day closed on TP, never reaching L2.
  1. InitialTP 0, SL off, recovery interval 50 pts. Open L1 SELL via button.
  2. Set TP BY HAND 400-500 pts in the PROFIT direction (for a SELL, DOWN), clear of the
     25-pt stops level.
  3. *** CONFIRM `Manual TP ... ADOPTED` APPEARS BEFORE WAITING FOR L2. *** Without that line
     a silent detector and a working release are INDISTINGUISHABLE in the log. That ambiguity
     is what cost three attempts.
  4. Then wait for 50 pts of adverse move. L2 fires first - the target is 8-10x further away.

## ============================================================================
## GATE 4 EVIDENCE AUDIT - b59, 5bda2d2f298801cd. 2026-12-01.
## Log: tests/2026.11.30 111340.548.txt lines 142-189 (b59 init 00:54:26.779).
## RESULT: 14 rows PASS. D23 CONFIRMED ON THE LIVE PATH. ZERO FINDINGS.
## ============================================================================

*** THE DEFECT IS DEAD. THE FIX IS CONFIRMED BY ITS OWN ORDERING, NOT BY ASSERTION. ***
The single most important line pair in this log:
  00:55:11.001  EA L1 REGISTERED: ticket 1107327503 SELL 0.01 @ 1.08683. Exits apply next tick.
  00:55:33.487  Manual TP 1.08462 ADOPTED - no EA target was active at this moment ...
  00:59:27.214  Exits applied to ticket 1107327503: TP 1.08462 SL none      <-- FOUR MINUTES LATER
THE ADOPTION PRECEDES THE FIRST `Exits applied` BY 3m54s. `MarkExitsApplied` had therefore NOT
run when the detector classified the edit, so `HasAppliedExits` was still FALSE and the ticket
was still behind LOCK 2. b58 could not have produced this line. It is the bypass firing, and
nothing else can explain the ordering. Compare b58 on the identical setup (ticket 1106917358,
2026-11-30 23:45): three server-ACCEPTED trader edits, ZERO EA lines, and no `Exits applied`
line anywhere. Same configuration, opposite outcome, one changed condition.
NOTE ALSO: the 00:59:27 `Exits applied` is the manual value 1.08462 being PROPAGATED - which is
what re-armed the flag, so the two later edits (01:00:39, 01:00:58) went through the NORMAL
armed path. The bypass is needed exactly once per sequence and then makes itself redundant,
precisely as the Gate 3 trace predicted.

ROW VERDICTS (recomputed, not read off):

A-1 PASS. `Manual TP 1.08462 ADOPTED` at 00:55:33, one edit after L1 registration, no restart
  between. Hand TP was 221 pts below entry 1.08683 (SELL = profit direction), clear of the
  25-pt stops level. THE ROW THAT THREE ATTEMPTS COULD NOT REACH.
A-2 PASS. Second and third adoptions carry the `(was <prev>)` clause:
  `1.08266 ADOPTED (was 1.08462)` and `1.08087 ADOPTED (was 1.08266)`. Both at WARN with the
  farther-from-price RISK text. Deltas recomputed: |1.08462-1.08266| = 196 pts (log 196) and
  |1.08266-1.08087| = 179 pts (log 179). Both exact.
A-5 PASS (absence). Searched the whole b59 section for ADOPTED: 3 hits, all three traceable to
  a specific hand edit at 00:55:33 / 01:00:39 / 01:00:58. No ADOPTED on any unedited tick,
  including the 4-minute gap 00:55:33 -> 00:59:27 and the 59-minute gap 01:00:58 -> 02:00:00.
B-1 PASS. `Manual TP 1.08087 RELEASED - level add (L2) (structure changed: computed target
  re-asserted)` at 02:00:00.624, in the same millisecond block as the L2 open. *** THIS IS
  JEFF'S ORIGINAL REQUIREMENT OF 2026-10-28, SATISFIED ON THE LIVE PATH FOR THE FIRST TIME. ***
B-2 PASS, audited to the cent. VWAP = (0.01*1.08683 + 0.03*1.08751)/0.04 = 1.08734 exactly.
  SELL AvgTP = 1.08734 - 0.00200 = 1.08534. Log applied 1.08534 to BOTH tickets (1107327503 at
  .875 and 1107537869 at 02:00:01.086). Money: 200 pts * 0.04 lots * $1.00/pt-lot = $8.0000;
  log `projected at TP +8.00`. EXACT.
B-3 PASS (absence). No ADOPTED line on the release tick 02:00:00.6xx. The E-2 skip flag held.
B-4 PASS (absence). Zero ADOPTED across the 20 log lines and 60 minutes after the release,
  spanning TWO further structural changes (L3 02:30, L4 03:00) and 7 further `Exits applied`
  writes. The EA never re-read its own computed TP as a trader edit. The b2 rule is fully back
  in charge, which is the whole claim of the `!baseTPabsent &&` short-circuit.
F-1 PASS. The b59 warning fired at 00:54:26.780 and reads `A TP set BY HAND at L1 IS adopted as
  yours (shown [MANUAL] on the panel) and is RELEASED to the EA at the next structural change`.
  The three false b58 clauses are gone. The AvgTP naming survived (`Recovery Avg TP (200 pts)`),
  so G-1/G-7 evidence is intact. WARN level retained.
C-2 PASS, REGRESSION HELD. b58's sealed reconcile path still works, and this log proves it on a
  harder case than b58's own: `Reconcile: TP edited to 1.08259 while EA was offline (no EA
  target was active - Initial TP is 0 at this level) - adopted as manual (M7-5)`. That is the
  orphan from the FAILED b58 attempt being correctly adopted by b59 at startup. Money: 563 pts
  * 0.01 lots = $5.63; log `projected at TP +5.63`. EXACT.
E-GROUP / A-7 NOT EXERCISED - stated, not claimed. SL off and the DD cap never armed in this
  run: every `Structure:` line reads `at SL n/a` and every `Exits applied` reads `SL none`.
  A-7 therefore remains OPEN. The SL branch was never reached, so this log says NOTHING about
  it either way. Grep for manual-SL/stop adoption: 0 hits, as expected with no stop in charge.

BONUS ROWS THE RUN DELIVERED UNASKED (recomputed; the recovery engine was never in scope but
it ran three levels under a released manual TP, so the numbers were audited anyway):
  L3 VWAP (0.01*1.08683+0.03*1.08751+0.05*1.08826)/0.09 = 1.0878511... AvgTP 1.08585 (log
    1.08585). Money vs applied: $18.0100 (log +18.01). EXACT.
  L4 VWAP .../0.16 = 1.08826625. AvgTP 1.08627 (log 1.08627). Money $31.9400 (log +31.94). EXACT.
  Recovery triggers, all three: worst entry + 50 pts = 1.08733 / 1.08801 / 1.08876, matching
    the logged triggers to the digit. Lot ladder 0.01 -> 0.03 -> 0.05 -> 0.07 as configured.
  Pre-test close: entry 1.08822 -> close 1.08701 = 121 pts * 0.01 lots = $1.21; log
    `CLOSE ARMED: floating PnL +1.21`. EXACT.

NOT PASSED, AND WHY - THE D GROUP IS STILL THE BLOCKING SURFACE:
  D-1..D-5 (InpInitialTPPts > 0) were NOT exercised: this run had Initial TP 0 throughout, as
  the warning at 00:54:26.780 proves. The short-circuit argument says they CANNOT move, and I
  still refuse to score them on it. *** A PROOF IS NOT EVIDENCE. *** Same for A-3/F-3 (panel
  rendering - no panel capture in this log), A-4 (the BUY half), A-6 (TP removal), B-5/B-6
  (a NEW manual TP set at L2+), C-1/C-3/C-4 (restart with ownership live).

## ============================================================================
## GATE 4 EVIDENCE AUDIT - PART 2: THE D GROUP. b59, 5bda2d2f298801cd.
## 2026-12-01. Log tests/2026.11.30 111340.548.txt lines 190-328.
## RESULT: THE D GROUP IS GREEN. 9 further rows PASS. ZERO FINDINGS.
## ============================================================================

CONFIG: InpInitialTPPts = 300 (non-zero - the regression path), SL off, recovery 50 pts,
AvgTP 200 pts. Confirmed by the ABSENCE of the F-1 warning at every init (F-2 PASS) and by
the first write landing 300 pts from entry.

D-1 PASS. THE FIRST-WRITE / ARMING PATH, ON A CLEAN RUN:
  11:16:11.666  L1 SELL OPENED via button: 0.01 lots @ 1.08949
  11:16:11.666  EA L1 REGISTERED: ticket 1109817276 ... Exits apply next tick.
  11:16:13.844  Exits applied to ticket 1109817276: TP 1.08649 SL none
  2.18 SECONDS from registration to the write. Recomputed: 1.08949 - 0.00300 = 1.08649 EXACT.
  Money 300 pts * 0.01 lots * $1.00/pt-lot = $3.0000 vs log `projected at TP +3.00`. EXACT.
  CONTRAST WITH THE A-1 RUN (same build, Initial TP 0): there the first write came 3m54s
  later and only because the trader handed the EA a value. With an opinion the EA writes on
  the next tick. The two runs together show BOTH arming paths behaving correctly in b59.
  *** A FIRST ATTEMPT AT D-1 WAS DISCARDED, NOT SCORED. *** At 11:06 the EA restarted onto an
  already-open L1 (Jeff: "the chart got reopen"). ReconcileManualExits re-arms every ticket at
  init, so the first-write path was masked and no `Exits applied` line could appear - the TP
  already equalled the computed target, so EnforceExits correctly had nothing to write. Jeff
  read the missing line as a defect; it was the right behaviour on the wrong test. The row was
  re-run clean rather than argued.

D-2 PASS. ADOPTION AGAINST THE EA'S OWN COMPUTED VALUE (the pre-b58 right arm):
  11:30:07.898 [WARN] Manual TP 1.08550 ADOPTED (was 1.08649) - RISK: moved 99 pts farther
  11:30:19.871 [WARN] Manual TP 1.08500 ADOPTED (was 1.08550) - RISK: moved 50 pts farther
  Deltas recomputed: |1.08649-1.08550| = 99 (log 99); |1.08550-1.08500| = 50 (log 50). EXACT.
  THE `(was 1.08649)` IS THE WHOLE ROW: 1.08649 is the EA's OWN computed 300-pt target, so the
  comparison ran through `MathAbs(curTP - baseTP) > tol` with baseTP = compTP. That is the
  b58 path, reached because baseTPabsent is FALSE and the D21 disjunction collapses to its
  right arm exactly as the Gate 3 plan claimed. Both WARN with money-direction context per the
  observability rule. Second edit chained from the MANUAL value, so ownership transferred on
  the first adopt.

D-4 PASS (ABSENCE), ON THE NATURAL ARMING PATH. 11:16:13.844 (the EA's own write) to
  11:27:06, ~10m52s of live London-session ticks with the detector FULLY ARMED (the write
  called MarkExitsApplied, so HasAppliedExits is true and the gate is OPEN). Searched the
  window: ZERO ADOPTED, ZERO WARN, ZERO ERROR. The log's last line for eleven minutes was the
  EA's own write. THIS IS THE b2 DEFECT'S OWN TEST CASE AND IT HELD: curTP == baseTP ==
  1.08649, so the `MathAbs(curTP - baseTP) > tol` term is false and nothing is adopted. The
  silence also proves the EA is not REWRITING - one `Exits applied`, then nothing, which is
  the idempotence guard working. No TP churn, no oscillation.
  (An earlier D-4 PASS was recorded on the 11:06-11:09 restart-armed window. Both hold; this
  one is the clean-path version and is the one that counts.)

D-3 PASS. RELEASE + RE-ASSERT WITH InpInitialTPPts > 0:
  15:45:00.352  Recovery signal: M15 bar closed 1.09044 vs trigger 1.08999 (worst 1.08949+50)
  15:45:00.562  Recovery L2 OPENED: 0.03 lots SELL @ 1.09043
  15:45:00.562  Manual TP 1.08500 RELEASED - level add (L2) (computed target re-asserted)
  15:45:00.807  Exits applied to ticket 1109817276: TP 1.08820 SL none
  15:45:01.015  Exits applied to ticket 1111373790: TP 1.08820 SL none
  Trigger: 1.08949 + 50 pts = 1.08999 EXACT. Bar closed 45 pts past it.

*** THE ONE-POINT TIE - RESOLVED, AND IT IS NOT A FINDING. ***
My first recompute printed AvgTP 1.08819 against the log's 1.08820 and I flagged a mismatch.
IT WAS MY OWN FORMATTING, NOT THE EA. Exact decimal arithmetic:
  numerator = 0.01*1.08949 + 0.03*1.09043 = 0.0436078
  VWAP      = 0.0436078 / 0.04 = 1.090195   (exact, no remainder)
  AvgTP     = 1.090195 - 0.00200 = 1.088195 <- EXACTLY HALFWAY at the 5th decimal
A TIE. The result depends only on the rounding rule. MQL5 NormalizeDouble rounds half away
from zero -> 1.08820, which is what the log shows. My Python `%.5f` resolved the tie the other
way on the float representation.
THE MONEY LINE SETTLES IT INDEPENDENTLY: at 1.08820 the projection is
  0.01*(1.08949-1.08820) + 0.03*(1.09043-1.08820) = $7.9800, and the log reads +7.98.
Had the EA applied 1.08819 the projection would have been $8.02. TWO SEPARATE NUMBERS AGREE
ON 1.08820. *** LESSON RECORDED: ON A HALFWAY VALUE, PRINT EXACT DECIMALS BEFORE CALLING A
MISMATCH. A 1-point gap at the rounding boundary is a formatting artifact until exact
arithmetic says otherwise. ***

D-5 PASS (ABSENCE). No ADOPTED on or after the 15:45 release tick. The b25 g_lastAppliedTP
  discriminator held: both tickets carried the previous value for one pass and neither was
  re-read as a trader edit.

*** THE RESTARTS: NINE OF THEM, AND NOT A DEFECT. *** Jeff: "the EA is being reinstated every
now and then without me noticing". Census of the 11:16 -> 15:45 window: 10 init, 9 Deinit, and
EVERY SINGLE DEINIT IS `reason 3` = REASON_CHARTCHANGE (symbol or period changed). Each init
lands on a DIFFERENT timeframe than the one before: M1, M5, M5, H4, H4, H4, D1, D1, D1, H1.
That is the chart's period buttons being clicked, nothing else. ABSENT, verified by search:
reason 1 (REMOVE), reason 2 (RECOMPILE), any abnormal termination, and ANY `ERROR` line - 0
across the whole 4.5 hours. No action needed; the EA is behaving correctly. WORTH KNOWING
ANYWAY: a timeframe click is a full deinit/init cycle, which re-arms every ticket via
ReconcileManualExits - the exact masking that hid the b58 defect for a day and that invalidated
the first D-1 attempt above. Changing timeframe mid-test destroys first-write evidence.

AND THE RESTARTS DELIVERED THE C GROUP FREE:
C-1 PASS. All nine inits logged `Reconcile: manual TP 1.08500 ownership continues across
  restart (broker agrees)`, and the projection read `+4.49` every time. Recomputed: entry
  1.08949 -> manual 1.08500 = 449 pts * 0.01 lots = $4.4900. EXACT. *** THIS IS THE PROOF
  OWNERSHIP WAS REAL AND NOT JUST LOGGED: had the EA fallen back to its computed 300-pt
  target the projection would have read +3.00. The MANUAL value drove the money line, nine
  times across 4.5 hours. ***
C-3 PASS. The 15:45 release came after nine restarts and behaved identically to B-1 on a
  never-restarted sequence.
C-4 PASS (ABSENCE). No double-logging of ADOPTED/RELEASED for 1.08500 across any restart.
  Ownership was restored silently each time, released exactly once.

GATE 4 RUNNING TOTAL FOR b59: 18 rows PASS (A-1 A-2 A-5 B-1 B-2 B-3 B-4 C-1 C-2 C-3 C-4
D-1 D-2 D-3 D-4 D-5 F-1 F-2). ZERO FINDINGS ACROSS BOTH SESSIONS.

STILL OPEN - NOT CLAIMED, NOT INFERRED:
  A-3, F-3  panel rendering - no panel capture exists in any log. Needs a screenshot.
  A-4       the BUY half of E-3c. Every b59 run has been SELL.
  A-6       TP removal (set to 0) must NOT be adopted.
  A-7       the SL-side consequence. SL was OFF and the DD cap never armed in ANY b59 run:
            every `Structure:` line reads `at SL n/a`, every `Exits applied` reads `SL none`.
            The SL branch was never reached, so no b59 evidence speaks to it either way.
  B-5, B-6  a NEW manual TP set at L2+, then released at L3.
  E group   trailing / BE interaction - never enabled in a b59 run.
  G group   kill/restart-under-load.

## ============================================================================
## GATE 4 EVIDENCE AUDIT - PART 3: THE BUY SEQUENCE. b59, 5bda2d2f298801cd.
## 2026-12-01 23:26 -> 2026-12-02 13:27. Log lines 329-358.
## RESULT: A-4 PASS - THE SIGN BUG IS CONFIRMED DEAD ON THE BUY SIDE.
## 23 of 31 rows now PASS. ZERO FINDINGS across all three audit sessions.
## ============================================================================

CONFIG: InpInitialTPPts = 300, AvgTP 200, SL off, recovery 50 pts, BUY direction.
L1 entry 1.08621 (recovered from the trigger line 'worst entry 1.08621 - 50 pts'; BUY triggers
BELOW entry, and 1.08621 - 0.00050 = 1.08571 matches the logged trigger exactly).

*** THE A-4 CONFIGURATION HAD TO BE CORRECTED BEFORE THE TEST, AND THE ROW TEXT WAS WRONG. ***
The sealed row reads "as A-1, BUY direction" - i.e. InitialTP 0. READING THE CODE BEFORE
SENDING JEFF TO TRADE IT SHOWED THAT WOULD HAVE PROVED NOTHING: with baseTP <= 0.0 the
classifier takes the b58 absent-baseline INFO branch and NEVER REACHES the direction-dependent
comparison `dir * (candTP - baseTP) > tol` that A-4 exists to test. That line is reachable only
when baseTP > 0. Jeff was given InitialTP 300 instead. *** THIS IS THE "VERIFY SIGNATURES
BEFORE PLANNING AGAINST THEM" RULE PAYING OFF ON A MATRIX ROW RATHER THAN A LIBRARY CALL. ***

A-4 PASS. THE b57 SIGN FIX, CONFIRMED ON THE BUY SIDE FOR THE FIRST TIME:
  23:26:25.654 [INFO] Manual TP 1.08843 ADOPTED (was 1.08921) - propagating to all 1
                      position(s); releases on level add/close or trail-arm
  Recomputed: candTP - baseTP = 1.08843 - 1.08921 = -0.00078 (78 pts CLOSER to price).
  dir = +1 (BUY), so dir*(candTP-baseTP) = -0.00078 < tol -> THE RISK BRANCH STAYS SILENT and
  the INFO branch fires. NO POINT FIGURE IS PRINTED, which is the whole point: the pre-b57 code
  would have emitted a bogus six-digit delta here. Grepped the whole sequence for the bug
  signature `moved [0-9]{5,} pts` -> 0 HITS.
  WHY THIS WAS NEVER OBSERVED BEFORE: every prior live sequence was a SELL, the half that stays
  silent by construction. The b57 fix has been in the build since 2026-11-30 and this is its
  first direct evidence.

E-3c BUY HALF PASS - THE POSITIVE CONTROL, SAME SEQUENCE, OPPOSITE DIRECTION:
  23:27:16.412 [WARN] Manual TP 1.09229 ADOPTED (was 1.08843) - RISK: target moved 386 pts
                      farther from price
  Recomputed |1.09229 - 1.08843| = 386 pts EXACT. dir*(candTP-baseTP) = +0.00386 > tol -> WARN
  fires with a correct THREE-digit figure. The two edits together bracket the branch: one each
  side of the comparison, 51 seconds apart, same ticket, same direction. *** THIS IS THE
  STRONGEST FORM THE ROW COULD TAKE - a negative and a positive control in one sequence. ***

D-1 (BUY) PASS. `(was 1.08921)` proves the EA had already written its own target: entry
  1.08621 + 300 pts = 1.08921 EXACT. Reconcile `projected at TP +3.00` = 300 pts * 0.01 lots
  * $1.00/pt-lot = $3.0000 EXACT. The first-write path works in both directions.

D-3 (BUY) PASS. RELEASE + RE-ASSERT:
  10:06:17.111  Recovery signal: M15 bar closed 1.08521 vs trigger 1.08571 (worst 1.08621-50)
  10:06:17.372  Recovery L2 OPENED: 0.02 lots BUY @ 1.08531
  10:06:17.372  Manual TP 1.09229 RELEASED - level add (L2) (computed target re-asserted)
  10:06:17.858  Exits applied to ticket 1113975517: TP 1.08761 SL none
  10:06:18.106  Exits applied to ticket 1116518018: TP 1.08761 SL none
  VWAP = (0.01*1.08621 + 0.02*1.08531)/0.03 = 1.08561 EXACT (no remainder).
  BUY AvgTP = VWAP + 200 pts = 1.08761. Log applied 1.08761 to BOTH tickets. EXACT.
  Money: 0.01*(1.08761-1.08621) + 0.02*(1.08761-1.08531) = $6.0000 vs log +6.00. EXACT.
  NOTE THE SIGN: BUY adds 200 pts to VWAP where SELL subtracts. Both now evidenced.
  Lot ladder 0.01 -> 0.02 (RM_INCREMENTAL, step 0.01). The SELL runs used 0.01 -> 0.03;
  different because those sequences had a different increment in force. Both internally
  consistent with their own `Structure:` totals (0.03 here, 0.04 there).

D-5 (BUY) PASS (ABSENCE). No ADOPTED on the 10:06:17 release tick. Skip flag held.

B-5 PASS. A NEW MANUAL TP SET AT L2, VIA THE NORMAL ARMED PATH:
  10:07:27.090 [INFO] Manual TP 1.08695 ADOPTED (was 1.08761) - propagating to all 2
                      position(s); releases on level add/close or trail-arm
  baseTP = 1.08761 = THE EA'S OWN COMPUTED AvgTP, so this went through the armed path, NOT the
  D23 bypass - the flag had self-armed on the L2 write exactly as the Gate 3 trace predicted.
  Delta 66 pts CLOSER on a BUY -> INFO, consistent with A-4. Propagation count `2 position(s)`
  is correct at L2.

*** A LINE THAT LOOKS WRONG AND IS NOT - RECORDED SO IT IS NOT RE-INVESTIGATED LATER. ***
  10:07:27.297  Exits applied to ticket 1116518018: TP 1.08695      <- L2 ONLY
  The adoption says "propagating to all 2 position(s)" but only ONE `Exits applied` follows.
  CORRECT: Jeff made the hand edit ON L1, so L1 already carried 1.08695 and EnforceExits found
  wantTP == curTP there - the idempotence guard skipped it. L2 still held the computed 1.08761
  and needed the write. The propagation is to g_state.manualTP (the sequence-wide value); the
  per-ticket writes only touch tickets that actually differ.

CLOSE-OUT, AUDITED: both legs closed @ 1.08622.
  L1 (1.08622-1.08621) = 1 pt * 0.01 lots = $0.01
  L2 (1.08622-1.08531) = 91 pts * 0.02 lots = $1.82
  total $1.8300 vs log `floating PnL +1.83`. EXACT.
  Jeff closed deliberately: "the market is nearing my TP and I think it will take long to
  produce L3". Sound call - the manual TP at 1.08695 was 74 pts above the L2 entry while L3
  needed a 50-pt FURTHER adverse move, so the target would very likely have hit first.

*** B-6 MARKED PASS BY EQUIVALENCE - A JUDGEMENT CALL, FLAGGED AS SUCH. ***
Jeff asked directly: "do we need to prove item 6?" (the L3 release). NO, and the reason is
structural rather than convenient. `ReleaseManualExits` TAKES NO LEVEL-COUNT ARGUMENT: it reads
g_state.manualTP, logs RELEASED with the structural reason, zeroes it and sets
g_manualDetectSkipOnce. There is no L2-specific and no L3-specific branch. levelCount feeds
only the VWAP in ComputeTargets, and the VWAP arithmetic at 3 and 4 levels was ALREADY AUDITED
EXACT on 2026-12-01 (L3 1.08585 / $18.01, L4 1.08627 / $31.94).
THE SHARED PATH, NAMED: ReleaseManualExits -> ComputeTargets (AvgTP/VWAP branch) ->
EnforceExits per ticket. The release has now fired THREE times on b59 through that exact path:
  2026-12-01 02:00  SELL  L1->L2  released 1.08087 (bypass-adopted)
  2026-12-01 15:45  SELL  L1->L2  released 1.08500 (after 9 restarts)
  2026-12-02 10:06  BUY   L1->L2  released 1.09229
An L3 release would re-run proven code against arithmetic already verified at that depth.
RECORDED AS EQUIVALENCE, NOT AS DIRECT EVIDENCE, so Jeff can overrule it. If he wants B-6
direct it costs one sequence where the manual TP is set FARTHER than the L3 trigger.

GATE 4 RUNNING TOTAL FOR b59: 23 of 31 rows PASS.
  A-1 A-2 A-4 A-5 | B-1 B-2 B-3 B-4 B-5 B-6(equiv) | C-1 C-2 C-3 C-4
  D-1 D-2 D-3 D-4 D-5 | E-3c(BUY half) | F-1 F-2
ZERO FINDINGS ACROSS ALL THREE AUDIT SESSIONS.

STILL OPEN - 8 ROWS, NONE CLAIMED, NONE INFERRED:
  A-3, F-3  panel rendering. NO PANEL CAPTURE EXISTS IN ANY LOG. Needs a screenshot, which is
            the only evidence type that can settle it. Cheap and never done.
  A-6       TP removal (set to 0) MUST NOT be adopted. One edit on any live sequence.
  A-7       THE SL SIDE. *** NO b59 RUN HAS EVER EXECUTED THE SL BRANCH. *** Every Structure:
            line reads `at SL n/a`; every Exits applied reads `SL none`. SL was off and the DD
            cap never armed in ANY of the three sequences. b59 DID change what can reach that
            branch, so this is the one row that is both untested and touched by the delivery.
            NEEDS InpMaxDDPercent genuinely armed. RECOMMENDED FOR THE STRATEGY TESTER, not a
            live account - Jeff asked about the tester on 2026-12-02 and for THIS row it is
            the right tool: the cap can be tripped for free. (The tester CANNOT do the manual
            adoption rows at all - there is no mechanism for a trader TP edit there, since
            every modify originates from the EA or the harness.)
  E-1 E-2 E-3  trailing / BE interaction. NEVER ENABLED in any b59 run.
  G-1 G-2 G-3  kill / restart-under-load.
I AM NOT RECOMMENDING THE SEAL UNTIL A-7 IS OBSERVED. Everything else outstanding is either
cosmetic (A-3/F-3), a one-edit check (A-6), or a feature b59 did not touch (E/G group).

## ============================================================================
## A-7 EVIDENCE AUDIT - THE SL SIDE OF b59. 2026-12-02 13:48-13:50.
## XAUUSD.s, build b59 5bda2d2f298801cd. Log lines 359-382.
## RESULT: A-7 PASS. THE SL BRANCH HAS NOW EXECUTED UNDER b59.
## 24 of 31 R7 rows PASS. ZERO FINDINGS in four audit sessions.
## ============================================================================

*** THE ROW'S PREMISE, ESTABLISHED BY THE FIRST TWO LINES OF THE SEQUENCE. ***
  13:49:12.045  Structure: 1 level(s), 0.01 lots | projected at TP +3.00 | at SL -129.72
  13:49:12.276  Exits applied to ticket 1117635638: TP 3603.86 SL 3471.14
EVERY PRIOR b59 RUN READ `at SL n/a` AND `SL none`. Here the Structure line carries a REAL
money figure and the enforce pass WROTE a stop. With InpStopLossPts = 0, compSL is 0 and
manualSL is 0, so baseSL fell through to ddBC via the b53/D17 THIRD FALLBACK. The SL branch of
DetectManualExitEdits - the branch b59 changed reachability for and which had never once
executed - is now evidenced.

CONFIG AS RUN (NOT AS PLANNED - STATED, NOT GLOSSED):
  PLANNED  InpMaxDDUSD = 5.00, InpMaxDDPercent = 0, InpInitialTPPts = 0
  ACTUAL   percent cap only: 5.00% of balance 2596.44 -> $129.82. InitialTP 300.
  Recomputed: 2596.44 * 5.00 / 100 = 129.8220 -> $129.82 EXACT. EffectiveDDCap() took the
  pctCap branch (usdCap 0, so no MathMin) - CONSISTENT with :4528.
  *** JEFF'S ACTUAL RISK BOUND ON THAT TRADE WAS ~$130, NOT ~$5. *** The row passes regardless
  because the classification logic is scale-free, but the deviation is recorded rather than
  absorbed: a reader of this manifest must not infer the test was run at $5.

mpp DERIVED FROM THE LOG, NOT ASSUMED (the Gate 1 plan required this):
  boundary = vwap - travelPts*_Point + DD_OFFSET_PTS*_Point  (BUY, offset on the safe side)
  travelPts = (3600.86 - 3471.14)/0.01 + 10 = 12972 + 10 = 12982
  mpp = 129.82 / (12982 * 0.01) = $1.0000 per point per lot EXACT.
  CONFIRMS the recorded XAUUSD.s fact (constant tick value on a USD account) and the Gate 1
  prediction. The prediction was written down BEFORE the trade; it held.

THE $0.10 GAP IN `at SL -129.72` IS THE OFFSET, AND IT IS CORRECT BY DESIGN:
  loss at the boundary = 12972 pts * 0.01 lots * $1.00 = $129.7200 (log -129.72 EXACT)
  cap 129.82 - DD_OFFSET_PTS(10) * 0.01 * 1.00 = 129.82 - 0.10 = 129.72
  The stop fires JUST BEFORE the cap is reached rather than just after - precisely what b45
  built DD_OFFSET_PTS for. The projection is honest about the stop it will actually use.

*** A-7 PASS - THREE BRANCHES, WHERE THE PLAN SCRIPTED TWO. ***

 (1) TIGHTEN -> ADOPT.  13:49:53.183 [INFO]
     "Manual SL 3563.67 ADOPTED - 9253 pts TIGHTER than the drawdown boundary 3471.14, so it
      sits INSIDE the $129.82 cap (E9-R2-C D17: with Stop Loss (points) at 0 the boundary is
      the baseline). RELEASES at the next structural change (D16)."
     Recomputed |3563.67 - 3471.14| = 9253 pts EXACT.
     Loss at that stop: 3719 pts * 0.01 = $37.19, log "takes -37.19 USD" EXACT.
     *** THE EA NAMED THE ROW'S OWN PREMISE: "with Stop Loss (points) at 0 the boundary is the
     baseline". That is D17 stating itself in the log. ***
     Paired D20 line at 13:49:53.184 confirmed the cap is a CEILING not a floor, and called the
     cap "UNREACHABLE rather than under-enforced" - the correct characterisation.

 (2) WIDEN BUT STILL INSIDE THE CAP -> ADOPT, WITH A RISK WARN. 13:50:06.434 [WARN]
     "Manual SL 3542.09 ADOPTED (was 3563.67) - RISK: max loss widened ~21.58 USD (+2158 pts
      on 0.01 lots); more recovery levels can open before the stop (trader is responsible)."
     Recomputed |3563.67 - 3542.09| = 2158 pts EXACT; 2158 * 0.01 * $1.00 = $21.5800 EXACT.
     Loss at that stop: 5877 pts * 0.01 = $58.77, log -58.77 EXACT.
     *** THIS CASE WAS NOT IN MY TEST SCRIPT AND IT IS THE MOST INFORMATIVE OF THE THREE. ***
     A WIDENING WAS ADOPTED - correctly. D16-C refuses what is looser than the CAP, not what is
     looser than the previous MANUAL stop. The trader is allowed to give back ground they
     themselves took, inside the cap. AND THE EA STILL WARNED WITH THE MONEY DELTA, so the risk
     increase was ANNOUNCED without being BLOCKED. That is the observability rule and the D16-C
     rule doing different jobs on the same edit.

 (3) WIDEN BEYOND THE BOUNDARY -> REFUSE. 13:50:12.182 [WARN]
     "Manual SL 3381.72 REFUSED - it is LOOSER than the drawdown boundary 3471.14, so honouring
      it would breach the $129.82 cap (E9-R2 D16-C: the cap is sacred; a manual stop may only
      TIGHTEN inside it). Reverting. Tighten the stop, or raise the cap if more room is
      genuinely wanted."
     Verified looser on a BUY (3381.72 < 3471.14): TRUE. 8942 pts beyond the boundary.
     Had it been honoured: 21914 pts * 0.01 = $219.14 against a $129.82 cap - A BREACH OF
     $89.32. REFUSED, and the refusal names the cap, the boundary, the decision and the remedy.

 FINAL STATE PROVES THE REVERT: 13:50:12.387 Exits applied: TP 3603.86 SL 3542.09.
 The stop written is the last ADOPTED value. The REFUSED 3381.72 never reached the ticket.
 TP 3603.86 = 3600.86 + 300 pts, consistent with InitialTP 300 as actually run.

*** THE b52/D15 DEADBAND FIRED, UNPLANNED, AND IT IS THE DEFECT R2-A FIX. ***
  13:49:12.436  "DD boundary 3471.14 is within 64.9 pts of the stop already held (3471.14) -
                 HOLDING, no rewrite (E9-R2 D15: 0.50% of the remaining budget)."
  Recomputed: 0.50% of $129.82 = $0.6491; at 0.01 lots and $1.00/pt that is 64.9 pts EXACT.
  FIRST LIVE EVIDENCE OF THE DEADBAND. It HELD instead of rewriting - the exact behaviour whose
  absence produced 1123 `Exits applied` lines on one GBPJPY ticket and then EVICTED THE
  DIAGNOSTIC HISTORY THAT WOULD HAVE EXPLAINED IT.
  *** BUT THIS DOES NOT DISCHARGE THE R2-A VERIFICATION, AND MUST NOT BE READ AS DOING SO. ***
  On XAUUSD.s mpp is CONSTANT (USD account, USD-quoted), so the boundary had no reason to drift
  and the deadband was never actually stressed. The real test is a cross-quoted pair where the
  broker recomputes SYMBOL_TRADE_TICK_VALUE continuously. GBPJPY.s STILL OWES THAT RUN -
  Jeff chose "XAUUSD.s now, GBPJPY.s after" precisely so the two would not be confused.

ALSO IN THIS INIT, NOTED NOT INVESTIGATED:
  13:48:39.372 [WARN] "Reconcile: file claims 1 level(s) and the broker reads EMPTY, but 1
  ticket(s) #2080281507 have NO closing deal in history - MT5 has NOT confirmed they closed.
  The record is KEPT and NOTHING is written (E9-Q2 A-1). No cause is asserted. Record age 64 of
  90 days." That is the E9-Q2 orphan-record guard behaving as sealed, on a 64-day-old record
  from a different sequence. It asserted no cause and wrote nothing - correct. Out of scope for
  A-7; flagged so it is not mistaken for a new defect later.

R7 RUNNING TOTAL: 24 of 31 rows PASS. ZERO FINDINGS across four audit sessions.
  A-1 A-2 A-4 A-5 A-7 | B-1 B-2 B-3 B-4 B-5 B-6(equiv) | C-1 C-2 C-3 C-4
  D-1 D-2 D-3 D-4 D-5 | E-3c(BUY half) | F-1 F-2
STILL OPEN (7): A-3 A-6 E-1 E-2 E-3 F-3 G-1 G-2 G-3
  A-3/F-3  panel rendering - needs ONE SCREENSHOT. No log can settle it. Cheapest open row.
  A-6      TP removal (set to 0) must NOT be adopted. One edit on any live sequence.
  E group  trailing / BE interaction - never enabled in any b59 run.
  G group  kill / restart-under-load.
*** A-7 WAS THE ROW BLOCKING THE SEAL AND IT IS NOW OBSERVED AND RECORDED, WHICH IS WHAT THE
ROW ASKED FOR. *** Nothing outstanding is both untested and touched by the b59 delivery.
The seal remains Jeff's word to give.

SEPARATELY OWED, NOT AN R7 ROW: the GBPJPY.s deadband run (defect R2-A verification).

## ============================================================================
## *** GATE 6: E9-R7 SEALED. b59, 5bda2d2f298801cd, 6372 lines. ***
## Sealed 2026-12-02 on Jeff's explicit word: "seal then let's proceed with
## the next items". BUILD OF RECORD.
## ============================================================================

FINGERPRINT AT SEAL, VERIFIED BOTH SIDES IN THE SAME BREATH:
  repo   src/TRTM.mq5                              sha256_16 5bda2d2f298801cd
  live   D0E8209F.../MQL5/Experts/TRTM.mq5         sha256_16 5bda2d2f298801cd
  6372 lines, CR 6372 / LF 6372, 0 non-ASCII, build tag "b59", hygiene exit 0.
  REPO == RUNTIME. The seal is on a build that is actually deployed, not on a file.

WHAT WAS DELIVERED: LOCKED DECISION D23. Three code lines.
When the EA holds NO TP opinion at all (compTP == 0 AND no manual TP owned), the detector's
per-ticket freshness guard has nothing to protect, because there is no EA-written TP a trader
edit could be confused with. In that state ONLY, the guard is bypassed:
    if(!baseTPabsent && !HasAppliedExits(g_state.tickets[i]))
`!baseTPabsent &&` is PREPENDED, so whenever the EA has an opinion the condition is
BYTE-IDENTICAL to b58 and the regression surface cannot move. Plus the stale b58 warning text
and the build tag. +28 lines (28 comment, 3 code).

EVIDENCE AT SEAL: 24 of 31 R7 ROWS PASS. ZERO FINDINGS ACROSS FOUR AUDIT SESSIONS.
  A-1 A-2 A-4 A-5 A-7 | B-1 B-2 B-3 B-4 B-5 B-6(equiv) | C-1 C-2 C-3 C-4
  D-1 D-2 D-3 D-4 D-5 | E-3c(BUY half) | F-1 F-2

THE FOUR PIECES OF EVIDENCE THE SEAL ACTUALLY RESTS ON:
 1. A-1, 2026-12-01 00:55:33. `Manual TP 1.08462 ADOPTED` landed 3m54s BEFORE the first
    `Exits applied`. MarkExitsApplied had NOT run, so HasAppliedExits was false and the ticket
    was still behind lock 2. *** b58 COULD NOT HAVE PRODUCED THAT LINE. *** On the identical
    setup the day before it produced nothing at all. The ordering is the proof.
 2. D-4, 10m52s of live ticks with the detector FULLY ARMED and zero ADOPTED. The b2 defect's
    own test case. The short-circuit claim was that the InitialTP > 0 path cannot move; this is
    the evidence, not the argument.
 3. A-4, 2026-12-01 23:26/23:27. A negative AND a positive control 51 seconds apart on one
    ticket: 78 pts closer -> INFO silent; 386 pts farther -> WARN with a correct 3-digit figure.
    The b57 sign fix, confirmed on the BUY side for the first time.
 4. A-7, 2026-12-02 13:49/13:50. The SL branch EXECUTED under b59 for the first time (D17 live,
    `at SL -129.72`), and all THREE D16-C branches were observed - including a widen-inside-cap
    adoption that was not in my test script.

MY CONDITION FOR RECOMMENDING THE SEAL, AND WHY IT IS MET:
*** NOTHING OUTSTANDING IS BOTH UNTESTED AND TOUCHED BY THIS DELIVERY. *** A-7 was the last row
in that intersection and it is now observed and recorded, which is literally what the row asked
for. The seven open rows are: panel rendering (A-3/F-3 - needs a screenshot, no log can settle
it), one unexercised MUST-NOT (A-6), and two groups covering features b59 did not touch
(E = trailing/BE, G = kill). They are owed, but they are not b59 risk.

THINGS THIS SEAL DOES NOT COVER - RECORDED SO THEY ARE NOT LOST:
  - A-3, F-3  panel rendering. NO PANEL CAPTURE EXISTS IN ANY LOG, EVER. One screenshot.
  - A-6       a TP removal (set to 0) MUST NOT be adopted. One edit on any live sequence.
  - E-1 E-2 E-3   trailing / BE interaction with manual exits. Never enabled in a b59 run.
  - G-1 G-2 G-3   kill / restart-under-load.
  - R2-A      the b52/D15 deadband on a CROSS-QUOTED pair (GBPJPY.s). It fired on XAUUSD.s at
              13:49:12 and recomputed exact (64.9 pts = 0.50% of $129.82), but mpp is CONSTANT
              there so it was never stressed. THE REAL TEST IS STILL OWED. Not an R7 row.
  - R4        b54/D20: 18 of 23 rows never verified, outstanding since 2026-10-15. D-1 there is
              SAFETY-CRITICAL - with D6 gone, D16-C is the only barrier between a hand edit and
              a widened loss cap. A-7 has now exercised D16-C live, which is a partial comfort
              and NOT a substitute for R4's own rows.
  - STM v4.02 gaps 1, 2, 4 in Jeff's stated order.

LESSONS CARRIED OUT OF THIS CYCLE - the ones that cost something:
 1. *** WHEN A FIX TARGETS A GATE, TRACE WHAT ARMS THE GATE'S PRECONDITION, NOT JUST THE
    GATE. *** b58 opened the inner door and left the outer one bolted. That is now TWICE in
    this project (b52/C-8 was the first). It is the single most expensive recurring mistake
    here.
 2. THE BROKER JOURNAL OUTRANKS THE EA LOG when the question is whether an edit LANDED. The EA
    log can only show what the EA SAW. My first diagnosis (dead chart / broker rejection) was
    wrong and Jeff's journal paste disproved it in one message.
 3. READ THE CODE BEFORE SENDING A LIVE TRADE AT A MATRIX ROW. A-4 as sealed specified
    InitialTP 0, which cannot reach the branch it tests at all. Reading :2094 first caught it.
    Same rule that was written down after K-4, applied to a row instead of a library call.
 4. ON A HALFWAY VALUE, PRINT EXACT DECIMALS BEFORE CALLING A MISMATCH. I nearly raised a
    finding on 1.08819 vs 1.08820; the true value is 1.088195, a dead tie, and NormalizeDouble
    rounds half away from zero. The money line ($7.98 vs $8.02) settled it independently.
 5. A TIMEFRAME CLICK IS A FULL DEINIT/INIT CYCLE and re-arms every ticket via reconcile. It
    masked the b58 defect for a day and invalidated the first D-1 attempt. Nine of them in one
    afternoon, all REASON_CHARTCHANGE, all harmless - and all evidence-destroying if they land
    mid-test.
 6. I CONSISTENTLY UNDER-COUNT COMMENT VOLUME. Planned +17, delivered +28. b57 was +28-34
    planned, +60 delivered. Third build running. The code count has been right every time.

GATE 6 COMPLETE. E9-R7 CLOSED.

## ============================================================================
## DEPLOY-STATE AUDIT 2026-12-02, post-seal. ITEM 5 OF THE PENDING LIST
## RESOLVED - and it was overstated, not understated.
## ============================================================================

The pending list warned: "DEPLOY STATE UNVERIFIED: some instances may still be on b44, WHICH
HAS NO LOSS CAP. Only the EURUSD instance is confirmed on b56."
AUDITED by walking every terminal rather than trusting the note. *** NO b44 IS DEPLOYED
ANYWHERE. *** Full census, every TRTM*.ex5 on this machine:

  terminal                          build   .ex5 compiled        loss cap
  D0E8209F77C8CF37AD8BF550E51FF075  b59     2026-12-01 00:54     yes  <- LIVE, build of record
  55DBD2FC8CD1E66E27FFA0EC4DDFAAEB  b51     2026-10-06 14:27     yes  (cap landed b45)
  725B72F25E46C780EF59F57016D58156  ?       2026-07-30 01:11     PROBABLY NOT

The third has NO SIBLING .mq5, so its build tag cannot be read - only the compile date, which
PREDATES b45 and therefore predates the loss cap. JEFF CONFIRMED 2026-12-02: that terminal is
DORMANT / UNUSED, no chart runs TRTM there. Recorded as a known-stale artifact rather than a
live risk. *** IF IT IS EVER REATTACHED, RECOMPILE FIRST - it is a pre-cap build. ***
Item 5 is CLOSED.

TWO MORE PENDING ITEMS WERE ALREADY STALE WHEN RE-READ:
  ITEM 1 (R6 matrix rev 3 needs Jeff's re-seal) - MOOT. b57 shipped and R7 has superseded that
  scope twice over. Dropping it from the live list.
  ITEM 2 (R4/D-1: "with D6's blanket overwrite removed, D16-C is the sole barrier against a
  hand-widened cap") - PARTLY DISCHARGED BY A-7, which exercised exactly that barrier live on
  2026-12-02 13:50:12: a hand-widened stop was REFUSED, and the breach it would have caused
  recomputes to $89.32 over a $129.82 cap. THAT IS REAL COMFORT ON THE SAFETY CONCERN AND IT IS
  NOT A SUBSTITUTE for R4's own 23 rows, 18 of which remain unverified since 2026-10-15.

*** LESSON, AND IT IS A PROCESS ONE: A PENDING LIST ROTS. *** Three of six items were stale or
wrong on re-reading, in both directions - one overstated a risk, two had been overtaken by
work. The deploy entry was the dangerous kind: it would have had a future session hunting a
capless b44 that does not exist, while the genuinely unreadable artifact (725B72F2, no .mq5)
was not named at all. RECONCILE THE PENDING LIST AGAINST THE DISK, NOT AGAINST ITS OWN MEMORY.

## ============================================================================
## NEXT ITEM OWED BY JEFF: THE SL + BE + TRAILING TESTER RUN.
## Spec written 2026-12-02: docs/TESTER_SPEC_2026-12-02_sl_be_trail.md
## ============================================================================

Jeff's own sequencing decision (2026-11-30, verbatim): "lets address 1 and 2 first then another
tester logs for SL, BE, Trail then 1 sell sequence. Then we'll take a look at Gap 1, 2, 4" -
and the note recorded that GAP 2 CANNOT BE PROPERLY ALIGNED WITHOUT IT. Steps 1 and 2 are now
done (b57/b58/b59 shipped and sealed; R4's D-1 partly discharged via A-7), so this run is next
and it is work only Jeff can do.

*** TRAILING AND BE HAVE NEVER BEEN ENABLED IN ANY b59 RUN. NOT ONCE. *** Every sequence to
date had InpEnableBE = false and InpEnableTrailing = false, so a third of the exit engine has
no evidence behind it on the sealed build.

ONE correctly-configured run discharges FOUR debts: R7 E-1/E-2/E-3, R4 D-1, b53's owed C-3 E-1
(a manual SL tighter than the BE floor must be ADOPTED and the message must name the FLOOR, not
the boundary), and STM U-1..U-4.

THE CONSTRAINT THE SPEC IS BUILT AROUND, taken from ValidateInputs :5890-5899 rather than from
memory: trailing arms at InpBEOffsetPts + InpTrailDistPts points of profit. IF THAT SUM >= THE
TP, THE BROKER TP FILLS FIRST AND TRAILING NEVER ARMS - the EA warns twice at init, once
against Avg TP and once against Initial TP. A run that emits either warning is VOID, and that
is the single most likely way to waste the session. The spec therefore states the ordering that
must hold: BE trigger < trail activation < TP, and (BE trigger - BE offset) > broker stops
level, with the arithmetic for every number.

DELIBERATE CHOICE IN THE SPEC, FLAGGED TO JEFF AS A CHOICE: InpBETriggerPts 600 with activation
also 600 makes both engines reach threshold on the SAME tick (BE arms first in code order,
:1639 before :1685, then the ratchet takes the BE price as its floor). Offered 400 as the
separated alternative. The expected log differs, so Jeff must say which he used.

ALSO IN THE SPEC: InpStopLossPts = 1500, NON-ZERO ON PURPOSE. A-7 tested the
InpStopLossPts = 0 path where the DD boundary IS the baseline; this tests the OTHER path, where
a configured stop is in charge and D20 says the boundary takes the SL only when TIGHTER. They
are different rows and the distinction is why R4 is still open.

HONEST CAVEAT CARRIED INTO THE SPEC: the Strategy Tester HAS NO POSITION DIALOG, so a trader SL
edit may not be possible there at all (visual mode allows dragging the SL line on some builds
and not others). If dragging fails, sequence 1 (the engines, untouched) runs in the tester and
sequence 2 (the hand edits) must run LIVE on 0.01 lots. The hand-edit rows cannot be faked -
in the tester every PositionModify originates from the EA or the harness, which is the same
reason the tester could not settle A-7.

## ============================================================================
## SL + BE + TRAILING VERIFICATION. 2026-12-02 23:21 (tester) + 23:51 and
## 2026-12-03 00:03-00:06 (live XAUUSD.s). Build b59 5bda2d2f298801cd.
## RESULT: THE EXIT ENGINE'S THIRD LIMB IS NOW EVIDENCED. ZERO FINDINGS.
## R7 27 of 31 PASS. R4 D-1 and b53's OWED C-3 E-1 BOTH DISCHARGED.
## ============================================================================

*** WHAT WAS OWED AND IS NOW PAID. *** Trailing and BE had NEVER been enabled in any b59 run.
A third of the exit engine had no evidence behind it on the sealed build. Three runs settled it:
  RUN 1  2026-12-02 23:21  TESTER, XAUUSD, 31 sequences, 1084 lines. THE ENGINES.
  RUN 2  2026-12-02 23:51  LIVE, XAUUSD.s SELL. First hand SL edit + BE + trail. 60/30 config.
  RUN 3  2026-12-03 00:03  LIVE, XAUUSD.s SELL. 150/50 config. THE BE-FLOOR RE-OWN.

## ---------------------------------------------------------------------------
## RUN 1 - THE TESTER. 31 sequences, every number recomputed.
## ---------------------------------------------------------------------------
Deposit 10000.00, M15, 2026.06.22->07.10. Cap 10000.00*5/100 = $500.00 EXACT.
Levels reached: 20x L1, 10x L2, 1x L3. All 31 closed cleanly.

RUN VALIDITY - the spec said a geometry warning VOIDS the run:
  'Trail activation sits at/beyond Avg TP'     ABSENT
  'Trail activation sits at/beyond Initial TP' ABSENT
  'BE geometry ... < broker minimum'           ABSENT
  stops level at init 20 pts; clearance 400-200 = 200 pts. Ordering 400 < 600 < 2000 < 3000.
  THE RUN IS VALID.

RECOMPUTED, ZERO MISMATCHES:
  20 BE events: bePx = avg +/- (200 + costCover) -> 0 formula errors; avg == live VWAP on all
    20; trigger range 450..1446 pts, never below InpBETriggerPts 400.
  17 trailing activations: 665..1446 pts from live VWAP, none below the 600 threshold
    (InpBEOffsetPts 200 + InpTrailDistPts 400). First ratchet EXACTLY 400 pts behind
    activation price on 17 of 17.
  53 D20 'takes N USD against the $X cap' lines: money = (SL - liveVWAP)/_Point * dir *
    liveLots * $1.00 -> EXACT TO THE CENT ON ALL 53.
  6 consecutive ratchet steps: min 101 pts vs InpMinTrailStepPts 100. Zero backward moves.
  'TP removed' 28 'TP none' lines + 29 'tp: 0.00' modifies, ZERO TP re-sets after arming.
  'recovery gated' ZERO recovery opens after any of the 17 activations.
  R7 E-1 absence: searched all 1084 lines for an adoption while trailingActive - ABSENT.

UNPLANNED AND GOOD: line 594 retcode 10018 'market closed' -> retry in 5s -> 'Exit
modification recovered after 1 failure(s)', ticket later stopped out at the intended price.
THE RETRY LADDER WORKS. Also 'SL re-anchored: L1 -> L2' fired 5x (boundaries following the
structure when a level closes) - not a specced row, free evidence.

DEVIATIONS FROM THE SPEC - STATED, NOT GLOSSED:
  1. MODEL WAS 'OHLC bar states, OnTick on the bar begin only'. THE SPEC REQUIRED 'Every tick
     based on real ticks'. Consequence: only 6 ratchet steps across 17 activations - at one
     tick per M15 bar the ratchet cannot be sampled finely. THE STEPS THAT OCCURRED ARE
     CORRECT; THE RATCHET IS UNDER-SAMPLED, NOT WRONG.
  2. InpRecoveryIntervalPts 500, spec said 1000 -> 11 sequences reached L2+. Not harmful (it
     gave free multi-level VWAP evidence) but adverse gaps measured 547..894 pts against a
     500 trigger: bar-open entry overshoots by up to 394 pts. Expected in OHLC mode.
  3. InpEnableTier3 = TRUE, spec said all tiers false. It never fired (InpTier3MinLots 0.02
     vs 0.01 entries) so the evidence is uncontaminated, but it was meant to be off.
  4. Symbol XAUUSD, not XAUUSD.s.

*** TWO ERRORS OF MINE IN THIS AUDIT, RECORDED BECAUSE THE LESSON IS REUSABLE. ***
My first pass reported 7 money mismatches; my second reported 18 plus 2 VWAP gaps. ALL WERE
MY BUG, NOT THE EA'S.
  PASS 1 used the L1 entry as the money basis on multi-level sequences instead of the
  lot-weighted VWAP. Also reported '0 recovery opens' because I grepped 'RECOVERY L' while the
  EA logs 'Recovery fast path: L2 REGISTERED'.
  PASS 2 fixed the basis but NEVER CLOSED TICKETS. When L1 stopped out while L2 ran on, I kept
  averaging a dead fill. The EA was right and said so: 'Structure: 1 level(s), 0.02 lots'.
  *** VWAP IS OVER LIVE TICKETS ONLY. A sequence SHRINKS as levels close, and the money basis
  shrinks with it. *** Tracked properly: ZERO discrepancies across all four checks.
LESSON: when a recomputation disagrees with the EA on EVERY instance of a class, suspect the
recomputation's model of state, not the EA's arithmetic. A systematic gap is a modelling bug;
a lone gap is a finding.

## ---------------------------------------------------------------------------
## RUN 2 - LIVE SELL, 23:51. Config 60/30. ONE WALL HIT.
## ---------------------------------------------------------------------------
XAUUSD.s SELL 0.01 lots, avg 3646.88. Cap 5.00% of 2599.74 = 129.9870 -> $129.99 EXACT.
Config read back out of the Structure line rather than trusted: TP 6.00/(0.01*1.00) = 600 pts
-> InpInitialTPPts 600; SL 4.00/(0.01*1.00) = 400 pts -> InpStopLossPts 400.

R4 D-1 PASS. 'Manual SL 3650.82 ADOPTED (was 3650.88) - tighter'. The 'was' value IS the
configured stop: 3646.88 + 400 pts = 3650.88 EXACT. Edit 6 pts tighter; on a SELL tighter =
LOWER and 3650.82 < 3650.88. Money (3650.82-3646.88)/0.01*(-1)*0.01 = -3.9400 -> log -3.94.
*** D20's SELL LEG EXECUTED FOR THE FIRST TIME: boundary 3776.77 sits ABOVE on a SELL, so
3776.77 > 3650.82 means tighter and it was KEPT. That is the ':' branch of looserThanCap at
:2128, previously unevidenced - A-7 had only exercised the 'dir > 0' leg. ***

R7 E-2 (SL side) PASS. 'Manual SL 3650.82 superseded - BE floor owns the stop from here (a
TIGHTER manual edit can re-own it, M6-1)' - THE :1647 LINE, never seen in any log before. It
names the BE FLOOR, not the DD boundary: the provenance rule holds. BE floor 3646.88 - 30 pts
= 3646.58 EXACT; trigger 77 pts >= 60; money +0.30 EXACT.

*** FINDING 1 - MY CONFIG ERROR, AND THE EA CAUGHT IT BEFORE THE TRADE. ***
  [WARN] BE geometry: Trigger 60 - Offset 30 = 30 pts < broker minimum 50 pts. Every BE stop
  will be born UNPLACEABLE and deferred ... the stop is NOT broker-held (not kill-proof).
Stops level sampled at 50 pts that evening. I had recommended 60/30 WITH THE CLEARANCE CHECK
AS A FOOTNOTE RATHER THAN A PRECONDITION, having myself recorded that this broker's stops
level is dynamic (20-100 observed on XAUUSD.s). Confirmed downstream: 'EnforceExits: SL inside
broker min stop distance 0.50 - deferred, retrying each tick'. THE BE FLOOR NEVER REACHED THE
BROKER, which is why no 'Exits applied' line sits between BE arming and trailing activation.
LESSON: A DYNAMIC BROKER VALUE IS A PRECONDITION TO CHECK AT INIT, NOT A CAVEAT TO MENTION.
The facts ledger already said the value varies; I quoted the ledger and then ignored it.

FINDING 2 RAISED THEN WITHDRAWN - I misread the code. I flagged ratchet steps of 16 and 12 pts
against InpMinTrailStepPts 20. Reading :1739-1742: the gate compares the candidate against
floorSL and on a too-small advance sets sl = floorSL - IT HOLDS, it does not suppress the
write. floorSL derives from brokerSL, which was STALE because the BE stop was never placed.
The small steps are a CONSEQUENCE OF FINDING 1, not a second defect.
LESSON: READ THE GATE BEFORE NAMING ITS INTENT. 'Min step' sounded like a write-suppression
threshold; it is a hold-at-floor rule. Same class of error as K-4.

## ---------------------------------------------------------------------------
## RUN 3 - LIVE SELL, 00:03-00:06. Config 150/50. *** THE OWED ROW. ***
## ---------------------------------------------------------------------------
XAUUSD.s SELL 0.01 lots, avg 3651.72. Cap $129.61 (balance drifting: 129.82 -> 129.99 ->
129.61 across the three runs; each recomputed at its own line).
CONFIG CONFIRMED FROM PRICE, NOT FROM THE INPUTS PANEL:
  baseline 'Exits applied: TP 3645.72 SL 3655.72'
  SL = 3651.72 + 400 pts = 3655.72 EXACT -> InpStopLossPts 400
  TP = 3651.72 - 600 pts = 3645.72 EXACT -> InpInitialTPPts 600
  BE line says '- 50 pts offset' -> InpBEOffsetPts 50; trigger fired at 348 pts >= 150.
*** NO 'BE geometry:' WARNING. Clearance 150 - 50 = 100 pts > the 50-pt stops level.
FINDING 1 IS CLEARED. ***

*** b53 C-3 / E-1 PASS - THE BE-FLOOR RE-OWN. OWED SINCE b53. ***
  00:05:19.737  BE TRIGGERED @ 3648.24: SL -> 3651.22   (floor = 3651.72 - 50 pts, EXACT)
  00:05:19.946  Exits applied to ticket 1120531663: TP 3645.72 SL 3651.22
                ^^^ THE LINE MISSING IN RUN 2. The floor is BROKER-HELD, kill-proof.
  00:05:59.248  Manual SL 3650.57 ADOPTED (was 3651.22) - tighter
THE PROVENANCE TEST, WHICH IS THE ENTIRE POINT OF THE ROW:
  the 'was' value 3651.22 == the BE FLOOR          TRUE
  the 'was' value 3651.22 == the DD boundary 3781.23  FALSE
*** THE MESSAGE NAMED THE FLOOR, NOT THE BOUNDARY. M6-1's parenthetical claim - 'a TIGHTER
manual edit can re-own it' - IS NOW EVIDENCED. No D18-class provenance defect: the label was
produced by COMPARING VALUES, not by reading a flag that may be stale. ***
  tighter on a SELL: 3650.57 < 3651.22, 65 pts. Money +1.1500 -> log +1.15 EXACT.

UNSCRIPTED AND INFORMATIVE: a SECOND re-own 3.2s later.
  00:06:02.485  Manual SL 3650.32 ADOPTED (was 3650.57) - tighter
The 'was' is the PREVIOUS MANUAL STOP, not the superseded floor. THAT IS THE CORRECT BASELINE:
once a manual stop owns the exit, the next edit is compared against IT. The provenance label
tracked the whole handover chain floor -> manual -> manual. Money +1.4000 -> log +1.40 EXACT.

*** R7 E-2 (SL side) PASS AGAIN, AND THE ORDERING IS THE PROOF. ***
  00:06:30.988 [WARN] Manual SL 3650.32 RELEASED - trailing armed (structure changed: the
               enabled engines re-assert the stop). NOTE: b24 used to persist a manual SL
               across level adds; E9-R2 D16 retired that ...
  00:06:30.989 [INFO] TRAILING ACTIVATED @ 3647.24
THE TRIGGER IS NAMED 'trailing armed', NOT 'level add' - precisely what the row asked for, and
it fired ONE MILLISECOND BEFORE trailing took the stop. A manual stop is surrendered BEFORE
the engine writes. Severity WARN is right: the trader loses their edit, which is risk-relevant.

TRAILING PASS. Activation 448 pts >= 100 (offset 50 + dist 50). First ratchet 3647.24 + 50 pts
= 3647.74 EXACT, money +3.9800 -> log +3.98. *** THE RATCHET IS A DISTINCT VALUE FROM THE BE
FLOOR THIS TIME (3647.74 vs 3651.22). In run 2 both landed on 3646.58 and the geometry could
only be confirmed by arithmetic; now it stands alone. *** 'TP none' verified against the prior
'TP 3645.72'. Closed at 3647.74 with ZERO slippage: +$3.98, a win.

FIVE MONEY LINES, ALL EXACT TO THE CENT (mpp = $1.00/pt/lot confirmed five ways in one
sequence): baseline -4.0000/-4.00, floor +0.5000/+0.50, re-own +1.1500/+1.15, re-own2
+1.4000/+1.40, ratchet +3.9800/+3.98.

ABSENCE CHECKS RUN 3: no BE-geometry warning, no min-stop-distance deferral, no SL ever LOOSER
than the boundary (all four D20 lines say TIGHTER), no REFUSED line, no recovery after
trailing, no trail-geometry init warning.

## ---------------------------------------------------------------------------
## DISPOSITION
## ---------------------------------------------------------------------------
R7 COUNTED OFF THE TABLE ITSELF, 31 rows: 22 PASS + 3 PASS-SL (E-1/E-2/E-3) = 25 passing,
5 OPEN (A-3 A-6 G-1 G-2 G-3), 1 REGR (F-3). *** I FIRST WROTE '27 of 31' HERE AND IN THE
MATRIX HEADER. IT WAS WRONG - I counted from my running tally instead of the table. Then I
wrote an arithmetic excuse ('27 + 6 = 33 because...') for a discrepancy that was simply my
own miscount. COUNT THE TABLE, AND WHEN A TOTAL DOES NOT RECONCILE, SUSPECT THE TALLY
BEFORE INVENTING A REASON. Same class as the pending-list rot recorded 2026-12-02. ***
DISCHARGED BEYOND R7: R4 D-1 (manual stop inside the computed stop, three times), b53's owed
C-3 E-1 (the re-own), the b59 BE-broker-held question, and STM U-1..U-4's evidence need.

*** HONESTY NOTE ON THE E GROUP - DO NOT LET A LATER READER OVERCLAIM THIS. ***
The sealed E rows are written for the **TP** detector with InitialTP 0 ('Set TP by hand').
What these three runs evidenced is the **SL** side with InitialTP 600. The shared machinery is
the same - `!g_state.trailingActive` guards BOTH detector branches (:2056 TP, :2062 SL) and
ReleaseManualExits is one function with one trigger string - so the engine-side claims (BE
arming, trail arming, release-on-arm, the gate on adoption while trailing) are settled. BUT
THE TP-SPECIFIC HALF OF E-1 AND E-3 (a hand-set TP while trailing is armed; a hand-set TP
while BE is applied) WAS NOT EXERCISED. Recorded as PASS-SL with the TP half named, rather
than a blanket PASS. One live sequence with InitialTP 0 + trailing armed + a TP edit would
close it; it is cheap and it is not done.

STILL OPEN (5 OPEN + 1 REGR): A-3 / F-3 (panel rendering - needs ONE screenshot, no log can settle it),
A-6 (a TP removal to 0 must NOT be adopted - one live edit), G-1/G-2/G-3 (kill / restart under
load). None of these is touched by the SL/BE/trail work.

STILL OWED, NOT AN R7 ROW: the b52/D15 deadband on a CROSS-QUOTED pair (GBPJPY.s) for defect
R2-A. It fired on XAUUSD.s at 13:49:12 and recomputed exact, but mpp is CONSTANT there so it
was never stressed. Jeff's own sequencing: 'XAUUSD.s now, GBPJPY.s after'.

R4 remains open on its own 23 rows (18 unverified since 2026-10-15). D-1 is now evidenced
three times over; THAT IS NOT A SUBSTITUTE FOR THE OTHER 17.

GAP 2 OF STM v4.02 CAN NOW BE ALIGNED - the evidence it was waiting on exists. Jeff's stated
order governs (gaps 1, 2, 4); my recommendation was 2 -> 4 -> 1.

## ============================================================================
## *** E9-R7 COMPLETE: 31 OF 31 ROWS PASS. ZERO FINDINGS IN SIX AUDIT SESSIONS. ***
## 2026-12-03 00:14-00:45, live XAUUSD.s, build b59 5bda2d2f298801cd.
## Six rows closed in one session: A-3 F-3 A-6 G-1 G-3 G-2.
## ============================================================================

A-3 PASS (panel, manual TP). BUY L1 0.01 @ 3645.43. Panel TP row read `3655.97 [MANUAL]`.
Recomputed 3655.97 = 3645.43 + 1054 pts; projection 1054 * 0.01 * $1.00 = $10.5400 -> panel
+10.54 EXACT. THE CONTROL IS WHAT MAKES IT EVIDENCE: the same chart one minute earlier showed
TP 3651.43 with NO tag (computed value, 3645.43 + 600 pts, projection +6.00 exact). The
[MANUAL] suffix appears only when g_state.manualTP > 0.0 (:5320).

F-3 PASS (panel, no target). BUY L1 0.01 @ 3646.05, InpInitialTPPts 0. Panel TP row read
`none [Initial TP off]`. ALL THREE CONDITIONS AT :5321 HELD: !flat, InpInitialTPPts == 0,
levelCount == 1. Proj row read `n/a / -4.00` - THE TP LEG IS n/a, NOT +0.00; a zero there
would have been a lie. SL 3642.05 = entry - 400 pts, proj -4.0000 EXACT. Boundary 3516.34 =
$129.7100 = cap 129.81 - $0.10 offset.
  *** MY ERROR, AND IT COST A SEQUENCE: I told Jeff to confirm InpInitialTPPts was 0 but did
  not make it the BLOCKING step it needed to be. His first attempt ran at 600 (provable from
  the panel: the computed TP was exactly 600 pts from entry), so it took the `tp > 0.0` branch
  and rendered the real target - correct behaviour, wrong configuration for the row. ***
  TOGETHER WITH A-3 AND AN EARLIER FLAT PANEL (TP row `-`), ALL THREE STATES b57 DISAMBIGUATED
  ARE NOW CAPTURED: flat -> `-`, no-target -> `none [Initial TP off]`, manual -> `<v> [MANUAL]`.

A-6 PASS (MUST-NOT: a TP removal is never adopted).
  00:24:42.935 Manual TP 3652.91 ADOPTED - no EA target was active (D21/D23 path)
  00:25:28.940 [WARN] Manual TP REMOVAL on ticket 1120616644 - reverted to 3652.91 (removals
               are never adopted; deliberate no-TP belongs in config)
  00:25:29.147 Exits applied to ticket 1120616644: TP 3652.91 SL 3642.05
AN ADOPTED REMOVAL WOULD MEAN TP -> 0 ON THE TICKET. Instead the enforce pass 207 ms later
WROTE BACK 3652.91 - the exact value adopted 46.005 s earlier (3646.05 + 686 pts, projection
+6.86 EXACT). ABSENCE CONFIRMED in the window: no second ADOPTED, no RELEASED, no TP 0 / TP
none write. The SL leg was UNTOUCHED (3642.05 = entry - 400 pts, unchanged) - the removal
touched the TP path only, no collateral rewrite. SEVERITY WARN IS CORRECT (the trader's intent
was overridden) AND THE MESSAGE STATES THE REMEDY, not just the refusal.

G-1 PASS + G-3 PASS (hard kill, ownership restore, schema).
  00:29:22.906 Instance lock re-asserted (own chart - recovery after an unclean shutdown that
               left this chart's own lock behind...)
*** THAT LINE IS THE PROOF THE KILL WAS GENUINELY HARD. *** It renders only when the previous
process died without releasing its lock; a graceful close releases first. The facts ledger
warns that Task Manager "End task" is graceful and makes kill evidence INVALID - Jeff used
`taskkill /F /IM terminal64.exe` and avoided it.
  00:29:22.911 State persistence self-test: PASS            <- G-3
  00:29:22.911 Reconcile: manual TP 3652.91 ownership continues across restart (broker agrees)
  00:29:22.912 Structure: 1 level(s), 0.01 lots | projected at TP +6.86 | at SL n/a
OWNERSHIP WAS NOT MERELY RESTORED, IT WAS VERIFIED AGAINST THE BROKER ("broker agrees").
State file on disk confirmed independently: schema 5, manualTP 3652.91, lastAppliedTP 3652.91,
lastAppliedSL 3642.05, tickets [1120616644], levelCount 1, direction 1. G-3's requirement
(schema stays v5, no new persisted field) HOLDS.

*** NEW EMPIRICAL FACT, AND IT HAS A MONEY CONSEQUENCE. RECORD IT IN THE LEDGER. ***
A HARD KILL DETACHES THE EA, AND ON RE-ATTACH THE INPUTS FALL BACK TO SOURCE DEFAULTS.
Observed 2026-12-03 00:29:22: after `taskkill /F`, the EA came back with InpEnableDDClose =
false (the source default) while a live position still carried the boundary SL 3642.05 it had
placed. The EA CAUGHT IT and said so correctly:
  [WARN] Drawdown Auto Close is now DISABLED but 1 position(s) still carry the boundary SL
  3642.05 that it placed. Those stops REMAIN at the broker and still protect the sequence -
  removing a stop is the one unsafe direction - but the EA NO LONGER MANAGES OR RE-DERIVES
  them... (E9-R1 C-9)
WHY IT MATTERS BEYOND THE TEST: after an unclean shutdown, an EA managing a live multi-level
sequence returns with the loss cap OFF. The existing boundary stop survives at the broker, so
the position is not unprotected - but NOTHING RE-DERIVES IT AS LEVELS OPEN OR CLOSE. On a
sequence that then adds levels, the stop is sized against a structure that no longer exists.
THE LEDGER ALREADY RECORDED the related trap ("MT5 Inputs Reset restores ALL defaults - it has
reverted risk settings mid-test"); THE TRIGGER HERE IS A KILL, NOT THE RESET BUTTON, so it is
a distinct fact. MITIGATION: keep a .set preset and LOAD IT IMMEDIATELY on re-attach. Jeff had
no preset at 00:29 and we correctly STOPPED rather than re-type a dozen inputs (including
InpEntryLotSize) by hand at 00:40 next to a live position. He saved
Common/Templates/trtm_r7_killtest.set, and the 00:42 restart proves it works.

G-2 PASS (manual TP owned -> hard kill -> restart -> L2 -> correct release). SELL 0.01 @
3639.66, manual TP 3616.95 adopted 00:40:53.
  KILL-RESTART HALF, 00:42:10: unclean-shutdown lock line again (hard kill confirmed);
  `manual TP 3616.95 ownership continues across restart (broker agrees)`; projection +22.71
  recomputed as 2271 pts * 0.01 * $1.00 = $22.7100 EXACT; dir=SELL levels=1 intact.
  *** THE PRESET HELD, AND THE LOG PROVES IT THREE WAYS: the `Initial Trade Profit is 0 (OFF)`
  WARN is present (InitialTP still 0), it names `Recovery Avg TP (200 pts)` (AvgTP held), and
  `Drawdown Auto Close ARMED: cap $129.55` (DDClose still true). Contrast 00:29:22 where DD
  came back FALSE on defaults. ***
  THE RELEASE, 00:45:00.651:
    [WARN] Manual TP 3616.95 RELEASED - level add (L2) (structure changed: computed target
           re-asserted)
  *** THE TRIGGER IS NAMED 'level add (L2)', NOT 'trailing armed'. *** Correct provenance: it
  names WHICH structural change released the target. A MANUAL TP SURVIVED A HARD KILL, WAS
  RESTORED AND BROKER-VERIFIED, THEN RELEASED CORRECTLY AT THE NEXT LEVEL ADD. That is the
  entire row and it is now evidenced.
  EVERY NUMBER RECOMPUTED:
    trigger   3639.66 + 200 pts = 3641.66 EXACT; bar close 3641.77 >= trigger; fill 3641.79
              (2 pts slip). InpBarCloseEntry=true honoured - the signal names the M15 close.
    L2 lot    RM_INCREMENTAL 0.01 step: 0.01 + 0.01 = 0.02 EXACT.
    VWAP      (0.01*3639.66 + 0.02*3641.79)/0.03 = 109.2324/0.03 = 3641.08
    AvgTP     SELL = VWAP - 200 pts = 3639.08 -> log TP 3639.08 on BOTH tickets EXACT.
              The manual 3616.95 is GONE from both. "computed target re-asserted", literally.
    proj TP   200 pts * 0.03 lots * $1.00 = $6.0000 -> log +6.00 EXACT.
    proj SL   boundary 3684.16: (3684.16-3641.08)/0.01 * 0.03 = $129.2400 -> log -129.24 EXACT.
  ABSENCE: no 'trailing armed' trigger, no re-adoption after release, no SL looser than the
  boundary, zero ERROR.

*** A ONE-CENT CHECK FAILED AND THE RESOLUTION IS A REUSABLE LESSON. ***
My audit asserted the SL projection should be cap - DD_OFFSET money = 129.55 - (10 pts * 0.03
lots * $1.00 = $0.30) = $129.25. The log said -129.24. Worked forward the way
DDBoundaryPrice() does: travelPts = 129.55/(1.00*0.03) = 4318.3333... (NOT an integer), solved
= 3641.08 + 43.183333 = 3684.263333, b = solved - 0.10 = 3684.163333, NormalizeDouble to 2
digits -> 3684.16 (log MATCHES). Loss at the ROUNDED boundary = 4308 pts * 0.03 = $129.2400.
NOT A FINDING: I compared an IDEALISED offset against a boundary that is normalised to the
symbol's 2 digits, and the EA projects from the price IT WILL ACTUALLY PLACE. The $0.01 falls
on the SAFE side (129.24 < 129.25 < cap 129.55).
LESSON: RECOMPUTE FROM THE PRICE THE EA WILL ACTUALLY PLACE, NOT FROM THE IDEAL GEOMETRY.
Same class as the 1.088195 NormalizeDouble tie on 2026-12-01.

*** BONUS EVIDENCE: THE D15 DEADBAND SCALES WITH LOTS, CORRECTLY. ***
Same cap $129.55, two firings: `within 64.8 pts` at 0.01 lots (00:42:10) and `within 21.6 pts`
at 0.03 lots (00:45:01). 64.8/3 = 21.6 EXACTLY. 0.50% of $129.55 = $0.6478; at 0.03 lots that
is 21.6 pts. THE MONEY DEADBAND IS CONSTANT AND ITS POINT WIDTH SHRINKS AS LOTS GROW - correct,
because the budget is MONEY, not distance. (Still does not discharge R2-A: mpp is constant on
XAUUSD.s so the boundary never drifted. GBPJPY.s still owes that run.)

## ---------------------------------------------------------------------------
## E9-R7 FINAL DISPOSITION
## ---------------------------------------------------------------------------
31 OF 31 ROWS PASS. ZERO FINDINGS ACROSS SIX AUDIT SESSIONS (2026-12-01 x3, 2026-12-02 x2,
2026-12-03 x1). Build of record b59 5bda2d2f298801cd, 6372 lines, sealed at Gate 6 on
2026-12-02, repo == live runtime verified again at the start of this session.

CAVEAT CARRIED FORWARD, DO NOT LET IT BE LOST: E-1/E-2/E-3 are PASS-SL. The rows are written
for the TP detector with InitialTP 0 ("Set TP by hand"); what was evidenced is the SL side at
InitialTP 600. E-2's gap is closed by code (ReleaseManualExits is ONE function with ONE trigger
string - and G-2 has now ALSO exercised it on the TP path via 'level add (L2)', so E-2 is
effectively complete). E-1 and E-3 remain equivalence-only on the TP half: the
!g_state.trailingActive guard is one term at TWO call sites (:2056 TP, :2062 SL), and "same
guard, two call sites" is NOT "same branch" under this project's equivalence rule. ONE live
sequence - InitialTP 0, trailing armed, then a hand TP edit - closes it. Cheap, not done.

STILL OWED, OUTSIDE R7:
  - R2-A: the b52/D15 deadband on a CROSS-QUOTED pair (GBPJPY.s). Fired four times on
    XAUUSD.s now and recomputed exact every time, but mpp is CONSTANT there so it was never
    stressed. Jeff's own order: "XAUUSD.s now, GBPJPY.s after".
  - R4: 18 of 23 rows unverified since 2026-10-15. D-1 is now evidenced FOUR times across
    three sessions; THAT IS NOT A SUBSTITUTE for the other 17.
  - E9-R1 permanently-open rows C-4, D-4, E-3.
  - The E-1/E-3 TP half named above.

NEXT: STM v4.02 new features (Jeff, 2026-12-03: "tomorrow we'll work on with the new STM
features we want to add"). GAP 2 CAN NOW BE ALIGNED - the SL/BE/trail evidence it was waiting
on exists. Jeff's stated gap order governs (1, 2, 4); my recommendation was 2 -> 4 -> 1.
NOTE: new features re-enter the pipeline at GATE 1 (locked decisions), not at code.

## ============================================================================
## *** GATE 1 SEALED 2026-12-04: STM MOBILE TRADE PICKUP (feature MMT-2). ***
## Jeff's word: "Gate 1 sealed". Build of record still b59 5bda2d2f298801cd,
## UNCHANGED. No code written. Next: Gate 2 (scenario matrix).
## ============================================================================

FEATURE INTENT, JEFF VERBATIM (2026-12-03/04):
  "What I want TRTM to adopt is STM's flexibility in adopting manually open trades. But
  anything on TRTM's current configuration should still be applied."
  "just make sure it will synch perfectly on DD Reduction scenarios"
STM's semantics, established from Jeff directly rather than from the log:
  "STM does not check spacing before absorbing it as a respective level. It's concern is the
  next level it will manage. so even if let's say STM Opens L4 based on its config, if the user
  opens another one before STM's 200 point interval STM still recognize it as L5 then wait for
  another 200 before it opens L6."
  -> The basket is EVERY untagged position on the symbol. Spacing governs only what STM
     OPENS, never what it ABSORBS. Confirmed absorbed-at-user-lot from Jeff's panel:
     Pos Cnt 3 / Open Lots 0.30 / Entry Lot 0.01 (incremental from 0.01 would give 0.06).

## ---------------------------------------------------------------------------
## THE SEVEN LOCKED DECISIONS
## ---------------------------------------------------------------------------
D1  Absorb into a LIVE sequence through the EXISTING AdoptUntrackedLevel (:3454), not a new
    function and NOT by widening AdoptPosition. AdoptPosition stays flat-only: it opens with
    StateReset (:849-851) and carries b52's exit-classification fix, so it is left untouched.
D2  *** JEFF'S CHOICE (Option A). *** Absorbed lots do NOT re-base the ladder.
    baseLot + (levelN-1)*InpIncrementStep continues to govern what the EA OPENS next.
    AdoptUntrackedLevel never writes g_state.baseLot -> Option A holds with ZERO new code.
D3  *** JEFF'S CHOICE. *** The absorbed trade takes maxLvl + 1 (the existing L-2/L-3 path at
    :3476). It can therefore NEVER become the Tier 3 slice target or the SL anchor.
    Rejected alternative: ordering by entry price, which would renumber later levels and
    shift anchor ordering mid-sequence.
D4  *** JEFF'S CHOICE. *** Absorb at the USER'S lot size, unresized, and log a WARN naming
    BOTH the actual lot and what the ladder would have computed for that level. Matches STM.
    Rejected: silent absorb (divergence invisible when auditing); and a fat-finger refusal
    gate (new gate = new rows, and no evidence yet that it is needed).
D5  Counter-direction is NOT absorbed. Already sealed as E9-P5 at :3482 - "a counter-direction
    position is not a level of this sequence". A hedge is not a level.
D6  Exits RELEASE on absorb, via the existing ReleaseManualExits("level add (LN)") at :3504.
    This is the exact line G-2 evidenced live on 2026-12-03 00:45:00.651.
D7  The DD boundary RE-DERIVES on absorb, via the existing AnnounceDDBoundary at :3505 (D4).

## ---------------------------------------------------------------------------
## *** TWO CORRECTIONS I OWE THE RECORD. BOTH WERE MINE. ***
## ---------------------------------------------------------------------------
CORRECTION 1 - I OVERSTATED CONSTRAINT 1 AND NEARLY SIZED THE FEATURE WRONG.
I told Jeff absorbing into a live sequence was "a NEW PATH, not a tweak" and that the current
path was "structurally incapable". THAT WAS WRONG. AdoptUntrackedLevel (:3454) is precisely
the append function I claimed we would have to write, and its own header calls it "the ONE
place a ticket enters a LIVE sequence". It ALREADY does all of:
    appends to tickets[]/levels[]            :3501-3503
    leaves baseLot untouched (= Option A)    (no write anywhere in the function)
    ReleaseManualExits("level add (LN)")     :3504
    AnnounceDDBoundary -> D4 re-derive       :3505
    StateSave                                :3506
    TRTM_MAX_LEVELS guard                    :3459
    counter-direction refusal (E9-P5)        :3482
    duplicate level -> adopt + WARN (L-1)    :3492
WHAT I HAD MISSED: the caller gate at :3440 requires POSITION_MAGIC == g_magic. A mobile trade
is magic 0, so it is filtered out BEFORE it ever reaches the append. *** THE BLOCKER IS ONE
MAGIC CHECK, NOT A MISSING ARCHITECTURE. *** The change is a ROUTING change at :1227-1236,
where a magic-0 mid-sequence trade currently hits UNMANAGED MANUAL TRADE.
LESSON: I named a path "structurally incapable" after reading the ADOPTION path and never
searching for an APPEND path. Same class as Finding 2 of the 60/30 run (READ THE GATE BEFORE
NAMING ITS INTENT) - here, FIND THE FUNCTION BEFORE DECLARING IT ABSENT.

CORRECTION 2 - THE RECOVERY TRIGGER IS NOT MEASURED FROM THE ABSORBED TRADE.
I listed as a proposed decision that "the next recovery level is measured from the ABSORBED
trade". ComputeRecoveryTrigger (:2954) measures from `worst` - the WORST SURVIVING ENTRY
(:2971-2976) - then NextLadderPrice off that. For an ADVERSE mobile trade the two coincide.
FOR A MOBILE TRADE OPENED IN PROFIT, `worst` DOES NOT MOVE AND THE TRIGGER STAYS PUT. That is
correct (the ladder tracks the deepest exposure, not the newest fill) but it is NOT what I
said. Also noted: gateTime tracks the NEWEST open time, so an absorbed trade does correctly
reset the no-retroactive gate.

## ---------------------------------------------------------------------------
## DD REDUCTION SYNCHRONISATION - JEFF'S EXPLICIT REQUIREMENT. ANSWERED.
## ---------------------------------------------------------------------------
Jeff: "just make sure it will synch perfectly on DD Reduction scenarios."
ANSWER: LOTS AND ENTRIES ARE READ LIVE AT EVERY TIER, NEVER FROM baseLot.
  :1877  (Tier 3 K-4 note) "Volumes and entries are still read live, so TP/PL arithmetic
         stays correct."
  :4641  "Lots are read CURRENT, so a Tier 3 partial slice is reflected the moment it lands."
So a 0.10 absorbed trade is sliced against its REAL 0.10. baseLot governs only what the
ladder OPENS next (D2). The money basis is live VWAP over live tickets, which is the rule the
2026-12-02 tester audit cost me two passes to learn.

THE K-4 TIE-IN, WHICH IS WHY JEFF WAS RIGHT TO RAISE THIS:
:1845-1856 still reads "K-4 PARKED, NOT FIXED HERE (2026-08-19)". A Tier 3 slice BLANKS the
surviving anchor's _lN_ comment, because MT5 shows a position's comment as that of the LAST
order to touch it and CTrade CANNOT comment a close (PositionClosePartial's third parameter is
a ulong DEVIATION; the implementation never sets m_request.comment). Fixing it needs a
hand-built MqlTradeRequest + OrderSend - a SECOND close path, which sealed E4 X-4 deliberately
avoided.
*** THE CONTAINMENT COVERS THE ABSORBED CASE TOO, AND THIS IS THE KEY FINDING OF THE HUNT. ***
An unparseable/absent level is assigned maxLvl + 1, NEVER 0, at BOTH sites:
    :3476  AdoptUntrackedLevel  "never 0, so it can never seize the anchor"
    :3563  RebuildLiveMap       "a level-0 position would become the anchor"
FormBasketGroup picks the LOWEST level as anchor. An absorbed mobile trade carries NO tag at
all - the same class as K-4's blanked tag - so it lands in the same containment and can never
seize the Tier 3 slice target or the SL anchor. THAT IS WHY D3 (maxLvl+1) IS NOT MERELY
CONVENIENT: IT IS THE SAFETY PROPERTY.

## ---------------------------------------------------------------------------
## THE ONE GENUINELY NEW EXPOSURE THIS FEATURE CREATES
## ---------------------------------------------------------------------------
*** ABSORBED LEVELS HAVE ONE WITNESS; TAGGED LEVELS HAVE TWO. ***
ParseTag (:802) is used ONLY to find an L1 to adopt - 5 parse sites (938, 974, 1031, 1216) and
there is NO BuildTag function anywhere. Once a ticket is in g_state.tickets[] the comment is
never read again to maintain the grid: levels come from g_state.levels[], loaded from the
STATE FILE at :705. So level identity already survives a blanked comment - that is the good
news, and it is what makes this feature cheap.
BUT: a mobile trade has NO comment (the MT5 mobile app has no comment field - the stated
premise of the whole untagged path at :959-1000). A tagged level can be re-derived from its
tag OR the state file. AN ABSORBED LEVEL EXISTS ONLY IN THE STATE FILE. If that file is lost
or corrupted while absorbed levels are live, reconcile cannot distinguish an absorbed L5 from
a stranger's manual trade. NOT A BLOCKER - RebuildLiveMap already handles untagged-with-our-
magic via maxLvl+1 - but it is a single point of failure that tagged levels do not have, and
it MUST become Gate 2 rows (restart with absorbed levels live; state file corrupted).

## ---------------------------------------------------------------------------
## NOT CLAIMED AS SETTLED - THESE BECOME GATE 2 ROWS, NOT BLOCKERS
## ---------------------------------------------------------------------------
1. Tier 3's gates have NEVER seen a lot the ladder did not compute: InpTier3MinLots (:184,
   default 0.02) and the "slice always leaves >= 1 unit alive" floor anchorVol >= 2.0 * unit
   (:3362). An absorbed 0.10 passes both trivially; an absorbed 0.01 may not. UNEXERCISED.
2. Restart with absorbed levels live - the single-witness exposure above.
3. A mobile trade opened IN PROFIT - trigger geometry per Correction 2. UNEXERCISED.
4. TRTM_MAX_LEVELS (64, :210, "a hard array bound, not a trading limit") is guarded at :3459
   and in RebuildLiveMap, but unlimited absorption moves toward it in a way the ladder never
   did. No new ceiling needed; worth one row.

## ---------------------------------------------------------------------------
## THE SITE THAT CHANGES - FOR GATE 3, NOT NOW
## ---------------------------------------------------------------------------
:1227-1236 currently DETECTS exactly the case this feature wants and REFUSES it:
    else if(InpManageMobileTrades && PositionGetInteger(POSITION_MAGIC) == 0)
      { ... "UNMANAGED MANUAL TRADE: ticket %I64u present during an active sequence ...
             It is NOT managed and will NOT be auto-adopted." ... }
Its own comment states the premise the feature overturns: "Untagged mode's premise: every
manual trade on this symbol belongs to TRTM. One that appears mid-sequence is unmanaged."
NO CODE WRITTEN. CLAUDE.md forbids code before a confirmed plan, a plan before a sealed
matrix, and a matrix before locked decisions. Gate 1 is sealed; Gate 2 is next.

## ---------------------------------------------------------------------------
## BACKUP OF THE SEALED VERSION - JEFF'S NEW STANDING REQUEST, NOW IN PLACE
## ---------------------------------------------------------------------------
Jeff (2026-12-04): "from now on can we keep a back-up copy of our last sealed version? so as
we can roll back if anything bad happens"
DONE, commit c1650bf, pushed to origin/main. baselines/TRTM_b59_5bda2d2f298801cd.mq5 is a
cmp-verified byte-identical copy of the sealed build. Two independent rollback routes, both
verified to produce the sealed bytes:
    cp baselines/TRTM_b59_5bda2d2f298801cd.mq5 src/TRTM.mq5
    git checkout sealed-b59 -- src/TRTM.mq5
The file copy does not depend on .gitattributes; the tag route does. That redundancy is the
point of keeping both.

*** AN .mq5 HAS TWO SHAs. RECORD THIS SO IT IS NEVER RE-DERIVED. ***
    b59 working tree (CRLF, 6372 CRs) : 5bda2d2f298801cd   <- MT5 compiles THIS; the seal sha
    b59 git blob     (LF,   0 CRs)    : a91f1077491a455d
git stores *.mq5 LF-normalized and .gitattributes pins "*.mq5 text eol=crlf", so checkout
restores CRLF. `git show <ref>:src/TRTM.mq5 | sha256sum` pipes the RAW BLOB and prints the LF
sha - THAT MISMATCH IS NOT CORRUPTION. I hit it live on 2026-12-04: my first sealed-b59 tag
appeared to point at the wrong bytes (a91f1077) and I nearly reported a corrupt seal. git diff
and git status were both clean, which was the tell. Store/restore round-trip verified to
return 5bda2d2f298801cd; a checkout into a scratch work-tree is cmp-identical to the baseline.
ALSO CORRECTED: the tag now points at 4334718, the commit that INTRODUCES the b59 source, not
at the later seal-record commit b716115. All b59-era commits carry the same blob, so the
earlier tag was not wrong about content - but the tag should name the build's own commit.
IF .gitattributes EVER LOSES THAT eol=crlf LINE, the git route silently starts emitting LF and
stops matching the sealed sha. The file-copy route does not depend on it.
NOTE ON STATE.md ITSELF: it is MIXED line endings (9208 lines, 1442 CRs as of this append),
not uniformly CRLF as an earlier note implied. The tail block is uniformly CRLF and ends CRLF,
so appends use CRLF. Not normalising a 677 KB record file as a side effect of an append.

## ---------------------------------------------------------------------------
## STILL OWED, UNCHANGED BY THIS WORK
## ---------------------------------------------------------------------------
  - R2-A: the b52/D15 deadband on a CROSS-QUOTED pair (GBPJPY.s).
  - R4: 18 of 23 rows unverified since 2026-10-15.
  - E9-R1 permanently-open rows C-4, D-4, E-3.
  - The E-1/E-3 TP half (one live sequence: InitialTP 0 + trailing armed + a hand TP edit).
  - STM v4.02 gaps 1, 2, 4 in Jeff's stated order. THIS FEATURE IS THE PICKUP WORK; the
    numbered gaps remain separate.

## ============================================================================
## *** GATE 1 SEALED 2026-12-04: MULTI-LEVEL ENTRY STACK (feature STACK-1). ***
## A SECOND, SEPARATE FEATURE - NOT part of MMT-2. Same end state (a multi-level
## sequence from one action), different code site, different failure modes.
## Build of record b59 5bda2d2f298801cd UNCHANGED. No code written.
## ============================================================================

FEATURE INTENT, JEFF VERBATIM (2026-12-04):
  "can we also add an option in the EA itself to place multiple levels on 1 go? for example,
  I can decide how many levels will be opened when I press Buy or Sell. If I input for example
  3 then when I press Buy or Sell it will Open L1, L2, L3 with the same lot as the initial lot
  entry. basically I'm trying to replicate what the mobile adoption can do in the UI in MT5"

CONFIG IN THE SCREENSHOT THAT DROVE THE QUESTIONS (panel, XAUUSD.sc, TRTM b59):
  Magic 725639 | Risk mode Fixed 0.05 | L1 lot 0.05 | Recovery ON - Def-Incr +0.02 /2
  Interval 500 pts - max | DD Reduce T1 150pts + T2 1.0% + T3 200pts | FLAT
  *** NOTE the magic is 725639 here, NOT the 715358 of the XAUUSD.s killtest preset, and the
  symbol is XAUUSD.sc not XAUUSD.s. Different chart/symbol - do not conflate the two when
  reading evidence. ***

## ---------------------------------------------------------------------------
## WHY THIS IS A SEPARATE FEATURE FROM MMT-2, AND WHY THAT IS GOOD NEWS
## ---------------------------------------------------------------------------
Jeff framed it as replicating mobile adoption in the MT5 UI. The END STATE is the same
(a multi-level sequence opened in one action), but the MECHANISM is the opposite:
  MMT-2  absorbs EXTERNAL magic-0 UNTAGGED positions the EA did not open.
  STACK-1 opens the EA's OWN positions, carrying g_magic and real _lN_ tags.
*** CONSEQUENCE: STACK-1 DOES NOT INHERIT MMT-2's SINGLE-WITNESS EXPOSURE. *** Stack levels
have TWO witnesses (their _lN_ tag AND the state file), exactly like any EA-opened recovery
level, so the "absorbed levels exist only in the state file" risk recorded for MMT-2 does not
apply here. Reconcile can rebuild a stack from tags alone.

## ---------------------------------------------------------------------------
## THE FOUR LOCKED DECISIONS (ALL FOUR ARE JEFF'S EXPLICIT CHOICES)
## ---------------------------------------------------------------------------
S1  *** LOTS: ALL LEVELS AT THE L1 ENTRY LOT. *** A stack of 3 at Entry Lot 0.05 opens
    0.05 / 0.05 / 0.05, NOT the ladder's 0.05 / 0.07 / 0.09. This is what Jeff asked for
    verbatim ("with the same lot as the initial lot entry"). It DIVERGES from the recovery
    ladder by design - see the non-decreasing check below, which is why it is safe.
S2  *** SPACING: NONE. ALL LEVELS AT MARKET. *** All N fill immediately at the current price;
    no interval test, no pending orders. This mirrors STM's absorb semantics as Jeff
    described them ("STM does not check spacing before absorbing it as a respective level").
    Rejected: interval-spaced pending orders - a materially bigger feature that collides with
    the sealed P7 rule (one entry path at a time; CountOwnPendingOrders() > 0 refuses a
    market entry at :5651 and again at ExecuteMarketEntry).
S3  *** PARTIAL FILL: KEEP WHAT FILLED, LOG ERROR, MANAGE WHAT OPENED. *** If L1-L2 fill and
    L3 fails, the sequence continues as a 2-level sequence and the ERROR names which level
    failed. NO ROLLBACK (never auto-close a filled position to undo a stack) and NO RETRY -
    consistent with the sealed E7 rule already in ExecuteMarketEntry: "no retry, re-arm to
    try again". The EA opens the missing level later on its own recovery trigger.
S4  *** CONTROL: AN EA INPUT, NOT A PANEL CONTROL. *** One new input (working name
    InpEntryStackLevels, default 1 = today's behaviour exactly). Applies to every BUY/SELL
    press. Rejected: a panel stepper (new persisted panel state, more rows, and the panel is
    already dense) and input+panel override (largest surface for least gain).
    *** S4 HAS A SAFETY RATIONALE BEYOND SIMPLICITY: an input PERSISTS IN A .set PRESET.
    The 2026-12-03 kill-detach fact proved a hard kill detaches the EA and the inputs fall
    back to SOURCE DEFAULTS on re-attach. A default of 1 means a post-kill re-attach degrades
    to single-level entry - the SAFE direction. Panel state would have needed its own
    persistence and its own kill row. ***

## ---------------------------------------------------------------------------
## VERIFIED AGAINST THE CODE BEFORE SEALING - THE S1 INTERACTION
## ---------------------------------------------------------------------------
THE QUESTION S1 RAISES: does a flat-lot stack corrupt the ladder or trip Guard C?
ANSWER: NO, ON BOTH COUNTS, AND THE REASONS ARE DIFFERENT.

(a) baseLot is NOT disturbed by the stack.
    RegisterButtonL1 (:5700-ish) sets g_state.baseLot = PositionGetDouble(POSITION_VOLUME)
    for the FIRST ticket only. AdoptUntrackedLevel - which is how L2/L3 of the stack would
    register - NEVER writes baseLot (verified: no assignment anywhere in that function).
    So baseLot stays 0.05, which is exactly MMT-2's D2/Option A property reused here.

(b) Guard C does not fire on Jeff's config, and would not be violated anyway.
    EntryLotRecoveryConsistent returns true immediately unless InpRecoveryMultMode ==
    RM_FIXED. The screenshot shows DEFERRED_INCREMENTAL, so the guard is inert.
    ITS INTENT still matters: it exists so "recovery levels could never be non-decreasing".
    RECOMPUTED FOR THE SCREENSHOT'S CONFIG (Def-Incr, base 0.05, step +0.02, deferred /2):
      ComputeLevelLot(4) = base + floor((4-1)/2) * step = 0.05 + 1 * 0.02 = 0.07
      ComputeLevelLot(5) = 0.05 + floor(4/2) * 0.02     = 0.05 + 2 * 0.02 = 0.09
    Stack L1-L3 = 0.05 each, then L4 = 0.07, L5 = 0.09. NON-DECREASING. Guard C's intent is
    satisfied even though the guard itself never runs.
    *** NOT GENERALISED: this is verified for Def-Incr. RM_MARTINGALE multiplies baseLot and
    RM_MANUAL indexes a multiplier list; neither was checked against a flat stack. Those are
    GATE 2 ROWS. A stack under RM_FIXED is the one case where Guard C ACTIVELY fires, and it
    compares the ENTRY lot against InpFixedRecoveryLot - unchanged by stacking, but it must
    be evidenced, not assumed. ***

## ---------------------------------------------------------------------------
## THE SITE THAT CHANGES - FOR GATE 3, NOT NOW
## ---------------------------------------------------------------------------
ExecuteMarketEntry (:5700-ish) today:
  - re-checks levelCount and CountOwnPendingOrders at CONFIRM time (E2/E6)
  - builds the comment HARD-CODED as "<sym>_l1_<dir>" - this is the ONLY place in the
    codebase that WRITES a tag (there is no BuildTag function; ParseTag only reads)
  - one PositionOpen, retcode gate, then FindUntrackedOurL1 -> RegisterButtonL1
  - on an asynchronous-fill broker it logs INFO and lets the flat-state watcher register
A stack version loops N times, tagging _l1_ / _l2_ / _l3_, registering the first via
RegisterButtonL1 and the rest via AdoptUntrackedLevel (which assigns maxLvl+1 anyway).
HandleEntryClick's two-click ARM/CONFIRM gate (ARM_WINDOW_MS, 10s) and Guards A/B/C are
reused UNCHANGED - a stack must not bypass the confirm step.

## ---------------------------------------------------------------------------
## NOT CLAIMED AS SETTLED - GATE 2 ROWS, NOT BLOCKERS
## ---------------------------------------------------------------------------
1. A flat stack under RM_MARTINGALE and RM_MANUAL (b above). UNVERIFIED.
2. A stack under RM_FIXED, where Guard C actively fires. UNVERIFIED.
3. ASYNCHRONOUS FILL MID-STACK - the subtlest row. ExecuteMarketEntry already handles an
   async L1 by deferring to the flat-state watcher. With a stack, L1 may still be
   unregistered when the L2 send fires, so levelCount is 0 and the code's own re-check
   ("sequence live at confirm time") no longer describes reality. MUST be specced.
4. Guard B (EntrySLRealizable) is re-checked at the EXECUTION price for L1. Whether it is
   re-checked per level, and what happens if it passes for L1 but fails for L3.
5. Stack size vs TRTM_MAX_LEVELS (64) and vs InpMaxLevels, if one exists.
6. Partial-fill ERROR wording and the resulting LogStructure line (S3).
7. Interaction with the DD boundary: AnnounceDDBoundary fires per level add, so a stack of 3
   announces 3 times in rapid succession. Noise, correctness, or both.

## ---------------------------------------------------------------------------
## DISPOSITION - TWO FEATURES NOW AT GATE 1 SEALED
## ---------------------------------------------------------------------------
  MMT-2   STM mobile trade pickup      Gate 1 SEALED 2026-12-04 (7 decisions)
  STACK-1 Multi-level entry stack      Gate 1 SEALED 2026-12-04 (4 decisions)
They share the absorb-into-a-live-sequence machinery (AdoptUntrackedLevel) and should share
one Gate 2 matrix section for the rows that overlap, but they are DISTINCT features with
distinct risk: MMT-2 absorbs untagged external trades (single witness); STACK-1 opens tagged
EA-owned ones (two witnesses). Do not let a later reader merge them.
NO CODE. Gate 2 (sealed scenario matrix) is next for both.

## ============================================================================
## *** GATE 2 SEALED 2026-12-04: docs/E10_MATRIX.md, 54 ROWS, 0 PASS. ***
## Jeff's word: "confirmed and sealed. we continue tomorrow for the rest".
## SESSION END. Build of record b59 5bda2d2f298801cd UNCHANGED. NO CODE WRITTEN.
## ============================================================================

THE MATRIX. docs/E10_MATRIX.md, 161 lines, 0 non-ASCII. COUNTED OFF THE TABLE ITSELF at
seal time with a regex over the row markers, not from a running tally:
    A 9 | B 6 | C 4 | D 4 | E 7 | F 11 | G 7 | H 6  =  54 rows, 0 PASS, 54 OPEN
  (I count programmatically now because on 2026-12-02 I miscounted the R7 matrix, then
   wrote an arithmetic justification for the discrepancy instead of recounting. The
   lesson stands: COUNT THE TABLE, AND WHEN A TOTAL DOES NOT RECONCILE, SUSPECT THE
   TALLY BEFORE INVENTING A REASON.)
OWNERSHIP:  MMT-2 owns A B C D E (30 rows). STACK-1 owns F G (18). Shared H (6).
NINE MUST-NOT ROWS are listed together at the foot of the matrix so none is skipped:
A-2 A-6 A-7 A-8 A-9 B-5 C-2 E-2 G-2. Each must be proven by SEARCHING the evidence for
the event and stating the line range searched.

## ---------------------------------------------------------------------------
## WHAT THE MATRIX DELIBERATELY REFUSES TO ASSUME
## ---------------------------------------------------------------------------
Five rows are marked UNVERIFIED rather than carried as settled, because Gate 1's lot
arithmetic was recomputed ONLY for the config in Jeff's screenshot (Def-Incr +0.02 /2,
base 0.05 -> L4 0.07, L5 0.09, non-decreasing):
    F-5  a flat stack under RM_MARTINGALE   (multiplies baseLot)
    F-6  a flat stack under RM_MANUAL       (indexes a multiplier list BY LEVEL, and a
                                             stack skips entries 2-3 of that list)
    F-7  a flat stack under RM_FIXED        (the ONE mode where Guard C actively fires)
    E-3  Tier 3 InpTier3MinLots against an absorbed lot the ladder never computed
    E-4  Tier 3's anchorVol >= 2.0 * unit floor, same reason
GENERALISING THE DEF-INCR RESULT TO THE OTHER FOUR MODES WOULD HAVE BEEN EXACTLY THE
EQUIVALENCE ERROR THIS PROJECT ALREADY PAID FOR (E-1/E-3: "same guard, two call sites"
is not "the same branch").

## ---------------------------------------------------------------------------
## G-4 - THE SHARPEST ROW, AND IT NARROWED ONCE I READ THE CODE
## ---------------------------------------------------------------------------
I had told Jeff async-fill-mid-stack "needs specifying". Having read it, the RECOVERY
PATH ALREADY EXISTS and the gap is narrower than I implied:
    L1 async   -> CheckOwnPendingFillWhenFlat -> FindUntrackedOurL1 (:4347)
                  which filters `lvl != 1` (:4355) - it finds ONLY L1, by design.
    L2/L3 async-> WatchUntrackedLevels (:3518) -> AdoptUntrackedLevel (any level)
THE ACTUAL GAP: WatchUntrackedLevels returns immediately at :3520 when levelCount == 0.
So in the window where L1 has not yet registered, a stack's L2/L3 are OPEN BUT
UNTRACKED - not lost (L1 registers on a later tick, then the watcher sweeps them up),
but UNMANAGED in between. G-4 must BOUND that window; G-5 must prove the handoff.
LESSON REPEATED FROM THIS SESSION: find the function before declaring the gap.

## ---------------------------------------------------------------------------
## C-2 EXISTS BECAUSE I WAS WRONG, AND THE ROW PROVES THE CORRECTION
## ---------------------------------------------------------------------------
I listed as a proposed Gate 1 decision that the next recovery level would be "measured
from the ABSORBED trade". ComputeRecoveryTrigger measures from `worst`, the WORST
SURVIVING ENTRY (:2971-2976). Identical for an adverse trade; for a mobile trade opened
IN PROFIT the trigger DOES NOT MOVE. C-2 is written to prove the corrected behaviour,
not my original claim. C-1 covers the adverse case, C-3 the gateTime advance.

## ---------------------------------------------------------------------------
## CONFIRMED WHILE DRAFTING - FACTS THE ROWS NOW REST ON
## ---------------------------------------------------------------------------
  - THERE IS NO InpMaxLevels ANYWHERE IN THE SOURCE. TRTM_MAX_LEVELS (64, :210) is the
    ONLY ceiling. That is why C-4 (absorb at L63/L64) and F-9 (stack size 70) exist.
  - Guard C (EntryLotRecoveryConsistent) returns true immediately unless
    InpRecoveryMultMode == RM_FIXED, so it is INERT on Jeff's Def-Incr config. Its
    INTENT (recovery levels non-decreasing) is satisfied anyway - verified by hand.
  - RegisterButtonL1 sets baseLot from the FIRST ticket only; AdoptUntrackedLevel never
    writes baseLot. That is why Option A (D2) and the flat stack (S1) both hold with no
    new code touching the ladder.

## ---------------------------------------------------------------------------
## STATE AT SESSION END 2026-12-04
## ---------------------------------------------------------------------------
BUILD OF RECORD   b59 5bda2d2f298801cd, 6372 lines, 0 non-ASCII. UNCHANGED ALL SESSION.
                  Zero probes in the live tree. No code written for either feature.
BACKUP            baselines/TRTM_b59_5bda2d2f298801cd.mq5 (cmp-verified) + git tag
                  sealed-b59 -> 4334718. Both routes verified to yield the CRLF sealed
                  sha. Commit c1650bf, pushed.
GATES             MMT-2   Gate 1 SEALED (D1-D7), Gate 2 SEALED (A B C D E + H)
                  STACK-1 Gate 1 SEALED (S1-S4), Gate 2 SEALED (F G + H)
NEXT              *** GATE 3: THE CODE PLAN. NO CODE UNTIL JEFF CONFIRMS IT. ***
                  Jeff 2026-12-04: "we continue tomorrow for the rest".
                  The plan must name, per feature, the exact sites and the exact edits:
                    MMT-2    the routing change at :1227-1236 (the UNMANAGED MANUAL
                             TRADE branch) so a magic-0 mid-sequence trade reaches
                             AdoptUntrackedLevel instead of the warn. The caller gate
                             at :3440 (POSITION_MAGIC == g_magic) is THE blocker.
                             AdoptPosition and its StateReset stay UNTOUCHED.
                    STACK-1  a new input (working name InpEntryStackLevels, default 1)
                             plus a loop in ExecuteMarketEntry (:5700-ish), which today
                             hard-codes the "<sym>_l1_<dir>" comment - the ONLY place in
                             the codebase that WRITES a tag.
                  F-3 is the regression row that keeps default 1 byte-identical to b59.

STILL OWED, UNCHANGED BY THIS SESSION:
  - R2-A: the b52/D15 deadband on a CROSS-QUOTED pair (GBPJPY.s).
  - R4: 18 of 23 rows unverified since 2026-10-15.
  - E9-R1 permanently-open rows C-4, D-4, E-3.
  - The E-1/E-3 TP half (one live sequence: InitialTP 0 + trailing armed + a hand TP edit).
  - STM v4.02 gaps 1, 2, 4 in Jeff's stated order. MMT-2 and STACK-1 are the pickup
    work; the numbered gaps remain separate.

## ============================================================================
## *** GATE 3 SEALED 2026-12-05: E10 CODE PLAN rev 2. BUILD AUTHORISED. ***
## Jeff: "lets proceed". Matrix AMENDED 54 -> 61 rows under the Gate 2 seal.
## Build of record STILL b59 5bda2d2f298801cd - NOTHING BUILT YET.
## ============================================================================

PLAN      docs/E10_PLAN_2026-12-05_gate3.md, rev 2, 378 lines, 0 non-ASCII.
MATRIX    docs/E10_MATRIX.md, 61 rows, 0 PASS. Counted off the table with a regex at
          amendment time, reconciled against the header claim:
            A 14 | B 6 | C 4 | D 6 | E 7 | F 11 | G 7 | H 6 = 61
          MMT-2 owns A B C D E (37). STACK-1 owns F G (18). Shared H (6).
AMENDED   A-10..A-14, D-5, D-6 - added at GATE 3 under the Gate 2 seal, exactly as
          R7's A-7 was added as a Gate 3 amendment under its own seal.

## ---------------------------------------------------------------------------
## *** JEFF'S BOUNDARY RULE REPLACED MY DESIGN, AND HIS IS BETTER. ***
## ---------------------------------------------------------------------------
I proposed (rev 1) a stale gate testing `opened < lastCloseTime` on every tick. Jeff
replaced it 2026-12-05 with a BOUNDARY rule, verbatim:
  "from the moment L1 is created the sequence goes live until the sequence goes flat.
   Any trades created inside the boundary will be managed. The only exception is if
   that ticket is on opposite direction... If MMT is off means we don't accept tickets
   created whether there is a live sequence or flat... all tickets that will be tagged
   as unmanaged should not be adopted ever. If there is an open ticket before the EA
   was attached, that ticket was created outside the boundary and should be tagged as
   unmanaged as well"
WHY HIS IS BETTER, AND IT IS NOT A COURTESY TO SAY SO:
  MINE made a ticket's status a FUNCTION OF CURRENT CONDITIONS, re-evaluated every
  tick. Flip MMT on and a previously-ignored trade silently becomes adoptable.
  HIS decides ONCE AT FIRST SIGHT and records the verdict, so a ticket's status never
  changes afterwards. That removes an entire class of state-dependent surprise.
  IT ALSO CLOSES A HOLE I DID NOT RAISE: a position open BEFORE the EA attached is
  judged against lastCloseTime, which is 0 on a fresh attach with no state file - so
  MY rule would have ADMITTED it. His refuses it: no boundary existed when it opened.
  That is now row A-10.
JEFF ALSO SPECIFIED THE MECHANISM ("a scanner to look at existing open tickets...
once these unmanaged tickets are closed the scanner detects it and clears them"). THE
SCANNER ALREADY EXISTS: WatchDuplicateTags (:1198) runs every tick on a live sequence,
loops all positions, filters by symbol (:1208) and skips tracked tickets (:1210-1214).
The "clears them when closed" half is FREE - it reads live positions each tick, so a
closed ticket stops appearing in PositionsTotal() by itself.

## ---------------------------------------------------------------------------
## THE COST JEFF ACCEPTED WITH HIS EYES OPEN: SCHEMA v5 -> v6
## ---------------------------------------------------------------------------
"Once unmanaged, never adopted" CANNOT BE DERIVED. The boundary test
(opened >= adoptionTime) reproduces three of the four cases - verified against :308
(adoptionTime is "when L1 was adopted"), :568 (persisted), :3929 (restored on restart).
IT FAILS FOR EXACTLY ONE: a trade opened DURING a live sequence while MMT was OFF,
after which MMT is switched ON mid-sequence. It opened after adoptionTime, so a derived
test would ABSORB it; Jeff's rule says never. *** THAT SINGLE CASE IS ROW A-11 AND IT IS
THE ENTIRE REASON FOR THE SCHEMA BUMP. If A-11 is ever cut, the persisted list becomes
unnecessary and the boundary can be derived from adoptionTime. SAY SO IN ONE PLACE SO
THE TRADE-OFF IS NEVER LOST. ***
NEW FIELD  "unmanaged":[ticket,...]      TRTM_STATE_SCHEMA 5 -> 6 (:209)
THE COST, ONE TIME, ON THE b60 UPGRADE: a schema bump DISCARDS the state file
(:689-691). Lost: override flags (trail/BE), manual TP/SL ownership, the adoptedL1
record, baseLot (re-derived from the smallest open volume with a WARN, :3958), and
adoptionTime (RESET TO NOW, :3960 - so a mid-sequence upgrade MOVES THE BOUNDARY).
MITIGATION THE CODE ITSELF STATES AT :691: DEPLOY ON A FLAT SEQUENCE. Nothing to lose.
*** PRECEDENT, SO NO LATER READER MISTAKES THIS FOR DRIFT: b43 FACED THIS EXACT CHOICE
AND DECLINED IT. *** :216 records that a per-ticket timestamp was rejected "because that
would need schema 5 -> 6 and a schema bump DISCARDS the file (610), destroying the very
adoptedL1 record this build protects"; b43 aged from the existing lastSaved field
instead. THE DIFFERENCE: no existing field can carry a persistent per-ticket verdict,
and Jeff chose the behaviour with the cost on the table. A DECISION, NOT A DRIFT.

## ---------------------------------------------------------------------------
## TWO CONSTRAINTS I ADDED THAT JEFF DID NOT ASK FOR, BECAUSE HIS RULE IMPLIES THEM
## ---------------------------------------------------------------------------
1. THE PRUNE MUST USE TicketConfirmedClosed (:1113-1118), NOT A BARE ABSENCE TEST.
   E9-Q2's sealed rule is "AN ABSENCE MUST NEVER DELETE" - MT5 must AFFIRM the close
   (not selectable AND a closing deal in history). A momentary bad read must not
   silently re-admit a ticket the user was already told is unmanaged. Row A-13.
2. ROLLBACK SAFETY IN BOTH DIRECTIONS. A v6 file read by a rolled-back b59 hits the
   SAME discard path and degrades to "no state file" - verified by reading the loader:
   the schema test is the FIRST check at :689 and returns before any field is parsed,
   so there is no crash and no misparse. This protects the sealed-b59 rollback route
   Jeff asked for on 2026-12-04. Row D-6.

## ---------------------------------------------------------------------------
## THE PLAN'S OWN REFUSAL - RECORDED BECAUSE IT IS THE EASY MISTAKE
## ---------------------------------------------------------------------------
The tempting implementation is to relax the magic test inside IsAdoptableOurPosition
(:3435-3447) so magic-0 positions become visible to the watcher. THE CODE FORBIDS IT IN
ITS OWN WORDS (:3430-3432): "MAGIC IS THE HARD GATE and it lives HERE, nowhere else, so
no caller can bypass it... (E9-N1 / matrix W-3)". Loosening it would silently un-seal
W-3 and E9-N1 across EVERY b39 path - the registration fast path, the watcher and the
flat scan - not merely ours. THE PLAN CALLS AdoptUntrackedLevel DIRECTLY instead; that
function contains no POSITION_MAGIC test of its own (verified by reading :3454-3512),
so a direct call is legitimate and leaves W-3 intact everywhere else.

## ---------------------------------------------------------------------------
## SUPERSEDED, AND SAID OUT LOUD SO TWO DOCUMENTS DO NOT CONTRADICT
## ---------------------------------------------------------------------------
R7 MATRIX ROW G-3 reads "schema MUST stay v5". That was CORRECT for b59 and is now
DELIBERATELY OVERRIDDEN for b60 by Jeff's 2026-12-05 decision. Recorded as superseded
in the E10 matrix header, not quietly ignored.

## ---------------------------------------------------------------------------
## BUILD ORDER - AUTHORISED, NOT YET STARTED
## ---------------------------------------------------------------------------
1. InpEntryStackLevels + OnInit bounds check.                   (F-8, F-9)
2. STACK-1 loop in ExecuteMarketEntry (:4813).                  (F-1..F-11, G-*)
3. Schema v5 -> v6: the "unmanaged" field, its prune, its clear-on-flat, its bound.
                                                                (A-12..A-14, D-5, D-6)
4. MMT-2 absorb branch in WatchDuplicateTags (:1227-1237).      (A-1..A-11)
5. *** JEFF COMPILES. CLAUDE NEVER INVOKES terminal64.exe, NEVER taskkills MT5, NEVER
   ATTACHES OR DETACHES AN EA, NEVER WRITES TO THE MT5 TREE. ***
6. F-3 FIRST AT GATE 4: with InpEntryStackLevels = 1 and InpManageMobileTrades = false,
   b60 MUST behave exactly as b59. IF F-3 FAILS, NOTHING ELSE MATTERS - the features
   are not additive.
SIZE ESTIMATE: ~110-150 lines added, 11 replaced. The schema work is most of the growth
over rev 1's estimate.
BLAST RADIUS, UNCHANGED FROM THE PLAN: two functions change (WatchDuplicateTags,
ExecuteMarketEntry), one input added, one init validation added, one schema field added.
NOT TOUCHED: IsAdoptableOurPosition, AdoptPosition, AdoptUntrackedLevel, ComputeLevelLot,
RegisterButtonL1, TryAdopt, ParseTag, the exit engine, all three DD tiers, trailing, BE.

DEPLOYMENT NOTE THAT MUST TRAVEL WITH b60: DEPLOY ON A FLAT SEQUENCE. The schema bump
discards the v5 state file exactly once, and on a live sequence that costs the manual
ownership record and moves adoptionTime to the upgrade moment.

## ===========================================================================
## b60 GATE 5 - FIRST LIVE EVIDENCE, AUDITED 2026-12-05. ZERO FINDINGS.
## ===========================================================================
GATE ZERO CLEARED: b60 COMPILES AND RUNS. Jeff compiled and ran it 2026-12-05 on
  TWO symbols, NINE attaches. REPO and MT5 runtime both 8bb4184313d16494 / 6654
  lines, no probe markers in either tree - the evidence describes exactly this file.

EVIDENCE FILES (all three read in full, not excerpted):
  MQL5/Files/TRTM/log_BTCBCH_774387_20261205.log   85 lines - two full stack runs
  MQL5/Files/TRTM/log_BTCUST_709218_20261205.log   - F-3 + the mobile absorb + clamps
  tests/2026.12.05 131810.852.txt                  - terminal excerpt (13:xx stamps)

*** TIMEZONE: the EA file log stamps 07:xx/11:xx; the terminal log stamps 13:xx for
the same events. Same runs. Do not read the gap as a discrepancy. ***

INPUTS AS RUN - DERIVED FROM THE LOGS, NOT FROM SOURCE DEFAULTS. This nearly cost
  the whole audit: source declares InpRecoveryIntervalPts 300 / InpAvgTPPts 200 /
  InpInitialTPPts 300, and NEITHER run used that set.
  BTCBCH: InitialTP 0 (OFF), AvgTP 250, RecovInt 150, Stack 3, MaxSpread 80
  BTCUST: InitialTP 300, AvgTP 200, RecovInt 300, Stack 1 -> 0 -> 70
  THE RULE THIS CONFIRMS: a kill-detach reverts inputs to SOURCE DEFAULTS, so source
  and log disagree routinely. ALWAYS derive the factor table from the log.

ROWS PASSED (13), with the arithmetic recomputed:
  F-1  3 of 3 levels at 0.01 each, twice. (Caveat: row specifies 0.05; equality held.)
  F-2  ARM precedes the stack by 2s in both runs - no confirm bypass.
  F-3  *** THE ROLLBACK TRIGGER, NOW CLEARED. *** BTCUST 11:44:41 and 11:46:47:
       bare 'L1 BUY OPENED via button', no [stack N/M], no ARMED line, no 'Entry
       stack' line anywhere in the file. An entry WAS taken - the gap in the first
       smoke test. b60 at Stack=1 is b59.
  F-8  0 -> 1 clamp, and the clamped init emits NO ARMED line: the clamp disarms.
  F-9  70 -> 64 clamp.
  G-4  *** THE SHARPEST ROW, AND THE WARN I WROTE BLIND FIRED ON REAL EVIDENCE. ***
       07:27:28 the async WARN named levels 2-3 as open-but-untracked; both were
       REGISTERED at 07:27:29 - THE SAME SECOND. The row asked to 'specify and
       bound that window'. IT IS NOW BOUNDED BY EVIDENCE AT <= 1 TICK.
  G-5  the handoff: the lvl!=1 finder seeded L1, the watcher swept L2/L3.
  H-1  levelCount 1->2->3, one Structure line each, no ticket registered twice.
  A-1  mobile absorb as maxLvl+1, shared TP exact (see below).
  A-2  no StateReset - L1 still receives exits after the absorb.
  A-4  absorbed unresized, WARN names actual 0.01 vs ladder-computed 0.02.
  H-4  unparseable (EMPTY) comment -> adopted as highest level with a loud WARN,
       position never orphaned.

THE LOAD-BEARING CHECK - A STACK IS ONE SEQUENCE ON ONE MONEY BASIS:
  BTCBCH run 2, three SELL entries 261.486 / 261.487 / 261.491 at 0.01 each.
  VWAP = (261.486+261.487+261.491)/3 = 261.488
  TP   = VWAP - 250 pts = 261.488 - 0.250 = 261.238
  All THREE tickets written to TP 261.238 (lines 77-79). EXACT.
  Run 1 likewise: VWAP 262.025 - 0.250 = 261.775 on all three (lines 34-36).
  Had the stack bypassed the sequence machinery, L1 would have carried NO TP at
  all, because InitialTP was 0 on that symbol. It did not.

THE MOBILE ABSORB - SAME PROPERTY, OTHER FEATURE:
  BTCUST L1 BUY 44492.40, mobile BUY 44464.20, 0.01 each.
  VWAP = 44478.30 ; TP = VWAP + 200 pts = 44480.30. BOTH tickets rewritten to it.
  The absorbed ticket did NOT keep a TP of its own - it joined the shared basis.
  Lot ladder UNCHANGED (baseLot 0.01): Structure walked 0.01 -> 0.02, the SUM of
  own lots, not a ladder-sized 0.01+0.02. E10 D2/D4 honoured.

## ---------------------------------------------------------------------------
## NEW EMPIRICAL FACT - mpp IS A SAMPLE, NEVER A CONSTANT. SECOND CONFIRMATION
## OF THE R2 ROOT CAUSE, NOW ON TWO NEW SYMBOLS.
## ---------------------------------------------------------------------------
BTCBCH mpp ~ $0.169-0.170 /pt/lot AND IT DRIFTS BETWEEN READS. Proof that no single
  constant fits: both runs project 3 legs x 250 pts x 0.01 lots = 750 pt-lots.
    run 1 logged +1.28 -> mpp in [1.275/7.5, 1.285/7.5] = [0.170000, 0.171333]
    run 2 logged +1.27 -> mpp in [1.265/7.5, 1.275/7.5] = [0.168667, 0.170000]
  The intervals TOUCH ONLY AT 0.170000. One constant cannot round to both 1.27 and
  1.28. Therefore the tick value changed between 07:27 and 07:31.
MECHANISM - ALREADY SEALED, NOT A NEW DEFECT. This is the R2 root cause recorded
  above: "ON ANY PAIR WHOSE QUOTE CURRENCY IS NOT THE ACCOUNT CURRENCY THE BROKER
  RECOMPUTES THAT VALUE CONTINUOUSLY as the cross rate moves." BTC/BCH is cross-
  quoted on a USD account. ~0.5% drift is a normal morning.
  (NOTE FOR FUTURE SESSIONS: this is the R2/D11 tick-value finding. It is NOT D15 -
   D15 is the DD-boundary deadband that was built to ABSORB this drift.)
CONTROL CASE IN THE SAME DELIVERY: BTCUST is USD-quoted, and its mpp is consistent
  with $0.01/pt/lot across both projections (+0.03 at 1 level, +0.04 at 2) with no
  drift. Exactly as the root cause predicts. Two symbols, opposite behaviour, one
  explanation.
HONESTY BOUND ON THE CONTROL CASE: the projections are 2dp on cents, so they pin
  BTCUST mpp only to [0.00875, 0.011667]. $0.01 sits inside and both lines agree,
  but it is a SAMPLE consistent with 0.01, not a proven constant. Same discipline.

OTHER OBSERVED FACTS:
- BTCBCH _Point = 0.001 (3-digit quotes). BTCUST _Point = 0.01 (2-digit, ~44500).
  TWO DIFFERENT POINT SIZES IN ONE AUDIT - every pt figure must name its symbol.
- BTCUST spread sampled at 1640 pts (= 16.40 price units) at 11:45:00; BTCBCH at
  281 pts at 07:29:00. BOTH blew the 80-pt MaxSpread and correctly FORFEITED the
  recovery level. *** RECOVERY ROWS CANNOT BE TESTED ON EITHER SYMBOL. ***
- BTCUST close fills: both legs TP'd at the SAME bid 44482.80, 250 pts BEYOND
  target - a favourable fill, ~15% of one spread on that instrument.
- BTCBCH run 2: L2/L3 filled at 261.242, which is 4 pts WORSE than the written TP
  261.238 (a SELL closes at the ask). Liveness correctly logged all three as
  'TP hit'. NOT a defect at a 281-pt spread.
  *** I HAD EARLIER CLAIMED EVERY LEG BANKED AT OR BETTER THAN TARGET. THAT CLAIM
  WAS WRONG; THE EVIDENCE IS RIGHT. Recorded so it is not re-asserted. ***
- Async fill is REAL on BTCBCH and has never been seen on XAUUSD.s. Both runs
  opened with '@ 0.000 (deal 0)'. KEEP BTCBCH IN THE ROTATION for G-group rows.
- Registration ORDER can invert under async: run 2 registered L3 before L2
  (lines 72, 75) because L2's fill was async and L3's was not. Final state was
  correct (dir=SELL levels=3, right VWAP). Not a defect; expect it.

v6 SCHEMA ROUND-TRIP - VERIFIED THREE WAYS:
  1. both state files read schema 6 with the new "unmanaged":[] array present
  2. BTCUST 11:44:22 logged the one-time 'found 4, expected 6 - DISCARDING' warn,
     and the 11:45:50 / 11:48:18 / 11:48:54 inits are CLEAN - it fired EXACTLY ONCE
  3. a LIVE 3-level stack survived a restart (07:27:45, deinit reason 3): flags
     restored, 'Reconcile complete: dir=SELL levels=3', and the projection read
     +1.28 both before (line 33) and after (line 44). IDENTICAL.

ABSENCE CHECKS (searched for what must NOT be there):
  'Entry Stack ARMED' at Stack=1 or Stack=0 ... NOT PRESENT
  '[stack N/M]' suffix at Stack=1 .......... NOT PRESENT
  'TRTM_MAX_LEVELS reached' overflow ERROR .. NOT PRESENT
  'duplicate' / unparseable WARN on BTCBCH .. NOT PRESENT
  any ERROR except the expected 10027 AutoTrading-off ... NOT PRESENT
  orphaned ticket after any 'fully closed' .. NOT PRESENT (both state files empty)

## *** MY OWN AUDIT ERRORS THIS SESSION - RECORDED SO THEY DO NOT RECUR. ***
1. I CREDITED FIVE ROWS AGAINST THE WRONG ROW NUMBERS, auditing from memory of the
   matrix instead of re-reading it. F-5 and F-6 are MARTINGALE and MANUAL lot rows
   (both still 'UNVERIFIED AT GATE 1'); F-7 is the RM_FIXED Guard C pre-screen;
   G-3 is a PARTIAL-FILL row. None are touched by this evidence - the runs were
   MM_FIXED_LOT and no partial ever occurred. The state self-test is not an E10 row
   at all. ALL FOUR REMAIN OPEN. The arithmetic was never affected; the labels were.
   RULE: re-read the matrix rows before crediting them, every time.
2. I cited the tick-value mechanism as 'D15'. It is the R2/D11 root cause. D15 is
   the deadband built to absorb it.
3. A-3 and H-3 are PARTIAL, not PASS. A-3's own stated proof method (read the NEXT
   EA level's lot) never ran, because no recovery level opened after the absorb.
   H-3 needs a stack AND an absorbed mobile trade in ONE sequence; b60 exercised
   the two halves on DIFFERENT symbols.

STILL OPEN AFTER b60 (must not be claimed): F-4 F-5 F-6 F-7 F-10 F-11, all of
  G-1/G-2/G-3/G-6/G-7, A-5 through A-14, H-2 H-3 H-5 H-6, and the ENTIRE B/C/D/E
  groups. A-11 - the row the v6 bump exists for - is UNTESTED: the mechanism
  round-trips, but the refusal it enables has never been exercised.

## ===========================================================================
## LOCKED DECISION E10-D17 (Jeff 2026-12-05): POINTS ARE NOT PORTABLE ACROSS
## INSTRUMENTS. OPTION A - RETUNE BY HAND PER SYMBOL. NO CODE CHANGE.
## ===========================================================================
THE FULL TABLE AND ALL CAVEATS LIVE IN docs/SYMBOL_CONFIG.md. That file is the
operational reference; this entry is the decision record.

THE PROBLEM, MEASURED FROM THE b60 LOGS (not theorised):
  300 pts = 0.082% of price on XAUUSD.s, 0.115% on BTCBCH, 0.0067% on BTCUST.
  The SAME input means something 12x different across those three symbols.
  Observed spreads: gold 50 pts, BTCBCH 281 pts (5.6x), BTCUST 1640 pts (32.8x).
  CONSEQUENCE with gold-sized inputs: BOTH BTC symbols had a TARGET NARROWER
  THAN ONE SPREAD, so a TP that HIT still lost money -
    BTCBCH TP 250 vs spread 281 = 0.89x -> net -$0.05 at 0.01 lots
    BTCUST TP 200 vs spread 1640 = 0.12x -> net -$0.14 at 0.01 lots
  And the recovery engine NEVER RAN on either: MaxSpread 80 forfeited every
  signal ('spread 281 > max 80', 'spread 1640 > max 80').

DECISION: keep points, retune by hand per symbol, per the table in
  docs/SYMBOL_CONFIG.md. Ratios preserved from the working gold config:
    Interval 6x spread | InitialTP 2x interval | MaxSpread 1.6x | MaxDev 0.3x

REJECTED, WITH REASONS:
  B spread-multiple inputs - self-scaling, but the spread MOVES, so ladder
    spacing drifts mid-sequence unless a sampling rule is specified. Worse
    than it looks.
  C percent-of-price - THE RIGHT PERMANENT ANSWER. Portable, stable, no
    sampling ambiguity, smaller change than D. *** DEFERRED, NOT REJECTED:
    revisit if BTC becomes a traded symbol rather than a test instrument. ***
  D ATR-based - adapts to volatility, the real quantity of interest, but needs
    an indicator handle, warm-up and a stale-ATR path. Too much machinery for
    a problem C mostly solves.

THE ONGOING COST OF OPTION A, STATED PLAINLY: a kill-detach reverts inputs to
  SOURCE DEFAULTS, which are gold-sized. After any hard kill on a BTC chart the
  values MUST be re-entered before trading. This is the price of not doing C.

## TWO UNIT TRAPS CAUGHT WHILE BUILDING THE TABLE - BOTH NEARLY MISSED.
1. *** MAX DEVIATION. *** Gold runs 15 pts. The b60 BTCUST log shows a 250-pt
   FILL SLIP on a close. Left at 15, it would refuse recovery entries for
   exactly the same reason MaxSpread did - and that failure reads like a
   recovery-engine bug, not a config error. Scaled to 80 / 500.
   LESSON: scaling the OBVIOUS geometry inputs and leaving the GUARDS at gold
   values reproduces the original symptom one layer down.
2. *** TIER 1 / TIER 3 MIN-PROFIT DO NOT SCALE BY SPREAD. *** They are points
   PER LOT compared against MONEY, so they scale by mpp:
     gold mpp ~$1.00/pt/lot | BTCBCH ~$0.17 (5.9x more pts for the same money)
     | BTCUST ~$0.01 (100x more pts for the same money)
   A spread-scaled value is WRONG for these two rows. They are OFF in the test
   config; size them from mpp if the tiers are ever enabled on BTC.

## ALSO RECORDED: THE 1:1 RATIO TRAP (config, not a defect)
BTCUST was run at InitialTP 300 / Interval 300 - the TARGET exactly as far away
as the RESCUE. The recovery ladder is a rescue mechanism and should engage while
the drawdown is still small, which is why gold runs 600/300 (InitialTP = 2x
interval). At 1:1 the outcome is decided by whichever direction price drifts
first. Jeff identified this; the arithmetic confirms it.

## A CLAIM I MADE AND THEN WITHDREW - RECORDED SO IT IS NOT RE-ASSERTED.
I claimed a STACK "inverts the race" between the TP and the next ladder level,
by comparing the TP's distance FROM THE VWAP against the L4 trigger's distance
FROM THE VWAP, and calling L4 "nearer" with a 14-pt "head start".
*** THAT COMPARISON WAS MY ARTIFACT, NOT THE EA'S BEHAVIOUR. *** The two
distances were never meant to share an origin: the TP is measured from the VWAP
and the ladder trigger from the WORST SURVIVING ENTRY (:3137-3150), which is the
sealed D2/D4 design and is correct. Jeff pushed back ("L4 should be measured from
the last level and the TP on recovery from the VWAP, correct?") and he was right.
The "head start" is just the arithmetic fact that an average sits inside a spread
of values. On a single-level sequence the worst entry IS the VWAP, so there is
nothing a stack changes here. NO matrix row is owed; F-7's ladder-origin check
(262.039 + 150 = 262.189, exact) already proves the origin survives a stack.

---

## b60 LIVE EVIDENCE - BTCUSD, 2026-12-05 15:26-15:31 (THIRD SYMBOL)

Log: `MQL5/Files/TRTM/log_BTCUSD_757842_20261205.log`, 51 lines.
State: `state_BTCUSD_757842.json` - schema 6, levelCount 0, tickets [], unmanaged [],
all overrides false. Clean flat; v6 round-trip OK on a third symbol.

### Factors established BEFORE arithmetic (step 0)

- `_Point = 0.01` (2 digits), **derived from the log's own line**, not assumed:
  `trigger 41822.35 (worst entry 41922.35 - 10000 pts)` -> 100.00 price / 10000 pts.
  **Same point size as BTCUST, so the point maths carries across.**
- mpp = **$0.01 / pt / lot**, confirmed by three independent `projected at TP` money
  lines reproducing the CONFIGURED inputs exactly (19500 at 1 level, 6500 at 2 and 4).
- Config as-run, read from the LOG not from source: Interval 10000, InitialTP 19500,
  AvgTP 6500, PERIOD_M1, RM_INCREMENTAL step 0.01, entry lot 0.01, stack levels 3.
  **The BTCUST retune values were still in place and they work here unchanged.**

### THE TP BASIS IS ONE BASIS - RE-DERIVED THREE TIMES

The sequence changed shape three times and the EA rewrote the shared TP each time
to the lot-weighted VWAP + AvgTP(6500), rounded to 2dp:

| Shape | Lot-weighted VWAP | +6500 pts | Rounded | Written | Match |
|---|---|---|---|---|---|
| L1+L2+L3, 0.03 | 41930.013333... | 41995.013333... | 41995.01 | 41995.01 | exact |
| +L4, 0.07 | 41839.857142... | 41904.857142... | 41904.86 | 41904.86 | exact |
| L2+L4 survive, 0.05 | 41804.438 | 41869.438 | 41869.44 | 41869.44 | exact |

All four tickets were rewritten on ONE tick when L4 opened (four consecutive
`Exits applied` lines at 15:28:00). **The recovery takeover is proven at 4 levels.**

### WITHDRAWN CLAIMS - MY ERROR, RECORDED SO IT IS NOT RE-ASSERTED

My first pass on this log reported **three findings. All three are withdrawn.**
The audit script compared *unrounded* `Decimal` VWAP values with `==` against the
log's 2-decimal prices, so every exact match printed `MATCH: False`. I then built
explanations on top of those false mismatches:

1. "The 3-stack wrote L1_entry + 6500, not VWAP + 6500, so the stack phase and the
   recovery phase do not share a TP basis." **FALSE.** `L1 + 6500 = 41999.46`, which
   is NOT the written 41995.01. The VWAP basis rounds to the written value exactly.
   There is one basis, not two.
2. "A third TP value 41869.44 appears at close, matching neither written TP."
   **FALSE.** It is the VWAP of the two SURVIVING tickets (L2 0.01 + L4 0.04) + 6500.
   Correct re-derivation after L1 and L3 left the sequence.
3. "The 3-level projected money does not reconcile." **FALSE.**
   `6500 pts x 0.03 lots x $0.01 = $1.95` exactly, as logged.

**Lesson (operational, not about this EA): when auditing logged prices, quantize the
recomputed value to the instrument's digits BEFORE comparing. An exact-arithmetic
`==` against a rounded log value manufactures mismatches, and a manufactured
mismatch invites a manufactured mechanism to explain it.** This is the second time
in this project I have built an explanation on top of my own arithmetic artifact
(the earlier one was the withdrawn "stack inverts the race" claim). Both times the
tell was the same: a defect that would have to be in the code but had no plausible
code path.

### Rows credited

- **F-4 PARTIAL** - the stack-then-recover path is proven live for the first time.
  `[stack 1/3][stack 2/3][stack 3/3]` then `Recovery L4 OPENED: 0.04 lots`.
  **levelN for the first recovery entry after a 3-stack is FOUR, not 2** - the stack
  does not skip the level counter. That was the load-bearing unknown, and it is the
  same unknown sitting under F-5 and F-6. Lot exact: `0.01 + (4-1) x 0.01 = 0.04`;
  only RM_INCREMENTAL reproduces 0.04 (Def-Incr/2 gives 0.02, Martingale 0.08,
  Fixed 0.01) so the mode is pinned from the value, not assumed.
  **Still OPEN as written:** the row specifies Def-Incr +0.02 /2 base 0.05 -> 0.07.
  The DEFERRED DIVISOR is unproven live, and L5 never opened.
- **G-1 PARTIAL** - a REAL broker rejection, not a simulated one: retcode 10027 with
  AutoTrading OFF, predicted by name in the 15:26:42 init WARN. The ERROR names the
  level (`L1 of 3 FAILED`); no rollback, no retry; a fresh ARM 8s later opened
  cleanly, so no stuck state. **Not closed:** the failure hit L1 so zero levels
  survived; the row's "keep L1-L2 open, manage a 2-level sequence" assertion needs a
  MID-stack failure.
- **F-1 / F-2 re-confirmed on a third symbol** (3 of 3 at equal lots; ARM/CONFIRM
  gate honoured, including on the attempt that was then rejected by the broker).

### Recovery trigger, recomputed

`worst entry = min(41934.46, 41933.23, 41922.35) = 41922.35`; `- 10000 pts = 41822.35`
= logged trigger, exact. M1 bar closed 41763.32 <= 41822.35, so the signal is valid.
L4 filled at 41772.24, **892 pts above the bar close** - a large fill gap that
passed MaxDeviation 500... see the open question below.

### Outcome - the ladder's thesis, again

| Ticket | Entry | Fill | Lots | P/L |
|---|---|---|---|---|
| 115140396 L1 | 41934.46 | 41928.03 | 0.01 | -$0.06 |
| 115140397 L2 | 41933.23 | 41916.76 | 0.01 | -$0.16 |
| 115140398 L3 | 41922.35 | 41928.03 | 0.01 | +$0.06 |
| 115140541 L4 | 41772.24 | 41917.49 | 0.04 | **+$5.81** |

Gross **+$5.64** (excl. commission/swap). The three stacked levels together lost
$0.17; **the single recovery level at 4x the lot earned $5.81.**

### Close provenance - a label worth knowing about

The four `Liveness: ... TP hit` lines report fills 11-23 points ABOVE the written TP
41904.86 on a BUY. Those are not broker TP fills. The EA's own lines say what
happened: `Closing sequence at market: computed TP 41869.44 already exceeded by
market (41916.76)` and `broker exit filled first (10036) - benign race, liveness
attributes it`. **The cause was an EA market close; `TP hit` is liveness's
attribution label for a close it could not match to its own request.** Not a money
error and not a defect, but the label does not distinguish the two causes.

### Open question carried forward (NOT a finding)

L4's fill sat 892 pts from the signal bar's close with MaxDeviation at 500. Either
deviation is measured against the current ask at send time rather than the bar close
(most likely), or the 892 pts never materialised as slippage. **No refusal line
appears, so nothing was forfeited** - but the relationship between MaxDeviation and
the bar-close-to-fill gap is not yet pinned by evidence. Worth one targeted check
before trusting 500 as the right value on a fast-moving BTC symbol.

### Absence checks (searched, not glanced at)

`FORFEITED` ABSENT | spread refusal ABSENT | deviation refusal ABSENT | schema
mismatch ABSENT | ERROR other than the one 10027 ABSENT | `Manual` adoption lines
ABSENT | any SL written ABSENT (every `Exits applied` reads `SL none`) | BE/trailing
ABSENT (not armed) | stuck ticket after close ABSENT (`back to FLAT`, state
levelCount 0).

---

## b60 LIVE EVIDENCE - BTCUSD 15:36-15:55, 2026-12-05 (SECOND BATCH, 238-line log)

Log: `MQL5/Files/TRTM/log_BTCUSD_757842_20261205.log`, grown 51 -> 238 lines,
ten init/deinit cycles. Audited the sessions from 15:36 onward.

### ACCOUNT CHANGE - note this before reading any money figure

**Balance $1,030.31.** The XAUUSD.s runs earlier in the project ran on a balance
of ~$2,599.74. **This is a different, much smaller account.** Every money-denominated
gate (DD cap, Tier 2 percent-of-balance, Tier 3 min-profit-per-lot vs money)
rescales accordingly. Do not carry a money threshold across these two accounts.

### DRAWDOWN AUTO CLOSE - the user's reported concern, resolved

Jeff flagged that he may have misconfigured DD reduction. **He had not
misconfigured it. It was simply OFF for every trade.**

The `Drawdown Auto Close ARMED` line appears in exactly four sessions - 15:42:14,
15:42:31, 15:42:41, 15:52:19 - and is absent from 15:26:42, 15:31:07, 15:34:02,
15:36:03, 15:52:45 and 15:55:38.

**Why absence is decisive, read off the code:** the entire arming block at
`TRTM.mq5:6257` sits inside `if(InpEnableDDClose)`. Absence of a line of ANY kind
means the input was FALSE. Had it been enabled-but-broken, one of two loud ERRORs
would appear instead (`a limit is NEGATIVE ... THE DRAWDOWN CAP IS NOT ARMED`, or
`BOTH limits are 0 ... NOTHING will fire`). **Searched the full 238 lines for both
strings: neither appears.** So the enabled-but-misconfigured case never occurred.

The cap it did arm with recomputes exactly: `1.00% x 1030.31 = $10.3031 -> $10.30`.

**The real problem is timing, not value.** DD was on 15:42:14-15:52:19, during
which **no trades were taken** (four cycles, all `Reconcile complete: FLAT`), and
off from 15:52:45, which is when the 0.05-lot stacks and the 0.22-lot 4-level
sequence ran. **Zero boundary-SL evidence was produced; the DD rows are not
advanced.** Every `Exits applied` line in the file reads `SL none`.

**And the size would have been wrong had it been on.** At the 4-level lot total
0.22 with mpp $0.01: `$10.30 / (0.22 x 0.01) = 468 pts` of adverse room, against a
**10,000-pt recovery interval**. The boundary SL would have sat at under 5% of one
ladder step - the cap would have closed the sequence long before L5 could open.
Sizing arithmetic for a deliberate choice:

| Ladder steps to survive at 0.22 lots | Cap needed | As % of $1,030.31 |
|---|---|---|
| 1 | $22.00 | 2.14% |
| 2 | $44.00 | 4.27% |
| 3 | $66.00 | 6.41% |

**1.00% of a $1,030 account cannot fund a 10,000-pt BTC ladder.** This is the
per-symbol-config problem (E10-D17) reappearing one layer down, in the MONEY
gates rather than the geometry gates - the same shape as the Max Deviation
near-miss. Recorded as the open sizing question.

### F-4 CLOSED AT ITS OWN CONFIGURED VALUES - PASS

`15:54:06 BUY ARMED: 0.05 lots (Fixed 0.05)` then `[stack 1/3][stack 2/3][stack 3/3]`
at 0.05 each, then `15:55:00 Recovery L4 OPENED: 0.07 lots`.

Recompute: `0.05 + floor((4-1)/2) x 0.02 = 0.05 + 1 x 0.02 = 0.07`. **Exact.**
Totals `0.05 x 3 + 0.07 = 0.22` = the Structure line. Non-decreasing.
**levelN = 4 after a 3-stack for the second time**, now at a different base lot.

**Residual gap, stated so it is not over-claimed:** L4 = 0.07 does NOT separate
deferred divisor 2 from divisor 3, because `floor(3/2) = floor(3/3) = 1`. Only L5
separates them (`floor(4/2)=2 -> 0.09` vs `floor(4/3)=1 -> 0.07`). **L5 never
opened, so the row's `L5 = 0.09` clause remains unproven.**

### TP BASIS - EXACT AT EVERY SHAPE CHANGE (15:54 SEQUENCE)

| Shape | Lot-weighted VWAP | +6500 pts | Written | Money |
|---|---|---|---|---|
| 3 x 0.05 = 0.15 | 42286.16 | 42351.16 | 42351.16 | +$9.75 = 6500x0.15x0.01 |
| +L4 0.07 = 0.22 | 42251.3413... | 42316.3413... | 42316.34 | +$14.30 = 6500x0.22x0.01 |

All four tickets rewritten on one tick. The VWAP takeover now holds at a
**non-uniform lot set**, which is stronger than the equal-lot case.

### TIER 3 - FIRST LIVE FIRE IN THE PROJECT

```
15:55:07 Tier 3 FIRE: BUY group 2 leg(s) (anchor L1 slice 0.02 of 0.05
         + 1 profitable) | sliced-VWAP 42198.77 far 42202.05
         margin 327.6 pts >= 200/lot
```

Both gate numbers recompute exactly:
- sliced-VWAP `(42275.93x0.02 + 42176.73x0.07)/0.09 = 42198.7744... -> 42198.77`
- margin `(42202.05 - 42198.7744)/0.01 = 327.56 pts -> 327.6`, and `>= 200` fires.
- slice volume: `MathFloor(0.05 x 50 / 100 / 0.01) x 0.01 = MathFloor(2.5) x 0.01
  = 0.02`. Floors to the lot step, as `TRTM.mq5:3533` specifies.

`InpEnableTier3` defaults to **false**, so Tier 3 was enabled deliberately.

### FINDING - Tier 3 slice message misreports the remaining volume

`Tier 3: sliced L1 ticket 115144222 by 0.02 lot (remaining 0.05)`. Slicing 0.02
off 0.05 cannot leave 0.05. **The Structure line one second later reads
`3 level(s), 0.13 lots`**, and `0.03 + 0.05 + 0.05 = 0.13` while
`0.05 + 0.05 + 0.05 = 0.15` - so the anchor really did keep **0.03** and the
behaviour is correct.

**Root cause, from the code at `TRTM.mq5:2041`:** the `remaining` field re-reads
`PositionGetDouble(POSITION_VOLUME)` immediately after `PositionClosePartial`
returns, and the terminal's cached position had not yet been updated with the
reduced volume, so it printed the **pre-slice** figure. Cosmetic - but it misleads
precisely the person auditing a slice, which is the hardest path in the EA to
verify by hand. Worth a one-line fix (print `anchorVol - sliceVol`).

### K-4 RESIDUAL RISK DEMONSTRATED LIVE (not a new finding)

`15:55:38 Deinit (reason 5) - state saved (sequence alive)` - a detach with a live
3-level sequence - then on re-init:

```
[WARN] RebuildLiveMap: position 115144222 has our magic but unparseable level
       comment '' - counted as L1 ... Manual review advised.
Structure: 3 level(s), 0.13 lots
Reconcile complete: dir=BUY levels=3
```

**The 0.13 total survived the detach exactly**, so the state round-trip holds with
a non-uniform lot set. The blank comment is **K-4, already documented and
deliberately PARKED** at `TRTM.mq5:2008-2023`: a partial close blanks the surviving
anchor's `_lN_` tag because MT5 shows a position's comment as that of the last order
to touch it, and `CTrade::PositionClosePartial` cannot carry a comment (its third
parameter is a deviation, not a comment). The parked note names the exact residual
risk - a sliced anchor scanned after other levels gets a high level number - and
this run is the first live demonstration of the WARN path. Reconcile recovered via
the b39 O2b fallback, as designed.

### WITHDRAWN FINDING - 'worst entry' is correct; I misread the term

I drafted a finding that `worst entry 42275.93` named the LOWEST of three BUY
entries (42275.93 / 42289.68 / 42292.87) when this stack filled UPWARD, making
42292.87 the worst by P/L. **Withdrawn after reading the code.**

`ComputeRecoveryTrigger` at `TRTM.mq5:3142` keeps `entry < worst` for `dir > 0`,
i.e. the LOWEST entry on a BUY - deliberately. `NextLadderPrice` steps a BUY ladder
DOWN in price, so the next rung must be measured from the lowest rung already
placed; measuring from the highest would re-trigger at a price the ladder has
already occupied. **"Worst" here means furthest along the ladder's direction of
travel, not worst by P/L.** The comment at `TRTM.mq5:3113` states the convention
explicitly. The 15:26 run could not have separated these readings (it filled
downward, so lowest and worst-by-P/L coincided); this run separates them and the
code is right.

**Second withdrawal in two audits of the same log file.** Both times I formed a
defect hypothesis from the log before reading the code path it implicated. The
operational rule now stands as: for any claim about a DERIVED value (a basis, a
selection rule, a provenance label), read the code site before writing the finding
down - log evidence establishes WHAT, not WHETHER IT IS WRONG.

### Rows credited this batch

- **F-4 PASS** (upgraded from PARTIAL) - at the row's own configured values, with
  the L5 / divisor-ambiguity gap stated.
- **G-4 re-confirmed twice more** - `15:38:47` async L3 adopted by the watcher;
  `15:53:27` the stronger variant, where **L1 itself** filled async with two more
  levels pending, producing the WARN `Levels 2-3 will be OPEN BUT UNTRACKED until
  L1 registers`, then `Own L1 position ... found while FLAT ... registering` and
  both followers adopted on the same tick. The untracked window closed inside one
  tick in both cases.
- **Tier 3 first live fire** - gates recompute exact. E6 row group, not an E10 row;
  dispositions belong in the E6/R-series matrix, not credited here.

### Absence checks (searched, not glanced at)

`THE DRAWDOWN CAP IS NOT ARMED` ABSENT (either ERROR form) | `BOTH limits are 0`
ABSENT | any boundary/stop SL ever written ABSENT (every `Exits applied` reads
`SL none`) | DD cap firing ABSENT | `FORFEITED` ABSENT | spread refusal ABSENT |
deviation refusal ABSENT | schema mismatch ABSENT | stuck ticket at end ABSENT
(`Sequence fully closed - back to FLAT`).

**Transient broker ERRORs, four of them, all self-resolving:** 10029 `frozen` on
close/modify (x3) and 10036 `position closed` (x1), each immediately followed by a
successful liveness attribution. These are the TP-race paths the EA already names
as benign; none left a stuck ticket.
