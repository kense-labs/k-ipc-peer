namespace ipc_peer;

import std;
import .internal.ipc_peer_core;

struct PeerCred {
    ok:        bool = false,
    rc:        i64  = 0,
    pid:       i64  = 0,
    uid:       i64  = 0,
    gid:       i64  = 0,
    same_user: bool = false,
}

inline fn peer_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "peer disconnected"; }
    return "invalid peer credential fields";
}

inline fn peer_id(connected: bool, local_uid: i64, peer_pid: i64, peer_uid: i64, peer_gid: i64) -> PeerCred {
    if !connected {
        return PeerCred { ok: false, rc: 1, .. };
    }
    if !ipc_peer_core::cred_valid(peer_pid, peer_uid, peer_gid) || local_uid < 0 {
        return PeerCred { ok: false, rc: 2, .. };
    }
    let same_user = peer_uid == local_uid;
    return PeerCred { ok: true, rc: 0, pid: peer_pid, uid: peer_uid, gid: peer_gid, same_user: same_user };
}
