/*
 * Sources/MoE/m8_language_game_abi.h
 * SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
 * Mandatory Bounded Language-Game & GAMP 5 Requirements Traceability Contract ABI
 * Law: Every app running on Affine OS (Linux, Android Phone, Tablet, Headless) MUST have
 *      a closed, finite, 100%-tested M8 language-game specification (FP_OPCODES == 0).
 */
#ifndef M8_LANGUAGE_GAME_ABI_H
#define M8_LANGUAGE_GAME_ABI_H

#include <stdint.h>

#define M8_LG_SPEC_MAGIC              0x4D384C4753504543ULL /* "M8LGSPEC" */
#define M8_LG_MAX_MOVES               64

#define TRAP_UNBOUNDED_LANGUAGE_GAME  (-33301)
#define TRAP_GAMP5_RTM_GAP            (-33302)
#define TRAP_PQ_WORKFLOW_FAIL         (-33303)

typedef enum {
    LG_CAT_AFFINE_NATIVE_GAMP5 = 1, /* Created by Affine.Earth: 100% closed-world state machine */
    LG_CAT_UPSTREAM_HARVESTED  = 2  /* Public third-party app: harvested from man/wiki/hotkeys  */
} m8_lg_origin_t;

typedef enum {
    LG_CHECK_POSITIVE_TRANSITION = 1, /* OQ: Move MUST produce distinct causal state delta      */
    LG_CHECK_IDEMPOTENT_BOUNDARY = 2, /* OQ Challenge: Invalid/out-of-bounds move safely no-ops */
    LG_CHECK_MODAL_RECOVERY      = 3  /* OQ Escape: Esc / Back returns cleanly to root state    */
} m8_lg_check_kind_t;

typedef struct {
    char     req_id[20];          /* e.g. "URS-OTTD-004" or "URS-VAULT-001" */
    char     doc_citation[64];    /* e.g. "wiki.openttd.org/Manual/Hotkeys#Rail" or "man:1" */
    char     move_name[36];       /* Human & Cobot MoE semantic move identifier */
    char     desktop_stimulus[48];/* Wayland wlrctl / uinput key or pointer chord */
    char     android_stimulus[48];/* Android uinput / input tap/keyevent/swipe */
    int32_t  check_kind;          /* m8_lg_check_kind_t */
    int64_t  max_p99_flicks;      /* 705,600,000 Hz Flicks SLA ceiling */
} m8_lg_rule_t;

typedef struct {
    uint64_t     magic;
    char         app_slug[32];
    char         display_label[32];   /* Mandatory non-empty UI caption (-33296) */
    char         expert_seat[48];     /* Cobot MoE (:8089) specialist routing role */
    char         app_version[24];
    int32_t      origin;              /* m8_lg_origin_t */
    int32_t      rule_count;          /* Must cover 100% of exposed controls/modes */
    uint64_t     doc_corpus_amb64;    /* Content hash of harvested public docs / URS */
    m8_lg_rule_t rules[M8_LG_MAX_MOVES];
} m8_lg_contract_t;

/* Macro required inside every Affine-created application binary */
#define AFFINE_DECLARE_BOUNDED_LANGUAGE_GAME(var_name) \
    const m8_lg_contract_t var_name __attribute__((used, retain, section(".m8_lg_spec")))

#endif /* M8_LANGUAGE_GAME_ABI_H */
