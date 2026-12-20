# Serving Configuration Benchmarks — DGX Spark (GB10)

<!-- GENERATED FILE. Do not edit by hand. -->
<!-- Source of truth: docs/benchmarks.jsonl (append-only ledger). -->
<!-- Regenerate: bash scripts/benchmark.sh render -->

## What this file is

A record of serving configurations **actually measured on this machine**, 
produced by `scripts/benchmark.sh`. It exists so that anyone — including 
a future LLM session with no memory of this work — can answer three questions 
without re-deriving them:

1. **What has already been tried?** Don't re-run what's in the table below.
2. **Which numbers can be trusted?** See the Validity column. This is the important one.
3. **What should be used right now?** See Recommendation.

### How to read the Validity column — read this before using any number

| Validity | Meaning |
|---|---|
| `VALID` | Every requested parameter was confirmed in effect. The number measures what the config says it measures. |
| `PARTIAL` | Some parameters applied, others didn't. The number is real but is **not** attributable to the stated config. |
| `INVALID` | Requested parameters did not take effect. **Do not rank or cite this number.** |
| `BLOCKED` | Could not run — missing image or unconfigured engine. Absence of data, not evidence of badness. |
| `FAILED` | Server did not come up. The config itself may be unusable on this hardware. |

This distinction matters more than the throughput figures. vLLM accepts flags 
it then silently ignores, and a benchmark of a config that never applied yields 
a real number attributed to the wrong cause — worse than no number, because it 
looks like evidence.

The same trap catches the checker. Both of the first two PROBLEMs this audit 
ever reported were false: a Prometheus counter summed at six significant digits 
read a live speculative decoder as zero, and a TTFT threshold borrowed from 
dense transformers read a prefix cache serving 55.9% of its tokens as inert. 
Prefer a counter that reports the mechanism over a timing proxy that reports 
its effect, and treat a threshold as a claim about a specific architecture.

## Results

> **This table covers more than one model: `qwen38-27b-nvfp4`, `qwen4-35b-a3b-nvfp4`.** 
> Decode rates are NOT comparable across models — a smaller or sparser model is 
> faster for reasons that have nothing to do with the serving config being tested. 
> Compare rows only within a single Model value.

