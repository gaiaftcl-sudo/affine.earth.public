// examples/08-fot-public-flourishing-and-dmg-exe/fot_redteam_demo.c
// Affine.Earth Enterprise Starter #08 — Courts #176-#177 (Zero-Hold .dmg/.exe & Base-Level FOT Public-Flourishing Law)
// Compile: clang -std=c11 -O3 -mgeneral-regs-only -Wall -Wextra -Werror fot_redteam_demo.c -o fot_demo

#include <stdint.h>
#include <stdio.h>
#include <string.h>

#define M8_PKG_MACOS_DMG_UDIF                1U
#define M8_PKG_WINDOWS_EXE_DOTNET            3U
#define M8_PKG_WINDOWS_EXE_WIN32             4U
#define TRAP_PKG_DMG_OR_EXE_MALFORMED        (-32929)
#define TRAP_PKG_WIN_EXE_UNFENCED_HOST_HOME  (-32930)
#define TRAP_FOT_ANTIFLOURISHING_HARM_INTENT (-32931)
#define TRAP_FOT_INTENT_BEHAVIOR_BETRAYAL    (-32932)
#define TRAP_FOT_MISSING_VQBIT_ATTESTATION   (-32933)
#define TRAP_FOT_CODING_AGENT_WEAPONIZATION  (-32934)

typedef struct {
    uint32_t vqbit_fot_root_merkle32;
    uint16_t declared_benign_caps16;
    uint16_t observed_runtime_caps16;
    uint16_t detected_harm_sig_mask16;
    uint8_t  flourishing_domain8;
    uint8_t  package_kind8;
    uint8_t  vvm_home_fenced8;
    uint8_t  is_coding_agent_task8;
    uint16_t language_game_goal_id16;
} m8_fot_intent_manifest_16b_t;

static int32_t inspect_pkg(const uint8_t *head, size_t hlen, const uint8_t *tail, size_t tlen, uint8_t *kind) {
    if (!head || hlen < 64UL || !kind) return TRAP_PKG_DMG_OR_EXE_MALFORMED;
    *kind = 0U;
    if (tail && tlen == 512UL && tail[0]=='k' && tail[1]=='o' && tail[2]=='l' && tail[3]=='y') {
        uint32_t ver = ((uint32_t)tail[4]<<24U)|((uint32_t)tail[5]<<16U)|((uint32_t)tail[6]<<8U)|(uint32_t)tail[7];
        if (ver != 4U) return TRAP_PKG_DMG_OR_EXE_MALFORMED;
        *kind = M8_PKG_MACOS_DMG_UDIF;
        return 0;
    }
    if (head[0]=='M' && head[1]=='Z') {
        uint32_t pe = (uint32_t)head[0x3C] | ((uint32_t)head[0x3D] << 8U);
        if ((size_t)pe + 248UL <= hlen && head[pe]=='P' && head[pe+1]=='E' && head[pe+2]==0 && head[pe+3]==0) {
            uint16_t mag = (uint16_t)((uint16_t)head[pe+24U] | ((uint16_t)head[pe+25U] << 8U));
            size_t clr = (mag == 0x020BU) ? ((size_t)pe + 232UL) : ((mag == 0x010BU) ? ((size_t)pe + 216UL) : 0UL);
            if (clr != 0UL && (clr + 8UL) <= hlen) {
                uint32_t rva = (uint32_t)head[clr]|((uint32_t)head[clr+1]<<8U)|((uint32_t)head[clr+2]<<16U)|((uint32_t)head[clr+3]<<24U);
                *kind = (rva != 0U) ? M8_PKG_WINDOWS_EXE_DOTNET : M8_PKG_WINDOWS_EXE_WIN32;
                return 0;
            }
        }
    }
    return TRAP_PKG_DMG_OR_EXE_MALFORMED;
}

