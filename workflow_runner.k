namespace workflow_runner;

import std;
import .internal.workflow_runner_core;

struct ScheduleOut {
    ok:         bool = false,
    rc:         i64  = 0,
    dispatched: i64  = 0,
    cancelled:  i64  = 0,
}

inline fn runner_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_runner_state"; }
    return "unknown_error";
}

inline fn schedule_jobs(ready: i64, running: i64, failed: i64, max_parallel: i64, fail_fast: bool) -> ScheduleOut {
    if ready < 0 || running < 0 || failed < 0 || max_parallel <= 0 || running > max_parallel {
        return ScheduleOut { ok: false, rc: 1, .. };
    }
    if fail_fast && failed > 0 {
        return ScheduleOut { ok: true, rc: 0, dispatched: 0, cancelled: ready };
    }
    let slots = max_parallel - running;
    let disp = workflow_runner_core::min_i64(ready, slots);
    return ScheduleOut { ok: true, rc: 0, dispatched: disp, cancelled: 0 };
}