| Config | Engine | Validity | Decode | TTFT | Aggregate | Prefix hit | Prefix TTFT | Drafted | Accepted | KV cache |
|---|---|---|---|---|---|---|---|---|---|---|
| `qwen38-27b-nvfp4 / spec-dspark7 #1` | vllm | VALID | 23.9 tok/s | 398 ms | 80.2 tok/s | 38.1% | 5.29x | 420 | 16.4% | 470,091 tok |
| `qwen38-27b-nvfp4 / spec-dspark5` | vllm | VALID | 22.7 tok/s | 397 ms | 78.3 tok/s | 37.4% | 4.90x | 275 | 27.6% | 482,818 tok |
| `qwen38-27b-nvfp4 / spec-dspark3` | vllm | VALID | 20.1 tok/s | 393 ms | 89.6 tok/s | 37.0% | 4.89x | 150 | 52.0% | 489,335 tok |
| `qwen38-27b-nvfp4 / spec-mtp3` | vllm | VALID | 19.7 tok/s | 254 ms | 108.9 tok/s | 37.0% | 4.51x | 132 | 64.4% | 768,858 tok |
| `qwen38-27b-nvfp4 / spec-dspark12` | vllm | VALID | 19.1 tok/s | 413 ms | 70.5 tok/s | 39.2% | 5.71x | 504 | 17.1% | 442,350 tok |
| `qwen38-27b-nvfp4 / spec-mtp2` | vllm | VALID | 18.5 tok/s | 239 ms | 109.6 tok/s | 37.0% | 4.93x | 116 | 60.3% | 781,963 tok |
| `qwen38-27b-nvfp4 / spec-dspark20` | vllm | VALID | 17.2 tok/s | 430 ms | 39.4 tok/s | 30.8% | 2.96x | 620 | 15.8% | 400,861 tok |
| `qwen38-27b-nvfp4 / kv-bf16` | vllm | VALID | 15.2 tok/s | 261 ms | 80.3 tok/s | 37.4% | 4.27x | 265 | 29.4% | 736,567 tok |
| `qwen38-27b-nvfp4 / baseline` | vllm | VALID | 15.2 tok/s | 263 ms | 78.6 tok/s | 37.4% | 4.36x | 215 | 39.5% | 736,567 tok |
| `qwen38-27b-nvfp4 / attn-flashinfer` | vllm | VALID | 15.2 tok/s | 269 ms | 80.7 tok/s | 37.4% | 4.40x | 185 | 48.6% | 732,293 tok |
| `qwen38-27b-nvfp4 / util-080` | vllm | VALID | 15.1 tok/s | 408 ms | 83.4 tok/s | 37.4% | 5.05x | 180 | 52.2% | 1,896,269 tok |
| `qwen38-27b-nvfp4 / INTERACTION-flashinfer-bf16kv` | vllm | VALID | 14.9 tok/s | 266 ms | 82.8 tok/s | 37.4% | 4.32x | 195 | 45.6% | 740,841 tok |
| `qwen38-27b-nvfp4 / spec-ngram8` | vllm | VALID | 13.1 tok/s | 255 ms | 71.3 tok/s | 47.7% | 18.88x | 104 | 13.5% | 771,255 tok |
| `qwen38-27b-nvfp4 / spec-ngram-narrow` | vllm | VALID | 12.7 tok/s | 259 ms | 76.9 tok/s | 46.7% | 16.17x | 8 | 50.0% | 831,329 tok |
| `qwen38-27b-nvfp4 / spec-ngram5` | vllm | VALID | 12.5 tok/s | 111 ms | 79.3 tok/s | 46.7% | 17.69x | 10 | 70.0% | 804,953 tok |
| `qwen38-27b-nvfp4 / spec-ngram3` | vllm | VALID | 12.1 tok/s | 113 ms | 79.7 tok/s | 46.3% | 15.58x | 12 | 66.7% | 839,153 tok |
| `qwen38-27b-nvfp4 / spec-ngram-tuned` | vllm | VALID | 12.1 tok/s | 259 ms | 74.2 tok/s | 47.2% | 18.33x | 24 | 41.7% | 786,432 tok |
| `qwen38-27b-nvfp4 / spec-off` | vllm | VALID | 11.2 tok/s | 258 ms | 79.6 tok/s | 45.3% | 10.60x | — | — | 854,227 tok |
| `qwen38-27b-nvfp4 / sglang-baseline` | sglang | VALID | 9.8 tok/s | 556 ms | 73.0 tok/s | — | 15.67x | — | — | — |
| `qwen38-27b-nvfp4 / attn-triton-cli` | vllm | PARTIAL | 19.7 tok/s | 418 ms | 102.5 tok/s | 37.0% | 4.19x | 138 | 59.4% | 758,606 tok |
| `qwen38-27b-nvfp4 / prefix-off` | vllm | PARTIAL | 15.2 tok/s | 266 ms | 78.8 tok/s | 37.4% | 4.71x | 155 | 63.9% | 736,567 tok |
| `qwen38-27b-nvfp4 / attn-triton` | vllm | PARTIAL | 15.1 tok/s | 267 ms | 78.2 tok/s | 37.4% | 4.56x | 180 | 50.6% | 743,691 tok |
| `qwen38-27b-nvfp4 / INTERACTION-triton-util080` | vllm | PARTIAL | 14.8 tok/s | 270 ms | 92.0 tok/s | 37.4% | 4.71x | 195 | 47.2% | 1,891,995 tok |
| `qwen38-27b-nvfp4 / spec-dflash7 #1` | vllm | FAILED | — | — | — | — | — | — | — | — |
| `qwen38-27b-nvfp4 / spec-dflash3 #1` | vllm | FAILED | — | — | — | — | — | — | — | — |
| `qwen38-27b-nvfp4 / spec-dflash7 #2` | vllm | FAILED | — | — | — | — | — | — | — | — |
| `qwen38-27b-nvfp4 / spec-dflash3 #2` | vllm | FAILED | — | — | — | — | — | — | — | — |
| `qwen38-27b-nvfp4 / spec-dspark7 #2` | vllm | FAILED | — | — | — | — | — | — | — | — |
| `qwen38-27b-nvfp4 / sglang-radix-off` | sglang | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen38-27b-nvfp4 / spec-eagle3` | vllm | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen38-27b-nvfp4 / spec-eagle3-5` | vllm | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / baseline` | vllm | VALID | 66.7 tok/s | 135 ms | 202.3 tok/s | 37.9% | 2.95x | 147 | 53.1% | 2,213,859 tok |
| `qwen4-35b-a3b-nvfp4 / kv-bf16` | vllm | VALID | 62.6 tok/s | 136 ms | 190.4 tok/s | 44.2% | 4.62x | 150 | 51.3% | 1,236,807 tok |
| `qwen4-35b-a3b-nvfp4 / util-080` | vllm | VALID | 62.1 tok/s | 126 ms | 195.3 tok/s | 37.9% | 3.05x | 162 | 46.3% | 3,616,150 tok |
| `qwen4-35b-a3b-nvfp4 / spec-mtp2` | vllm | VALID | 47.1 tok/s | 113 ms | 181.4 tok/s | 37.9% | 2.97x | 118 | 57.6% | 2,309,451 tok |
| `qwen4-35b-a3b-nvfp4 / spec-mtp3` | vllm | VALID | 46.4 tok/s | 77 ms | 168.4 tok/s | 37.9% | 2.61x | 183 | 36.1% | 2,230,019 tok |
| `qwen4-35b-a3b-nvfp4 / spec-off` | vllm | VALID | 34.2 tok/s | 65 ms | 167.7 tok/s | 49.0% | 7.60x | 0 | — | 2,912,077 tok |
| `qwen4-35b-a3b-nvfp4 / spec-ngram3` | vllm | VALID | 32.8 tok/s | 65 ms | 120.8 tok/s | 37.9% | 3.22x | 381 | 0.0% | 2,634,008 tok |
| `qwen4-35b-a3b-nvfp4 / spec-ngram-narrow` | vllm | VALID | 31.1 tok/s | 64 ms | 110.8 tok/s | 37.9% | 3.19x | 508 | 0.0% | 2,576,001 tok |
| `qwen4-35b-a3b-nvfp4 / attn-triton` | vllm | PARTIAL | 65.1 tok/s | 102 ms | 195.0 tok/s | 37.9% | 2.96x | 156 | 49.4% | 2,212,064 tok |
| `qwen4-35b-a3b-nvfp4 / prefix-off` | vllm | PARTIAL | 64.9 tok/s | 137 ms | 230.2 tok/s | 37.9% | 4.46x | 147 | 53.1% | 2,213,859 tok |
| `qwen4-35b-a3b-nvfp4 / INTERACTION-triton-util080` | vllm | PARTIAL | 63.6 tok/s | 102 ms | 184.1 tok/s | 37.9% | 2.91x | 141 | 58.2% | 3,608,968 tok |
| `qwen4-35b-a3b-nvfp4 / attn-flashinfer` | vllm | PARTIAL | 62.6 tok/s | 96 ms | 193.3 tok/s | 37.9% | 2.93x | 150 | 52.0% | 2,219,246 tok |
| `qwen4-35b-a3b-nvfp4 / attn-triton-cli` | vllm | PARTIAL | 62.1 tok/s | 101 ms | 192.1 tok/s | 37.9% | 4.18x | 165 | 44.2% | 1,195,807 tok |
| `qwen4-35b-a3b-nvfp4 / INTERACTION-flashinfer-bf16kv` | vllm | PARTIAL | 61.2 tok/s | 103 ms | 189.9 tok/s | 44.2% | 4.74x | 153 | 49.7% | 1,232,865 tok |
| `qwen4-35b-a3b-nvfp4 / sglang-radix-off` | sglang | FAILED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-ngram5` | vllm | FAILED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-ngram8` | vllm | FAILED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-ngram-tuned` | vllm | FAILED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / sglang-baseline` | sglang | FAILED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-dflash7` | vllm | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-dflash3` | vllm | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-dspark7` | vllm | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-dspark3` | vllm | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-dspark5` | vllm | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-dspark12` | vllm | BLOCKED | — | — | — | — | — | — | — | — |
| `qwen4-35b-a3b-nvfp4 / spec-dspark20` | vllm | BLOCKED | — | — | — | — | — | — | — | — |

**A `#n` suffix marks one config name run with different overrides** — separate 
configurations sharing a label, numbered oldest first. The Detail section below 
prints the overrides each one actually used.

