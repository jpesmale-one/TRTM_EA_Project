//+------------------------------------------------------------------+
//|                                          TRev_TradeManager.mq5   |
//|  TRTM - TRev Trade Manager                                       |
//|                                                                  |
//|  CORE COMPLETE (Stages 1-10, all SEALED):                        |
//|   [X] Stage 1: Skeleton + StateManager + logging                 |
//|   [X] Stage 2: AdoptionEngine (+2b2 duplicate-tag watch)         |
//|   [X] Stage 3: ExitEngine core (TP / avg TP / anchored SL)       |
//|   [X] Stage 4: RecoveryEngine                                    |
//|   [X] Stage 5: GUI panel + dashboard                             |
//|   [X] Stage 6: BE + Trailing (runtime override buttons)          |
//|   [X] Stage 7: SafetyLayer + instance lock + log retention       |
//|   [X] Stage 8: Manual exit ownership (b24-b28; reconcile         |
//|                classification extended by b41, E9-M1)            |
//|                                                                  |
//|  POST-CORE HARDENING (E9 series, each gated and sealed):         |
//|   [X] E9-R1  Drawdown Auto Close (b45-b51, SEALED 2026-10-06).   |
//|             A broker-held BOUNDARY SL enforces a declared loss   |
//|             cap, so it fires even with MT5 closed. D11: the      |
//|             boundary is priced on the LIVE legs, not the         |
//|             projected grid - which is why it survives a partial  |
//|             sequence. 34 matrix rows closed on live evidence.    |
//|   [X] E9-R2  Boundary stability + manual-exit lifecycle (b52).   |
//|             D15: a DEADBAND sized as a PERCENTAGE of the         |
//|             remaining budget, because a constant in POINTS is    |
//|             not a constant in MONEY. Stops the boundary churning |
//|             when a broker re-prices tick value on a cross-quoted |
//|             pair (measured: 0.036% of tick value moved it a full |
//|             point on GBPJPY).                                    |
//|             D16: manual TP and SL are now SYMMETRIC - adopted,   |
//|             honoured, RELEASED on structural change, re-adopted. |
//|             This REVERSES the sealed b24 rule that a manual SL   |
//|             persists; a stop sized against a 1-leg sequence is   |
//|             as stale as a target sized against it.               |
//|   [X] E9-R2-C  The manual-SL classifier baseline (b53).          |
//|             D17: with Stop Loss (points) at 0 and the cap armed, |
//|             the manual-edit baseline is the BOUNDARY ITSELF -    |
//|             the stop actually in charge. Before this, baseSL     |
//|             fell to 0.0 and the detector short-circuited, so a   |
//|             trader SL was NEITHER adopted NOR refused: it was    |
//|             silently overwritten. Found live by Jeff 2026-10-14. |
//|   [X] E9-R3  D20: the cap is a CEILING, not a floor (b54).       |
//|             SUPERSEDES D6. The DD boundary takes the SL only    |
//|             when it is TIGHTER than the stop already in charge, |
//|             whoever owns it. D6 overwrote a BE floor worth      |
//|             +$0.19 with a boundary worth -$52.10 under a $52.13 |
//|             cap - a $52.29 swing on a cap nothing threatened.   |
//|             Found live by Jeff 2026-10-15; predicted at D6 Gate |
//|             1 and revisited on evidence, exactly as planned.    |
//|   [X] E9-R3-A  The KEPT line deduped correctly (b55).           |
//|             b54 keyed that log line on the drifting BOUNDARY,  |
//|             so it logged once per re-derive instead of once     |
//|             per held stop. Keyed on owner + held price now.     |
//|             R2-A's cause, reintroduced in the logging layer.    |
//|   [X] E9-R3-B  One projected-stop derivation (b56).             |
//|             The panel showed a -$52 loss at a stop sitting in   |
//|             PROFIT: both display paths priced the BOUNDARY,     |
//|             which D20 had stopped guaranteeing was the held     |
//|             stop. Three copies of one ladder became one pure    |
//|             helper - and it closes an OLDER gap found while     |
//|             fixing it: neither display ever merged the BE floor.|
//|   [X] Stage 9: Tester interactive mode (button polling)          |
//|   [X] Stage 10: Observability (guard announcements)              |
//|                                                                  |
//|  ENHANCEMENTS (all SEALED, all default OFF unless noted):        |
//|   [X] E1  lot-weighted VWAP anchor (ALWAYS on - the money basis) |
//|   [X] E4  Drawdown Reduction Tier 1 - points        (E4-b36)     |
//|   [X] E5  Drawdown Reduction Tier 2 - % of balance  (E5-b37)     |
//|   [X] E6  Drawdown Reduction Tier 3 - anchor slice  (E6-b38)     |
//|       Tiers dispatch T2 -> T1 -> T3, exactly ONE fire per tick.  |
//|   [X] b39 async-fill registration hotfix (watcher-primary)       |
//|           SEALED. Its one caveat - that WatchUntrackedLevels     |
//|           had never actually adopted - was RETIRED 2026-08-18    |
//|           when it adopted on the LIVE Cent account, unprompted.  |
//|   [X] b40 documentation-only build (comment corrections)         |
//|   [X] b41 K-4 slice comment fix + E9-M1 reconcile discriminator  |
//|           K-4: a Tier 3 slice used to BLANK the anchor's _lN_    |
//|           tag, because MT5 takes a position's comment from the   |
//|           last order to touch it and the slice order carried     |
//|           none. Found live on Vantage 2026-08-18 (Run H).        |
//|           E9-M1: reconcile adopted the EA's OWN last applied TP  |
//|           as a trader edit after a restart. State schema 4 -> 5. |
//|                                                                  |
//|  BACKLOG: E2 draggable exit lines, E3 auto-entry, E8 profit-     |
//|  funded follow-on slice, E9 broker hardening. See STATE.md.      |
//|                                                                  |
//|  Provenance convention: "Stage N (bNN)" / "E4 C-1" / "matrix     |
//|  W-3" markers throughout record WHEN and WHY code arrived and    |
//|  which sealed matrix row owns it. They are the audit trail -     |
//|  do not strip them.                                              |
//+------------------------------------------------------------------+
#property copyright "Jeff"
#property version   "1.00"
#property strict

#include <Trade\Trade.mqh>

#define TRTM_BUILD  "b60"     // internal build tag, bump per delivery

//+------------------------------------------------------------------+
//| ENUMS                                                            |
//+------------------------------------------------------------------+
enum ENUM_MM_MODE
  {
   MM_FIXED_LOT     = 0,  // Entry Lot Size (fixed)
   MM_BALANCE_RATIO = 1,  // Balance Ratio Mode
   MM_PERCENT_RISK  = 2   // Percentage Risk Mode (requires SL > 0)
  };

enum ENUM_RECOVERY_MULT_MODE
  {
   RM_INCREMENTAL          = 0,  // Incremental
   RM_FIXED                = 1,  // Fixed
   RM_MARTINGALE           = 2,  // Martingale
   RM_DEFERRED_INCREMENTAL = 3,  // Deferred Incremental
   RM_DEFERRED_MARTINGALE  = 4,  // Deferred Martingale
   RM_MANUAL               = 5   // Manual Multiplier (comma separated)
  };

enum ENUM_TRAIL_MODE
  {
   TRAIL_FIXED_DISTANCE = 0,  // Fixed Distance
   TRAIL_PREV_CANDLE    = 1   // Previous Candle High/Low
  };

//+------------------------------------------------------------------+
//| INPUTS                                                           |
//| NOTE (Stage 1): all inputs are declared so the dialog layout is  |
//| locked now. Inputs owned by later stages are INERT until that    |
//| stage lands. Ownership is tagged per section.                    |
//+------------------------------------------------------------------+
input group "=== Money Management - L1 Entry (Stage 5) ==="
input ENUM_MM_MODE InpMoneyMode        = MM_FIXED_LOT; // Money Management Mode
input double       InpEntryLotSize     = 0.01;         // Entry Lot Size (MM_FIXED_LOT)
// b60 (E10 STACK-1, Jeff 2026-12-05): open N levels on ONE button press, all at the SAME
// entry lot (S1) and all at market with NO spacing (S2). DEFAULT 1 IS LOAD-BEARING, NOT
// COSMETIC: a hard kill DETACHES the EA and inputs revert to SOURCE DEFAULTS on re-attach
// (observed 2026-12-03), so a post-kill re-attach degrades to single-level entry - the SAFE
// direction. Matrix F-3 holds default 1 byte-identical to b59.
input int          InpEntryStackLevels = 1;            // Entry Stack Levels (1 = single L1)
input double       InpBalancePerLot    = 1000;         // Balance per 0.01 Lot (MM_BALANCE_RATIO)
input double       InpRiskPercent      = 1.0;          // Risk % per Trade (MM_PERCENT_RISK)
input long         InpMagicNumber      = 0;            // Magic Number (0 = derive from symbol)

input group "=== Adoption (Stage 2) ==="
input bool InpManageMobileTrades = false; // Manage Mobile Trades (adopt untagged manual trades - see README)

input group "=== Recovery Trade Management (Stage 4) ==="
input bool                     InpEnableRecovery    = true;          // Enable Recovery Trades
input ENUM_RECOVERY_MULT_MODE  InpRecoveryMultMode  = RM_INCREMENTAL;// Recovery Multiplier Mode
input double                   InpIncrementStep     = 0.01;          // Incremental: step per level
input double                   InpFixedRecoveryLot  = 0.01;          // Fixed: lot for all levels
input double                   InpMartingaleMult    = 2.0;           // Martingale: multiplier
input int                      InpDeferredStep      = 2;             // Deferred: levels per step
input string                   InpManualMultipliers = "1,2,5,8,12";  // Manual: multipliers (CSV)
input int                      InpRecoveryIntervalPts = 300;         // Recovery Interval (points)
input bool                     InpBarCloseEntry     = true;          // Bar Close Recovery Entry
input ENUM_TIMEFRAMES          InpRecoveryTF        = PERIOD_M15;    // Recovery Entry Timeframe
input int                      InpMaxRecoveryTrades = 0;             // Max Recovery Trades (0 = unlimited)

input group "=== Exit Rules (Stage 3 / Stage 6) ==="
input int             InpInitialTPPts   = 300;   // Initial Trade Profit (points, 0 = off)
input int             InpAvgTPPts       = 200;   // Recovery Avg TP Target (points, 0 = off)
input int             InpStopLossPts    = 0;     // Stop Loss (points, 0 = off, anchored to lowest level)
input bool            InpEnableBE       = false; // Enable Break-Even SL (default; button overrides per sequence)
input int             InpBETriggerPts   = 100;   // BE Trigger (points profit from avg entry)
input int             InpBEOffsetPts    = 30;    // BE Offset (points from avg, profit side)
input bool            InpBEAutoAdjust   = true;  // Auto Adjust BE for swaps/fees
input bool            InpEnableTrailing = false; // Enable Trailing Stop (default; button overrides per sequence)
input int             InpTrailDistPts   = 100;   // Trailing Distance (points)
input ENUM_TRAIL_MODE InpTrailMode      = TRAIL_FIXED_DISTANCE; // Trail Stop Mode
input int             InpMinTrailStepPts= 10;    // Min Step to Update SL (points)
input bool            InpTrailBarClose  = false; // Trail on Bar Close Only
input ENUM_TIMEFRAMES InpTrailTF        = PERIOD_M15; // Trailing Timeframe

input group "=== Drawdown Reduction - Tier 1 (E4) ==="
input bool InpEnableTier1       = false; // Enable Tier 1 (point-based basket close)
input int  InpTier1MinTrades    = 4;     // Tier 1: Min Trades to Activate (open count, Gate A)
input int  InpTier1MinProfitPts = 150;   // Tier 1: Min Profit (points/lot, Gate B; symbol-relative)

input group "=== Drawdown Reduction - Tier 2 (E5) ==="
input bool   InpEnableTier2        = false; // Enable Tier 2 (percent-of-balance basket close)
input int    InpTier2MinTrades     = 4;     // Tier 2: Min Trades to Activate (open count, Gate A)
input double InpTier2ProfitPercent = 1.0;   // Tier 2: Min group profit, % of account BALANCE (Gate B)

input group "=== Drawdown Reduction - Tier 3 (E6) ==="
input bool   InpEnableTier3        = false; // Enable Tier 3 (partial-lot anchor slice)
input int    InpTier3MinTrades     = 4;     // Tier 3: Min Trades to Activate (open count, Gate A)
input int    InpTier3MinProfitPts  = 200;   // Tier 3: Min sliced-group margin (points/lot, Gate B; symbol-relative)
input double InpTier3MinLots       = 0.02;  // Tier 3: Min anchor lots to be slice-eligible (T3-O3)
input double InpTier3ClosePercent  = 50.0;  // Tier 3: slice = this % of the anchor's lots (T3-O4)

input group "=== Filters & Safety (Stage 7) ==="
input bool   InpSpreadFilter   = true;  // Spread Filter (recovery entries only)
input int    InpMaxSpreadPts   = 80;    // Max Spread (points)
input bool   InpDeviationFilter= true;  // Max Deviation Filter (recovery entries only)
input int    InpMaxDeviationPts= 15;    // Max Deviation (points)
input bool   InpEnableDDClose  = false; // Enable Drawdown Auto Close
input double InpMaxDDPercent   = 0.0;   // Max DD in % of Balance (0 = off)
input double InpMaxDDUSD       = 0.0;   // Max DD in USD (0 = off)

input group "=== Tester (Stage 9) ==="
input int  InpTesterNudgePts = 50; // [TESTER] Pending-line nudge step (points, clamped >=1)

input group "=== System (Stage 1) ==="
input bool InpLogToFile   = true;  // Write logs to daily file
input bool InpRunSelfTest = true;  // Run state persistence self-test on init
input int  InpLogRetentionDays = 14; // Delete own logs older than N days (0 = keep forever)

//+------------------------------------------------------------------+
//| CONSTANTS                                                        |
//+------------------------------------------------------------------+
#define TRTM_TAG              "TRTM"
#define TRTM_DIR_BASE         "TRTM\\"          // under MQL5\Files\
#define TRTM_STATE_SCHEMA     6                 // v6: +unmanaged[] (b60, E10 A-11)  // bump on breaking state format change
// b60 (E10, Jeff 2026-12-05): THE BUMP b43 DECLINED, TAKEN DELIBERATELY. :216 below records
// why b43 refused 5 -> 6 ("a schema bump DISCARDS the file (610)"). Jeff chose it anyway, with
// the cost on the table, because "once unmanaged, never adopted" CANNOT BE DERIVED: the
// boundary test (opened >= adoptionTime) covers every case EXCEPT a trade opened while MMT was
// OFF during a live sequence, after which MMT is switched ON (matrix A-11). That ONE row is the
// entire reason this field exists - if A-11 is ever cut, delete unmanaged[] and derive instead.
// *** DEPLOY b60 ON A FLAT SEQUENCE: the v5 file is discarded once (:689) and adoptionTime is
// reset to now, which MOVES THE BOUNDARY the rule depends on. ***
#define TRTM_MAX_LEVELS       64                // hard array bound, not a trading limit
// b43 (E9-Q2-D1, Jeff's call 2026-10-02): how long an UNKNOWN record is held before it is
// deleted. An UNKNOWN ticket is one MT5 has NOT affirmed closed - not selectable, and no
// closing deal in history. The record is KEPT so a live position can never be orphaned by a
// momentary bad read; the bound stops a genuinely vanished ticket living in the file forever.
// AGED FROM the state file's existing lastSaved field - deliberately NOT a new per-ticket
// timestamp, because that would need schema 5 -> 6 and a schema bump DISCARDS the file (610),
// destroying the very adoptedL1 record this build protects. A CONSTANT, not an input (B-4).
#define TRTM_UNKNOWN_MAX_AGE_SEC  7776000         // 90 days

// b52 (E9-R2 D15): the DD-boundary DEADBAND threshold, as a PERCENTAGE OF THE REMAINING BUDGET.
// *** DECLARED HERE, NOT BESIDE DD_OFFSET_PTS, AND THE REASON IS A COMPILE ERROR I MADE. ***
// My first b52 put it next to DD_OFFSET_PTS in the E9-R1 block (~line 4130) because that is where
// it belongs by TOPIC. It does not compile there: the deadband CONSUMES it inside EnforceExits at
// ~line 2060, two thousand lines EARLIER. A #define is a PREPROCESSOR directive - unlike a
// function or a file-scope global, which MQL5 resolves forward across the whole file, a macro
// exists only from its own line onward. "undeclared identifier 'DD_RESTEP_PCT'", Gate Zero, b52.
// THE LESSON, because this file has three different ordering rules and they are NOT the same:
//   functions        - forward references RESOLVE (ReleaseManualExits is called above its body)
//   globals          - forward references RESOLVE (Log() at 359 reads g_cfgCapture from 3499)
//   #define macros    - forward references DO NOT RESOLVE. Define before first use, always.
// WHY A PERCENTAGE AND NOT POINTS - the arithmetic decided this at Gate 1, not taste. Jeff first
// chose a fixed POINT threshold (the InpMinTrailStepPts precedent). Recomputing the money cost
// killed it: money-per-point scales with LOTS, so a 25-point deadband costs 0.67% of a $47.11 cap
// on GBPJPY at 0.02 lots but 12.50% of a $20 cap on a 4-leg XAUUSD sequence at 0.10 lots.
// A CONSTANT IN POINTS IS NOT A CONSTANT IN MONEY, and a fixed point deadband is cheapest exactly
// where the sequence is shallow and most expensive exactly where it is DEEPEST - the wrong way
// round for a loss cap. As a percentage of the remaining budget the cost is EXACTLY this figure
// of the cap at every depth, on every instrument, by construction.
// A CONSTANT, not a 4th input: Stage 1 froze the dialog layout and DD_OFFSET_PTS set the
// precedent for resolving this class of value in code rather than in the dialog.
#define DD_RESTEP_PCT   0.5

// Log levels
#define LOG_INFO   0
#define LOG_WARN   1
#define LOG_ERROR  2

// Stage 7 (b22): instance-lock heartbeat. The owner stamps _HB every
// LOCK_HB_REFRESH_SEC from OnTimer; an acquirer treats the lock as DEAD
// when the stamp is older than LOCK_HB_STALE_SEC even if the owner chart
// still exists (chart-alive/EA-dead hole, evidenced Stage 7 kill tests).
// 6x margin: a busy-but-alive EA can never be usurped (matrix B4).
// Clock: TimeLocal() on both ends - globals are per-terminal, and the
// terminal clock keeps running on weekends (matrix B3), unlike TimeCurrent.
#define LOCK_HB_REFRESH_SEC  10
#define LOCK_HB_STALE_SEC    60

// Stage 7 (b22): pre-lock log buffer. Lines produced before file logging
// enables (init banner, lock branch) are held here and flushed to the file
// the moment it opens - the file log is blind to startup otherwise
// (found Stage 7 Run 1: lock evidence lived only in the Experts tab).
// On a REFUSED init the buffer dies with the instance (matrix D2) - the
// lines were already Print()ed to the Experts tab, nothing is silent.
#define PRELOCK_BUF_MAX 50
string g_preLockBuf[PRELOCK_BUF_MAX];
int    g_preLockN       = 0;
int    g_preLockDropped = 0;   // lines dropped past the cap (marker on flush, matrix D3)

//+------------------------------------------------------------------+
//| SEQUENCE STATE                                                   |
//| Everything needed to describe one managed trade sequence.        |
//| Reconstructable-from-terminal fields are rebuilt on init;        |
//| non-reconstructable flags are the reason this struct persists.   |
//+------------------------------------------------------------------+
struct SequenceState
  {
   // --- identity ---
   int      schema;             // state file schema version
   string   symbol;             // chart symbol at save time
   long     magic;              // EA magic
   // --- sequence (reconstructable, stored for cross-check only) ---
   int      direction;          // 0 = flat, 1 = buy, -1 = sell
   int      levelCount;         // number of live levels
   ulong    tickets[TRTM_MAX_LEVELS];
   int      levels[TRTM_MAX_LEVELS];   // level number per ticket (parsed from comment)
   // --- non-reconstructable flags (the real payload) ---
   double   baseLot;            // L1 original volume: recovery lot base (survives L1 close)
   bool     adoptedL1;          // L1 is an external (magic 0) trade adopted via comment tag
   bool     trailOverride;      // button-enabled trailing (per sequence)
   bool     beOverride;         // button-enabled BE (per sequence)
   bool     trailingActive;     // trail trigger already hit; TP removed; toggle-off refused
   bool     beApplied;          // BE SL already placed; toggle-off refused
   // --- Stage 8 (b24): manual exit ownership (matrix D2/D7) ---
   double   manualTP;           // trader-owned TP (0 = not owned). Releases on structural
                                // events: level add / level close / trail-arm.
   double   manualSL;           // trader-owned SL (0 = not owned). b52 (E9-R2 D16): RELEASES on
                                // structural change, SYMMETRICALLY WITH manualTP. The b24 rule
                                // that it "PERSISTS across structure changes (trader's risk
                                // statement + level budget)" is RETIRED - a stop sized against a
                                // 1-leg sequence is as stale as a target sized against it.
                                // Also ends on flat / re-edit / BE-trail supersession.
   // --- b41 (E9M1-D1): the EA's OWN last applied exits, PERSISTED ---
   double   lastAppliedTP;      // last TP the EA itself successfully applied (0 = none).
                                // Persisted so the b25/M7-8 discriminator can see ACROSS an
                                // init: without it reconcile reads the EA's own stale write
                                // as a trader edit (E9-M1, proven Run H 2026-08-18).
   double   lastAppliedSL;      // same, SL side.
   datetime adoptionTime;       // when L1 was adopted; intervals evaluated from here forward
   datetime lastCloseTime;      // when the previous sequence fully closed (stale-tag gate)
   // --- b60 (E10 MMT-2, schema v6): THE UNMANAGED VERDICT, PERSISTED ---
   // Jeff's boundary rule (2026-12-05): a ticket is judged ONCE, when first seen, and the
   // verdict NEVER changes. "all tickets that will be tagged as unmanaged should not be
   // adopted ever." That cannot be DERIVED: opened >= adoptionTime covers every case EXCEPT
   // a trade opened while MMT was OFF during a live sequence, after which MMT is switched ON
   // (matrix A-11). THAT ONE ROW IS WHY THIS FIELD EXISTS. If A-11 is ever cut, delete this
   // and derive from adoptionTime instead - and the schema can go back to 5.
   int      unmanagedCount;
   ulong    unmanaged[TRTM_MAX_LEVELS];
   datetime lastSaved;
  };

//+------------------------------------------------------------------+
//| GLOBALS                                                          |
//+------------------------------------------------------------------+
SequenceState g_state;
long          g_magic       = 0;
string        g_symbolNorm  = "";     // normalized chart symbol, e.g. XAUUSD
string        g_stateFile   = "";     // TRTM\state_SYMBOL_MAGIC.json
int           g_logHandle   = INVALID_HANDLE;
string        g_logDate     = "";     // yyyymmdd of the open log file (daily rotation)
bool          g_fileLogEnabled = false; // true only after instance lock acquired
bool          g_logFileFailed  = false; // sticky: one open-failure disables file logging

//+------------------------------------------------------------------+
//| LOGGING                                                          |
//| Every failure or skip in this EA MUST route through Log().       |
//| Daily rotation: one file per day, opened lazily, rotated on the  |
//| first log call after midnight.                                   |
//+------------------------------------------------------------------+
string LogLevelText(const int level)
  {
   if(level == LOG_WARN)  return "WARN ";
   if(level == LOG_ERROR) return "ERROR";
   return "INFO ";
  }

void LogRotateIfNeeded()
  {
   if(!InpLogToFile || !g_fileLogEnabled || g_logFileFailed)
      return;
   string today = TimeToString(TimeCurrent(), TIME_DATE); // yyyy.mm.dd
   StringReplace(today, ".", "");
   if(today == g_logDate && g_logHandle != INVALID_HANDLE)
      return;
   if(g_logHandle != INVALID_HANDLE)
     {
      FileClose(g_logHandle);
      g_logHandle = INVALID_HANDLE;
     }
   string path = TRTM_DIR_BASE + "log_" + g_symbolNorm + "_" +
                 (string)g_magic + "_" + today + ".log";
   g_logHandle = FileOpen(path, FILE_READ | FILE_WRITE | FILE_TXT | FILE_ANSI | FILE_SHARE_READ);
   if(g_logHandle == INVALID_HANDLE)
     {
      // Log file unavailable: fall back to terminal log only, but SAY so.
      PrintFormat("[%s][ERROR] cannot open log file '%s' (err %d) - file logging disabled this session",
                  TRTM_TAG, path, GetLastError());
      g_logFileFailed = true;
      return;
     }
   FileSeek(g_logHandle, 0, SEEK_END);
   g_logDate = today;
   LogCleanup();   // b22: retention pass on every new file open (init + daily
                   // rotation) - recursion-safe: Log() -> rotate returns early
                   // now that today's file is open.
  }

//+------------------------------------------------------------------+
//| LOG RETENTION (Stage 7, b22)                                     |
//| Deletes ONLY this instance's own files:                          |
//|   log_<SYMBOL>_<MAGIC>_YYYYMMDD.log                              |
//| Date parsed from the FILENAME (file attributes lie after copies).|
//| Anything that does not parse cleanly is SKIPPED, never deleted   |
//| (matrix E3). State files and other symbols/magics untouched      |
//| (E4/E7). 0 = keep forever (E2). Failures WARN and continue (E6). |
//+------------------------------------------------------------------+
void LogCleanup()
  {
   if(InpLogRetentionDays <= 0)
      return;
   string prefix = "log_" + g_symbolNorm + "_" + (string)g_magic + "_";
   string mask   = TRTM_DIR_BASE + prefix + "*.log";
   datetime cutoff = TimeCurrent() - (datetime)InpLogRetentionDays * 86400;
   int deleted = 0;
   string oldestKept = "";
   string fname;
   long   search = FileFindFirst(mask, fname);
   if(search == INVALID_HANDLE)
      return;   // nothing matches - nothing to do, silence is correct here (E2 spirit)
   do
     {
      // Defensive re-check: the mask should guarantee this, but a delete
      // must never ride on an assumption about FileFindFirst semantics
      // (some builds return names with the subdirectory prefixed - strip it).
      if(StringFind(fname, TRTM_DIR_BASE) == 0)
         fname = StringSubstr(fname, StringLen(TRTM_DIR_BASE));
      if(StringFind(fname, prefix) != 0 || StringLen(fname) != StringLen(prefix) + 12)
         continue;                                   // E3: not our exact pattern - skip
      string dpart = StringSubstr(fname, StringLen(prefix), 8);   // yyyymmdd
      bool digits = true;
      for(int i = 0; i < 8; i++)
         if(StringGetCharacter(dpart, i) < '0' || StringGetCharacter(dpart, i) > '9')
           { digits = false; break; }
      if(!digits)
         continue;                                   // E3: malformed date - skip
      datetime fdate = StringToTime(StringSubstr(dpart, 0, 4) + "." +
                                    StringSubstr(dpart, 4, 2) + "." +
                                    StringSubstr(dpart, 6, 2));
      if(fdate == 0)
         continue;                                   // E3: unparseable - skip
      if(fdate >= cutoff)
        {
         if(oldestKept == "" || dpart < oldestKept) oldestKept = dpart;
         continue;                                   // E5: in window - keep
        }
      if(FileDelete(TRTM_DIR_BASE + fname))
         deleted++;
      else
         Log(LOG_WARN, StringFormat("Log cleanup: cannot delete '%s' (err %d) - continuing", fname, GetLastError()));   // E6
     }
   while(FileFindNext(search, fname));
   FileFindClose(search);
   if(deleted > 0)
      Log(LOG_INFO, StringFormat("Log cleanup: %d file(s) older than %dd deleted%s",
                                 deleted, InpLogRetentionDays,
                                 oldestKept != "" ? " (oldest kept: " + oldestKept + ")" : ""));   // E1
  }

void Log(const int level, const string msg)
  {
   if(g_cfgCapture && level == LOG_ERROR && g_cfgReason == "")
      g_cfgReason = msg;   // b17: first validation error -> warning row
   string line = StringFormat("[%s][%s] %s", TRTM_TAG, LogLevelText(level), msg);
   Print(line);
   string stamped = TimeToString(TimeCurrent(), TIME_DATE | TIME_SECONDS) + " " + line;
   // b22 (D1/D3): before the lock, hold the line for the file - Print above
   // already reached the Experts tab, so nothing is ever silent.
   if(InpLogToFile && !g_fileLogEnabled && !g_logFileFailed)
     {
      if(g_preLockN < PRELOCK_BUF_MAX) g_preLockBuf[g_preLockN++] = stamped;
      else                             g_preLockDropped++;
      return;
     }
   LogRotateIfNeeded();
   if(g_logHandle != INVALID_HANDLE)
     {
      // b22 (D1): startup lines buffered pre-lock go in first, once, in order.
      if(g_preLockN > 0)
        {
         for(int i = 0; i < g_preLockN; i++)
            FileWrite(g_logHandle, g_preLockBuf[i]);
         if(g_preLockDropped > 0)
            FileWrite(g_logHandle, StringFormat("[%s][WARN ] (%d pre-lock line(s) truncated - buffer cap %d)",
                                                TRTM_TAG, g_preLockDropped, PRELOCK_BUF_MAX));
         g_preLockN = 0;
         g_preLockDropped = 0;
        }
      FileWrite(g_logHandle, stamped);
      FileFlush(g_logHandle);
     }
  }

//+------------------------------------------------------------------+
//| SYMBOL NORMALIZATION                                             |
//| "XAUUSD.m", "pro.XAUUSD", "XAUUSDmicro" -> comparable core.      |
//| Used by: magic derivation + state-file naming (Stage 1), tag     |
//| matching (Stage 2), and the b39 admission filter's symbol test   |
//| (E9-P2 - IsAdoptableOurPosition compares NORMALIZED, matching    |
//| RebuildLiveMap, not the raw _Symbol the registration paths used  |
//| through b38).                                                    |
//| RULE: separators (. - _ /) are DROPPED, letters upper-cased.     |
//| So XAUUSD+ -> XAUUSD but XAUUSD.s -> XAUUSDS (the 's' survives). |
//| Since magic + state filename derive from this, two brokers whose |
//| gold normalizes IDENTICALLY would share both. Observed live:     |
//| Doo XAUUSD.s -> XAUUSDS (magic 715358), Vantage XAUUSD+ ->       |
//| XAUUSD (758105) - they CANNOT collide. See W-7 in STATE.md.      |
//+------------------------------------------------------------------+
string NormalizeSymbol(const string raw)
  {
   string out = "";
   for(int i = 0; i < StringLen(raw); i++)
     {
      ushort c = StringGetCharacter(raw, i);
      if((c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9'))
         out += ShortToString(c);
      else if(c >= 'a' && c <= 'z')
         out += ShortToString((ushort)(c - 32));
      // separators (. - _ /) dropped
     }
   return out;
  }

//+------------------------------------------------------------------+
//| MAGIC DERIVATION                                                 |
//| Deterministic from normalized symbol ONLY (not chart ID):        |
//| same symbol always regenerates the same magic, surviving both    |
//| terminal restarts and chart re-creation. Range: 700000-799999.   |
//+------------------------------------------------------------------+
long DeriveMagic(const string symbolNorm)
  {
   ulong h = 1469598103934665603; // FNV-1a 64-bit offset basis
   for(int i = 0; i < StringLen(symbolNorm); i++)
     {
      h ^= (ulong)StringGetCharacter(symbolNorm, i);
      h *= 1099511628211;
     }
   return (long)(700000 + (h % 100000));
  }

//+------------------------------------------------------------------+
//| STATE: DEFAULTS                                                  |
//+------------------------------------------------------------------+
void StateReset(SequenceState &s)
  {
   s.schema        = TRTM_STATE_SCHEMA;
   s.symbol        = g_symbolNorm;
   s.magic         = g_magic;
   s.direction     = 0;
   s.levelCount    = 0;
   ArrayInitialize(s.tickets, 0);
   ArrayInitialize(s.levels, 0);
   s.baseLot        = 0.0;
   s.adoptedL1      = false;
   s.trailOverride  = false;
   s.beOverride     = false;
   s.trailingActive = false;
   s.beApplied      = false;
   s.manualTP       = 0.0;
   s.manualSL       = 0.0;
   s.lastAppliedTP  = 0.0;   // b41
   s.lastAppliedSL  = 0.0;   // b41
   s.adoptionTime   = 0;
   s.lastCloseTime  = 0;   // callers that reset after a close must re-set this AFTER StateReset
   // b60 (E10 A-14): the unmanaged verdicts are PER SEQUENCE. On flat they go with the rest
   // of the state - "from the moment L1 is created" means a new boundary starts clean.
   s.unmanagedCount = 0;
   ArrayInitialize(s.unmanaged, 0);
   s.lastSaved      = 0;
  }

//+------------------------------------------------------------------+
//| STATE: SERIALIZE (flat JSON, hand-rolled - fixed schema)         |
//+------------------------------------------------------------------+
string StateToJson(const SequenceState &s)
  {
   string tickets = "", levels = "";
   for(int i = 0; i < s.levelCount && i < TRTM_MAX_LEVELS; i++)
     {
      if(i > 0) { tickets += ","; levels += ","; }
      tickets += (string)s.tickets[i];
      levels  += (string)s.levels[i];
     }
   string unmgd = "";   // b60 (E10 schema v6)
   for(int i = 0; i < s.unmanagedCount && i < TRTM_MAX_LEVELS; i++)
     {
      if(i > 0) unmgd += ",";
      unmgd += (string)s.unmanaged[i];
     }
   string json = "{";
   json += "\"schema\":"         + (string)s.schema + ",";
   json += "\"symbol\":\""       + s.symbol + "\",";
   json += "\"magic\":"          + (string)s.magic + ",";
   json += "\"direction\":"      + (string)s.direction + ",";
   json += "\"levelCount\":"     + (string)s.levelCount + ",";
   json += "\"tickets\":["       + tickets + "],";
   json += "\"levels\":["        + levels + "],";
   json += "\"baseLot\":"        + DoubleToString(s.baseLot, 8) + ",";
   json += "\"adoptedL1\":"      + (s.adoptedL1      ? "true" : "false") + ",";
   json += "\"trailOverride\":"  + (s.trailOverride  ? "true" : "false") + ",";
   json += "\"beOverride\":"     + (s.beOverride     ? "true" : "false") + ",";
   json += "\"trailingActive\":" + (s.trailingActive ? "true" : "false") + ",";
   json += "\"beApplied\":"      + (s.beApplied      ? "true" : "false") + ",";
   json += "\"manualTP\":"       + DoubleToString(s.manualTP, 8) + ",";
   json += "\"manualSL\":"       + DoubleToString(s.manualSL, 8) + ",";
   json += "\"lastAppliedTP\":"  + DoubleToString(s.lastAppliedTP, 8) + ",";
   json += "\"lastAppliedSL\":"  + DoubleToString(s.lastAppliedSL, 8) + ",";
   json += "\"adoptionTime\":"   + (string)((long)s.adoptionTime) + ",";
   json += "\"lastCloseTime\":"  + (string)((long)s.lastCloseTime) + ",";
   json += "\"unmanaged\":["     + unmgd + "],";   // b60 (E10 schema v6)
   json += "\"lastSaved\":"      + (string)((long)TimeCurrent());
   json += "}";
   return json;
  }

//+------------------------------------------------------------------+
//| STATE: PARSE HELPERS (fixed known schema; not a generic parser)  |
//+------------------------------------------------------------------+
bool JsonFindRaw(const string json, const string key, string &raw)
  {
   string needle = "\"" + key + "\":";
   int p = StringFind(json, needle);
   if(p < 0)
      return false;
   p += StringLen(needle);
   int endComma = StringFind(json, ",", p);
   int endBrace = StringFind(json, "}", p);
   int e = (endComma >= 0 && endComma < endBrace) ? endComma : endBrace;
   if(e < 0)
      return false;
   raw = StringSubstr(json, p, e - p);
   StringTrimLeft(raw);
   StringTrimRight(raw);
   return true;
  }

bool JsonGetLong(const string json, const string key, long &val)
  {
   string raw;
   if(!JsonFindRaw(json, key, raw)) return false;
   val = StringToInteger(raw);
   return true;
  }

bool JsonGetDouble(const string json, const string key, double &val)
  {
   string raw;
   if(!JsonFindRaw(json, key, raw)) return false;
   val = StringToDouble(raw);
   return true;
  }

bool JsonGetBool(const string json, const string key, bool &val)
  {
   string raw;
   if(!JsonFindRaw(json, key, raw)) return false;
   val = (StringFind(raw, "true") >= 0);
   return true;
  }

bool JsonGetString(const string json, const string key, string &val)
  {
   string raw;
   if(!JsonFindRaw(json, key, raw)) return false;
   StringReplace(raw, "\"", "");
   val = raw;
   return true;
  }

bool JsonGetArray(const string json, const string key, long &arr[], int &count)
  {
   string needle = "\"" + key + "\":[";
   int p = StringFind(json, needle);
   if(p < 0)
      return false;
   p += StringLen(needle);
   int e = StringFind(json, "]", p);
   if(e < 0)
      return false;
   string body = StringSubstr(json, p, e - p);
   count = 0;
   if(StringLen(body) == 0)
      return true;
   string parts[];
   int n = StringSplit(body, ',', parts);
   for(int i = 0; i < n && i < TRTM_MAX_LEVELS; i++)
     {
      arr[i] = StringToInteger(parts[i]);
      count++;
     }
   return true;
  }

//+------------------------------------------------------------------+
//| STATE: SAVE / LOAD / DELETE                                      |
//| Called on every state transition + init/deinit. A closed         |
//| sequence writes a FLAT MARKER (levelCount 0 + lastCloseTime),    |
//| never deletes the file - that marker anchors the stale-tag       |
//| adoption gate across restarts (b2).                              |
//+------------------------------------------------------------------+
bool StateSave(const SequenceState &s)
  {
   int h = FileOpen(g_stateFile, FILE_WRITE | FILE_TXT | FILE_ANSI);
   if(h == INVALID_HANDLE)
     {
      Log(LOG_ERROR, StringFormat("StateSave failed: cannot open '%s' (err %d)", g_stateFile, GetLastError()));
      return false;
     }
   FileWriteString(h, StateToJson(s));
   FileClose(h);
   return true;
  }

bool StateLoad(SequenceState &s)
  {
   if(!FileIsExist(g_stateFile))
      return false; // not an error: first run or clean shutdown after flat
   int h = FileOpen(g_stateFile, FILE_READ | FILE_TXT | FILE_ANSI);
   if(h == INVALID_HANDLE)
     {
      Log(LOG_ERROR, StringFormat("StateLoad failed: file exists but cannot open '%s' (err %d)", g_stateFile, GetLastError()));
      return false;
     }
   string json = "";
   while(!FileIsEnding(h))
      json += FileReadString(h);
   FileClose(h);

   long tmp;
   if(!JsonGetLong(json, "schema", tmp) || tmp != TRTM_STATE_SCHEMA)
     {
      Log(LOG_WARN, StringFormat("StateLoad: schema mismatch or missing (found %d, expected %d) - DISCARDING the state file. Override flags (trail/BE), manual SL ownership and any adopted-L1 record are LOST; the sequence rebuilds from broker positions. On the b41 upgrade this is EXPECTED EXACTLY ONCE - deploy on a FLAT sequence to avoid it.", (int)tmp, TRTM_STATE_SCHEMA));
      return false;
     }
   StateReset(s);
   JsonGetString(json, "symbol", s.symbol);
   if(JsonGetLong(json, "magic", tmp))        s.magic = tmp;
   if(JsonGetLong(json, "direction", tmp))    s.direction = (int)tmp;
   if(JsonGetLong(json, "levelCount", tmp))   s.levelCount = (int)tmp;

   long larr[TRTM_MAX_LEVELS];
   int  n = 0;
   if(JsonGetArray(json, "tickets", larr, n))
      for(int i = 0; i < n; i++) s.tickets[i] = (ulong)larr[i];
   if(JsonGetArray(json, "levels", larr, n))
      for(int i = 0; i < n; i++) s.levels[i] = (int)larr[i];
   // b60 (E10 schema v6): the persisted unmanaged verdicts. JsonGetArray sets n, so the
   // count is taken from the array itself rather than a separate persisted field - one
   // source of truth, and a truncated file cannot claim more entries than it holds.
   if(JsonGetArray(json, "unmanaged", larr, n))
     {
      s.unmanagedCount = (n > TRTM_MAX_LEVELS ? TRTM_MAX_LEVELS : n);
      for(int i = 0; i < s.unmanagedCount; i++) s.unmanaged[i] = (ulong)larr[i];
     }

   JsonGetDouble(json, "baseLot",      s.baseLot);
   JsonGetBool(json, "adoptedL1",      s.adoptedL1);
   JsonGetBool(json, "trailOverride",  s.trailOverride);
   JsonGetBool(json, "beOverride",     s.beOverride);
   JsonGetBool(json, "trailingActive", s.trailingActive);
   JsonGetBool(json, "beApplied",      s.beApplied);
   s.manualTP = 0.0;   // b24: explicit default BEFORE parse - MQL5 locals are
   s.manualSL = 0.0;   // not auto-initialized; absent key MUST mean "not owned" (M1-4)
   JsonGetDouble(json, "manualTP",     s.manualTP);
   JsonGetDouble(json, "manualSL",     s.manualSL);
   s.lastAppliedTP = 0.0;   // b41: same idiom - absent key MUST mean "none applied"
   s.lastAppliedSL = 0.0;
   JsonGetDouble(json, "lastAppliedTP", s.lastAppliedTP);
   JsonGetDouble(json, "lastAppliedSL", s.lastAppliedSL);
   if(JsonGetLong(json, "adoptionTime", tmp)) s.adoptionTime = (datetime)tmp;
   if(JsonGetLong(json, "lastCloseTime", tmp)) s.lastCloseTime = (datetime)tmp;
   if(JsonGetLong(json, "lastSaved", tmp))    s.lastSaved = (datetime)tmp;

   // Sanity: file must belong to this chart's symbol+magic
   if(s.symbol != g_symbolNorm || s.magic != g_magic)
     {
      Log(LOG_ERROR, StringFormat("StateLoad: file identity mismatch (file %s/%d vs chart %s/%d) - discarding",
                                  s.symbol, (int)s.magic, g_symbolNorm, (int)g_magic));
      return false;
     }
   return true;
  }

// NOTE (b2): the state file is never deleted anymore. A closed sequence
// writes a "flat marker" (levelCount=0 + lastCloseTime) which anchors the
// stale-tag adoption gate across restarts.

//+------------------------------------------------------------------+
//| ADOPTION ENGINE (Stage 2)                                        |
//| Tag format: (symbol)_l(N)_(buy|sell), e.g. xauusd_l1_sell.       |
//| Rules locked in design:                                          |
//|  - contains-based, case-insensitive matching                     |
//|  - symbol match is bidirectional contains (broker suffixes)      |
//|  - direction mismatch tag vs position -> NO adoption, error log  |
//|  - first valid tagged trade wins; others ignored (logged once)   |
//|  - adoption stamps adoptionTime: recovery intervals evaluate     |
//|    from here forward only (no-retroactive rule)                  |
//|  - TP/SL overwrite on adoption is Stage 3 (ExitEngine)           |
//| NOTE: MT5 cannot modify POSITION_MAGIC. Adopted L1 stays magic 0 |
//| forever; it is tracked by ticket in state and re-found on        |
//| restart by the tag scan in RebuildLiveMap (pass 2).              |
//+------------------------------------------------------------------+
string g_loggedKeys[];   // "context:ticket" keys already warned (log-once per condition)

// Stage 5 dashboard warning slot (in-memory, like the log-once registry):
// g_dashWarn while a sequence is live (duplicate tag / unmanaged manual),
// g_dashMMTNotice while flat (b9-1: adoptable candidate but MMT off).
string g_dashWarn      = "";
string g_dashMMTNotice = "";
int    g_flatBlockReasonLogged = 0;   // Stage10-b30: 0 none,1 GuardA,2 GuardB,3 GuardC - flat-block file-WARN dedupe (transient; restart re-announces once)

// b45 (E9-R1): forward declarations. MQL5 compiles single-pass, and the R1 block
// lives near SequenceFloatingPnL - BELOW its callers. EnforceExits (the SL owner,
// D2/D6) and the four STRUCTURAL hook sites (liveness prune, level register, Tier 3
// slice, init) all sit above the definitions.
void   AnnounceDDBoundary(const string trigger);
double EffectiveDDCap();
double SequenceRealisedLoss();
double DDBoundaryPrice(int &levelsAfforded, bool &closeNow, double &travelPtsOut);

// b52 (E9-R2 D16): the manual-exit lifecycle needs two globals VISIBLE EARLY, because
// ReleaseManualExits sits at the Stage 8 block (~1240) while one of its callers - the liveness
// prune - sits above it. MQL5 requires a global to be DECLARED before any use, so they are
// declared here with the other early globals rather than beside their logical owners.
// g_manualDetectSkipOnce IS NOT NEW - it is the sealed b24/M7 flag, MOVED UP from its old
// position below DetectManualExitEdits so ReleaseManualExits can set it. Behaviour unchanged:
// set by ReconcileManualExits (restart) and now ALSO by ReleaseManualExits (C-8); consumed once
// by the next DetectManualExitEdits pass.
bool   g_manualDetectSkipOnce = false;
// F-2 (matrix): the manual SL value most recently RELEASED, handed to the enforce pass so it can
// state the money delta if the SUCCESSOR stop turns out to be LOOSER. A release must never widen
// risk silently - that was b24's whole reason for persisting a manual SL, and D16 only retires
// the persistence, NOT the duty to say so. 0.0 = nothing pending.
double g_pendingReleasedSL    = 0.0;
// b52: ReleaseManualExits is called from the liveness prune ABOVE its definition.
void   ReleaseManualExits(const string trigger);

bool AlreadyLogged(const string key)
  {
   for(int i = 0; i < ArraySize(g_loggedKeys); i++)
      if(g_loggedKeys[i] == key)
         return true;
   int n = ArraySize(g_loggedKeys);
   ArrayResize(g_loggedKeys, n + 1);
   g_loggedKeys[n] = key;
   return false;
  }

// Parses "(symbol)_l(N)_(buy|sell)" out of a comment (extra broker text
// before/after tolerated). Returns false if no valid tag found.
bool ParseTag(const string comment, string &symPart, int &level, int &dir)
  {
   string c = comment;
   StringToLower(c);
   int p = StringFind(c, "_l");
   while(p >= 0)
     {
      int q = StringFind(c, "_", p + 2);
      if(q > p + 2)
        {
         string numPart = StringSubstr(c, p + 2, q - (p + 2));
         bool numeric = StringLen(numPart) > 0;
         for(int i = 0; i < StringLen(numPart) && numeric; i++)
           {
            ushort ch = StringGetCharacter(numPart, i);
            if(ch < '0' || ch > '9') numeric = false;
           }
         if(numeric)
           {
            string tail = StringSubstr(c, q + 1);
            int d = 0;
            if(StringFind(tail, "buy") == 0)  d = 1;
            if(StringFind(tail, "sell") == 0) d = -1;
            if(d != 0)
              {
               symPart = NormalizeSymbol(StringSubstr(c, 0, p));
               level   = (int)StringToInteger(numPart);
               dir     = d;
               return true;
              }
           }
        }
      p = StringFind(c, "_l", p + 2);
     }
   return false;
  }

// Bidirectional contains: chart GBPAUDS matches tag gbpaud and vice versa.
bool TagSymbolMatches(const string tagSym)
  {
   if(StringLen(tagSym) == 0)
      return false;
   return (StringFind(g_symbolNorm, tagSym) >= 0 || StringFind(tagSym, g_symbolNorm) >= 0);
  }

// Shared adoption action for tagged and untagged paths.
void AdoptPosition(const ulong ticket, const int posDir, const bool untagged, const string comment)
  {
   datetime keepLastClose = g_state.lastCloseTime;
   StateReset(g_state);
   g_state.lastCloseTime = keepLastClose;
   g_state.direction    = posDir;
   g_state.levelCount   = 1;
   g_state.tickets[0]   = ticket;
   g_state.levels[0]    = 1;
   g_state.adoptedL1    = true;
   g_state.baseLot      = PositionGetDouble(POSITION_VOLUME);
   g_state.adoptionTime = TimeCurrent();
   ResetExitEnforcement();
   // b52 (E9-R2, matrix B-1..B-8): *** CLASSIFY THE EXITS THE POSITION ALREADY CARRIES. ***
   // THIS IS THE R2-B ROOT FIX. AdoptPosition was THE ONLY registration path that inherited a
   // position's exits and recorded NOTHING about them. RegisterButtonL1 opens its own position
   // (0/0 exits, nothing to classify); ReconcileManualExits classifies explicitly on restart.
   // ADOPTION IS THE ONE PATH THAT CAN INHERIT A TRADER'S EXITS - AND IT WAS THE ONE PATH THAT
   // IGNORED THEM. ResetExitEnforcement() above cleared the enforcement baseline (correct), which
   // left manualTP/manualSL at 0 and lastAppliedTP/SL at 0, so the values sitting on the broker
   // were owned by nobody.
   // WHAT THAT COST, OBSERVED LIVE 2026-10-13 ON GBPJPY: a trader TP of 210.132 was adopted at
   // 07:05 and recorded nowhere. TEN HOURS LATER, when L2 opened, DetectManualExitEdits saw a
   // broker TP differing from BOTH the new computed target (209.403) and lastAppliedTP (still 0)
   // and adopted it as a FRESH TRADER EDIT - "Manual TP 210.132 ADOPTED (was 209.403)". The b25
   // discriminator could not help: it compares against lastAppliedTP, which adoption never
   // populated. The release that should have fired on the level add WAS a no-op, because
   // manualTP was 0 at that moment.
   // B-3: TP AND SL ARE CLASSIFIED INDEPENDENTLY, and the GBPJPY ticket is exactly why - it
   // carried a TRADER TP (210.132) and an EA-DERIVED DD BOUNDARY SL (205.722). TWO OWNERS ON ONE
   // TICKET. Classifying "the exits" as a unit would have mislabelled one of them.
   double adoptTP = PositionGetDouble(POSITION_TP);
   double adoptSL = PositionGetDouble(POSITION_SL);
   if(adoptTP > 0.0)
     {
      g_state.manualTP      = adoptTP;   // the trader owns it until the next structural change
      g_state.lastAppliedTP = adoptTP;   // and the b25 discriminator can now SEE it (B-8)
      g_lastAppliedTP       = adoptTP;
     }
   if(adoptSL > 0.0)
     {
      g_state.manualSL      = adoptSL;
      g_state.lastAppliedSL = adoptSL;
      g_lastAppliedSL       = adoptSL;
     }
   if(adoptTP > 0.0 || adoptSL > 0.0)
     {
      // The ticket is ARMED: it carries values the EA now knows about, so a LATER change to them
      // is a genuine trader edit and must be detected as one. Without this the b2 "fresh position"
      // rule would keep skipping the ticket in DetectManualExitEdits.
      MarkExitsApplied(ticket);
      Log(LOG_INFO, StringFormat("Adoption: the position already carries %s%s%s - ADOPTED as trader-owned and honoured until the next structural change, then the enabled engines take over (E9-R2 D16).",
                                 adoptTP > 0.0 ? "TP " + DoubleToString(adoptTP, _Digits) : "",
                                 (adoptTP > 0.0 && adoptSL > 0.0) ? " and " : "",
                                 adoptSL > 0.0 ? "SL " + DoubleToString(adoptSL, _Digits) : ""));
     }
   // B-4: a 0/0 position classifies NOTHING and this whole block is silent - the common case,
   // byte-identical to b51.
   CancelOwnPendingOrders("sequence started (adoption)");   // P8: never let our pending fill into a live sequence
   StateSave(g_state);
   LogStructure();
   Log(LOG_INFO, StringFormat("ADOPTED %sL1: ticket %I64u %s %.2f lots @ %s (comment '%s'). Exits apply next tick.",
                              untagged ? "UNTAGGED " : "", ticket, posDir > 0 ? "BUY" : "SELL",
                              PositionGetDouble(POSITION_VOLUME),
                              DoubleToString(PositionGetDouble(POSITION_PRICE_OPEN), _Digits),
                              comment));
   if(untagged)
      Alert(StringFormat("TRTM %s: adopted UNTAGGED manual trade %I64u as L1", g_symbolNorm, ticket));
  }

// Scans for an external tagged L1 to adopt. Only called when FLAT.
// b39 (E9-P6): SILENT test for "TryAdopt would adopt something this tick".
// Side-effect free by contract - no logging, no AlreadyLogged registry writes, no
// state change - because it runs BEFORE TryAdopt on the same tick and must not
// consume its one-shot WARNs or double-report anything.
// Mirrors BOTH of TryAdopt's branches, in the same order and with the same gates:
//   (1) tagged magic-0 L1: parseable tag, not stale, level 1, symbol match, direction
//       agrees;  (2) the MMT untagged fallback: strictly magic 0, untagged, not stale.
// MUST be kept in step with TryAdopt. It exists only so the flat-state L2+ seed can
// YIELD to adoption (matrix F-3) instead of stealing the anchor from a real L1.
bool AdoptionCandidateExists()
  {
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(PositionGetInteger(POSITION_MAGIC) == g_magic) continue;
      if(PositionGetString(POSITION_SYMBOL) != _Symbol) continue;
      string symPart; int level, tagDir;
      bool tagged = ParseTag(PositionGetString(POSITION_COMMENT), symPart, level, tagDir);
      if(g_state.lastCloseTime > 0 &&
         (datetime)PositionGetInteger(POSITION_TIME) < g_state.lastCloseTime)
         continue;   // stale-tag gate, both branches
      if(tagged)
        {
         if(level != 1) continue;
         if(!TagSymbolMatches(symPart)) continue;
         int posDir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
         if(posDir != tagDir) continue;
         return true;                                   // branch 1: tagged L1
        }
      if(InpManageMobileTrades && PositionGetInteger(POSITION_MAGIC) == 0)
         return true;                                   // branch 2: MMT untagged fallback
     }
   return false;
  }

// If nothing tagged qualifies and InpManageMobileTrades is on, falls back to
// the OLDEST untagged, strictly magic-0 manual position (mobile workflow:
// the standard MT5 mobile app has no comment field).
void TryAdopt()
  {
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0)
         continue;
      if(PositionGetInteger(POSITION_MAGIC) == g_magic)
         continue;   // our own trades are not adoption candidates
      if(PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;   // primary filter: must be this chart's instrument

      string comment = PositionGetString(POSITION_COMMENT);
      string symPart; int level, tagDir;
      if(!ParseTag(comment, symPart, level, tagDir))
         continue;   // untagged manual trade: none of our business

      // Stale-tag gate: only positions opened AFTER the previous sequence
      // fully closed are adoptable. A duplicate tagged mid-sequence is
      // automatically stale once that sequence ends - it can never queue.
      if(g_state.lastCloseTime > 0 &&
         (datetime)PositionGetInteger(POSITION_TIME) < g_state.lastCloseTime)
        {
         if(!AlreadyLogged("stale:" + (string)ticket))
            Log(LOG_WARN, StringFormat("Adoption: ticket %I64u tagged L1 but opened BEFORE last sequence close - stale tag, will never be auto-adopted. Close or manage it manually.", ticket));
         continue;
        }

      if(level != 1)
        {
         if(!AlreadyLogged("lvl:" + (string)ticket))
            Log(LOG_WARN, StringFormat("Adoption: ticket %I64u tagged level %d - only _l1_ tags are adoptable, ignored", ticket, level));
         continue;
        }
      if(!TagSymbolMatches(symPart))
        {
         if(!AlreadyLogged("sym:" + (string)ticket))
            Log(LOG_WARN, StringFormat("Adoption: ticket %I64u tag symbol '%s' does not match chart '%s' - ignored", ticket, symPart, g_symbolNorm));
         continue;
        }
      int posDir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
      if(posDir != tagDir)
        {
         if(!AlreadyLogged("dir:" + (string)ticket))
            Log(LOG_ERROR, StringFormat("Adoption REFUSED: ticket %I64u tag says %s but position is %s - direction mismatch", ticket, tagDir > 0 ? "BUY" : "SELL", posDir > 0 ? "BUY" : "SELL"));
         continue;
        }

      // First valid tagged L1 wins.
      AdoptPosition(ticket, posDir, false, comment);
      return;
     }

   // --- Untagged fallback (mobile workflow) ---
   // b9-1: the scan now runs even with Manage Mobile Trades OFF, so a
   // qualifying candidate that will NOT be adopted is announced once
   // instead of silently ignored (the silent off-switch cost real test
   // time on 2026-07-13). With MMT off, nothing is ever adopted here.
   ulong    bestTicket = 0;
   int      bestDir    = 0;
   datetime bestTime   = 0;
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0)
         continue;
      if(PositionGetInteger(POSITION_MAGIC) != 0)
         continue;   // strictly manual trades - never another EA's position
      if(PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      string symPart; int level, tagDir;
      if(ParseTag(PositionGetString(POSITION_COMMENT), symPart, level, tagDir))
         continue;   // has a tag: tagged rules already judged it, not a fallback candidate
      datetime opened = (datetime)PositionGetInteger(POSITION_TIME);
      if(g_state.lastCloseTime > 0 && opened < g_state.lastCloseTime)
        {
         // Stale WARN only matters when the fallback is armed - with MMT
         // off the trade was never a candidate, warning would be noise.
         if(InpManageMobileTrades && !AlreadyLogged("stale:" + (string)ticket))
            Log(LOG_WARN, StringFormat("Adoption: untagged ticket %I64u opened BEFORE last sequence close - stale, will never be auto-adopted", ticket));
         continue;
        }
      if(bestTicket == 0 || opened < bestTime)
        {
         bestTicket = ticket;
         bestTime   = opened;
         bestDir    = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
        }
     }
   if(bestTicket == 0)
     {
      g_dashMMTNotice = "";   // no candidate: clear the dashboard notice
      return;
     }
   if(!InpManageMobileTrades)
     {
      // b9-1: one-shot INFO + persistent dashboard notice. NOT adopted.
      if(!AlreadyLogged("mmtoff:" + (string)bestTicket))
         Log(LOG_INFO, StringFormat("Untagged manual trade %I64u qualifies for adoption but Manage Mobile Trades is OFF - it will NOT be adopted. Enable the input (or tag the trade) if TRTM should manage it.", bestTicket));
      g_dashMMTNotice = StringFormat("candidate %I64u NOT adopted: MMT off", bestTicket);
      return;
     }
   if(!PositionSelectByTicket(bestTicket))
     {
      Log(LOG_WARN, StringFormat("Adoption: untagged candidate %I64u vanished before adoption - skipped this tick", bestTicket));
      return;
     }
   g_dashMMTNotice = "";
   AdoptPosition(bestTicket, bestDir, true, PositionGetString(POSITION_COMMENT));
  }

// b20 ride-along (Jeff, after the S6-6 run): a broker-side TP/SL fill is
// the EA's OWN configured exit doing its job - logging it "closed
// externally" was a misattribution. Read the closing deal's reason from
// history; "closed externally" is reserved for manual/unknown closes.
// RETURNS (b43/E9-Q2 widened the contract - the old comment said "0 unknown/manual",
// which conflated two opposite meanings and WAS the defect):
//    1  TP fill        2  SL fill        3  stop-out
//    0  CLOSED: a closing deal EXISTS, its reason is simply not TP/SL/SO (manual close).
//   -1  NO CLOSING DEAL FOUND - history is unavailable or carries no DEAL_ENTRY_OUT.
//       This is an ABSENCE OF EVIDENCE, not a close. Callers MUST NOT delete on it.
int ClosingDealReason(const ulong posTicket, double &closePx)
  {
   closePx = 0.0;
   if(!HistorySelectByPosition((long)posTicket))
      return -1;   // b43: history unavailable != closed. NO EVIDENCE.
   for(int d = HistoryDealsTotal() - 1; d >= 0; d--)
     {
      ulong deal = HistoryDealGetTicket(d);
      if(deal == 0) continue;
      if((ENUM_DEAL_ENTRY)HistoryDealGetInteger(deal, DEAL_ENTRY) != DEAL_ENTRY_OUT)
         continue;
      closePx = HistoryDealGetDouble(deal, DEAL_PRICE);
      switch((ENUM_DEAL_REASON)HistoryDealGetInteger(deal, DEAL_REASON))
        {
         case DEAL_REASON_TP: return 1;
         case DEAL_REASON_SL: return 2;
         case DEAL_REASON_SO: return 3;
         default:             return 0;   // a closing deal EXISTS - manual close, a REAL close
        }
     }
   return -1;   // b43: no DEAL_ENTRY_OUT in history. NO EVIDENCE, not a close.
  }

// E9-Q2 (A-1/A-6, b43): THE ONE place that answers "has MT5 AFFIRMED this ticket is gone?".
// Returns true ONLY on affirmative evidence of closure (a closing deal exists). An ABSENCE
// of evidence returns FALSE, and that is what keeps the record alive.
// 2026-09-18 23:54:59: an unpopulated position cache at init was read as "closed while EA
// was offline"; StateReset + StateSave then destroyed the adoptedL1 record for ticket
// 2940935091, which ran with no TP, no SL and no recovery for FIVE DAYS. Nothing had
// closed - all nine positions reappeared on 09-21. AN ABSENCE MUST NEVER DELETE.
// Both callers (liveness and reconcile) consume THIS, so the judgement is not duplicated
// (the E9-P6 lesson).
bool TicketConfirmedClosed(const ulong ticket, int &reason, double &closePx)
  {
   reason = ClosingDealReason(ticket, closePx);
   return (reason >= 0);   // -1 = no closing deal = UNKNOWN = NOT confirmed closed
  }

//+------------------------------------------------------------------+
//| b60 (E10 MMT-2): THE UNMANAGED REGISTER - Jeff's boundary rule.   |
//| "all tickets that will be tagged as unmanaged should not be       |
//| adopted ever" (Jeff, 2026-12-05). The verdict is taken ONCE, at   |
//| first sight, and persisted (schema v6) so it cannot flip when the |
//| inputs change mid-sequence (matrix A-11/A-12).                    |
//+------------------------------------------------------------------+
bool IsUnmanagedTicket(const ulong ticket)
  {
   for(int i = 0; i < g_state.unmanagedCount; i++)
      if(g_state.unmanaged[i] == ticket)
         return true;
   return false;
  }

// Records the verdict. Idempotent: a ticket already on the register is not re-added,
// so this is safe to call every tick from the scanner. Returns true on a NEW entry,
// which is also the "log it once" signal.
bool MarkUnmanaged(const ulong ticket)
  {
   if(IsUnmanagedTicket(ticket))
      return false;
   if(g_state.unmanagedCount >= TRTM_MAX_LEVELS)
     {
      // The register is bounded for the same reason tickets[] is. Say so rather than
      // silently stop recording - an unrecorded verdict is one that can flip later.
      if(!AlreadyLogged("unmgdfull:" + (string)ticket))
         Log(LOG_ERROR, StringFormat("Unmanaged register FULL (%d) - ticket %I64u is NOT recorded and its verdict will be re-evaluated on a later tick. Close some unmanaged positions or restart the sequence. (E10 A-12)",
                                     TRTM_MAX_LEVELS, ticket));
      return false;
     }
   g_state.unmanaged[g_state.unmanagedCount] = ticket;
   g_state.unmanagedCount++;
   StateSave(g_state);
   return true;
  }

// b60 (E10 A-13): drop CONFIRMED-CLOSED tickets from the register, so it cannot grow
// without bound across a long sequence.
// *** THE PRUNE MUST NOT USE A BARE ABSENCE TEST. *** E9-Q2's sealed rule is "AN ABSENCE
// MUST NEVER DELETE": TicketConfirmedClosed requires MT5 to AFFIRM the close (a closing
// deal in history), not merely fail to select the ticket. A momentary bad read must not
// silently re-admit a position the user has already been told is unmanaged.
void PruneUnmanaged()
  {
   bool changed = false;
   for(int i = g_state.unmanagedCount - 1; i >= 0; i--)
     {
      ulong tk = g_state.unmanaged[i];
      if(PositionSelectByTicket(tk))
         continue;                      // still open: keep the verdict
      int    reason  = -1;
      double closePx = 0.0;
      if(!TicketConfirmedClosed(tk, reason, closePx))
         continue;                      // UNKNOWN, not confirmed closed - KEEP (E9-Q2)
      for(int j = i; j < g_state.unmanagedCount - 1; j++)
         g_state.unmanaged[j] = g_state.unmanaged[j + 1];
      g_state.unmanagedCount--;
      g_state.unmanaged[g_state.unmanagedCount] = 0;
      changed = true;
      Log(LOG_INFO, StringFormat("Unmanaged ticket %I64u confirmed closed - removed from the register (E10 A-13)", tk));
     }
   if(changed)
      StateSave(g_state);
  }

// Verifies all tracked tickets still exist at the broker. Externally
// closed levels are removed (logged); empty sequence -> back to FLAT.
void CheckSequenceLiveness()
  {
   bool changed = false;
   for(int i = g_state.levelCount - 1; i >= 0; i--)
     {
      if(PositionSelectByTicket(g_state.tickets[i]))
         continue;
      if(WasEAClosed(g_state.tickets[i]))   // b9-2: EA's own market close
         Log(LOG_INFO, StringFormat("Liveness: L%d ticket %I64u closed by EA (market close) - removed from sequence", g_state.levels[i], g_state.tickets[i]));
      else
        {
         // b20: broker-side exits attributed as what they are.
         // b43 (E9-Q2, A-1/C-1/C-2): reason -1 means MT5 has NOT affirmed closure - the
         // position is not selectable AND history carries no closing deal. That is an
         // ABSENCE of evidence, and through b42 this branch DELETED the ticket anyway
         // while calling it "closed externally". Without this gate the reconcile fix at
         // the flat branch would be DEFEATED ON THE NEXT TICK: reconcile keeps the record
         // at init and liveness prunes it moments later.
         double cpx = 0.0;
         int reason = 0;
         if(!TicketConfirmedClosed(g_state.tickets[i], reason, cpx))
           {
            // One-shot per ticket per init: liveness runs EVERY tick, so an unthrottled
            // WARN would flood the log (C-2). The text names what is NOT known and claims
            // NO cause - "closed externally" is exactly the false claim b43 removes (C-1).
            if(!AlreadyLogged("unkticket:" + (string)g_state.tickets[i]))
               Log(LOG_WARN, StringFormat("Liveness: L%d ticket %I64u is NOT selectable and has NO closing deal in history - MT5 has not confirmed it closed, so the record is KEPT (E9-Q2). No cause is asserted. If the position is genuinely gone the record expires after %d days.",
                                          g_state.levels[i], g_state.tickets[i], TRTM_UNKNOWN_MAX_AGE_SEC / 86400));
            continue;   // KEEP it: do not remove, do not shift the arrays, do not save
           }
         if(reason == 1)
            Log(LOG_INFO, StringFormat("Liveness: L%d ticket %I64u TP hit @ %s - removed from sequence", g_state.levels[i], g_state.tickets[i], DoubleToString(cpx, _Digits)));
         else if(reason == 2)
            Log(LOG_INFO, StringFormat("Liveness: L%d ticket %I64u SL hit @ %s - removed from sequence", g_state.levels[i], g_state.tickets[i], DoubleToString(cpx, _Digits)));
         else if(reason == 3)
            Log(LOG_WARN, StringFormat("Liveness: L%d ticket %I64u STOP-OUT @ %s (margin call) - removed from sequence", g_state.levels[i], g_state.tickets[i], DoubleToString(cpx, _Digits)));
         else
            Log(LOG_WARN, StringFormat("Liveness: L%d ticket %I64u closed externally (manual/unknown) - removed from sequence", g_state.levels[i], g_state.tickets[i]));
        }
      for(int j = i; j < g_state.levelCount - 1; j++)
        {
         g_state.tickets[j] = g_state.tickets[j + 1];
         g_state.levels[j]  = g_state.levels[j + 1];
        }
      g_state.levelCount--;
      changed = true;
     }
   if(!changed)
      return;
   if(g_state.levelCount > 0)
     {
      ReleaseManualExits("level close");   // b24 hook, b52/D16: now releases BOTH exits (the M7-4 "SL persists" note is retired)
      // b45 (E9-R1 D-4/D-5/D-7): a leg closed - manual, TP/SL, or any of the three
      // DD-reduction tiers. The budget and the leg set both changed, so the boundary
      // re-derives. After a PROFITABLE tier close the remaining budget GROWS and the
      // boundary may move AWAY from price - correct per D5, and this is the line that
      // makes that explainable.
      AnnounceDDBoundary("a level closed");
      LogStructure();
     }
   if(g_state.levelCount == 0)
     {
      Log(LOG_INFO, "Sequence fully closed - back to FLAT, overrides reset to input defaults, flat marker saved");
      datetime closeTime = TimeCurrent();
      StateReset(g_state);
      g_state.lastCloseTime = closeTime;   // stale-tag gate anchor
      ResetExitEnforcement();
      ArrayResize(g_eaClosed, 0);          // b9-2: attribution list is per-sequence
      StateSave(g_state);                  // flat marker (schema v3)
     }
   else
      StateSave(g_state);
  }

// While a sequence is active: any OTHER magic-0 position carrying a valid
// L1 tag is a user mistake waiting to happen. It is NOT managed and (thanks
// to the stale-tag gate) will NOT be auto-adopted later. Warn once, loudly.
void WatchDuplicateTags()
  {
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0)
         continue;
      if(PositionGetInteger(POSITION_MAGIC) == g_magic)
         continue;
      if(PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      bool tracked = false;
      for(int j = 0; j < g_state.levelCount; j++)
         if(g_state.tickets[j] == ticket) { tracked = true; break; }
      if(tracked)
         continue;
      string symPart; int level, tagDir;
      bool hasTag = ParseTag(PositionGetString(POSITION_COMMENT), symPart, level, tagDir);
      if(hasTag)
        {
         if(level != 1 || !TagSymbolMatches(symPart))
            continue;
         g_dashWarn = StringFormat("DUP L1 TAG %I64u - not managed", ticket);   // Stage 5 warning row (dup outranks unmanaged)
         if(AlreadyLogged("dup:" + (string)ticket))
            continue;
         Log(LOG_WARN, StringFormat("DUPLICATE L1 TAG: ticket %I64u carries an L1 tag but sequence L1 is ticket %I64u. This position is NOT managed by TRTM and will NOT be auto-adopted. Close or manage it manually.", ticket, g_state.tickets[0]));
         Alert(StringFormat("TRTM %s: duplicate L1 tag on ticket %I64u - NOT managed!", g_symbolNorm, ticket));
        }
      else if(PositionGetInteger(POSITION_MAGIC) == 0)
        {
         // b60 (E10 MMT-2): THE ABSORB BRANCH. Through b59 this warned and refused; the
         // premise was "every manual trade on this symbol belongs to TRTM, and one that
         // appears mid-sequence is unmanaged". Jeff's boundary rule (2026-12-05) splits
         // that premise in two: a trade opened INSIDE the boundary in the SAME direction
         // is the next level; everything else is unmanaged, PERMANENTLY.
         //
         // THE VERDICT IS TAKEN ONCE AND PERSISTED. A ticket already on the register is
         // never re-judged, so flipping InpManageMobileTrades mid-sequence cannot promote
         // a trade that was unmanaged when it appeared (matrix A-11/A-12).
         if(IsUnmanagedTicket(ticket))
           {
            if(StringFind(g_dashWarn, "DUP") != 0)
               g_dashWarn = StringFormat("UNMANAGED manual %I64u", ticket);
            continue;
           }
         // --- the four tests, in Jeff's own order ---
         string why = "";
         if(!InpManageMobileTrades)
            why = "Manage Mobile Trades is OFF";
         else if(g_state.adoptionTime > 0 &&
                 (datetime)PositionGetInteger(POSITION_TIME) < g_state.adoptionTime)
            // OUTSIDE THE BOUNDARY. Covers both "open before the EA attached" (matrix
            // A-10) and a leftover from a previous sequence: the boundary starts when
            // L1 is created, and nothing older than that belongs to this sequence.
            why = "opened BEFORE this sequence began (outside the boundary)";
         else
           {
            int posDir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
            if(posDir != g_state.direction)
               why = "opposite direction to the live sequence (a hedge is not a level)";
           }
         if(why != "")
           {
            if(StringFind(g_dashWarn, "DUP") != 0)
               g_dashWarn = StringFormat("UNMANAGED manual %I64u", ticket);
            if(MarkUnmanaged(ticket))
              {
               Log(LOG_WARN, StringFormat("UNMANAGED MANUAL TRADE: ticket %I64u - %s. It is NOT managed and will NEVER be auto-adopted, even if the configuration changes (E10 A-11). Close or manage it manually.", ticket, why));
               Alert(StringFormat("TRTM %s: unmanaged manual trade %I64u - NOT managed!", g_symbolNorm, ticket));
              }
            continue;
           }
         // --- ABSORB. Inside the boundary, same direction, MMT on. ---
         // D4: take the user's lot UNRESIZED and say what the ladder would have opened,
         // so the divergence is visible in the evidence rather than silent. The ladder
         // figure is computed ONLY when baseLot is known - ComputeLevelLot logs its own
         // ERROR at baseLot <= 0, and this must not manufacture one just to build a
         // log line.
         double gotLot = PositionGetDouble(POSITION_VOLUME);
         int    nextLv = 0;
         for(int k = 0; k < g_state.levelCount; k++)
            if(g_state.levels[k] > nextLv) nextLv = g_state.levels[k];
         nextLv++;
         double wouldBe = (g_state.baseLot > 0.0) ? ComputeLevelLot(nextLv) : 0.0;
         // rawLvl -1 makes AdoptUntrackedLevel assign maxLvl+1 itself (D3). The level is
         // NOT computed here for the adopt call - nextLv above is for the log only, and
         // duplicating the resolution would let the two copies drift.
         if(AdoptUntrackedLevel(ticket, -1, "Mobile pickup"))
           {
            if(wouldBe > 0.0 && MathAbs(wouldBe - gotLot) > 0.0000001)
               Log(LOG_WARN, StringFormat("Mobile pickup: absorbed ticket %I64u at ITS OWN %.2f lots; the ladder would have opened %.2f for L%d. Lot ladder is UNCHANGED (baseLot %.2f) - the next EA level still measures from L1 (E10 D2/D4).",
                                          ticket, gotLot, wouldBe, nextLv, g_state.baseLot));
            else
               Log(LOG_INFO, StringFormat("Mobile pickup: absorbed ticket %I64u at %.2f lots (E10 D4).", ticket, gotLot));
            if(StringFind(g_dashWarn, "DUP") != 0)
               g_dashWarn = "";   // absorbed: it is a level now, not a warning
           }
        }
     }
  }

//+------------------------------------------------------------------+
//| EXIT ENGINE (Stage 3)                                            |
//| Policy A: computed values are truth. Manual TP/SL REMOVALS are   |
//| reverted with a WARN. NOTE Stage 8 (b24-b28) superseded the      |
//| blanket "all manual edits are reverted" rule: a non-zero manual  |
//| edit is now CLASSIFIED - adopted into manualTP/manualSL and      |
//| propagated, or refused with a reason. See DetectManualExitEdits. |
//| (E2 draggable exit lines remains backlog - see STATE.md.)        |
//| ALL EXIT PATHS ARE LIVE: L1 Initial TP, multi-level avg TP,      |
//| anchored SL with re-anchoring to the lowest surviving level,     |
//| BE (Stage 6), trailing ratchet (Stage 6).                        |
//| E1: the TP/BE/trail anchor is the LOT-WEIGHTED VWAP, not the     |
//| simple mean - one money basis, ComputeWeightedVWAP owns it.      |
//+------------------------------------------------------------------+
CTrade g_trade;

// In-memory enforcement state, MIRRORED into the state file since b41.
// HISTORICAL NOTE so this is not misread as a reversal: the original comment here said
// these were "deliberately NOT persisted: under policy A a restart simply recomputes and
// re-applies (scenario S7)". POLICY A WAS RETIRED WITH b24 - that rationale was already
// dead, so b41 is not overturning a live decision, it is finishing an unfinished one.
// Without persistence the b25/M7-8 discriminator is blind across an init and reconcile
// adopts the EA's own last write as a trader edit (E9-M1, proven live Run H 2026-08-18).
double   g_lastAppliedTP  = 0.0;
double   g_lastAppliedSL  = 0.0;
int      g_modifyFails    = 0;      // consecutive failures across attempts
datetime g_nextModifyTry  = 0;      // backoff gate
bool     g_modifyAlerted  = false;  // escalation Alert fired for this episode
datetime g_lastDeferLog   = 0;      // throttle for stops-level deferral WARNs

ulong g_appliedOnce[];     // tickets that have had exits applied at least once

bool HasAppliedExits(const ulong ticket)
  {
   for(int i = 0; i < ArraySize(g_appliedOnce); i++)
      if(g_appliedOnce[i] == ticket)
         return true;
   return false;
  }

void MarkExitsApplied(const ulong ticket)
  {
   if(HasAppliedExits(ticket))
      return;
   int n = ArraySize(g_appliedOnce);
   ArrayResize(g_appliedOnce, n + 1);
   g_appliedOnce[n] = ticket;
  }

int g_prevAnchorLvl = 0;   // for SL re-anchor detection (widen rule)
int g_curAnchorLvl  = 0;   // set by ComputeTargets each pass
//--- Stage 6 (b16) engine state. Persisted flags live in SequenceState
//--- (beApplied / trailingActive); these are in-memory helpers. g_trailCand
//--- holds the last evaluated candidate so the ratchet floor still applies
//--- on ticks between bar-close evaluations.
double   g_curAvgEntry  = 0.0;   // simple avg of open entries (BE/trail ref), set by ComputeTargets
double   g_trailCand    = 0.0;   // last evaluated trail SL candidate (0 = none yet)
datetime g_lastTrailBar = 0;     // one trail evaluation per InpTrailTF bar (bar-close mode)

void ResetExitEnforcement()
  {
   ArrayResize(g_appliedOnce, 0);
   g_prevAnchorLvl = 0;
   g_curAnchorLvl  = 0;
   g_lastAppliedTP = 0.0;
   g_lastAppliedSL = 0.0;
   g_curAvgEntry   = 0.0;
   g_trailCand     = 0.0;
   g_lastTrailBar  = 0;
   g_modifyFails   = 0;
   g_nextModifyTry = 0;
   g_modifyAlerted = false;
   g_lastDeferLog  = 0;
  }

//+------------------------------------------------------------------+
//| STAGE 8 (b27): BROKER EXIT GEOMETRY GUIDANCE (init one-shot)     |
//| Found live 2026-07-17: BE trigger 100 - offset 30 = 87 pts on a  |
//| 100-pt stops-level symbol means every BE stop is born INSIDE the |
//| broker minimum and defers until price extends - the trader must  |
//| know this at CONFIG time, not discover it in a WARN mid-trade.   |
//| Guidance only (notify-never-auto-close): nothing is blocked.     |
//+------------------------------------------------------------------+
void LogBrokerExitGeometry()
  {
   // E9-Q3 (C-1..C-4): PROBE ONLY - reported, NEVER acted upon. CTrade refuses
   // PositionClosePartial outright on a NETTING account (Trade.mqh 605) and returns
   // false WITHOUT writing m_result, so the mode is load-bearing when reading any
   // slice failure. The netting GUARD is E9-O4 and stays parked: nothing below reads
   // this value, it is logged and discarded.
   long   mm     = AccountInfoInteger(ACCOUNT_MARGIN_MODE);
   string mmName = (mm == ACCOUNT_MARGIN_MODE_RETAIL_HEDGING) ? "HEDGING"
                 : (mm == ACCOUNT_MARGIN_MODE_RETAIL_NETTING) ? "NETTING" : "EXCHANGE";
   Log(LOG_INFO, StringFormat("Account margin mode: %s%s", mmName,
                              (mm == ACCOUNT_MARGIN_MODE_RETAIL_HEDGING) ? ""
                              : " - Tier 3 partial slices are NOT available in this mode (CTrade refuses them); quote this line if a slice fails"));
   if(!TerminalInfoInteger(TERMINAL_TRADE_ALLOWED))
      Log(LOG_WARN, "AutoTrading is OFF (toolbar Algo Trading button) - every entry, pending, and exit write will be rejected with 10027 until it is enabled");
   long stopsPts  = SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL);
   long freezePts = SymbolInfoInteger(_Symbol, SYMBOL_TRADE_FREEZE_LEVEL);
   long minDist   = (long)MathMax((double)stopsPts, (double)freezePts);
   if(minDist <= 0)   // Stage10-b30 (A3): 0 = broker reported none, NOT known-safe; stops are dynamic here
      Log(LOG_INFO, "Broker exit geometry (at init): no fixed stops/freeze level reported (0 pts) - but this broker's stops level is DYNAMIC (XAUUSD.s observed 20-100 pts intraday); TP/SL can still be rejected and are deferred until placeable");
   else
      Log(LOG_INFO, StringFormat("Broker exit geometry (at init): stops level %d pts, freeze level %d pts (dynamic on this broker) - TP/SL closer than %d pts to price are DEFERRED until placeable",
                                 (int)stopsPts, (int)freezePts, (int)minDist));
   if(minDist <= 0)
      return;
   int beDist = InpBETriggerPts - InpBEOffsetPts;
   if(beDist < (int)minDist)
      Log(LOG_WARN, StringFormat("BE geometry: Trigger %d - Offset %d = %d pts < broker minimum %d pts. Every BE stop will be born UNPLACEABLE and deferred; the SL-exceeded backstop still closes at the BE price, but the stop is NOT broker-held (not kill-proof). For a broker-held BE stop set Trigger >= Offset + %d pts (+ spread margin).",
                                 InpBETriggerPts, InpBEOffsetPts, beDist, (int)minDist, (int)minDist));
   if(InpTrailDistPts < (int)minDist)
      Log(LOG_WARN, StringFormat("Trail geometry: Distance %d pts < broker minimum %d pts. Every trail SL will sit inside the broker minimum and defer chronically. Set Trailing Distance >= %d pts (+ spread margin).",
                                 InpTrailDistPts, (int)minDist, (int)minDist));
  }

//+------------------------------------------------------------------+
//| b52 (E9-R2 D16): MANUAL EXIT RELEASE - NOW SYMMETRIC FOR TP AND SL|
//+------------------------------------------------------------------+
// *** THIS SUPERSEDES THE b24 ASYMMETRY. READ THE REVERSAL BEFORE EDITING. ***
// b24 locked: manual TP releases on structural change; manual SL PERSISTS, as "the trader's risk
// statement and level budget", ending only on flat / re-edit / BE-trail supersession. That rule
// is now RETIRED by E9-R2-D16 (Jeff, 2026-10-13).
// JEFF'S WORDS: "any manual TP and/or SL set should be adopted but only until a change in
// structure occurs. and if it does, all enabled functionalities should take over overriding the
// manual set. And if the user again manually adjust the TP and/or SL ... the EA should then again
// adopt it and then override when a new level opens again."
// THE RATIONALE: a stop sized against a 1-leg sequence is exactly as stale as a target sized
// against it. Once the arithmetic moves, BOTH edits were made against a structure that no longer
// exists. b24's reasoning was defensible but it left a 4-leg sequence governed by a stop chosen
// for one leg. Same shape as D11 superseding D3: overturned on intent, recorded as a supersession.
// WHY ONE FUNCTION AND NOT TWO: leaving a TP-only release and adding SL releases at the four call
// sites would put the symmetry in the CALLERS, where it can drift apart over later builds. The
// rule lives here, once.
void ReleaseManualExits(const string trigger)
  {
   bool hadTP = (g_state.manualTP > 0.0);
   bool hadSL = (g_state.manualSL > 0.0);
   // *** b57 (E9-R6 E-2): THE SKIP-ONCE FLAG ARMS ON EVERY STRUCTURAL EVENT, OWNED OR NOT. ***
   // b52's C-8 fix (its comment block is at the foot of this function) was built for precisely
   // the re-adoption mechanism that bit Jeff again on 2026-10-28 - AND IT WAS CORRECT AND
   // UNREACHABLE, because its setter sat BELOW the early return just under this line. With
   // InpInitialTPPts = 0 the classifier never ran, so manualTP was 0, so hadTP was false, so
   // this function returned here and the flag never armed. DetectManualExitEdits then read the
   // stale broker TP as a fresh trader edit on the very tick L2 opened.
   // *** A SEALED FIX CAN BE DEFEATED BY A GUARD CLAUSE ADDED ABOVE IT. ***
   // STRICT NO-OP WHERE ANYTHING IS OWNED: on those paths the hadTP/hadSL branches below already
   // armed it, so the working configuration (InpInitialTPPts > 0) does not change at all.
   // SAFETY DIRECTION, STATED BECAUSE IT IS ASYMMETRIC: arming MORE often can only SUPPRESS
   // classification for one pass - it can never adopt anything. Over-arming fails as "a genuine
   // edit is noticed one tick later"; under-arming fails as "the EA adopts its own stale value",
   // which is the defect. The safe side is the one chosen.
   g_manualDetectSkipOnce = true;
   if(!hadTP && !hadSL)
      return;   // nothing owned - no release to announce (the flag is already armed above)

   if(hadTP)
     {
      Log(LOG_WARN, StringFormat("Manual TP %s RELEASED - %s (structure changed: computed target re-asserted)",
                                 DoubleToString(g_state.manualTP, _Digits), trigger));
      g_state.manualTP = 0.0;
     }

   if(hadSL)
     {
      double releasedSL = g_state.manualSL;
      g_state.manualSL = 0.0;
      // D16-E (matrix C-11): WILL ANY ENGINE ACTUALLY TAKE THE STOP?
      // If none will, the released stop stays PHYSICALLY on the position and the EA simply stops
      // managing it. Never strip a working stop - removing one is the single unsafe direction
      // this project has consistently refused. Say so loudly instead. Identical treatment and
      // precedent to C-9 (b51), which handles the orphaned DD boundary.
      bool successor = (InpStopLossPts > 0) || InpEnableDDClose
                       || g_state.beApplied || g_state.trailingActive;
      if(!successor)
         Log(LOG_WARN, StringFormat("Manual SL %s RELEASED - %s - but NO engine owns the stop: Stop Loss (points) is 0, the drawdown cap is off, and neither BE nor trailing is active. The stop REMAINS at the broker and still protects the sequence, but the EA NO LONGER MANAGES OR RE-DERIVES it. Adjust or remove it by hand if that is not what you want. (E9-R2 D16-E)",
                                    DoubleToString(releasedSL, _Digits), trigger));
      else
         Log(LOG_WARN, StringFormat("Manual SL %s RELEASED - %s (structure changed: the enabled engines re-assert the stop). NOTE: b24 used to persist a manual SL across level adds; E9-R2 D16 retired that - a stop sized against the old structure is as stale as a target sized against it.",
                                    DoubleToString(releasedSL, _Digits), trigger));
      g_pendingReleasedSL = releasedSL;   // F-2: the enforce pass compares the successor against it
     }

   // C-8 (matrix) - *** THE ORDERING FIX, AND THE SUBTLEST LINE IN b52. ***
   // THIS IS THE b51 FAILURE MECHANISM: releases fire from WatchUntrackedLevels /
   // CheckSequenceLiveness, which run BEFORE EnforceExits in OnTick. DetectManualExitEdits then
   // sees the STALE broker value still sitting on the positions, finds it differs from both the
   // new computed target and lastApplied, and RE-ADOPTS IT AS A FRESH TRADER EDIT - on the same
   // tick the release happened. Observed live 2026-10-13: "Manual TP 210.132 ADOPTED" fired on
   // the exact tick L2 opened, ten hours after that value was first seen.
   // THE FIX REUSES THE SEALED PRECEDENT rather than inventing a mechanism: g_manualDetectSkipOnce
   // already exists for EXACTLY this problem - ReconcileManualExits sets it so the first
   // post-restart pass does not read its own classification as a trader edit. One flag, one
   // consumer, already proven. The next DetectManualExitEdits pass skips, the enforce loop writes
   // the computed values, and the pass after that sees a CLEAN baseline.
   // *** b57 (E9-R6 E-2): THE SETTER MOVED TO THE TOP OF THIS FUNCTION. SEE THE NOTE THERE. ***
   // It used to sit HERE, below the `if(!hadTP && !hadSL) return;` guard - which meant the fix
   // above was CORRECT AND UNREACHABLE whenever nothing was owned. That is exactly the EURUSD
   // case of 2026-10-28. One setter, one site, now armed before the guard can skip it.
  }

double NormalizePrice(const double price)
  {
   return NormalizeDouble(price, _Digits);
  }

// E1/E4: the LOT-WEIGHTED average entry = sum(lot_i*entry_i)/sum(lot_i), the
// financially correct basket break-even (equals the simple mean iff all lots
// are equal). E4 (C-1) makes this the SINGLE money-path basis: the helper
// below is the one code path, consumed by BOTH the sequence anchor
// (ComputeTargets -> g_curAvgEntry, drives TP/BE/trail) and the Tier 1 group
// VWAP (EvaluateBasketClose, Tier 1 branch). MUST-NOT reintroduce a second averaging basis in the
// money path (C-2). ComputeProjection keeps its own dashboard-side pass, which
// is DISPLAY, proven to match by recompute (b26/S8-25) - not a money-path
// basis. The helper is the shared lift-out drafted then parked in E1.
//
// Lot-weighted VWAP over the live tickets in tk[0..n-1]. Missing tickets are
// skipped (same liveness rule the callers use). Returns 0.0 with no live volume.
double ComputeWeightedVWAP(const ulong &tk[], const int n)
  {
   double sumWV = 0.0, sumVol = 0.0;
   for(int i = 0; i < n; i++)
     {
      if(!PositionSelectByTicket(tk[i]))
         continue;
      sumWV  += PositionGetDouble(POSITION_VOLUME) * PositionGetDouble(POSITION_PRICE_OPEN);
      sumVol += PositionGetDouble(POSITION_VOLUME);
     }
   return (sumVol > 0.0) ? sumWV / sumVol : 0.0;
  }

// E6 (Tier 3): lot-weighted VWAP of the CLOSING group where the anchor contributes
// only its SLICE volume (the lots being closed, T3-O2/T3-6), every other member its
// full live volume. Sibling of ComputeWeightedVWAP so the Tier 1/2/ComputeTargets
// basis stays byte-identical. Returns 0.0 with no live volume.
double ComputeSlicedAnchorVWAP(const ulong &tk[], const int n,
                               const ulong anchorTk, const double sliceVol)
  {
   double sumWV = 0.0, sumVol = 0.0;
   for(int i = 0; i < n; i++)
     {
      if(!PositionSelectByTicket(tk[i]))
         continue;
      double v = (tk[i] == anchorTk) ? sliceVol : PositionGetDouble(POSITION_VOLUME);
      sumWV  += v * PositionGetDouble(POSITION_PRICE_OPEN);
      sumVol += v;
     }
   return (sumVol > 0.0) ? sumWV / sumVol : 0.0;
  }

// Computes the sequence's target TP and SL from current structure.
// tp/sl of 0.0 mean "not managed" (feature disabled).
void ComputeTargets(double &tp, double &sl)
  {
   tp = 0.0;
   sl = 0.0;
   if(g_state.levelCount == 0)
      return;
   int dir = g_state.direction;

   // Anchor = entry of the LOWEST level number still present (locked rule:
   // SL anchored to lowest surviving level; L1 while it lives, then L2...).
   double anchorEntry = 0.0;
   int    minLvl      = 2147483647;
   int    counted     = 0;
   // Anchor detection stays in-loop; the lot-weighted avg now flows through the
   // shared helper below (E4 C-1). ComputeProjection keeps its own dashboard
   // pass, proven to match by recompute (C-1, verified).
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;   // liveness handles disappearance; skip this tick
      if(g_state.levels[i] < minLvl)
        {
         minLvl      = g_state.levels[i];
         anchorEntry = PositionGetDouble(POSITION_PRICE_OPEN);
        }
      counted++;
     }
   if(counted == 0)
      return;
   g_curAnchorLvl = minLvl;
   // E4 C-1: g_curAvgEntry now flows through the SHARED lot-weighted helper
   // (was an inline sum in this loop). Same tickets, same skip rule -> value is
   // byte-identical to b34 on every no-fire path (H-1/R-2 obligation).
   g_curAvgEntry  = ComputeWeightedVWAP(g_state.tickets, g_state.levelCount);   // E1: lot-weighted; BE/trail/TP reference

   if(g_state.levelCount == 1)
     {
      if(InpInitialTPPts > 0)
         tp = NormalizePrice(anchorEntry + dir * InpInitialTPPts * _Point);
     }
   else
     {
      // E1 (Gate 2 sealed 2026-07-23): TP anchor is the LOT-WEIGHTED avg
      // (g_curAvgEntry above), the financially correct basket break-even.
      // Was simple mean; equal-lot bands are unchanged (weighted==simple).
      if(InpAvgTPPts > 0)
         tp = NormalizePrice(g_curAvgEntry + dir * InpAvgTPPts * _Point);
     }
   if(InpStopLossPts > 0)
     {
      sl = NormalizePrice(anchorEntry - dir * InpStopLossPts * _Point);
      // Stage 6 ride-along (queued Stage 3 item): a computed SL at/below zero
      // is silently unplaceable. Guard B blocks this geometry on the BUTTONS
      // only - an ADOPTED trade can still reach it. Treat as off, say so once.
      if(sl <= 0.0)
        {
         if(!AlreadyLogged("sl0off:" + (string)(long)g_state.adoptionTime))
            Log(LOG_WARN, StringFormat("Computed SL is %s (<= 0) - Stop Loss treated as OFF for this sequence (adopted-trade geometry; Guard B covers buttons only)",
                                       DoubleToString(sl, _Digits)));
         sl = 0.0;
        }
     }
  }

//+------------------------------------------------------------------+
//| STAGE 6 - BE / TRAILING ENGINES (b16)                             |
//| Both engines only produce DESIRED values; EnforceExits stays the  |
//| single writer of TP/SL. Merge rule: wantSL = protective max of    |
//| {anchor SL, BE SL, trail candidate, ratchet floor}. Locked        |
//| decisions D1-D4 (see README Stage 6 design rules).                |
//+------------------------------------------------------------------+

// Most-protective of two SL prices (0 = absent). Buy: higher wins.
double ProtectiveSL(const double a, const double b, const int dir)
  {
   if(a <= 0.0) return b;
   if(b <= 0.0) return a;
   return (dir > 0) ? MathMax(a, b) : MathMin(a, b);
  }

// Points needed to cover accrued swap + commission across the sequence
// (BE Auto Adjust). Commission: entry-leg deals from history, exit leg
// estimated equal to entry (symmetric). Rounded UP to the next point.
int CostCoverPoints()
  {
   double cost = 0.0;
   double vol  = 0.0;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      ulong ticket = g_state.tickets[i];
      if(!PositionSelectByTicket(ticket))
         continue;
      vol  += PositionGetDouble(POSITION_VOLUME);
      cost -= MathMin(0.0, PositionGetDouble(POSITION_SWAP));   // only adverse swap needs cover
      if(HistorySelectByPosition(PositionGetInteger(POSITION_IDENTIFIER)))
        {
         double comm = 0.0;
         for(int d = 0; d < HistoryDealsTotal(); d++)
           {
            ulong deal = HistoryDealGetTicket(d);
            if(deal == 0) continue;
            comm += MathAbs(HistoryDealGetDouble(deal, DEAL_COMMISSION));
           }
         cost += comm * 2.0;   // entry legs found so far; exit leg estimated = entry
        }
     }
   if(cost <= 0.0 || vol <= 0.0)
      return 0;
   double tickVal = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   double tickSz  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   if(tickSz <= 0.0) tickSz = _Point;
   double perPoint = vol * tickVal * (_Point / tickSz);   // account ccy per point, whole sequence
   if(perPoint <= 0.0)
      return 0;
   return (int)MathCeil(cost / perPoint);
  }

// BE stop price for the current sequence (ref + offset [+ cost cover]).
double BEStopPrice()
  {
   if(g_curAvgEntry <= 0.0 || g_state.direction == 0)
      return 0.0;
   int pts = InpBEOffsetPts + (InpBEAutoAdjust ? CostCoverPoints() : 0);
   return NormalizePrice(g_curAvgEntry + g_state.direction * pts * _Point);
  }

// Trail activation price (D4 locked: ref + BE offset + trail distance).
double TrailActivationPrice()
  {
   if(g_curAvgEntry <= 0.0 || g_state.direction == 0)
      return 0.0;
   return NormalizePrice(g_curAvgEntry + g_state.direction * (InpBEOffsetPts + InpTrailDistPts) * _Point);
  }

// Called by EnforceExits right after ComputeTargets. Merges BE/trail into
// the desired tp/sl. Owns the one-shot trigger/activation transitions.
void ApplyProtectiveEngines(double &tp, double &sl)
  {
   if(g_state.levelCount == 0 || g_state.direction == 0 || g_curAvgEntry <= 0.0)
      return;
   int    dir      = g_state.direction;
   double profitPx = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_BID)
                               : SymbolInfoDouble(_Symbol, SYMBOL_ASK);

   //--- BE engine (D1: structural - ref + offset, cost cover on top) ---
   if(EffectiveBE())
     {
      if(!g_state.beApplied &&
         dir * (profitPx - g_curAvgEntry) >= InpBETriggerPts * _Point)
        {
         g_state.beApplied = true;   // one-time; toggle-off refused from here (locked)
         if(g_state.manualSL > 0.0)   // b27: D2 lock - manual SL ownership ends when BE arms
           {
            Log(LOG_INFO, StringFormat("Manual SL %s superseded - BE floor owns the stop from here (a TIGHTER manual edit can re-own it, M6-1)",
                                       DoubleToString(g_state.manualSL, _Digits)));
            g_state.manualSL = 0.0;
           }
         StateSave(g_state);
         double bePx = BEStopPrice();
         if(!AlreadyLogged("beapplied:" + (string)(long)g_state.adoptionTime))
            Log(LOG_INFO, StringFormat("BE TRIGGERED @ %s: SL -> %s (avg %s %s %d pts offset%s, profit side)",
                                       DoubleToString(profitPx, _Digits), DoubleToString(bePx, _Digits),
                                       DoubleToString(g_curAvgEntry, _Digits), (dir > 0) ? "+" : "-", InpBEOffsetPts,
                                       InpBEAutoAdjust ? StringFormat(" %s %d pts cost cover", (dir > 0) ? "+" : "-", CostCoverPoints()) : ""));
        }
      if(g_state.beApplied)
         sl = ProtectiveSL(sl, BEStopPrice(), dir);
     }

   //--- Trailing engine (D2: full bar-close discipline; D4: TP stays broker-
   //--- side until activation at ref + offset + distance) ---
   if(EffectiveTrail())
     {
      double evalPx = 0.0;
      bool   doEval = false;
      if(InpTrailBarClose)
        {
         datetime curBar = iTime(_Symbol, InpTrailTF, 0);
         if(curBar != g_lastTrailBar && curBar > 0)
           {
            g_lastTrailBar = curBar;          // one evaluation per bar, on its open =
            evalPx = iClose(_Symbol, InpTrailTF, 1);   // the just-CLOSED bar's close
            doEval = (evalPx > 0.0);
           }
        }
      else
        {
         evalPx = profitPx;
         doEval = true;
        }
      if(doEval)
        {
         if(!g_state.trailingActive &&
            dir * (evalPx - g_curAvgEntry) >= (InpBEOffsetPts + InpTrailDistPts) * _Point)
           {
            g_state.trailingActive = true;    // gates recovery (Stage 4 wiring); toggle-off refused (locked)
            ReleaseManualExits("trailing armed"); // b24: trail-arm is structural; b52/D16 releases BOTH
            if(g_state.manualSL > 0.0)         // b27: D2 lock - trail ratchet owns the stop from here
              {
               Log(LOG_INFO, StringFormat("Manual SL %s superseded - trail ratchet owns the stop from here (a TIGHTER manual edit becomes the ratchet floor, Stage 6 D3)",
                                          DoubleToString(g_state.manualSL, _Digits)));
               g_state.manualSL = 0.0;
              }
            StateSave(g_state);
            if(!AlreadyLogged("tractive:" + (string)(long)g_state.adoptionTime))
               Log(LOG_INFO, StringFormat("TRAILING ACTIVATED @ %s: TP removed, recovery gated, SL trails %d pts behind (%s mode)",
                                          DoubleToString(evalPx, _Digits), InpTrailDistPts,
                                          InpTrailBarClose ? EnumToString(InpTrailTF) + " bar-close" : "tick"));
           }
         if(g_state.trailingActive)
           {
            double cand = NormalizePrice(evalPx - dir * InpTrailDistPts * _Point);
            if(g_trailCand <= 0.0 || dir * (cand - g_trailCand) > 0.0)
               g_trailCand = cand;            // candidate itself never retreats
           }
        }
     }

   //--- trailing owns the exit: TP off, ratchet floor, min-step ---
   if(g_state.trailingActive)
     {
      tp = 0.0;                               // TP-exceeded close rule can never fire (IX4)
      sl = ProtectiveSL(sl, g_trailCand, dir);
      // Ratchet floor: broker SL (per D3 a manually TIGHTENED stop is adopted,
      // one-shot INFO) and the last EA-applied SL (so a manually LOOSENED stop
      // is still reverted per policy A - the WARN fires in EnforceExits).
      double brokerSL = 0.0;
      for(int i = 0; i < g_state.levelCount; i++)
        {
         if(!PositionSelectByTicket(g_state.tickets[i]))
            continue;
         brokerSL = ProtectiveSL(brokerSL, PositionGetDouble(POSITION_SL), dir);
        }
      double floorSL = ProtectiveSL(brokerSL, g_lastAppliedSL, dir);
      if(floorSL > 0.0)
        {
         double tol = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
         if(tol <= 0.0) tol = _Point;
         tol /= 2.0;
         if(brokerSL > 0.0 && g_lastAppliedSL > 0.0 &&   // b21: after a restart the floor is our OWN pre-restart SL, not a manual edit
            dir * (brokerSL - g_lastAppliedSL) > tol &&
            dir * (brokerSL - ProtectiveSL(sl, 0.0, dir)) > tol &&
            !AlreadyLogged("ratchetadopt:" + DoubleToString(brokerSL, _Digits)))
            Log(LOG_INFO, StringFormat("Manual tighter SL %s adopted as ratchet floor (D3) - trailing resumes beyond it",
                                       DoubleToString(brokerSL, _Digits)));
         if(sl <= 0.0 || dir * (floorSL - sl) > 0.0)
            sl = floorSL;                     // never retreat behind the floor
         else if(dir * (sl - floorSL) < InpMinTrailStepPts * _Point)
            sl = floorSL;                     // min-step: advance too small, hold
        }
     }
  }

// Closes every tracked position at market. Used when the computed TP is
// already exceeded by price (decision: TP is a MINIMUM acceptable exit -
// being beyond it means the target is fulfilled; market-close banks >=
// target). State cleanup is left to the liveness pass (single source of
// truth for removals).
// b9-2: every ticket this function successfully closes is recorded so the
// liveness pass attributes it as an EA close, not "closed externally".
// In-memory only (cleared when the sequence goes flat) - after a restart
// the sequence is already reconciled, so no stale attribution is possible.
ulong g_eaClosed[];   // tickets closed by the EA itself this sequence

void MarkEAClosed(const ulong ticket)
  {
   int n = ArraySize(g_eaClosed);
   ArrayResize(g_eaClosed, n + 1);
   g_eaClosed[n] = ticket;
  }

bool WasEAClosed(const ulong ticket)
  {
   for(int i = 0; i < ArraySize(g_eaClosed); i++)
      if(g_eaClosed[i] == ticket)
         return true;
   return false;
  }

// E9-Q3 (b42): CTrade's PositionClose / PositionClosePartial / PositionModify each
// return false WITHOUT writing m_result when the position is not selectable
// (Trade.mqh 474, 608, 370 - every one of them BEFORE its own ClearStructures()).
// ResultRetcode() then reports the PREVIOUS order's retcode as if it were this call's.
// OBSERVED 2026-09-22 09:25:18: a Tier 3 slice that never sent logged
// "Partial close FAILED ... (retcode 10009: done)" - 10009 was the SUCCESSFUL full
// close of L8 that preceded it. The anchor stayed full; the arithmetic proved it
// (0.56 - 0.08 - 0.09 = 0.39, and the log read 0.39, not the 0.37 a slice would give).
// CALL THIS IMMEDIATELY BEFORE THE CTrade CALL, with nothing in between: a select that
// happened earlier in the same function is already stale by the time CTrade re-checks.
bool TradeTargetLive(const ulong ticket)
  {
   return PositionSelectByTicket(ticket);
  }

// E4/E5 (X-4): one leg of a market close, extracted verbatim from
// CloseSequenceAtMarket so the whole-sequence close AND the Tier 1/Tier 2 group
// close (FireGroupClose) run the SAME sealed close path - no new close path invented.
// Caller sets magic + deviation once before looping. Returns true when the
// position is closed OR already gone via a benign 10036 race; false only on a
// genuine failure the caller must act on (Tier 1 aborts the anchor, X-2).
// 10036 does NOT MarkEAClosed: the broker exit closed it, so liveness attributes
// it via ClosingDealReason, exactly as before this lift-out.
bool CloseLegAtMarket(const ulong ticket, const int level)
  {
   if(!TradeTargetLive(ticket))   // E9-Q3 (A-1/A-3): no send -> no retcode exists
     {
      Log(LOG_WARN, StringFormat("Market close on ticket %I64u: NO ORDER SENT - position not selectable at the close call (it vanished between the caller's check and this one). No retcode is available; the previous order's is NOT this call's.", ticket));
      return false;
     }
   if(!g_trade.PositionClose(ticket))
     {
      if((int)g_trade.ResultRetcode() == 10036)   // b20: position already gone
        {
         Log(LOG_INFO, StringFormat("Market close on ticket %I64u: broker exit filled first (10036) - benign race, liveness attributes it", ticket));
         return true;
        }
      Log(LOG_ERROR, StringFormat("Market close FAILED on ticket %I64u (retcode %d: %s) - will retry while condition holds",
                                  ticket, (int)g_trade.ResultRetcode(), g_trade.ResultRetcodeDescription()));
      return false;
     }
   MarkEAClosed(ticket);   // b9-2: liveness attributes this correctly
   Log(LOG_INFO, StringFormat("Closed L%d ticket %I64u @ %s", level, ticket,
                              DoubleToString(g_trade.ResultPrice(), _Digits)));
   return true;
  }

// b41 (K4-D2): THE single definition of a level's comment tag. Lifted VERBATIM from the
// recovery-open path, which now calls this instead of building the string inline.
// ParseTag is the reader; this is the writer; they must stay in step.
// KEPT even though K-4's slice fix was PARKED out of b41 (CTrade cannot comment a close -
// see SliceLegAtMarket): the one-definition rule stands on its own merit, the extraction is
// proven behaviour-identical by filtered diff, and the E9 fix that finally tags the slice
// will call exactly this. Duplicating the format was rejected at Gate 1 as a deliberate
// repeat of the E9-P6 hazard (AdoptionCandidateExists vs TryAdopt).
string BuildLevelTag(const int level, const int dir)
  {
   string tag = g_symbolNorm;
   StringToLower(tag);
   tag += "_l" + (string)level + "_" + (dir > 0 ? "buy" : "sell");
   return tag;
  }

// E6 (Tier 3, T3-O1): partial close of ONE anchor leg (sliceVol of its lots) via the
// sealed CTrade wrapper. Sibling of CloseLegAtMarket. CRITICAL DIFFERENCE: does NOT
// MarkEAClosed - the position SURVIVES the partial close, so flagging its ticket
// would misattribute a LATER broker TP/SL close of the (eventually) full anchor as
// EA-closed. The surviving anchor needs no liveness attribution (it does not
// disappear; CheckSequenceLiveness retains it). Returns true on success OR a benign
// 10036 race; false on a genuine failure (the O7 caller logs + accepts, no retry).
bool SliceLegAtMarket(const ulong ticket, const int level, const double sliceVol)
  {
   // K-4 PARKED, NOT FIXED HERE (2026-08-19). A Tier 3 slice BLANKS the surviving anchor's
   // _lN_ position comment: MT5 shows a position's comment as that of the LAST order to
   // touch it, and this close order carries none. Proven live on Vantage (Run H, K-4 FAIL).
   // WHY NOT FIXED IN b41: CTrade CANNOT comment a close. PositionClosePartial's third
   // parameter is a ulong DEVIATION, and the implementation never sets m_request.comment -
   // so the fix needs a hand-built MqlTradeRequest + OrderSend, i.e. a SECOND close path,
   // which the sealed E4 X-4 rationale deliberately avoided. Not worth it for a defect
   // b39's O2b already contains: an unparseable tag is assigned maxLvl+1 (never 0), so the
   // anchor cannot be seized and Run H's restart rebuilt correctly. RESIDUAL RISK: on a
   // restart where the sliced anchor is scanned AFTER other levels it is assigned a HIGH
   // level, so FormBasketGroup anchors on the wrong position (SL anchoring + the next Tier 3
   // slice target). Volumes and entries are still read live, so TP/PL arithmetic stays
   // correct. -> E9, alongside O6 comment-integrity detection.
   if(!TradeTargetLive(ticket))   // E9-Q3 (A-1/A-3): THE 2026-09-22 CASE
     {
      Log(LOG_WARN, StringFormat("Tier 3 slice on ticket %I64u: NO ORDER SENT - anchor not selectable at the slice call (it WAS selectable to FireGroupClose one call earlier). Anchor is untouched. No retcode is available; the previous order's is NOT this call's.", ticket));
      return false;
     }
   if(!g_trade.PositionClosePartial(ticket, sliceVol))
     {
      if((int)g_trade.ResultRetcode() == 10036)   // position already gone (race)
        {
         Log(LOG_INFO, StringFormat("Partial close on ticket %I64u: broker exit filled first (10036) - benign race, liveness attributes it", ticket));
         return true;
        }
      Log(LOG_ERROR, StringFormat("Partial close FAILED on ticket %I64u (retcode %d: %s)",
                                  ticket, (int)g_trade.ResultRetcode(), g_trade.ResultRetcodeDescription()));
      return false;
     }
   Log(LOG_INFO, StringFormat("Tier 3: sliced L%d ticket %I64u by %.2f lot (remaining %.2f) @ %s",
                              level, ticket, sliceVol,
                              (PositionSelectByTicket(ticket) ? PositionGetDouble(POSITION_VOLUME) : 0.0),
                              DoubleToString(g_trade.ResultPrice(), _Digits)));
   // b45 (E9-R1 D-6) - THE GAP FOUND AT GATE 3, AND THE SUBTLEST TRIGGER IN D4.
   // A Tier 3 slice passes through NEITHER structural chokepoint: the ticket SURVIVES,
   // levelCount is UNCHANGED, and no ReleaseManualTP fires - so riding b24's hook alone
   // would MISS this. But the sequence's LOTS just shrank, which changes the drawdown
   // per point and therefore the boundary. Without this hook the boundary would keep
   // using PRE-SLICE lots, sit TOO FAR from price, and UNDER-ENFORCE the cap - a loss
   // cap quietly WIDER than the declared one. Hooked here, after a CONFIRMED partial.
   // b52 (E9-R2 C-7): *** THE RELEASE HOOK THE SLICE NEVER HAD. ***
   // The comment above says it in b45's own words - "no ReleaseManualTP fires" - and that was
   // stated as a REASON the DD boundary needed its own hook here. It is equally a reason the
   // MANUAL EXITS need one: the slice SHRANK the sequence's lots, so a manual TP or SL set
   // against the pre-slice structure is now stale by exactly the D16 argument. b45 hooked the
   // boundary and left the manual exits behind, because at that time b24's rule said a manual SL
   // persisted and only a level ADD released the TP. D16 retired both halves of that.
   // ORDER MATTERS: release BEFORE the announce, so the boundary is derived with ownership
   // already cleared and the announced figure is the one the enforce pass will actually write.
   ReleaseManualExits(StringFormat("Tier 3 sliced L%d by %.2f lot", level, sliceVol));
   AnnounceDDBoundary(StringFormat("Tier 3 sliced L%d by %.2f lot", level, sliceVol));
   return true;
  }

void CloseSequenceAtMarket(const string reason)
  {
   Log(LOG_INFO, StringFormat("Closing sequence at market: %s", reason));
   g_trade.SetExpertMagicNumber(g_magic);
   g_trade.SetDeviationInPoints(InpDeviationFilter ? (ulong)InpMaxDeviationPts : 1000000);
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      CloseLegAtMarket(g_state.tickets[i], g_state.levels[i]);   // E4: shared leg path
     }
  }

// Applies computed TP/SL to every tracked position (idempotent, tolerant,
// broker-constraint aware, with backoff + escalation on failures).
//+------------------------------------------------------------------+
//| STAGE 8 (b24): MANUAL EXIT EDIT DETECTION (matrix M2-M6)         |
//| Runs before want-value substitution each pass. Classifies broker |
//| -side deltas on ARMED tickets (dressed at least once - b2 rule): |
//|   non-zero edit  -> ADOPT into manualTP/manualSL + propagate     |
//|                     (WARN with risk note if exposure-increasing, |
//|                      INFO otherwise - LOG SPEC)                  |
//|   conflict (>1 distinct value, one pass) -> adopt NONE, WARN;    |
//|                     the enforce loop reverts all (M4-1)          |
//|   post-BE looser SL -> REFUSED, WARN (floor never lowers, M6-2) |
//|   trailing active -> skipped: trail engine owns SL deltas via    |
//|                     the ratchet-adopt path; TP re-add stays      |
//|                     WARN+REMOVED in the enforce loop             |
//|   removal (->0)   -> never adopted; enforce loop reverts + WARN  |
//+------------------------------------------------------------------+
// g_manualDetectSkipOnce (the b24/M7 one-pass skip) is DECLARED EARLY now - see the globals block
// near the R1 forward declarations. Its meaning is unchanged: the first pass after Reconcile, or
// after a structural release, only propagates what has ALREADY been classified; stale tickets
// must not read as trader edits. b52 (C-8) added ReleaseManualExits as a second setter.

void DetectManualExitEdits(const double compTP, const double compSL)
  {
   if(g_manualDetectSkipOnce)
     { g_manualDetectSkipOnce = false; return; }   // designed sequencing, not a silent skip: Reconcile logged the classification
   if(g_state.levelCount == 0 || g_state.direction == 0)
      return;
   double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tickVal  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   double tol      = (tickSize > 0.0 ? tickSize : _Point) / 2.0;
   int    dir      = g_state.direction;

   // b53 (E9-R2-C D19): *** ONE BOUNDARY READ PER PASS, SHARED BY TWO CONSUMERS. ***
   // Read here, used by the D17 baseline immediately below AND by the D16-C refusal gate ~80
   // lines down. b52 read it twice in this one function; both reads are pure, so two was CORRECT
   // but wasteful, and two copies of one price can drift apart under a later edit.
   // HOISTING IS SAFE FOR A NARROWER REASON THAN IT LOOKS, SO THE REASON IS RECORDED: the window
   // between here and the D16-C gate is NOT free of mutation - the manual-TP adopt branch writes
   // g_state.manualTP. It is safe because DDBoundaryPrice reads ONLY g_state.direction,
   // g_state.levelCount and g_state.tickets (whole body scanned), none of which that write
   // touches. A LATER BUILD THAT MAKES THE BOUNDARY READ MORE STATE MUST RE-CHECK THIS.
   // The InpEnableDDClose guard lives HERE, which is what makes A-5 structural: cap off -> 0.0 ->
   // no baseline, nothing classified, and the C-11/D16-E orphan case is untouched.
   int    ddLvC  = 0;
   bool   ddNowC = false;
   double ddTrC  = 0.0;
   double ddBC   = InpEnableDDClose ? DDBoundaryPrice(ddLvC, ddNowC, ddTrC) : 0.0;

   // Baseline = what the EA itself last wanted: owned manual, else computed.
   double baseTP = (g_state.manualTP > 0.0) ? g_state.manualTP : compTP;
   // *** b58 (E9-R6 D21): THE TP SIDE OF E9-R2-C. JEFF, 2026-11-30: ***
   // "In L1 if initial TP = 0 and I set a Manual TP then L1 will get my manual TP. Then when L2
   //  happens the EA should overwrite my Manual TP into the computed recovery TP regardless if
   //  Initial TP = 0 or not"
   // With InpInitialTPPts = 0 ComputeTargets never assigns tp at one level (:1531), so compTP is
   // 0; nothing owned means manualTP is 0; so baseTP is 0 and the TP gate below SHORT-CIRCUITS
   // ON `baseTP > 0.0` BEFORE EXAMINING THE EDIT. No adopt, no refuse, NO CLASSIFICATION - and
   // because nothing is ever owned, ReleaseManualExits has nothing to release at L2 either.
   // *** THERE IS NO TP-SIDE EQUIVALENT OF THE DD BOUNDARY TO FALL BACK TO. *** D17 gave baseSL
   // the boundary because a stop WAS in charge; here NOTHING is in charge, and that is the whole
   // answer: the baseline is the ABSENCE of an EA opinion, not a price. A non-zero TP on an
   // ARMED ticket is therefore the trader's, by elimination.
   // SAFE BECAUSE OF THE b2 ARMED RULE, NOT BECAUSE OF THIS FLAG: HasAppliedExits (:2002) still
   // skips a fresh 0/0 position, so this can never fire on the EA's own setup pass. And with
   // compTP == 0 the EA NEVER WRITES A TP AT ALL (EnforceExits :2516 falls through to curTP),
   // so there is no EA-written value this could mistake for a trader edit.
   bool baseTPabsent = (baseTP <= 0.0);
   double baseSL = (g_state.manualSL > 0.0) ? g_state.manualSL : compSL;
   // *** b53 (E9-R2-C D17): THE THIRD FALLBACK - THE WHOLE DEFECT IS THE ABSENCE OF THIS. ***
   // JEFF, 2026-10-14: "The Manual SL change is not being honored even though in the tighter path."
   // With InpStopLossPts = 0 ComputeTargets returns sl = 0.0 (its only assignment sits behind
   // if(InpStopLossPts > 0)), and with nothing owned manualSL is 0.0 too - so baseSL was 0.0 and
   // the SL gate below SHORT-CIRCUITED ON `baseSL > 0.0` BEFORE EVER EXAMINING THE EDIT. candSL
   // was never assigned: no adopt, no refuse, NO CLASSIFICATION AT ALL, and the enforce pass then
   // wrote the boundary over the trader's stop on the next tick.
   // THE PROOF IT WAS THE BASELINE AND NOT THE GATE: on the SAME pass, the SAME trader action on
   // the TP WAS adopted - because baseTP falls back to compTP, which is non-zero whenever
   // InpInitialTPPts > 0. Same function, same tick, opposite outcome; the only difference is that
   // one input is 300 and the other is 0.
   // PRE-EXISTING b24 CODE. Invisible until E9-R1 made the cap put a stop on the position WHILE
   // InpStopLossPts stays 0 - the feature that made the stop exist is what exposed the hole.
   // D17: the baseline must be THE STOP ACTUALLY IN CHARGE. While the cap is armed that is the
   // boundary. Same principle already sealed at b26 (manual TP display) and b48/D9 (projection).
   bool   baseSLisBoundary = false;
   if(baseSL <= 0.0 && ddBC > 0.0)
     {
      baseSL            = ddBC;
      baseSLisBoundary  = true;   // D18 reads this to say what is TRUE rather than what cannot be
     }
   if(g_state.beApplied)
     {
      double floored = ProtectiveSL(baseSL, BEStopPrice(), dir);   // post-BE the floor is the baseline
      // C-3: ProtectiveSL returns the TIGHTER of the two, so the floor wins where it is tighter.
      // If it did win, baseSL is NO LONGER the boundary and D18 must not call it one.
      if(MathAbs(floored - baseSL) > 0.0)
         baseSLisBoundary = false;
      baseSL = floored;
     }

   double candTP = 0.0, candSL = 0.0, totalLots = 0.0;
   bool   tpConflict = false, slConflict = false;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      totalLots += PositionGetDouble(POSITION_VOLUME);
      // *** b59 (E9-R7 D23): THE SECOND LOCK ON THE D21 DOOR. ***
      // b58 built D21's baseline change at the TP gate below, but it was UNREACHABLE on the
      // LIVE path for a reason that is NOT in this function: with compTP == 0 and SL off,
      // EnforceExits computes wantTP == curTP and wantSL == curSL == 0, so its idempotence
      // guard continues BEFORE MarkExitsApplied - on EVERY tick, forever. The flag can
      // therefore NEVER arm, and this guard never opens. Two independent locks, one door.
      // JOURNAL EVIDENCE 2026-11-30, ticket 1106917358: three server-ACCEPTED trader TP edits
      // (1.08757, 1.08540, 1.08259) and ZERO EA lines in response across ~3 minutes.
      // WHY BYPASSING IS SAFE HERE AND NOWHERE ELSE: the b2 rule exists so the EA cannot read
      // ITS OWN initial placement as a trader edit. With no EA opinion the EA WRITES NO TP AT
      // ALL (EnforceExits falls through to curTP), so there is nothing of its own to misread.
      // A genuinely fresh 0/0 ticket is still skipped by the `curTP > tol` term below.
      // THE GUARD IS RESTORED THE INSTANT THE EA HAS AN OPINION: at L2, ComputeTargets takes
      // the InpAvgTPPts/VWAP branch, compTP goes non-zero, baseTPabsent goes false, and this
      // reverts to the b58 condition. MarkExitsApplied then fires on the L2 write and the flag
      // self-arms permanently (g_appliedOnce is append-only, never cleared per-ticket).
      // THE SL BRANCH IS NOT COVERED BY THIS BYPASS BY DESIGN (R7 plan, SL note): baseSL has
      // the DD boundary as its third fallback (b53/D17), so a stop can be in charge even with
      // InpStopLossPts == 0 and that guard still protects something. On a ticket reached ONLY
      // through this bypass the SL branch may now run where it did not before; it stays gated
      // by its own `baseSL > 0.0 && curSL > tol` terms, so cap-off cannot fire it. Cap-ARMED
      // behaviour is matrix row A-7 - OBSERVED AND RECORDED, never assumed.
      if(!baseTPabsent && !HasAppliedExits(g_state.tickets[i]))
         continue;   // fresh position: 0/0 exits are initial placement, not an edit (b2)
      double curTP = PositionGetDouble(POSITION_TP);
      double curSL = PositionGetDouble(POSITION_SL);
      // b25 FIX (found live 2026-07-17): a candidate must differ from the
      // EA's OWN last-applied value too. After a structural recompute the
      // tickets legitimately carry the PREVIOUS computed value for one pass
      // (cur == lastApplied != new want) - that is the EA's stale write
      // awaiting rewrite, NOT a trader edit. b24 misread it as manual and
      // adopted its own value (TP oscillated adopt/release per level add;
      // SL variant would have frozen a stale anchor permanently).
      // b58 (D21): the `baseTP > 0.0` term is REPLACED by the two-case test below, and every
      // OTHER term is retained verbatim - including the b25 lastAppliedTP discriminator, which
      // is what keeps the InpInitialTPPts > 0 path bit-identical (matrix A-3, LOAD-BEARING).
      if(!g_state.trailingActive && curTP > tol &&
         (baseTPabsent || (baseTP > 0.0 && MathAbs(curTP - baseTP) > tol)) &&
         (g_lastAppliedTP <= 0.0 || MathAbs(curTP - g_lastAppliedTP) > tol))
        {
         if(candTP <= 0.0)                          candTP = curTP;
         else if(MathAbs(curTP - candTP) > tol)     tpConflict = true;
        }
      if(!g_state.trailingActive && baseSL > 0.0 && curSL > tol && MathAbs(curSL - baseSL) > tol &&
         (g_lastAppliedSL <= 0.0 || MathAbs(curSL - g_lastAppliedSL) > tol))
        {
         if(candSL <= 0.0)                          candSL = curSL;
         else if(MathAbs(curSL - candSL) > tol)     slConflict = true;
        }
     }
   if(tpConflict || slConflict)
     {
      string reverted = "";
      if(tpConflict) reverted += "TP " + DoubleToString(baseTP, _Digits);
      if(slConflict) reverted += (tpConflict ? " and " : "") + "SL " + DoubleToString(baseSL, _Digits);
      Log(LOG_WARN, StringFormat("Conflicting manual %s edits in one pass - NONE adopted, all reverted to %s. Edit ONE ticket only; the value propagates to the whole sequence (M4-1).",
                                 (tpConflict && slConflict) ? "TP and SL" : (tpConflict ? "TP" : "SL"), reverted));
     }

   bool saved = false;
   if(candTP > 0.0 && !tpConflict)
     {
      // *** b57 (E9-R6 E-3c): AN ABSENT BASELINE IS NOT A BASELINE OF ZERO. ***
      // The RISK branch below compares `dir * (candTP - baseTP) > tol`. baseTP can be 0.0 here
      // EVEN WITH InpInitialTPPts > 0 - the pass right after a release, before the enforce loop
      // rewrites the target. With baseTP == 0 that comparison is meaningless, AND IT IS
      // DIRECTION-DEPENDENT. Recomputed (candTP 1.11278, baseTP 0, tol = _Point/2):
      //    dir = +1 (BUY)  -> +1.11278 > tol -> FIRES, prints "target moved 111278 pts farther"
      //    dir = -1 (SELL) -> -1.11278 < tol -> silent
      // FOUND BY RECOMPUTING THE COMPARISON, NOT BY READING IT. Never observed live because the
      // EURUSD sequence of 2026-10-28 was a SELL - the half that stays silent. A BUY in the same
      // situation would emit a six-digit point figure and a bogus RISK warning.
      // Branching on the absent baseline FIRST makes that unreachable by construction: the new
      // branch cannot emit a point delta at all. Says what is TRUE rather than printing a price
      // that does not exist - D18 precedent (b53).
      if(baseTP <= 0.0)
         Log(LOG_INFO, StringFormat("Manual TP %s ADOPTED - no EA target was active at this moment, so there was nothing to compare against; propagating to all %d position(s). Releases on the next level add/close or trail-arm, after which the computed target takes over.",
                                    DoubleToString(candTP, _Digits), g_state.levelCount));
      else if(dir * (candTP - baseTP) > tol)
         Log(LOG_WARN, StringFormat("Manual TP %s ADOPTED (was %s) - RISK: target moved %d pts farther from price; the sequence must run further before banking (trader's responsibility)",
                                    DoubleToString(candTP, _Digits), DoubleToString(baseTP, _Digits),
                                    (int)MathRound(MathAbs(candTP - baseTP) / _Point)));
      else
         Log(LOG_INFO, StringFormat("Manual TP %s ADOPTED (was %s) - propagating to all %d position(s); releases on level add/close or trail-arm",
                                    DoubleToString(candTP, _Digits), DoubleToString(baseTP, _Digits), g_state.levelCount));
      g_state.manualTP = candTP;
      saved = true;
     }
   if(candSL > 0.0 && !slConflict)
     {
      // b52 (E9-R2 D16-C, matrix C-3/C-4): *** A MANUAL SL MAY ONLY TIGHTEN THE DD BOUNDARY. ***
      // D6 says the armed boundary OWNS the SL and may even overwrite a tighter manual stop with
      // a looser price. D16-C NARROWS that for MANUAL EDITS ONLY: a manual stop INSIDE the cap is
      // honoured until the next structural change; a manual stop BEYOND the cap is REFUSED,
      // because honouring it would breach the loss cap the trader declared.
      // THIS PRESERVES JEFF'S LOCKED PRINCIPLE OF 2026-10-06: *** THE CAP IS SACRED AND THE GRID
      // ABIDES BY IT *** - while still letting the trader tighten inside it.
      // *** D16-D LIVES HERE BY CONSTRUCTION, AND IT IS THE SUBTLE HALF. *** This gate is in the
      // MANUAL-EDIT path only. The EA's OWN re-derivation never passes through
      // DetectManualExitEdits, so when a DD-reduction tier closes a leg and D5 re-derives the
      // boundary LOOSER, that is untouched and remains correct. Jeff raised the distinction
      // unprompted and it is arithmetic, not judgement: replaying the sealed D-5/D-6 tester event,
      // the post-slice boundary loses $206.62 but the tier had BANKED +$8.24, so total exposure is
      // $198.38 against a $200 cap - STILL INSIDE. A manual widening has no such offsetting
      // realised gain; it simply spends budget that was never released.
      bool ddRefuse = false;
      // b53 (D19): uses ddBC HOISTED at the top of this function - one read, one value, two
      // consumers. The InpEnableDDClose guard moved into that hoist, so ddBC is 0.0 when the
      // cap is off and this gate is skipped exactly as it was before.
      if(ddBC > 0.0)
        {
         bool looserThanCap = (dir > 0) ? (candSL < ddBC) : (candSL > ddBC);
         if(looserThanCap)
           {
            ddRefuse = true;
            Log(LOG_WARN, StringFormat("Manual SL %s REFUSED - it is LOOSER than the drawdown boundary %s, so honouring it would breach the $%.2f cap (E9-R2 D16-C: the cap is sacred; a manual stop may only TIGHTEN inside it). Reverting. Tighten the stop, or raise the cap if more room is genuinely wanted.",
                                       DoubleToString(candSL, _Digits), DoubleToString(ddBC, _Digits), EffectiveDDCap()));
           }
        }
      if(ddRefuse)
        {
         // refused: fall through without adopting, exactly as the BE-floor refusal does
        }
      else if(g_state.beApplied && dir * (candSL - BEStopPrice()) <= tol)
         Log(LOG_WARN, StringFormat("Manual SL %s REFUSED - at/below BE floor %s (engines own once armed; the floor never lowers - M6-2). Reverting.",
                                    DoubleToString(candSL, _Digits), DoubleToString(BEStopPrice(), _Digits)));
      else
        {
         // *** b53 (E9-R2-C D18): SAY WHAT IS TRUE, NOT WHAT CANNOT HAPPEN. ***
         // Found by VERIFYING D17 rather than assuming it, and it is why Gate 1 was worth running:
         // when baseSL IS the cap boundary, the D16-C gate above has ALREADY REFUSED every
         // candidate looser than it. So candSL is guaranteed TIGHTER than baseSL and the widen
         // test below CAN NEVER BE TRUE in that configuration. The widen WARN was written for the
         // PRE-CAP world, where baseSL was a computed SL a trader could legitimately loosen; with
         // the cap armed, loosening is refused outright and there is nothing to warn about.
         // It stays REACHABLE and UNCHANGED for the InpStopLossPts > 0 and cap-off paths (C-2).
         // The figure stated here is the one that was missing: HOW FAR INSIDE THE CAP the trader
         // has moved. Note baseSLisBoundary is cleared above if the BE floor overrode the
         // boundary, so this message never mislabels the floor as the boundary (C-3).
         if(baseSLisBoundary)
            Log(LOG_INFO, StringFormat("Manual SL %s ADOPTED - %d pts TIGHTER than the drawdown boundary %s, so it sits INSIDE the $%.2f cap (E9-R2-C D17: with Stop Loss (points) at 0 the boundary is the baseline). RELEASES at the next structural change (D16).",
                                       DoubleToString(candSL, _Digits),
                                       (int)MathRound(MathAbs(candSL - baseSL) / _Point),
                                       DoubleToString(baseSL, _Digits), EffectiveDDCap()));
         else if(dir * (baseSL - candSL) > tol)
           {
            double extraLoss = (tickSize > 0.0 ? MathAbs(baseSL - candSL) / tickSize * tickVal * totalLots : 0.0);
            Log(LOG_WARN, StringFormat("Manual SL %s ADOPTED (was %s) - RISK: max loss widened ~%.2f %s (+%d pts on %.2f lots); more recovery levels can open before the stop (trader is responsible). RELEASES at the next structural change (E9-R2 D16).",
                                       DoubleToString(candSL, _Digits), DoubleToString(baseSL, _Digits),
                                       extraLoss, AccountInfoString(ACCOUNT_CURRENCY),
                                       (int)MathRound(MathAbs(baseSL - candSL) / _Point), totalLots));
           }
         else
            Log(LOG_INFO, StringFormat("Manual SL %s ADOPTED (was %s) - tighter; note it also caps recovery depth (level budget). RELEASES at the next structural change (E9-R2 D16).",
                                       DoubleToString(candSL, _Digits), DoubleToString(baseSL, _Digits)));
         g_state.manualSL = candSL;
         saved = true;
        }
     }
   if(saved)
      StateSave(g_state);   // 14th save site: adoption is transition-current (D7)
  }

// b54 (E9-R3 D20): *** NAME THE STOP THAT IS ACTUALLY IN CHARGE. ***
// D6 labelled the owner two ways only - `g_state.manualSL > 0.0 ? "manual" : "computed"` - and
// THAT IS WHY THE 2026-10-15 22:34 BE CASE LOGGED AS "computed": the BE floor had no label of
// its own, so the most expensive instance of the D6 defect ($52.29 swing, a locked-in +$0.19
// profit replaced by a -$52.10 loss) read as a manual-SL problem for a run longer than it had
// to. A log that cannot name the owner cannot be audited.
// ORDER IS LOAD-BEARING and mirrors the real precedence in ApplyProtectiveEngines: the trail
// ratchet zeroes the TP and owns the SL outright; an owned manual stop substitutes BEFORE the
// engines run; the BE floor is merged on top via ProtectiveSL. Re-ordering these lines would
// mislabel a stop without changing any behaviour, which is the worst kind of wrong.
string SLOwnerName()
  {
   if(g_state.trailingActive) return "trail ratchet";
   if(g_state.manualSL > 0.0) return "manual";
   if(g_state.beApplied)      return "BE floor";
   return "computed";
  }

void EnforceExits()
  {
   if(g_state.levelCount == 0)
      return;
   if(g_nextModifyTry > 0 && TimeCurrent() < g_nextModifyTry)
      return;   // backoff window after a failure

   double tp, sl;
   ComputeTargets(tp, sl);
   DetectManualExitEdits(tp, sl);    // Stage 8 (b24): classify broker-side deltas (adopt/refuse/conflict)
   if(g_state.manualTP > 0.0 && !g_state.trailingActive)
      tp = g_state.manualTP;         // b24: owned TP substitutes as the want-value (matrix D4)
   if(g_state.manualSL > 0.0)
      sl = g_state.manualSL;         // b24: owned SL substitutes; engines may still tighten on top
   ApplyProtectiveEngines(tp, sl);   // Stage 6: BE/trail merge (may zero tp, tighten sl)

   // b45 (E9-R1 D2/D6): THE DRAWDOWN BOUNDARY TAKES SL OWNERSHIP.
   // Injected HERE, after b24's manual substitution and the Stage 6 engines, and
   // BEFORE the exceeded checks and the broker-distance gate below - so the boundary
   // inherits every protection the sealed path already provides (the SL-exceeded
   // close, the min-distance deferral, per-ticket idempotence, the TradeTargetLive
   // no-send gate, and the retry/backoff ladder) instead of duplicating any of it.
   // ONE writer owns the SL, which is what D2/D6 require: "two rules cannot both own
   // the SL". Matrix C-1..C-6.
   if(InpEnableDDClose)
     {
      double tsOwn     = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
      double tolSLOwn  = (tsOwn > 0.0 ? tsOwn : _Point) / 2.0;
      int    dirSLOwn  = g_state.direction;
      int  ddLevels = 0;
      bool ddCloseNow = false;
      double ddTravelPts = 0.0;
      double ddSL = DDBoundaryPrice(ddLevels, ddCloseNow, ddTravelPts);
      if(ddCloseNow)
        {
         // D-9: the budget is already spent by banked losses. No stop price enforces
         // a cap that is gone - cap the loss NOW through the sealed whole-sequence
         // close, exactly as the SL-exceeded rule does.
         CloseSequenceAtMarket(StringFormat("drawdown cap $%.2f already spent (realised $%.2f) - closing now (E9-R1 D-9)",
                                            EffectiveDDCap(), SequenceRealisedLoss()));
         return;   // liveness cleans up state on the next pass
        }
      if(ddSL > 0.0)
        {
         // b52 (E9-R2 D15, matrix A-1..A-10): *** THE DEADBAND. ***
         // THE DEFECT IT FIXES, observed live 2026-10-13 across FOUR charts: 1123 PositionModify
         // calls on ONE GBPJPY ticket in a day. The TP never changed; the SL wandered one point at
         // a time and kept REVERSING (205.722 -> .723 -> .722 -> .723 -> .724 ...).
         // THE CAUSE IS IN D11's OWN FORMULA, not in the enforce loop: mpp = MoneyPerPointPerLot()
         // reads SYMBOL_TRADE_TICK_VALUE, and ON ANY PAIR WHOSE QUOTE CURRENCY IS NOT THE ACCOUNT
         // CURRENCY THE BROKER RECOMPUTES THAT VALUE CONTINUOUSLY as the cross rate moves. So the
         // boundary has a FLOATING input and can never settle. A ~0.5% tick-value drift moves it one
         // point; the 18-point range observed needs ~0.9% in USDJPY - a normal morning.
         // *** THE IDEMPOTENCE CHECK WAS NEVER BROKEN: the values genuinely differed every pass. ***
         // WHY SEVEN BUILDS MISSED IT: every E9-R1 row was verified on XAUUSD.s, whose tick value is
         // CONSTANT on a USD account. D-2/D-3 passed by absence over 17 real minutes - a TRUE result
         // that was SYMBOL-SPECIFIC WITHOUT SAYING SO. Gold is the one instrument this cannot happen
         // on, and it was the only one in the matrix.
         // THE RULE: the boundary keeps re-deriving exactly as D4 says and the announcer still fires
         // structurally (A-8). What is gated is THE WRITE - the SL is rewritten only when the new
         // boundary differs from the one the positions ALREADY CARRY by more than the threshold.
         // A-7: THIS GATES THE WRITE, NOT THE VALUE. DDBoundaryPrice is untouched; D11 stands.
         if(ddTravelPts > 0.0)
           {
            // Find the boundary the positions actually carry. Any ONE live leg answers it: the
            // boundary is written uniformly to every leg by the loop below, so they agree.
            double heldSL = 0.0;
            for(int i = 0; i < g_state.levelCount; i++)
               if(PositionSelectByTicket(g_state.tickets[i]))
                 {
                  double s = PositionGetDouble(POSITION_SL);
                  if(s > 0.0) { heldSL = s; break; }
                 }
            // A-9: nothing held yet -> write unconditionally. A deadband against NOTHING must never
            // suppress the FIRST placement, or a sequence would run uncapped until it drifted enough.
            if(heldSL > 0.0)
              {
               // The threshold in the SAME terms as the boundary itself: ddTravelPts is already
               // remaining/(mpp*liveLots), so a percentage of it is a percentage of the CAP,
               // converted to points at the live lots. Self-scaling across instruments, lot sizes
               // and depths - which is the whole reason D15 chose this unit.
               double thrPts = ddTravelPts * DD_RESTEP_PCT / 100.0;
               if(MathAbs(ddSL - heldSL) <= thrPts * _Point)
                 {
                  // A-2: HOLD. This single branch is what turns ~1100 writes into 1.
                  // Logged ONCE per distinct held price (not per tick) - the log must not become
                  // the very flood this removes.
                  if(!AlreadyLogged("ddhold:" + DoubleToString(heldSL, _Digits)))
                     Log(LOG_INFO, StringFormat("DD boundary %s is within %.1f pts of the stop already held (%s) - HOLDING, no rewrite (E9-R2 D15: %.2f%% of the remaining budget). The cap is honoured to within that distance.",
                                                DoubleToString(ddSL, _Digits), thrPts,
                                                DoubleToString(heldSL, _Digits), DD_RESTEP_PCT));
                  ddSL = heldSL;   // keep what is there; the loop below then finds nothing to do
                 }
              }
           }
         // *** b54 (E9-R3 D20, Jeff 2026-10-15): THE BOUNDARY TAKES THE SL ONLY WHEN TIGHTER.
         // *** THIS SUPERSEDES E9-R1-D6. READ THE SUPERSESSION BEFORE EDITING. ***
         // D6 (2026-10-05) locked: "when DDClose is enabled the DD boundary OWNS the SL outright
         // and OVERWRITES a manual SL", chosen against my tighter-of-the-two recommendation on
         // the grounds that conditional SL ownership is harder to reason about on a live chart.
         // JEFF 2026-10-15: "The user may adjust the SL tigher so I'd go with Tighter-of-the-two.
         // But when the structure was changed then the EA should now refer the new SL to the
         // AutoDD Close logic and disregard the Manual SL"
         // WHAT THE COMPARISON BELOW USED TO BE: it computed `looser`, LOGGED either way, and then
         // assigned `sl = ddSL` UNCONDITIONALLY. It narrated the overwrite without ever deciding
         // it. D20 makes the same comparison DECIDE. That is the whole fix.
         // *** WHAT D6 COST, MEASURED ON ONE SEQUENCE (tests/2026.10.15 220429.251.txt): ***
         //   22:09  overwrote a freshly ADOPTED manual SL 204.388   $30.89 -> $52.09 risk
         //   22:10  overwrote the tighter manual SL 208.489        $ 4.90 -> $52.09 risk
         //   22:31  RE-overwrote that SAME owned stop on a later pass - so a tighter manual stop
         //          was never safe for more than one tick while the cap was armed
         //   22:34  overwrote the BE FLOOR 209.292:  +$0.19 PROFIT -> -$52.10 LOSS, a $52.29
         //          swing, nullifying break-even on the same millisecond it was achieved - and
         //          breaking SEALED M6-2 ("the floor never lowers") by 8251 points.
         // The cap was $52.13 throughout and EVERY replaced stop was already INSIDE it.
         // A LOSS CAP IS A CEILING ON RISK, NOT A FLOOR.
         // *** WHY THIS CANNOT UNDER-ENFORCE THE CAP - the proof, not an assurance: ***
         // D20 only ever declines to LOOSEN; tightening is ALWAYS permitted. So a kept tighter
         // stop makes the cap UNREACHABLE, not under-enforced. The one direction that could
         // breach it - a held stop LOOSER than the boundary - is exactly the direction where the
         // boundary still wins below (A-3), which also keeps D2 intact with no special case:
         // an InpStopLossPts stop farther than the boundary is still replaced by it.
         // AND THE OTHER HALF OF JEFF'S RULING NEEDS NO CODE HERE: "disregard the Manual SL" on a
         // structural change IS D16 (b52) - ReleaseManualExits zeroes manualSL at all five
         // structural chokepoints, so the boundary is sole owner afterwards BY CONSTRUCTION.
         if(sl > 0.0 && MathAbs(sl - ddSL) > tolSLOwn)
           {
            bool looser = (dirSLOwn > 0) ? (ddSL < sl) : (ddSL > sl);
            if(looser)
              {
               // A-1/A-2/A-5: the stop in charge is TIGHTER - KEEP IT, whoever owns it.
               // D6's WARN here said "Your stop moves AWAY from price". It is DELETED rather than
               // reworded, because under D20 that no longer HAPPENS, and a WARN describing an
               // action the code does not take is a false claim in the log (the D18 precedent,
               // b53: an unreachable branch is replaced by a line stating what is true).
               // The figure stated is the MONEY AT THE KEPT STOP against the cap, because
               // "tighter" is a price claim and what a trader needs is the risk claim. On the
               // 22:34 case this reads +0.19 against the $52.13 cap - which makes the old
               // behaviour self-evidently wrong without any argument.
               // *** b55 (E9-R3-A): THE DEDUPE KEY MUST CONTAIN NO DRIFTING VALUE. ***
               // MY DEFECT, INTRODUCED IN b54 AND FOUND BY JEFF THE SAME DAY: the key was
               //   "ddkeep:" + sl + ":" + ddSL
               // `sl` is stable (the held stop) but `ddSL` IS THE BOUNDARY, which drifts with
               // SYMBOL_TRADE_TICK_VALUE on any cross-quoted pair. Observed 2026-10-16 on
               // GBPJPY: 201.734 .. 201.741 across 31 minutes, so EVERY re-derive minted a
               // FRESH key and AlreadyLogged suppressed NOTHING - eight identical lines.
               // *** THIS IS R2-A's ROOT CAUSE REINTRODUCED ONE LAYER UP, IN THE LOGGING. ***
               // D15 exists to suppress WRITES against exactly this drift; b54 then keyed a
               // LOG line on the same unstable number. The deadband was working correctly the
               // whole time - one "Exits applied" in the whole run - so this was log noise, not
               // a trading defect. Recorded at its real severity, not as R2-A's equal.
               // THE KEY IS THE HELD STOP PLUS ITS OWNER, AND NEITHER DRIFTS:
               //   sl             - the price actually held; changes only when an engine moves it
               //   SLOwnerName()  - reads FLAGS (trailingActive / manualSL / beApplied), never
               //                    a price, so it cannot drift by construction
               // WHY THE OWNER IS IN THE KEY AND `sl` ALONE IS NOT ENOUGH: an owner handover at
               // an UNCHANGED price is reachable - the trail ratchet floor is
               // ProtectiveSL(brokerSL, lastAppliedSL), so it can arm sitting exactly ON the BE
               // floor. Keying on the price alone would swallow that line, and "who owns the
               // stop" is precisely what b54's own SLOwnerName exists to make auditable.
               // PRECEDENT: ddhold keys on heldSL, ddorphan on lastSL - both stable. ddtighten
               // keys on ddSL and is CORRECT to, because in that branch the boundary is the
               // value being WRITTEN, so a new boundary genuinely is a new event.
               if(!AlreadyLogged("ddkeep:" + SLOwnerName() + ":" + DoubleToString(sl, _Digits)))
                 {
                  double keepLots = 0.0;
                  for(int k = 0; k < g_state.levelCount; k++)
                     if(PositionSelectByTicket(g_state.tickets[k]))
                        keepLots += PositionGetDouble(POSITION_VOLUME);
                  double keepPL = (g_curAvgEntry > 0.0)
                                  ? dirSLOwn * (sl - g_curAvgEntry) / _Point * MoneyPerPointPerLot() * keepLots
                                  : 0.0;
                  Log(LOG_INFO, StringFormat("%s SL %s is TIGHTER than the drawdown boundary %s - KEPT (E9-R3 D20: the cap is a CEILING on risk, not a floor). At this stop the sequence takes %+.2f %s against the $%.2f cap, so the cap is UNREACHABLE rather than under-enforced. The boundary re-asserts the moment it becomes the tighter of the two.",
                                             SLOwnerName(), DoubleToString(sl, _Digits),
                                             DoubleToString(ddSL, _Digits), keepPL,
                                             AccountInfoString(ACCOUNT_CURRENCY), EffectiveDDCap()));
                 }
               // A-6: ddSL is deliberately NOT assigned. `sl` stands as the want-value.
              }
            else
              {
               // A-3/A-4 UNCHANGED FROM D6: the boundary is genuinely TIGHTER and still wins.
               // This is the cap doing its job - and it is what makes the stop tighten as the
               // grid deepens (D11), so a regression here would be as bad as the D6 defect.
               if(!AlreadyLogged("ddtighten:" + DoubleToString(ddSL, _Digits)))
                  Log(LOG_INFO, StringFormat("DD boundary %s replaces the %s SL %s (tighter; E9-R1 D6/D11 - the cap still owns the SL in this direction). Cap $%.2f, %d level(s) afforded.",
                                             DoubleToString(ddSL, _Digits), SLOwnerName(),
                                             DoubleToString(sl, _Digits), EffectiveDDCap(), ddLevels));
               sl = ddSL;   // D2: InpStopLossPts concedes. D11: the boundary tightens with depth.
              }
           }
         else
            sl = ddSL;   // A-7: equal within tolerance, or no stop yet - assign exactly, no log
        }
     }

   // b52 (E9-R2 F-2): *** A RELEASE MUST NEVER WIDEN RISK SILENTLY. ***
   // b24's entire reason for persisting a manual SL across structure changes was that the stop is
   // the trader's risk statement. D16 retired the PERSISTENCE - it did NOT retire the duty to say
   // so when the successor stop is LOOSER than the stop just released. Stated in money, because
   // "4 points looser" means nothing and "$1.37 more risk" means something.
   if(g_pendingReleasedSL > 0.0)
     {
      if(sl > 0.0 && g_state.direction != 0)
        {
         bool looserThanReleased = (g_state.direction > 0) ? (sl < g_pendingReleasedSL)
                                                           : (sl > g_pendingReleasedSL);
         if(looserThanReleased)
           {
            double mppF2  = MoneyPerPointPerLot();
            double lotsF2 = 0.0;
            for(int i = 0; i < g_state.levelCount; i++)
               if(PositionSelectByTicket(g_state.tickets[i]))
                  lotsF2 += PositionGetDouble(POSITION_VOLUME);
            double extraPts = MathAbs(sl - g_pendingReleasedSL) / _Point;
            Log(LOG_WARN, StringFormat("Risk WIDENED by the release: the manual SL %s is gone and the engine stop is %s, %.0f pts further from price - about %.2f %s more loss on %.2f lots. This is the D16 trade-off stated out loud: the manual stop was sized against the OLD structure, the engine stop is sized against the current one.",
                                       DoubleToString(g_pendingReleasedSL, _Digits), DoubleToString(sl, _Digits),
                                       extraPts, extraPts * mppF2 * lotsF2, AccountInfoString(ACCOUNT_CURRENCY), lotsF2));
           }
        }
      g_pendingReleasedSL = 0.0;   // one-shot: reported once per release, never per tick
     }
   if(g_prevAnchorLvl > 0 && g_curAnchorLvl != g_prevAnchorLvl && sl > 0.0 && g_state.manualSL <= 0.0)
      Log(LOG_INFO, StringFormat("SL re-anchored: L%d -> L%d (widened to %s per locked rule - boundaries move with the structure)",
                                 g_prevAnchorLvl, g_curAnchorLvl, DoubleToString(sl, _Digits)));
   g_prevAnchorLvl = g_curAnchorLvl;
   if(tp == 0.0 && sl == 0.0)
      return;   // nothing managed (S8: no TP configured, no SL configured)

   double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tol      = (tickSize > 0.0 ? tickSize : _Point) / 2.0;
   double bid      = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask      = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   long   stopsPts = SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL);
   long   freezePts= SymbolInfoInteger(_Symbol, SYMBOL_TRADE_FREEZE_LEVEL);
   double minDist  = MathMax((double)stopsPts, (double)freezePts) * _Point;
   int    dir      = g_state.direction;

   // TP already exceeded by price (locked decision, Stage4-b3): TP is a
   // minimum acceptable exit. Price at/beyond the computed target = target
   // fulfilled -> close the whole sequence at market, banking >= target.
   // Covers both the post-level-close recompute (observed in R8) and the
   // Stage 3 known edge (adoption already beyond Initial TP).
   if(tp > 0.0)
     {
      bool exceeded = (dir > 0) ? (bid >= tp) : (ask <= tp);
      // b20 TP-race gate (found live in S6-6): if every tracked position
      // already carries the computed TP broker-side, the broker's own fill
      // wins this race by construction - a market close here is redundant
      // and bounces with 10036. The rule stands down; it exists for exits
      // the broker does NOT hold (post-close recompute, adoption beyond
      // target, deferred placement).
      if(exceeded)
        {
         bool brokerHoldsTP = true;
         for(int i = 0; i < g_state.levelCount; i++)
           {
            if(!PositionSelectByTicket(g_state.tickets[i]))
               continue;
            if(MathAbs(PositionGetDouble(POSITION_TP) - tp) > tol)
              { brokerHoldsTP = false; break; }
           }
         if(!brokerHoldsTP)
           {
            CloseSequenceAtMarket(StringFormat("%s TP %s already exceeded by market (%s)",
                                               (g_state.manualTP > 0.0 && MathAbs(tp - g_state.manualTP) <= tol)
                                                  ? "manual (trader target)" : "computed",
                                               DoubleToString(tp, _Digits),
                                               DoubleToString(dir > 0 ? bid : ask, _Digits)));
            return;   // liveness cleans up state on the next pass
           }
         // else: broker TP is live everywhere - let it fill (liveness will
         // attribute it as a TP hit). No log: this is the normal exit path.
        }
     }

   // SL already exceeded by price (locked decision, Stage4-b5, symmetric
   // twin of the TP rule above): SL is a MAXIMUM acceptable loss. Price
   // at/beyond the computed stop = loss cap breached -> close the whole
   // sequence at market, capping the loss now instead of deferring an
   // unplaceable SL and hoping for a retrace. Covers the restart-gap case
   // (price gapped past a re-anchored SL while offline) and adoption of a
   // trade already beyond its computed SL (closed immediately - the loss-
   // side twin of the instant TP bank).
   if(sl > 0.0)
     {
      bool slExceeded = (dir > 0) ? (bid <= sl) : (ask >= sl);
      if(slExceeded)
        {
         // b20: symmetric race gate (see TP above).
         bool brokerHoldsSL = true;
         for(int i = 0; i < g_state.levelCount; i++)
           {
            if(!PositionSelectByTicket(g_state.tickets[i]))
               continue;
            if(MathAbs(PositionGetDouble(POSITION_SL) - sl) > tol)
              { brokerHoldsSL = false; break; }
           }
         if(!brokerHoldsSL)
           {
            CloseSequenceAtMarket(StringFormat("%s SL %s already exceeded by market (%s) - SL is a maximum acceptable loss",
                                               (g_state.manualSL > 0.0 && MathAbs(sl - g_state.manualSL) <= tol)
                                                  ? "manual (trader risk cap)"
                                                  : (g_state.trailingActive ? "trail ratchet"
                                                     : ((g_state.beApplied && MathAbs(sl - BEStopPrice()) <= tol) ? "BE floor" : "computed")),
                                               DoubleToString(sl, _Digits),
                                               DoubleToString(dir > 0 ? bid : ask, _Digits)));
            return;   // liveness cleans up state on the next pass
           }
        }
     }

   // Broker-constraint gate on the DESIRED values (S5): a target too close
   // to price (inside stops/freeze distance) is deferred, not fired-to-fail.
   bool tpPlaceable = (tp > 0.0);
   bool slPlaceable = (sl > 0.0);
   if(tp > 0.0)
     {
      if(dir > 0 && (tp - bid) < minDist) tpPlaceable = false;
      if(dir < 0 && (ask - tp) < minDist) tpPlaceable = false;
     }
   if(sl > 0.0)
     {
      if(dir > 0 && (bid - sl) < minDist) slPlaceable = false;
      if(dir < 0 && (sl - ask) < minDist) slPlaceable = false;
     }
   // b21 cosmetic: only WARN about a deferral if some tracked position
   // actually lacks the wanted value - the broker already holding it
   // everywhere means nothing is being deferred (seen 3x in Stage 6 runs).
   bool tpNeeded = false, slNeeded = false;
   if((tp > 0.0 && !tpPlaceable) || (sl > 0.0 && !slPlaceable))
     {
      for(int i = 0; i < g_state.levelCount; i++)
        {
         if(!PositionSelectByTicket(g_state.tickets[i]))
            continue;
         if(tp > 0.0 && !tpPlaceable && MathAbs(PositionGetDouble(POSITION_TP) - tp) > tol) tpNeeded = true;
         if(sl > 0.0 && !slPlaceable && MathAbs(PositionGetDouble(POSITION_SL) - sl) > tol) slNeeded = true;
         if(tpNeeded && slNeeded) break;
        }
     }
   if((tpNeeded || slNeeded) && TimeCurrent() - g_lastDeferLog >= 60)
     {
      g_lastDeferLog = TimeCurrent();
      Log(LOG_WARN, StringFormat("EnforceExits: %s%s%s inside broker min stop distance %s - deferred, retrying each tick",
                                 tpNeeded ? "TP" : "",
                                 (tpNeeded && slNeeded) ? " and " : "",
                                 slNeeded ? "SL" : "",
                                 DoubleToString(minDist, _Digits)));
     }

   bool anyApplied = true;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      ulong ticket = g_state.tickets[i];
      if(!PositionSelectByTicket(ticket))
         continue;
      double curTP = PositionGetDouble(POSITION_TP);
      double curSL = PositionGetDouble(POSITION_SL);
      double wantTP = g_state.trailingActive ? 0.0
                      : ((tp > 0.0 && tpPlaceable) ? tp : curTP);
      double wantSL = (sl > 0.0 && slPlaceable) ? sl : curSL;
      if(g_state.trailingActive && curTP > 0.0 && g_lastAppliedTP == 0.0)
         Log(LOG_WARN, StringFormat("TP %s found on ticket %I64u while trailing owns the exit - REMOVED (manual TP re-add; trailing replaced the TP at activation)",
                                    DoubleToString(curTP, _Digits), ticket));
      if(MathAbs(curTP - wantTP) <= tol && MathAbs(curSL - wantSL) <= tol)
         continue;   // idempotence: nothing to do for this position

      // Manual-change detection (S3/S4): only for tickets the EA has already
      // dressed at least once. A fresh recovery position arrives with 0/0
      // exits - that is initial placement, not a user edit (b2 fix: the
      // sequence-level lastApplied produced false manual-change WARNs).
      bool armed = HasAppliedExits(ticket);
      // b24: non-zero edits are classified (adopted/refused) by
      // DetectManualExitEdits before this loop; the only WARN owned here is
      // REMOVAL - stripping is never adopted (matrix D3/M1). Refused edits
      // (post-arm looser SL, conflicts) revert silently here: detection
      // already logged the classification WARN this pass.
      if(armed && g_lastAppliedTP > 0.0 && wantTP > 0.0 && curTP <= tol)
         Log(LOG_WARN, StringFormat("Manual TP REMOVAL on ticket %I64u - reverted to %s (removals are never adopted; deliberate no-TP belongs in config)",
                                    ticket, DoubleToString(wantTP, _Digits)));
      if(armed && g_lastAppliedSL > 0.0 && wantSL > 0.0 && curSL <= tol)
         Log(LOG_WARN, StringFormat("Manual SL REMOVAL on ticket %I64u - reverted to %s (removals are never adopted; a sequence never runs uncapped)",
                                    ticket, DoubleToString(wantSL, _Digits)));

      // E9-Q3 (A-3/D-3): the select at the TOP of this loop is STALE by here - two
      // PositionGetDouble reads, the tolerance compare, HasAppliedExits and up to two
      // Log() calls sit between it and this modify, and CTrade re-selects internally
      // (Trade.mqh 370). Re-check ADJACENT to the call. A no-send is NOT a broker
      // failure: it must not increment g_modifyFails, or a transient cache blip walks
      // the EA toward a spurious "check terminal/broker!" Alert - the very kind of
      // misdirection this build exists to remove. The pass is still marked incomplete.
      if(!TradeTargetLive(ticket))
        {
         anyApplied = false;
         Log(LOG_WARN, StringFormat("Exits on ticket %I64u: NO ORDER SENT - position not selectable at the modify call (it was selectable at the loop top). Not counted as a broker failure (fail counter unchanged). No retcode is available.", ticket));
         continue;
        }
      if(!g_trade.PositionModify(ticket, wantSL, wantTP))
        {
         anyApplied = false;
         g_modifyFails++;
         g_nextModifyTry = TimeCurrent() + 5;   // backoff: retry in 5s
         Log(LOG_ERROR, StringFormat("PositionModify FAILED on ticket %I64u (retcode %d: %s) - fail #%d, retrying in 5s",
                                     ticket, (int)g_trade.ResultRetcode(), g_trade.ResultRetcodeDescription(), g_modifyFails));
         if(g_modifyFails >= 10 && !g_modifyAlerted)
           {
            g_modifyAlerted = true;
            Alert(StringFormat("TRTM %s: exit modification failing repeatedly (%d consecutive) - check terminal/broker!", g_symbolNorm, g_modifyFails));
           }
         continue;
        }
      MarkExitsApplied(ticket);
      Log(LOG_INFO, StringFormat("Exits applied to ticket %I64u: TP %s SL %s%s",
                                 ticket,
                                 wantTP > 0.0 ? DoubleToString(wantTP, _Digits) : "none",
                                 wantSL > 0.0 ? DoubleToString(wantSL, _Digits) : "none",
                                 (g_lastAppliedTP == 0.0 && g_lastAppliedSL == 0.0 &&
                                  ((curTP > 0.0 && MathAbs(curTP - wantTP) > tol) ||
                                   (curSL > 0.0 && MathAbs(curSL - wantSL) > tol)))
                                 ? StringFormat(" (replaced user-set TP %s SL %s)",
                                                curTP > 0.0 ? DoubleToString(curTP, _Digits) : "none",
                                                curSL > 0.0 ? DoubleToString(curSL, _Digits) : "none")
                                 : ""));
     }

   if(anyApplied)
     {
      if(g_modifyFails > 0)
         Log(LOG_INFO, StringFormat("Exit modification recovered after %d failure(s)", g_modifyFails));
      g_modifyFails   = 0;
      g_nextModifyTry = 0;
      g_modifyAlerted = false;
      // b41 (E9M1-D1/B-7): runtime global AND persisted field are written at this ONE
      // site, together, so they cannot diverge. B-8: the trailing reset must clear both,
      // or a stale TP could resurrect from the file after a trail-arm.
      if(tpPlaceable && tp > 0.0) { g_lastAppliedTP = tp; g_state.lastAppliedTP = tp; }
      if(slPlaceable && sl > 0.0) { g_lastAppliedSL = sl; g_state.lastAppliedSL = sl; }
      if(g_state.trailingActive)  { g_lastAppliedTP = 0.0; g_state.lastAppliedTP = 0.0; }   // TP is structurally gone past activation
     }
  }

//+------------------------------------------------------------------+
//| RECOVERY ENGINE (Stage 4)                                        |
//| Opens level N+1 when price moves Recovery Interval points beyond |
//| the worst surviving entry, confirmed by bar close on the set TF  |
//| (spike protection) or by touch when Bar Close Entry is off.      |
//| Locked rules: intervals from actual entries (never a fixed grid),|
//| never retroactive (bar must CLOSE after the gate time), forfeit  |
//| on filter block (bar-close mode consumes the signal), ONE level  |
//| per bar close maximum.                                           |
//+------------------------------------------------------------------+
datetime g_lastRecoveryBar = 0;   // one evaluation per recovery-TF bar
double   g_manualMult[];          // parsed Manual Multiplier list

bool ParseManualMultipliers()
  {
   ArrayResize(g_manualMult, 0);
   string parts[];
   int n = StringSplit(InpManualMultipliers, ',', parts);
   for(int i = 0; i < n; i++)
     {
      StringTrimLeft(parts[i]);
      StringTrimRight(parts[i]);
      double m = StringToDouble(parts[i]);
      if(m <= 0.0)
        {
         Log(LOG_ERROR, StringFormat("Manual Multiplier entry %d ('%s') is not a positive number", i + 1, parts[i]));
         ArrayResize(g_manualMult, 0);   // b17: no partial list may survive a failed parse
         return false;
        }
      int sz = ArraySize(g_manualMult);
      if(sz > 0 && m < 1.0)
        {
         Log(LOG_ERROR, StringFormat("Manual Multiplier entry %d (%.2f) is < 1.00 - recovery levels scale from the L1 base, so every multiplier below 1 sizes BELOW the base (Guard C geometry)", i + 1, m));
         ArrayResize(g_manualMult, 0);
         return false;
        }
      if(sz > 0 && m < g_manualMult[sz - 1])
        {
         Log(LOG_ERROR, StringFormat("Manual Multipliers must be non-decreasing: entry %d (%.2f) < entry %d (%.2f) - equal or increasing only (locked, Guard C geometry)",
                                     i + 1, m, i, g_manualMult[sz - 1]));
         ArrayResize(g_manualMult, 0);   // b17: no partial list may survive a failed parse
         return false;
        }
      ArrayResize(g_manualMult, sz + 1);
      g_manualMult[sz] = m;
     }
   return ArraySize(g_manualMult) > 0;
  }

// Lot for level N (N >= 2), derived from the sequence base lot (L1's
// original volume - survives L1 closing). Normalized to the symbol's
// volume constraints; every adjustment is logged.
double ComputeLevelLot(const int levelN)
  {
   double base = g_state.baseLot;
   if(base <= 0.0)
     {
      Log(LOG_ERROR, "ComputeLevelLot: base lot unknown (<=0) - recovery entry aborted");
      return 0.0;
     }
   double lot = 0.0;
   switch(InpRecoveryMultMode)
     {
      case RM_INCREMENTAL:
         lot = base + (levelN - 1) * InpIncrementStep;
         break;
      case RM_FIXED:
         lot = InpFixedRecoveryLot;
         break;
      case RM_MARTINGALE:
         lot = base * MathPow(InpMartingaleMult, levelN - 1);
         break;
      case RM_DEFERRED_INCREMENTAL:
         lot = base + MathFloor((levelN - 1) / (double)InpDeferredStep) * InpIncrementStep;
         break;
      case RM_DEFERRED_MARTINGALE:
         lot = base * MathPow(InpMartingaleMult, MathFloor((levelN - 1) / (double)InpDeferredStep));
         break;
      case RM_MANUAL:
        {
         int idx = levelN - 1;
         int last = ArraySize(g_manualMult) - 1;
         if(idx > last)
           {
            if(!AlreadyLogged("mclamp:" + (string)levelN))
               Log(LOG_WARN, StringFormat("Manual Multiplier list has %d entries - level %d clamped to last multiplier %.2f", last + 1, levelN, g_manualMult[last]));
            idx = last;
           }
         lot = base * g_manualMult[idx];
         break;
        }
     }
   // Broker volume constraints
   double step   = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   double volMin = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double volMax = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
   double raw = lot;
   if(step > 0.0)
      lot = MathRound(lot / step) * step;
   lot = MathMax(volMin, MathMin(volMax, lot));
   lot = NormalizeDouble(lot, 8);
   if(MathAbs(lot - raw) > 0.0000001)
      Log(LOG_WARN, StringFormat("Level %d lot %.4f normalized to %.4f (step %.4f, min %.2f, max %.2f)", levelN, raw, lot, step, volMin, volMax));
   return lot;
  }

// Registers a freshly opened recovery position into the sequence by
// rescanning for our magic + the expected level comment.
// b39 (TP-3): DEMOTED TO A FAST PATH. On a synchronous-fill broker the position
// already exists when we get here and this registers it immediately, exactly as b38
// did (matrix A-3 / R-1). On an ASYNCHRONOUS-fill broker the send returns
// TRADE_RETCODE_PLACED with price 0.00 and deal 0 BEFORE the position exists, so the
// scan legitimately misses - that is "not yet", not "never", and it logs INFO rather
// than the b38 ERROR. WatchUntrackedLevels completes the registration on a later tick
// (E9-O1/O2, matrix A-1/A-2).
// A genuine send FAILURE never reaches here: the retcode gate at the call site returns
// first, so "not yet" and "never" stay distinguishable (matrix A-4).
bool RegisterNewRecovery(const int levelN)
  {
   int total = PositionsTotal();
   bool sawLevel = false;   // an L<levelN> position EXISTS, adopted or already tracked
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      int lvl = -1;
      if(!IsAdoptableOurPosition(ticket, lvl)) continue;
      if(lvl != levelN) continue;   // fast path is exact-level, as through b38
      sawLevel = true;
      if(AdoptUntrackedLevel(ticket, levelN, "Recovery fast path"))
         return true;
     }
   // Distinguish "the position is not there yet" from "it is there and already
   // tracked" - only the former is an asynchronous fill awaiting the watcher.
   if(sawLevel)
      return false;
   Log(LOG_INFO, StringFormat("Recovery L%d: order accepted but no position yet (asynchronous fill) - the watcher will register it as soon as it appears", levelN));
   return false;
  }

// Projection math shared by LogStructure (Stage 4) and the dashboard
// (Stage 5). Extracted in b9 as a pure lift-out - identical arithmetic -
// so the panel displays the SAME computation the engine logs, never a
// display-only mirror that can drift. Also returns the LOT-WEIGHTED avg
// entry (E1: the sequence anchor, matching g_curAvgEntry) for the
// dashboard's live row - display must never drift from the engine basis.
void ComputeProjection(const double tp, const double sl,
                       double &lots, double &pTP, double &pSL, double &avgEntry)
  {
   double tickVal = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   double tickSz  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   if(tickSz <= 0.0) tickSz = _Point;
   int dir = g_state.direction;
   lots = 0.0; pTP = 0.0; pSL = 0.0; avgEntry = 0.0;
   double sumWV = 0.0;   // E1: sum(lot*entry); lots is the volume total
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      double vol   = PositionGetDouble(POSITION_VOLUME);
      double entry = PositionGetDouble(POSITION_PRICE_OPEN);
      lots  += vol;
      sumWV += vol * entry;
      if(tp > 0.0) pTP += dir * (tp - entry) / tickSz * tickVal * vol;
      if(sl > 0.0) pSL += dir * (sl - entry) / tickSz * tickVal * vol;
     }
   if(lots > 0.0)
      avgEntry = sumWV / lots;   // E1: lot-weighted, matches the engine anchor
  }

//+------------------------------------------------------------------+
// b56 (E9-R3-B): *** THE ONE DERIVATION OF "WHICH STOP IS ACTUALLY IN CHARGE". ***
// RAISED BY JEFF 2026-10-16 FROM THE DASHBOARD: the panel showed SL 210.479 (the BE floor,
// +30 pts, IN PROFIT) and "Proj at SL -52.16" on the same frame. The true figure was +$0.19;
// -52.16 was the loss at the BOUNDARY 202.206 - a stop the broker was NOT holding.
// ROOT CAUSE WAS A COMMENT THAT D20 MADE FALSE. The old line read
//    sl = ddDisp;   // display what the broker actually holds (D2/D6)
// and under D6 that was TRUE: the boundary ALWAYS won, so it always WAS the held stop. b54/D20
// made the boundary win ONLY WHEN TIGHTER - but both display paths kept overwriting
// UNCONDITIONALLY. The code did not change; THE SENTENCE IT RELIED ON DID.
// THREE COPIES OF ONE LADDER EXISTED and only the engine's was right (EnforceExits,
// LogStructure, PanelRefresh). That duplication IS the defect - b45/B-3 named "a second,
// drifting copy of this maths" as E9-R1's biggest build risk and extracted NextLadderPrice for
// exactly this reason. Jeff chose Option A at Gate 1: extract, do not patch.
// *** AND THE SURVEY FOUND AN OLDER DEFECT NOBODY WAS LOOKING FOR: ***
// NEITHER DISPLAY LADDER EVER APPLIED THE BE FLOOR. BEStopPrice appeared ZERO times in both;
// the floor merges at exactly one line (:1635) inside ApplyProtectiveEngines, which only
// EnforceExits calls. It predates D20 AND b48/D9, and stayed invisible because the
// unconditional boundary overwrite MASKED it whenever the cap was armed - a wrong value
// concealing an older wrong value. Confirmed by inspection; matrix A-4 owes the live log.
//
// *** THIS MUST NOT CALL ApplyProtectiveEngines, AND THAT IS THE WHOLE DESIGN. ***
// That function ARMS BE (sets beApplied), ARMS TRAILING (sets trailingActive), ZEROES
// manualSL, calls StateSave TWICE, writes g_trailCand / g_lastTrailBar, and LOGS both
// transitions. PanelRefresh runs every 500ms from OnTimer. Calling it here would ARM BE FROM
// THE DASHBOARD and rewrite the state file three times a second.
// So this REPLICATES the merge and SKIPS every transition: it reports the stop AS IT STANDS
// THIS INSTANT and never predicts one that has not happened. A projection that armed BE early
// would be worse than the defect it replaces.
// THE COST, STATED SO A LATER BUILD KNOWS: this is a REPLICATION of EnforceExits' ladder, so
// the two CAN drift. That is the price of keeping the engine's mutating path separate
// (matrix A-7). Matrix B-2 is the row that catches drift: THE PROJECTION MUST EQUAL THE SL
// THE ENFORCE PASS ACTUALLY APPLIES. If they ever disagree, THIS function is the suspect.
// PURE: reads only. No write, no log, no StateSave - safe at 500ms and safe to call twice.
// ORDERING: callers MUST call ComputeTargets first - BEStopPrice depends on g_curAvgEntry,
// which ComputeTargets sets. Both existing callers already do.
//+------------------------------------------------------------------+
double ProjectedStopPrice(const double computedSL)
  {
   if(g_state.levelCount == 0 || g_state.direction == 0)
      return 0.0;
   int    dir = g_state.direction;
   double sl  = computedSL;

   // b24: an owned manual stop substitutes for the computed one. Engines may tighten on top.
   if(g_state.manualSL > 0.0)
      sl = g_state.manualSL;

   // Stage 6: once the ratchet owns the exit the LIVE BROKER stop is the truth - it already
   // carries every advance the trail has made. Returns EARLY because EnforceExits skips the
   // boundary block entirely while trailing, and both old display ladders gated on
   // !trailingActive for the same reason. Same behaviour, now stated once.
   if(g_state.trailingActive)
     {
      double live = 0.0;
      for(int i = 0; i < g_state.levelCount; i++)
         if(PositionSelectByTicket(g_state.tickets[i]))
            live = ProtectiveSL(live, PositionGetDouble(POSITION_SL), dir);
      return (live > 0.0) ? live : sl;
     }

   // *** THE GAP THIS BUILD CLOSES: the BE floor, which NEITHER display path ever merged. ***
   // Read-only mirror of the engine line `sl = ProtectiveSL(sl, BEStopPrice(), dir)`. It fires
   // only when beApplied is ALREADY true - this never arms BE.
   if(g_state.beApplied)
      sl = ProtectiveSL(sl, BEStopPrice(), dir);

   // D20 (b54): the boundary takes the stop ONLY WHEN TIGHTER than whatever is in charge.
   // This is the line that fixes Jeff's screenshot - it USED to assign unconditionally.
   if(InpEnableDDClose)
     {
      int    ddLv  = 0;
      bool   ddNow = false;
      double ddTr  = 0.0;
      double b     = DDBoundaryPrice(ddLv, ddNow, ddTr);
      if(b > 0.0)
        {
         // sl <= 0 IS NOT AN EDGE CASE - IT IS JEFF'S STANDING CONFIGURATION. With
         // InpStopLossPts = 0, no manual stop and no BE, the boundary is the ONLY stop there
         // is, and it must still be priced. That is b48/D9's original fix and matrix A-2
         // guards it from regressing here.
         if(sl <= 0.0)
            sl = b;
         else
           {
            bool tighter = (dir > 0) ? (b > sl) : (b < sl);
            if(tighter)
               sl = b;
           }
        }
     }
   return sl;
  }

// Structure summary + projected PnL guard. Called on every structure
// change (adoption, level open, level removal).
void LogStructure()
  {
   if(g_state.levelCount == 0)
      return;
   double tp, sl;
   ComputeTargets(tp, sl);
   if(g_state.manualTP > 0.0 && !g_state.trailingActive)
      tp = g_state.manualTP;   // b26: projection reflects the value actually in charge
   // b56 (E9-R3-B): the manual-SL substitution AND the whole boundary block that used to
   // sit here are now ONE call. b48/D9's principle is unchanged and still honoured - "the
   // projection reflects the value actually in charge" - but the DERIVATION of that value
   // lives in exactly one place now, because three hand-maintained copies is what let D20
   // desynchronise two of them. THE LOG LINE BELOW CARRIED THE DEFECT: Jeff's 16:09 run
   // read "projected at TP +3.80 | at SL -52.16" while the stop in force was the BE floor
   // worth +$0.19. The manual TP line above is untouched - b56 is the SL side only (C-3).
   sl = ProjectedStopPrice(sl);
   double lots, pTP, pSL, avgEntry;
   ComputeProjection(tp, sl, lots, pTP, pSL, avgEntry);
   Log(LOG_INFO, StringFormat("Structure: %d level(s), %.2f lots | projected at TP %s | at SL %s",
                              g_state.levelCount, lots,
                              tp > 0.0 ? StringFormat("%+.2f", pTP) : "n/a",
                              sl > 0.0 ? StringFormat("%+.2f", pSL) : "n/a"));
   if(tp > 0.0 && pTP <= 0.0)
      Log(LOG_WARN, StringFormat("TP GUARD: projected PnL at TP is %+.2f (<= 0). Current multiplier structure exits at a LOSS at TP. Review recovery lot sizing relative to L1 volume.", pTP));
  }

// Next-level number, worst surviving entry, trigger price, and gate time.
// Extracted in b9 as a pure lift-out from EvaluateRecovery so the Stage 5
// dashboard's next-trigger row displays the SAME math the engine fires on.
// Returns false when there is nothing to compute (no sequence / no live
// entries). Max-level cap is NOT checked here - the engine checks it (and
// logs), the dashboard checks it (and displays).
// b45 (E9-R1, matrix B-3): THE SINGLE COPY OF THE LADDER INTERVAL STEP.
// Extracted from ComputeRecoveryTrigger so the DD-boundary PROJECTION and the
// live RECOVERY ENGINE step the ladder through the SAME arithmetic. D3 named a
// second, drifting copy of this maths as the biggest build risk in R1: a
// projection that stepped differently would place the stop at a price the engine
// never actually trades to. Both callers now read from here, so they CANNOT drift.
// Direction convention matches the engine exactly: a SELL ladder (dir < 0) steps
// UP in price, a BUY ladder steps DOWN.
double NextLadderPrice(const int dir, const double fromPrice)
  {
   return (dir < 0) ? fromPrice + InpRecoveryIntervalPts * _Point
                    : fromPrice - InpRecoveryIntervalPts * _Point;
  }

bool ComputeRecoveryTrigger(int &nextLvl, double &trigger, double &worst, datetime &gateTime)
  {
   if(g_state.levelCount == 0 || g_state.direction == 0)
      return false;
   int dir = g_state.direction;

   // Next level number = highest tracked level + 1 (levels are monotonic;
   // gaps from manual closes do not reuse numbers).
   int maxLvl = 0;
   for(int i = 0; i < g_state.levelCount; i++)
      if(g_state.levels[i] > maxLvl) maxLvl = g_state.levels[i];
   nextLvl = maxLvl + 1;

   // Worst surviving entry + gate time (no-retroactive rule)
   worst    = 0.0;
   gateTime = g_state.adoptionTime;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      double   entry  = PositionGetDouble(POSITION_PRICE_OPEN);
      datetime opened = (datetime)PositionGetInteger(POSITION_TIME);
      if(worst == 0.0 || (dir < 0 && entry > worst) || (dir > 0 && entry < worst))
         worst = entry;
      if(opened > gateTime)
         gateTime = opened;
     }
   if(worst == 0.0)
      return false;
   trigger = NextLadderPrice(dir, worst);   // b45 (R1 B-3): the ONE copy of the interval step
   return true;
  }

// Main recovery evaluation, called every tick while a sequence is active.
void EvaluateRecovery()
  {
   if(!InpEnableRecovery || g_state.levelCount == 0 || g_state.direction == 0)
      return;
   if(g_state.trailingActive)
      return;   // Stage 6: no new levels once trailing has taken over

   int dir = g_state.direction;

   int      nextLvl  = 0;
   double   trigger  = 0.0;
   double   worst    = 0.0;
   datetime gateTime = 0;
   if(!ComputeRecoveryTrigger(nextLvl, trigger, worst, gateTime))
      return;

   // RA2 note (b16): the max-levels cap is checked AFTER ComputeRecoveryTrigger
   // on purpose - the trigger math is needed to know WHICH level would be next,
   // and the dashboard Next row reuses the same ordering. Cap first would save
   // nothing (the compute is cheap) and desync the two call sites.
   if(InpMaxRecoveryTrades > 0 && (nextLvl - 1) > InpMaxRecoveryTrades)
     {
      if(!AlreadyLogged("maxlvl:" + (string)(long)g_state.adoptionTime))
         Log(LOG_WARN, StringFormat("Max Recovery Trades (%d) reached - no further levels will be opened this sequence. Exits remain enforced.", InpMaxRecoveryTrades));
      return;
     }

   // Signal
   if(InpBarCloseEntry)
     {
      datetime curBar = iTime(_Symbol, InpRecoveryTF, 0);
      if(curBar == g_lastRecoveryBar)
         return;                    // this bar already evaluated (forfeit rule)
      g_lastRecoveryBar = curBar;   // consume the bar NOW - blocked entries forfeit
      if(curBar <= gateTime)
         return;                    // closed bar predates the gate: not fresh info
      double closePx = iClose(_Symbol, InpRecoveryTF, 1);
      bool signal = (dir < 0) ? (closePx >= trigger) : (closePx <= trigger);
      if(!signal)
         return;
      Log(LOG_INFO, StringFormat("Recovery signal: %s bar closed %s vs trigger %s (worst entry %s %s %d pts)",
                                 EnumToString(InpRecoveryTF), DoubleToString(closePx, _Digits),
                                 DoubleToString(trigger, _Digits), DoubleToString(worst, _Digits),
                                 dir < 0 ? "+" : "-", InpRecoveryIntervalPts));
     }
   else
     {
      double px = (dir < 0) ? SymbolInfoDouble(_Symbol, SYMBOL_BID)
                            : SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      bool signal = (dir < 0) ? (px >= trigger) : (px <= trigger);
      if(!signal)
         return;
      Log(LOG_INFO, StringFormat("Recovery signal: %s %s vs trigger %s (tick basis; worst entry %s %s %d pts)",
                                 dir < 0 ? "bid" : "ask", DoubleToString(px, _Digits), DoubleToString(trigger, _Digits),
                                 DoubleToString(worst, _Digits), dir < 0 ? "+" : "-", InpRecoveryIntervalPts));
     }

   // Entry-side guard (b2): the signal may be bid-based (bar closes), but a
   // BUY fills at ask. The interval is a MINIMUM DISTANCE BETWEEN ENTRIES,
   // so the prospective fill price itself must satisfy the trigger. Without
   // this, spread >> interval stacks levels on top of each other (observed
   // on weekend BTCUST: L4 filled ABOVE L3's entry).
   double entrySidePx = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                                  : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   bool fillOk = (dir < 0) ? (entrySidePx >= trigger) : (entrySidePx <= trigger);
   if(!fillOk)
     {
      Log(LOG_WARN, StringFormat("Recovery L%d FORFEITED: fill-side price %s does not satisfy trigger %s (spread pushes entry inside the interval). Interval is a minimum entry distance - next qualifying %s awaited.",
                                 nextLvl, DoubleToString(entrySidePx, _Digits), DoubleToString(trigger, _Digits),
                                 InpBarCloseEntry ? "bar close" : "touch"));
      return;
     }

   // Spread filter (recovery entries only - locked rule)
   if(InpSpreadFilter)
     {
      double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      double spreadPts = (ask - bid) / _Point;
      if(spreadPts > InpMaxSpreadPts)
        {
         Log(LOG_WARN, StringFormat("Recovery L%d FORFEITED: spread %.0f pts > max %d pts. Next qualifying %s awaited.",
                                    nextLvl, spreadPts, InpMaxSpreadPts,
                                    InpBarCloseEntry ? "bar close" : "touch"));
         return;
        }
     }

   double lot = ComputeLevelLot(nextLvl);
   if(lot <= 0.0)
      return;

   // Guard C (b16, locked): recovery lots must be NON-DECREASING - equal or
   // increasing only. Declining lots invert the breakeven geometry that the
   // structural BE relies on (big lot at the worst price pulls true breakeven
   // beyond avg + offset). Init validation catches static configs; this
   // runtime check covers what init cannot see (Fixed lot < live base, list
   // clamping edges). Refuse, never resize.
   double prevVol = 0.0;
   int    prevLvl = 0;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(g_state.levels[i] > prevLvl && PositionSelectByTicket(g_state.tickets[i]))
        {
         prevLvl = g_state.levels[i];
         prevVol = PositionGetDouble(POSITION_VOLUME);
        }
     }
   if(prevVol > 0.0 && lot < prevVol - 0.0000001)
     {
      if(!AlreadyLogged("guardc:" + (string)(long)g_state.adoptionTime))
        {
         Log(LOG_WARN, StringFormat("Recovery L%d REFUSED: lot %.2f < L%d lot %.2f - recovery lots must be non-decreasing (Guard C). Exits remain enforced.",
                                    nextLvl, lot, prevLvl, prevVol));
         NotifyMobile(StringFormat("recovery BLOCKED (Guard C): L%d lot %.2f < L%d lot %.2f. TP/SL still enforced. Fix the recovery lot config.",
                                   nextLvl, lot, prevLvl, prevVol));   // b19: the away-user must know
        }
      g_dashWarn = StringFormat("recovery blocked: L%d lot < L%d (Guard C)", nextLvl, prevLvl);
      return;
     }

   string comment = BuildLevelTag(nextLvl, dir);   // b41 (K4-D2): was three inline lines; identical output

   g_trade.SetExpertMagicNumber(g_magic);
   g_trade.SetDeviationInPoints(InpDeviationFilter ? (ulong)InpMaxDeviationPts : 1000000);
   double px = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                         : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   if(!EntrySLRealizable(px))
      return;   // Guard B re-check at execution price, reason logged
   bool sent = g_trade.PositionOpen(_Symbol, dir > 0 ? ORDER_TYPE_BUY : ORDER_TYPE_SELL,
                                    lot, px, 0.0, 0.0, comment);
   uint rc = g_trade.ResultRetcode();
   if(!sent || (rc != TRADE_RETCODE_DONE && rc != TRADE_RETCODE_DONE_PARTIAL && rc != TRADE_RETCODE_PLACED))
     {
      Log(LOG_ERROR, StringFormat("Recovery L%d order FAILED (retcode %d: %s) - signal forfeited, next qualifying signal awaited",
                                  nextLvl, rc, g_trade.ResultRetcodeDescription()));
      return;
     }
   Log(LOG_INFO, StringFormat("Recovery L%d OPENED: %.2f lots %s @ %s (deal %I64u)",
                              nextLvl, lot, dir > 0 ? "BUY" : "SELL",
                              DoubleToString(g_trade.ResultPrice(), _Digits), g_trade.ResultDeal()));
   RegisterNewRecovery(nextLvl);
  }

//+------------------------------------------------------------------+
//| E4/E5 - DRAWDOWN REDUCTION (basket close) - SHARED HELPERS       |
//| Both tiers close the SAME group (oldest anchor + every currently- |
//| profitable position) via the SAME sealed close path, differing   |
//| ONLY in the Gate B trigger metric (Tier 1: VWAP-margin >= points; |
//| Tier 2: group P/L >= percent-of-balance). FormBasketGroup builds  |
//| the group; FireGroupClose executes the O5 fire; EvaluateBasketClose|
//| dispatches Tier 2 FIRST then Tier 1 (T2-O4). Fully DERIVED per     |
//| tick; no state. See docs/E4_MATRIX.md + docs/E5_MATRIX.md (SEALED) |
//| + docs/E5_PLAN_2026-07-24_gate3.md.                               |
//+------------------------------------------------------------------+
// Scan the live basket ONCE: openCount (LIVE tracked positions - the COUNT, not
// the level index; they diverge after a fire under C3), anchor = lowest surviving
// LEVEL (== oldest = the SL anchor, C1/A-1), and grp = anchor + EVERY currently-
// profitable position (G-1; POSITION_PROFIT>0, priced by the platform at the
// correct close side - SELL below entry, BUY above, O4/O6; the anchor is always
// in the group even as a loser, >=1 profitable NOT required, C2). Side-effect-
// free (no Gate A, no M-1, no logging - the dispatcher owns those). Returns true
// iff a valid anchor/group formed (anchorTk != 0).
bool FormBasketGroup(int &openCount, ulong &anchorTk, int &anchorLvl,
                     ulong &grp[], int &grpLvl[])
  {
   openCount = 0;
   anchorLvl = 2147483647;
   anchorTk  = 0;
   ArrayResize(grp, 0);
   ArrayResize(grpLvl, 0);
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      openCount++;
      if(g_state.levels[i] < anchorLvl)
        {
         anchorLvl = g_state.levels[i];
         anchorTk  = g_state.tickets[i];
        }
     }
   if(anchorTk == 0)
      return false;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      if(g_state.tickets[i] == anchorTk || PositionGetDouble(POSITION_PROFIT) > 0.0)
        {
         int n = ArraySize(grp);
         ArrayResize(grp, n + 1);
         ArrayResize(grpLvl, n + 1);
         grp[n]    = g_state.tickets[i];
         grpLvl[n] = g_state.levels[i];
        }
     }
   return true;
  }

// FIRE (O5). Profitables FIRST (descending ticket), ANCHOR LAST, each via the
// SEALED leg-close path (CloseLegAtMarket, X-4). Abort the anchor on ANY
// profitable-leg failure (X-2): realized stays a pure-profit subset (>= 0), so
// the GROUP never realizes a combined loss (G-3/T2-G2 hard invariant). tierTag
// labels the WARN lines so attribution is correct. Returns true (a fire was
// INITIATED this tick - the caller defers recovery, H-5/H-6). Reused VERBATIM by
// both tiers => O5 lives in ONE place.
bool FireGroupClose(const ulong &grp[], const int &grpLvl[],
                    const ulong anchorTk, const int anchorLvl,
                    const int dir, const string tierTag,
                    const double anchorSliceVol = 0.0)
  {
   g_trade.SetExpertMagicNumber(g_magic);
   g_trade.SetDeviationInPoints(InpDeviationFilter ? (ulong)InpMaxDeviationPts : 1000000);

   // Profitables = group minus the anchor, ordered by DESCENDING ticket (X-1).
   ulong prof[];
   int   profLvl[];
   for(int i = 0; i < ArraySize(grp); i++)
      if(grp[i] != anchorTk)
        {
         int n = ArraySize(prof);
         ArrayResize(prof, n + 1);
         ArrayResize(profLvl, n + 1);
         prof[n]    = grp[i];
         profLvl[n] = grpLvl[i];
        }
   for(int a = 0; a < ArraySize(prof) - 1; a++)
      for(int b = a + 1; b < ArraySize(prof); b++)
         if(prof[b] > prof[a])
           {
            ulong tt = prof[a];    prof[a]    = prof[b];    prof[b]    = tt;
            int   ll = profLvl[a]; profLvl[a] = profLvl[b]; profLvl[b] = ll;
           }

   for(int i = 0; i < ArraySize(prof); i++)
     {
      if(!PositionSelectByTicket(prof[i]))
         continue;   // already gone (race) - liveness attributes it, treat as done
      if(!CloseLegAtMarket(prof[i], profLvl[i]))
        {
         Log(LOG_WARN, StringFormat("%s ABORT: profitable L%d ticket %I64u close failed - anchor L%d left OPEN, realized = profit subset (>= 0). Re-evaluates next qualifying tick (X-2).",
                                    tierTag, profLvl[i], prof[i], anchorLvl));
         return true;   // fired (partial); the anchor is NOT touched this tick
        }
     }
   // All profitables closed -> handle the ANCHOR last (X-1). If it fails it stays
   // open; realized is pure profit (X-3) and the tier retargets it next tick.
   // E6 (O1/O7): Tier 3 passes anchorSliceVol > 0 to PARTIAL-close (slice) the
   // anchor, which SURVIVES; Tier 1/2 pass the default 0.0 -> full close (unchanged).
   if(anchorSliceVol > 0.0)
     {
      if(PositionSelectByTicket(anchorTk) && !SliceLegAtMarket(anchorTk, anchorLvl, anchorSliceVol))
         Log(LOG_WARN, StringFormat("%s: anchor L%d ticket %I64u SLICE failed after all profitables closed - anchor stays FULL, realized = pure profit (X-3/O7). Retargets next tick.",
                                    tierTag, anchorLvl, anchorTk));
     }
   else if(PositionSelectByTicket(anchorTk) && !CloseLegAtMarket(anchorTk, anchorLvl))
      Log(LOG_WARN, StringFormat("%s: anchor L%d ticket %I64u close failed after all profitables closed - stays open, realized = pure profit (X-3). Retargets next tick.",
                                 tierTag, anchorLvl, anchorTk));
   return true;
  }

//+------------------------------------------------------------------+
//| DRAWDOWN REDUCTION DISPATCHER (Tier 2 -> Tier 1 -> Tier 3)       |
//+------------------------------------------------------------------+
// Evaluated EVERY tick (T-5/T2-5), distinct from InpBarCloseEntry which gates
// recovery ENTRIES only. THREE tiers are dispatched in a fixed precedence with
// fall-through: Tier 2 (percent-of-balance) FIRST, then Tier 1 (points), then
// Tier 3 (partial-lot anchor slice) - T2-O4 precedence, extended by E6.
// Tiers 1 and 2 share ONE group + ONE fire; Tier 3 forms the same group but the
// oldest anchor contributes only a SLICE to both the close and the gate. Exactly
// ONE fire per tick across all three. Returns true when a fire was INITIATED this
// tick (caller defers recovery - H-5/H-6); false when nothing fired (disabled /
// dormant / gates unmet / whole-basket stand-down).
// (b39/TP-9: header corrected - it still described the two-tier E5 world.)
bool EvaluateBasketClose()
  {
   bool t2on = InpEnableTier2;
   bool t1on = InpEnableTier1;
   bool t3on = InpEnableTier3;
   if((!t2on && !t1on && !t3on) || g_state.levelCount == 0 || g_state.direction == 0)
      return false;
   if(g_state.trailingActive)
      return false;   // trailing owns the exit; basket close stands down (mirrors recovery)
   int dir = g_state.direction;

   int   openCount = 0;
   ulong anchorTk  = 0;
   int   anchorLvl = 2147483647;
   ulong grp[];
   int   grpLvl[];
   if(!FormBasketGroup(openCount, anchorTk, anchorLvl, grp, grpLvl))
      return false;   // anchor must exist

   // GATE A (depth, O2) per tier - own MinTrades, count-based (D-1 dormancy).
   bool t2elig = t2on && openCount >= InpTier2MinTrades;
   bool t1elig = t1on && openCount >= InpTier1MinTrades;
   bool t3elig = t3on && openCount >= InpTier3MinTrades;
   if(!t2elig && !t1elig && !t3elig)
      return false;   // dormant while shallow (D-1); matches the sealed Gate-A return

   // M-1 (E4 live-finding amendment, 2026-07-24; live gold fire pre-empted the
   // sequence AvgTP): if the group would close the WHOLE open basket (no
   // underwater survivor remains), basket close is not VALVING - it is a full
   // close, which is the sequence's OWN exit's job (AvgTP-exceeded market close /
   // BE / trail, all bank-at-market). Firing here only pre-empts the sequence TP
   // and banks LESS than the sequence reaches on its own. Stand down so basket
   // close is never worse than the baseline exit - a PARTIAL valve only. Applies
   // to BOTH tiers (T2-M1). (grp always contains the anchor; grp==openCount =>
   // every non-anchor is profitable, i.e. nothing underwater would survive.)
   if(ArraySize(grp) >= openCount)
     {
      if(!AlreadyLogged("basketstanddown:" + (string)(long)g_state.adoptionTime))
         Log(LOG_INFO, "Basket close stands down: group would close the whole basket (no underwater survivor to valve) - sequence AvgTP/BE/trail owns the full close (M-1)");
      return false;
     }

   // TIER 2 FIRST (T2-O4). GATE B (T2-O1/O2/O7): group P/L = SUM of members'
   // POSITION_PROFIT (account currency, close-side valued, price-only - handles
   // cross-currency + far-side by construction, G-V1); bar = percent of account
   // BALANCE. A positive bar guarantees the group nets > 0 (T2-G2 invariant).
   if(t2elig)
     {
      double bar = InpTier2ProfitPercent / 100.0 * AccountInfoDouble(ACCOUNT_BALANCE);
      double pnl = 0.0;
      for(int i = 0; i < ArraySize(grp); i++)
         if(PositionSelectByTicket(grp[i]))
            pnl += PositionGetDouble(POSITION_PROFIT);
      if(pnl >= bar)
        {
         Log(LOG_INFO, StringFormat("Tier 2 FIRE: %s group %d leg(s) (anchor L%d + %d profitable) | P/L %.2f >= %.2f (%.2f%% x bal %.2f)",
                                    dir < 0 ? "SELL" : "BUY", ArraySize(grp), anchorLvl, ArraySize(grp) - 1,
                                    pnl, bar, InpTier2ProfitPercent, AccountInfoDouble(ACCOUNT_BALANCE)));
         return FireGroupClose(grp, grpLvl, anchorTk, anchorLvl, dir, "Tier 2");
        }
     }

   // TIER 1 (points), fall-through. GATE B (O2/O4). grpVWAP via the SHARED lot-
   // weighted helper (C-1). Far price DIRECTION-DERIVED (SELL closes at Ask, BUY
   // at Bid). The VWAP-margin (points) is the lot-size-independent form of the
   // combined P/L test (G-2). margin >= threshold(>0) => combined P/L > 0 (G-3).
   if(t1elig)
     {
      double grpVWAP = ComputeWeightedVWAP(grp, ArraySize(grp));
      if(grpVWAP <= 0.0)
         return false;
      double farPx     = (dir < 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                                   : SymbolInfoDouble(_Symbol, SYMBOL_BID);
      double marginPts = ((dir < 0) ? (grpVWAP - farPx) : (farPx - grpVWAP)) / _Point;
      if(marginPts >= (double)InpTier1MinProfitPts)
        {
         Log(LOG_INFO, StringFormat("Tier 1 FIRE: %s group %d leg(s) (anchor L%d + %d profitable) | VWAP %s far %s margin %.1f pts >= %d/lot",
                                    dir < 0 ? "SELL" : "BUY", ArraySize(grp), anchorLvl, ArraySize(grp) - 1,
                                    DoubleToString(grpVWAP, _Digits), DoubleToString(farPx, _Digits),
                                    marginPts, InpTier1MinProfitPts));
         return FireGroupClose(grp, grpLvl, anchorTk, anchorLvl, dir, "Tier 1");
        }
     }

   // TIER 3 (partial anchor slice, points), fall-through LAST (T3-O6). SLICE the
   // oldest anchor (ClosePercent of its lots, floored, anchor >= MinLots; T3-O3/O4)
   // and gate on the SLICED-anchor group VWAP - the anchor counted at its SLICE vol
   // (T3-2/T3-6). This fires in the deep-drawdown regime the full-anchor tiers
   // cannot (their gate sinks under the full anchor loss). The anchor SURVIVES.
   if(t3elig)
     {
      double anchorVol = 0.0;
      if(PositionSelectByTicket(anchorTk))
         anchorVol = PositionGetDouble(POSITION_VOLUME);
      double step   = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
      double volMin = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
      double unit   = MathMax(volMin, step);
      // Anchor eligibility (T3-O3/SL2): needs >= MinLots AND >= 2 units so a >= 1-unit
      // slice always leaves >= 1 unit alive. Below that Tier 3 STANDS DOWN (SL4).
      if(unit > 0.0 && anchorVol >= InpTier3MinLots && anchorVol >= 2.0 * unit)
        {
         // slice = floor(anchorVol * pct) to unit, clamped [unit, anchorVol - unit] so
         // it is ALWAYS partial and both legs are valid volumes (T3-O4/SL1/SL3).
         double sliceVol = MathFloor(anchorVol * InpTier3ClosePercent / 100.0 / unit) * unit;
         if(sliceVol < unit)               sliceVol = unit;
         if(sliceVol > anchorVol - unit)   sliceVol = anchorVol - unit;
         sliceVol = NormalizeDouble(sliceVol, 8);   // kill float drift; step-precision-safe (matches ComputeLevelLot)
         double svwap = ComputeSlicedAnchorVWAP(grp, ArraySize(grp), anchorTk, sliceVol);
         if(svwap > 0.0)
           {
            double farPx     = (dir < 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                                         : SymbolInfoDouble(_Symbol, SYMBOL_BID);
            double marginPts = ((dir < 0) ? (svwap - farPx) : (farPx - svwap)) / _Point;
            if(marginPts >= (double)InpTier3MinProfitPts)
              {
               Log(LOG_INFO, StringFormat("Tier 3 FIRE: %s group %d leg(s) (anchor L%d slice %.2f of %.2f + %d profitable) | sliced-VWAP %s far %s margin %.1f pts >= %d/lot",
                                          dir < 0 ? "SELL" : "BUY", ArraySize(grp), anchorLvl, sliceVol, anchorVol, ArraySize(grp) - 1,
                                          DoubleToString(svwap, _Digits), DoubleToString(farPx, _Digits),
                                          marginPts, InpTier3MinProfitPts));
               return FireGroupClose(grp, grpLvl, anchorTk, anchorLvl, dir, "Tier 3", sliceVol);
              }
           }
        }
     }
   return false;
  }

//+------------------------------------------------------------------+
//| RECONCILIATION                                                   |
//| Terminal is truth, file is annotation.                           |
//| Stage 1 scope: rescan live positions by magic, parse _lN_ level  |
//| from comments, rebuild the live map, and compare against the     |
//| loaded file. Discrepancies are logged, live map wins. The        |
//| non-reconstructable flags are taken from the file ONLY when the  |
//| sequence is still alive at the broker.                           |
//+------------------------------------------------------------------+
int ParseLevelFromComment(const string comment)
  {
   // expected pattern fragment: "_l<N>_"  (e.g. xauusd_l3_sell)
   string c = comment;
   StringToLower(c);
   int p = StringFind(c, "_l");
   while(p >= 0)
     {
      int q = StringFind(c, "_", p + 2);
      if(q > p + 2)
        {
         string numPart = StringSubstr(c, p + 2, q - (p + 2));
         bool numeric = StringLen(numPart) > 0;
         for(int i = 0; i < StringLen(numPart) && numeric; i++)
           {
            ushort ch = StringGetCharacter(numPart, i);
            if(ch < '0' || ch > '9') numeric = false;
           }
         if(numeric)
            return (int)StringToInteger(numPart);
        }
      p = StringFind(c, "_l", p + 2);
     }
   return -1;
  }

// b39 (TP-1): THE one admission filter for "this position is ours and carries our
// tag". Extracted from RebuildLiveMap - sealed since Stage 1 - so the watcher, the
// registration fast path and the flat scan cannot drift apart (E9-P1 / matrix W-1).
// Symbol is compared NORMALIZED, matching RebuildLiveMap, NOT the raw != _Symbol the
// registration paths used through b38 (E9-P2).
// MAGIC IS THE HARD GATE and it lives HERE, nowhere else, so no caller can bypass it:
// a magic-0 mobile/adopted position fails on the second test and is invisible to every
// b39 path (E9-N1 / matrix W-3). The ADOPTION path does not call this and is untouched.
// Returns true on admission and sets lvl. lvl < 0 means the tag is UNPARSEABLE - the
// CALLER assigns the level, and it is never 0 (matrix L-3).
bool IsAdoptableOurPosition(const ulong ticket, int &lvl)
  {
   lvl = -1;
   if(!PositionSelectByTicket(ticket))
      return false;
   if(PositionGetInteger(POSITION_MAGIC) != g_magic)
      return false;
   if(NormalizeSymbol(PositionGetString(POSITION_SYMBOL)) != g_symbolNorm)
      return false;
   lvl = ParseLevelFromComment(PositionGetString(POSITION_COMMENT));
   return true;
  }

// b39 (TP-2): the ONE place a ticket enters a LIVE sequence. Every guard here is a
// sealed matrix row. Returns true only when the position was actually added.
//   W-4  never double-registers        L-1  duplicate levels adopted, loud WARN
//   L-2  unparseable tag -> maxLvl+1   L-3  level 0 is NEVER assignable
//   E9-P5 counter-direction refused (it is not a level of this sequence; grafting it
//         would corrupt the VWAP anchor every sealed tier sits on)
bool AdoptUntrackedLevel(const ulong ticket, const int rawLvl, const string src)
  {
   for(int j = 0; j < g_state.levelCount; j++)
      if(g_state.tickets[j] == ticket)
         return false;   // W-4: already tracked - silent, this runs every tick
   if(g_state.levelCount >= TRTM_MAX_LEVELS)
     {
      if(!AlreadyLogged("adoptmax:" + (string)ticket))
         Log(LOG_ERROR, StringFormat("%s: TRTM_MAX_LEVELS reached - position %I64u is open but NOT tracked. Manual review required.", src, ticket));
      return false;
     }
   if(!PositionSelectByTicket(ticket))
      return false;

   // Level resolution. maxLvl uses the same idiom as ComputeRecoveryTrigger's nextLvl
   // scan, so adoption and the recovery ladder always agree on what "next" means.
   int maxLvl = 0;
   for(int i = 0; i < g_state.levelCount; i++)
      if(g_state.levels[i] > maxLvl) maxLvl = g_state.levels[i];
   int lvl = rawLvl;
   if(lvl < 1)
     {
      lvl = maxLvl + 1;   // L-2/L-3: never 0, so it can never seize the anchor
      Log(LOG_WARN, StringFormat("%s: position %I64u has our magic but an unparseable level comment '%s' - adopted as L%d (highest, so it can never become the anchor). Manual review advised.",
                                 src, ticket, PositionGetString(POSITION_COMMENT), lvl));
     }

   int posDir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
   if(g_state.direction != 0 && posDir != g_state.direction)
     {
      if(!AlreadyLogged("adoptdir:" + (string)ticket))
         Log(LOG_ERROR, StringFormat("%s: position %I64u is %s but the live sequence is %s - NOT adopted (E9-P5: a counter-direction position is not a level of this sequence). Manual review required.",
                                     src, ticket, posDir > 0 ? "BUY" : "SELL", g_state.direction > 0 ? "BUY" : "SELL"));
      return false;
     }

   // L-1 (E9-O2a): the level is an ADDRESS for lot sizing and anchor ordering, not a
   // unique key. Adopt anyway - refusing would recreate the very orphan b39 removes.
   for(int i = 0; i < g_state.levelCount; i++)
      if(g_state.levels[i] == lvl)
        {
         Log(LOG_WARN, StringFormat("%s: DUPLICATE level L%d - ticket %I64u and existing ticket %I64u both carry it. Both are adopted and managed; anchor ordering uses the lowest level.",
                                    src, lvl, ticket, g_state.tickets[i]));
         break;
        }

   g_state.tickets[g_state.levelCount] = ticket;
   g_state.levels[g_state.levelCount]  = lvl;
   g_state.levelCount++;
   ReleaseManualExits(StringFormat("level add (L%d)", lvl));   // b24; b52/D16: SL released too (M3-4 retired)
   AnnounceDDBoundary(StringFormat("L%d opened", lvl));     // b45 (E9-R1 D-1)
   StateSave(g_state);
   Log(LOG_INFO, StringFormat("%s: L%d REGISTERED ticket %I64u %.2f lots @ %s",
                              src, lvl, ticket, PositionGetDouble(POSITION_VOLUME),
                              DoubleToString(PositionGetDouble(POSITION_PRICE_OPEN), _Digits)));   // W-5
   LogStructure();
   return true;
  }

// b39 (TP-4): the live-sequence orphan watcher. Runs EVERY tick while a sequence is
// live and adopts any of our own tagged, untracked positions - the async fill that
// arrived after RegisterNewRecovery looked for it, a crash between send and register,
// or a cause not yet seen (E9-O1/O2). O(positions), no allocation (W-6). Silent when
// there is nothing to do, so a healthy sync-broker run gains no log lines (R-4).
void WatchUntrackedLevels()
  {
   if(g_state.levelCount == 0 || g_state.direction == 0)
      return;
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      int lvl = -1;
      if(!IsAdoptableOurPosition(ticket, lvl))
         continue;
      AdoptUntrackedLevel(ticket, lvl, "Watcher");
     }
  }

void RebuildLiveMap(SequenceState &live)
  {
   StateReset(live);
   int total = PositionsTotal();
   int runningMax = 0;   // b39 (TP-10): highest level admitted SO FAR in this pass
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0)
        {
         Log(LOG_WARN, StringFormat("RebuildLiveMap: PositionGetTicket(%d) returned 0 - position skipped", i));
         continue;
        }
      if(PositionGetInteger(POSITION_MAGIC) != g_magic)
         continue;
      if(NormalizeSymbol(PositionGetString(POSITION_SYMBOL)) != g_symbolNorm)
         continue;

      string comment = PositionGetString(POSITION_COMMENT);
      int lvl = ParseLevelFromComment(comment);
      if(lvl < 0)
        {
         // b39 (TP-10 / L-3, Q-1=a): NEVER 0. Through b38 this assigned lvl = 0, and
         // FormBasketGroup picks the LOWEST level as anchor - so an UNIDENTIFIED
         // position inherited both the SL anchoring (ComputeTargets) and Tier 3's
         // slice target. runningMax is the max over positions admitted so far (the map
         // is built in one pass), so an unparseable position can still land below a
         // later-scanned higher level; that is fine - what matters is that it is never
         // 0 and so can never seize the anchor from a real L1.
         lvl = runningMax + 1;
         Log(LOG_WARN, StringFormat("RebuildLiveMap: position %I64u has our magic but unparseable level comment '%s' - counted as L%d (never 0: a level-0 position would become the anchor). Manual review advised.", ticket, comment, lvl));
        }
      if(lvl > runningMax)
         runningMax = lvl;
      if(live.levelCount >= TRTM_MAX_LEVELS)
        {
         Log(LOG_ERROR, "RebuildLiveMap: TRTM_MAX_LEVELS exceeded - further positions ignored in map");
         break;
        }
      live.tickets[live.levelCount] = ticket;
      live.levels[live.levelCount]  = lvl;
      live.levelCount++;

      long type = PositionGetInteger(POSITION_TYPE);
      int dir = (type == POSITION_TYPE_BUY) ? 1 : -1;
      if(live.direction == 0)
         live.direction = dir;
      else if(live.direction != dir)
         Log(LOG_ERROR, StringFormat("RebuildLiveMap: mixed directions under magic %d - position %I64u conflicts. Manual review required.", (int)g_magic, ticket));
     }
   // NOTE (b2): the former pass-2 tag scan is gone. Grafting an L1 into the
   // map by tag alone could adopt a foreign position into a live sequence
   // (corrupting avg entry / TP / SL anchoring). Adopted-L1 restore is now
   // state-file-first and lives in Reconcile().
  }

//+------------------------------------------------------------------+
//| STAGE 8 (b24): RECONCILE MANUAL OWNERSHIP (matrix M7)            |
//| Called at the end of Reconcile's live-sequence path. Composes    |
//| D2 + D6 over the death window:                                   |
//|  - persisted ticket missing -> structural event -> TP releases,  |
//|    SL ownership CONTINUES (M7-4)                                 |
//|  - broker uniform value != computed & != persisted -> trader     |
//|    edited while EA dead -> fresh adoption (M7-5)                 |
//|  - mixed SL where some match persisted manual -> kill landed mid |
//|    -propagation -> keep ownership, first pass completes (M7-7)   |
//|  - mixed values matching nothing -> conflict -> computed wins    |
//|    with WARN (M7-6)                                              |
//| Seeds lastApplied/armed so steady-state detection resumes with a |
//| clean baseline; sets the one-pass detection skip.                |
//+------------------------------------------------------------------+
void ReconcileManualExits(const SequenceState &file, const bool haveFile)
  {
   if(g_state.levelCount == 0)
      return;
   double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tol      = (tickSize > 0.0 ? tickSize : _Point) / 2.0;
   int    dir      = g_state.direction;

   if(g_state.trailingActive && g_state.manualTP > 0.0)
     {
      Log(LOG_INFO, "Reconcile: persisted manual TP dropped - trailing owns the exit (TP is structurally gone past activation)");
      g_state.manualTP = 0.0;
     }
   // Death-window structural event: a persisted ticket no longer lives.
   // b28 (M7-8): remember the value being released - survivors still
   // carry it at the broker (the EA's OWN pre-kill propagation) and the
   // M7-5 branch below must not re-adopt it as a trader edit (the
   // reconcile-path analogue of the b25/M5-6 discriminator).
   double releasedTP = 0.0;
   if(haveFile && g_state.manualTP > 0.0 && file.levelCount > 0)
      for(int i = 0; i < file.levelCount; i++)
        {
         bool found = false;
         for(int j = 0; j < g_state.levelCount; j++)
            if(g_state.tickets[j] == file.tickets[i]) { found = true; break; }
         if(!found)
           {
            releasedTP = g_state.manualTP;
            ReleaseManualExits(StringFormat("position closed while EA was offline (ticket %I64u - death-window structural event)", file.tickets[i]));
            break;
           }
        }

   double compTP = 0.0, compSL = 0.0;
   ComputeTargets(compTP, compSL);

   // Uniformity scan of live broker values.
   double uTP = 0.0, uSL = 0.0;
   bool   tpUni = true, slUni = true;
   int    seen = 0, slMatchManual = 0;
   string staleList = "";
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      double curTP = PositionGetDouble(POSITION_TP);
      double curSL = PositionGetDouble(POSITION_SL);
      seen++;
      if(seen == 1) { uTP = curTP; uSL = curSL; }
      else
        {
         if(MathAbs(curTP - uTP) > tol) tpUni = false;
         if(MathAbs(curSL - uSL) > tol) slUni = false;
        }
      if(g_state.manualSL > 0.0)
        {
         if(MathAbs(curSL - g_state.manualSL) <= tol)
            slMatchManual++;
         else
            staleList += (staleList == "" ? "#" : ", #") + (string)g_state.tickets[i];
        }
     }
   if(seen == 0)
      return;

   // --- TP classification (skip while trailing: no TP exists) ---
   if(!g_state.trailingActive)
     {
      if(g_state.manualTP > 0.0)
        {
         if(tpUni && MathAbs(uTP - g_state.manualTP) <= tol)
            Log(LOG_INFO, StringFormat("Reconcile: manual TP %s ownership continues across restart (broker agrees)", DoubleToString(g_state.manualTP, _Digits)));
         else if(tpUni && uTP > tol && MathAbs(uTP - compTP) > tol)
           {
            Log(LOG_INFO, StringFormat("Reconcile: manual TP re-edited to %s while EA was offline (was %s) - adopted", DoubleToString(uTP, _Digits), DoubleToString(g_state.manualTP, _Digits)));
            g_state.manualTP = uTP;
           }
         else if(!tpUni)
           {
            Log(LOG_WARN, "Reconcile: conflicting TP values found at broker after restart - manual ownership dropped, computed re-asserted (M7-6)");
            g_state.manualTP = 0.0;
           }
         else
           {
            Log(LOG_INFO, "Reconcile: broker TP matches computed - manual ownership released (reverted while EA was offline)");
            g_state.manualTP = 0.0;
           }
        }
      // b58 (D21, restart path): the `compTP > 0.0` term was the SAME HOLE as the live gate -
      // with InpInitialTPPts = 0 at one level a TP set while the EA was OFFLINE was never
      // classified either, so ownership did not survive a restart and L2 could not release it.
      // The compTP comparison is kept wherever a computed target EXISTS, so every b28/b41 case
      // below is reached exactly as before; it is only SKIPPED when there is nothing to compare
      // against. The two "EA's own value" tests inside keep their order (:3680 forbids swapping).
      else if(tpUni && uTP > tol && (compTP <= 0.0 || MathAbs(uTP - compTP) > tol))
        {
         if(releasedTP > 0.0 && MathAbs(uTP - releasedTP) <= tol)
            // b28 (M7-8): survivors wear the value the death-window release
            // just dropped - that is the EA's own stale write awaiting
            // rewrite, NOT a trader edit. Same accepted nuance as M5-6: a
            // genuine dead-edit to exactly the old value is reverted once.
            Log(LOG_INFO, StringFormat("Reconcile: survivors carry the released manual TP %s - EA's own stale write, not a trader edit (M7-8); computed %s re-asserts", DoubleToString(uTP, _Digits), DoubleToString(compTP, _Digits)));
         // b41 (E9-M1): SECOND "EA's own" test, inserted AFTER M7-8 and never replacing it.
         // M7-8 only arms when a MANUAL TP was owned pre-kill AND a level died in the death
         // window; it therefore MISSED the case Run H exposed - a purely COMPUTED value the
         // EA had applied itself, which reconcile then adopted as a trader edit because
         // g_lastAppliedTP is a runtime global that resets on init. The persisted field
         // closes exactly that hole. ORDER MATTERS AND MUST NOT BE SWAPPED: where both
         // tests could match the same number they reach the SAME conclusion (do not
         // adopt), and M7-8 running first keeps b28's sealed wording and behaviour
         // bit-identical in every case it already covered (matrix B-3).
         else if(haveFile && file.lastAppliedTP > 0.0 && MathAbs(uTP - file.lastAppliedTP) <= tol)
            Log(LOG_INFO, StringFormat("Reconcile: broker TP %s is the EA's OWN last applied value (E9-M1), not a trader edit; computed %s re-asserts", DoubleToString(uTP, _Digits), DoubleToString(compTP, _Digits)));
         else
           {
            // b58 (D21): with compTP == 0 there is no computed target to name, and printing
            // "(computed 0.00000)" would state a price that does not exist. Say what is TRUE -
            // the same D18 rule b53 applied to the SL side and b57/E-3c to the live TP path.
            Log(LOG_INFO, StringFormat("Reconcile: TP edited to %s while EA was offline (%s) - adopted as manual (M7-5); RELEASES at the next structural change (D16/D21)",
                                       DoubleToString(uTP, _Digits),
                                       compTP > 0.0 ? "computed " + DoubleToString(compTP, _Digits)
                                                    : "no EA target was active - Initial TP is 0 at this level"));
            g_state.manualTP = uTP;
           }
        }
     }

   // --- SL classification (skip while trailing: ratchet floor logic owns it, b21) ---
   if(!g_state.trailingActive)
     {
      double beFloor = g_state.beApplied ? BEStopPrice() : 0.0;
      if(g_state.manualSL > 0.0)
        {
         if(slUni && MathAbs(uSL - g_state.manualSL) <= tol)
            Log(LOG_INFO, StringFormat("Reconcile: manual SL %s ownership continues across restart (broker agrees)", DoubleToString(g_state.manualSL, _Digits)));
         else if(!slUni && slMatchManual > 0)
            Log(LOG_WARN, StringFormat("Reconcile: manual SL propagation completed after restart - %s carried a stale SL during downtime (kill landed mid-propagation, M7-7)", staleList));
         else if(slUni && uSL > tol && MathAbs(uSL - compSL) > tol &&
                 (beFloor <= 0.0 || dir * (uSL - beFloor) > tol))
           {
            Log(LOG_INFO, StringFormat("Reconcile: manual SL re-edited to %s while EA was offline (was %s) - adopted", DoubleToString(uSL, _Digits), DoubleToString(g_state.manualSL, _Digits)));
            g_state.manualSL = uSL;
           }
         else if(!slUni)
           {
            Log(LOG_WARN, "Reconcile: conflicting SL values found at broker after restart, none matching persisted manual - ownership dropped, computed re-asserted (M7-6)");
            g_state.manualSL = 0.0;
           }
         else
           {
            Log(LOG_INFO, "Reconcile: broker SL matches computed - manual ownership released (reverted while EA was offline)");
            g_state.manualSL = 0.0;
           }
        }
      else if(slUni && uSL > tol && compSL > 0.0 && MathAbs(uSL - compSL) > tol &&
              (beFloor <= 0.0 || dir * (uSL - beFloor) > tol))
        {
         // b41 (E9-M1): SL side of the same discriminator. There is no M7-8 analogue on
         // this branch (the death-window release is TP-only, by the b24 asymmetric-
         // lifetime decision), so this is the only "EA's own" test here.
         if(haveFile && file.lastAppliedSL > 0.0 && MathAbs(uSL - file.lastAppliedSL) <= tol)
            Log(LOG_INFO, StringFormat("Reconcile: broker SL %s is the EA's OWN last applied value (E9-M1), not a trader edit; computed %s re-asserts", DoubleToString(uSL, _Digits), DoubleToString(compSL, _Digits)));
         else
           {
            Log(LOG_INFO, StringFormat("Reconcile: SL edited to %s while EA was offline (computed %s) - adopted as manual (M7-5); RELEASES at the next structural change (E9-R2 D16)", DoubleToString(uSL, _Digits), DoubleToString(compSL, _Digits)));
            g_state.manualSL = uSL;
           }
        }
     }

   // Seed enforcement baseline: these ARE our own applied values (b21 note
   // on the ratchet floor stays consistent - the floor is our own SL).
   for(int i = 0; i < g_state.levelCount; i++)
      MarkExitsApplied(g_state.tickets[i]);
   // b41 (E9M1-D1, QP1): seed the runtime discriminator from the PERSISTED value first,
   // so the b25 in-session guard starts WARM after a restart instead of blind for one
   // apply cycle. A manual value still overrides below - it is the more specific claim.
   if(haveFile && !g_state.trailingActive) g_lastAppliedTP = file.lastAppliedTP;
   if(haveFile)                            g_lastAppliedSL = file.lastAppliedSL;
   if(g_state.manualTP > 0.0 && !g_state.trailingActive)
      g_lastAppliedTP = g_state.manualTP;
   if(g_state.manualSL > 0.0)
      g_lastAppliedSL = g_state.manualSL;
   g_state.lastAppliedTP = g_lastAppliedTP;   // keep struct and runtime in step from tick 0
   g_state.lastAppliedSL = g_lastAppliedSL;
   g_manualDetectSkipOnce = true;
   StateSave(g_state);
  }

void Reconcile()
  {
   SequenceState live;
   RebuildLiveMap(live);            // magic-owned positions only (b2)

   SequenceState file;
   bool haveFile = StateLoad(file); // may be a live-sequence state OR a flat marker
   datetime lastClose = haveFile ? file.lastCloseTime : 0;

   // --- State-file-first restore of the adopted (magic 0) L1 ---
   if(haveFile && file.adoptedL1 && file.levelCount > 0)
     {
      ulong l1Ticket = 0;
      for(int i = 0; i < file.levelCount; i++)
         if(file.levels[i] == 1) { l1Ticket = file.tickets[i]; break; }

      if(l1Ticket > 0 && PositionSelectByTicket(l1Ticket) &&
         PositionGetString(POSITION_SYMBOL) == _Symbol)
        {
         int posDir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
         if(live.direction != 0 && live.direction != posDir)
            Log(LOG_ERROR, StringFormat("Reconcile: recorded L1 ticket %I64u direction conflicts with magic-level positions - L1 NOT restored. Manual review required.", l1Ticket));
         else if(live.levelCount < TRTM_MAX_LEVELS)
           {
            live.tickets[live.levelCount] = l1Ticket;
            live.levels[live.levelCount]  = 1;
            live.levelCount++;
            live.adoptedL1 = true;
            if(live.direction == 0)
               live.direction = posDir;
            Log(LOG_INFO, StringFormat("Reconcile: restored adopted L1 ticket %I64u from state file", l1Ticket));
           }
        }
      else if(l1Ticket > 0)
        {
         // b43 (E9-Q2, A-1/C-1): THIS IS THE FIRST LINE OF THE 2026-09-18 LOG. Through b42 it
         // asserted "closed while EA was offline" purely because PositionSelectByTicket had
         // failed - and the position was alive the whole time. Classify before claiming.
         int    l1Reason = 0;
         double l1Cpx    = 0.0;
         if(TicketConfirmedClosed(l1Ticket, l1Reason, l1Cpx))
            Log(LOG_WARN, StringFormat("Reconcile: recorded adopted L1 ticket %I64u CONFIRMED closed while the EA was offline (closing deal found in history%s)",
                                       l1Ticket,
                                       l1Reason == 1 ? ", TP hit" : l1Reason == 2 ? ", SL hit"
                                       : l1Reason == 3 ? ", stop-out" : ""));
         else
            Log(LOG_WARN, StringFormat("Reconcile: recorded adopted L1 ticket %I64u is NOT selectable and has NO closing deal in history - MT5 has not confirmed it closed, so the record is KEPT (E9-Q2). No cause is asserted.", l1Ticket));
        }
     }

   if(live.levelCount == 0)
     {
      // Flat at the broker (any tagged magic-0 positions are handled by
      // the OnTick adoption scan, subject to the stale-tag gate).
      // b43 (E9-Q2, A-1/A-4/A-5/B-1/B-2): *** THIS IS THE 2026-09-18 SITE. ***
      // Through b42 ANY empty live map at init led straight to StateReset + StateSave, so an
      // unpopulated position cache DESTROYED the record - including the adoptedL1 ticket,
      // whose only copy this file is (RebuildLiveMap cannot see a magic-0 position).
      // NOW: classify EVERY ticket the file claims before writing anything. Deletion goes
      // MT5 -> file and needs AFFIRMATIVE evidence; an absence keeps the record.
      if(haveFile && file.levelCount > 0)
        {
         int    unknownN = 0;
         string unknownList = "";
         for(int i = 0; i < file.levelCount; i++)
           {
            int    r = 0;
            double cpx = 0.0;
            if(!TicketConfirmedClosed(file.tickets[i], r, cpx))
              {
               unknownN++;
               unknownList += (unknownList == "" ? "#" : ", #") + (string)file.tickets[i];
              }
           }
         if(unknownN > 0)
           {
            // A-1/A-4: at least one claimed ticket is UNKNOWN. DO NOT reset, DO NOT save -
            // the record must survive this init. OnTick settles it: b39/F-2 re-adopts our
            // magic levels, and the adoptedL1 record is still here for a later reconcile.
            // B-1/B-2: unless the record is already past the age bound, in which case the
            // ticket really is gone and holding it forever serves nothing.
            long ageSec = (long)TimeCurrent() - (long)file.lastSaved;
            if(ageSec > TRTM_UNKNOWN_MAX_AGE_SEC)
               Log(LOG_WARN, StringFormat("Reconcile: %d claimed ticket(s) %s are NOT selectable and have NO closing deal, and this record is %d days old (bound %d) - EXPIRED, discarding it (E9-Q2 B-1).",
                                          unknownN, unknownList, (int)(ageSec / 86400), TRTM_UNKNOWN_MAX_AGE_SEC / 86400));
            else
              {
               Log(LOG_WARN, StringFormat("Reconcile: file claims %d level(s) and the broker reads EMPTY, but %d ticket(s) %s have NO closing deal in history - MT5 has NOT confirmed they closed. The record is KEPT and NOTHING is written (E9-Q2 A-1). No cause is asserted. Record age %d of %d days.",
                                          file.levelCount, unknownN, unknownList,
                                          (int)(ageSec / 86400), TRTM_UNKNOWN_MAX_AGE_SEC / 86400));
               // b44 (E9-Q2-D2, A-7/A-8/A-9): leave g_state FLAT. "Keep the record" means
               // PRESERVE THE FILE, not resurrect an unconfirmed ticket as a live sequence.
               // b43 did `g_state = file` here, so levelCount stayed 1 and OnDeinit's
               // `if(levelCount > 0) StateSave()` REWROTE the file on the next deinit -
               // the A-8 FAIL Jeff caught on 2026-10-03 from a "#0" in one log line.
               // The record survives ON DISK, untouched, for a later reconcile.
               // StateReset (not just levelCount = 0) also clears tickets[]/levels[], so no
               // level-0 remnant can reach FormBasketGroup and seize the Tier 3 anchor (A-9).
               // THE lastCloseTime CARRY IS LOAD-BEARING: g_state is a zero-initialised
               // global, and all three stale-tag gates read `lastCloseTime > 0`, so a zero
               // anchor would make the gate STAND DOWN and every tagged magic-0 position
               // become adoptable - including stale ones the EA must refuse. Without this
               // line A-7 would fix one defect and open another.
               StateReset(g_state);
               g_state.lastCloseTime = lastClose;
               return;           // NO StateSave - the file on disk is left exactly as it is
              }
           }
         else
            // A-5: every claimed ticket is CONFIRMED closed. This is a genuine flat, and it
            // MUST still anchor the stale-tag gate or a stale tagged L1 becomes adoptable.
            Log(LOG_WARN, StringFormat("Reconcile: file claims %d level(s) but every one is CONFIRMED closed in history - sequence closed while EA was offline", file.levelCount));
         // Best available bound for the gate: the last moment the terminal
         // saw the sequence alive. Anything opened after that is fresh.
         if(lastClose < file.lastSaved)
            lastClose = file.lastSaved;
        }
      StateReset(g_state);
      g_state.lastCloseTime = lastClose;
      StateSave(g_state);   // persist flat marker
      Log(LOG_INFO, "Reconcile complete: FLAT");
      return;
     }

   // Live sequence exists: live map is the sequence, file supplies flags.
   g_state = live;
   g_state.lastCloseTime = lastClose;
   if(haveFile && file.levelCount > 0)
     {
      if(file.levelCount != live.levelCount)
         Log(LOG_WARN, StringFormat("Reconcile: level count file=%d vs broker=%d - broker wins", file.levelCount, live.levelCount));
      g_state.trailOverride  = file.trailOverride;
      g_state.beOverride     = file.beOverride;
      g_state.trailingActive = file.trailingActive;
      g_state.beApplied      = file.beApplied;
      g_state.adoptionTime   = file.adoptionTime;
      g_state.baseLot        = file.baseLot;
      g_state.manualTP       = file.manualTP;   // b24: refined by ReconcileManualExits below
      g_state.manualSL       = file.manualSL;
      Log(LOG_INFO, StringFormat("Reconcile: flags restored (trailOverride=%s beOverride=%s trailingActive=%s beApplied=%s)",
                                 g_state.trailOverride ? "T" : "F", g_state.beOverride ? "T" : "F",
                                 g_state.trailingActive ? "T" : "F", g_state.beApplied ? "T" : "F"));
     }
   else
     {
      // Live magic-owned positions but no usable file: flags lost. The EA
      // does NOT guess at grafting a tagged L1 into a live sequence - if
      // one belongs here, only the state file can prove it.
      g_state.adoptionTime = TimeCurrent();
      // baseLot lost with the file: derive from L1 if present, else the
      // smallest tracked volume (WARN - multiplier math may be off).
      for(int i = 0; i < g_state.levelCount; i++)
         if(g_state.levels[i] == 1 && PositionSelectByTicket(g_state.tickets[i]))
            g_state.baseLot = PositionGetDouble(POSITION_VOLUME);
      if(g_state.baseLot <= 0.0)
        {
         double minVol = 0.0;
         for(int i = 0; i < g_state.levelCount; i++)
            if(PositionSelectByTicket(g_state.tickets[i]))
              {
               double v = PositionGetDouble(POSITION_VOLUME);
               if(minVol == 0.0 || v < minVol) minVol = v;
              }
         g_state.baseLot = minVol;
         Log(LOG_WARN, StringFormat("Reconcile: baseLot lost with state file - derived %.2f from smallest open volume; recovery lot math may differ from original intent", g_state.baseLot));
        }
      Log(LOG_ERROR, StringFormat("Reconcile: %d live level(s) but NO state file - overrides reset to defaults, adoptionTime set to now. Any tagged magic-0 L1 is NOT auto-grafted: manual review required.", live.levelCount));
     }
   ResetExitEnforcement();   // post-restart enforcement recomputes from scratch (S7)
   ReconcileManualExits(file, haveFile);   // b24: manual ownership over the death window (M7) - runs AFTER the reset it seeds
   CancelOwnPendingOrders("live sequence restored at init");   // P8. (P9: a pending found while FLAT is left alone - it registers on fill.)
   StateSave(g_state);
   LogStructure();
   Log(LOG_INFO, StringFormat("Reconcile complete: dir=%s levels=%d%s", g_state.direction > 0 ? "BUY" : "SELL", g_state.levelCount, g_state.adoptedL1 ? " (adopted L1)" : ""));
  }

//+------------------------------------------------------------------+
//| SELF-TEST (Stage 1 verification aid)                             |
//| Writes a synthetic state to a temp file, reads it back, compares |
//| field by field. PASS/FAIL logged. Deletes temp file after.       |
//+------------------------------------------------------------------+
bool RunStateSelfTest()
  {
   string realFile = g_stateFile;
   g_stateFile = TRTM_DIR_BASE + "selftest_" + g_symbolNorm + ".json";

   SequenceState w;
   StateReset(w);
   w.direction = -1;
   w.levelCount = 3;
   w.tickets[0] = 111; w.tickets[1] = 222; w.tickets[2] = 333;
   w.levels[0] = 1;    w.levels[1] = 2;    w.levels[2] = 3;
   w.trailOverride  = true;
   w.beOverride     = false;
   w.trailingActive = true;
   w.beApplied      = false;
   w.adoptionTime   = D'2026.01.01 00:00';
   w.lastCloseTime  = D'2026.01.02 00:00';
   w.baseLot        = 0.03;
   w.manualTP       = 1234.56789;   // b24: new persisted fields covered
   w.manualSL       = 987.654;
   w.lastAppliedTP  = 2345.6789;    // b41: same, for the E9-M1 fields (matrix C-2)
   w.lastAppliedSL  = 876.543;
   // b60 (E10 schema v6): the unmanaged register is persisted, so the self-test must
   // cover it - every other persisted field is covered here and this one is no different.
   w.unmanagedCount = 2;
   w.unmanaged[0]   = 444;
   w.unmanaged[1]   = 555;

   bool ok = StateSave(w);
   SequenceState r;
   ok = ok && StateLoad(r);
   ok = ok && (r.direction == w.direction);
   ok = ok && (r.levelCount == w.levelCount);
   ok = ok && (r.tickets[0] == 111 && r.tickets[1] == 222 && r.tickets[2] == 333);
   ok = ok && (r.levels[2] == 3);
   ok = ok && (r.trailOverride == true) && (r.beOverride == false);
   ok = ok && (r.trailingActive == true) && (r.beApplied == false);
   ok = ok && (MathAbs(r.lastAppliedTP - w.lastAppliedTP) < 1e-6);   // b41 (C-2)
   ok = ok && (MathAbs(r.lastAppliedSL - w.lastAppliedSL) < 1e-6);   // b41 (C-2)
   ok = ok && (r.adoptionTime == w.adoptionTime);
   ok = ok && (r.lastCloseTime == w.lastCloseTime);
   ok = ok && (MathAbs(r.baseLot - w.baseLot) < 0.0000001);
   ok = ok && (MathAbs(r.manualTP - w.manualTP) < 0.0000001);   // b24
   ok = ok && (MathAbs(r.manualSL - w.manualSL) < 0.0000001);   // b24
   ok = ok && (r.unmanagedCount == 2);                              // b60 (E10 v6)
   ok = ok && (r.unmanaged[0] == 444 && r.unmanaged[1] == 555);     // b60 (E10 v6)

   FileDelete(g_stateFile);
   g_stateFile = realFile;
   Log(ok ? LOG_INFO : LOG_ERROR, StringFormat("State persistence self-test: %s", ok ? "PASS" : "FAIL"));
   return ok;
  }

//+------------------------------------------------------------------+
//| GUI PANEL + DASHBOARD (Stage 5)                                  |
//| Input surfaces and displays ONLY - no changes to adoption,       |
//| recovery, or exit behavior. Locked rules this stage:             |
//|  - Two-step confirm on every money button (10s window, the       |
//|    confirm text shows the MM-computed lot / floating PnL)        |
//|  - E4: clicking the opposite entry button switches the arm       |
//|  - P7: one pending order max; pending must be canceled before    |
//|    a market entry is accepted                                    |
//|  - P8: the EA cancels its OWN pending order the moment a         |
//|    sequence starts by any path (adoption, button, reconcile)     |
//|  - Panel position/colors are constants: the Stage 1 input        |
//|    dialog layout is locked, no new inputs                        |
//+------------------------------------------------------------------+
const string PNL = "TRTM_";    // object-name prefix; deinit deletes by prefix
#define PNL_X          10
#define PNL_Y          30
#define PNL_W          340
#define PNL_ROW_H      16
#define PNL_PAD        10
#define PNL_HDR_H      22
#define PNL_BTN_H      22
#define PNL_BTN_GAP    6
#define PNL_FONT       "Consolas"
#define PNL_FSIZE      8
#define ARM_WINDOW_MS  10000       // confirm window (locked: 10s auto-revert)

#define COL_BG       C'18,22,28'
#define COL_BORDER   C'70,78,90'
#define COL_TEXT     clrGainsboro
#define COL_DIM      clrDarkGray
#define COL_BUY      C'36,140,90'
#define COL_BUY_ARM  C'20,190,115'
#define COL_SELL     C'170,60,55'
#define COL_SELL_ARM C'225,85,70'
#define COL_WARN     clrGoldenrod
#define COL_ACCENT   C'110,155,225'
#define COL_OFF      C'60,64,72'

enum ENUM_ARM_STATE
  {
   ARM_NONE  = 0,
   ARM_BUY   = 1,
   ARM_SELL  = 2,
   ARM_CLOSE = 3
  };

ENUM_ARM_STATE g_armState    = ARM_NONE;
ulong          g_armExpiryMs = 0;      // GetTickCount64() deadline
double         g_armLot      = 0.0;    // lot computed + clamped at ARM time (E1)
int            g_pendDir     = 0;      // placement line: 0 none, 1 buy, -1 sell
int            g_nudgePts    = 50;     // [TESTER] pending-line nudge step, clamped >=1 at init (transient)
bool           g_entryEnabled = true;  // false: Percent Risk + SL=0 (locked rule)
//--- b17: config-blocked state (Jeff request, S6-1 finding). Invalid inputs no
//--- longer deinit the EA - it stays attached with ALL trading frozen, every
//--- button gray (b14 language: gray = config-blocked), and the first
//--- validation ERROR on the dashboard warning row. Never silent: live
//--- positions found while blocked are WARNed at init.
bool   g_configBlocked = false;
// b60 (E10 STACK-1, matrix F-8/F-9): the CLAMPED stack size. An input is read-only in MQL5,
// so the validated value lives here. Bounds are a PRECONDITION CHECKED ONCE AT INIT, not a
// caveat re-tested per click - the 60/30 BE failure of 2026-12-02 happened precisely because
// a precondition was treated as a caveat.
int    g_entryStackLevels = 1;
string g_cfgReason     = "";     // first validation ERROR (dashboard warning row)
bool   g_cfgCapture    = false;  // Log() records the first ERROR while true

//--- b19: mobile push for events the user must know about while away from
//--- the desktop (Jeff decision: NOTIFY, never auto-close - a config error
//--- must not cost an open, exit-protected position money). Requires the
//--- MetaQuotes ID in terminal Options -> Notifications; failure is logged
//--- once, never spammed.
bool   g_notifyFailed = false;   // sticky per attach: one failure WARN only
string g_notifyQueue[];          // b21: SendNotification is silently dropped
                                 // when called during OnInit (confirmed via
                                 // Journal in S6-22) - queue and flush from
                                 // the first OnTimer pass instead. The timer
                                 // runs even while config-blocked.
void NotifyMobile(const string msg)
  {
   int n = ArraySize(g_notifyQueue);
   ArrayResize(g_notifyQueue, n + 1);
   g_notifyQueue[n] = "TRTM " + g_symbolNorm + ": " + msg;
  }

void NotifyFlush()
  {
   if(g_notifyFailed && ArraySize(g_notifyQueue) > 0)
     { ArrayResize(g_notifyQueue, 0); return; }
   for(int i = 0; i < ArraySize(g_notifyQueue); i++)
     {
      if(!SendNotification(g_notifyQueue[i]))
        {
         g_notifyFailed = true;
         Log(LOG_WARN, "Mobile push FAILED - set your MetaQuotes ID in Options -> Notifications (further pushes suppressed this attach)");
         break;
        }
     }
   ArrayResize(g_notifyQueue, 0);
  }

//--- b19 Guard C pre-screen (b11 precedent: refuse at the DOOR, not at the
//--- first recovery signal). Fixed recovery mode only - all other modes are
//--- non-decreasing by construction once init passes. Gated on recovery
//--- being enabled: with recovery off the mismatch is harmless.
bool EntryLotRecoveryConsistent(const double lot, const bool silent = false)
  {
   if(!InpEnableRecovery || InpRecoveryMultMode != RM_FIXED)
      return true;
   if(lot <= InpFixedRecoveryLot + 0.0000001)
      return true;
   if(!silent)
      Log(LOG_WARN, StringFormat("Entry REFUSED: L1 lot %.2f > Fixed recovery lot %.2f - recovery levels could never be non-decreasing (Guard C pre-screen). Raise Fixed recovery lot or lower the entry lot.",
                                 lot, InpFixedRecoveryLot));
   return false;
  }

//--- Volume clamp for L1 entry lots. Mirrors ComputeLevelLot's broker
//--- normalization but rounds DOWN (risk-first: a risk- or ratio-derived
//--- lot must never round up past the configured risk). Clamping UP to
//--- the broker minimum is the one case that exceeds it - WARNed loudly.
double ClampEntryVolume(const double raw, const bool silent = false)
  {
   double step   = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   double volMin = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double volMax = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
   double lot = raw;
   if(step > 0.0)
      lot = MathFloor(lot / step + 0.0000001) * step;
   if(lot < volMin)
     {
      // Guard A (b10, LOCKED): never clamp UP - a lot the user did not
      // configure is a risk violation. Refuse instead (M1).
      if(!silent)
         Log(LOG_ERROR, StringFormat("Entry REFUSED: computed lot %.4f is below broker minimum %.2f - opening the minimum would EXCEED the configured money-management amount (Guard A). Adjust risk/ratio settings or use Fixed mode.", raw, volMin));
      return 0.0;
     }
   if(lot > volMax)
     {
      if(!silent)
         Log(LOG_WARN, StringFormat("Entry lot %.4f exceeds broker maximum %.2f - clamped down", raw, volMax));
      lot = volMax;
     }
   lot = NormalizeDouble(lot, 8);
   if(!silent && MathAbs(lot - raw) > 0.0000001)
      Log(LOG_INFO, StringFormat("Entry lot %.4f normalized to %.4f (step %.4f, min %.2f, max %.2f)", raw, lot, step, volMin, volMax));
   return lot;
  }

//--- L1 entry lot from the selected money-management mode. This is the
//--- first build where MM_BALANCE_RATIO and MM_PERCENT_RISK are
//--- executable. Returns 0.0 on any failure (caller refuses, logged).
double ComputeEntryLot(const bool silent = false)
  {
   // silent = display path (dashboard L1-lot row, 500ms): identical math,
   // no logging - the loud click path stays the single source of refusals.
   double balance = AccountInfoDouble(ACCOUNT_BALANCE);
   double raw = 0.0;
   switch(InpMoneyMode)
     {
      case MM_FIXED_LOT:
         raw = InpEntryLotSize;
         break;
      case MM_BALANCE_RATIO:
         if(InpBalancePerLot <= 0.0)
           {
            if(!silent)
               Log(LOG_ERROR, "Balance Ratio mode: Balance per 0.01 Lot <= 0 - entry refused");
            return 0.0;
           }
         raw = balance / InpBalancePerLot * 0.01;
         break;
      case MM_PERCENT_RISK:
        {
         if(InpStopLossPts <= 0)
           {
            if(!silent)
               Log(LOG_ERROR, "Percent Risk mode requires Stop Loss > 0 - entry refused (locked rule)");
            return 0.0;
           }
         double tickVal = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
         double tickSz  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
         if(tickSz <= 0.0) tickSz = _Point;
         double perPointPerLot = tickVal * (_Point / tickSz);
         if(perPointPerLot <= 0.0)
           {
            if(!silent)
               Log(LOG_ERROR, "Percent Risk mode: symbol tick value unavailable - entry refused");
            return 0.0;
           }
         raw = (balance * InpRiskPercent / 100.0) / (InpStopLossPts * perPointPerLot);
         break;
        }
     }
   if(raw <= 0.0)
     {
      if(!silent)
         Log(LOG_ERROR, StringFormat("Entry lot computed as %.4f (<= 0) - entry refused. Check money-management inputs.", raw));
      return 0.0;
     }
   return ClampEntryVolume(raw, silent);
  }

// Guard B (b10, revised b12 - LOCKED): an SL distance that reaches at or
// below price zero is broken configuration. A buy stop would compute <= 0
// (Stage 3 would treat it as OFF and the trade would run UNPROTECTED);
// b12 (M4 revised, Jeff): the rule is DIRECTION-INDEPENDENT for
// consistency - broken SL config blocks ALL orders until fixed, even
// though a sell's far stop would technically be placeable. Checked at
// arm, at placement, at confirm (vs line price for pendings, M5), and
// at execution. silent = dashboard path.
bool EntrySLRealizable(const double refPx, const bool silent = false)
  {
   if(InpStopLossPts <= 0)
      return true;
   double stopDepth = refPx - InpStopLossPts * _Point;
   if(stopDepth > 0.0)
      return true;
   if(!silent)
      Log(LOG_ERROR, StringFormat("Entry REFUSED: Stop Loss %d pts from %s computes to %s (<= 0) - orders blocked until Stop Loss is reduced (Guard B).",
                                  InpStopLossPts, DoubleToString(refPx, _Digits), DoubleToString(stopDepth, _Digits)));
   return false;
  }

//--- Own pending orders (P7/P8). No persistence: the broker's order book
//--- is the truth, scanned on demand (terminal-is-truth).
// b39 (TP-7 / E9-O2d): only these four are GENUINE pending orders. An
// ORDER_TYPE_BUY / ORDER_TYPE_SELL sitting in the order book is a market order whose
// fill is IN FLIGHT - on an asynchronous-fill broker it is about to become one of our
// positions, and it must never be counted as a pending or deleted as one.
bool IsGenuinePendingType(const long t)
  {
   return (t == ORDER_TYPE_BUY_LIMIT  || t == ORDER_TYPE_BUY_STOP ||
           t == ORDER_TYPE_SELL_LIMIT || t == ORDER_TYPE_SELL_STOP);
  }

int CountOwnPendingOrders()
  {
   int count = 0;
   for(int i = 0; i < OrdersTotal(); i++)
     {
      ulong ticket = OrderGetTicket(i);
      if(ticket == 0) continue;
      if(OrderGetInteger(ORDER_MAGIC) != g_magic) continue;
      if(OrderGetString(ORDER_SYMBOL) != _Symbol) continue;
      if(!IsGenuinePendingType(OrderGetInteger(ORDER_TYPE))) continue;   // b39/O-4
      count++;
     }
   return count;
  }

// Broker minimum distance (points) between a pending price and market.
// Read live - brokers can widen it (e.g. around news). 0 = server-side
// discretion, no fixed band published.
int BrokerStopsLevelPts()
  {
   return (int)SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL);
  }

// b15: the P8 explainer only belongs on P8 cancels; a user-initiated
// cancel is a normal action (INFO), not a warning (Jeff finding in G9).
void CancelOwnPendingOrders(const string reason, const bool isP8 = true)
  {
   for(int i = OrdersTotal() - 1; i >= 0; i--)
     {
      ulong ticket = OrderGetTicket(i);
      if(ticket == 0) continue;
      if(OrderGetInteger(ORDER_MAGIC) != g_magic) continue;
      if(OrderGetString(ORDER_SYMBOL) != _Symbol) continue;
      if(!IsGenuinePendingType(OrderGetInteger(ORDER_TYPE))) continue;   // b39/O-3
      if(g_trade.OrderDelete(ticket))
        {
         if(isP8)
            Log(LOG_WARN, StringFormat("Pending order %I64u CANCELED: %s (P8: a pending must never fill into a live sequence)", ticket, reason));
         else
            Log(LOG_INFO, StringFormat("Pending order %I64u CANCELED: %s", ticket, reason));
        }
      else
         Log(LOG_ERROR, StringFormat("Pending order %I64u cancel FAILED (retcode %d: %s) - reason was: %s. Cancel it manually.", ticket, (int)g_trade.ResultRetcode(), g_trade.ResultRetcodeDescription(), reason));
     }
  }

//--- Direct L1 registration for EA-opened entries (button market orders
//--- and pending fills). NOT the adoption path: our magic, our tag,
//--- adoptedL1 = false. Cache lesson applied: called only AFTER the
//--- position exists at the broker; state is rebuilt from scratch here.
// b39 (TP-6): seedLvl defaults to 1, so both b38 call sites keep byte-identical
// behaviour (R-1). It is passed > 1 only by the flat-state rebuild, which may have to
// seed a sequence from a surviving L2+ orphan when no L1 exists (matrix F-1/F-2).
void RegisterButtonL1(const ulong ticket, const int seedLvl = 1)
  {
   if(!PositionSelectByTicket(ticket))
     {
      Log(LOG_ERROR, StringFormat("RegisterButtonL1: ticket %I64u vanished before registration - manual review required", ticket));
      return;
     }
   int posDir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
   datetime keepLastClose = g_state.lastCloseTime;
   StateReset(g_state);
   g_state.lastCloseTime = keepLastClose;
   g_state.direction    = posDir;
   g_state.levelCount   = 1;
   g_state.tickets[0]   = ticket;
   g_state.levels[0]    = (seedLvl >= 1 ? seedLvl : 1);   // b39: never 0 (L-3)
   g_state.adoptedL1    = false;                             // EA-owned, not adopted
   g_state.baseLot      = PositionGetDouble(POSITION_VOLUME);
   g_state.adoptionTime = TimeCurrent();
   ResetExitEnforcement();
   // b39 (F-4): an L2+ seed's volume is a LADDER lot, not the base lot. It is the best
   // available bound with no L1 and no state file, but recovery multiplier math keys off
   // baseLot, so say so out loud - same idiom as Reconcile's lost-baseLot WARN.
   if(g_state.levels[0] > 1)
      Log(LOG_WARN, StringFormat("baseLot derived %.2f from the L%d seed (no L1 present) - recovery lot math may differ from the original sequence intent. Manual review advised.",
                                 g_state.baseLot, g_state.levels[0]));
   CancelOwnPendingOrders("sequence started (EA L1 registered)");   // P8 (no-op if this L1 WAS the pending)
   StateSave(g_state);
   LogStructure();
   Log(LOG_INFO, StringFormat("EA L%d REGISTERED: ticket %I64u %s %.2f lots @ %s. Exits apply next tick.",
                              g_state.levels[0], ticket, posDir > 0 ? "BUY" : "SELL",
                              PositionGetDouble(POSITION_VOLUME),
                              DoubleToString(PositionGetDouble(POSITION_PRICE_OPEN), _Digits)));
  }

//--- Finds an untracked our-magic position carrying our L1 tag. Used
//--- right after a button market order, and every flat tick as the
//--- pending-fill watcher (P5) - which also covers a crash between
//--- OrderSend and registration (terminal-is-truth).
// b39 (TP-5): re-expressed over the shared admission filter (E9-P1). The one-shot
// orphan ERROR that used to live here for lvl > 1 is GONE - that branch WAS the hole
// matrix F-2 closes. An L2+ orphan is no longer merely complained about; it is adopted
// by FindUntrackedOurSeed below.
// b60 (E10 STACK-1): the level-N counterpart of FindUntrackedOurL1, for the entry
// stack. FindUntrackedOurL1 filters `lvl != 1` by design (it seeds a FLAT sequence),
// so it cannot see a stack's L2+. Same admission filter, same untracked test - only the
// level compared differs. Kept beside its sibling so the two cannot drift (E9-P1).
ulong FindUntrackedOurLevel(const int wantLvl)
  {
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      int lvl = -1;
      if(!IsAdoptableOurPosition(ticket, lvl)) continue;
      if(lvl != wantLvl) continue;
      bool tracked = false;
      for(int j = 0; j < g_state.levelCount; j++)
         if(g_state.tickets[j] == ticket) { tracked = true; break; }
      if(!tracked)
         return ticket;
     }
   return 0;
  }

ulong FindUntrackedOurL1()
  {
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      int lvl = -1;
      if(!IsAdoptableOurPosition(ticket, lvl)) continue;
      if(lvl != 1) continue;
      bool tracked = false;
      for(int j = 0; j < g_state.levelCount; j++)
         if(g_state.tickets[j] == ticket) { tracked = true; break; }
      if(!tracked)
         return ticket;
     }
   return 0;
  }

// b39 (TP-5 / E9-O2c, matrix F-1/F-2): the flat-state counterpart of the watcher.
// Returns the LOWEST-level untracked our-magic tagged position, so a rebuilt sequence
// is seeded by its oldest surviving level and the anchor ordering stays meaningful.
// An unparseable tag (lvl < 0) is admitted as a LAST-RESORT seed only, never at
// level 0 - the caller seeds it at L1 (L-3).
ulong FindUntrackedOurSeed(int &seedLvl)
  {
   ulong best      = 0;
   int   bestLvl   = 0;
   bool  bestParsed = false;   // a PARSED level always outranks an unparseable one
   int   total     = PositionsTotal();
   for(int i = 0; i < total; i++)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      int lvl = -1;
      if(!IsAdoptableOurPosition(ticket, lvl)) continue;
      bool tracked = false;
      for(int j = 0; j < g_state.levelCount; j++)
         if(g_state.tickets[j] == ticket) { tracked = true; break; }
      if(tracked) continue;
      bool parsed = (lvl >= 1);
      // Ranking, in order: any parsed level beats any unparseable one; among parsed,
      // the LOWEST wins. A parsed level is used verbatim - it is never compared against
      // a sentinel, so a nonsense high level (e.g. a rewritten '_l99_') can never be
      // mistaken for "unparseable" and silently reseeded to L1.
      bool better = (best == 0)
                    || (parsed && !bestParsed)
                    || (parsed && bestParsed && lvl < bestLvl);
      if(better)
        {
         best       = ticket;
         bestLvl    = lvl;
         bestParsed = parsed;
        }
     }
   if(best != 0)
      seedLvl = (bestParsed ? bestLvl : 1);   // unparseable seed starts at L1, never 0
   return best;
  }

// Stage 5 / P5, extended by b39. Runs BEFORE TryAdopt in OnTick. It REGISTERS only
// our-magic positions (the IsAdoptableOurPosition gate), and it never adopts, closes
// or modifies a magic-0 position. It does READ magic-0 positions once, through the
// side-effect-free AdoptionCandidateExists, purely to decide whether to stand down
// for the tick - which is what keeps the sealed adoption ordering, the stale-tag gate
// and the MMT-off notice intact (matrix F-3 / E9-P6).
void CheckOwnPendingFillWhenFlat()
  {
   ulong ticket = FindUntrackedOurL1();
   if(ticket != 0)
     {
      // L1 is preferred as the seed: baseLot is then genuinely the base lot (F-4).
      Log(LOG_INFO, StringFormat("Own L1 position %I64u found while FLAT (pending fill or recovered send) - registering", ticket));
      RegisterButtonL1(ticket);
      return;
     }
   // b39 (F-2): no L1, but a higher recovery level may be sitting there unmanaged -
   // the state Jeff was one L1 close away from on 2026-07-27. Through b38 this only
   // logged a one-shot ERROR and the position kept sitting with no TP and no SL.
   int seedLvl = 1;
   ulong seed = FindUntrackedOurSeed(seedLvl);
   if(seed == 0)
      return;
   // b39 (E9-P6, matrix F-3): YIELD TO ADOPTION. This function runs BEFORE TryAdopt,
   // and seeding here would set levelCount > 0 and skip it for the tick - stranding an
   // adoptable magic-0 L1 (mixed mobile-L1 + EA-L2/L3 sequence, exactly the shape
   // E9-N1 blesses) and anchoring the sequence on a LADDER lot instead of the base lot.
   // If a candidate exists, do nothing: TryAdopt takes L1 as the anchor this tick and
   // WatchUntrackedLevels adopts L2+ into it on the same tick. The seed branch then
   // fires only on a genuinely L1-less tick, which is the case F-2 is about.
   if(AdoptionCandidateExists())
     {
      if(!AlreadyLogged("seedyield:" + (string)seed))
         Log(LOG_INFO, StringFormat("Our-magic L%d position %I64u present while FLAT, but an adoptable L1 candidate exists - deferring to adoption so L1 anchors the sequence; L%d is adopted into it by the watcher (F-3).",
                                    seedLvl, seed, seedLvl));
      return;
     }
   Log(LOG_WARN, StringFormat("Our-magic L%d position %I64u present while FLAT - orphan recovery level with no sequence. Rebuilding a sequence from it so it gets TP/SL (b39/F-2).", seedLvl, seed));
   RegisterButtonL1(seed, seedLvl);
   // Siblings (if several orphans survive) are picked up by WatchUntrackedLevels on
   // this same tick, now that a live sequence exists to adopt them into.
   WatchUntrackedLevels();
  }

//--- Arm state machine ------------------------------------------------
void CancelArm(const string why)
  {
   if(g_armState == ARM_NONE)
      return;
   Log(LOG_INFO, StringFormat("Confirm window canceled (%s was armed): %s",
                              g_armState == ARM_BUY ? "BUY" : g_armState == ARM_SELL ? "SELL" : "CLOSE", why));
   g_armState = ARM_NONE;
   g_armLot   = 0.0;
  }

int ArmSecondsLeft()
  {
   ulong now = GetTickCount64();
   if(now >= g_armExpiryMs)
      return 0;
   return (int)((g_armExpiryMs - now) / 1000) + 1;
  }

// Timer-driven maintenance: expiry + invalidation (E6/C4 - the state the
// arm was based on no longer holds).
void ArmMaintain()
  {
   if(g_armState == ARM_NONE)
      return;
   bool flat = (g_state.levelCount == 0);
   if((g_armState == ARM_BUY || g_armState == ARM_SELL) && !flat)
     {
      CancelArm("sequence started while armed - confirm refused (E6)");
      return;
     }
   if(g_armState == ARM_CLOSE && flat)
     {
      CancelArm("sequence already flat - nothing to close (C4)");
      return;
     }
   if(GetTickCount64() >= g_armExpiryMs)
      CancelArm("10s confirm window expired");
  }

//+------------------------------------------------------------------+
//| E9-R1 (b45) - DRAWDOWN AUTO CLOSE, enforced as a BOUNDARY SL     |
//+------------------------------------------------------------------+
// LOCKED DESIGN, do not re-litigate (STATE.md E9-R1-D1..D6):
//  D1 scope is PER SYMBOL (this instance's own tracked sequence), the percent is
//     of ACCOUNT BALANCE, and with both limits positive the LOWER (tighter) wins.
//     Both limits off = NOT ARMED, and that refuses LOUDLY at init (A-6): a silent
//     no-op is the exact failure that created E9-R1.
//  D2 the cap is enforced as an SL PRICE every leg adopts, NOT an EA market close.
//     A broker-held stop fires even if MT5 is shut, the VPS drops or the EA is
//     detached - for a LOSS CAP that difference is the whole point (b27 precedent).
//  D3 the boundary comes from the FULL ANTICIPATED GRID, placed at the level where
//     the budget RUNS OUT - not from the positions that happen to exist now.
//  D4 it RE-DERIVES on every STRUCTURAL change (level opens, leg closes, Tier 3
//     slice, input edit), never per tick.
//  D5 pure re-derive: the boundary MAY MOVE EITHER WAY, including LOOSER after the
//     DD-reduction tiers bank a profit. That is correct - budget was genuinely
//     freed - so it must log realised and remaining to stay explainable.
//  D6 while armed, this boundary OWNS the SL: InpStopLossPts concedes AND a manual
//     SL is overwritten. C-5: overwriting a TIGHTER manual stop LOOSENS it, which
//     is the one direction that costs money, so it WARNs loudly every time.

#define DD_OFFSET_PTS   10   // b45 (R1, resolved at seal): the boundary sits this many POINTS
                             // on the safe side of the limit level, so the stop fires BEFORE
                             // that level opens and the cap is honoured on the legs above it.
                             // A CONSTANT, not a 4th input (Stage 1 froze the dialog layout).
                             // POINTS, never any symbol-relative unit: _Point normalises per
                             // symbol, so 10 means the same distance on GBPJPY (3-digit),
                             // XAUUSD.s (2-digit) and AUDNZD.s/USDCAD.s (5-digit) alike.
                             // Locked convention 2026-10-05 - see .claude/rules/mql5-traps.md.
// b49 (D11): DD_MAX_PROJECT is GONE. It bounded the grid PROJECTION walk, and D11 removed
// the projection entirely - the boundary is now closed form over the LIVE legs, so there is
// no loop to bound and no pathological-settings case to refuse. Matrix B-5 retires with it.

// Effective cap in ACCOUNT CURRENCY, as a POSITIVE magnitude. Returns 0.0 when the
// feature is not armed (disabled, or no usable limit). Pure - no side effects, so
// the dashboard may call it freely. Matrix A-2..A-5.
double EffectiveDDCap()
  {
   if(!InpEnableDDClose)
      return 0.0;
   double pctCap = 0.0, usdCap = 0.0;
   if(InpMaxDDPercent > 0.0)
      pctCap = AccountInfoDouble(ACCOUNT_BALANCE) * InpMaxDDPercent / 100.0;
   if(InpMaxDDUSD > 0.0)
      usdCap = InpMaxDDUSD;
   if(pctCap > 0.0 && usdCap > 0.0)
      return MathMin(pctCap, usdCap);   // D1: the TIGHTER cap wins, so it fires FIRST
   if(pctCap > 0.0) return pctCap;
   if(usdCap > 0.0) return usdCap;
   return 0.0;                          // both off -> NOT ARMED (A-6 refuses at init)
  }

// Money a ONE-LOT position gains/loses per POINT of favourable price move.
// Same idiom the EA already uses for its projections (TICK_VALUE / TICK_SIZE with a
// tickSz <= 0 fallback to _Point), so R1 introduces NO new money maths and inherits
// whatever that path already gets right on JPY pairs and on gold.
double MoneyPerPointPerLot()
  {
   double tickVal = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   double tickSz  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   if(tickSz <= 0.0) tickSz = _Point;
   if(tickSz <= 0.0) return 0.0;
   return tickVal * (_Point / tickSz);
  }

// Loss ALREADY BANKED by this sequence, as a POSITIVE magnitude (0.0 if none).
// D4/D5 need it: the boundary is sized on the budget that REMAINS, so legs the
// reduction tiers already closed must be credited (or debited) against the cap.
// Derived from deal history for THIS magic and symbol since adoptionTime - the
// sequence's own start - so nothing new is persisted (the boundary is derived-only,
// resolved at seal, and the v5 schema is untouched).
// A net PROFIT returns a NEGATIVE number, which correctly WIDENS the remaining
// budget - that is D5's "the stop may retreat after a profitable tier close".
double SequenceRealisedLoss()
  {
   if(g_state.adoptionTime == 0)
      return 0.0;
   if(!HistorySelect(g_state.adoptionTime, TimeCurrent() + 1))
      return 0.0;   // no history available: treat as nothing banked, never guess
   double net = 0.0;
   int deals = HistoryDealsTotal();
   for(int i = 0; i < deals; i++)
     {
      ulong deal = HistoryDealGetTicket(i);
      if(deal == 0) continue;
      if((ENUM_DEAL_ENTRY)HistoryDealGetInteger(deal, DEAL_ENTRY) != DEAL_ENTRY_OUT)
         continue;   // only CLOSING deals realise anything
      if(HistoryDealGetString(deal, DEAL_SYMBOL) != _Symbol) continue;
      if((long)HistoryDealGetInteger(deal, DEAL_MAGIC) != (long)g_magic) continue;
      net += HistoryDealGetDouble(deal, DEAL_PROFIT)
           + HistoryDealGetDouble(deal, DEAL_SWAP)
           + HistoryDealGetDouble(deal, DEAL_COMMISSION);
     }
   return -net;   // net < 0 (a loss) -> positive magnitude consumed from the budget
  }

// THE BOUNDARY (b49, E9-R1 D11). The price at which the LEGS THAT ARE ACTUALLY OPEN
// collectively lose the REMAINING budget, offset DD_OFFSET_PTS on the safe side.
// Returns 0.0 when it cannot or must not produce one.
//   levelsAfforded - how many legs are live and priced into this stop (dashboard F-1)
//   closeNow       - true when the budget is ALREADY spent (D-9): no price can help.
//
// *** D11 SUPERSEDES D3's PROJECTED-GRID BASIS. Jeff, 2026-10-05, after a live stop-out:
// "the $20 cap was supposedly for the ACCUMULATED drawdown, not a drawdown for each level.
// So until we reach the set drawdown autoclose setting we can let recovery levels open up."
// b45-b48 placed the stop where the FULL ANTICIPATED GRID would lose the cap, and ASSUMED
// the grid would fill in as price moved against the sequence. IT DOES NOT NECESSARILY FILL:
// InpBarCloseEntry gates every level on a CONFIRMED bar close on InpRecoveryTF, so price can
// travel far past a trigger with the sequence still one leg deep. Ticket 892942174 proved it -
// BUY 0.01 @ 4168.19, stop 4160.96, price reached it holding L1 ALONE for $7.59 of a $20 cap,
// with $12.41 unspent and L2's trigger already passed by 459 points. With one 0.01 leg, $20
// actually sits at 4148.19 - the stop fired 1277 POINTS EARLY and removed the very recovery
// chance the grid exists to create.
// A CAP ON ACCUMULATED DRAWDOWN MUST BE MEASURED ON POSITIONS THAT EXIST.
//
// The arithmetic is closed form - sequence P/L is LINEAR in price while the leg set is fixed:
//      boundary = VWAP - dir * remaining / (mpp * liveLots) * _Point
// and D4 re-derives it on every structural change, so as each level opens liveLots RISES and
// the same budget is reached in LESS travel: THE STOP TIGHTENS TOWARD PRICE AS THE GRID
// DEEPENS. That is the inverse of b45-b48 and it is correct. Two properties follow:
//   (1) the cap is honoured EXACTLY at every depth, not only in a hypothetical filled grid;
//   (2) a level can NEVER be skipped because the stop sat above its trigger.
double DDBoundaryPrice(int &levelsAfforded, bool &closeNow, double &travelPtsOut)
  {
   levelsAfforded = 0;
   travelPtsOut   = 0.0;   // b52 (D15): 0 means "no usable boundary" - the deadband caller tests this
   closeNow       = false;
   double cap = EffectiveDDCap();
   if(cap <= 0.0 || g_state.levelCount == 0 || g_state.direction == 0)
      return 0.0;

   int    dir = g_state.direction;
   double mpp = MoneyPerPointPerLot();
   if(mpp <= 0.0)
     {
      if(!AlreadyLogged("ddmpp"))
         Log(LOG_WARN, "DD boundary: tick value unavailable for this symbol - boundary NOT computed. The cap is UNENFORCED until this resolves.");
      return 0.0;
     }

   // D-9: budget already spent by banked losses. No price enforces a cap that is gone.
   double remaining = cap - SequenceRealisedLoss();
   if(remaining <= 0.0)
     {
      closeNow = true;
      return 0.0;
     }

   // The LIVE legs - the only ones whose loss the cap can be measured on (D11).
   // Lots are read CURRENT, so a Tier 3 partial slice is reflected the moment it lands.
   double sumWV   = 0.0;   // sum(lot * entry) for the VWAP
   double liveLots = 0.0;
   int    liveN    = 0;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      double vol = PositionGetDouble(POSITION_VOLUME);
      sumWV    += vol * PositionGetDouble(POSITION_PRICE_OPEN);
      liveLots += vol;
      liveN++;
     }
   if(liveN == 0 || liveLots <= 0.0)
      return 0.0;
   double vwap = sumWV / liveLots;   // E1 basis: the same lot-weighted anchor the engine uses

   // Closed form (the D2 arithmetic, now on LIVE lots): the whole sequence loses
   // mpp * liveLots per point of adverse travel from the VWAP, so the budget buys
   // exactly remaining / (mpp * liveLots) points.
   double travelPts = remaining / (mpp * liveLots);
   travelPtsOut     = travelPts;   // b52 (D15): hand the caller the SAME value, never a second copy of the maths (B-3)
   double solved    = (dir > 0) ? vwap - travelPts * _Point
                                : vwap + travelPts * _Point;

   // Offset on the SAFE side, so the stop fires just BEFORE the cap is reached rather
   // than just after (points, never a symbol-relative unit).
   double off = DD_OFFSET_PTS * _Point;
   double b   = (dir > 0) ? solved + off : solved - off;

   // b50 (E9-R1 D12): *** THE b49 B-6 GUARD IS REMOVED. IT RACED THE BROKER'S OWN STOP. ***
   // b49 set closeNow whenever the solved boundary sat at/through the market, reasoning that
   // the cap must then be breached. THAT CONFLATES TWO OPPOSITE SITUATIONS:
   //   (a) the budget is spent by BANKED losses - no price can enforce a cap that is gone.
   //       That is the REAL D-9 case, and it is ALREADY caught above by `remaining <= 0`.
   //   (b) price has simply REACHED the stop - which is the stop DOING ITS JOB.
   // Observed live 2026-10-05 16:35:19: price touched the 4147.51 boundary, this guard fired,
   // and EnforceExits logged "cap $20.00 already spent (realised $-0.00) - closing now" while
   // realised was ZERO. The broker SL had ALREADY filled - L1 came back 10036 ("broker exit
   // filled first"), which is the proof. The EA raced a working stop and asserted a false
   // reason in the log. The loss was correct ($19.83 of $20) because the BROKER's stop did the
   // work, not because this close helped.
   // WHY NO REPLACEMENT GUARD IS NEEDED: a boundary at/through price is exactly what the
   // SEALED SL-exceeded rule in EnforceExits already handles - and it handles it BETTER,
   // because it first checks whether the broker holds the stop everywhere (the b20 race gate)
   // and stands down when it does. Returning the price here lets that sealed path decide.
   // D-9 therefore keeps ONE trigger: remaining <= 0, which is a genuine banked-loss breach.

   // Every LIVE leg is priced into this stop - that is what the number means now.
   levelsAfforded = liveN;
   return NormalizeDouble(b, _Digits);
  }

// D4 STRUCTURAL-CHANGE ANNOUNCER. The boundary is RECOMPUTED inside EnforceExits on
// the tick after any structural change, and written through the sealed modify loop -
// so this does NOT write anything. Its job is OBSERVABILITY (F-3): it states the new
// boundary, the cap, what is already banked and what remains, at the moment the
// structure changed, so a boundary that MOVES is explainable rather than mysterious.
// That matters most for D5: after a profitable tier close the stop may move AWAY from
// price, and without this line that looks like a bug.
// Called ONLY from the structural sites (level add, leg close, Tier 3 slice, init) -
// never from OnTick, which is what makes matrix D-2/D-3 true by construction.
void AnnounceDDBoundary(const string trigger)
  {
   if(!InpEnableDDClose || g_state.levelCount == 0)
      return;
   double cap = EffectiveDDCap();
   if(cap <= 0.0)
      return;   // not armed; validation already said so loudly at init (A-6)
   int    levels = 0;
   bool   now    = false;
   double trAnn  = 0.0;
   double b      = DDBoundaryPrice(levels, now, trAnn);
   double banked = SequenceRealisedLoss();
   if(now)
     {
      Log(LOG_WARN, StringFormat("DD boundary re-derived after %s: cap $%.2f is ALREADY SPENT (realised $%.2f) - the sequence closes on the next exits pass (E9-R1 D-9).",
                                 trigger, cap, banked));
      return;
     }
   if(b <= 0.0)
      return;   // reason already logged by DDBoundaryPrice (no tick value, hard bound)
   Log(LOG_INFO, StringFormat("DD boundary re-derived after %s: %s - cap $%.2f, realised $%.2f, remaining $%.2f, %d level(s) afforded (E9-R1 D4).",
                              trigger, DoubleToString(b, _Digits), cap, banked, cap - banked, levels));
  }

// b51 (E9-R1 C-9): THE ORPHANED-BOUNDARY ANNOUNCER.
// THE ROW: "DDClose turned OFF mid-sequence -> boundary SLs REMAIN on the positions (removing a
// stop is the one unsafe direction). Log that the EA no longer manages them."
// THE BEHAVIOUR WAS ALREADY CORRECT AND IS NOT CHANGED HERE. Traced at b50: an input edit
// re-inits; ComputeTargets returns sl = 0 when InpStopLossPts is 0 (Jeff's usual config); the
// enforce loop's `wantSL = (sl > 0.0 && slPlaceable) ? sl : curSL` therefore falls through to
// curSL, the boundary already on the position; idempotence passes and NOTHING IS WRITTEN. The
// stops stay at the broker and keep protecting the sequence, which is what the row requires.
// WHAT WAS MISSING - AND IT IS THE WHOLE REASON E9-R1 EXISTS: the EA said NOTHING. A stop it
// placed, and has now stopped managing, sat there silently. The trader could not tell from the
// log that the price would no longer move as levels open or close. Silence about a stop's
// ownership is the same class of defect as the silent no-op that created E9-R1.
// DETECTION NEEDS NO NEW STATE: lastAppliedSL is PERSISTED (b41, schema v5), so the value the
// EA last wrote survives the re-init that the input change caused. A live position still
// wearing exactly that price, with the feature now off, is an orphaned boundary by definition.
// DELIBERATELY SILENT IN EVERY OTHER CASE (these are the misfire guards, not optimisations):
//   - feature still ON            -> nothing is orphaned, the boundary is being re-derived
//   - FLAT                        -> no positions, nothing to own
//   - lastAppliedSL <= 0          -> the EA never applied an SL, so none can be orphaned
//   - trailingActive / beApplied  -> those engines ALSO write lastAppliedSL, and calling a
//                                    BE or trail stop a "DD boundary" would be a FALSE claim.
//                                    b48/D9 is the precedent: name the owner correctly or say
//                                    nothing. The trail ratchet keeps managing its own stop.
//   - no live position matches    -> the trader already moved or removed them; announcing a
//                                    price that is no longer there would be misdirection.
// ONE-SHOT per init via AlreadyLogged (the b21/b30 precedent), re-arming on the next restart so
// a persistent condition is re-stated rather than forgotten. Reads only; writes no SL, no state.
void AnnounceOrphanedDDStops()
  {
   if(InpEnableDDClose)                 return;   // still armed - AnnounceDDBoundary owns this
   if(g_state.levelCount == 0)          return;   // flat
   if(g_state.trailingActive)           return;   // trail ratchet owns the stop, not us
   if(g_state.beApplied)                return;   // BE floor owns it
   double lastSL = g_state.lastAppliedSL;
   if(lastSL <= 0.0)                    return;   // the EA never wrote an SL

   double ts  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tol = (ts > 0.0 ? ts : _Point) / 2.0;
   int    n   = 0;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      if(MathAbs(PositionGetDouble(POSITION_SL) - lastSL) <= tol)
         n++;
     }
   if(n == 0)                           return;   // nothing still wears it - say nothing

   if(!AlreadyLogged("ddorphan:" + DoubleToString(lastSL, _Digits)))
      Log(LOG_WARN, StringFormat("Drawdown Auto Close is now DISABLED but %d position(s) still carry the boundary SL %s that it placed. Those stops REMAIN at the broker and still protect the sequence - removing a stop is the one unsafe direction - but the EA NO LONGER MANAGES OR RE-DERIVES them: the price will NOT move as levels open or close. Adjust or remove them by hand if that is not what you want. (E9-R1 C-9)",
                                 n, DoubleToString(lastSL, _Digits)));
   // Amber warning row. F-2 stays TRUE by construction: the DD Cap row itself is still absent
   // (PanelRefresh gates it on InpEnableDDClose), so there is no dead DD UI - this rides the
   // EXISTING warning row instead, which is where every other per-sequence notice already goes.
   g_dashWarn = StringFormat("DD off: %d stop(s) at %s, unmanaged", n, DoubleToString(lastSL, _Digits));
  }

//--- Floating PnL of tracked positions (confirm-close preview).
double SequenceFloatingPnL()
  {
   double pnl = 0.0;
   for(int i = 0; i < g_state.levelCount; i++)
     {
      if(!PositionSelectByTicket(g_state.tickets[i]))
         continue;
      pnl += PositionGetDouble(POSITION_PROFIT) + PositionGetDouble(POSITION_SWAP);
     }
   return pnl;
  }

//--- Money actions ----------------------------------------------------
// Stage10-b31 (A2 rework): single source for the 10027 AutoTrading-off cause
// hint, called from BOTH the market-entry (E7) and pending (P6) send paths.
// MQL_TRADE_ALLOWED is unreliable at OnInit on this build (reads true with the
// F7 box off) but correct at TRADE time (proven b30 S10-15) - so this is only
// ever called at send time, never at init. 10027 with the toolbar ON => the
// per-EA Allow-Algo-Trading checkbox is the client-side cause.
string AutoTradingDisabledHint()
  {
   bool termOK = TerminalInfoInteger(TERMINAL_TRADE_ALLOWED);
   bool progOK = MQLInfoInteger(MQL_TRADE_ALLOWED);
   if(!termOK)      return "toolbar Algo Trading is OFF (global) - enable it and confirm again.";
   else if(!progOK) return "this EA's Algo Trading is OFF (EA properties -> Common -> Allow Algo Trading) - enable it and confirm again.";
   else             return "AutoTrading was toggled OFF at send time (reads back ON now) - retry.";
  }

void ExecuteMarketEntry(const int dir)
  {
   // Re-checks at EXECUTION time (E2/E6): the arm-time state must still hold.
   if(g_state.levelCount > 0)
     {
      CancelArm("sequence live at confirm time - entry refused");
      return;
     }
   if(CountOwnPendingOrders() > 0)
     {
      CancelArm("pending order appeared - cancel it before a market entry (P7)");
      return;
     }
   double lot = g_armLot;   // the lot the user confirmed (computed at arm, E1)
   g_armState = ARM_NONE;
   g_armLot   = 0.0;
   if(lot <= 0.0)
     {
      Log(LOG_ERROR, "Entry confirm with no armed lot - refused");
      return;
     }
   g_trade.SetExpertMagicNumber(g_magic);
   g_trade.SetDeviationInPoints(1000000);   // locked rule: spread/deviation filters are recovery-only
   double px = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                         : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   if(!EntrySLRealizable(px))
      return;   // Guard B re-check at execution price, reason logged
   // b60 (E10 STACK-1, matrix G-6): Guard B is re-checked ONCE here, not per level.
   // Every level of a stack fills at essentially the same price (S2: no spacing), so a
   // per-level re-check would agree with this one. STATED IN THE PLAN RATHER THAN LEFT
   // TO BE DISCOVERED AT TEST TIME; if it must be per-level it is a one-line change.

   // b60 (E10 STACK-1): the stack loop. n == 1 is EXACTLY the b59 path - same comment,
   // same retcode gate, same FindUntrackedOurL1 -> RegisterButtonL1, same async INFO.
   // Matrix F-3 holds that equivalence. Levels 2..N append via AdoptUntrackedLevel, which
   // never writes baseLot, so the ladder keeps measuring from L1 (S1 + MMT-2 D2).
   int    opened   = 0;
   ulong  firstTk  = 0;
   for(int n = 1; n <= g_entryStackLevels; n++)
     {
      string comment = g_symbolNorm;
      StringToLower(comment);
      comment += "_l" + (string)n + "_" + (dir > 0 ? "buy" : "sell");
      double npx = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                             : SymbolInfoDouble(_Symbol, SYMBOL_BID);
      bool sent = g_trade.PositionOpen(_Symbol, dir > 0 ? ORDER_TYPE_BUY : ORDER_TYPE_SELL,
                                       lot, npx, 0.0, 0.0, comment);
      uint rc = g_trade.ResultRetcode();
      if(!sent || (rc != TRADE_RETCODE_DONE && rc != TRADE_RETCODE_DONE_PARTIAL && rc != TRADE_RETCODE_PLACED))
        {
         // E10 S3: KEEP WHAT FILLED. No rollback (never auto-close a filled position to
         // undo a stack) and no retry (the sealed E7 rule). The EA opens the missing
         // level later on its own recovery trigger.
         if(g_entryStackLevels == 1)
            Log(LOG_ERROR, StringFormat("L1 %s entry FAILED (retcode %d: %s) - no retry, re-arm to try again (E7).%s",
                                        dir > 0 ? "BUY" : "SELL", rc, g_trade.ResultRetcodeDescription(),
                                        rc == TRADE_RETCODE_CLIENT_DISABLES_AT ? " " + AutoTradingDisabledHint() : ""));
         else
            Log(LOG_ERROR, StringFormat("Entry stack: L%d of %d FAILED (retcode %d: %s) - %d level(s) are OPEN and will be managed as a %d-level sequence. NO rollback, NO retry (E10 S3 / E7).%s",
                                        n, g_entryStackLevels, rc, g_trade.ResultRetcodeDescription(),
                                        opened, opened,
                                        rc == TRADE_RETCODE_CLIENT_DISABLES_AT ? " " + AutoTradingDisabledHint() : ""));
         break;
        }
      opened++;
      Log(LOG_INFO, StringFormat("L%d %s OPENED via button: %.2f lots @ %s (deal %I64u)%s",
                                 n, dir > 0 ? "BUY" : "SELL", lot,
                                 DoubleToString(g_trade.ResultPrice(), _Digits), g_trade.ResultDeal(),
                                 g_entryStackLevels > 1 ? StringFormat(" [stack %d/%d]", n, g_entryStackLevels) : ""));
      if(n == 1)
        {
         firstTk = FindUntrackedOurL1();
         if(firstTk == 0 && g_entryStackLevels > 1)
            // b60 (E10 G-4): THE ASYNC WINDOW, LOGGED EXPLICITLY RATHER THAN HIDDEN.
            // L1 has not materialised yet, so levelCount is still 0 and
            // WatchUntrackedLevels returns early. Levels 2..N will be OPEN BUT
            // UNTRACKED until L1 registers on a later tick, after which the watcher
            // sweeps them up. They are NOT lost - they are unmanaged for that window.
            Log(LOG_WARN, StringFormat("Entry stack: L1 accepted but no position yet (asynchronous fill) and %d more level(s) follow. Levels 2-%d will be OPEN BUT UNTRACKED until L1 registers; the live-sequence watcher adopts them on the next tick (E10 G-4).",
                                       g_entryStackLevels - 1, g_entryStackLevels));
         else if(firstTk != 0)
            RegisterButtonL1(firstTk);
         continue;
        }
      // Levels 2..N. If L1 never registered (async), levelCount is 0 and there is no
      // sequence to append to - the watcher reconciles on a later tick (G-4/G-5).
      if(g_state.levelCount == 0)
         continue;
      ulong tk = FindUntrackedOurLevel(n);
      if(tk == 0)
        {
         Log(LOG_INFO, StringFormat("Entry stack: L%d accepted but no position yet (asynchronous fill) - the live-sequence watcher will adopt it (E10 G-4).", n));
         continue;
        }
      AdoptUntrackedLevel(tk, n, "Entry stack");
     }
   if(opened == 0)
      return;
   if(g_entryStackLevels > 1)
      Log(LOG_INFO, StringFormat("Entry stack complete: %d of %d level(s) opened at %.2f lots each (E10 S1/S2).",
                                 opened, g_entryStackLevels, lot));
   ulong ticket = firstTk;
   if(ticket == 0)
     {
      // b39 (matrix A-2): on an ASYNCHRONOUS-fill broker the send returns
      // TRADE_RETCODE_PLACED before the position exists, so this is "not yet", not a
      // failure - INFO, not the b38 ERROR. CheckOwnPendingFillWhenFlat registers it on
      // a later flat tick. A genuine send failure returned at the retcode gate above
      // and never reaches here (A-4). Jeff's 2026-07-27 L1 got lucky and appeared in
      // time; b39 must not depend on luck.
      Log(LOG_INFO, "L1 order accepted but no position yet (asynchronous fill) - the flat-state watcher will register it as soon as it appears");
      return;
     }
   if(g_state.levelCount == 0)
      RegisterButtonL1(ticket);   // b59 path: single entry, L1 not yet registered
  }

void RemovePlacementLine()
  {
   ObjectDelete(0, PNL + "PLINE");
   g_pendDir = 0;
  }

void StartPlacementLine(const int dir)
  {
   double px = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                         : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   ObjectCreate(0, PNL + "PLINE", OBJ_HLINE, 0, 0, px);
   ObjectSetInteger(0, PNL + "PLINE", OBJPROP_COLOR, dir > 0 ? COL_BUY_ARM : COL_SELL_ARM);
   ObjectSetInteger(0, PNL + "PLINE", OBJPROP_STYLE, STYLE_DASH);
   ObjectSetInteger(0, PNL + "PLINE", OBJPROP_WIDTH, 1);
   ObjectSetInteger(0, PNL + "PLINE", OBJPROP_SELECTABLE, true);
   ObjectSetInteger(0, PNL + "PLINE", OBJPROP_SELECTED, true);   // draggable immediately
   g_pendDir = dir;
   Log(LOG_INFO, StringFormat("Pending %s placement line created at %s - drag to price, then CONFIRM (line is NOT persisted across restarts)",
                              dir > 0 ? "BUY" : "SELL", DoubleToString(px, _Digits)));
  }

// Order type inferred at confirm time from the line vs the fill side (P2).
void ConfirmPendingOrder()
  {
   if(g_pendDir == 0)
      return;
   if(g_state.levelCount > 0)
     {
      Log(LOG_WARN, "Pending confirm refused: a sequence started - placement aborted");
      RemovePlacementLine();
      return;
     }
   if(CountOwnPendingOrders() > 0)
     {
      Log(LOG_WARN, "Pending confirm refused: one pending order max (P7) - cancel the existing one first");
      return;
     }
   double lot = ComputeEntryLot();
   if(lot <= 0.0)
      return;   // reason already logged
   if(!EntryLotRecoveryConsistent(lot))
      return;   // b19 Guard C pre-screen, reason logged
   double price = NormalizePrice(ObjectGetDouble(0, PNL + "PLINE", OBJPROP_PRICE));
   if(!EntrySLRealizable(price))
      return;   // Guard B vs the LINE price (M5), reason logged; line kept for re-drag
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   // b15 pre-screen: broker stops-level band. Local refusal with numbers
   // beats a bare server 10015; the server stays authoritative (a tick
   // between click and check can still reject - P6 handles that race).
   int stopsPts = BrokerStopsLevelPts();
   double bandRef = (g_pendDir > 0) ? ask : bid;
   if(stopsPts > 0 && MathAbs(price - bandRef) < stopsPts * _Point)
     {
      Log(LOG_WARN, StringFormat("Pending confirm refused: line %s is %.0f pts from market (%s) - broker minimum is %d pts. Move the line and confirm again.",
                                 DoubleToString(price, _Digits), MathAbs(price - bandRef) / _Point,
                                 DoubleToString(bandRef, _Digits), stopsPts));
      return;
     }
   string comment = g_symbolNorm;
   StringToLower(comment);
   comment += "_l1_" + (g_pendDir > 0 ? "buy" : "sell");
   g_trade.SetExpertMagicNumber(g_magic);
   bool ok = false;
   string typeName;
   if(g_pendDir > 0)
     {
      if(price <= ask) { typeName = "BUY LIMIT"; ok = g_trade.BuyLimit(lot, price, _Symbol, 0.0, 0.0, ORDER_TIME_GTC, 0, comment); }
      else             { typeName = "BUY STOP";  ok = g_trade.BuyStop(lot, price, _Symbol, 0.0, 0.0, ORDER_TIME_GTC, 0, comment); }
     }
   else
     {
      if(price >= bid) { typeName = "SELL LIMIT"; ok = g_trade.SellLimit(lot, price, _Symbol, 0.0, 0.0, ORDER_TIME_GTC, 0, comment); }
      else             { typeName = "SELL STOP";  ok = g_trade.SellStop(lot, price, _Symbol, 0.0, 0.0, ORDER_TIME_GTC, 0, comment); }
     }
   uint rc = g_trade.ResultRetcode();
   if(!ok || (rc != TRADE_RETCODE_DONE && rc != TRADE_RETCODE_PLACED))
     {
      // P6: broker reject - keep the line for re-drag, and say why in terms
      // of the ACTUAL retcode. b27 fix (found live): the old fixed "broker
      // min distance" suffix was printed for EVERY retcode and sent the
      // trader hunting a distance problem on a 10027 (AutoTrading off).
      string hint;
      if(rc == TRADE_RETCODE_CLIENT_DISABLES_AT)        // 10027
         hint = AutoTradingDisabledHint() + " Distance was fine.";   // Stage10-b31 (A2 rework): shared helper
      else if(rc == TRADE_RETCODE_SERVER_DISABLES_AT)   // 10026
         hint = "Auto trading disabled SERVER-side (broker/account setting).";
      else if(rc == TRADE_RETCODE_TRADE_DISABLED)       // 10017
         hint = "Trading disabled for this account/symbol at the broker.";
      else if(rc == TRADE_RETCODE_INVALID_PRICE || rc == TRADE_RETCODE_INVALID_STOPS)
         hint = StringFormat("Price/stops invalid: bid %s ask %s, broker min distance %d pts - move the line and confirm again.",
                             DoubleToString(SymbolInfoDouble(_Symbol, SYMBOL_BID), _Digits),
                             DoubleToString(SymbolInfoDouble(_Symbol, SYMBOL_ASK), _Digits),
                             BrokerStopsLevelPts());
      else
         hint = StringFormat("Context: bid %s ask %s, broker min distance %d pts.",
                             DoubleToString(SymbolInfoDouble(_Symbol, SYMBOL_BID), _Digits),
                             DoubleToString(SymbolInfoDouble(_Symbol, SYMBOL_ASK), _Digits),
                             BrokerStopsLevelPts());
      Log(LOG_WARN, StringFormat("%s @ %s REJECTED (retcode %d: %s) - line kept, re-drag and confirm again (P6). %s",
                                 typeName, DoubleToString(price, _Digits), rc, g_trade.ResultRetcodeDescription(), hint));
      return;
     }
   Log(LOG_INFO, StringFormat("%s placed: %.2f lots @ %s (order %I64u). Fill registers as L1; the order is canceled if a sequence starts first (P8).",
                              typeName, lot, DoubleToString(price, _Digits), g_trade.ResultOrder()));
   RemovePlacementLine();
  }

//--- Panel rendering --------------------------------------------------
void PanelLabelSet(const string name, const int x, const int y, const string text, const color clr)
  {
   if(ObjectFind(0, name) < 0)
     {
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
      ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
      ObjectSetString(0, name, OBJPROP_FONT, PNL_FONT);
      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, PNL_FSIZE);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
     }
   ObjectSetString(0, name, OBJPROP_TEXT, text == "" ? " " : text);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
  }

void PanelButtonSet(const string name, const int x, const int y, const int w, const int h,
                    const string text, const color bg, const bool visible)
  {
   if(ObjectFind(0, name) < 0)
     {
      ObjectCreate(0, name, OBJ_BUTTON, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetString(0, name, OBJPROP_FONT, PNL_FONT);
      ObjectSetInteger(0, name, OBJPROP_FONTSIZE, PNL_FSIZE);
      ObjectSetInteger(0, name, OBJPROP_COLOR, clrWhite);
      ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, COL_BORDER);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
      // Stage 9 Step 1 (D1): raise buttons above the panel bg (zorder 0)
      // so tester hit-testing lands on the button, not the background.
      // Unconditional - live click behavior unaffected (buttons already
      // win at zorder 0; see matrix M4). Set at create; M4-3 verifies it
      // survives refresh churn (PanelButtonSet re-entry skips this block).
      ObjectSetInteger(0, name, OBJPROP_ZORDER, 10);
     }
   ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
   ObjectSetInteger(0, name, OBJPROP_XSIZE, w);
   ObjectSetInteger(0, name, OBJPROP_YSIZE, h);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
   ObjectSetInteger(0, name, OBJPROP_BGCOLOR, bg);
   ObjectSetInteger(0, name, OBJPROP_STATE, false);
   ObjectSetInteger(0, name, OBJPROP_TIMEFRAMES, visible ? OBJ_ALL_PERIODS : OBJ_NO_PERIODS);
  }

// Value strings follow the approved dashboard format (2026-07-13 mockup):
// label-left / value-right rows, ASCII separators only (file is ANSI -
// the mockup's middle-dot and multiply glyphs would mojibake in MetaEditor).
string MMShort()
  {
   switch(InpMoneyMode)
     {
      case MM_FIXED_LOT:     return StringFormat("Fixed %.2f", InpEntryLotSize);
      case MM_BALANCE_RATIO: return StringFormat("Balance ratio / %.0f", InpBalancePerLot);
      case MM_PERCENT_RISK:  return StringFormat("Risk %.1f%%", InpRiskPercent);
     }
   return "?";
  }

string RecModeShort()
  {
   switch(InpRecoveryMultMode)
     {
      case RM_INCREMENTAL:          return StringFormat("Incremental +%.2f", InpIncrementStep);
      case RM_FIXED:                return StringFormat("Fixed %.2f", InpFixedRecoveryLot);
      case RM_MARTINGALE:           return StringFormat("Martingale x%.1f", InpMartingaleMult);
      case RM_DEFERRED_INCREMENTAL: return StringFormat("Def-Incr +%.2f /%d", InpIncrementStep, InpDeferredStep);
      case RM_DEFERRED_MARTINGALE:  return StringFormat("Def-Mart x%.2f /%d", InpMartingaleMult, InpDeferredStep);
      case RM_MANUAL:               return "Manual list";
     }
   return "?";
  }

// Option B next-trigger value (locked): raw trigger + live fill-side price
// with the inequality that must be satisfied. Same math as the engine
// (shared ComputeRecoveryTrigger). Value-only: the row label supplies "Next".
string NextTriggerRowText()
  {
   if(g_state.levelCount == 0)
      return "-";
   if(!InpEnableRecovery)
      return "recovery disabled";
   if(g_state.trailingActive)
      return "trailing active";
   int nextLvl; double trigger, worst; datetime gateTime;
   if(!ComputeRecoveryTrigger(nextLvl, trigger, worst, gateTime))
      return "n/a";
   if(InpMaxRecoveryTrades > 0 && (nextLvl - 1) > InpMaxRecoveryTrades)
      return StringFormat("max %d levels reached", InpMaxRecoveryTrades);
   if(g_state.direction > 0)
      return StringFormat("L%d @ %s | ask %s <=",
                          nextLvl, DoubleToString(trigger, _Digits),
                          DoubleToString(SymbolInfoDouble(_Symbol, SYMBOL_ASK), _Digits));
   return StringFormat("L%d @ %s | bid %s >=",
                       nextLvl, DoubleToString(trigger, _Digits),
                       DoubleToString(SymbolInfoDouble(_Symbol, SYMBOL_BID), _Digits));
  }

// First (only, per P7) own pending order, for the flat-state Pending row.
string OwnPendingSummary()
  {
   for(int i = 0; i < OrdersTotal(); i++)
     {
      ulong ticket = OrderGetTicket(i);
      if(ticket == 0) continue;
      if(OrderGetInteger(ORDER_MAGIC) != g_magic) continue;
      if(OrderGetString(ORDER_SYMBOL) != _Symbol) continue;
      string t = "?";
      switch((ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE))
        {
         case ORDER_TYPE_BUY_LIMIT:  t = "BUY LIMIT";  break;
         case ORDER_TYPE_BUY_STOP:   t = "BUY STOP";   break;
         case ORDER_TYPE_SELL_LIMIT: t = "SELL LIMIT"; break;
         case ORDER_TYPE_SELL_STOP:  t = "SELL STOP";  break;
        }
      return StringFormat("%s @ %s", t, DoubleToString(OrderGetDouble(ORDER_PRICE_OPEN), _Digits));
     }
   return "-";
  }

// Effective BE/Trail for display: input = default, override flag = per-
// sequence flip (effective = input XOR override; reset-to-default at
// sequence end is automatic because overrides reset to false). Stage 6
// engines will read the same expression - flagged for that design review.
bool EffectiveBE()    { return InpEnableBE       != g_state.beOverride;    }
bool EffectiveTrail() { return InpEnableTrailing != g_state.trailOverride; }

// One key/value row: dim label left, value right-aligned at the panel edge.
void PanelRow(const string key, const int y, const string label,
              const string value, const color valClr)
  {
   PanelLabelSet(PNL + "L_" + key, PNL_X + PNL_PAD, y, label, COL_DIM);
   string vname = PNL + "V_" + key;
   if(ObjectFind(0, vname) < 0)
     {
      ObjectCreate(0, vname, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, vname, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, vname, OBJPROP_ANCHOR, ANCHOR_RIGHT_UPPER);
      ObjectSetInteger(0, vname, OBJPROP_XDISTANCE, PNL_X + PNL_W - PNL_PAD);
      ObjectSetInteger(0, vname, OBJPROP_YDISTANCE, y);
      ObjectSetString(0, vname, OBJPROP_FONT, PNL_FONT);
      ObjectSetInteger(0, vname, OBJPROP_FONTSIZE, PNL_FSIZE);
      ObjectSetInteger(0, vname, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, vname, OBJPROP_HIDDEN, true);
     }
   ObjectSetString(0, vname, OBJPROP_TEXT, value == "" ? "-" : value);
   ObjectSetInteger(0, vname, OBJPROP_COLOR, valClr);
  }

void PanelRefresh()
  {
   bool flat = (g_state.levelCount == 0);
   if(!flat && g_pendDir != 0)
     {
      // A sequence started (adoption / pending fill) while the placement
      // line was up: placement is void - remove it, never leave it live.
      Log(LOG_INFO, "Placement line removed: a sequence started before the pending was confirmed");
      RemovePlacementLine();
     }
   bool pendingLive = (CountOwnPendingOrders() > 0);
   bool placing     = (g_pendDir != 0);
   int  y = PNL_Y + PNL_HDR_H + 8;

   // --- Header band: build left, symbol right ---
   PanelLabelSet(PNL + "H_TTL", PNL_X + PNL_PAD, PNL_Y + 5, "TRTM " + TRTM_BUILD, clrWhite);
   PanelRow("HSYM", PNL_Y + 5, "", g_symbolNorm, COL_DIM);   // reuses the right-anchor value slot

   // --- CONFIG section ---
   PanelLabelSet(PNL + "S_CFG", PNL_X + PNL_PAD, y, "CONFIG", COL_DIM);
   y += PNL_ROW_H;
   PanelRow("MAG", y, "Magic", (string)(int)g_magic, COL_TEXT);
   y += PNL_ROW_H;
   PanelRow("MM",  y, "Risk mode", MMShort(), COL_TEXT);
   y += PNL_ROW_H;
   string lotVal = "-";
   color  lotClr = COL_TEXT;
   double dispLot = 0.0;
   if(g_entryEnabled)
     {
      dispLot = ComputeEntryLot(true);   // silent display path
      if(dispLot > 0.0) lotVal = DoubleToString(dispLot, 2);
      else { lotVal = "blocked"; lotClr = COL_WARN; }   // Guard A / bad config (M6)
     }
   PanelRow("LOT", y, "L1 lot", lotVal, lotClr);
   y += PNL_ROW_H;
   PanelRow("REC", y, "Recovery",
            InpEnableRecovery ? "ON - " + RecModeShort() : "OFF",
            InpEnableRecovery ? COL_BUY_ARM : COL_DIM);
   y += PNL_ROW_H;
   PanelRow("INT", y, "Interval",
            StringFormat("%d pts - max %s", InpRecoveryIntervalPts,
                         InpMaxRecoveryTrades > 0 ? (string)InpMaxRecoveryTrades : "-"),
            COL_TEXT);
   y += PNL_ROW_H;
   // DD Reduction status (E5/E6, DS-1/T3-DS1): which valve tiers are armed, so the
   // user sees at a glance if anything is enabled. DISPLAY ONLY - reads inputs, no
   // state, no money path. Armed -> green (as "Recovery ON"); none -> dim.
   string ddVal;
   color  ddClr;
   if(!InpEnableTier1 && !InpEnableTier2 && !InpEnableTier3)
     {
      ddVal = "OFF";
      ddClr = COL_DIM;
     }
   else
     {
      ddVal = "";
      if(InpEnableTier1) ddVal += StringFormat("T1 %dpts", InpTier1MinProfitPts);
      if(InpEnableTier2) ddVal += (ddVal != "" ? " + " : "") + StringFormat("T2 %.1f%%", InpTier2ProfitPercent);
      if(InpEnableTier3) ddVal += (ddVal != "" ? " + " : "") + StringFormat("T3 %dpts", InpTier3MinProfitPts);
      ddClr = COL_BUY_ARM;
     }
   PanelRow("DDR", y, "DD Reduce", ddVal, ddClr);
   y += PNL_ROW_H + 4;

   // b45 (E9-R1, matrix F-1/F-2): DD CAP row. Present ONLY when the feature is
   // enabled - no dead UI when it is off (F-2), which is also how the user can SEE
   // at a glance that the cap is real. DISPLAY ONLY: EffectiveDDCap and
   // DDBoundaryPrice are pure reads, no money path, no writes.
   if(InpEnableDDClose)
     {
      string dcVal;
      color  dcClr;
      double dcCap = EffectiveDDCap();
      if(dcCap <= 0.0)
        {
         // The E9-R1 failure, made VISIBLE: enabled but no limit set = not armed.
         dcVal = "NOT ARMED (no limit set)";
         dcClr = COL_WARN;
        }
      else if(g_state.levelCount == 0)
        {
         dcVal = StringFormat("$%.2f cap (flat)", dcCap);
         dcClr = COL_DIM;
        }
      else
        {
         int  dcLv = 0;
         bool dcNow = false;
         double dcTr = 0.0;
         double dcB = DDBoundaryPrice(dcLv, dcNow, dcTr);
         if(dcNow)
           {
            dcVal = StringFormat("$%.2f SPENT - closing", dcCap);
            dcClr = COL_WARN;
           }
         else if(dcB > 0.0)
           {
            dcVal = StringFormat("%s ($%.2f, %d lvl)", DoubleToString(dcB, _Digits), dcCap, dcLv);
            dcClr = COL_BUY_ARM;
           }
         else
           {
            dcVal = StringFormat("$%.2f - no boundary", dcCap);
            dcClr = COL_WARN;
           }
        }
      PanelRow("DDC", y, "DD Cap SL", dcVal, dcClr);
      y += PNL_ROW_H + 4;
     }

   // --- divider ---
   string dv = PNL + "DIV1";
   if(ObjectFind(0, dv) < 0)
     {
      ObjectCreate(0, dv, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, dv, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, dv, OBJPROP_XDISTANCE, PNL_X + PNL_PAD);
      ObjectSetInteger(0, dv, OBJPROP_XSIZE, PNL_W - 2 * PNL_PAD);
      ObjectSetInteger(0, dv, OBJPROP_YSIZE, 1);
      ObjectSetInteger(0, dv, OBJPROP_BGCOLOR, COL_BORDER);
      ObjectSetInteger(0, dv, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, dv, OBJPROP_COLOR, COL_BORDER);
      ObjectSetInteger(0, dv, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, dv, OBJPROP_HIDDEN, true);
     }
   ObjectSetInteger(0, dv, OBJPROP_YDISTANCE, y);
   y += 8;

   // --- LIVE SEQUENCE section ---
   PanelLabelSet(PNL + "S_LIVE", PNL_X + PNL_PAD, y, "LIVE SEQUENCE", COL_DIM);
   y += PNL_ROW_H;

   double tp = 0.0, sl = 0.0, lots = 0.0, pTP = 0.0, pSL = 0.0, avgEntry = 0.0;
   int maxLvl = 0;
   if(!flat)
     {
      ComputeTargets(tp, sl);
      // b26: display truth includes manual ownership - the TP row and the
      // projection must show what is actually at the broker, not the computed
      // value the trader overrode (found live: Proj at TP froze on computed
      // while the sequence ran on the manual target).
      if(g_state.manualTP > 0.0 && !g_state.trailingActive)
         tp = g_state.manualTP;
      // b56 (E9-R3-B): the manual-SL line and the trailing live-SL scan that used to sit here
      // are both inside ProjectedStopPrice now (called just below). `tp = 0.0` STAYS here -
      // that is the TP side, and b56 does not touch it (matrix C-3).
      if(g_state.trailingActive)
         tp = 0.0;
      // b56 (E9-R3-B): ONE call replaces the manual / trailing / boundary ladder that used to
      // live here. b48/D9's lesson is PRESERVED, not retired - "UNDERSTATING THE LOSS AT THE
      // STOP IS THE WRONG DIRECTION TO ERR" is still why the boundary must be priced whenever
      // it is the stop in charge (matrix A-2 guards that). What b56 adds is the other half:
      // it must NOT be priced when it is NOT in charge, which is what produced Jeff's
      // "Proj at SL -52.16" beside an SL row reading 210.479. OVERSTATING a loss that cannot
      // happen is its own defect - it could push a trader into hand-closing a protected winner.
      // NOTE the SL ROW below is UNCHANGED and was always correct: b21 made it read the LIVE
      // BROKER stop. Only this PROJECTION was ever wrong.
      sl = ProjectedStopPrice(sl);
      ComputeProjection(tp, sl, lots, pTP, pSL, avgEntry);
      for(int i = 0; i < g_state.levelCount; i++)
         if(g_state.levels[i] > maxLvl) maxLvl = g_state.levels[i];
     }

   PanelRow("DIR", y, "Direction",
            flat ? "FLAT" : StringFormat("%s - L%d", g_state.direction > 0 ? "BUY" : "SELL", maxLvl),
            flat ? COL_TEXT : (g_state.direction > 0 ? COL_BUY_ARM : COL_SELL_ARM));
   y += PNL_ROW_H;
   PanelRow("POS", y, "Positions / lots",
            flat ? "-" : StringFormat("%d / %.2f", g_state.levelCount, lots), COL_TEXT);
   y += PNL_ROW_H;
   double fpnl = flat ? 0.0 : SequenceFloatingPnL();
   PanelRow("FPN", y, "Floating PnL",
            flat ? "-" : StringFormat("%+.2f %s", fpnl, AccountInfoString(ACCOUNT_CURRENCY)),
            flat ? COL_TEXT : (fpnl >= 0.0 ? COL_BUY_ARM : COL_SELL_ARM));
   y += PNL_ROW_H;
   PanelRow("AVG", y, "Avg entry", flat ? "-" : DoubleToString(avgEntry, _Digits), COL_TEXT);
   y += PNL_ROW_H;
   // b57 (E9-R6 G-2): the "-" fallback used to render for THREE different states - flat, no
   // target computed yet, and "Initial TP is 0 so there is no target at all". The third is the
   // one that cost E9-R4 five hours, and it was invisible on the chart as well as in the log.
   // NAME IT. The condition is DELIBERATELY NARROW (levelCount == 1): at 2+ levels InpAvgTPPts
   // governs and a zero there is a different, already-warned condition - widening this would
   // make the marker LIE at L2+. Display only; b26's display-truth rule is preserved.
   PanelRow("TP",  y, "TP",
            (!flat && g_state.trailingActive) ? "trailing"
            : ((!flat && tp > 0.0) ? DoubleToString(tp, _Digits)
               + (g_state.manualTP > 0.0 ? " [MANUAL]" : "")
               : ((!flat && InpInitialTPPts == 0 && g_state.levelCount == 1)
                  ? "none [Initial TP off]" : "-")), COL_TEXT);
   y += PNL_ROW_H;
   // b21: the SL row shows the LIVE broker stop when one is placed (found in
   // S6-7: the row kept showing the anchor while the real stop sat at BE).
   double liveSLRow = 0.0;
   if(!flat)
      for(int i = 0; i < g_state.levelCount; i++)
         if(PositionSelectByTicket(g_state.tickets[i]))
            liveSLRow = ProtectiveSL(liveSLRow, PositionGetDouble(POSITION_SL), g_state.direction);
   PanelRow("SL",  y, "SL",
            ((!flat && liveSLRow > 0.0) ? DoubleToString(liveSLRow, _Digits)
             : ((!flat && sl > 0.0) ? DoubleToString(sl, _Digits) : "-"))
            + ((!flat && g_state.manualSL > 0.0) ? " [MANUAL]" : ""), COL_TEXT);
   y += PNL_ROW_H;
   PanelRow("PRJ", y, "Proj at TP / SL",
            flat ? "-" : StringFormat("%s / %s",
                                      tp > 0.0 ? StringFormat("%+.2f", pTP) : "n/a",
                                      sl > 0.0 ? StringFormat("%+.2f", pSL) : "n/a"),
            COL_TEXT);
   y += PNL_ROW_H;
   // Stage 6 (b16): rows carry the live engine state per the approved mockup.
   // Display-only: transitions belong to EnforceExits (single evaluator).
   string beMark = (!flat && g_state.beOverride)    ? "*" : "";
   string trMark = (!flat && g_state.trailOverride) ? "*" : "";
   string beVal; color beClr;
   if(!EffectiveBE())            { beVal = "OFF" + beMark;  beClr = COL_DIM; }
   else if(flat)                 { beVal = "ON";            beClr = COL_TEXT; }
   else if(g_state.beApplied)    { beVal = "SET @ "   + DoubleToString(BEStopPrice(), _Digits) + beMark; beClr = COL_BUY_ARM; }
   else                          { beVal = "ARMED @ " + DoubleToString(NormalizePrice(avgEntry + g_state.direction * InpBETriggerPts * _Point), _Digits) + beMark; beClr = COL_WARN; }
   PanelRow("BE",  y, "BE", beVal, beClr);
   y += PNL_ROW_H;
   string trVal; color trClr;
   if(!EffectiveTrail())              { trVal = "OFF" + trMark; trClr = COL_DIM; }
   else if(flat)                      { trVal = "ON";           trClr = COL_TEXT; }
   else if(g_state.trailingActive)
     {
      double liveSL = 0.0;
      for(int i = 0; i < g_state.levelCount; i++)
         if(PositionSelectByTicket(g_state.tickets[i]))
            liveSL = ProtectiveSL(liveSL, PositionGetDouble(POSITION_SL), g_state.direction);
      trVal = "TRAIL @ " + (liveSL > 0.0 ? DoubleToString(liveSL, _Digits) : "pending") + trMark;
      trClr = COL_BUY_ARM;
     }
   else                               { trVal = "ARMED @ " + DoubleToString(TrailActivationPrice(), _Digits) + trMark; trClr = COL_WARN; }
   PanelRow("TR",  y, "Trail", trVal, trClr);
   y += PNL_ROW_H;
   string pndVal = "-";
   color  pndClr = COL_TEXT;
   if(placing)
     {
      // b15: live distance guidance while the line is being placed.
      double linePx  = ObjectGetDouble(0, PNL + "PLINE", OBJPROP_PRICE);
      double bandRef = (g_pendDir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                                       : SymbolInfoDouble(_Symbol, SYMBOL_BID);
      int stopsPts = BrokerStopsLevelPts();
      bool inBand  = (stopsPts > 0 && MathAbs(linePx - bandRef) < stopsPts * _Point);
      pndVal = StringFormat("line %s | min %d pts%s", DoubleToString(linePx, _Digits),
                            stopsPts, inBand ? " TOO CLOSE" : "");
      pndClr = inBand ? COL_WARN : COL_ACCENT;
     }
   else if(pendingLive)
     {
      pndVal = OwnPendingSummary();
      pndClr = COL_ACCENT;
     }
   PanelRow("PND", y, "Pending", pndVal, pndClr);
   y += PNL_ROW_H;
   PanelRow("NXT", y, "Next", NextTriggerRowText(), COL_ACCENT);
   y += PNL_ROW_H;

   // Warning row: full-width, amber. Dup/unmanaged while live; while flat
   // the MMT-off candidate notice or the disabled-buttons reason.
   string warn = flat ? g_dashMMTNotice : g_dashWarn;
   int reasonNow = 0;   // Stage10-b30 (A1): which guard blocks entries while flat (0 = none)
   if(g_configBlocked)
      warn = "BLOCKED: " + (g_cfgReason == "" ? "invalid inputs (see log)" : g_cfgReason);
      // outranks every other warning; b18 wraps long text below
   if(flat)
     {
      g_dashWarn = "";   // per-sequence warn cleared once flat
      if(warn == "" && !g_entryEnabled)
         warn = "entry buttons DISABLED: Risk mode needs SL > 0";
      // b13: BOTH guards announce themselves on the warning row while
      // flat (b12 only hinted Guard B - Guard A's only signal was the
      // "blocked" lot value, found by Jeff in G7b).
      if(warn == "" && g_entryEnabled
         && !EntrySLRealizable(SymbolInfoDouble(_Symbol, SYMBOL_BID), true))
        { warn = "orders blocked: reduce Stop Loss (Guard B)"; reasonNow = 2; }   // Stage10-b30 (A1)
      if(warn == "" && g_entryEnabled && dispLot <= 0.0)
        { warn = "orders blocked: lot < broker min (Guard A)"; reasonNow = 1; }   // Stage10-b30 (A1)
      if(warn == "" && g_entryEnabled && dispLot > 0.0 && !EntryLotRecoveryConsistent(dispLot, true))
        { warn = StringFormat("orders blocked: L1 lot %.2f > Fixed recovery %.2f (Guard C)", dispLot, InpFixedRecoveryLot); reasonNow = 3; }   // Stage10-b30 (A1)
     }
   // Stage10-b30 (A1): flat-block file WARN (Guards A/B/C), reason-tracked
   // one-shot. Dashboard already shows the amber row; this closes the
   // log-side gap (Guard A bit Jeff via Inputs Reset with no journal line).
   // reasonNow is 0 unless the flat branch set it, so a live sequence never
   // fires this (M1-7); re-arms when the block clears or a sequence opens.
   if(reasonNow != g_flatBlockReasonLogged)
     {
      if(reasonNow == 1)
         Log(LOG_WARN, "Guard A: computed L1 lot below broker minimum " + DoubleToString(SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN), 2) + " for the current risk config - opening the minimum would exceed the configured amount. Entries BLOCKED until risk/balance changes (flat).");
      else if(reasonNow == 2)
         Log(LOG_WARN, "Guard B: entry Stop Loss not realizable at the current price - reduce Stop Loss. Entries BLOCKED (flat).");
      else if(reasonNow == 3)
         Log(LOG_WARN, StringFormat("Guard C: L1 lot %.2f exceeds Fixed recovery lot %.2f (must be <=). Entries BLOCKED (flat).", dispLot, InpFixedRecoveryLot));
      g_flatBlockReasonLogged = reasonNow;
     }
   // b18 (Jeff request, S6-1 dashboard): word-wrap the warning to fit the
   // panel (Consolas 8pt, ~45 chars usable) instead of truncating. Up to
   // 3 lines; anything longer ends in "..." with the full text in the log.
   // The button grid and background height flow down with the extra lines.
   string wl[3]; wl[0] = " "; wl[1] = ""; wl[2] = "";
   int nWarnLines = 1;
   if(warn != "")
     {
      const int maxChars = 45;
      string rest = warn;
      for(int li = 0; li < 3; li++)
        {
         if(StringLen(rest) <= maxChars)
           { wl[li] = rest; nWarnLines = li + 1; rest = ""; break; }
         int cut = -1;
         for(int c = maxChars; c > 20; c--)
            if(StringGetCharacter(rest, c) == ' ') { cut = c; break; }
         if(cut < 0) cut = maxChars;
         wl[li] = StringSubstr(rest, 0, cut);
         rest = StringSubstr(rest, cut);
         StringTrimLeft(rest);
         nWarnLines = li + 1;
        }
      if(rest != "")
         wl[2] = StringSubstr(wl[2], 0, MathMax(0, StringLen(wl[2]) - 3)) + "...";
     }
   for(int li = 0; li < 3; li++)
     {
      PanelLabelSet(PNL + "WRN" + (string)li, PNL_X + PNL_PAD, y,
                    (li < nWarnLines && wl[li] != "") ? wl[li] : " ", COL_WARN);
      if(li < nWarnLines)
         y += PNL_ROW_H;
     }
   y += 6;

   // --- Buttons: aligned to the KV grid (locked geometry: two half-width
   // columns of (PNL_W - 2*PNL_PAD - PNL_BTN_GAP)/2, or one full-width) ---
   int bw2 = (PNL_W - 2 * PNL_PAD - PNL_BTN_GAP) / 2;   // half-width button
   int bwF = PNL_W - 2 * PNL_PAD;                       // full-width button
   int xb  = PNL_X + PNL_PAD;
   int by0 = y;
   int by1 = by0 + PNL_BTN_H + PNL_BTN_GAP;
   int by2 = by1 + PNL_BTN_H + PNL_BTN_GAP;

   // b12: one clickable flag for all four order buttons - Guard B is
   // direction-independent (M4 revised: broken SL config blocks ALL
   // orders). Silent checks only.
   bool entryClickable = flat && g_entryEnabled && !pendingLive && dispLot > 0.0
                         && EntrySLRealizable(SymbolInfoDouble(_Symbol, SYMBOL_BID), true)
                         && EntryLotRecoveryConsistent(dispLot, true);   // b19 Guard C pre-screen
   color buyCol  = entryClickable ? (g_armState == ARM_BUY  ? COL_BUY_ARM  : COL_BUY)  : COL_OFF;
   color sellCol = entryClickable ? (g_armState == ARM_SELL ? COL_SELL_ARM : COL_SELL) : COL_OFF;
   string buyTxt  = (g_armState == ARM_BUY)  ? StringFormat("CONFIRM BUY %.2f %ds",  g_armLot, ArmSecondsLeft()) : "BUY";
   string sellTxt = (g_armState == ARM_SELL) ? StringFormat("CONFIRM SELL %.2f %ds", g_armLot, ArmSecondsLeft()) : "SELL";
   // b14 (Jeff): hidden = structurally unavailable (live / pending-live /
   // placing), gray = config-blocked (guards, Risk+SL=0). A live pending
   // makes market entry structurally unavailable (P7), so BUY/SELL hide
   // instead of graying; the P7 refusal code remains as defense-in-depth.
   PanelButtonSet(PNL + "B_BUY",  xb,                       by0, bw2, PNL_BTN_H, buyTxt,  buyCol,  flat && !pendingLive);
   PanelButtonSet(PNL + "B_SELL", xb + bw2 + PNL_BTN_GAP,   by0, bw2, PNL_BTN_H, sellTxt, sellCol, flat && !pendingLive);

   string closeTxt = (g_armState == ARM_CLOSE)
                     ? StringFormat("CONFIRM CLOSE %+.2f %ds", SequenceFloatingPnL(), ArmSecondsLeft())
                     : "CLOSE SEQUENCE";
   PanelButtonSet(PNL + "B_CLOSE", xb, by0, bwF, PNL_BTN_H, closeTxt,
                  g_armState == ARM_CLOSE ? COL_SELL_ARM : COL_SELL, !flat);

   // Pending row (flat only)
   if(placing)
     {
      double linePx = ObjectGetDouble(0, PNL + "PLINE", OBJPROP_PRICE);
      double refPx  = (g_pendDir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
      string ptype  = (g_pendDir > 0) ? (linePx <= refPx ? "BLIMIT" : "BSTOP")
                                      : (linePx >= refPx ? "SLIMIT" : "SSTOP");
      string cnfTxt = StringFormat("CONFIRM %s %s", ptype, DoubleToString(linePx, _Digits));
      color  cnfCol = g_pendDir > 0 ? COL_BUY_ARM : COL_SELL_ARM;
      if(MQLInfoInteger(MQL_TESTER))
        {
         // [TESTER] Stage 9 Step 2: CONFIRM | + | - | CANCEL on the by1 row.
         // Squares sized to row height; CONFIRM absorbs the remainder. Live
         // geometry (else branch) is left byte-identical (N3-1).
         int sq   = PNL_BTN_H;
         int cxlW = bw2;
         int cnfW = bwF - cxlW - 2 * sq - 4 * PNL_BTN_GAP;
         if(cnfW < sq) cnfW = sq;   // defensive floor (never negative width)
         int cx = xb;
         PanelButtonSet(PNL + "B_PCONF", cx, by1, cnfW, PNL_BTN_H, cnfTxt, cnfCol, flat);
         cx += cnfW + PNL_BTN_GAP;
         PanelButtonSet(PNL + "B_PUP",   cx, by1, sq, PNL_BTN_H, "+", COL_BUY_ARM,  flat);
         cx += sq + PNL_BTN_GAP;
         PanelButtonSet(PNL + "B_PDN",   cx, by1, sq, PNL_BTN_H, "-", COL_SELL_ARM, flat);
         cx += sq + PNL_BTN_GAP;
         PanelButtonSet(PNL + "B_PCXL",  cx, by1, bwF - (cx - xb), PNL_BTN_H, "CANCEL", COL_OFF, flat);
        }
      else
        {
         PanelButtonSet(PNL + "B_PCONF", xb, by1, bw2 + 40, PNL_BTN_H, cnfTxt, cnfCol, flat);
         PanelButtonSet(PNL + "B_PCXL",  xb + bw2 + 40 + PNL_BTN_GAP, by1, bwF - (bw2 + 40) - PNL_BTN_GAP, PNL_BTN_H,
                        "CANCEL", COL_OFF, flat);
        }
      PanelButtonSet(PNL + "B_PBUY",  xb, by1, 10, 10, "", COL_OFF, false);
      PanelButtonSet(PNL + "B_PSELL", xb, by1, 10, 10, "", COL_OFF, false);
      PanelButtonSet(PNL + "B_CXLP",  xb, by1, 10, 10, "", COL_OFF, false);
     }
   else if(pendingLive)
     {
      // One pending max (P7): CANCEL PENDING is the only meaningful action;
      // it takes row A since BUY/SELL are hidden (b14).
      PanelButtonSet(PNL + "B_CXLP",  xb, by0, bwF, PNL_BTN_H, "CANCEL PENDING", COL_WARN, flat);
      PanelButtonSet(PNL + "B_PBUY",  xb, by1, 10, 10, "", COL_OFF, false);
      PanelButtonSet(PNL + "B_PSELL", xb, by1, 10, 10, "", COL_OFF, false);
      PanelButtonSet(PNL + "B_PCONF", xb, by1, 10, 10, "", COL_OFF, false);
      PanelButtonSet(PNL + "B_PCXL",  xb, by1, 10, 10, "", COL_OFF, false);
     }
   else
     {
      PanelButtonSet(PNL + "B_PBUY",  xb,                     by1, bw2, PNL_BTN_H, "PEND BUY",  entryClickable ? COL_BUY  : COL_OFF, flat);
      PanelButtonSet(PNL + "B_PSELL", xb + bw2 + PNL_BTN_GAP, by1, bw2, PNL_BTN_H, "PEND SELL", entryClickable ? COL_SELL : COL_OFF, flat);
      PanelButtonSet(PNL + "B_CXLP",  xb, by1, 10, 10, "", COL_OFF, false);
      PanelButtonSet(PNL + "B_PCONF", xb, by1, 10, 10, "", COL_OFF, false);
      PanelButtonSet(PNL + "B_PCXL",  xb, by1, 10, 10, "", COL_OFF, false);
     }

   // [TESTER] Stage 9 Step 2: collapse the nudge buttons whenever we are
   // not placing (they only live on the placing row). Tester-guarded so the
   // live panel never creates these objects (N3-1).
   if(!placing && MQLInfoInteger(MQL_TESTER))
     {
      PanelButtonSet(PNL + "B_PUP", xb, by1, 10, 10, "", COL_OFF, false);
      PanelButtonSet(PNL + "B_PDN", xb, by1, 10, 10, "", COL_OFF, false);
     }

   // BE / Trail toggles (always visible; per-sequence overrides)
   PanelButtonSet(PNL + "B_BE",    xb,                     by2, bw2, PNL_BTN_H,
                  StringFormat("BE: %s%s",    EffectiveBE()    ? "ON" : "OFF", (!flat && g_state.beOverride)    ? "*" : ""),
                  EffectiveBE()    ? COL_BUY  : COL_OFF, true);
   PanelButtonSet(PNL + "B_TRAIL", xb + bw2 + PNL_BTN_GAP, by2, bw2, PNL_BTN_H,
                  StringFormat("TRAIL: %s%s", EffectiveTrail() ? "ON" : "OFF", (!flat && g_state.trailOverride) ? "*" : ""),
                  EffectiveTrail() ? COL_BUY  : COL_OFF, true);

   // b17: config-blocked = every button gray (b14 language), clicks refused
   // in HandlePanelClick. Visibility untouched - hidden means structurally
   // unavailable, and that is not what a bad config is.
   if(g_configBlocked)
     {
      string btns[] = {"B_BUY","B_SELL","B_CLOSE","B_PBUY","B_PSELL","B_PCONF","B_PCXL","B_CXLP","B_BE","B_TRAIL"};
      for(int i = 0; i < ArraySize(btns); i++)
         ObjectSetInteger(0, PNL + btns[i], OBJPROP_BGCOLOR, COL_OFF);
     }

   // b18: panel height follows the (now dynamic) button grid bottom, so
   // extra warning lines push the frame down instead of overflowing it.
   ObjectSetInteger(0, PNL + "BG", OBJPROP_YSIZE, (by2 + PNL_BTN_H + 10) - PNL_Y);

   ChartRedraw();
  }

void PanelCreate()
  {
   // Baseline height from the fixed row grid (1 warning line assumed);
   // PanelRefresh re-sizes the background dynamically when the warning
   // wraps to more lines (b18) - this value only avoids a first-frame jump.
   int h = PNL_HDR_H + 8
           + PNL_ROW_H * (1 + 5) + 4 + 8            // CONFIG + divider gap
           + PNL_ROW_H * (1 + 11)                   // LIVE SEQUENCE + rows
           + PNL_ROW_H + 6                          // warning row
           + 3 * PNL_BTN_H + 2 * PNL_BTN_GAP + 10;  // buttons + bottom pad
   string bg = PNL + "BG";
   if(ObjectFind(0, bg) < 0)
     {
      ObjectCreate(0, bg, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, bg, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, bg, OBJPROP_XDISTANCE, PNL_X);
      ObjectSetInteger(0, bg, OBJPROP_YDISTANCE, PNL_Y);
      ObjectSetInteger(0, bg, OBJPROP_XSIZE, PNL_W);
      ObjectSetInteger(0, bg, OBJPROP_BGCOLOR, COL_BG);
      ObjectSetInteger(0, bg, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, bg, OBJPROP_COLOR, COL_BORDER);
      ObjectSetInteger(0, bg, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, bg, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, bg, OBJPROP_BACK, false);
     }
   ObjectSetInteger(0, bg, OBJPROP_YSIZE, h);
   // Header band (slightly lighter strip behind the title row)
   string hb = PNL + "HB";
   if(ObjectFind(0, hb) < 0)
     {
      ObjectCreate(0, hb, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, hb, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, hb, OBJPROP_XDISTANCE, PNL_X + 1);
      ObjectSetInteger(0, hb, OBJPROP_YDISTANCE, PNL_Y + 1);
      ObjectSetInteger(0, hb, OBJPROP_XSIZE, PNL_W - 2);
      ObjectSetInteger(0, hb, OBJPROP_YSIZE, PNL_HDR_H);
      ObjectSetInteger(0, hb, OBJPROP_BGCOLOR, C'30,35,42');
      ObjectSetInteger(0, hb, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, hb, OBJPROP_COLOR, C'30,35,42');
      ObjectSetInteger(0, hb, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, hb, OBJPROP_HIDDEN, true);
     }
   PanelRefresh();
  }

void PanelDestroy()
  {
   ObjectsDeleteAll(0, PNL);   // X3: everything the panel ever drew, by prefix
   ChartRedraw();
  }

//--- Click dispatch ---------------------------------------------------
void HandleEntryClick(const int dir)
  {
   if(g_state.levelCount > 0)
     {
      Log(LOG_WARN, "Entry click while a sequence is live - refused");
      return;
     }
   if(!g_entryEnabled)
     {
      Log(LOG_WARN, "Entry button DISABLED: Percentage Risk Mode with Stop Loss = 0 (locked rule). Set Stop Loss > 0 to enable.");
      return;
     }
   if(CountOwnPendingOrders() > 0)
     {
      Log(LOG_WARN, "Entry refused: a pending order is live - cancel it first (P7: one entry path at a time)");
      return;
     }
   if(g_pendDir != 0)
     {
      Log(LOG_INFO, "Placement line canceled: market entry armed instead");
      RemovePlacementLine();
     }
   ENUM_ARM_STATE want = (dir > 0) ? ARM_BUY : ARM_SELL;
   if(g_armState == want)
     {
      ExecuteMarketEntry(dir);   // second click = confirm
      return;
     }
   if(g_armState != ARM_NONE)
      CancelArm(StringFormat("switching arm to %s (E4)", dir > 0 ? "BUY" : "SELL"));
   double lot = ComputeEntryLot();
   if(lot <= 0.0)
      return;   // reason logged (Guard A / bad config)
   if(!EntryLotRecoveryConsistent(lot))
      return;   // b19 Guard C pre-screen, reason logged
   double refPx = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                            : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   if(!EntrySLRealizable(refPx))
      return;   // Guard B, reason logged
   g_armState    = want;
   g_armLot      = lot;
   g_armExpiryMs = GetTickCount64() + ARM_WINDOW_MS;
   Log(LOG_INFO, StringFormat("%s ARMED: %.2f lots (%s) - click CONFIRM within 10s to execute",
                              dir > 0 ? "BUY" : "SELL", lot, MMShort()));
  }

void HandleCloseClick()
  {
   if(g_state.levelCount == 0)
     {
      Log(LOG_WARN, "Close click while flat - refused");
      return;
     }
   if(g_armState == ARM_CLOSE)
     {
      g_armState = ARM_NONE;
      Log(LOG_INFO, "Close CONFIRMED by user");
      CloseSequenceAtMarket("user close button (confirmed)");
      return;
     }
   if(g_armState != ARM_NONE)
      CancelArm("switching arm to CLOSE");
   g_armState    = ARM_CLOSE;
   g_armExpiryMs = GetTickCount64() + ARM_WINDOW_MS;
   Log(LOG_INFO, StringFormat("CLOSE ARMED: floating PnL %+.2f - click CONFIRM within 10s to close the whole sequence at market",
                              SequenceFloatingPnL()));
  }

void HandlePendStartClick(const int dir)
  {
   if(g_state.levelCount > 0)
     {
      Log(LOG_WARN, "Pending placement while a sequence is live - refused");
      return;
     }
   if(!g_entryEnabled)
     {
      Log(LOG_WARN, "Pending button DISABLED: Percentage Risk Mode with Stop Loss = 0 (locked rule). Set Stop Loss > 0 to enable.");
      return;
     }
   if(CountOwnPendingOrders() > 0)
     {
      Log(LOG_WARN, "Pending placement refused: one pending order max (P7) - cancel the existing one first");
      return;
     }
   // b11: guards pre-screen at PLACEMENT, same treatment as the
   // percent-risk-without-SL disable - no dead-end line the confirm would
   // refuse anyway. Confirm remains the authoritative gate (the line can
   // be dragged into a failing price after this passes).
   double preLot = ComputeEntryLot();   // loud - Guard A refuses here
   if(preLot <= 0.0)
      return;
   double refPx = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                            : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   if(!EntrySLRealizable(refPx))
      return;   // Guard B vs current price, reason logged
   if(g_armState != ARM_NONE)
      CancelArm("pending placement started instead");
   if(g_pendDir != 0)
      RemovePlacementLine();
   StartPlacementLine(dir);
  }

void HandleToggleClick(const bool isBE)
  {
   if(g_state.levelCount == 0)
     {
      Log(LOG_INFO, StringFormat("%s toggle is a PER-SEQUENCE override - no active sequence. Change the input default instead.", isBE ? "BE" : "Trailing"));
      return;
     }
   // Locked precedent (Stage 6): toggling OFF is only honored BEFORE the
   // feature has triggered. Past that point the flip is refused, not queued.
   if(isBE && g_state.beApplied && EffectiveBE())
     {
      Log(LOG_INFO, "BE toggle-off REFUSED: BE already triggered and the SL is placed (locked: off only honored before trigger)");
      return;
     }
   if(!isBE && g_state.trailingActive && EffectiveTrail())
     {
      Log(LOG_INFO, "Trailing toggle-off REFUSED: trailing already active, TP removed (locked: off only honored before activation)");
      return;
     }
   if(isBE)
      g_state.beOverride = !g_state.beOverride;
   else
      g_state.trailOverride = !g_state.trailOverride;
   StateSave(g_state);
   Log(LOG_WARN, StringFormat("%s override flipped for this sequence: effective %s%s",
                              isBE ? "BE" : "Trailing",
                              (isBE ? EffectiveBE() : EffectiveTrail()) ? "ON" : "OFF",
                              (isBE ? (EffectiveBE() && g_state.levelCount > 0) : (EffectiveTrail() && g_state.levelCount > 0))
                              ? " - engine evaluates from the next tick (fires immediately if the trigger is already met)" : ""));
   // b21 (found live in Stage 6): the CFG9 geometry check only ran at init
   // and only when the trailing INPUT was on - arming via this button never
   // saw it. Same math, delivered at the moment of arming, per TP phase.
   // Warning row lights only when EVERY phase is unreachable (fully inert).
   if(!isBE && EffectiveTrail())
     {
      int actPts = InpBEOffsetPts + InpTrailDistPts;
      bool l1Dead  = (InpInitialTPPts > 0 && actPts >= InpInitialTPPts);
      bool avgDead = (InpAvgTPPts > 0 && actPts >= InpAvgTPPts);
      if(l1Dead || avgDead)
         Log(LOG_WARN, StringFormat("Trail armed with activation avg+%d pts vs TP targets (Initial %d / Avg %d): %s%s%s - the broker TP fills first there (self-resolving, D4)",
                                    actPts, InpInitialTPPts, InpAvgTPPts,
                                    l1Dead ? "UNREACHABLE on L1" : "",
                                    (l1Dead && avgDead) ? " and " : "",
                                    avgDead ? "UNREACHABLE multi-level" : ""));
      if(l1Dead && avgDead)
         g_dashWarn = StringFormat("trail inert: activation %d pts >= all TP targets", actPts);
     }
  }

//+------------------------------------------------------------------+
//| Stage 9 Step 2: move the pending placement line by one nudge step |
//| [TESTER] input surface only (live uses native drag). Touches ONLY |
//| PLINE's OBJPROP_PRICE; g_pendDir is READ, never written (N3-4).   |
//| CONFIRM remains the sole authority - free movement either side of |
//| market (N2-3, G4), the confirm band-check refuses if too close.   |
//+------------------------------------------------------------------+
void NudgePendingLine(const int dir)
  {
   if(g_pendDir == 0 || ObjectFind(0, PNL + "PLINE") < 0)
     {
      Log(LOG_INFO, "[TESTER] Nudge ignored - no pending placement line to move");   // N3-3, not silent
      return;
     }
   double p  = ObjectGetDouble(0, PNL + "PLINE", OBJPROP_PRICE);
   double np = NormalizePrice(p + dir * g_nudgePts * _Point);
   ObjectSetDouble(0, PNL + "PLINE", OBJPROP_PRICE, np);
   Log(LOG_INFO, StringFormat("[TESTER] Pending line nudged %s %d pts -> %s",
                              dir > 0 ? "UP" : "DN", g_nudgePts, DoubleToString(np, _Digits)));
  }

void HandlePanelClick(const string name)
  {
   if(g_configBlocked)
     {
      if(!AlreadyLogged("cfgclick"))
         Log(LOG_INFO, "Buttons are config-blocked - fix the inputs first (reason on the warning row)");
      ObjectSetInteger(0, name, OBJPROP_STATE, false);
      return;
     }
   if(name == PNL + "B_BUY")        HandleEntryClick(1);
   else if(name == PNL + "B_SELL")  HandleEntryClick(-1);
   else if(name == PNL + "B_CLOSE") HandleCloseClick();
   else if(name == PNL + "B_PBUY")  HandlePendStartClick(1);
   else if(name == PNL + "B_PSELL") HandlePendStartClick(-1);
   else if(name == PNL + "B_PCONF") ConfirmPendingOrder();
   else if(name == PNL + "B_PCXL")
     {
      Log(LOG_INFO, "Pending placement canceled by user (line removed, nothing sent)");
      RemovePlacementLine();
     }
   else if(name == PNL + "B_PUP")   NudgePendingLine(+1);   // [TESTER] Stage 9 Step 2
   else if(name == PNL + "B_PDN")   NudgePendingLine(-1);   // [TESTER] Stage 9 Step 2
   else if(name == PNL + "B_CXLP")  CancelOwnPendingOrders("user cancel button", false);
   else if(name == PNL + "B_BE")    HandleToggleClick(true);
   else if(name == PNL + "B_TRAIL") HandleToggleClick(false);
   else
      return;
   ObjectSetInteger(0, name, OBJPROP_STATE, false);   // un-press
   PanelRefresh();
  }

//+------------------------------------------------------------------+
//| INPUT VALIDATION                                                 |
//+------------------------------------------------------------------+
bool ValidateInputs()
  {
   bool ok = true;
   if(InpMoneyMode == MM_PERCENT_RISK && InpStopLossPts <= 0)
     {
      // Locked rule: Percentage Risk requires SL > 0. In Stage 5 this
      // also disables the entry buttons; at init we warn but do not
      // block, because adoption of mobile L1s must still work.
      Log(LOG_WARN, "Percentage Risk Mode selected with Stop Loss = 0: entry buttons will be DISABLED (Stage 5). Set Stop Loss > 0 to use this mode.");
     }
   if(InpRecoveryIntervalPts <= 0 && InpEnableRecovery)
     {
      Log(LOG_ERROR, "Recovery enabled but Recovery Interval <= 0 - invalid configuration");
      ok = false;
     }
   // Stage 6 (b16): BE/Trail geometry checks. UNCONDITIONAL - the per-
   // sequence override buttons can enable either engine at runtime, so the
   // constants must be coherent even when the input default is off.
   if(InpBEOffsetPts < 0)
     {
      Log(LOG_ERROR, "BE Offset < 0 - the offset is on the PROFIT side of avg by definition (0 = SL exactly at avg)");
      ok = false;
     }
   if(InpBEOffsetPts >= InpBETriggerPts)
     {
      Log(LOG_ERROR, StringFormat("BE Offset (%d) must be < BE Trigger (%d) - at trigger the SL would place at/through price", InpBEOffsetPts, InpBETriggerPts));
      ok = false;
     }
   if(InpTrailDistPts <= 0)
     {
      Log(LOG_ERROR, "Trailing Distance <= 0 - the trail SL would sit at/through price on every update");
      ok = false;
     }
   if(InpMinTrailStepPts < 0)
     {
      Log(LOG_ERROR, "Min Step to Update SL < 0 - invalid configuration");
      ok = false;
     }
   if(InpIncrementStep < 0 &&
      (InpRecoveryMultMode == RM_INCREMENTAL || InpRecoveryMultMode == RM_DEFERRED_INCREMENTAL))
     {
      Log(LOG_ERROR, "Increment step < 0 - recovery lots must be non-decreasing (Guard C geometry)");
      ok = false;
     }
   if(InpEnableTrailing)
     {
      int actPts = InpBEOffsetPts + InpTrailDistPts;
      if(InpAvgTPPts > 0 && actPts >= InpAvgTPPts)
         Log(LOG_WARN, StringFormat("Trail activation (offset %d + distance %d = %d pts) sits at/beyond Avg TP target %d pts - the broker TP will fill before trailing can activate (multi-level)",
                                    InpBEOffsetPts, InpTrailDistPts, actPts, InpAvgTPPts));
      if(InpInitialTPPts > 0 && actPts >= InpInitialTPPts)
         Log(LOG_WARN, StringFormat("Trail activation (%d pts) sits at/beyond Initial TP %d pts - the broker TP will fill before trailing can activate (L1 phase)",
                                    actPts, InpInitialTPPts));
      int stopsLvl = BrokerStopsLevelPts();
      if(stopsLvl > 0 && InpTrailDistPts > 0 && InpTrailDistPts <= stopsLvl)   // b21: <= 0 is already an ERROR above, no double-report
         Log(LOG_WARN, StringFormat("Trailing Distance %d pts <= broker stops level %d pts - every trail update will defer until the distance clears", InpTrailDistPts, stopsLvl));
     }
   // b57 (E9-R6 G-1, Jeff 2026-10-30): "we should be having initial Tp set at all time ...
   // what we need is a security for Initial TP set."
   // THE CHECK BELOW WAS NOT ENOUGH, AND THE EURUSD LOG OF 2026-10-28 PROVES IT: that config
   // was InpInitialTPPts = 0 WITH InpAvgTPPts = 200, so the AND-chain below was FALSE and
   // NOTHING WAS SAID. The sequence then ran five hours on a LIVE account with an unowned
   // trader TP, which was then adopted as a fresh edit on the tick L2 opened.
   // A ZERO HERE DOES NOT MERELY TURN A TARGET OFF - IT DISABLES THE MANUAL-TP CLASSIFIER FOR
   // THE WHOLE L1 PHASE. Three consequences from one zero, none of them obvious from the
   // input's own name: ComputeTargets leaves compTP at 0 (its L1 assignment sits behind
   // if(InpInitialTPPts > 0)); DetectManualExitEdits then short-circuits on `baseTP > 0.0`
   // before examining the edit; and ReleaseManualExits returns early with nothing owned, which
   // (before b57's E-2 fix below) also skipped arming g_manualDetectSkipOnce.
   // SAY SO AT INIT. WARN not ERROR: a zero is a LEGAL configuration and failing init would
   // strand a live sequence on restart. Precedent is the trail-activation WARNs just above.
   if(InpInitialTPPts == 0)
      // b59 (E9-R7 F-1): THE b58 CONSEQUENCE LIST WAS TRUE OF b57 AND FALSE OF b59, so it is
      // replaced rather than kept. It said a hand-set TP would NOT be classified, NOT be shown
      // as [MANUAL] and NOT be released at L2. D21 (b58) made the first two false on the
      // restart path, D23 (b59) made them false on the live path, and the release was never
      // the broken part. The WARNING ITSELF STAYS: an L1 carrying no EA target is worth saying
      // out loud. WARN not ERROR - a zero is a LEGAL configuration (G-7).
      Log(LOG_WARN, StringFormat("Initial Trade Profit is 0 (OFF): an L1 trade will carry NO EA target%s. A TP set BY HAND at L1 IS adopted as yours (shown [MANUAL] on the panel) and is RELEASED to the EA at the next structural change - at L2 the computed Recovery Avg TP replaces it. Set Initial Trade Profit to a non-zero value unless you intend to run L1 with no EA target.",
                                 InpAvgTPPts > 0 ? StringFormat(" until L2, where Recovery Avg TP (%d pts) takes over", InpAvgTPPts)
                                                 : " and no Avg TP is configured either"));
   if(InpInitialTPPts == 0 && InpAvgTPPts == 0 && !InpEnableTrailing)
      Log(LOG_WARN, "No TP targets and no trailing configured: sequences will have no profit exit until changed");
   if(InpMartingaleMult < 1.0 &&
      (InpRecoveryMultMode == RM_MARTINGALE || InpRecoveryMultMode == RM_DEFERRED_MARTINGALE))
     {
      Log(LOG_ERROR, "Martingale multiplier < 1.0 - invalid configuration");
      ok = false;
     }
   if(InpDeferredStep < 1 &&
      (InpRecoveryMultMode == RM_DEFERRED_INCREMENTAL || InpRecoveryMultMode == RM_DEFERRED_MARTINGALE))
     {
      Log(LOG_ERROR, "Deferred Step < 1 - invalid configuration");
      ok = false;
     }
   if(InpRecoveryMultMode == RM_FIXED && InpFixedRecoveryLot <= 0.0)
     {
      Log(LOG_ERROR, "Fixed recovery lot <= 0 - invalid configuration");
      ok = false;
     }
   // b19 (Jeff, after Guard C fired live in S6-5): the one statically
   // knowable declining-lot config is blocked at the source. Balance-ratio
   // and Percent-Risk entry lots are click-time values - the pre-screen
   // (EntryLotRecoveryConsistent) covers those at the door.
   if(InpEnableRecovery && InpRecoveryMultMode == RM_FIXED &&
      InpMoneyMode == MM_FIXED_LOT && InpFixedRecoveryLot < InpEntryLotSize)
     {
      Log(LOG_ERROR, StringFormat("Fixed recovery lot %.2f < Entry lot %.2f - recovery lots must be non-decreasing (Guard C). Raise Fixed recovery lot or lower the entry lot.",
                                  InpFixedRecoveryLot, InpEntryLotSize));
      ok = false;
     }
   if(InpRecoveryMultMode == RM_MANUAL && !ParseManualMultipliers())
     {
      Log(LOG_ERROR, "Manual Multiplier list could not be parsed - invalid configuration");
      ok = false;
     }
   // b60 (E10 STACK-1, F-8/F-9): clamp, do not block. A bad stack size is a typo, not a
   // dangerous configuration - and clamping toward 1 is always the SAFE direction.
   g_entryStackLevels = InpEntryStackLevels;
   if(g_entryStackLevels < 1)
     {
      Log(LOG_WARN, StringFormat("Entry Stack Levels %d is below 1 - clamped to 1 (single L1 entry).", InpEntryStackLevels));
      g_entryStackLevels = 1;
     }
   else if(g_entryStackLevels > TRTM_MAX_LEVELS)
     {
      Log(LOG_WARN, StringFormat("Entry Stack Levels %d exceeds TRTM_MAX_LEVELS %d - clamped to %d. The array bound is hard; a stack cannot exceed it.",
                                 InpEntryStackLevels, TRTM_MAX_LEVELS, TRTM_MAX_LEVELS));
      g_entryStackLevels = TRTM_MAX_LEVELS;
     }
   if(g_entryStackLevels > 1)
      Log(LOG_INFO, StringFormat("Entry Stack ARMED: one BUY/SELL press will open %d levels at the entry lot, all at market (E10 S1/S2).", g_entryStackLevels));
   if(InpRecoveryMultMode == RM_MANUAL && ArraySize(g_manualMult) > 0)
     {
      string mlist = "";
      for(int i = 0; i < ArraySize(g_manualMult); i++)
         mlist += (i > 0 ? ", " : "") + DoubleToString(g_manualMult[i], 2);
      Log(LOG_INFO, StringFormat("Manual Multipliers parsed: %d entries [%s] - levels beyond entry %d clamp to the last value",
                                 ArraySize(g_manualMult), mlist, ArraySize(g_manualMult)));
     }
   if(InpRecoveryMultMode == RM_MANUAL && ArraySize(g_manualMult) > 0 && MathAbs(g_manualMult[0] - 1.0) > 0.0001)
      Log(LOG_WARN, StringFormat("Manual Multiplier first entry is %.2f (applies to L1 conceptually) - L1 lot is whatever was actually opened; recovery levels scale from it using entries 2+", g_manualMult[0]));

   // b45 (E9-R1, matrix A-6/A-7): DRAWDOWN AUTO CLOSE ARMING GUARD.
   // DELIBERATELY DOES NOT TOUCH `ok`. Setting ok = false sets g_configBlocked, which
   // is a FULL TRADING FREEZE (b17) - adoption, exits and recovery all stop. A
   // misconfigured drawdown cap must NOT freeze a live sequence that the TP/SL and
   // tier rules still protect. It refuses to ARM, loudly, and everything else runs on.
   // This is b19-consistent (notify, never auto-close on a config error) and it is the
   // same shape as D1's own both-off rationale.
   if(InpEnableDDClose)
     {
      if(InpMaxDDPercent < 0.0 || InpMaxDDUSD < 0.0)
         Log(LOG_ERROR, StringFormat("Drawdown Auto Close is ENABLED but a limit is NEGATIVE (Max DD %% = %.2f, Max DD USD = %.2f) - a negative cap is meaningless. THE DRAWDOWN CAP IS NOT ARMED. Set a positive limit.",
                                     InpMaxDDPercent, InpMaxDDUSD));
      else if(InpMaxDDPercent <= 0.0 && InpMaxDDUSD <= 0.0)
         // THE E9-R1 FAILURE ITSELF: enabled, but no limit set, so nothing can ever
         // fire. This was silent before b45 and the user believed a loss cap existed.
         // It is now the LOUDEST case in validation.
         Log(LOG_ERROR, "Drawdown Auto Close is ENABLED but BOTH limits are 0 (Max DD in % of Balance = 0, Max DD in USD = 0) - there is NO cap to enforce, so NOTHING will fire. THE DRAWDOWN CAP IS NOT ARMED. Set Max DD in % of Balance (e.g. 2) or Max DD in USD.");
      else
        {
         double capNow = EffectiveDDCap();
         double bal    = AccountInfoDouble(ACCOUNT_BALANCE);
         string which;
         if(InpMaxDDPercent > 0.0 && InpMaxDDUSD > 0.0)
            which = StringFormat("percent limit $%.2f (%.2f%% of balance %.2f) vs USD limit $%.2f -> the LOWER (tighter) wins",
                                 bal * InpMaxDDPercent / 100.0, InpMaxDDPercent, bal, InpMaxDDUSD);
         else if(InpMaxDDPercent > 0.0)
            which = StringFormat("percent limit only: %.2f%% of balance %.2f", InpMaxDDPercent, bal);
         else
            which = "USD limit only";
         Log(LOG_INFO, StringFormat("Drawdown Auto Close ARMED: effective cap $%.2f (%s). Enforced as a BOUNDARY SL every position adopts (broker-held, so it fires even if MT5 is closed). Stop Loss (points) concedes to this boundary while enabled.",
                                    capNow, which));
        }
     }
   return ok;
  }

//+------------------------------------------------------------------+
//| SINGLE-INSTANCE GUARD (+ b22 heartbeat)                          |
//| b22: chart-exists is no longer proof of life. The owner stamps   |
//| _HB every 10s from OnTimer; an acquirer refuses only while the   |
//| stamp is fresh (<60s). Dead stamp + living chart = takeover      |
//| (chart-alive/EA-dead hole; kill tests 2026-07-16 proved flushed  |
//| locks survive TerminateProcess, so this shape was permanent).    |
//| One TRTM per symbol per terminal. Uses terminal global variables |
//| as a lock; cleared on deinit.                                    |
//| Storage (b6 fix): ChartID() is a 64-bit long (observed ~1.3e17), |
//| but terminal globals hold DOUBLES (53-bit mantissa). Storing the |
//| raw ID rounds it (granularity 16 at that magnitude), so the      |
//| owner failed to recognize its OWN lock: release silently skipped |
//| on param-change deinit, then re-init refused itself (orphaned    |
//| lock, found live on XAUUSD.s 2026-07-13). Fix: store the ID as   |
//| two 32-bit halves - each < 2^32 is exactly representable, so     |
//| round-trip is identity. Lock SEMANTICS are unchanged.            |
//+------------------------------------------------------------------+
string LockName()   { return TRTM_TAG + "_LOCK_" + g_symbolNorm; }        // legacy single-double format (pre-b6)
string LockNameHi() { return TRTM_TAG + "_LOCK_" + g_symbolNorm + "_HI"; }
string LockNameLo() { return TRTM_TAG + "_LOCK_" + g_symbolNorm + "_LO"; }
string LockNameHb() { return TRTM_TAG + "_LOCK_" + g_symbolNorm + "_HB"; }   // b22: heartbeat stamp (TimeLocal epoch)

// b22: heartbeat age in seconds. Returns -1 when the stamp is absent
// (legacy pre-b22 lock). A FUTURE stamp (clock edit/skew) reports age 0 =
// fresh: the anomaly is the acquirer's to WARN about, never a takeover
// license (matrix A7).
long LockHbAge()
  {
   if(!GlobalVariableCheck(LockNameHb()))
      return -1;
   long stamp = (long)GlobalVariableGet(LockNameHb());
   long age   = (long)TimeLocal() - stamp;
   return age < 0 ? 0 : age;
  }

bool LockHbFuture()
  {
   return GlobalVariableCheck(LockNameHb()) &&
          (long)GlobalVariableGet(LockNameHb()) > (long)TimeLocal();
  }

void LockHbWrite()
  {
   GlobalVariableSet(LockNameHb(), (double)(long)TimeLocal());
   GlobalVariablesFlush();   // same crash-survival contract as the lock itself (b7)
  }

// Reads the stored owner chart ID from the HI/LO pair. Returns false if
// the pair is absent/incomplete (no lock).
bool LockOwner(long &owner)
  {
   if(!GlobalVariableCheck(LockNameHi()) || !GlobalVariableCheck(LockNameLo()))
      return false;
   long hi = (long)GlobalVariableGet(LockNameHi());
   long lo = (long)GlobalVariableGet(LockNameLo());
   owner = (hi << 32) | (lo & 0xFFFFFFFF);
   return true;
  }

void LockWrite(const long chartId)
  {
   GlobalVariableSet(LockNameHi(), (double)((chartId >> 32) & 0xFFFFFFFF));
   GlobalVariableSet(LockNameLo(), (double)(chartId & 0xFFFFFFFF));
   GlobalVariableSet(LockNameHb(), (double)(long)TimeLocal());   // b22: heartbeat starts with the lock
   // b7: terminal globals live in memory and are only persisted to
   // gvariables.dat on graceful shutdown - a killed terminal loses them,
   // silently voiding the lock across crashes (verified live: kill test
   // 2026-07-13 showed a fresh acquire, no surviving lock). Flush makes
   // crash-recovery behavior deterministic.
   GlobalVariablesFlush();
  }

void LockDelete()
  {
   GlobalVariableDel(LockNameHi());
   GlobalVariableDel(LockNameLo());
   GlobalVariableDel(LockNameHb());   // b22: heartbeat dies with the lock
   GlobalVariablesFlush();   // b7: persist the release too - a crash after
                             // a graceful release must not resurrect the lock
  }

bool AcquireInstanceLock()
  {
   // Legacy-format cleanup (pre-b6 single double): unreadable reliably by
   // design of the bug it carried - remove it so it can never orphan again.
   if(GlobalVariableCheck(LockName()))
     {
      GlobalVariableDel(LockName());
      Log(LOG_INFO, "Legacy single-format instance lock found and removed (pre-b6) - superseded by HI/LO pair");
     }
   long owner = 0;
   if(LockOwner(owner))
     {
      if(owner != ChartID() && ChartGetInteger(owner, CHART_WINDOW_HANDLE, 0) != 0)
        {
         // b22 decision table: chart exists is no longer proof of life -
         // the heartbeat is (chart-alive/EA-dead hole, Stage 7 kill tests).
         long hbAge = LockHbAge();
         if(hbAge < 0)
           {
            // A6: legacy pre-b22 lock, no heartbeat. Conservative: the one
            // case we must never create is two live managers.
            Log(LOG_ERROR, StringFormat("Another TRTM holds a LEGACY lock (pre-b22, no heartbeat) for %s on chart %I64d - refusing. If that instance is dead: re-attach on its chart, or delete the TRTM_LOCK_%s globals (F3).",
                                        g_symbolNorm, owner, g_symbolNorm));
            return false;
           }
         if(hbAge < LOCK_HB_STALE_SEC)
           {
            // A4: owner alive. A7: a future stamp reads as age 0 - refuse,
            // but say the clock looks wrong.
            Log(LOG_ERROR, StringFormat("Another TRTM instance already manages %s on chart %I64d (heartbeat %ds ago%s) - refusing to run (one manager per symbol)",
                                        g_symbolNorm, owner, (int)hbAge,
                                        LockHbFuture() ? ", stamp is in the FUTURE - check terminal clock" : ""));
            return false;
           }
         // A5: chart survived but the EA is dead - take over.
         Log(LOG_WARN, StringFormat("Instance lock heartbeat dead for %ds (threshold %ds) on chart %I64d - owner presumed dead, taking over", (int)hbAge, LOCK_HB_STALE_SEC, owner));
        }
      else if(owner != ChartID())
         Log(LOG_WARN, "Stale instance lock found (previous chart gone) - taking over");
      else
         Log(LOG_INFO, "Instance lock re-asserted (own chart - recovery after an unclean shutdown that left this chart's own lock behind; a clean re-init releases the lock first, so it cannot reach this branch)");
     }
   else
      Log(LOG_INFO, "Instance lock acquired (no existing lock)");   // b8: this path was
                     // silent, which made two kill-test outcomes ambiguous - every
                     // acquire branch now announces itself
   LockWrite(ChartID());
   return true;
  }

void ReleaseInstanceLock()
  {
   long owner = 0;
   if(!LockOwner(owner))
      return;   // no lock present - nothing to release
   if(owner != ChartID())
     {
      // Not ours: leave it, but say so (b6 - the b5 version skipped this
      // silently, which is how the orphaned lock went unnoticed).
      Log(LOG_WARN, StringFormat("Release: lock exists but not owned by this chart (owner %I64d) - leaving in place", owner));
      return;
     }
   LockDelete();
  }

//+------------------------------------------------------------------+
//| LIFECYCLE                                                        |
//+------------------------------------------------------------------+
int OnInit()
  {
   g_configBlocked = false;   // b17: globals survive param-change re-init - reset explicitly
   g_cfgReason     = "";
   g_symbolNorm = NormalizeSymbol(_Symbol);
   g_magic      = (InpMagicNumber > 0) ? InpMagicNumber : DeriveMagic(g_symbolNorm);
   g_stateFile  = TRTM_DIR_BASE + "state_" + g_symbolNorm + "_" + (string)g_magic + ".json";
   g_nudgePts   = (int)MathMax(1, InpTesterNudgePts);   // [TESTER] pending nudge step, clamped >=1 (N1-5)

   Log(LOG_INFO, StringFormat("=== TRTM %s init === symbol=%s (raw %s) magic=%d stateFile=%s",
                              TRTM_BUILD, g_symbolNorm, _Symbol, (int)g_magic, g_stateFile));

   if(!AcquireInstanceLock())
      return INIT_FAILED;
   g_fileLogEnabled = true;   // file logging is a privilege of the lock owner

   g_cfgCapture = true;
   bool cfgOK = ValidateInputs();
   g_cfgCapture = false;
   if(!cfgOK)
     {
      // b17 (Jeff, S6-1): stay attached, freeze everything, show the reason.
      g_configBlocked = true;
      Log(LOG_ERROR, "Input validation FAILED - CONFIG-BLOCKED: all trading frozen, buttons gray. Fix inputs (F7); reason on the dashboard warning row.");
      int liveN = 0;
      for(int i = 0; i < PositionsTotal(); i++)
        {
         ulong t = PositionGetTicket(i);
         if(t == 0) continue;
         if(PositionGetInteger(POSITION_MAGIC) == g_magic && PositionGetString(POSITION_SYMBOL) == _Symbol)
            liveN++;
        }
      if(liveN > 0)
        {
         Log(LOG_WARN, StringFormat("%d live position(s) with this magic are NOT being managed while config-blocked - no exits, no recovery, no adoption", liveN));
         NotifyMobile(StringFormat("CONFIG-BLOCKED with %d live position(s) UNMANAGED - no exits enforced. Fix the EA inputs.", liveN));   // b19
        }
      PanelCreate();
      EventSetMillisecondTimer(500);
      LogBrokerExitGeometry();   // b27: guidance is useful even while blocked
   Log(LOG_INFO, "Init complete - " + TRTM_BUILD + " CONFIG-BLOCKED (trading frozen)");
      LogTesterModeOnce();   // Stage 9: announce polling channel even while blocked (M3-1)
      return INIT_SUCCEEDED;
     }

   if(InpRunSelfTest && !RunStateSelfTest())
     {
      Log(LOG_ERROR, "Self-test failed - state persistence is broken on this terminal. EA will not run.");
      ReleaseInstanceLock();
      return INIT_FAILED;
     }

   Reconcile();

   // Stage 5: entry buttons are hard-disabled under Percentage Risk with
   // SL = 0 (locked rule; init already WARNed in ValidateInputs). Mobile
   // adoption stays possible - only the buttons are affected.
   g_entryEnabled = !(InpMoneyMode == MM_PERCENT_RISK && InpStopLossPts <= 0);

   PanelCreate();   // Stage 5: panel + dashboard (rebuilt fresh every init)

   // 500ms timer: dashboard refresh + confirm-window maintenance.
   EventSetMillisecondTimer(500);
   LogBrokerExitGeometry();   // b27: broker stops-level guidance for BE/trail config
   // b45 (E9-R1 E-1/E-2/E-3): re-derive across a restart. Runs AFTER Reconcile, so
   // the reloaded sequence is known and adopted L1s are already tracked. The boundary
   // is DERIVED-ONLY (never persisted, resolved at seal), so this is where a restart
   // recovers it - and the broker-held SLs protected the legs the whole time the EA
   // was down, which is the D2 advantage over an EA-side market close.
   AnnounceDDBoundary("init (restart re-derive)");
   // b51 (E9-R1 C-9): the OPPOSITE branch of the line above. AnnounceDDBoundary speaks when the
   // cap is ARMED; this speaks when it is NOT and the EA's own boundary stops are still sitting
   // on live positions. Same structural slot, deliberately adjacent, so the two cases are read
   // together. Exactly one of them can produce output on any given init.
   AnnounceOrphanedDDStops();
   Log(LOG_INFO, "Init complete - " + TRTM_BUILD + (InpEnableRecovery
                  ? " (adoption, exits, recovery active)"
                  : " (adoption, exits active - recovery DISABLED)"));
   LogTesterModeOnce();   // Stage 9: announce tester polling channel (M2-1)
   return INIT_SUCCEEDED;
  }

void OnDeinit(const int reason)
  {
   EventKillTimer();
   PanelDestroy();   // Stage 5 / X1-X3: all TRTM_ objects removed; arm and
                     // placement-line state die with the instance (never persisted)
   g_pendDir  = 0;
   g_armState = ARM_NONE;
   if(g_state.levelCount > 0)
      StateSave(g_state);
   Log(LOG_INFO, StringFormat("Deinit (reason %d) - state %s", reason,
                              g_state.levelCount > 0 ? "saved (sequence alive)" : "clean (flat)"));
   ReleaseInstanceLock();
   if(g_logHandle != INVALID_HANDLE)
     {
      FileClose(g_logHandle);
      g_logHandle = INVALID_HANDLE;
     }
  }

//+------------------------------------------------------------------+
//| Stage 9 Step 1: tester interactive mode (D2/D3)                   |
//| MT5 visual tester delivers NO chart events (build 5833). The only |
//| input channel is polling OBJ_BUTTON OBJPROP_STATE. Gated on       |
//| MQL_TESTER so it is unreachable on live/demo charts (matrix M1).  |
//+------------------------------------------------------------------+
void LogTesterModeOnce()
  {
   if(!MQLInfoInteger(MQL_TESTER))
      return;
   if(AlreadyLogged("testermode"))
      return;
   Log(LOG_INFO, StringFormat("[TESTER] Interactive mode active - OnTick polling 12 panel "
                 "buttons (chart events do not fire in tester, build-confirmed). "
                 "Pending nudge step = %d pts (+/- buttons on the CONFIRM row)", g_nudgePts));
  }

void PollTesterButtons()
  {
   // D2: poll every tick (no throttle). Button STATE latches true on click
   // until HandlePanelClick un-presses it, so a fast click is not lost.
   // Two buttons latched in one tick dispatch in array order (matrix M2-5).
   static const string btns[12] =
     {
      PNL + "B_BUY",  PNL + "B_SELL",  PNL + "B_CLOSE",
      PNL + "B_PBUY", PNL + "B_PSELL", PNL + "B_PCONF",
      PNL + "B_PCXL", PNL + "B_CXLP",  PNL + "B_BE", PNL + "B_TRAIL",
      PNL + "B_PUP",  PNL + "B_PDN"    // [TESTER] Stage 9 Step 2 (appended last; up before dn = M2-5/N1-4 order)
     };
   for(int i = 0; i < ArraySize(btns); i++)
     {
      if(ObjectFind(0, btns[i]) < 0)
         continue;
      if(ObjectGetInteger(0, btns[i], OBJPROP_STATE))
        {
         // D3: mark the dispatch boundary only; HandlePanelClick's
         // downstream logs stay byte-identical to the live event path.
         Log(LOG_INFO, "[TESTER] Panel click via poll: " + btns[i] +
                       " (event channel inactive)");
         HandlePanelClick(btns[i]);   // un-presses + refreshes internally
        }
     }
  }

void OnTick()
  {
   // Stage 9 Step 1: tester input channel. MUST run BEFORE the config-
   // blocked return so a click under config-block still reaches
   // HandlePanelClick, whose own guard logs the refusal (matrix M3-1).
   if(MQLInfoInteger(MQL_TESTER))
      PollTesterButtons();
   if(g_configBlocked)
      return;   // b17: config-blocked = full trading freeze (adoption, exits, recovery)
   if(g_state.levelCount == 0)
     {
      CheckOwnPendingFillWhenFlat();   // Stage 5 / P5: our pending filled (or a
                                       // send survived a crash) -> register as L1
      if(g_state.levelCount == 0)
         TryAdopt();                   // Stage 2: flat -> look for a tagged L1
     }
   if(g_state.levelCount > 0)
     {
      CheckSequenceLiveness();  // Stage 2: tracked tickets still alive?
      if(g_state.levelCount > 0)
        {
         PruneUnmanaged();      // b60 (E10 A-13): drop CONFIRMED-closed unmanaged tickets
                                //   BEFORE the scanner runs, so a reopened ticket id cannot
                                //   inherit a dead verdict. Uses TicketConfirmedClosed, never
                                //   a bare absence test (E9-Q2).
         WatchDuplicateTags();  // Stage 2b2 / b60 E10: warn on duplicate L1 tags, and absorb
                                //   or permanently tag magic-0 manual trades (MMT-2)
         WatchUntrackedLevels();// b39: adopt our own untracked tagged levels (async
                                //   fill, or a crash between send and register). Placed
                                //   BEFORE EnforceExits so a position adopted this tick
                                //   is dressed with TP/SL on this SAME tick (W-2).
         EnforceExits();        // Stage 3: TP/SL placement + policy-A enforcement
         if(EvaluateBasketClose()) // E4/E5/E6: basket close (Tier 2 percent, then
            return;             //   Tier 1 points, then Tier 3 partial slice;
                                //   tick-based). On a FIRE, defer recovery to next
                                //   tick so the prune + SL re-anchor settle
                                //   atomically first (H-5/H-6); next tick resumes.
         EvaluateRecovery();    // Stage 4: interval tracking + recovery entries
        }
     }
  }

void OnTimer()
  {
   // b22 (B1-B3): heartbeat refresh - silent, every LOCK_HB_REFRESH_SEC.
   // Runs while CONFIG-BLOCKED too: blocked is not dead, and this instance
   // still owns the lock. Timer is terminal-driven, so weekends keep beating.
   static long s_lastHb = 0;
   long nowL = (long)TimeLocal();
   if(nowL - s_lastHb >= LOCK_HB_REFRESH_SEC)
     {
      s_lastHb = nowL;
      LockHbWrite();
     }
   NotifyFlush();   // b21: pushes queued during OnInit deliver from here
   // Stage 5: confirm-window expiry/invalidation first, then the dashboard
   // (so an expired arm never renders one more stale frame).
   ArmMaintain();
   PanelRefresh();
  }

void OnChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam)
  {
   if(id == CHARTEVENT_OBJECT_CLICK && StringFind(sparam, PNL) == 0)
      HandlePanelClick(sparam);
  }

void OnTradeTransaction(const MqlTradeTransaction &trans,
                        const MqlTradeRequest &request,
                        const MqlTradeResult &result)
  {
   // Stage 3+: detect fills/closes affecting our magic, trigger
   // recompute + StateSave on every transition.
  }
//+------------------------------------------------------------------+