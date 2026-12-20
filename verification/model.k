import std;
import workflow_runner from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for rdy in 0..3 {
        for run_n in 0..4 {
            for fail in 0..2 {
                for ff_i in 0..2 {
                    let ff = ff_i == 1;
                    let exp = run_n <= 2;
                    let cancel = ff && fail > 0;
                    let slots = 2 - run_n;
                    let want_d = if cancel { 0 } else if rdy < slots { rdy } else { slots };
                    let want_c = if cancel { rdy } else { 0 };
                    let r = workflow_runner::schedule_jobs(rdy, run_n, fail, 2, ff);
                    let post = if exp {
                        r.rc == 0 && r.dispatched == want_d && r.cancelled == want_c && (run_n + r.dispatched <= 2)
                    } else {
                        r.rc == 1
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