**Columns.** *Decode* is single-stream tok/s — what one interactive session feels like. 
*Aggregate* is total tok/s at the highest concurrency tested — what the box can do in 
parallel; it rises with batching and is not comparable to Decode. 

*Prefix hit* is the share of queried tokens served from cache when an identical long 
prefix is re-sent — **this is the column that says whether prefix caching is running**. 
*Prefix TTFT* is the wall-clock speedup that bought, and it is noisy: two runs against 
the same config measured 0.90x and 4.51x while the hit rate stayed stable. Read the hit 
rate as the on/off switch and the TTFT ratio as an effect size worth repeating before 
citing — never the reverse.

*Drafted* is speculative tokens proposed during one generation — 0 while 
`speculative_config` is set means speculation is dead. *Accepted* is the share of those 
drafts the target model kept, and it is the one that decides whether speculation pays: 
rejected drafts still cost their verification pass. *KV cache* is the real context 
ceiling in tokens; if it is below `max_model_len`, the advertised context window cannot 
be reached.

## Recommendation

*Scoped to the most recently measured model, `qwen4-35b-a3b-nvfp4`. Other models in 
the ledger are reported in the table above but not ranked here.*

**Fastest VALID single-stream configuration: `baseline` (vllm) at 66.7 tok/s.**

