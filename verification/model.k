import std;
import office_styles from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sid in 0..5 {
        for lpt_i in 0..3 {
            for lb in 0..3 {
                let lpt = if lpt_i == 0 { -1 } else if lpt_i == 1 { 0 } else { 12 };
                let lbold = lb - 1;
                let exp = sid <= 3 && lpt >= 0;
                let r = office_styles::lookup_style(sid, lpt, lbold);
                let bp = if sid == 0 { 11 } else if sid == 1 { 18 } else if sid == 2 { 14 } else { 10 };
                let bb = sid == 1 || sid == 2;
                let ept = if lpt > 0 { lpt } else { bp };
                let eb = if lbold >= 0 { lbold == 1 } else { bb };
                let post = if exp {
                    r.rc == 0 && r.font_pt == ept && r.bold == eb
                } else {
                    r.rc > 0 && r.font_pt == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
