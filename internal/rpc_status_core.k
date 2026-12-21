namespace rpc_status_core;
import std;

inline fn grpc_to_http(code: i64) -> i64 {
    let idx = (code - 1) & 15;
    let word: u64 = if idx < 8 { 0x1d03090468006463 } else { 0x164676465000900 };
    let val = 400 + (((word >> ((idx & 7) << 3)) & 255) as! i64);
    return if code == 0 { 200 } else { val };
}

inline fn is_retryable(code: i64) -> bool {
    return ((0x4510 >> (code & 31)) & 1) != 0;
}