Apply it by setting these in `config/models.yml`, then 
`bash scripts/03_vllm_servers.sh`:

```yaml
# baseline — config/models.yml as already committed, no changes
```

Runner-up `kv-bf16` at 62.6 tok/s (+4.1 tok/s, +6.6%). 

## Configurations whose numbers must not be cited

- `prefix-off` (PARTIAL) — prefix_caching requested=false observed=yes (hit rate 0.374);
- `attn-triton` (PARTIAL) — attention_backend requested=TRITON_ATTN observed=FLASHINFER;
- `INTERACTION-triton-util080` (PARTIAL) — attention_backend requested=TRITON_ATTN observed=FLASHINFER;
- `attn-triton-cli` (PARTIAL) — extra_args requested TRITON_ATTN observed FLASHINFER;
- `prefix-off` (PARTIAL) — prefix_caching requested=false observed=yes (hit rate 0.379);
- `attn-triton` (PARTIAL) — attention_backend=TRITON_ATTN unverifiable — no selection line in log;
- `attn-triton-cli` (PARTIAL) — extra_args --attention-backend=TRITON_ATTN unverifiable — no selection line in log;
- `attn-flashinfer` (PARTIAL) — attention_backend=FLASHINFER unverifiable — no selection line in log;
- `INTERACTION-flashinfer-bf16kv` (PARTIAL) — attention_backend=FLASHINFER unverifiable — no selection line in log;
- `INTERACTION-triton-util080` (PARTIAL) — attention_backend=TRITON_ATTN unverifiable — no selection line in log;

## Detail

### `INTERACTION-flashinfer-bf16kv`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_attention_backend=FLASHINFER OVERRIDE_kv_cache_dtype=auto`
- **Validity:** VALID — all 2 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T14:49:07-07:00 (3 runs x 256 tokens)

### `INTERACTION-flashinfer-bf16kv`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_attention_backend=FLASHINFER OVERRIDE_kv_cache_dtype=auto`
- **Validity:** PARTIAL — attention_backend=FLASHINFER unverifiable — no selection line in log;
- **Measured:** 2026-12-20T05:15:18-08:00 (3 runs x 256 tokens)

### `INTERACTION-triton-util080`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_attention_backend=TRITON_ATTN OVERRIDE_gpu_memory_utilization=0.80`
- **Validity:** PARTIAL — attention_backend requested=TRITON_ATTN observed=FLASHINFER;
- **Measured:** 2026-08-26T14:56:05-07:00 (3 runs x 256 tokens)

