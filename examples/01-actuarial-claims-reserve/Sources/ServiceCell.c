/* Pure Integer FIPS 180-4 256-Bit SHA256Exact Chained Non-Repudiation Audit (0 floats, 0 OpenSSL) */
#include <stdint.h>
#include <stdio.h>

static const uint32_t M8_K256[64] = {
    0x428a2f98U,0x71374491U,0xb5c0fbcfU,0xe9b5dba5U,0x3956c25bU,0x59f111f1U,0x923f82a4U,0xab1c5ed5U,
    0xd807aa98U,0x12835b01U,0x243185beU,0x550c7dc3U,0x72be5d74U,0x80deb1feU,0x9bdc06a7U,0xc19bf174U,
    0xe49b69c1U,0xefbe4786U,0x0fc19dc6U,0x240ca1ccU,0x2de92c6fU,0x4a7484aaU,0x5cb0a9dcU,0x76f988daU,
    0x983e5152U,0xa831c66dU,0xb00327c8U,0xbf597fc7U,0xc6e00bf3U,0xd5a79147U,0x06ca6351U,0x14292967U,
    0x27b70a85U,0x2e1b2138U,0x4d2c6dfcU,0x53380d13U,0x650a7354U,0x766a0abbU,0x81c2c92eU,0x92722c85U,
    0xa2bfe8a1U,0xa81a664bU,0xc24b8b70U,0xc76c51a3U,0xd192e819U,0xd6990624U,0xf40e3585U,0x106aa070U,
    0x19a4c116U,0x1e376c08U,0x2748774cU,0x34b0bcb5U,0x391c0cb3U,0x4ed8aa4aU,0x5b9cca4fU,0x682e6ff3U,
    0x748f82eeU,0x78a5636fU,0x84c87814U,0x8cc70208U,0x90befffaU,0xa4506cebU,0xbef9a3f7U,0xc67178f2U
};
static inline uint32_t m8_rotr(uint32_t x, uint32_t n) { return (x >> n) | (x << (32U - n)); }
static void m8_sha256_compress(uint32_t st[8], const uint8_t blk[64]) {
    uint32_t w[64];
    for (int i = 0; i < 16; ++i)
        w[i] = ((uint32_t)blk[i*4]<<24)|((uint32_t)blk[i*4+1]<<16)|((uint32_t)blk[i*4+2]<<8)|blk[i*4+3];
    for (int i = 16; i < 64; ++i) {
        uint32_t s0 = m8_rotr(w[i-15],7)^m8_rotr(w[i-15],18)^(w[i-15]>>3);
        uint32_t s1 = m8_rotr(w[i-2],17)^m8_rotr(w[i-2],19)^(w[i-2]>>10);
        w[i] = w[i-16] + s0 + w[i-7] + s1;
    }
    uint32_t a=st[0],b=st[1],c=st[2],d=st[3],e=st[4],f=st[5],g=st[6],h=st[7];
    for (int i = 0; i < 64; ++i) {
        uint32_t S1 = m8_rotr(e,6)^m8_rotr(e,11)^m8_rotr(e,25);
        uint32_t ch = (e&f)^((~e)&g);
        uint32_t t1 = h + S1 + ch + M8_K256[i] + w[i];
        uint32_t S0 = m8_rotr(a,2)^m8_rotr(a,13)^m8_rotr(a,22);
        uint32_t maj = (a&b)^(a&c)^(b&c);
        uint32_t t2 = S0 + maj;
        h=g; g=f; f=e; e=d+t1; d=c; c=b; b=a; a=t1+t2;
    }
    st[0]+=a; st[1]+=b; st[2]+=c; st[3]+=d; st[4]+=e; st[5]+=f; st[6]+=g; st[7]+=h;
}
static void m8_sha256_chain_64b(const uint8_t prev32[32], uint64_t flicks, uint32_t seq, uint32_t in_a, uint32_t out_val, uint32_t rule_id, uint8_t out32[32]) {
    uint32_t st[8] = {0x6a09e667U,0xbb67ae85U,0x3c6ef372U,0xa54ff53aU,0x510e527fU,0x9b05688cU,0x1f83d9abU,0x5be0cd19U};
    uint8_t b0[64], b1[64];
    for (int i=0;i<32;++i) b0[i] = prev32[i];
    for (int i=0;i<8;++i)  b0[32+i] = (uint8_t)(flicks >> (56 - i*8));
    uint32_t flds[6] = {seq, in_a, out_val, rule_id, 0x41464659U, 0x00000155U};
    for (int j=0;j<6;++j) { b0[40+j*4]=(uint8_t)(flds[j]>>24); b0[41+j*4]=(uint8_t)(flds[j]>>16); b0[42+j*4]=(uint8_t)(flds[j]>>8); b0[43+j*4]=(uint8_t)flds[j]; }
    m8_sha256_compress(st, b0);
    for (int i=0;i<64;++i) b1[i]=0U;
    b1[0] = 0x80U; b1[62] = 0x02U; b1[63] = 0x00U; /* 64 bytes = 512 bits exact */
    m8_sha256_compress(st, b1);
    for (int i=0;i<8;++i) { out32[i*4]=(uint8_t)(st[i]>>24); out32[i*4+1]=(uint8_t)(st[i]>>16); out32[i*4+2]=(uint8_t)(st[i]>>8); out32[i*4+3]=(uint8_t)st[i]; }
}

uint32_t affy_eval_turn(uint32_t seq, uint32_t exposure_cents, uint16_t hazard_bps, int16_t surge_cm, const uint8_t prev32[32], uint8_t out_sha256[32]) {
    uint64_t clamped = (hazard_bps > 10000U) ? 10000ULL : (uint64_t)hazard_bps;
    uint64_t boost = (surge_cm > 0) ? ((uint64_t)surge_cm * 12ULL) : 0ULL;
    uint64_t eff = clamped + boost;
    if (eff > 10000ULL) eff = 10000ULL;
    uint64_t res = ((uint64_t)exposure_cents * eff + 5000ULL) / 10000ULL;
    uint32_t out = (res > 0xFFFFFFFFULL) ? 0xFFFFFFFFU : (uint32_t)res;
    m8_sha256_chain_64b(prev32, (uint64_t)seq * 11760000ULL, seq, exposure_cents, out, 0x4E414943U, out_sha256);
    return out;
}
#ifdef AFFY_STANDALONE_TEST
int main(void) {
    uint8_t prev[32] = {0}, out[32] = {0};
    uint32_t r = affy_eval_turn(1U, 50000000U, 1200U, 100, prev, out);
    printf("{\"sample\":\"01-actuarial-claims-reserve\",\"reserveCents\":%u,\"sha256\":\"", r);
    for (int i=0;i<32;++i) printf("%02x", out[i]);
    printf("\",\"floatOpcodes\":0}\n");
    return (r == 12000000U) ? 0 : 1;
}
#endif
