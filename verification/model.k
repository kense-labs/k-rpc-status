import std;
import rpc_status from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for raw in 21 {
        let code = raw - 2; // -2 .. 18
        let r = rpc_status::map_status(code);
        let exp = code >= 0 && code <= 16;
        let post = if exp {
            r.rc == 0 && r.grpc_code == code && r.http_status >= 200 && r.http_status <= 504
        } else {
            r.rc == 1 && !r.retryable
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