### `INTERACTION-triton-util080`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_attention_backend=TRITON_ATTN OVERRIDE_gpu_memory_utilization=0.80`
- **Validity:** PARTIAL — attention_backend=TRITON_ATTN unverifiable — no selection line in log;
- **Measured:** 2026-12-20T05:17:29-08:00 (3 runs x 256 tokens)

### `attn-flashinfer`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_attention_backend=FLASHINFER`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T13:43:26-07:00 (3 runs x 256 tokens)

### `attn-flashinfer`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_attention_backend=FLASHINFER`
- **Validity:** PARTIAL — attention_backend=FLASHINFER unverifiable — no selection line in log;
- **Measured:** 2026-12-20T04:55:20-08:00 (3 runs x 256 tokens)

### `attn-triton`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_attention_backend=TRITON_ATTN`
- **Validity:** PARTIAL — attention_backend requested=TRITON_ATTN observed=FLASHINFER;
- **Measured:** 2026-08-26T13:37:19-07:00 (3 runs x 256 tokens)

### `attn-triton`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_attention_backend=TRITON_ATTN`
- **Validity:** PARTIAL — attention_backend=TRITON_ATTN unverifiable — no selection line in log;
- **Measured:** 2026-12-20T04:50:53-08:00 (3 runs x 256 tokens)

### `attn-triton-cli`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_extra_args=--attention-backend=TRITON_ATTN`
- **Validity:** PARTIAL — extra_args requested TRITON_ATTN observed FLASHINFER;
- **Measured:** 2026-08-26T17:18:33-07:00 (3 runs x 256 tokens)

### `attn-triton-cli`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_extra_args=--attention-backend=TRITON_ATTN`
- **Validity:** PARTIAL — extra_args --attention-backend=TRITON_ATTN unverifiable — no selection line in log;
- **Measured:** 2026-12-20T04:53:05-08:00 (3 runs x 256 tokens)

### `baseline`

- **Engine:** vllm
- **Overrides:** `none — models.yml as committed`
- **Validity:** VALID — all 0 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T13:24:25-07:00 (3 runs x 256 tokens)

### `baseline`

- **Engine:** vllm
- **Overrides:** `none — models.yml as committed`
- **Validity:** VALID — all 0 requested parameter(s) confirmed in effect
- **Measured:** 2026-12-20T04:46:42-08:00 (3 runs x 256 tokens)

### `kv-bf16`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_kv_cache_dtype=auto`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T13:49:36-07:00 (3 runs x 256 tokens)

### `kv-bf16`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_kv_cache_dtype=auto`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-12-20T04:57:31-08:00 (3 runs x 256 tokens)

### `prefix-off`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_enable_prefix_caching=false`
- **Validity:** PARTIAL — prefix_caching requested=false observed=yes (hit rate 0.374);
- **Measured:** 2026-08-26T13:31:11-07:00 (3 runs x 256 tokens)

### `prefix-off`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_enable_prefix_caching=false`
- **Validity:** PARTIAL — prefix_caching requested=false observed=yes (hit rate 0.379);
- **Measured:** 2026-12-20T04:48:52-08:00 (3 runs x 256 tokens)

### `sglang-baseline`

- **Engine:** sglang
- **Overrides:** `none — models.yml as committed`
- **Validity:** VALID — all 0 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T16:59:09-07:00 (3 runs x 256 tokens)

### `sglang-baseline`

