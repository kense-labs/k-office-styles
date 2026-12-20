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
    assert(office_styles::styles_diagnostic(0) == "ok");
    assert(office_styles::styles_diagnostic(1) == "unknown_style_id");
    assert(office_styles::styles_diagnostic(2) == "invalid_style_override");
    assert(office_styles::styles_diagnostic(99) == "unknown_error");
    let cov_r_1 = office_styles::lookup_style(1, -1, -1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
