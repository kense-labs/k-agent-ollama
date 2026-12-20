import std;
import agent_ollama from "..";

fn main() {
    let r = agent_ollama::run_local("qwen2.5:7b", 128, 64, 256, 500);
    assert(r.ok && r.eval_tokens == 64 && r.ctx_used == 192);

    let bad = agent_ollama::run_local("bad model", 10, 10, 64, 64);
    assert(!bad.ok && bad.rc == 1);
    assert(agent_ollama::ollama_diagnostic(bad.rc) == "invalid local model tag");
    print("E2E OK");
}
