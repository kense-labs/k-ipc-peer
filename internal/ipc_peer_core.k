namespace ipc_peer_core;

import std;

inline fn cred_valid(pid: i64, uid: i64, gid: i64) -> bool {
    return pid > 0 && uid >= 0 && gid >= 0;
}
