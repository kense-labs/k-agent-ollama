namespace agent_ollama_core;

import std;

inline fn valid_model_name(name: const u8[:]) -> bool {
    if name.len < 2 || name.len > 64 { return false; }
    for i in 0..name.len {
        if name[i] == 32 { return false; }
    }
    return true;
}
