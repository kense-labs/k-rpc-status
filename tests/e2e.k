import std;
import rpc_status from "..";

fn main() {
    // 01: map OK, UNAVAILABLE, UNAUTHENTICATED
    let r0 = rpc_status::map_status(0);
    assert(r0.ok && r0.http_status == 200 && !r0.retryable && !r0.client_error);
    let r14 = rpc_status::map_status(14);
    assert(r14.ok && r14.http_status == 503 && r14.retryable && !r14.client_error);
    let r16 = rpc_status::map_status(16);
    assert(r16.ok && r16.http_status == 401 && !r16.retryable && r16.client_error);

    // 02: diagnostics for out-of-range status codes
    let e1 = rpc_status::map_status(-1);
    assert(!e1.ok && e1.rc == 1 && rpc_status::status_diagnostic(e1.rc) == "invalid_rpc_status_code");
    let e2 = rpc_status::map_status(17);
    assert(!e2.ok && e2.rc == 1);

    // 03: isolated replay on DEADLINE_EXCEEDED
    let r4 = rpc_status::map_status(4);
    assert(r4.ok && r4.http_status == 504 && r4.retryable);
    // diagnostic coverage
    assert(rpc_status::status_diagnostic(0) == "ok");
    assert(rpc_status::status_diagnostic(1) == "invalid_rpc_status_code");
    assert(rpc_status::status_diagnostic(99) == "unknown_status_error");
    assert(rpc_status::status_diagnostic(-1) == "unknown_status_error");
    // edge coverage
    assert(rpc_status::map_status(15).http_status == 500);
    print("E2E OK");
}
