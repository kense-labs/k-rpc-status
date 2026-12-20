namespace rpc_status_core;
import std;

fn grpc_to_http(code: i64) -> i64 {
    if code == 0 { return 200; }
    if code == 1 { return 499; } // CANCELLED
    if code == 2 { return 500; } // UNKNOWN
    if code == 3 { return 400; } // INVALID_ARGUMENT
    if code == 4 { return 504; } // DEADLINE_EXCEEDED
    if code == 5 { return 404; } // NOT_FOUND
    if code == 6 { return 409; } // ALREADY_EXISTS
    if code == 7 { return 403; } // PERMISSION_DENIED
    if code == 8 { return 429; } // RESOURCE_EXHAUSTED
    if code == 9 { return 400; } // FAILED_PRECONDITION
    if code == 10 { return 409; } // ABORTED
    if code == 11 { return 400; } // OUT_OF_RANGE
    if code == 12 { return 501; } // UNIMPLEMENTED
    if code == 13 { return 500; } // INTERNAL
    if code == 14 { return 503; } // UNAVAILABLE
    if code == 15 { return 500; } // DATA_LOSS
    if code == 16 { return 401; } // UNAUTHENTICATED
    return 0;
}

fn is_retryable(code: i64) -> bool {
    return code == 4 || code == 8 || code == 10 || code == 14;
}