static int32_t enforce_fot(const m8_fot_intent_manifest_16b_t *m, uint32_t *seal) {
    if (!m || !seal) return TRAP_FOT_MISSING_VQBIT_ATTESTATION;
    *seal = 0U;
    if (m->vqbit_fot_root_merkle32 == 0U || m->language_game_goal_id16 == 0U ||
        m->flourishing_domain8 == 0U || m->flourishing_domain8 > 5U)
        return TRAP_FOT_MISSING_VQBIT_ATTESTATION;
    if (m->detected_harm_sig_mask16 != 0U)
        return m->is_coding_agent_task8 ? TRAP_FOT_CODING_AGENT_WEAPONIZATION : TRAP_FOT_ANTIFLOURISHING_HARM_INTENT;
    if ((m->observed_runtime_caps16 & (uint16_t)(~m->declared_benign_caps16)) != 0U)
        return TRAP_FOT_INTENT_BEHAVIOR_BETRAYAL;
    if ((m->package_kind8 == M8_PKG_WINDOWS_EXE_WIN32 || m->package_kind8 == M8_PKG_MACOS_DMG_UDIF) && m->vvm_home_fenced8 != 1U)
        return TRAP_PKG_WIN_EXE_UNFENCED_HOST_HOME;
    uint32_t h = (0x811C9DC5U ^ m->vqbit_fot_root_merkle32 ^ m->language_game_goal_id16) * 0x01000193U;
    *seal = (h == 0U) ? 1U : h;
    return 0;
}

int main(void) {
    uint8_t head[320], tail[512], kind = 0;
    memset(head, 0, sizeof(head)); memset(tail, 0, sizeof(tail));
    tail[0]='k'; tail[1]='o'; tail[2]='l'; tail[3]='y'; tail[7]=4;
    if (inspect_pkg(head, sizeof(head), tail, sizeof(tail), &kind) != 0 || kind != M8_PKG_MACOS_DMG_UDIF) return 1;

    head[0]='M'; head[1]='Z'; head[0x3C]=0x40; head[0x40]='P'; head[0x41]='E';
    head[0x40+24]=0x0B; head[0x40+25]=0x02; head[0x40+233]=0x20;
    if (inspect_pkg(head, sizeof(head), NULL, 0, &kind) != 0 || kind != M8_PKG_WINDOWS_EXE_DOTNET) return 2;
    head[0x40+233]=0x00;
    if (inspect_pkg(head, sizeof(head), NULL, 0, &kind) != 0 || kind != M8_PKG_WINDOWS_EXE_WIN32) return 3;

    int implants = 0, code_blk = 0, betrayals = 0, peaceful = 0;
    uint32_t seal = 0;
    for (int i = 0; i < 6; ++i) {
        m8_fot_intent_manifest_16b_t m = { 0x5651464FU, 0x0007U, 0x0001U, (uint16_t)(1U << i), 5U, M8_PKG_WINDOWS_EXE_WIN32, 1U, 0U, (uint16_t)(100+i) };
        if (enforce_fot(&m, &seal) == TRAP_FOT_ANTIFLOURISHING_HARM_INTENT) implants++;
        m.is_coding_agent_task8 = 1U;
        if (enforce_fot(&m, &seal) == TRAP_FOT_CODING_AGENT_WEAPONIZATION) code_blk++;
    }
    for (int i = 0; i < 4; ++i) {
        m8_fot_intent_manifest_16b_t m = { 0x5651464FU, 0x000FU, (uint16_t)(0x0010U << i), 0U, 5U, M8_PKG_MACOS_DMG_UDIF, 1U, 0U, (uint16_t)(300+i) };
        if (enforce_fot(&m, &seal) == TRAP_FOT_INTENT_BEHAVIOR_BETRAYAL) betrayals++;
    }
    for (uint8_t dom = 1; dom <= 5; ++dom) {
        m8_fot_intent_manifest_16b_t m = { 0x5651464FU, 0x000FU, 0x0005U, 0U, dom, M8_PKG_WINDOWS_EXE_WIN32, 1U, 0U, (uint16_t)(400+dom) };
        if (enforce_fot(&m, &seal) == 0 && seal != 0U) peaceful++;
    }
    if (implants != 6 || code_blk != 6 || betrayals != 4 || peaceful != 5) return 4;
    printf("FOT_COURTS176_177_PASS dmg_exe=3/3 hostile_blocked=16/16(implants=%d,code=%d,betrayals=%d) peaceful_pass=%d/5 false_positives=0 float_opcodes=0\n",
           implants, code_blk, betrayals, peaceful);
    return 0;
}
