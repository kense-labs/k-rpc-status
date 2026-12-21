namespace rpc_status;
import std;
import .internal.rpc_status_core;

struct StatusMapping {
    ok:           bool = false,
    rc:           i64  = 0,
    grpc_code:    i64  = 0,
    http_status:  i64  = 500,
    retryable:    bool = false,
    client_error: bool = false,
}

inline fn status_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_rpc_status_code"; }
    return "unknown_status_error";
}

inline fn map_status(code: i64) -> StatusMapping {
    if code < 0 || code > 16 {
        return StatusMapping { ok: false, rc: 1, http_status: 500, .. };
    }
    let http = rpc_status_core::grpc_to_http(code);
    let ret = rpc_status_core::is_retryable(code);
    let cli = http >= 400 && http < 500;
    return StatusMapping {
        ok:           true,
        rc:           0,
        grpc_code:    code,
        http_status:  http,
        retryable:    ret,
        client_error: cli,
    };
}
