import std;
import ipc_peer from "..";

fn main() {
    let r = ipc_peer::peer_id(true, 501, 1234, 501, 20);
    assert(r.ok && r.same_user && r.pid == 1234);
    let diff = ipc_peer::peer_id(true, 501, 1235, 0, 0);
    assert(diff.ok && !diff.same_user);

    let dc = ipc_peer::peer_id(false, 501, 1234, 501, 20);
    assert(!dc.ok && dc.rc == 1);
    assert(ipc_peer::peer_diagnostic(dc.rc) == "peer disconnected");
    assert(ipc_peer::peer_diagnostic(99) == "invalid peer credential fields");
    let e2 = ipc_peer::peer_id(true, -1, 1234, 501, 20);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
