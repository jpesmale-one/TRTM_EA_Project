# baselines/

Byte-identical copies of every SEALED build of record, kept so any later work
can be rolled back without relying on git alone.

A file lands here ONLY when a build has passed Gate 6 and the user has sealed
it in words. A build that merely compiles does not belong here.

## Contents

| File | Build | sha256 (first 16) | Lines | Sealed |
|---|---|---|---|---|
| `TRTM_b59_5bda2d2f298801cd.mq5` | b59 | `5bda2d2f298801cd` | 6372 | 2026-12-02, E9-R7 31/31 |

## TWO SHAs PER BUILD. KNOW WHICH ONE YOU ARE QUOTING.

An .mq5 file has a different sha256 in the working tree than as a git blob,
because git stores it LF-normalized while the working tree is CRLF:

    b59 working tree (CRLF, 6372 CRs) : 5bda2d2f298801cd   <- MT5 compiles THIS
    b59 git blob     (LF,   0 CRs)    : a91f1077491a455d

THE SEALED FINGERPRINT IS THE CRLF ONE. It is what the EA reports at init and
what every seal record names. `git show <ref>:src/TRTM.mq5 | sha256sum` pipes
the raw blob and therefore prints the LF sha - that mismatch is NOT corruption.

Both rollback routes below yield the CRLF form, because .gitattributes pins
`*.mq5 text eol=crlf`. Verified 2026-12-04: a checkout of `sealed-b59` into a
scratch work-tree is byte-identical (`cmp`) to the baseline file here.
IF .gitattributes EVER LOSES THAT LINE, the git route starts emitting LF and
silently stops matching the sealed sha. The file copy route does not depend on
it - that is why this directory exists alongside the tag.

## Verify a baseline still matches its name

    sha256sum baselines/TRTM_b59_5bda2d2f298801cd.mq5 | cut -c1-16
    # must print 5bda2d2f298801cd

    wc -l < baselines/TRTM_b59_5bda2d2f298801cd.mq5
    # must print 6372

## Roll back

Two independent routes. Use the file copy if git history is in doubt.

### 1. From this directory (no git needed)

    cp baselines/TRTM_b59_5bda2d2f298801cd.mq5 src/TRTM.mq5
    sha256sum src/TRTM.mq5 | cut -c1-16      # expect 5bda2d2f298801cd

### 2. From the git tag

    git checkout sealed-b59 -- src/TRTM.mq5
    sha256sum src/TRTM.mq5 | cut -c1-16      # expect 5bda2d2f298801cd

Then DEPLOY IS MANUAL: the user copies src/TRTM.mq5 into the MT5 tree and
recompiles. Nothing here touches the MT5 tree.

## After any rollback

Re-verify repo == live runtime before trusting a run: the EA logs its own
source sha at init. Repo sha and runtime sha must agree, or the thing being
tested is not the thing in the repo.
