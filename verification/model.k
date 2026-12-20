import std;
import ipc_peer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pids = [0, 100];
    let uids = [-1, 0, 501];
    for conn in 0..2 {
        for pi in 0..2 {
            for ui in 0..3 {
                let pid = pids[pi];
                let uid = uids[ui];
                let exp = conn == 1 && pid > 0 && uid >= 0;
                let r = ipc_peer::peer_id(conn == 1, 501, pid, uid, 20);
                let post = if exp { r.rc == 0 && r.same_user == (uid == 501) && r.pid == pid } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
