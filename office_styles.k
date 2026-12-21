namespace office_styles;

import std;
import .internal.office_styles_core;

struct ResolvedStyle {
    ok:      bool = false,
    rc:      i64  = 0,
    font_pt: i64  = 0,
    bold:    bool = false,
}

inline fn styles_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown_style_id"; }
    if rc == 2 { return "invalid_style_override"; }
    return "unknown_error";
}

// local_bold: -1=inherit, 0=off, 1=on
inline fn lookup_style(style_id: i64, local_pt: i64, local_bold: i64) -> ResolvedStyle {
    let base_pt = office_styles_core::base_pt(style_id);
    if base_pt == 0 {
        return ResolvedStyle { ok: false, rc: 1, .. };
    }
    if local_pt < 0 || local_pt > 144 || local_bold < -1 || local_bold > 1 {
        return ResolvedStyle { ok: false, rc: 2, .. };
    }
    let pt = if local_pt > 0 { local_pt } else { base_pt };
    let base_bold = office_styles_core::is_bold_style(style_id);
    let bold = if local_bold >= 0 { local_bold == 1 } else { base_bold };
    return ResolvedStyle { ok: true, rc: 0, font_pt: pt, bold: bold };
}
