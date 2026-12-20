import std;
import agent_ollama from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ctxs = [8, 10, 16];
    let buds = [8, 10, 16];
    for ci in 0..3 {
        let ctx = ctxs[ci];
        for bi in 0..3 {
            let bud = buds[bi];
            let res = agent_ollama::run_local("llama3:8b", 6, 4, ctx, bud);
            let expected = 10 <= ctx && 10 <= bud;
            let post = if expected {
                res.rc == 0 && res.ctx_used == 10 && res.eval_tokens == 4
            } else {
                res.rc == 3
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
