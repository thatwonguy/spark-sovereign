# spark-sovereign

[![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-NVIDIA_DGX_Spark-76B900?logo=nvidia&logoColor=white)](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)
[![OpenClaw](https://img.shields.io/badge/agentic_layer-OpenClaw-blueviolet?logo=lobster&logoColor=white)](https://github.com/openclaw/openclaw)
[![Model](https://img.shields.io/badge/model-Qwen4--35B--A3B--NVFP4-orange)](https://huggingface.co/RadixArk/Qwen4-35B-A3B-NVFP4)
[![Speed](https://img.shields.io/badge/speed-66.7_tok%2Fs_(measured)-brightgreen)](docs/BENCHMARKS.md)
[![Privacy](https://img.shields.io/badge/privacy-100%25_local-critical)](README.md)

**Your AI. Your hardware. Your rules.**

A fully self-contained, private AI stack running on the **NVIDIA DGX Spark** (128GB unified memory, GB10 Superchip, ~$4,000–$5,000 as of March 2026).

No cloud. No API keys. No rate limits. No surveillance. No subscriptions. No data leaving your machine. Ever.

Brain serves a standard **OpenAI-compatible API** — any agentic framework that speaks this protocol works out of the box. We test with [OpenClaw](https://github.com/openclaw/openclaw), but you can plug in LangChain, AutoGen, CrewAI, Open Interpreter, LobeChat, or anything else. The infrastructure layer doesn't care what's on top.

---

## Why This Exists

Proprietary frontier models come with strings attached — rate limiting, usage-based pricing, mass data collection, content moderation that blocks legitimate work, and terms of service that change without notice. You don't own anything. You're renting access to someone else's computer, on their terms.

The open-source community has been closing the gap fast. Models available today for private, local use are approaching — and in some benchmarks surpassing — proprietary alternatives. The hardware to run them is now available at consumer price points.

**spark-sovereign** is the bridge: a working, tested, production-ready setup that takes a DGX Spark from box-open to a fully operational private AI server — with CLI coding, chat, Telegram communication, voice, agentic tool use, multimodal input, web search, memory, and MCP integrations — all running locally.

This is for anyone who wants to **own their AI infrastructure** instead of renting it.

This setup lets you pick the best available open-weight model, serve it locally on your own 24/7 hardware, and point OpenClaw at it for full agentic capabilities. The only thing outside your control is electricity. Your AI stays up as long as you can pay the power bill. Use it to your heart's content — and as more intelligent, faster models become available, swap them in and instantly gain speed and intelligence boosts, with the VRAM limits of your Nvidia-CUDA optimized hardware.

---

## What You Get

**TLDR:** As of December 2026, this setup is a practical replacement for Claude Code and ChatGPT Codex for day-to-day engineering work. CLI coding, agentic tool use, parallel agents, chat, voice, Telegram, MCP integrations, **native image input** — all running locally, 24/7, with zero API dependency. An engineer can go fully off-grid and still get professional work done. Currently running Qwen4-35B-A3B NVFP4 — a multimodal MoE that ended the speed-versus-vision trade the previous two releases were built around: it is **faster than the old MoE baseline and keeps image input**.

- **66.7 tokens/sec** single-stream decode, 135 ms TTFT — measured by the full config sweep, 3 × 256 tokens on an idle Spark. That is **2.8× the dense Qwen3.8-27B it replaces**, which managed 23.9 tok/s on the same sweep *and needed an external drafter to get there*. On the agentic-coding prompt specifically it measures 55.7 tok/s; quote whichever matches your workload, and see `docs/BENCHMARKS.md` for all 26 configurations.
- **262K context window** — long conversations, full codebase analysis, deep reasoning
- **Native vision** — send images directly to Brain; integrated vision encoder, no separate model. `limit_mm_per_prompt` is unset in v6.0 (vLLM default) rather than capped at 10 as in v5.x
- **Agentic coding** — tool calling, code execution, file management, web search
- **Parallel agents** — OpenClaw spawns multiple workers for complex tasks simultaneously
- **Voice I/O** — speak to it, it speaks back (local Whisper STT, configurable TTS)
- **Telegram bot** — message your AI from your phone, send voice notes, images, text
- **Persistent memory** — remembers across sessions, learns your codebase and preferences
- **MCP tools** — git, GitHub, browser, shell, databases, Slack, Stripe, and more
- **Auto-start on boot** — plug in power, walk away, it's ready in 5 minutes
- **74.6 GB of 128 GB unified memory** reserved by vLLM at `gpu_memory_utilization: 0.65` (measured, not projected) — leaves ~35 GB free for other workloads on the same Spark

### How This Compares (December 2026 — Honest Assessment)

|  | **spark-sovereign** (Qwen4-35B-A3B NVFP4) | **Claude Code** (Opus 4.8) | **ChatGPT Codex** (GPT-5.6 Sol) |
|---|---|---|---|
| **Speed** | 66.7 tok/s single-stream, 135 ms TTFT, zero network latency | Variable — depends on server load and queue | Variable — depends on server load and queue |
| **Coding** | Strong — handles day-to-day engineering, debugging, refactoring, and generation *(carried over from v5.5; not re-measured on v6.0 — see the caveat below)* | Best-in-class for complex multi-step coding | Strong, comparable to Claude on most tasks |
| **Hard reasoning** | Good for most tasks; frontier models still lead on the hardest problems *(carried over from v5.5; v6.0 activates 3B vs 27B dense — unverified)* | Strongest on complex architectural reasoning | Strong, especially on math and long-chain logic |
| **Agentic** | Full — parallel agents, tool calling, MCP, code execution via OpenClaw | Full — native tool use, computer use | Full — native tool use, code interpreter |
| **Vision** | Native — integrated encoder, no separate model | Native | Native |
| **Context window** | 262K tokens | 200K tokens | 128K–1M tokens |
| **Chat / conversation** | Unlimited — no session limits, no token caps | Session-limited, rate-limited on heavy use | Generous but usage-capped on Pro tier |
| **Voice** | Local STT + configurable TTS, Telegram voice notes | Not available in CLI | Voice mode available |
| **Privacy** | 100% local — zero data leaves your machine | Data processed on Anthropic servers | Data processed on OpenAI servers |
| **Ownership** | You own the hardware, the model, and every byte of output | You own nothing — renting API access | You own nothing — renting API access |
| **Rate limits** | None — run it 24/7 at full speed | Yes — throttled during peak usage, hard caps on Pro | Yes — usage caps on all tiers |
| **Cost after setup** | Electricity only (~$5–15/month) | $20–200/month + API overages | $20–200/month + API overages |
| **Availability** | 24/7 — works offline, no outages, no maintenance windows | Dependent on Anthropic infrastructure | Dependent on OpenAI infrastructure |
| **Bans / ToS risk** | Zero — no terms of service, no content policy, no account to lose | Subject to Anthropic's acceptable use policy | Subject to OpenAI's usage policies |
| **Model upgrades** | Swap in newer open-weight models as they release — instant | Automatic but you have no choice or control | Automatic but you have no choice or control |

**The honest take — read the caveat, it matters.** The 66.7 tok/s is ours, measured on this box across a 26-configuration sweep, reproducible with one command. **The capability picture is not.** We swapped this model in for throughput and measured throughput; we have not run a benchmark suite against it, and this README does not quote scores it has not verified. So the honest statement is narrow: *this model is 2.8× faster than the one it replaces, and we have not yet established that it is as smart.*

That caveat has teeth. The outgoing Qwen3.8-27B is a **dense** 27B — every parameter participates in every token — and it earned its place here on measured quality (79.0% QwenSWEBench, 61.7% SWE-Bench Pro, 90.3% LiveCodeBench v6, 73.0 Terminal-Bench 2.1, 84.3% OSWorld-Verified, 89.2% GPQA Diamond). Qwen4-35B-A3B activates **3B parameters per token**. That is exactly why it is fast, and it is also the standing reason to expect a newer-generation MoE to trade some per-token reasoning depth against a dense model of similar vintage. Whether this generation's training closes that gap is an open question *here* until somebody measures it. If you are doing hard architectural reasoning or cross-repo refactors, benchmark both before committing — `git checkout v5.5` puts the dense 27B back, and `02_download_models.sh` keeps it in the vault so the swap costs a rename, not a 22 GB download.

**What you're trading: for the first time, nothing.** Every release since v5.0 was an explicit speed-for-vision trade — the dense 27B bought native image input at ~3× slower decode, and v4.2.1's faster MoE was the fallback for anyone who wanted throughput instead. **v6.0 ends that trade.** It is 2.8× faster than v5.5, above v4.2.1's ~53 tok/s (measured before this ledger existed, so treat that comparison as approximate), *and* multimodal. The reason is not tuning: decode on this box is bandwidth-bound, an MoE reads a fraction of the bytes per token that a dense model reads, so it clears the dense model's ceiling outright instead of chasing it with speculative decoding. The clearest evidence is the floor — with speculation **off entirely**, v6.0 decodes 34.2 tok/s where v5.5 managed 11.2. The only thing still unproven is the capability question above.

The gap to frontier models is closing fast. Every few weeks a new open-weight model drops that's smarter or faster than the last. This hardware will only get more capable over time.

---

## Model Evolution

We tested multiple models to find the best intelligence-to-speed ratio on Spark hardware. The open-source ecosystem moves fast — what was best last month gets surpassed the next.

| Release | Model | Architecture | Active Params | tok/s | Vision | Status |
|---|---|---|---|---|---|---|
| v1.0 | Qwen3.5-27B-FP8 | Dense | 27B | ~14–30 | No | Too slow — hit memory bandwidth ceiling |
| v2.0 | Nemotron-3-Nano-30B-A3B-FP8 | MoE | 3B | ~35–45 | No | Fast but weaker on coding/reasoning |
| v3.0 | Qwen3.5-35B-A3B-FP8 | MoE | 3B | ~49 | No | Retired — superseded by v4.0 |
| **v4.2.1** | **Qwen3.6-35B-A3B-FP8** | **MoE + DeltaNet** | **3B** | **~53** | **No** | **Prior baseline — fastest measured. Available via `git checkout v4.2.1`** |
| v5.0 | Qwen3.8-27B-NVFP4 | Dense multimodal | 27B | ~17 | Yes | Traded speed for vision + higher intelligence per token |
| v5.1 | Qwen3.8-27B-NVFP4 | Dense multimodal | 27B | ~17 | Yes | Superseded by v5.2 — hardened stack: loopback bind, auto-provisioned API key, persisted compile cache |
| v5.2 | Qwen3.8-27B-NVFP4 | Dense multimodal | 27B | ~17 | Yes | Superseded by v5.3. MTP draft length 5 → 3, measured across 15 configs. Output-preserving |
| v5.3 | Qwen3.8-27B-NVFP4 | Dense multimodal | 27B | ~24 agentic / ~17 prose | Yes | **Last tagged release.** DSpark drafter replaces MTP heads: +21.6% on agentic work, output unchanged. See #20 |
| v5.5 | Qwen3.8-27B-NVFP4 | Dense multimodal | 27B | ~24 agentic / ~17 prose | Yes | Superseded by v6.0. Last of the dense line; still the fallback if you need a dense reasoning core — `git checkout v5.5` |
| **v6.0** | **Qwen4-35B-A3B-NVFP4** | **MoE multimodal** | **3B** | **66.7 (measured, swept)** | **Yes** | **Current — this is what runs on our Spark. Ends the speed-vs-vision trade: above v4.2.1 and multimodal. Deploy this tag** |

**v6.0 is the first release in the project's history that gives something up for nothing.** Every prior jump was a trade — v5.0 bought vision with 3× slower decode, v5.2 and v5.3 spent two benchmark sweeps and an external drafter clawing part of that speed back, and v4.2.1 sat there the whole time as "the fast one, if you can live without images". v6.0 is faster than v4.2.1 *and* multimodal, so there is no longer a reason to run the old MoE.

What makes it work is the same thing LESSONS #19 established the hard way: decode on this box is **bandwidth-bound**, and fifteen serving configurations — attention backends, KV dtypes, utilisation levels — all landed within 1% of each other. Nothing in the serving path moves decode. The only lever is bytes read per token. The dense 27B had to read all 27B parameters every token and could only beat its own ceiling by guessing ahead with a drafter; a 3B-active MoE simply reads less and clears the ceiling outright.

The committed config was the **first one tried**, and a full 26-configuration sweep then failed to beat it. Read the floors rather than the headlines: with speculation disabled, v6.0 decodes **34.2 tok/s** against v5.5's **11.2** — a 3.1× gap with no speculation involved on either side. That is the bandwidth argument stated as plainly as it can be.

The open question is capability, not speed — see the honest take above. v5.5 remains available for anyone who wants the dense reasoning core back.

**v5.5 was a snapshot of what was actually running, not a feature release.** The model, the drafter and every serving parameter are byte-for-byte what v5.3 shipped. The version jump skips v5.3.1, v5.4 and v5.4.1: those numbers were published and then withdrawn as not stable enough to hand anyone, and reusing a withdrawn tag would put different content under a name somebody may already have fetched.

Nothing on top of v5.3 touches the model or how it is served — every commit is a fix to the scripts that install it. The ones that matter if you are deploying:

- `02_download_models.sh` could have its destructive prompts answered by the remaining lines of a pasted command block, and delete model weights. It now reads from the terminal, never prompts when it cannot ask, and says why when it deletes without asking. It also offers an archived copy before re-downloading ~22 GB, and no longer prunes the drafter it was still using.
- `01_system_prep.sh` pins `huggingface_hub >= 1.0`, without which the `hf` CLI that phase 2 depends on does not exist.
- `03_vllm_servers.sh` hands the generated API key to OpenClaw directly instead of printing it and hoping it gets pasted.

v5.3 predates all of it. If you need a pinned tag for reproducibility it still works, but expect the download phase to behave as described above.

**v5.0 is a deliberate speed-for-capability trade.** The dense Qwen3.8-27B moves every one of its 27B parameters through the Spark's ~273 GB/s memory bus on every token, versus v4.2.1's MoE that only touched 3B active. NVFP4 4-bit weights help but don't close a ~9× active-compute gap — we measured ~17 tok/s clean-idle vs ~53 tok/s for the MoE. (v5.2 recovered part of it by fixing a mistuned draft length — 15.18 to 19.66 tok/s on the sweep — and v5.3 reached 23.85 with the DSpark drafter; expect ~17 day to day on a working box, against a non-speculative floor of a measured 12.04 tok/s.) We kept v5.0 because it adds native image input (up to 10 per prompt), the dense architecture gives more coherent per-token reasoning, and 262K context is preserved. For workloads where sustained throughput matters more than vision, `git checkout v4.2.1` restores the faster MoE stack unchanged.

The current model (Qwen4-35B-A3B) is an NVFP4 MoE with 3B active parameters per token, pinned by revision because that revision carries Qwen's retrained MTP head. Native 1M context (we serve 262K), integrated vision encoder, `qwen4` tool-call parser, `qwen4` reasoning parser, and MTP speculative-decoding heads shipped with the checkpoint — no external drafter needed, unlike v5.3–v5.5. The container image is pinned by digest rather than tag: it is a release-week build and the tag is mutable.

**The 27B stayed until v6.0.** The obvious next step was Qwen3.8-Flash-Next, and we spent three attempts on it. It is not a configuration problem: the 125B MoE is NVFP4 and fits, but the 51B n-gram embedding table ships unquantized, and `VLLM_PLE_CPU_OFFLOAD` does nothing on a Spark because the 128 GB is unified — "offload to host" moves bytes within the same pool. The third attempt does run, by memory-mapping that table from NVMe instead of trying to shrink it. It is not something we are willing to put in front of anyone yet, and v6.0 overtook it — Qwen4-35B-A3B reaches 66.7 tok/s with vision and a 44 GB download, against Flash-Next's 103 GB of archived weights and an unquantized table that has to be mapped off NVMe. Flash-Next stays shelved.

That work is kept on the `brain-flash-next-eval` branch rather than merged, along with its write-up as Lesson #21 — including the fit check that returned CLEAR and cost a 170 GiB download. Nothing about it is deployed, and nothing here depends on it.

For the full build journey and every decision made, see [docs/LESSONS.md](docs/LESSONS.md) — Lesson #16 covers the v4.2.1 → v5.0 trade in detail, and Lesson #17 covers the v5.1 hardening pass.

---

## Architecture

```
vLLM (Brain)  →  http://localhost:8000/v1  (OpenAI-compatible API)
      |
Agentic layer  →  OpenClaw, LangChain, AutoGen, CrewAI, or any framework
      |
You  →  Terminal, Telegram, browser UI, CLI, whatever your framework supports
```

Brain runs as a Docker container serving the model via vLLM on a standard OpenAI-compatible endpoint. Any framework that can call `/v1/chat/completions` works — tool calling, streaming, multimodal, all supported at the API level.

We test and document with **OpenClaw** (open source, fully local, no API key). But this is a plug-and-play infrastructure layer — swap in whatever agentic framework fits your workflow.

---

## Current Model

| Component | Model | Weights | Port | tok/s (measured) | TTFT |
|---|---|---|---|---|---|
| **Brain** | RadixArk/Qwen4-35B-A3B-NVFP4 | 44 GB (NVFP4 4-bit) | 8000 | **66.7** (55.7 agentic) | **135 ms** |

**Key specs:**
- MoE, 35B total / **3B active per token**, multimodal — this is the whole reason it is fast (see [Model Evolution](#model-evolution))
- Native **text + image** input — confirm on your own box with `bash scripts/test_vision.sh`
- `vllm/vllm-openai:qwen4-arm64-cu132`, **pinned by digest** — arm64 for GB10. The tag is mutable and this is a release-week build, so the digest is the only thing that makes a redeploy reproducible
- `qwen4` tool parser + `qwen4` reasoning parser
- NVFP4 4-bit weights + FP8 KV cache. `kv_cache_dtype` **must** be `fp8` — `nvfp4` has no SM121 kernel in this image and dies at startup
- `gpu_memory_utilization: 0.65` — **74.6 GB measured** by `nvidia-smi`, ~35 GB left for OS / Docker / other workloads
- 262K context served (1M native)
- Speculative decoding via the **checkpoint's own MTP head** at `num_speculative_tokens: 3` — no external drafter, unlike v5.3–v5.5. The pinned revision is the one carrying Qwen's retrained head
- Container pinned to the ten **Cortex-X925 performance cores** (`cpuset_cpus: 5-9,15-19`) — verify with `lscpu -e=CPU,MAXMHZ` before trusting those ids on your own hardware; wrong ids pin to the efficiency cores silently
- Prefix caching enabled — fast repeated prompts

Benchmark it yourself: `bash scripts/benchmark.sh quick` (single-stream TTFT + decode tok/s from the running Brain).

**The v6.0 result — full sweep, 2026-12-20.** Both models measured by the same
matrix, same box, same method: 3 runs × 256 tokens, single stream, idle.

| | v5.5 (dense 27B) | **v6.0 (MoE, 3B active)** | Gain |
|---|---|---|---|
| Best VALID decode | 23.9 tok/s *(needed the DSpark drafter)* | **66.7 tok/s** *(committed config)* | **2.8×** |
| TTFT | 398 ms | **135 ms** | 2.9× faster |
| Decode, **speculation off** | 11.2 tok/s | **34.2 tok/s** | **3.1×** |
| Aggregate @ 8 streams | 80.2 tok/s | **202.3 tok/s** | 2.5× |
| Vision | Yes | Yes | — |

**Read the speculation-off row first.** It is the honest comparison: no
drafter, no MTP, nothing guessing ahead on either side — just how fast each
model can read its own weights. 11.2 → 34.2 is the entire thesis of this
release, and no amount of serving-path tuning was ever going to produce it.

v5.5's *own* unassisted baseline was 15.2 tok/s; its 23.9 took an external
drafter, two benchmark matrices and a width-tuning exercise. v6.0's 66.7 is
the committed config, and the 26-configuration sweep that followed **failed to
beat it** — `docs/BENCHMARKS.md` now recommends "config/models.yml as already
committed, no changes".

On `docs/prompts/agentic-coding.txt` specifically v6.0 measures **55.7 tok/s**;
the sweep's own prompt gives 66.7. Both are real — quote the one that matches
your workload, which is the standing rule in this repo.

**What the sweep settled**, and these were open questions before it ran:

- **The two "exotic" speculative fields carry the release.** `baseline` (66.7)
  runs `index_share_for_mtp_iteration` and `draft_lm_head_quantization: nvfp4`
  alongside MTP-3. `spec-mtp3` (46.4) is plain MTP-3 without them. **+44%** —
  the largest serving-path effect this project has ever measured, and a genuine
  exception to #19's conclusion that the serving path does not matter.
- **Draft width 2 vs 3 is a non-question:** 47.1 vs 46.4, inside the acceptance
  noise. Keep 3.
- **Raising utilisation makes it slower**, not faster: `util-080` measures 62.1
  against 0.65's 66.7, while holding 3.6M KV tokens — 13× more than
  `max_model_len` can use for one sequence. The slack points *down*.
- **n-gram speculation is structurally dead here.** `spec-ngram5/8/tuned` fail
  to start (`QSA ring capacity 12 must divide the attention block size 2240`),
  and the two that do run accept **0.0%** of 381 and 508 drafted tokens — they
  land *below* speculation-off.

<details>
<summary><b>Historical: the v5.x tuning sweeps (answered 2026-08-26)</b> — kept because the method still applies, and because it is the evidence that serving-path tuning was a dead end</summary>

Measured across 15 serving configurations; full detail in `docs/LESSONS.md` #18.

The old 15–17 tok/s was a **mistuned draft length**, not a hardware wall and not
a broken serving path. `num_speculative_tokens` shipped at 5, and 5 was the worst
of the three settings tested:

| MTP draft tokens | Decode | Acceptance |
|---|---|---|
| off | 12.04 tok/s | — |
| 2 | 18.47 tok/s | 60.3% |
| **3** *(v5.2; now the fallback)* | **19.66 tok/s** | **64.4%** |
| 5 *(v5.0–v5.1)* | 15.18 tok/s | 39.5% |

**v5.3 then replaced MTP entirely.** The external DSpark drafter at 7 draft
tokens measures **23.85 tok/s** on agentic coding — that, not MTP-3, is what
`config/models.yml` runs today. MTP-3 remains the fallback because it needs no
external checkpoint. Width peaks at 7 because the drafter's own `block_size` is
7; 12 and 20 measured 19.13 and 17.16. See `docs/LESSONS.md` #20.

Acceptance falls off with draft position and rejected tokens still cost their
verification pass — so longer is not better. Output is unchanged: speculative
decoding verifies every draft against the real model.

**The roofline is real, and it sits at 12 tok/s.** Non-speculative decode measures
12.04 tok/s, which against a measured 245 GB/s (not the 273 spec sheet) and ~23.4
GB of weights is the bandwidth limit almost exactly. Speculation is what beats it;
attention backend, KV dtype and utilisation moved decode by under 1% between them.

Treat the table as a **ranking**, not a guarantee — all four rows were measured
back-to-back under identical conditions. Absolute decode tracks acceptance, which
tracks the sampled continuation: re-measuring later gave 46.5% and 17.1 tok/s.
**Expect ~17 tok/s day to day.** Four runs measured 16.74, 17.06, 17.13 and 19.66; the 19.66 was the sweep, on an idle box with the watchdog stopped.

Decode is bandwidth-bound, so *aggregate* throughput rises with concurrency for
free: multi-stream figures like ~148 tok/s at 8 streams are ordinary batching and
say nothing about single-stream speed. This box does 108.9 tok/s at 8 streams.

</details>

All of the above was measured on v5.5's dense 27B. The numbers are kept for the
method and for the bandwidth argument, not as a description of what runs today.

To re-measure at any time:

```bash
bash scripts/benchmark.sh audit       # is prefix caching live? is 262K context reachable?
bash scripts/benchmark.sh bandwidth   # is the roofline real, or is the path moving too many bytes?
bash scripts/benchmark.sh quick       # decode + TTFT of whatever is running now
```

All but the last are read-only and safe against a running Brain.

To test configurations **systematically** rather than one at a time, run the
whole thing. One command audits, sweeps every configuration, verifies each one
actually took effect before trusting its numbers, and writes
[`docs/BENCHMARKS.md`](docs/BENCHMARKS.md):

```bash
bash scripts/benchmark.sh list   # show what would be tested
bash scripts/benchmark.sh        # run everything (hours; resumable; Brain is down)
```

It is **ad-hoc only** — nothing calls it, and it must never be added to the boot
sequence or watchdog. `docs/BENCHMARKS.md` is the durable answer to "what did we
already try, which numbers can be trusted, and what should we actually use" —
written to be read later by someone, or something, with no memory of this work.

The audit runs first because it can find something that makes the rest
moot. Two failures are reported for this model on this hardware and neither has
been checked here: vLLM silently disabling prefix caching despite the flag being
accepted (which makes every agent turn reprocess the whole conversation prefix),
and the default attention backend capping usable context far below the advertised
262K. A dead prefix cache costs more in real agentic use than any amount of
draft-token tuning wins back.

---

## Memory Map

v6.0 reserves more than the dense releases did — the MoE carries a 20.5 GB n-gram table alongside its weights — but still leaves room for other services, dashboards, or dev containers on the same box.

```
128GB DGX Spark Unified Memory (121.69 GiB visible to CUDA)
===============================================================
 Qwen4-35B-A3B NVFP4 (Brain) 74.6 GB  MEASURED at 0.65 util
                                      (weights + n-gram table + KV cache)
 OS + Docker + vLLM           6.0 GB  always-on
 OpenClaw + overhead          2.0 GB  always-on
---------------------------------------------------------------
 TOTAL ALLOCATED            ~82.6 GB
 HEADROOM                   ~39.1 GB  room for other Docker services
===============================================================
```

The Brain figure is `nvidia-smi`, not an estimate — it came in ~4 GiB under the 79 GiB the config projected. **Keep the headroom.** The 128 GB is unified, so a Spark that runs out does not OOM-kill a process the way a discrete-GPU box would; it freezes.

If you want to push more memory to KV cache for very-long-context workloads, raise `gpu_memory_utilization` in `config/models.yml` — every 0.05 buys ~6 GB more cache. This *won't* increase decode speed (that's bandwidth-bound), but it does allow larger batches and longer conversations.

As NVIDIA improves the DGX Spark hardware and the open-source community releases smarter, more efficiently quantized models, these numbers will only get better. The Spark is a long-term investment — the models you run on it next year will be significantly more capable than what's available today, on the same hardware.

---

## What the Agentic Layer Provides

The capabilities below depend on your chosen framework. OpenClaw provides all of these out of the box. Other frameworks may offer different subsets or equivalents.

| Capability | OpenClaw | Other Frameworks |
|---|---|---|
| **Voice I/O** | Speak → transcribe → Brain responds → speaks back | Varies by framework |
| **STT (Speech-to-Text)** | Local Whisper CLI (GPU-accelerated) or cloud providers | Framework-dependent |
| **TTS (Text-to-Speech)** | Provider-based (ElevenLabs, Microsoft, OpenAI) | Framework-dependent |
| **Image / video** | Send photo or video → Brain analyzes natively | Any framework can pass multimodal to the API |
| **Memory** | Persistent across sessions — learns from every conversation | Framework-dependent |
| **Web search** | Live search, results fed to Brain | Framework-dependent |
| **Telegram** | Message your bot → Brain responds. Voice notes, images, text | Varies |
| **MCP tools** | Files, git, GitHub, browser, HTTP, shell, AWS, Stripe, Slack | Growing MCP ecosystem |
| **Agent orchestration** | Brain spawns parallel workers for long tasks | LangChain, AutoGen, CrewAI, etc. |
| **TUI / Chat** | `openclaw tui` — interactive terminal chat | Most frameworks include a chat interface |

---

## Setup — Box Open to Running

Three layers, run once, done.

```
Layer 1: First boot wizard   — physical, one time, ~15 min
Layer 2: NVIDIA Sync + SSH   — on your laptop, one time, ~10 min
Layer 3: spark-sovereign     — on the Spark, via SSH:

           00_first_boot.sh       Tailscale, environment sanity checks
           01_system_prep.sh      Docker, dirs, Python deps, systemd + watchdog
           02_download_models.sh  Pull weights to /opt/models
           03_vllm_servers.sh     Generate API key, start Brain, wait for ready
           04_voice_stt.sh        Optional — local Whisper STT

         then: openclaw onboard   Point it at the Brain, paste the API key
```

Run 00 through 03 in order. Every one is idempotent, so re-running after a
failure is safe. 04 is optional and only adds voice.

### Layer 1 — First Boot (Physical)

- There is **no power button** — plugging in power = immediate boot
- Connect all peripherals **before** plugging in power
- Keep the Quick Start Guide — hostname and hotspot credentials are on a sticker inside

**Headless:** Power on → connect to Spark's WiFi hotspot → browser wizard opens → set username/password → connect to home WiFi

**With monitor:** Same wizard appears on display.

After WiFi connects, Spark downloads updates (~10 min) and reboots.

### Layer 2 — NVIDIA Sync + SSH (On Your Laptop)

1. Download NVIDIA Sync from `https://build.nvidia.com/spark/connect-to-your-spark/sync`
2. Add Device → enter hostname (`spark-XXXX.local`), username, password
3. Tray → select device → **Terminal**

**Remote access:** NVIDIA Sync → Settings → Tailscale → Enable → Add a Device

### Layer 3 — Scripts (Run on the Spark via SSH)

```bash
# One-time setup
sudo usermod -aG docker $USER && newgrp docker

# Clone and configure
git clone https://github.com/thatwonguy/spark-sovereign.git ~/spark-sovereign
cd ~/spark-sovereign
git checkout v5.5   # current release — pins the model and every serving parameter
cp .env.example .env
nano .env   # optional — see below; the defaults work unset

# Run these scripts in order (idempotent, safe to re-run)
bash scripts/00_first_boot.sh      # Tailscale + confirms setup
bash scripts/01_system_prep.sh     # Docker config, dirs, Python deps, auto-start service, watchdog timer
bash scripts/02_download_models.sh # Downloads model → /opt/models (~22GB for the current NVFP4 build)
bash scripts/03_vllm_servers.sh    # Generates the API key, starts Brain on port 8000, waits until ready
bash scripts/04_voice_stt.sh       # Optional — local Whisper STT (~450MB)
```

That is the whole sequence. Everything else in `scripts/` is a helper the
system calls for you — `boot_sequence.sh` and `start_brain_ad_hoc.sh` run from
systemd, `watchdog.sh` from its timer — or a diagnostic you run when you want
it (`check_stack.sh`, `benchmark.sh`). You never need to invoke those to
get from an unboxed Spark to a working stack.

**Script 03 prints an API key when it finishes.** On first run it generates one
(`openssl rand -hex 32`), stores it in `.env` (gitignored, `chmod 600`), and
passes it to vLLM as `VLLM_API_KEY` — never as a command-line flag, so it does
not show up in `ps aux`. Every script in this repo reads it from `.env`
automatically. Copy it out any time with:

```bash
grep BRAIN_API_KEY .env
```

Then connect your agentic framework to `http://localhost:8000/v1`.

**With OpenClaw (recommended):** `openclaw onboard` → base URL
`http://localhost:8000/v1`, model ID = `served_name` from `config/models.yml`,
and **paste the generated API key when asked**. OpenClaw keeps its own config
and does not read `.env`, so this is the one value you have to carry across by
hand. Until you do, OpenClaw gets a 401 and the Brain looks broken while being
perfectly healthy.

**With any other framework:** Same base URL and model ID, sending the key as a
bearer token. Verify both states:

```bash
curl -s localhost:8000/v1/models                                  # 401 — auth is on
curl -s -H "Authorization: Bearer $(grep BRAIN_API_KEY .env | cut -d= -f2)" \
     localhost:8000/v1/models                                     # model list
```

See [docs/OPENCLAW_SETUP.md](docs/OPENCLAW_SETUP.md) for detailed connection examples (curl, Python, Node.js).

> **The Brain listens on `127.0.0.1` only.** `brain.bind_host` in
> `config/models.yml` defaults to loopback, so nothing outside the Spark can
> reach port 8000 — other machines on your LAN or tailnet included. Set it to
> `0.0.0.0` if you deliberately want remote access.

> **Script 02 never deletes model weights.** A model you stop using is moved to
> `/opt/model-archive` and kept, and 02 offers it back instead of downloading it
> again. See [Downloaded once, kept forever](#downloaded-once-kept-forever).

### Rotating the API key

`.env` is the single source of truth — every script in the repo reads
`BRAIN_API_KEY` from it, so you change it in exactly one place. Blank the value
and let script 03 mint a fresh one:

```bash
cd ~/spark-sovereign
sed -i 's|^BRAIN_API_KEY=.*|BRAIN_API_KEY=|' .env   # clear it
bash scripts/03_vllm_servers.sh                     # generates + prints the new key
```

Or set one yourself instead of generating:

```bash
sed -i "s|^BRAIN_API_KEY=.*|BRAIN_API_KEY=$(openssl rand -hex 32)|" .env
bash scripts/03_vllm_servers.sh
```

Either way, script 03 restarts the Brain with the new key and the health checks
(`check_stack.sh`, `watchdog.sh`, `boot_sequence.sh`, `benchmark.sh`)
pick it up on their next run with no edits.

**The one place it does not propagate is OpenClaw**, which stores its own copy.
Update it there too or it will 401 against a healthy Brain:

```bash
grep BRAIN_API_KEY .env     # read the new value
openclaw onboard            # re-enter it when prompted for the API key
```

Rotate whenever the key has been shown somewhere it shouldn't be — pasted into
a chat or an issue, or printed in a log you shared. Rotation is the real fix
for a leaked credential; deleting the place it appeared is not.

---

## Auto-Start on Boot

Script 01 installs a systemd service that starts Brain automatically on every power cycle. No manual intervention needed.

Brain takes **3–6 minutes to load** after a cold boot — ~22GB of NVFP4 weights plus the MTP draft model, then `torch.compile` and flashinfer kernel autotuning. OpenClaw reconnects automatically once ready.

The compile and autotune output is kept in a `vllm-cache` Docker volume, so only the first start after a model swap pays the full cost; later restarts skip that work. Confirm it is being reused — the log should say `0 new, N from previous config` rather than `N new, 0 from previous`:

```bash
docker logs brain 2>&1 | grep 'from previous config'
```

```bash
systemctl status spark-sovereign
journalctl -u spark-sovereign -f
```

### Self-Healing Watchdog

`spark-watchdog.timer` runs every 2 min after boot and self-heals the Docker containers spark-sovereign manages (`searxng`, `brain`, `asr-server`, `tts-server`). It is **idempotent** — healthy services are never touched — and **bounded**: after 3 consecutive failed recoveries, a service is quarantined to prevent restart loops.

The watchdog is intentionally **framework-agnostic** — it does not monitor agent layers (OpenClaw, LibreChat, n8n, etc.). Run your agent framework as a systemd user unit with `Restart=on-failure` (user linger is already enabled). To monitor an additional container, add `check_container <name> "docker start <name>"` to the tick block at the bottom of `scripts/watchdog.sh`.

```bash
# Live heartbeat — one summary line every 2 min
sudo journalctl -u spark-watchdog -f
# e.g.  [watchdog] tick searxng=up brain=up asr-server=absent tts-server=absent

# Inspect state
ls -la /var/lib/spark-sovereign/state/
cat /var/lib/spark-sovereign/state/*.fails

# Clear a quarantine after fixing the underlying issue
sudo rm /var/lib/spark-sovereign/state/<svc>.quarantined
```

Brain gets a 10-min load grace window — the watchdog will not restart Brain mid-load (see [docs/LESSONS.md](docs/LESSONS.md#14-brain-takes-45-min-to-load--thats-normal-not-broken)).

---

## Downloaded once, kept forever

**`/opt/model-archive` holds every model this box has downloaded and is no
longer serving.** Script 02 will not delete from it — not on a flag, not on a
prompt, not ever. Once weights are on your disk they stay there, so it stops
mattering whether the upstream repo is still available: deleted, gated, renamed,
made private, or blocked from where you are, the bytes are already local.

A model is always in exactly one of two places — serving, under `/opt/models`,
or set aside, in the archive.

**Before downloading anything, 02 searches the archive for the exact commit
`config/models.yml` asks for**, matched on the SHA recorded in each entry's
`DOWNLOADED_REVISION.txt`. On a hit it tells you what it found and you choose:

```
  Brain is not in /opt/models — but these EXACT weights are
  already on this box. Same commit config/models.yml asks for.

    /opt/model-archive/qwen38-27b-nvfp4  (21G)
    revision: 9e3f1c0b7a24...
    saved:    2026-08-27T14:02:11-04:00

    y  = USE WHAT IS ALREADY HERE. A rename. Downloads nothing,
         and works with HuggingFace unreachable or the repo gone.
    n  = DOWNLOAD A FRESH COPY from HuggingFace instead.
         The saved copy is kept either way — nothing is deleted.
```

If all it has is a *different* commit of that model, it offers that too and says
plainly that it isn't what you pinned. If HuggingFace is unreachable it says
`asked for: unknown` and still offers what you have. Either answer leaves the
saved copy where it is.

None of this is specific to any particular model — it applies to the brain, the
drafter, ASR, TTS, anything `models.yml` names.

### Putting a model in the archive before you need it

The archive fills on its own as you swap models, but you can also stock it
directly — grab weights while they're available, test them later:

```bash
bash scripts/vault_add.sh <hf-repo>              # pull it into the archive
bash scripts/vault_add.sh <hf-repo> --dry-run    # size + disk check only
bash scripts/vault_add.sh --list                 # what you have, and its commit
```

It downloads to the archive and **nothing else** — `/opt/models`, `models.yml`,
and anything running are untouched. It skips the download entirely if that exact
commit is already on the box, whether archived or currently live. To serve one
later, point `models.yml` at the same `hf_repo` and run 02; it matches on the
recorded commit and offers it back without downloading.

This is an ad-hoc helper, not a setup step — the numbered `00`→`04` sequence is
still the whole path from an unboxed Spark to a working stack.

**Freeing space is yours to do, on purpose:**

```bash
du -sh /opt/model-archive/*/          # what is kept, and what it costs
sudo rm -rf /opt/model-archive/<name> # gone, and only because you said so
```

The repo does not track or list what is in your archive — that is local state,
different on every machine.

---

## Swapping the Model

All model config lives in `config/models.yml` — the single source of truth.

```bash
# 1. Stop the watchdog and the Brain FIRST — see the warning below
sudo systemctl stop spark-watchdog.timer
docker rm -f brain

# 2. Edit config/models.yml, then swap the weights
nano config/models.yml
bash scripts/02_download_models.sh

# 3. Start Brain on the new model, and let the watchdog resume
bash scripts/03_vllm_servers.sh
sudo systemctl start spark-watchdog.timer

# 4. Re-point OpenClaw if served_name changed
openclaw gateway restart
```

> ⚠️ **Stop the watchdog before running 02 on a live Brain.** 02 sets aside any
> `/opt/models` directory `models.yml` no longer claims — including the model
> currently being served — and it does that *before* it fetches the new one. The
> watchdog polls every 2 minutes, sees the Brain container gone, and runs
> `start_brain_ad_hoc.sh` against a half-swapped tree. Three failures and it
> **quarantines** the Brain, after which even a correct `03` is skipped until you
> clear it by hand:
>
> ```bash
> sudo rm /var/lib/spark-sovereign/state/brain.quarantined
> ```
>
> Moving the live model directory is otherwise safe — it is a rename on one
> filesystem, so the running container keeps its open handles. The watchdog is
> the part that bites.

**Step 2 usually costs nothing.** If this box has downloaded that exact commit
before, 02 finds it in `/opt/model-archive` and offers it back — answer `y` and
the swap is a rename, not a download. The model you are swapping *away* from is
moved to the archive and kept, so going back is another rename. See
[Downloaded once, kept forever](#downloaded-once-kept-forever).

⚠️ **Swapping the brain? Swap or clear `speculative_config` and
`speculative_draft_model` too.** A drafter is trained against one specific
checkpoint. Left in place across a swap it still produces correct output —
every draft is verified — but acceptance collapses and decode falls to the
non-speculative floor, so you get a slow, correct answer and no error.

v6.0 has no external drafter: it uses the MTP head inside the checkpoint, which
is why `hf_revision` is pinned — that revision is the one carrying Qwen's
retrained head. If you repoint `hf_repo` without updating the pin, you may get
weights whose MTP head does not match `num_speculative_tokens`.

Each section in `models.yml` has commented swap examples. See [docs/LESSONS.md](docs/LESSONS.md) for what we've tested and why, and [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) for the full swap checklist.

---

## Repo Structure

```
spark-sovereign/
├── config/
│   ├── models.yml          ← SINGLE SOURCE OF TRUTH for all models
│   └── mcp_servers.json    ← MCP server catalog (copy blocks into OpenClaw)
├── scripts/
│   ├── 00_first_boot.sh       ← WiFi setup + NVIDIA Sync + Tailscale
│   ├── 01_system_prep.sh      ← Docker config, directories, Python deps, boot service
│   ├── 02_download_models.sh  ← Download models → /opt/models. Reuses anything
│   │                             already in /opt/model-archive instead of
│   │                             re-downloading. NEVER deletes weights.
│   ├── 03_vllm_servers.sh     ← Start Brain (port 8000)
│   ├── 04_voice_stt.sh        ← Local Whisper STT setup (optional)
│   ├── boot_sequence.sh       ← Auto-start on boot (oneshot, runs once at boot)
│   ├── watchdog.sh            ← Self-healing tick (every 2 min via systemd timer)
│   ├── start_brain_ad_hoc.sh  ← Restart Brain manually
│   ├── check_stack.sh         ← Health check
│   ├── benchmark.sh           ← AD-HOC: the only benchmarking entry point.
│   │                             Self-contained. `benchmark.sh` alone fills
│   │                             docs/BENCHMARKS.md; subcommands audit / quick /
│   │                             bandwidth / matrix / render / list
│   └── vault_add.sh           ← AD-HOC: pull any HF model into the vault for
│                                 later use. Never touches /opt/models or
│                                 anything running. `--list` shows the vault
├── docs/
│   ├── LESSONS.md          ← Full build journey and model decisions
│   ├── OPENCLAW_SETUP.md   ← Agentic framework connection guide
│   └── TROUBLESHOOTING.md
├── .env.example            ← Copy to .env. Every value is optional; the
│                             defaults download and serve public models fine
└── .gitignore
```

---

## Troubleshooting

See [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md).

Common fixes:
- Brain not loading → `docker logs brain --tail 50`
- OOM → reduce `gpu_memory_utilization` in `config/models.yml`
- Swap model → edit `config/models.yml`, re-run `02_download_models.sh` + `start_brain_ad_hoc.sh`
- Check auto-start logs → `journalctl -u spark-sovereign -f`

---

## Agentic Layer — OpenClaw and Beyond

**spark-sovereign is the brain — your agentic framework is the body it controls.** spark-sovereign is the sovereign private intelligence that replaces ChatGPT, Claude, and every other paid API endpoint. It's the brain you own — running on your hardware, serving your model, answering to no one. Your agentic framework is the body — the claws that grip tools, the legs that walk through your filesystem, the nervous system that connects voice, chat, agents, memory, and MCP. The brain thinks, the body acts.

Without spark-sovereign, your framework needs someone else's brain (a cloud API). Without an agentic framework, spark-sovereign is just a model sitting on a port with no way to reach the world. Together, they're a fully autonomous AI that belongs to you.

### Why we test with OpenClaw

[OpenClaw](https://github.com/openclaw/openclaw) is open source, requires no API key, and runs fully local — matching spark-sovereign's zero-cloud philosophy. It provides voice, memory, Telegram, MCP tools, and agent orchestration in a single package.

**Feature request:** [openclaw/openclaw#60792](https://github.com/openclaw/openclaw/issues/60792) — we've proposed spark-sovereign as a community hardware reference for DGX Spark users.

### Using a different framework

Any framework that supports OpenAI-compatible endpoints works. Point it at:

```
Base URL:  http://localhost:8000/v1
Model ID:  qwen4-35b  (or your served_name from config/models.yml)
API key:   your BRAIN_API_KEY — read it with: grep BRAIN_API_KEY .env
```

The key is **required**: Brain binds to loopback and `/v1` returns 401 without
it. `03_vllm_servers.sh` generates one on first run and syncs it to OpenClaw.

See [docs/OPENCLAW_SETUP.md](docs/OPENCLAW_SETUP.md) for connection examples in curl, Python, and Node.js.

---

## License

Apache License 2.0 — see [LICENSE](LICENSE).

Free to use, modify, and distribute with attribution. The models referenced are open-weight and available on HuggingFace under their respective licenses. vLLM and OpenClaw are open source (MIT/Apache 2.0).

---

*Built in public. Own your AI.*