- **Engine:** sglang
- **Overrides:** `none — models.yml as committed`
- **Validity:** FAILED — container exited during load: During handling of the above exception, another exception occurred:     raise ValueError( ValueError: The checkpoint you are trying to load has model type `qwen4_moe` but Transformers does not recognize this architecture. This could be because of an issue with the checkpoint, or because your version of Transformers is out of date.  [full log: docs/failed-sglang-baseline.log]
- **Measured:** 2026-12-20T05:17:52-08:00 (3 runs x 256 tokens)

### `sglang-radix-off`

- **Engine:** sglang
- **Overrides:** `OVERRIDE_disable_radix_cache=true`
- **Validity:** BLOCKED — no SGLang image pinned in config/models.yml (sglang.docker_image)
- **Measured:** 2026-08-26T14:56:05-07:00 (3 runs x 256 tokens)

### `sglang-radix-off`

- **Engine:** sglang
- **Overrides:** `OVERRIDE_disable_radix_cache=true`
- **Validity:** FAILED — container exited during load: During handling of the above exception, another exception occurred:     raise ValueError( ValueError: The checkpoint you are trying to load has model type `qwen4_moe` but Transformers does not recognize this architecture. This could be because of an issue with the checkpoint, or because your version of Transformers is out of date.  [full log: docs/failed-sglang-radix-off.log]
- **Measured:** 2026-12-20T05:18:13-08:00 (3 runs x 256 tokens)

### `spec-dflash3`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dflash","model":"__DRAFT__","num_speculative_tokens":3}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-12-20T05:10:34-08:00 (3 runs x 256 tokens)

### `spec-dflash3 #1`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dflash","model":"/opt/models/qwen38-27b-dflash2","num_speculative_tokens":3}`
- **Validity:** FAILED — container exited during load: (APIServer pid=1)  [type=value_error, input_value=ArgsKwargs((), {'model': ...config_format': 'auto'}), input_type=ArgsKwargs] (APIServer pid=1)     For further information visit https://errors.pydantic.dev/2.13/v/value_error
- **Measured:** 2026-08-26T19:20:41-07:00 (3 runs x 256 tokens)

### `spec-dflash3 #2`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dflash","model":"/models/qwen38-27b-dflash2","num_speculative_tokens":3}`
- **Validity:** FAILED — container exited during load: (APIServer pid=1) [ERROR] `min_frames` is part of Qwen3VLVideoProcessorInitKwargs, but not documented. Make sure to add it to the docstring of the function in /usr/local/lib/python3.12/dist-packages/transformers/models/qwen3_vl/video_processing_qwen3_vl.py. (APIServer pid=1) [ERROR] `max_frames` is part of Qwen3VLVideoProcessorInitKwargs, but not documented. Make sure to add it to the docstring of the function in /usr/local/lib/python3.12/dist-packages/transformers/models/qwen3_vl/video_processing_qwen3_vl.py. (APIServer pid=1) pydantic_core._pydantic_core.ValidationError: 1 validation error for SpeculativeConfig  [full log: docs/failed-spec-dflash3.log]
- **Measured:** 2026-08-26T19:24:18-07:00 (3 runs x 256 tokens)

### `spec-dflash7`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dflash","model":"__DRAFT__","num_speculative_tokens":7}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-12-20T05:10:34-08:00 (3 runs x 256 tokens)

### `spec-dflash7 #1`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dflash","model":"/opt/models/qwen38-27b-dflash2","num_speculative_tokens":7}`
- **Validity:** FAILED — container exited during load: (APIServer pid=1) [ERROR] `min_frames` is part of Qwen3VLVideoProcessorInitKwargs, but not documented. Make sure to add it to the docstring of the function in /usr/local/lib/python3.12/dist-packages/transformers/models/qwen3_vl/video_processing_qwen3_vl.py. (APIServer pid=1) [ERROR] `max_frames` is part of Qwen3VLVideoProcessorInitKwargs, but not documented. Make sure to add it to the docstring of the function in /usr/local/lib/python3.12/dist-packages/transformers/models/qwen3_vl/video_processing_qwen3_vl.py. (APIServer pid=1) ERROR 08-27 02:22:57 [repo_utils.py:106] Error retrieving file list: Repo id must be in the form 'repo_name' or 'namespace/repo_name': '/opt/models/qwen38-27b-dflash2'. Use `repo_type` argument if needed., retrying 1 of 2  [full log: docs/failed-spec-dflash7.log]
- **Measured:** 2026-08-26T19:23:10-07:00 (3 runs x 256 tokens)

### `spec-dflash7 #2`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dflash","model":"/models/qwen38-27b-dflash2","num_speculative_tokens":7}`
- **Validity:** FAILED — container exited during load: (APIServer pid=1) [ERROR] `min_frames` is part of Qwen3VLVideoProcessorInitKwargs, but not documented. Make sure to add it to the docstring of the function in /usr/local/lib/python3.12/dist-packages/transformers/models/qwen3_vl/video_processing_qwen3_vl.py. (APIServer pid=1) [ERROR] `max_frames` is part of Qwen3VLVideoProcessorInitKwargs, but not documented. Make sure to add it to the docstring of the function in /usr/local/lib/python3.12/dist-packages/transformers/models/qwen3_vl/video_processing_qwen3_vl.py. (APIServer pid=1) pydantic_core._pydantic_core.ValidationError: 1 validation error for SpeculativeConfig  [full log: docs/failed-spec-dflash7.log]
- **Measured:** 2026-08-26T19:23:47-07:00 (3 runs x 256 tokens)

### `spec-dspark12`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"/models/qwen38-27b-dspark","num_speculative_tokens":12}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T20:51:50-07:00 (3 runs x 256 tokens)

### `spec-dspark12`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"__DRAFT__","num_speculative_tokens":12}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-12-20T05:10:34-08:00 (3 runs x 256 tokens)

### `spec-dspark20`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"/models/qwen38-27b-dspark","num_speculative_tokens":20}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T21:01:28-07:00 (3 runs x 256 tokens)

### `spec-dspark20`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"__DRAFT__","num_speculative_tokens":20}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-12-20T05:10:34-08:00 (3 runs x 256 tokens)

### `spec-dspark3`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"/models/qwen38-27b-dspark","num_speculative_tokens":3}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T20:32:40-07:00 (3 runs x 256 tokens)

### `spec-dspark3`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"__DRAFT__","num_speculative_tokens":3}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-12-20T05:10:34-08:00 (3 runs x 256 tokens)

### `spec-dspark5`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"/models/qwen38-27b-dspark","num_speculative_tokens":5}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T20:41:46-07:00 (3 runs x 256 tokens)

### `spec-dspark5`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"__DRAFT__","num_speculative_tokens":5}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-12-20T05:10:34-08:00 (3 runs x 256 tokens)

### `spec-dspark7`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"__DRAFT__","num_speculative_tokens":7}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-12-20T05:10:34-08:00 (3 runs x 256 tokens)

### `spec-dspark7 #1`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"/models/qwen38-27b-dspark","num_speculative_tokens":7}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T19:54:12-07:00 (3 runs x 256 tokens)

### `spec-dspark7 #2`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"dspark","model":"/models/qwen38-27b-dspark-nvfp4","num_speculative_tokens":7}`
- **Validity:** FAILED — container exited during load: (EngineCore pid=182) ERROR 08-27 04:14:32 [core.py:1343] RuntimeError: The size of tensor a (128) must match the size of tensor b (256) at non-singleton dimension 1 (EngineCore pid=182)     raise e (EngineCore pid=182) RuntimeError: The size of tensor a (128) must match the size of tensor b (256) at non-singleton dimension 1  [full log: docs/failed-spec-dspark7.log]
- **Measured:** 2026-08-26T21:14:38-07:00 (3 runs x 256 tokens)

### `spec-eagle3`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"eagle3","model":"__DRAFT__","num_speculative_tokens":3}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-08-26T19:15:16-07:00 (3 runs x 256 tokens)

### `spec-eagle3-5`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"eagle3","model":"__DRAFT__","num_speculative_tokens":5}`
- **Validity:** BLOCKED — no drafter pinned in config/models.yml (brain.speculative_draft_model)
- **Measured:** 2026-08-26T19:15:16-07:00 (3 runs x 256 tokens)

### `spec-mtp2`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"mtp","num_speculative_tokens":2}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T14:17:04-07:00 (3 runs x 256 tokens)

### `spec-mtp2`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"mtp","num_speculative_tokens":2}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-12-20T05:04:04-08:00 (3 runs x 256 tokens)

### `spec-mtp3`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"mtp","num_speculative_tokens":3}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T14:07:24-07:00 (3 runs x 256 tokens)

### `spec-mtp3`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"mtp","num_speculative_tokens":3}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-12-20T05:01:56-08:00 (3 runs x 256 tokens)

### `spec-ngram-narrow`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":4,"prompt_lookup_max":10,"prompt_lookup_min":5}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T18:14:56-07:00 (3 runs x 256 tokens)

### `spec-ngram-narrow`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":4,"prompt_lookup_max":10,"prompt_lookup_min":5}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-12-20T05:10:34-08:00 (3 runs x 256 tokens)

### `spec-ngram-tuned`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":6,"prompt_lookup_max":10,"prompt_lookup_min":5}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T18:06:00-07:00 (3 runs x 256 tokens)

### `spec-ngram-tuned`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":6,"prompt_lookup_max":10,"prompt_lookup_min":5}`
- **Validity:** FAILED — container exited during load: (EngineCore pid=95) ERROR 12-20 13:08:04 [core.py:1796]     assert self.cache_config.block_size % capacity == 0, ( (EngineCore pid=95) ERROR 12-20 13:08:04 [core.py:1796]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ (EngineCore pid=95) ERROR 12-20 13:08:04 [core.py:1796] AssertionError: QSA ring capacity 12 must divide the attention block size 2240  [full log: docs/failed-spec-ngram-tuned.log]
- **Measured:** 2026-12-20T05:08:11-08:00 (3 runs x 256 tokens)

### `spec-ngram3`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":3,"prompt_lookup_max":4}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T14:36:02-07:00 (3 runs x 256 tokens)

### `spec-ngram3`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":3,"prompt_lookup_max":4}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-12-20T05:06:56-08:00 (3 runs x 256 tokens)

### `spec-ngram5`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":5,"prompt_lookup_max":4}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T14:26:38-07:00 (3 runs x 256 tokens)

### `spec-ngram5`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":5,"prompt_lookup_max":4}`
- **Validity:** FAILED — container exited during load: (EngineCore pid=92) ERROR 12-20 13:04:39 [core.py:1796]     assert self.cache_config.block_size % capacity == 0, ( (EngineCore pid=92) ERROR 12-20 13:04:39 [core.py:1796]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ (EngineCore pid=92) ERROR 12-20 13:04:39 [core.py:1796] AssertionError: QSA ring capacity 12 must divide the attention block size 2176  [full log: docs/failed-spec-ngram5.log]
- **Measured:** 2026-12-20T05:04:47-08:00 (3 runs x 256 tokens)

### `spec-ngram8`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":8,"prompt_lookup_max":8,"prompt_lookup_min":2}`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T17:44:28-07:00 (3 runs x 256 tokens)

### `spec-ngram8`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config={"method":"ngram","num_speculative_tokens":8,"prompt_lookup_max":8,"prompt_lookup_min":2}`
- **Validity:** FAILED — container exited during load: (EngineCore pid=94) ERROR 12-20 13:07:34 [core.py:1796]     assert self.cache_config.block_size % capacity == 0, ( (EngineCore pid=94) ERROR 12-20 13:07:34 [core.py:1796]            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ (EngineCore pid=94) ERROR 12-20 13:07:34 [core.py:1796] AssertionError: QSA ring capacity 12 must divide the attention block size 2240  [full log: docs/failed-spec-ngram8.log]
- **Measured:** 2026-12-20T05:07:40-08:00 (3 runs x 256 tokens)

### `spec-off`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config=`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T17:38:33-07:00 (3 runs x 256 tokens)

### `spec-off`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_speculative_config=`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-12-20T04:59:38-08:00 (3 runs x 256 tokens)

### `util-080`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_gpu_memory_utilization=0.80`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-08-26T14:42:41-07:00 (3 runs x 256 tokens)

### `util-080`

- **Engine:** vllm
- **Overrides:** `OVERRIDE_gpu_memory_utilization=0.80`
- **Validity:** VALID — all 1 requested parameter(s) confirmed in effect
- **Measured:** 2026-12-20T05:12:56-08:00 (3 runs x 256 tokens)

---

*Generated 2026-12-20T05:21:10-08:00 from 57 ledger entries by `scripts/benchmark.sh render`.*
