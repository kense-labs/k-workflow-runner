import std;
import workflow_runner from "..";

fn main() {
    let r1 = workflow_runner::schedule_jobs(5, 1, 0, 3, true);
    assert(r1.ok && r1.dispatched == 2 && r1.cancelled == 0);

    let r2 = workflow_runner::schedule_jobs(5, 1, 1, 3, true);
    assert(r2.ok && r2.dispatched == 0 && r2.cancelled == 5);

    let bad = workflow_runner::schedule_jobs(1, 4, 0, 3, false);
    assert(!bad.ok && bad.rc == 1);
    assert(workflow_runner::runner_diagnostic(bad.rc) == "invalid_runner_state");
    assert(workflow_runner::runner_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
