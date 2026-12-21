namespace office_styles_core;

// id: 0=Normal(11pt), 1=Heading1(18pt,bold), 2=Heading2(14pt,bold), 3=Code(10pt)
inline fn base_pt(style_id: i64) -> i64 {
    if style_id == 0 { return 11; }
    if style_id == 1 { return 18; }
    if style_id == 2 { return 14; }
    if style_id == 3 { return 10; }
    return 0;
}

inline fn is_bold_style(style_id: i64) -> bool {
    return style_id == 1 || style_id == 2;
}
