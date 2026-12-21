namespace agent_ollama;

import std;
import .internal.agent_ollama_core;

struct LocalRunResult {
    ok:          bool = false,
    rc:          i64  = 0,
    eval_tokens: i64  = 0,
    ctx_used:    i64  = 0,
}

inline fn ollama_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid local model tag"; }
    if rc == 2 { return "invalid prompt/predict/num_ctx parameters"; }
    return "context window or token budget exceeded";
}

inline fn run_local(model: const u8[:], prompt_tokens: i64, num_predict: i64, num_ctx: i64, budget_left: i64) -> LocalRunResult {
    if !agent_ollama_core::valid_model_name(model) {
        return LocalRunResult { ok: false, rc: 1, .. };
    }
    if prompt_tokens < 1 || num_predict < 1 || num_ctx < 1 {
        return LocalRunResult { ok: false, rc: 2, .. };
    }
    let total = prompt_tokens + num_predict;
    if total > num_ctx || total > budget_left {
        return LocalRunResult { ok: false, rc: 3, .. };
    }
    return LocalRunResult { ok: true, rc: 0, eval_tokens: num_predict, ctx_used: total };
}
