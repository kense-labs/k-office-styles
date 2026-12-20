import std;
import office_styles from "..";

fn main() {
    let r = office_styles::lookup_style(1, 0, -1);
    assert(r.ok && r.font_pt == 18 && r.bold);

    let ov = office_styles::lookup_style(0, 16, 1);
    assert(ov.ok && ov.font_pt == 16 && ov.bold);

    let bad = office_styles::lookup_style(9, 0, -1);
    assert(!bad.ok && bad.rc == 1);
    assert(office_styles::styles_diagnostic(bad.rc) == "unknown_style_id");
    print("E2E OK");
}
