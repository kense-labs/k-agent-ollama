import std;
import agent_ollama from "..";

fn main() {
    let r = agent_ollama::run_local("qwen2.5:7b", 128, 64, 256, 500);
    assert(r.ok && r.eval_tokens == 64 && r.ctx_used == 192);

    let bad = agent_ollama::run_local("bad model", 10, 10, 64, 64);
    assert(!bad.ok && bad.rc == 1);
    assert(agent_ollama::ollama_diagnostic(bad.rc) == "invalid local model tag");

    let b2 = agent_ollama::run_local("qwen2.5:7b", 0, 10, 64, 64);
    assert(!b2.ok && b2.rc == 2);
    let b3 = agent_ollama::run_local("qwen2.5:7b", 60, 20, 64, 100);
    assert(!b3.ok && b3.rc == 3);
    assert(agent_ollama::ollama_diagnostic(0) == "ok");
    assert(agent_ollama::ollama_diagnostic(2) == "invalid prompt/predict/num_ctx parameters");
    assert(agent_ollama::ollama_diagnostic(3) == "context window or token budget exceeded");
    print("E2E OK");
}
