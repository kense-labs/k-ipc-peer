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
    print("E2E OK");
}
