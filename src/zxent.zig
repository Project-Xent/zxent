pub const c = @import("c");
const rt = @import("runtime.zig");

pub const Ui = rt.Ui;
pub const El = rt.El;
pub const ScrollPos = rt.ScrollPos;
pub const KeyMod = rt.KeyMod;
pub const KeyEvent = struct {
    code: KeyCode,
    mods: u32,
    pub fn ctrl(self: KeyEvent) bool { return (self.mods & KeyMod.ctrl) != 0; }
    pub fn shift(self: KeyEvent) bool { return (self.mods & KeyMod.shift) != 0; }
    pub fn alt(self: KeyEvent) bool { return (self.mods & KeyMod.alt) != 0; }
    pub fn meta(self: KeyEvent) bool { return (self.mods & KeyMod.meta) != 0; }
    pub fn repeat(self: KeyEvent) bool { return (self.mods & KeyMod.repeat) != 0; }
};
pub const Value = rt.Value;
pub const Theme = rt.Theme;
pub const Backdrop = rt.Backdrop;
pub const Window = rt.Window;
pub const Channel = rt.Channel;
pub const Tab = rt.Tab;
pub const SelectorItem = rt.SelectorItem;
pub const Segment = rt.Segment;
pub const Density = rt.Density;
pub const NavBadge = rt.NavBadge(BadgeMode);
pub const TreeNode = rt.TreeNode;
pub const SelRange = rt.SelRange;
pub const selrangesHas = rt.selrangesHas;
pub const selrangesCount = rt.selrangesCount;
pub const LinearGrad = rt.LinearGrad;
pub const Point = rt.Point;
pub const Dl = rt.Dl;
pub const run = rt.run;
pub const app = rt.app;
pub const map = rt.map;
pub const memo = rt.memo;
pub const static = rt.static;
pub const region = rt.region;
pub const invalidate = rt.invalidate;
pub const currentWindow = rt.currentWindow;
pub const allocator = rt.allocator;
pub const compose = rt.compose;
pub const Str = rt.Str;
pub const Style = rt.Style;
pub const PixelFormat = rt.PixelFormat;
pub const imageSource = rt.imageSource;
pub const imagePixels = rt.imagePixels;
pub const imagePixelsUpdate = rt.imagePixelsUpdate;
pub const imagePixelsFree = rt.imagePixelsFree;
pub const sep = rt.sep;
pub fn menusep(ui: anytype) El {
    return rt.build(ui, schema.menuitem, c.XTK_CTRL_MENUITEM, &c.flux_ctrl_menuitem, .{});
}
pub fn contextMenu(ui: anytype, e: El, items: anytype) El {
    rt.apply(ui, e, rt.Menu, items);
    return e;
}
pub const MotionOpts = rt.MotionOpts;
pub const styled = rt.styled;
pub const motion = rt.motion;
pub const connected = rt.connected;
pub const connectedCoord = rt.connectedCoord;
pub const hot = @import("hot.zig");

pub const NavItem = struct { kind: NavKind, icon: ?[]const u8 = null, label: ?[]const u8 = null, expanded: bool = false, unrealized: bool = false, badge: ?NavBadge = null };

pub fn navTransition(prev: anytype, next: anytype, mode: NavPaneMode) NavTransitionKind {
    const r = c.xtk_nav_transition(rt.navIndex(prev), rt.navIndex(next), @intCast(@intFromEnum(mode)));
    return @enumFromInt(@as(c_int, @intCast(r)));
}

pub const Direction = enum(c_int) {
    inherit = c.XENT_DIRECTION_INHERIT,
    ltr = c.XENT_DIRECTION_LTR,
    rtl = c.XENT_DIRECTION_RTL,
};

pub const FlexAlign = enum(c_int) {
    auto = c.XENT_FLEX_ALIGN_AUTO,
    start = c.XENT_FLEX_ALIGN_START,
    end = c.XENT_FLEX_ALIGN_END,
    center = c.XENT_FLEX_ALIGN_CENTER,
    stretch = c.XENT_FLEX_ALIGN_STRETCH,
    baseline = c.XENT_FLEX_ALIGN_BASELINE,
};

pub const FlexJustify = enum(c_int) {
    start = c.XENT_FLEX_JUSTIFY_START,
    end = c.XENT_FLEX_JUSTIFY_END,
    center = c.XENT_FLEX_JUSTIFY_CENTER,
    space_between = c.XENT_FLEX_JUSTIFY_SPACE_BETWEEN,
    space_around = c.XENT_FLEX_JUSTIFY_SPACE_AROUND,
    space_evenly = c.XENT_FLEX_JUSTIFY_SPACE_EVENLY,
};

pub const FlexWrap = enum(c_int) {
    no_wrap = c.XENT_FLEX_NO_WRAP,
    wrap = c.XENT_FLEX_WRAP,
};

pub const AccessView = enum(c_int) {
    content = c.XTK_ACCESS_VIEW_CONTENT,
    control = c.XTK_ACCESS_VIEW_CONTROL,
    raw = c.XTK_ACCESS_VIEW_RAW,
};

pub const AppBarMode = enum(c_int) {
    compact = c.XTK_APPBAR_COMPACT,
    minimal = c.XTK_APPBAR_MINIMAL,
    hidden = c.XTK_APPBAR_HIDDEN,
};

pub const BadgeMode = enum(c_int) {
    dot = c.XTK_BADGE_DOT,
    number = c.XTK_BADGE_NUMBER,
    icon = c.XTK_BADGE_ICON,
};

pub const ButtonStyle = enum(c_int) {
    standard = c.XTK_BUTTON_STANDARD,
    subtle = c.XTK_BUTTON_SUBTLE,
    text = c.XTK_BUTTON_TEXT,
    accent = c.XTK_BUTTON_ACCENT,
};

pub const CalendarDisplayMode = enum(c_int) {
    month = c.XTK_CALENDAR_DISPLAY_MONTH,
    year = c.XTK_CALENDAR_DISPLAY_YEAR,
    decade = c.XTK_CALENDAR_DISPLAY_DECADE,
};

pub const CalendarMode = enum(c_int) {
    single = c.XTK_CALENDAR_SINGLE,
    none = c.XTK_CALENDAR_NONE,
    multiple = c.XTK_CALENDAR_MULTIPLE,
};

pub const Casing = enum(c_int) {
    normal = c.XTK_CASING_NORMAL,
    lower = c.XTK_CASING_LOWER,
    upper = c.XTK_CASING_UPPER,
};

pub const ClickMode = enum(c_int) {
    release = c.XTK_CLICK_RELEASE,
    press = c.XTK_CLICK_PRESS,
    hover = c.XTK_CLICK_HOVER,
};

pub const Clock = enum(c_int) {
    system = c.XTK_CLOCK_SYSTEM,
    h12 = c.XTK_CLOCK_12H,
    h24 = c.XTK_CLOCK_24H,
};

pub const ConnectedKind = enum(c_int) {
    gravity = c.XTK_CONNECTED_GRAVITY,
    direct = c.XTK_CONNECTED_DIRECT,
    basic = c.XTK_CONNECTED_BASIC,
};

pub const DialogButton = enum(c_int) {
    none = c.XTK_DIALOG_BUTTON_NONE,
    primary = c.XTK_DIALOG_BUTTON_PRIMARY,
    secondary = c.XTK_DIALOG_BUTTON_SECONDARY,
    close = c.XTK_DIALOG_BUTTON_CLOSE,
};

pub const DropOperation = enum(c_int) {
    none = c.XTK_DROP_NONE,
    copy = c.XTK_DROP_COPY,
    move = c.XTK_DROP_MOVE,
    link = c.XTK_DROP_LINK,
};

pub const DynamicOverflowAction = enum(c_int) {
    adding = c.XTK_OVERFLOW_ADDING,
    removing = c.XTK_OVERFLOW_REMOVING,
};

pub const ElementLabel = enum(c_int) {
    default = c.XTK_ELEMENT_LABEL_DEFAULT,
    collapsed = c.XTK_ELEMENT_LABEL_COLLAPSED,
};

pub const ExpandDirection = enum(c_int) {
    down = c.XTK_EXPAND_DOWN,
    up = c.XTK_EXPAND_UP,
};

pub const FillRule = enum(c_int) {
    evenodd = c.XTK_FILL_EVENODD,
    nonzero = c.XTK_FILL_NONZERO,
};

pub const FlyoutPlacement = enum(c_int) {
    top = c.XTK_FLYOUT_PLACE_TOP,
    bottom = c.XTK_FLYOUT_PLACE_BOTTOM,
    left = c.XTK_FLYOUT_PLACE_LEFT,
    right = c.XTK_FLYOUT_PLACE_RIGHT,
    full = c.XTK_FLYOUT_PLACE_FULL,
    top_edge_left = c.XTK_FLYOUT_PLACE_TOP_EDGE_LEFT,
    top_edge_right = c.XTK_FLYOUT_PLACE_TOP_EDGE_RIGHT,
    bottom_edge_left = c.XTK_FLYOUT_PLACE_BOTTOM_EDGE_LEFT,
    bottom_edge_right = c.XTK_FLYOUT_PLACE_BOTTOM_EDGE_RIGHT,
    left_edge_top = c.XTK_FLYOUT_PLACE_LEFT_EDGE_TOP,
    left_edge_bottom = c.XTK_FLYOUT_PLACE_LEFT_EDGE_BOTTOM,
    right_edge_top = c.XTK_FLYOUT_PLACE_RIGHT_EDGE_TOP,
    right_edge_bottom = c.XTK_FLYOUT_PLACE_RIGHT_EDGE_BOTTOM,
    auto = c.XTK_FLYOUT_PLACE_AUTO,
};

pub const FlyoutShowMode = enum(c_int) {
    auto = c.XTK_FLYOUT_SHOW_AUTO,
    standard = c.XTK_FLYOUT_SHOW_STANDARD,
    transient = c.XTK_FLYOUT_SHOW_TRANSIENT,
    transient_dismiss_on_move_away = c.XTK_FLYOUT_SHOW_TRANSIENT_DISMISS_ON_MOVE_AWAY,
};

pub const FontStyle = enum(c_int) {
    normal = c.XTK_FONT_STYLE_NORMAL,
    oblique = c.XTK_FONT_STYLE_OBLIQUE,
    italic = c.XTK_FONT_STYLE_ITALIC,
};

pub const FontWeight = enum(c_int) {
    inherit = c.XTK_FONT_INHERIT,
    thin = c.XTK_FONT_THIN,
    extra_light = c.XTK_FONT_EXTRA_LIGHT,
    light = c.XTK_FONT_LIGHT,
    regular = c.XTK_FONT_REGULAR,
    medium = c.XTK_FONT_MEDIUM,
    semi_bold = c.XTK_FONT_SEMI_BOLD,
    bold = c.XTK_FONT_BOLD,
    extra_bold = c.XTK_FONT_EXTRA_BOLD,
    black = c.XTK_FONT_BLACK,
};

pub const HeadingLevel = enum(c_int) {
    none = c.XTK_HEADING_NONE,
    level1 = c.XTK_HEADING_LEVEL1,
    level2 = c.XTK_HEADING_LEVEL2,
    level3 = c.XTK_HEADING_LEVEL3,
    level4 = c.XTK_HEADING_LEVEL4,
    level5 = c.XTK_HEADING_LEVEL5,
    level6 = c.XTK_HEADING_LEVEL6,
    level7 = c.XTK_HEADING_LEVEL7,
    level8 = c.XTK_HEADING_LEVEL8,
    level9 = c.XTK_HEADING_LEVEL9,
};

pub const ImageStretch = enum(c_int) {
    none = c.XTK_IMAGE_NONE,
    fill = c.XTK_IMAGE_FILL,
    uniform = c.XTK_IMAGE_UNIFORM,
    uniform_to_fill = c.XTK_IMAGE_UNIFORM_TO_FILL,
};

pub const InfoBarSeverity = enum(c_int) {
    informational = c.XTK_INFOBAR_INFORMATIONAL,
    success = c.XTK_INFOBAR_SUCCESS,
    warning = c.XTK_INFOBAR_WARNING,
    @"error" = c.XTK_INFOBAR_ERROR,
};

pub const KeyCode = enum(c_int) {
    none = c.XTK_KEY_CODE_NONE,
    backspace = c.XTK_KEY_CODE_BACKSPACE,
    tab = c.XTK_KEY_CODE_TAB,
    enter = c.XTK_KEY_CODE_ENTER,
    shift = c.XTK_KEY_CODE_SHIFT,
    control = c.XTK_KEY_CODE_CONTROL,
    alt = c.XTK_KEY_CODE_ALT,
    meta = c.XTK_KEY_CODE_META,
    caps_lock = c.XTK_KEY_CODE_CAPS_LOCK,
    escape = c.XTK_KEY_CODE_ESCAPE,
    space = c.XTK_KEY_CODE_SPACE,
    page_up = c.XTK_KEY_CODE_PAGE_UP,
    page_down = c.XTK_KEY_CODE_PAGE_DOWN,
    end = c.XTK_KEY_CODE_END,
    home = c.XTK_KEY_CODE_HOME,
    left = c.XTK_KEY_CODE_LEFT,
    up = c.XTK_KEY_CODE_UP,
    right = c.XTK_KEY_CODE_RIGHT,
    down = c.XTK_KEY_CODE_DOWN,
    insert = c.XTK_KEY_CODE_INSERT,
    delete = c.XTK_KEY_CODE_DELETE,
    d0 = c.XTK_KEY_CODE_D0,
    d1 = c.XTK_KEY_CODE_D1,
    d2 = c.XTK_KEY_CODE_D2,
    d3 = c.XTK_KEY_CODE_D3,
    d4 = c.XTK_KEY_CODE_D4,
    d5 = c.XTK_KEY_CODE_D5,
    d6 = c.XTK_KEY_CODE_D6,
    d7 = c.XTK_KEY_CODE_D7,
    d8 = c.XTK_KEY_CODE_D8,
    d9 = c.XTK_KEY_CODE_D9,
    a = c.XTK_KEY_CODE_A,
    b = c.XTK_KEY_CODE_B,
    c = c.XTK_KEY_CODE_C,
    d = c.XTK_KEY_CODE_D,
    e = c.XTK_KEY_CODE_E,
    f = c.XTK_KEY_CODE_F,
    g = c.XTK_KEY_CODE_G,
    h = c.XTK_KEY_CODE_H,
    i = c.XTK_KEY_CODE_I,
    j = c.XTK_KEY_CODE_J,
    k = c.XTK_KEY_CODE_K,
    l = c.XTK_KEY_CODE_L,
    m = c.XTK_KEY_CODE_M,
    n = c.XTK_KEY_CODE_N,
    o = c.XTK_KEY_CODE_O,
    p = c.XTK_KEY_CODE_P,
    q = c.XTK_KEY_CODE_Q,
    r = c.XTK_KEY_CODE_R,
    s = c.XTK_KEY_CODE_S,
    t = c.XTK_KEY_CODE_T,
    u = c.XTK_KEY_CODE_U,
    v = c.XTK_KEY_CODE_V,
    w = c.XTK_KEY_CODE_W,
    x = c.XTK_KEY_CODE_X,
    y = c.XTK_KEY_CODE_Y,
    z = c.XTK_KEY_CODE_Z,
    numpad0 = c.XTK_KEY_CODE_NUMPAD0,
    numpad1 = c.XTK_KEY_CODE_NUMPAD1,
    numpad2 = c.XTK_KEY_CODE_NUMPAD2,
    numpad3 = c.XTK_KEY_CODE_NUMPAD3,
    numpad4 = c.XTK_KEY_CODE_NUMPAD4,
    numpad5 = c.XTK_KEY_CODE_NUMPAD5,
    numpad6 = c.XTK_KEY_CODE_NUMPAD6,
    numpad7 = c.XTK_KEY_CODE_NUMPAD7,
    numpad8 = c.XTK_KEY_CODE_NUMPAD8,
    numpad9 = c.XTK_KEY_CODE_NUMPAD9,
    multiply = c.XTK_KEY_CODE_MULTIPLY,
    add = c.XTK_KEY_CODE_ADD,
    subtract = c.XTK_KEY_CODE_SUBTRACT,
    decimal = c.XTK_KEY_CODE_DECIMAL,
    divide = c.XTK_KEY_CODE_DIVIDE,
    f1 = c.XTK_KEY_CODE_F1,
    f2 = c.XTK_KEY_CODE_F2,
    f3 = c.XTK_KEY_CODE_F3,
    f4 = c.XTK_KEY_CODE_F4,
    f5 = c.XTK_KEY_CODE_F5,
    f6 = c.XTK_KEY_CODE_F6,
    f7 = c.XTK_KEY_CODE_F7,
    f8 = c.XTK_KEY_CODE_F8,
    f9 = c.XTK_KEY_CODE_F9,
    f10 = c.XTK_KEY_CODE_F10,
    f11 = c.XTK_KEY_CODE_F11,
    f12 = c.XTK_KEY_CODE_F12,
    minus = c.XTK_KEY_CODE_MINUS,
    equal = c.XTK_KEY_CODE_EQUAL,
    bracket_left = c.XTK_KEY_CODE_BRACKET_LEFT,
    bracket_right = c.XTK_KEY_CODE_BRACKET_RIGHT,
    backslash = c.XTK_KEY_CODE_BACKSLASH,
    semicolon = c.XTK_KEY_CODE_SEMICOLON,
    quote = c.XTK_KEY_CODE_QUOTE,
    comma = c.XTK_KEY_CODE_COMMA,
    period = c.XTK_KEY_CODE_PERIOD,
    slash = c.XTK_KEY_CODE_SLASH,
    grave = c.XTK_KEY_CODE_GRAVE,
};

pub const LabelPosition = enum(c_int) {
    bottom = c.XTK_LABEL_BOTTOM,
    right = c.XTK_LABEL_RIGHT,
    collapsed = c.XTK_LABEL_COLLAPSED,
};

pub const Landmark = enum(c_int) {
    none = c.XTK_LANDMARK_NONE,
    custom = c.XTK_LANDMARK_CUSTOM,
    form = c.XTK_LANDMARK_FORM,
    main = c.XTK_LANDMARK_MAIN,
    navigation = c.XTK_LANDMARK_NAVIGATION,
    search = c.XTK_LANDMARK_SEARCH,
};

pub const LightDismissOverlay = enum(c_int) {
    auto = c.XTK_LIGHT_DISMISS_AUTO,
    on = c.XTK_LIGHT_DISMISS_ON,
    off = c.XTK_LIGHT_DISMISS_OFF,
};

pub const LineCap = enum(c_int) {
    flat = c.XTK_CAP_FLAT,
    round = c.XTK_CAP_ROUND,
    square = c.XTK_CAP_SQUARE,
    triangle = c.XTK_CAP_TRIANGLE,
};

pub const LineJoin = enum(c_int) {
    miter = c.XTK_JOIN_MITER,
    bevel = c.XTK_JOIN_BEVEL,
    round = c.XTK_JOIN_ROUND,
};

pub const ListSelMode = enum(c_int) {
    single = c.XTK_LIST_SELECT_SINGLE,
    none = c.XTK_LIST_SELECT_NONE,
    multiple = c.XTK_LIST_SELECT_MULTIPLE,
    extended = c.XTK_LIST_SELECT_EXTENDED,
};

pub const LiveSetting = enum(c_int) {
    off = c.XTK_LIVE_OFF,
    polite = c.XTK_LIVE_POLITE,
    assertive = c.XTK_LIVE_ASSERTIVE,
};

pub const MenuItemKind = enum(c_int) {
    normal = c.XTK_MENU_ITEM_NORMAL,
    toggle = c.XTK_MENU_ITEM_TOGGLE,
    radio = c.XTK_MENU_ITEM_RADIO,
};

pub const NavBackButton = enum(c_int) {
    auto = c.XTK_NAV_BACK_AUTO,
    visible = c.XTK_NAV_BACK_VISIBLE,
    collapsed = c.XTK_NAV_BACK_COLLAPSED,
};

pub const NavDisplayMode = enum(c_int) {
    minimal = c.XTK_NAV_DISPLAY_MINIMAL,
    compact = c.XTK_NAV_DISPLAY_COMPACT,
    expanded = c.XTK_NAV_DISPLAY_EXPANDED,
};

pub const NavKind = enum(c_int) {
    item = c.XTK_NAV_ITEM,
    header = c.XTK_NAV_HEADER,
    separator = c.XTK_NAV_SEPARATOR,
    footer = c.XTK_NAV_FOOTER,
    child = c.XTK_NAV_CHILD,
    footer_header = c.XTK_NAV_FOOTER_HEADER,
};

pub const NavPaneMode = enum(c_int) {
    auto = c.XTK_NAV_PANE_AUTO,
    left = c.XTK_NAV_PANE_LEFT,
    top = c.XTK_NAV_PANE_TOP,
    left_compact = c.XTK_NAV_PANE_LEFT_COMPACT,
    left_minimal = c.XTK_NAV_PANE_LEFT_MINIMAL,
};

pub const NavSlot = enum(c_int) {
    content = c.XTK_NAV_SLOT_CONTENT,
    header = c.XTK_NAV_SLOT_HEADER,
    custom = c.XTK_NAV_SLOT_CUSTOM,
    footer = c.XTK_NAV_SLOT_FOOTER,
    search = c.XTK_NAV_SLOT_SEARCH,
    page_header = c.XTK_NAV_SLOT_PAGE_HEADER,
    content_overlay = c.XTK_NAV_SLOT_CONTENT_OVERLAY,
};

pub const NavTitleBar = enum(c_int) {
    none = c.XTK_NAV_TITLE_BAR_NONE,
    compact = c.XTK_NAV_TITLE_BAR_COMPACT,
    tall = c.XTK_NAV_TITLE_BAR_TALL,
};

pub const NavTransitionKind = enum(c_int) {
    entrance = c.XTK_NAV_TRANSITION_ENTRANCE,
    slide_right = c.XTK_NAV_TRANSITION_SLIDE_RIGHT,
    slide_left = c.XTK_NAV_TRANSITION_SLIDE_LEFT,
    slide_bottom = c.XTK_NAV_TRANSITION_SLIDE_BOTTOM,
    drill_in = c.XTK_NAV_TRANSITION_DRILL_IN,
    suppress = c.XTK_NAV_TRANSITION_SUPPRESS,
};

pub const NumberValidation = enum(c_int) {
    overwrite = c.XTK_NUMBER_VALIDATE_OVERWRITE,
    disabled = c.XTK_NUMBER_VALIDATE_DISABLED,
};

pub const OverflowButton = enum(c_int) {
    auto = c.XTK_OVERFLOW_BUTTON_AUTO,
    visible = c.XTK_OVERFLOW_BUTTON_VISIBLE,
    collapsed = c.XTK_OVERFLOW_BUTTON_COLLAPSED,
};

pub const PagerButtonVis = enum(c_int) {
    visible = c.XTK_PAGER_BUTTON_VISIBLE,
    hidden_on_edge = c.XTK_PAGER_BUTTON_HIDDEN_ON_EDGE,
    hidden = c.XTK_PAGER_BUTTON_HIDDEN,
};

pub const PagerDisplayMode = enum(c_int) {
    auto = c.XTK_PAGER_DISPLAY_AUTO,
    combo_box = c.XTK_PAGER_DISPLAY_COMBO_BOX,
    number_box = c.XTK_PAGER_DISPLAY_NUMBER_BOX,
    button_panel = c.XTK_PAGER_DISPLAY_BUTTON_PANEL,
};

pub const PipsNavVis = enum(c_int) {
    collapsed = c.XTK_PIPS_NAV_COLLAPSED,
    visible = c.XTK_PIPS_NAV_VISIBLE,
    on_hover = c.XTK_PIPS_NAV_ON_HOVER,
};

pub const PipsWrap = enum(c_int) {
    none = c.XTK_PIPS_WRAP_NONE,
    wrap = c.XTK_PIPS_WRAP_WRAP,
};

pub const ProgressState = enum(c_int) {
    normal = c.XTK_PROGRESS_NORMAL,
    paused = c.XTK_PROGRESS_PAUSED,
    @"error" = c.XTK_PROGRESS_ERROR,
};

pub const PullDirection = enum(c_int) {
    top_to_bottom = c.XTK_PULL_TOP_TO_BOTTOM,
    left_to_right = c.XTK_PULL_LEFT_TO_RIGHT,
    right_to_left = c.XTK_PULL_RIGHT_TO_LEFT,
    bottom_to_top = c.XTK_PULL_BOTTOM_TO_TOP,
};

pub const RevealMode = enum(c_int) {
    peek = c.XTK_REVEAL_PEEK,
    hidden = c.XTK_REVEAL_HIDDEN,
    visible = c.XTK_REVEAL_VISIBLE,
};

pub const ScrollBarIndicator = enum(c_int) {
    none = c.XTK_SCROLLBAR_INDICATOR_NONE,
    touch = c.XTK_SCROLLBAR_INDICATOR_TOUCH,
    mouse = c.XTK_SCROLLBAR_INDICATOR_MOUSE,
};

pub const ScrollBarVis = enum(c_int) {
    auto = c.XTK_SCROLLBAR_VIS_AUTO,
    visible = c.XTK_SCROLLBAR_VIS_VISIBLE,
    hidden = c.XTK_SCROLLBAR_VIS_HIDDEN,
    disabled = c.XTK_SCROLLBAR_VIS_DISABLED,
};

pub const ScrollMode = enum(c_int) {
    enabled = c.XTK_SCROLL_MODE_ENABLED,
    disabled = c.XTK_SCROLL_MODE_DISABLED,
    auto = c.XTK_SCROLL_MODE_AUTO,
};

pub const SegmentedStyle = enum(c_int) {
    default = c.XTK_SEGMENTED_DEFAULT,
    pivot = c.XTK_SEGMENTED_PIVOT,
    button = c.XTK_SEGMENTED_BUTTON,
};

pub const SettingsAlign = enum(c_int) {
    right = c.XTK_SETTINGS_ALIGN_RIGHT,
    left = c.XTK_SETTINGS_ALIGN_LEFT,
    vertical = c.XTK_SETTINGS_ALIGN_VERTICAL,
};

pub const SettingsSlot = enum(c_int) {
    content = c.XTK_SETTINGS_SLOT_CONTENT,
    description = c.XTK_SETTINGS_SLOT_DESCRIPTION,
    header_content = c.XTK_SETTINGS_SLOT_HEADER_CONTENT,
    items_header = c.XTK_SETTINGS_SLOT_ITEMS_HEADER,
    items_footer = c.XTK_SETTINGS_SLOT_ITEMS_FOOTER,
};

pub const SliderSnap = enum(c_int) {
    step = c.XTK_SLIDER_SNAP_STEP,
    ticks = c.XTK_SLIDER_SNAP_TICKS,
};

pub const SortDirection = enum(c_int) {
    none = c.XTK_SORT_NONE,
    ascending = c.XTK_SORT_ASCENDING,
    descending = c.XTK_SORT_DESCENDING,
};

pub const Spectrum = enum(c_int) {
    hue_saturation = c.XTK_SPECTRUM_HUE_SATURATION,
    hue_value = c.XTK_SPECTRUM_HUE_VALUE,
    saturation_value = c.XTK_SPECTRUM_SATURATION_VALUE,
    value_hue = c.XTK_SPECTRUM_VALUE_HUE,
    saturation_hue = c.XTK_SPECTRUM_SATURATION_HUE,
    value_saturation = c.XTK_SPECTRUM_VALUE_SATURATION,
};

pub const SpectrumShape = enum(c_int) {
    box = c.XTK_SPECTRUM_BOX,
    ring = c.XTK_SPECTRUM_RING,
};

pub const SpinPlacement = enum(c_int) {
    hidden = c.XTK_SPIN_HIDDEN,
    compact = c.XTK_SPIN_COMPACT,
    @"inline" = c.XTK_SPIN_INLINE,
};

pub const SplitViewDisplayMode = enum(c_int) {
    @"inline" = c.XTK_SPLITVIEW_INLINE,
    compact_inline = c.XTK_SPLITVIEW_COMPACT_INLINE,
    overlay = c.XTK_SPLITVIEW_OVERLAY,
    compact_overlay = c.XTK_SPLITVIEW_COMPACT_OVERLAY,
};

pub const SplitViewPanePlacement = enum(c_int) {
    left = c.XTK_SPLITVIEW_LEFT,
    right = c.XTK_SPLITVIEW_RIGHT,
};

pub const StackDirection = enum(c_int) {
    column = c.XTK_STACK_COLUMN,
    row = c.XTK_STACK_ROW,
};

pub const Stretch = enum(c_int) {
    none = c.XTK_STRETCH_NONE,
    fill = c.XTK_STRETCH_FILL,
    uniform = c.XTK_STRETCH_UNIFORM,
    uniform_to_fill = c.XTK_STRETCH_UNIFORM_TO_FILL,
};

pub const TabCloseOverlay = enum(c_int) {
    auto = c.XTK_TAB_CLOSE_AUTO,
    on_hover = c.XTK_TAB_CLOSE_ON_HOVER,
    always = c.XTK_TAB_CLOSE_ALWAYS,
};

pub const TabNav = enum(c_int) {
    local = c.XTK_TAB_NAV_LOCAL,
    cycle = c.XTK_TAB_NAV_CYCLE,
    once = c.XTK_TAB_NAV_ONCE,
};

pub const TabWidthMode = enum(c_int) {
    equal = c.XTK_TAB_WIDTH_EQUAL,
    size_to_content = c.XTK_TAB_WIDTH_SIZE_TO_CONTENT,
    compact = c.XTK_TAB_WIDTH_COMPACT,
};

pub const TeachTipHeroPlacement = enum(c_int) {
    auto = c.XTK_TIP_HERO_AUTO,
    top = c.XTK_TIP_HERO_TOP,
    bottom = c.XTK_TIP_HERO_BOTTOM,
};

pub const TeachingTipPlacement = enum(c_int) {
    auto = c.XTK_TIP_PLACE_AUTO,
    top = c.XTK_TIP_PLACE_TOP,
    bottom = c.XTK_TIP_PLACE_BOTTOM,
    left = c.XTK_TIP_PLACE_LEFT,
    right = c.XTK_TIP_PLACE_RIGHT,
    top_right = c.XTK_TIP_PLACE_TOP_RIGHT,
    top_left = c.XTK_TIP_PLACE_TOP_LEFT,
    bottom_right = c.XTK_TIP_PLACE_BOTTOM_RIGHT,
    bottom_left = c.XTK_TIP_PLACE_BOTTOM_LEFT,
    left_top = c.XTK_TIP_PLACE_LEFT_TOP,
    left_bottom = c.XTK_TIP_PLACE_LEFT_BOTTOM,
    right_top = c.XTK_TIP_PLACE_RIGHT_TOP,
    right_bottom = c.XTK_TIP_PLACE_RIGHT_BOTTOM,
    center = c.XTK_TIP_PLACE_CENTER,
};

pub const TeachingTipTail = enum(c_int) {
    auto = c.XTK_TIP_TAIL_AUTO,
    visible = c.XTK_TIP_TAIL_VISIBLE,
    collapsed = c.XTK_TIP_TAIL_COLLAPSED,
};

pub const TextAlign = enum(c_int) {
    left = c.XTK_TEXT_LEFT,
    center = c.XTK_TEXT_CENTER,
    right = c.XTK_TEXT_RIGHT,
    justify = c.XTK_TEXT_JUSTIFY,
};

pub const TextTrim = enum(c_int) {
    none = c.XTK_TRIM_NONE,
    char = c.XTK_TRIM_CHAR,
    char_ellipsis = c.XTK_TRIM_CHAR_ELLIPSIS,
    word = c.XTK_TRIM_WORD,
    word_ellipsis = c.XTK_TRIM_WORD_ELLIPSIS,
    path_ellipsis = c.XTK_TRIM_PATH_ELLIPSIS,
};

pub const ThemeTransitionKind = enum(c_int) {
    none = c.XTK_THEME_TRANSITION_NONE,
    entrance = c.XTK_THEME_TRANSITION_ENTRANCE,
    add_delete = c.XTK_THEME_TRANSITION_ADD_DELETE,
    content = c.XTK_THEME_TRANSITION_CONTENT,
    reorder = c.XTK_THEME_TRANSITION_REORDER,
    popup = c.XTK_THEME_TRANSITION_POPUP,
};

pub const TickPlacement = enum(c_int) {
    @"inline" = c.XTK_TICK_INLINE,
    top_left = c.XTK_TICK_TOP_LEFT,
    bottom_right = c.XTK_TICK_BOTTOM_RIGHT,
    outside = c.XTK_TICK_OUTSIDE,
    none = c.XTK_TICK_NONE,
};

pub const TipSlot = enum(c_int) {
    hero = c.XTK_TIP_SLOT_HERO,
};

pub const TitleBarSlot = enum(c_int) {
    left_header = c.XTK_TITLE_BAR_SLOT_LEFT_HEADER,
    content = c.XTK_TITLE_BAR_SLOT_CONTENT,
    right_header = c.XTK_TITLE_BAR_SLOT_RIGHT_HEADER,
};

pub const TreeSelMode = enum(c_int) {
    single = c.XTK_TREE_SELECT_SINGLE,
    none = c.XTK_TREE_SELECT_NONE,
    multiple = c.XTK_TREE_SELECT_MULTIPLE,
};

pub const VerticalTipPlacement = enum(c_int) {
    right = c.XTK_VTIP_RIGHT,
    left = c.XTK_VTIP_LEFT,
    none = c.XTK_VTIP_NONE,
};

pub const Key = KeyCode;

pub const A11yFields = struct {
    pub const name = rt.PropOf(c.XTK_PROP_A11Y_NAME, []const u8);
    pub const id = rt.PropOf(c.XTK_PROP_A11Y_ID, []const u8);
    pub const help = rt.PropOf(c.XTK_PROP_A11Y_HELP, []const u8);
    pub const desc = rt.PropOf(c.XTK_PROP_A11Y_DESCRIPTION, []const u8);
    pub const status = rt.PropOf(c.XTK_PROP_A11Y_ITEM_STATUS, []const u8);
    pub const item = rt.PropOf(c.XTK_PROP_A11Y_ITEM_TYPE, []const u8);
    pub const ctype = rt.PropOf(c.XTK_PROP_A11Y_CONTROL_TYPE, []const u8);
    pub const accel = rt.PropOf(c.XTK_PROP_A11Y_ACCELERATOR, []const u8);
    pub const key = rt.PropOf(c.XTK_PROP_A11Y_ACCESS_KEY, []const u8);
    pub const landmark = rt.PropOf(c.XTK_PROP_A11Y_LANDMARK, Landmark);
    pub const landname = rt.PropOf(c.XTK_PROP_A11Y_LANDMARK_NAME, []const u8);
    pub const live = rt.PropOf(c.XTK_PROP_A11Y_LIVE, LiveSetting);
    pub const heading = rt.PropOf(c.XTK_PROP_A11Y_HEADING, HeadingLevel);
    pub const view = rt.PropOf(c.XTK_PROP_A11Y_VIEW, AccessView);
    pub const required = rt.PropOf(c.XTK_PROP_A11Y_REQUIRED, bool);
    pub const valid = rt.PropOf(c.XTK_PROP_A11Y_DATA_VALID, bool);
    pub const peripheral = rt.PropOf(c.XTK_PROP_A11Y_PERIPHERAL, bool);
    pub const dialog = rt.PropOf(c.XTK_PROP_A11Y_DIALOG, bool);
    pub const pos = rt.PropOf(c.XTK_PROP_A11Y_POSITION, i32);
    pub const size = rt.PropOf(c.XTK_PROP_A11Y_SIZE, i32);
    pub const level = rt.PropOf(c.XTK_PROP_A11Y_LEVEL, i32);
    pub const culture = rt.PropOf(c.XTK_PROP_A11Y_CULTURE, i32);
    pub const label = rt.PropOf(c.XTK_PROP_A11Y_LABELED_BY, []const u8);
    pub const described = rt.PropOf(c.XTK_PROP_A11Y_DESCRIBED_BY, []const u8);
    pub const flowsto = rt.PropOf(c.XTK_PROP_A11Y_FLOWS_TO, []const u8);
    pub const flowsfrom = rt.PropOf(c.XTK_PROP_A11Y_FLOWS_FROM, []const u8);
    pub const controls = rt.PropOf(c.XTK_PROP_A11Y_CONTROLLED, []const u8);
};

pub const schema = struct {
    pub const container = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const items = rt.PropOf(c.XTK_PROP_ALIGN_ITEMS, FlexAlign);
        pub const justify = rt.PropOf(c.XTK_PROP_JUSTIFY_CONTENT, FlexJustify);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const fill = rt.PropOf(c.XTK_PROP_FILL, bool);
        pub const fitw = rt.PropOf(c.XTK_PROP_FIT_WIDTH, bool);
        pub const fith = rt.PropOf(c.XTK_PROP_FIT_HEIGHT, bool);
        pub const wrap = rt.PropOf(c.XTK_PROP_WRAP, FlexWrap);
        pub const drop = rt.PropOf(c.XTK_PROP_DROP_OPERATION, DropOperation);
        pub const dragtext = rt.PropOf(c.XTK_PROP_DRAG_TEXT, []const u8);
        pub const dragfiles = rt.PropOf(c.XTK_PROP_DRAG_FILES, []const u8);
        pub const flow = rt.PropOf(c.XTK_PROP_FLOW_DIRECTION, Direction);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_draghover = rt.EventOf(c.XTK_EVENT_DRAG_HOVER, .bool);
        pub const on_dropfiles = rt.EventOf(c.XTK_EVENT_DROP_FILES, .str);
        pub const on_droptext = rt.EventOf(c.XTK_EVENT_DROP_TEXT, .str);
        pub const on_dragcompleted = rt.EventOf(c.XTK_EVENT_DRAG_COMPLETED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const text = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const fontsize = rt.PropOf(c.XTK_PROP_FONT_SIZE, f32);
        pub const fontweight = rt.PropOf(c.XTK_PROP_FONT_WEIGHT, FontWeight);
        pub const fontstyle = rt.PropOf(c.XTK_PROP_FONT_STYLE, FontStyle);
        pub const decorations = rt.PropOf(c.XTK_PROP_TEXT_DECORATIONS, i32);
        pub const textalign = rt.PropOf(c.XTK_PROP_TEXT_ALIGN, TextAlign);
        pub const fg = rt.PropOf(c.XTK_PROP_FOREGROUND, u32);
        pub const maxlines = rt.PropOf(c.XTK_PROP_MAX_LINES, i32);
        pub const trim = rt.PropOf(c.XTK_PROP_TEXT_TRIM, TextTrim);
        pub const textwrap = rt.PropOf(c.XTK_PROP_TEXT_WRAP, bool);
        pub const selectable = rt.PropOf(c.XTK_PROP_SELECTABLE, bool);
        pub const fontfamily = rt.PropOf(c.XTK_PROP_FONT_FAMILY, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const button = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const style = rt.PropOf(c.XTK_PROP_BUTTON_STYLE, ButtonStyle);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const toggle = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_BOOL, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const checkbox = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const indeterminate = rt.PropOf(c.XTK_PROP_INDETERMINATE, bool);
        pub const threestate = rt.PropOf(c.XTK_PROP_IS_THREE_STATE, bool);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_BOOL, .bool);
        pub const on_state = rt.EventOf(c.XTK_EVENT_CHANGE_I32, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const radio = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_BOOL, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const @"switch" = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const oncontent = rt.PropOf(c.XTK_PROP_ON_CONTENT, []const u8);
        pub const offcontent = rt.PropOf(c.XTK_PROP_OFF_CONTENT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_BOOL, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const slider = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const min = rt.PropOf(c.XTK_PROP_MIN_F32, f32);
        pub const max = rt.PropOf(c.XTK_PROP_MAX_F32, f32);
        pub const value = rt.PropOf(c.XTK_PROP_VALUE_F32, f32);
        pub const step = rt.PropOf(c.XTK_PROP_STEP_F32, f32);
        pub const tick = rt.PropOf(c.XTK_PROP_TICK_FREQUENCY, f32);
        pub const tickplace = rt.PropOf(c.XTK_PROP_TICK_PLACEMENT, TickPlacement);
        pub const snapsto = rt.PropOf(c.XTK_PROP_SLIDER_SNAPS_TO, SliderSnap);
        pub const smallchange = rt.PropOf(c.XTK_PROP_SMALL_CHANGE, f32);
        pub const largechange = rt.PropOf(c.XTK_PROP_LARGE_CHANGE, f32);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const range = rt.PropOf(c.XTK_PROP_IS_RANGE, bool);
        pub const rangestart = rt.PropOf(c.XTK_PROP_RANGE_START, f32);
        pub const rangeend = rt.PropOf(c.XTK_PROP_RANGE_END, f32);
        pub const reversed = rt.PropOf(c.XTK_PROP_DIRECTION_REVERSED, bool);
        pub const thumbtip = rt.PropOf(c.XTK_PROP_THUMB_TOOLTIP, bool);
        pub const vtip = rt.PropOf(c.XTK_PROP_VERTICAL_TIP_PLACEMENT, VerticalTipPlacement);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_F32, .f32);
        pub const on_range = rt.EventOf(c.XTK_EVENT_CHANGE_RANGE, .range);
        pub const on_thumbstart = rt.EventOf(c.XTK_EVENT_THUMB_DRAG_START, .i32);
        pub const on_thumbend = rt.EventOf(c.XTK_EVENT_THUMB_DRAG_END, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const textbox = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const multiline = rt.PropOf(c.XTK_PROP_MULTILINE, bool);
        pub const readonly = rt.PropOf(c.XTK_PROP_READ_ONLY, bool);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const description = rt.PropOf(c.XTK_PROP_DESCRIPTION, []const u8);
        pub const maxlength = rt.PropOf(c.XTK_PROP_MAX_LENGTH, i32);
        pub const textalign = rt.PropOf(c.XTK_PROP_TEXT_ALIGN, TextAlign);
        pub const textwrap = rt.PropOf(c.XTK_PROP_TEXT_WRAP, bool);
        pub const casing = rt.PropOf(c.XTK_PROP_CHARACTER_CASING, Casing);
        pub const selstart = rt.PropOf(c.XTK_PROP_SELECTION_START, i32);
        pub const sellength = rt.PropOf(c.XTK_PROP_SELECTION_LENGTH, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_STRING, .str);
        pub const on_selection = rt.EventOf(c.XTK_EVENT_SELECTION_CHANGED, .range);
        pub const on_paste = rt.EventOf(c.XTK_EVENT_PASTE, .str);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const scroll = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const items = rt.PropOf(c.XTK_PROP_ALIGN_ITEMS, FlexAlign);
        pub const justify = rt.PropOf(c.XTK_PROP_JUSTIFY_CONTENT, FlexJustify);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const fill = rt.PropOf(c.XTK_PROP_FILL, bool);
        pub const fitw = rt.PropOf(c.XTK_PROP_FIT_WIDTH, bool);
        pub const fith = rt.PropOf(c.XTK_PROP_FIT_HEIGHT, bool);
        pub const wrap = rt.PropOf(c.XTK_PROP_WRAP, FlexWrap);
        pub const x = rt.PropOf(c.XTK_PROP_SCROLL_X, f32);
        pub const y = rt.PropOf(c.XTK_PROP_SCROLL_Y, f32);
        pub const hbar = rt.PropOf(c.XTK_PROP_H_SCROLLBAR_VIS, ScrollBarVis);
        pub const vbar = rt.PropOf(c.XTK_PROP_V_SCROLLBAR_VIS, ScrollBarVis);
        pub const hmode = rt.PropOf(c.XTK_PROP_H_SCROLL_MODE, ScrollMode);
        pub const vmode = rt.PropOf(c.XTK_PROP_V_SCROLL_MODE, ScrollMode);
        pub const hanchor = rt.PropOf(c.XTK_PROP_H_ANCHOR_RATIO, f32);
        pub const vanchor = rt.PropOf(c.XTK_PROP_V_ANCHOR_RATIO, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_scroll = rt.EventOf(c.XTK_EVENT_SCROLL, .scroll);
        pub const on_scrollend = rt.EventOf(c.XTK_EVENT_SCROLL_COMPLETED, .scroll);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const image = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const src = rt.PropOf(c.XTK_PROP_IMAGE_SOURCE, u64);
        pub const fit = rt.PropOf(c.XTK_PROP_IMAGE_STRETCH, ImageStretch);
        pub const nl = rt.PropOf(c.XTK_PROP_NINE_GRID_LEFT, f32);
        pub const nt = rt.PropOf(c.XTK_PROP_NINE_GRID_TOP, f32);
        pub const nr = rt.PropOf(c.XTK_PROP_NINE_GRID_RIGHT, f32);
        pub const nb = rt.PropOf(c.XTK_PROP_NINE_GRID_BOTTOM, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_IMAGE_OPENED, .none);
        pub const on_failed = rt.EventOf(c.XTK_EVENT_IMAGE_FAILED, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const progress = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const min = rt.PropOf(c.XTK_PROP_MIN_F32, f32);
        pub const max = rt.PropOf(c.XTK_PROP_MAX_F32, f32);
        pub const value = rt.PropOf(c.XTK_PROP_VALUE_F32, f32);
        pub const indeterminate = rt.PropOf(c.XTK_PROP_INDETERMINATE, bool);
        pub const state = rt.PropOf(c.XTK_PROP_PROGRESS_STATE, ProgressState);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const border_width = rt.PropOf(c.XTK_PROP_PROGRESS_BORDER_WIDTH, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const list = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const itemh = rt.PropOf(c.XTK_PROP_ITEM_HEIGHT, f32);
        pub const itemw = rt.PropOf(c.XTK_PROP_ITEM_WIDTH, f32);
        pub const ncol = rt.PropOf(c.XTK_PROP_COLUMN_COUNT, i32);
        pub const mode = rt.PropOf(c.XTK_PROP_SELECTION_MODE, ListSelMode);
        pub const first = rt.PropOf(c.XTK_PROP_REALIZED_FIRST, i32);
        pub const rectsel = rt.PropOf(c.XTK_PROP_RECTANGLE_SELECTION, bool);
        pub const multicheck = rt.PropOf(c.XTK_PROP_MULTI_CHECKBOX, bool);
        pub const followfocus = rt.PropOf(c.XTK_PROP_SELECTION_FOLLOWS_FOCUS, bool);
        pub const cachelen = rt.PropOf(c.XTK_PROP_CACHE_LENGTH, f32);
        pub const contentw = rt.PropOf(c.XTK_PROP_CONTENT_WIDTH, f32);
        pub const x = rt.PropOf(c.XTK_PROP_SCROLL_X, f32);
        pub const y = rt.PropOf(c.XTK_PROP_SCROLL_Y, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const selranges = rt.PropOf(c.XTK_PROP_SELECTED_RANGES, []const SelRange);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_selectranges = rt.EventOf(c.XTK_EVENT_SELECT_RANGES, .ranges);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .i32);
        pub const on_scroll = rt.EventOf(c.XTK_EVENT_SCROLL, .scroll);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.Virtual;
        pub const groups = rt.Groups;
        pub const names = rt.ModelOf(.strings, []const u8);
    };
    pub const tab = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const card = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const items = rt.PropOf(c.XTK_PROP_ALIGN_ITEMS, FlexAlign);
        pub const justify = rt.PropOf(c.XTK_PROP_JUSTIFY_CONTENT, FlexJustify);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const fill = rt.PropOf(c.XTK_PROP_FILL, bool);
        pub const fitw = rt.PropOf(c.XTK_PROP_FIT_WIDTH, bool);
        pub const fith = rt.PropOf(c.XTK_PROP_FIT_HEIGHT, bool);
        pub const wrap = rt.PropOf(c.XTK_PROP_WRAP, FlexWrap);
        pub const drop = rt.PropOf(c.XTK_PROP_DROP_OPERATION, DropOperation);
        pub const dragtext = rt.PropOf(c.XTK_PROP_DRAG_TEXT, []const u8);
        pub const dragfiles = rt.PropOf(c.XTK_PROP_DRAG_FILES, []const u8);
        pub const flow = rt.PropOf(c.XTK_PROP_FLOW_DIRECTION, Direction);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_draghover = rt.EventOf(c.XTK_EVENT_DRAG_HOVER, .bool);
        pub const on_dropfiles = rt.EventOf(c.XTK_EVENT_DROP_FILES, .str);
        pub const on_droptext = rt.EventOf(c.XTK_EVENT_DROP_TEXT, .str);
        pub const on_dragcompleted = rt.EventOf(c.XTK_EVENT_DRAG_COMPLETED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const divider = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const canvas = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const dl = rt.BytesPropOf(c.XTK_PROP_CANVAS_DL);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const password = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const description = rt.PropOf(c.XTK_PROP_DESCRIPTION, []const u8);
        pub const maxlength = rt.PropOf(c.XTK_PROP_MAX_LENGTH, i32);
        pub const passwordchar = rt.PropOf(c.XTK_PROP_PASSWORD_CHAR, []const u8);
        pub const reveal = rt.PropOf(c.XTK_PROP_REVEAL_MODE, RevealMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_STRING, .str);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const number = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const value = rt.PropOf(c.XTK_PROP_VALUE_F64, f64);
        pub const min = rt.PropOf(c.XTK_PROP_MIN_F64, f64);
        pub const max = rt.PropOf(c.XTK_PROP_MAX_F64, f64);
        pub const step = rt.PropOf(c.XTK_PROP_STEP_F64, f64);
        pub const spin = rt.PropOf(c.XTK_PROP_SPIN_PLACEMENT, SpinPlacement);
        pub const largestep = rt.PropOf(c.XTK_PROP_LARGE_STEP_F64, f64);
        pub const validation = rt.PropOf(c.XTK_PROP_VALIDATION_MODE, NumberValidation);
        pub const wrapenabled = rt.PropOf(c.XTK_PROP_WRAP_ENABLED, bool);
        pub const expression = rt.PropOf(c.XTK_PROP_ACCEPTS_EXPRESSION, bool);
        pub const placeholder = rt.PropOf(c.XTK_PROP_PLACEHOLDER, []const u8);
        pub const textalign = rt.PropOf(c.XTK_PROP_TEXT_ALIGN, TextAlign);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const description = rt.PropOf(c.XTK_PROP_DESCRIPTION, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_F64, .f64);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const link = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const url = rt.PropOf(c.XTK_PROP_URL, []const u8);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const repeat = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const style = rt.PropOf(c.XTK_PROP_BUTTON_STYLE, ButtonStyle);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const delay = rt.PropOf(c.XTK_PROP_REPEAT_DELAY, i32);
        pub const interval = rt.PropOf(c.XTK_PROP_REPEAT_INTERVAL, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const progressring = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const min = rt.PropOf(c.XTK_PROP_MIN_F32, f32);
        pub const max = rt.PropOf(c.XTK_PROP_MAX_F32, f32);
        pub const value = rt.PropOf(c.XTK_PROP_VALUE_F32, f32);
        pub const indeterminate = rt.PropOf(c.XTK_PROP_INDETERMINATE, bool);
        pub const state = rt.PropOf(c.XTK_PROP_PROGRESS_STATE, ProgressState);
        pub const active = rt.PropOf(c.XTK_PROP_PROGRESS_ACTIVE, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const badge = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const badgemode = rt.PropOf(c.XTK_PROP_BADGE_MODE, BadgeMode);
        pub const value = rt.PropOf(c.XTK_PROP_BADGE_VALUE, i32);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const tooltip = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const placement = rt.PropOf(c.XTK_PROP_PLACEMENT, FlyoutPlacement);
        pub const showmode = rt.PropOf(c.XTK_PROP_SHOW_MODE, FlyoutShowMode);
        pub const overlaymode = rt.PropOf(c.XTK_PROP_OVERLAY_MODE, LightDismissOverlay);
        pub const openanim = rt.PropOf(c.XTK_PROP_OPEN_CLOSE_ANIM, bool);
        pub const offsetx = rt.PropOf(c.XTK_PROP_OFFSET_X, f32);
        pub const offsety = rt.PropOf(c.XTK_PROP_OFFSET_Y, f32);
        pub const targetid = rt.PropOf(c.XTK_PROP_TARGET_ID, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closed = rt.EventOf(c.XTK_EVENT_CLOSED, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const flyout = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const placement = rt.PropOf(c.XTK_PROP_PLACEMENT, FlyoutPlacement);
        pub const showmode = rt.PropOf(c.XTK_PROP_SHOW_MODE, FlyoutShowMode);
        pub const overlaymode = rt.PropOf(c.XTK_PROP_OVERLAY_MODE, LightDismissOverlay);
        pub const openanim = rt.PropOf(c.XTK_PROP_OPEN_CLOSE_ANIM, bool);
        pub const offsetx = rt.PropOf(c.XTK_PROP_OFFSET_X, f32);
        pub const offsety = rt.PropOf(c.XTK_PROP_OFFSET_Y, f32);
        pub const targetid = rt.PropOf(c.XTK_PROP_TARGET_ID, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_opening = rt.EventOf(c.XTK_EVENT_OPENING, .none);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closing = rt.EventOf(c.XTK_EVENT_CLOSING, .none);
        pub const on_closed = rt.EventOf(c.XTK_EVENT_CLOSED, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const menufly = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const placement = rt.PropOf(c.XTK_PROP_PLACEMENT, FlyoutPlacement);
        pub const showmode = rt.PropOf(c.XTK_PROP_SHOW_MODE, FlyoutShowMode);
        pub const overlaymode = rt.PropOf(c.XTK_PROP_OVERLAY_MODE, LightDismissOverlay);
        pub const openanim = rt.PropOf(c.XTK_PROP_OPEN_CLOSE_ANIM, bool);
        pub const offsetx = rt.PropOf(c.XTK_PROP_OFFSET_X, f32);
        pub const offsety = rt.PropOf(c.XTK_PROP_OFFSET_Y, f32);
        pub const targetid = rt.PropOf(c.XTK_PROP_TARGET_ID, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_opening = rt.EventOf(c.XTK_EVENT_OPENING, .none);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closing = rt.EventOf(c.XTK_EVENT_CLOSING, .none);
        pub const on_closed = rt.EventOf(c.XTK_EVENT_CLOSED, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const dropdown = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const style = rt.PropOf(c.XTK_PROP_BUTTON_STYLE, ButtonStyle);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const menu = rt.Menu;
    };
    pub const split = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const style = rt.PropOf(c.XTK_PROP_BUTTON_STYLE, ButtonStyle);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const menu = rt.Menu;
    };
    pub const combo = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const editable = rt.PropOf(c.XTK_PROP_IS_EDITABLE, bool);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const maxdropdownh = rt.PropOf(c.XTK_PROP_MAX_DROPDOWN_HEIGHT, f32);
        pub const textsearch = rt.PropOf(c.XTK_PROP_TEXT_SEARCH, bool);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const description = rt.PropOf(c.XTK_PROP_DESCRIPTION, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_submit = rt.EventOf(c.XTK_EVENT_SUBMIT_STRING, .str);
        pub const on_open = rt.EventOf(c.XTK_EVENT_OPEN, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.ModelOf(.strings, []const u8);
    };
    pub const expander = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const contenth = rt.PropOf(c.XTK_PROP_CONTENT_HEIGHT, f32);
        pub const direction = rt.PropOf(c.XTK_PROP_EXPAND_DIRECTION, ExpandDirection);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_toggle = rt.EventOf(c.XTK_EVENT_TOGGLE, .bool);
        pub const on_expanding = rt.EventOf(c.XTK_EVENT_EXPANDING, .none);
        pub const on_collapsed = rt.EventOf(c.XTK_EVENT_COLLAPSED, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const exphead = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const expbody = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const items = rt.PropOf(c.XTK_PROP_ALIGN_ITEMS, FlexAlign);
        pub const justify = rt.PropOf(c.XTK_PROP_JUSTIFY_CONTENT, FlexJustify);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const fill = rt.PropOf(c.XTK_PROP_FILL, bool);
        pub const fitw = rt.PropOf(c.XTK_PROP_FIT_WIDTH, bool);
        pub const fith = rt.PropOf(c.XTK_PROP_FIT_HEIGHT, bool);
        pub const wrap = rt.PropOf(c.XTK_PROP_WRAP, FlexWrap);
        pub const drop = rt.PropOf(c.XTK_PROP_DROP_OPERATION, DropOperation);
        pub const dragtext = rt.PropOf(c.XTK_PROP_DRAG_TEXT, []const u8);
        pub const dragfiles = rt.PropOf(c.XTK_PROP_DRAG_FILES, []const u8);
        pub const flow = rt.PropOf(c.XTK_PROP_FLOW_DIRECTION, Direction);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_draghover = rt.EventOf(c.XTK_EVENT_DRAG_HOVER, .bool);
        pub const on_dropfiles = rt.EventOf(c.XTK_EVENT_DROP_FILES, .str);
        pub const on_droptext = rt.EventOf(c.XTK_EVENT_DROP_TEXT, .str);
        pub const on_dragcompleted = rt.EventOf(c.XTK_EVENT_DRAG_COMPLETED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const infobar = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const message = rt.PropOf(c.XTK_PROP_MESSAGE, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const severity = rt.PropOf(c.XTK_PROP_SEVERITY, InfoBarSeverity);
        pub const closable = rt.PropOf(c.XTK_PROP_CLOSABLE, bool);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const iconvisible = rt.PropOf(c.XTK_PROP_ICON_VISIBLE, bool);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const action = rt.PropOf(c.XTK_PROP_ACTION_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_close = rt.EventOf(c.XTK_EVENT_CLOSE, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closing = rt.EventOf(c.XTK_EVENT_CLOSING, .none);
        pub const on_closed = rt.EventOf(c.XTK_EVENT_CLOSED, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const dialog = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const primary = rt.PropOf(c.XTK_PROP_PRIMARY_TEXT, []const u8);
        pub const secondary = rt.PropOf(c.XTK_PROP_SECONDARY_TEXT, []const u8);
        pub const close = rt.PropOf(c.XTK_PROP_CLOSE_TEXT, []const u8);
        pub const contenth = rt.PropOf(c.XTK_PROP_CONTENT_HEIGHT, f32);
        pub const default_button = rt.PropOf(c.XTK_PROP_DIALOG_DEFAULT_BUTTON, DialogButton);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const primary_enabled = rt.PropOf(c.XTK_PROP_PRIMARY_ENABLED, bool);
        pub const secondary_enabled = rt.PropOf(c.XTK_PROP_SECONDARY_ENABLED, bool);
        pub const full_size = rt.PropOf(c.XTK_PROP_FULL_SIZE, bool);
        pub const closable = rt.PropOf(c.XTK_PROP_CLOSABLE, bool);
        pub const defer_close = rt.PropOf(c.XTK_PROP_DEFER_CLOSE, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_close = rt.EventOf(c.XTK_EVENT_CLOSE, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closing = rt.EventOf(c.XTK_EVENT_CLOSING, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const dialogbody = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const items = rt.PropOf(c.XTK_PROP_ALIGN_ITEMS, FlexAlign);
        pub const justify = rt.PropOf(c.XTK_PROP_JUSTIFY_CONTENT, FlexJustify);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const fill = rt.PropOf(c.XTK_PROP_FILL, bool);
        pub const fitw = rt.PropOf(c.XTK_PROP_FIT_WIDTH, bool);
        pub const fith = rt.PropOf(c.XTK_PROP_FIT_HEIGHT, bool);
        pub const wrap = rt.PropOf(c.XTK_PROP_WRAP, FlexWrap);
        pub const drop = rt.PropOf(c.XTK_PROP_DROP_OPERATION, DropOperation);
        pub const dragtext = rt.PropOf(c.XTK_PROP_DRAG_TEXT, []const u8);
        pub const dragfiles = rt.PropOf(c.XTK_PROP_DRAG_FILES, []const u8);
        pub const flow = rt.PropOf(c.XTK_PROP_FLOW_DIRECTION, Direction);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_draghover = rt.EventOf(c.XTK_EVENT_DRAG_HOVER, .bool);
        pub const on_dropfiles = rt.EventOf(c.XTK_EVENT_DROP_FILES, .str);
        pub const on_droptext = rt.EventOf(c.XTK_EVENT_DROP_TEXT, .str);
        pub const on_dragcompleted = rt.EventOf(c.XTK_EVENT_DRAG_COMPLETED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const menubar = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const menuitem = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_BOOL, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const nav = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const display = rt.PropOf(c.XTK_PROP_DISPLAY_MODE, NavPaneMode);
        pub const settings_visible = rt.PropOf(c.XTK_PROP_SETTINGS_VISIBLE, bool);
        pub const pane_title = rt.PropOf(c.XTK_PROP_PANE_TITLE, []const u8);
        pub const always_show_header = rt.PropOf(c.XTK_PROP_ALWAYS_SHOW_HEADER, bool);
        pub const back_button = rt.PropOf(c.XTK_PROP_NAV_BACK_BUTTON, NavBackButton);
        pub const back_enabled = rt.PropOf(c.XTK_PROP_NAV_BACK_ENABLED, bool);
        pub const showtoggle = rt.PropOf(c.XTK_PROP_SHOW_PANE_TOGGLE, bool);
        pub const openlen = rt.PropOf(c.XTK_PROP_OPEN_PANE_LENGTH, f32);
        pub const compactlen = rt.PropOf(c.XTK_PROP_COMPACT_PANE_LENGTH, f32);
        pub const compactthresh = rt.PropOf(c.XTK_PROP_COMPACT_THRESHOLD, f32);
        pub const expandedthresh = rt.PropOf(c.XTK_PROP_EXPANDED_THRESHOLD, f32);
        pub const followfocus = rt.PropOf(c.XTK_PROP_SELECTION_FOLLOWS_FOCUS, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_backrequested = rt.EventOf(c.XTK_EVENT_BACK_REQUESTED, .none);
        pub const on_expand = rt.EventOf(c.XTK_EVENT_TREE_EXPAND, .index_bool);
        pub const on_opening = rt.EventOf(c.XTK_EVENT_OPENING, .none);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closing = rt.EventOf(c.XTK_EVENT_CLOSING, .none);
        pub const on_closed = rt.EventOf(c.XTK_EVENT_CLOSED, .none);
        pub const on_displaychanged = rt.EventOf(c.XTK_EVENT_DISPLAY_CHANGED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.ModelOf(.nav_items, NavItem);
        pub const window_titlebar = rt.ModelOf(.nav_titlebar, NavTitleBar);
        pub const app_title = rt.ModelOf(.nav_title, []const u8);
    };
    pub const navitem = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const tabs = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const addvisible = rt.PropOf(c.XTK_PROP_ADD_VISIBLE, bool);
        pub const widthmode = rt.PropOf(c.XTK_PROP_TAB_WIDTH_MODE, TabWidthMode);
        pub const closeoverlay = rt.PropOf(c.XTK_PROP_CLOSE_OVERLAY_MODE, TabCloseOverlay);
        pub const reorder = rt.PropOf(c.XTK_PROP_CAN_REORDER, bool);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_close = rt.EventOf(c.XTK_EVENT_CLOSE, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_move = rt.EventOf(c.XTK_EVENT_MOVE, .move);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.ModelOf(.tabs, rt.Tab);
    };
    pub const tabitem = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const listitem = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const listbox = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const itemh = rt.PropOf(c.XTK_PROP_ITEM_HEIGHT, f32);
        pub const itemw = rt.PropOf(c.XTK_PROP_ITEM_WIDTH, f32);
        pub const ncol = rt.PropOf(c.XTK_PROP_COLUMN_COUNT, i32);
        pub const mode = rt.PropOf(c.XTK_PROP_SELECTION_MODE, ListSelMode);
        pub const first = rt.PropOf(c.XTK_PROP_REALIZED_FIRST, i32);
        pub const rectsel = rt.PropOf(c.XTK_PROP_RECTANGLE_SELECTION, bool);
        pub const multicheck = rt.PropOf(c.XTK_PROP_MULTI_CHECKBOX, bool);
        pub const followfocus = rt.PropOf(c.XTK_PROP_SELECTION_FOLLOWS_FOCUS, bool);
        pub const cachelen = rt.PropOf(c.XTK_PROP_CACHE_LENGTH, f32);
        pub const contentw = rt.PropOf(c.XTK_PROP_CONTENT_WIDTH, f32);
        pub const x = rt.PropOf(c.XTK_PROP_SCROLL_X, f32);
        pub const y = rt.PropOf(c.XTK_PROP_SCROLL_Y, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const selranges = rt.PropOf(c.XTK_PROP_SELECTED_RANGES, []const SelRange);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_selectranges = rt.EventOf(c.XTK_EVENT_SELECT_RANGES, .ranges);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .i32);
        pub const on_scroll = rt.EventOf(c.XTK_EVENT_SCROLL, .scroll);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.Virtual;
        pub const names = rt.ModelOf(.strings, []const u8);
    };
    pub const gridview = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const itemh = rt.PropOf(c.XTK_PROP_ITEM_HEIGHT, f32);
        pub const itemw = rt.PropOf(c.XTK_PROP_ITEM_WIDTH, f32);
        pub const ncol = rt.PropOf(c.XTK_PROP_COLUMN_COUNT, i32);
        pub const mode = rt.PropOf(c.XTK_PROP_SELECTION_MODE, ListSelMode);
        pub const first = rt.PropOf(c.XTK_PROP_REALIZED_FIRST, i32);
        pub const rectsel = rt.PropOf(c.XTK_PROP_RECTANGLE_SELECTION, bool);
        pub const multicheck = rt.PropOf(c.XTK_PROP_MULTI_CHECKBOX, bool);
        pub const followfocus = rt.PropOf(c.XTK_PROP_SELECTION_FOLLOWS_FOCUS, bool);
        pub const cachelen = rt.PropOf(c.XTK_PROP_CACHE_LENGTH, f32);
        pub const contentw = rt.PropOf(c.XTK_PROP_CONTENT_WIDTH, f32);
        pub const x = rt.PropOf(c.XTK_PROP_SCROLL_X, f32);
        pub const y = rt.PropOf(c.XTK_PROP_SCROLL_Y, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const selranges = rt.PropOf(c.XTK_PROP_SELECTED_RANGES, []const SelRange);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_selectranges = rt.EventOf(c.XTK_EVENT_SELECT_RANGES, .ranges);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .i32);
        pub const on_scroll = rt.EventOf(c.XTK_EVENT_SCROLL, .scroll);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.Virtual;
        pub const groups = rt.Groups;
        pub const names = rt.ModelOf(.strings, []const u8);
    };
    pub const repeater = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const itemh = rt.PropOf(c.XTK_PROP_ITEM_HEIGHT, f32);
        pub const itemw = rt.PropOf(c.XTK_PROP_ITEM_WIDTH, f32);
        pub const ncol = rt.PropOf(c.XTK_PROP_COLUMN_COUNT, i32);
        pub const mode = rt.PropOf(c.XTK_PROP_SELECTION_MODE, ListSelMode);
        pub const first = rt.PropOf(c.XTK_PROP_REALIZED_FIRST, i32);
        pub const rectsel = rt.PropOf(c.XTK_PROP_RECTANGLE_SELECTION, bool);
        pub const multicheck = rt.PropOf(c.XTK_PROP_MULTI_CHECKBOX, bool);
        pub const followfocus = rt.PropOf(c.XTK_PROP_SELECTION_FOLLOWS_FOCUS, bool);
        pub const cachelen = rt.PropOf(c.XTK_PROP_CACHE_LENGTH, f32);
        pub const contentw = rt.PropOf(c.XTK_PROP_CONTENT_WIDTH, f32);
        pub const x = rt.PropOf(c.XTK_PROP_SCROLL_X, f32);
        pub const y = rt.PropOf(c.XTK_PROP_SCROLL_Y, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_scroll = rt.EventOf(c.XTK_EVENT_SCROLL, .scroll);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.Virtual;
    };
    pub const itemsview = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const itemh = rt.PropOf(c.XTK_PROP_ITEM_HEIGHT, f32);
        pub const itemw = rt.PropOf(c.XTK_PROP_ITEM_WIDTH, f32);
        pub const ncol = rt.PropOf(c.XTK_PROP_COLUMN_COUNT, i32);
        pub const mode = rt.PropOf(c.XTK_PROP_SELECTION_MODE, ListSelMode);
        pub const invoked = rt.PropOf(c.XTK_PROP_ITEM_INVOKED_ENABLED, bool);
        pub const multicheck = rt.PropOf(c.XTK_PROP_MULTI_CHECKBOX, bool);
        pub const followfocus = rt.PropOf(c.XTK_PROP_SELECTION_FOLLOWS_FOCUS, bool);
        pub const cachelen = rt.PropOf(c.XTK_PROP_CACHE_LENGTH, f32);
        pub const first = rt.PropOf(c.XTK_PROP_REALIZED_FIRST, i32);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const contentw = rt.PropOf(c.XTK_PROP_CONTENT_WIDTH, f32);
        pub const x = rt.PropOf(c.XTK_PROP_SCROLL_X, f32);
        pub const y = rt.PropOf(c.XTK_PROP_SCROLL_Y, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const selranges = rt.PropOf(c.XTK_PROP_SELECTED_RANGES, []const SelRange);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_selectranges = rt.EventOf(c.XTK_EVENT_SELECT_RANGES, .ranges);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .i32);
        pub const on_scroll = rt.EventOf(c.XTK_EVENT_SCROLL, .scroll);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.Virtual;
    };
    pub const flip = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const pips = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const maxvisible = rt.PropOf(c.XTK_PROP_MAX_VISIBLE, i32);
        pub const nav = rt.PropOf(c.XTK_PROP_NAV_VISIBILITY, PipsNavVis);
        pub const wrap = rt.PropOf(c.XTK_PROP_WRAP_MODE, PipsWrap);
        pub const prevvis = rt.PropOf(c.XTK_PROP_PREV_VISIBILITY, PipsNavVis);
        pub const nextvis = rt.PropOf(c.XTK_PROP_NEXT_VISIBILITY, PipsNavVis);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const suggest = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const maxlist = rt.PropOf(c.XTK_PROP_MAX_SUGGESTION_HEIGHT, f32);
        pub const updatetext = rt.PropOf(c.XTK_PROP_UPDATE_TEXT_ON_SELECT, bool);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const description = rt.PropOf(c.XTK_PROP_DESCRIPTION, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_STRING, .str);
        pub const on_query = rt.EventOf(c.XTK_EVENT_QUERY, .query);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_open = rt.EventOf(c.XTK_EVENT_OPEN, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.ModelOf(.strings, []const u8);
    };
    pub const togglesplit = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_BOOL, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const menu = rt.Menu;
    };
    pub const radiogroup = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const ncol = rt.PropOf(c.XTK_PROP_COLUMN_COUNT, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.RadioItems;
        pub const header = rt.RadioHeader;
    };
    pub const rating = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const value = rt.PropOf(c.XTK_PROP_VALUE_F64, f64);
        pub const max = rt.PropOf(c.XTK_PROP_MAX_F64, f64);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const placeholder = rt.PropOf(c.XTK_PROP_PLACEHOLDER_F64, f64);
        pub const initial = rt.PropOf(c.XTK_PROP_INITIAL_VALUE, i32);
        pub const clear = rt.PropOf(c.XTK_PROP_CLEAR_ENABLED, bool);
        pub const readonly = rt.PropOf(c.XTK_PROP_READ_ONLY, bool);
        pub const glyph = rt.PropOf(c.XTK_PROP_RATING_GLYPH, []const u8);
        pub const unsetglyph = rt.PropOf(c.XTK_PROP_RATING_UNSET_GLYPH, []const u8);
        pub const image = rt.PropOf(c.XTK_PROP_RATING_IMAGE, u64);
        pub const unsetimage = rt.PropOf(c.XTK_PROP_RATING_UNSET_IMAGE, u64);
        pub const placeholderglyph = rt.PropOf(c.XTK_PROP_RATING_PLACEHOLDER_GLYPH, []const u8);
        pub const placeholderimage = rt.PropOf(c.XTK_PROP_RATING_PLACEHOLDER_IMAGE, u64);
        pub const hoverglyph = rt.PropOf(c.XTK_PROP_RATING_HOVER_GLYPH, []const u8);
        pub const hoverimage = rt.PropOf(c.XTK_PROP_RATING_HOVER_IMAGE, u64);
        pub const hoverplaceholderglyph = rt.PropOf(c.XTK_PROP_RATING_HOVER_PLACEHOLDER_GLYPH, []const u8);
        pub const hoverplaceholderimage = rt.PropOf(c.XTK_PROP_RATING_HOVER_PLACEHOLDER_IMAGE, u64);
        pub const disabledglyph = rt.PropOf(c.XTK_PROP_RATING_DISABLED_GLYPH, []const u8);
        pub const disabledimage = rt.PropOf(c.XTK_PROP_RATING_DISABLED_IMAGE, u64);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_rating = rt.EventOf(c.XTK_EVENT_RATING_CHANGED, .rating);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const selector = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.ModelOf(.selector, rt.SelectorItem);
    };
    pub const selectoritem = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const breadcrumb = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_click = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.ModelOf(.strings, []const u8);
    };
    pub const crumb = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const teachtip = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const subtitle = rt.PropOf(c.XTK_PROP_SUBTITLE, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const action = rt.PropOf(c.XTK_PROP_ACTION_TEXT, []const u8);
        pub const actionaccent = rt.PropOf(c.XTK_PROP_ACTION_ACCENT, bool);
        pub const close = rt.PropOf(c.XTK_PROP_CLOSE_TEXT, []const u8);
        pub const placement = rt.PropOf(c.XTK_PROP_PLACEMENT, TeachingTipPlacement);
        pub const untargeted = rt.PropOf(c.XTK_PROP_UNTARGETED, bool);
        pub const lightdismiss = rt.PropOf(c.XTK_PROP_LIGHT_DISMISS, bool);
        pub const tail = rt.PropOf(c.XTK_PROP_TAIL_VISIBILITY, TeachingTipTail);
        pub const placementmargin = rt.PropOf(c.XTK_PROP_PLACEMENT_MARGIN, f32);
        pub const constrain = rt.PropOf(c.XTK_PROP_CONSTRAIN_TO_ROOT, bool);
        pub const heroplacement = rt.PropOf(c.XTK_PROP_HERO_PLACEMENT, TeachTipHeroPlacement);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_close = rt.EventOf(c.XTK_EVENT_CLOSE, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closing = rt.EventOf(c.XTK_EVENT_CLOSING, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const tree = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const itemh = rt.PropOf(c.XTK_PROP_ITEM_HEIGHT, f32);
        pub const first = rt.PropOf(c.XTK_PROP_REALIZED_FIRST, i32);
        pub const expandedglyph = rt.PropOf(c.XTK_PROP_EXPANDED_GLYPH, []const u8);
        pub const collapsedglyph = rt.PropOf(c.XTK_PROP_COLLAPSED_GLYPH, []const u8);
        pub const contentw = rt.PropOf(c.XTK_PROP_CONTENT_WIDTH, f32);
        pub const x = rt.PropOf(c.XTK_PROP_SCROLL_X, f32);
        pub const y = rt.PropOf(c.XTK_PROP_SCROLL_Y, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const mode = rt.PropOf(c.XTK_PROP_SELECTION_MODE, TreeSelMode);
        pub const cells = rt.PropOf(c.XTK_PROP_COLUMN_COUNT, i32);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .i32);
        pub const on_expand = rt.EventOf(c.XTK_EVENT_TREE_EXPAND, .index_bool);
        pub const on_select = rt.EventOf(c.XTK_EVENT_TREE_SELECT, .index_bool);
        pub const on_scroll = rt.EventOf(c.XTK_EVENT_SCROLL, .scroll);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const item = rt.Virtual;
        pub const items = rt.ModelOf(.tree, rt.TreeNode);
    };
    pub const treeitem = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const refresh = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const direction = rt.PropOf(c.XTK_PROP_PULL_DIRECTION, PullDirection);
        pub const visualizer = rt.PropOf(c.XTK_PROP_VISUALIZER_SIZE, f32);
        pub const threshold = rt.PropOf(c.XTK_PROP_THRESHOLD_RATIO, f32);
        pub const refreshing = rt.PropOf(c.XTK_PROP_REFRESHING, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_refresh = rt.EventOf(c.XTK_EVENT_REFRESH, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const avatar = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const text = rt.PropOf(c.XTK_PROP_TEXT, []const u8);
        pub const initials = rt.PropOf(c.XTK_PROP_INITIALS, []const u8);
        pub const src = rt.PropOf(c.XTK_PROP_IMAGE_SOURCE, u64);
        pub const badgeglyph = rt.PropOf(c.XTK_PROP_BADGE_GLYPH, []const u8);
        pub const badgevalue = rt.PropOf(c.XTK_PROP_BADGE_VALUE, i32);
        pub const badgeimage = rt.PropOf(c.XTK_PROP_BADGE_IMAGE_SOURCE, u64);
        pub const badgetext = rt.PropOf(c.XTK_PROP_BADGE_TEXT, []const u8);
        pub const group = rt.PropOf(c.XTK_PROP_IS_GROUP, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const fit = rt.PropOf(c.XTK_PROP_IMAGE_STRETCH, ImageStretch);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const pager = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const display = rt.PropOf(c.XTK_PROP_DISPLAY_MODE, PagerDisplayMode);
        pub const first = rt.PropOf(c.XTK_PROP_FIRST_BUTTON, PagerButtonVis);
        pub const prev = rt.PropOf(c.XTK_PROP_PREVIOUS_BUTTON, PagerButtonVis);
        pub const next = rt.PropOf(c.XTK_PROP_NEXT_BUTTON, PagerButtonVis);
        pub const last = rt.PropOf(c.XTK_PROP_LAST_BUTTON, PagerButtonVis);
        pub const prefix = rt.PropOf(c.XTK_PROP_PREFIX, []const u8);
        pub const suffix = rt.PropOf(c.XTK_PROP_SUFFIX, []const u8);
        pub const hideends = rt.PropOf(c.XTK_PROP_HIDE_ENDS, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const splitview = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const fill = rt.PropOf(c.XTK_PROP_FILL, bool);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const display = rt.PropOf(c.XTK_PROP_DISPLAY_MODE, SplitViewDisplayMode);
        pub const placement = rt.PropOf(c.XTK_PROP_PANE_PLACEMENT, SplitViewPanePlacement);
        pub const openlen = rt.PropOf(c.XTK_PROP_OPEN_PANE_LENGTH, f32);
        pub const compactlen = rt.PropOf(c.XTK_PROP_COMPACT_PANE_LENGTH, f32);
        pub const overlaymode = rt.PropOf(c.XTK_PROP_OVERLAY_MODE, LightDismissOverlay);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_open = rt.EventOf(c.XTK_EVENT_OPEN, .bool);
        pub const on_opening = rt.EventOf(c.XTK_EVENT_OPENING, .none);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closing = rt.EventOf(c.XTK_EVENT_CLOSING, .none);
        pub const on_closed = rt.EventOf(c.XTK_EVENT_CLOSED, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const splitpane = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const items = rt.PropOf(c.XTK_PROP_ALIGN_ITEMS, FlexAlign);
        pub const justify = rt.PropOf(c.XTK_PROP_JUSTIFY_CONTENT, FlexJustify);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const fill = rt.PropOf(c.XTK_PROP_FILL, bool);
        pub const fitw = rt.PropOf(c.XTK_PROP_FIT_WIDTH, bool);
        pub const fith = rt.PropOf(c.XTK_PROP_FIT_HEIGHT, bool);
        pub const wrap = rt.PropOf(c.XTK_PROP_WRAP, FlexWrap);
        pub const drop = rt.PropOf(c.XTK_PROP_DROP_OPERATION, DropOperation);
        pub const dragtext = rt.PropOf(c.XTK_PROP_DRAG_TEXT, []const u8);
        pub const dragfiles = rt.PropOf(c.XTK_PROP_DRAG_FILES, []const u8);
        pub const flow = rt.PropOf(c.XTK_PROP_FLOW_DIRECTION, Direction);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_draghover = rt.EventOf(c.XTK_EVENT_DRAG_HOVER, .bool);
        pub const on_dropfiles = rt.EventOf(c.XTK_EVENT_DROP_FILES, .str);
        pub const on_droptext = rt.EventOf(c.XTK_EVENT_DROP_TEXT, .str);
        pub const on_dragcompleted = rt.EventOf(c.XTK_EVENT_DRAG_COMPLETED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const splitbody = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const items = rt.PropOf(c.XTK_PROP_ALIGN_ITEMS, FlexAlign);
        pub const justify = rt.PropOf(c.XTK_PROP_JUSTIFY_CONTENT, FlexJustify);
        pub const gap = rt.PropOf(c.XTK_PROP_GAP, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const fill = rt.PropOf(c.XTK_PROP_FILL, bool);
        pub const fitw = rt.PropOf(c.XTK_PROP_FIT_WIDTH, bool);
        pub const fith = rt.PropOf(c.XTK_PROP_FIT_HEIGHT, bool);
        pub const wrap = rt.PropOf(c.XTK_PROP_WRAP, FlexWrap);
        pub const drop = rt.PropOf(c.XTK_PROP_DROP_OPERATION, DropOperation);
        pub const dragtext = rt.PropOf(c.XTK_PROP_DRAG_TEXT, []const u8);
        pub const dragfiles = rt.PropOf(c.XTK_PROP_DRAG_FILES, []const u8);
        pub const flow = rt.PropOf(c.XTK_PROP_FLOW_DIRECTION, Direction);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_draghover = rt.EventOf(c.XTK_EVENT_DRAG_HOVER, .bool);
        pub const on_dropfiles = rt.EventOf(c.XTK_EVENT_DROP_FILES, .str);
        pub const on_droptext = rt.EventOf(c.XTK_EVENT_DROP_TEXT, .str);
        pub const on_dragcompleted = rt.EventOf(c.XTK_EVENT_DRAG_COMPLETED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const titlebar = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const subtitle = rt.PropOf(c.XTK_PROP_SUBTITLE, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const iconimage = rt.PropOf(c.XTK_PROP_IMAGE_SOURCE, u64);
        pub const showback = rt.PropOf(c.XTK_PROP_SHOW_BACK, bool);
        pub const backdisabled = rt.PropOf(c.XTK_PROP_BACK_DISABLED, bool);
        pub const showtoggle = rt.PropOf(c.XTK_PROP_SHOW_PANE_TOGGLE, bool);
        pub const integrate = rt.PropOf(c.XTK_PROP_INTEGRATE_WINDOW, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_toggle = rt.EventOf(c.XTK_EVENT_TOGGLE, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const scrollbar = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const min = rt.PropOf(c.XTK_PROP_MIN_F64, f64);
        pub const max = rt.PropOf(c.XTK_PROP_MAX_F64, f64);
        pub const value = rt.PropOf(c.XTK_PROP_VALUE_F64, f64);
        pub const viewport = rt.PropOf(c.XTK_PROP_VIEWPORT_SIZE, f64);
        pub const smallchange = rt.PropOf(c.XTK_PROP_SMALL_CHANGE, f32);
        pub const largechange = rt.PropOf(c.XTK_PROP_LARGE_CHANGE, f32);
        pub const indicator = rt.PropOf(c.XTK_PROP_INDICATOR_MODE, ScrollBarIndicator);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_F64, .f64);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const looping = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const itemh = rt.PropOf(c.XTK_PROP_ITEM_HEIGHT, f32);
        pub const itemw = rt.PropOf(c.XTK_PROP_ITEM_WIDTH, f32);
        pub const wrap = rt.PropOf(c.XTK_PROP_SHOULD_LOOP, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.ModelOf(.strings, []const u8);
    };
    pub const datepicker = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const date = rt.PropOf(c.XTK_PROP_DATE, i32);
        pub const minyear = rt.PropOf(c.XTK_PROP_MIN_YEAR, i32);
        pub const maxyear = rt.PropOf(c.XTK_PROP_MAX_YEAR, i32);
        pub const dayvisible = rt.PropOf(c.XTK_PROP_DAY_VISIBLE, bool);
        pub const monthvisible = rt.PropOf(c.XTK_PROP_MONTH_VISIBLE, bool);
        pub const yearvisible = rt.PropOf(c.XTK_PROP_YEAR_VISIBLE, bool);
        pub const dayformat = rt.PropOf(c.XTK_PROP_DAY_FORMAT, []const u8);
        pub const monthformat = rt.PropOf(c.XTK_PROP_MONTH_FORMAT, []const u8);
        pub const yearformat = rt.PropOf(c.XTK_PROP_YEAR_FORMAT, []const u8);
        pub const calendarid = rt.PropOf(c.XTK_PROP_CALENDAR_ID, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_value = rt.EventOf(c.XTK_EVENT_VALUE_CHANGED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const timepicker = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const header = rt.PropOf(c.XTK_PROP_HEADER, []const u8);
        pub const time = rt.PropOf(c.XTK_PROP_TIME, i32);
        pub const clock = rt.PropOf(c.XTK_PROP_CLOCK, Clock);
        pub const step = rt.PropOf(c.XTK_PROP_MINUTE_INCREMENT, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_value = rt.EventOf(c.XTK_EVENT_VALUE_CHANGED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const calendar = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const date = rt.PropOf(c.XTK_PROP_DATE, i32);
        pub const mode = rt.PropOf(c.XTK_PROP_SELECTION_MODE, CalendarMode);
        pub const display = rt.PropOf(c.XTK_PROP_DISPLAY_MODE, CalendarDisplayMode);
        pub const mindate = rt.PropOf(c.XTK_PROP_MIN_DATE, i32);
        pub const maxdate = rt.PropOf(c.XTK_PROP_MAX_DATE, i32);
        pub const firstday = rt.PropOf(c.XTK_PROP_FIRST_DAY, i32);
        pub const weeks = rt.PropOf(c.XTK_PROP_WEEKS_IN_VIEW, i32);
        pub const outofscope = rt.PropOf(c.XTK_PROP_OUT_OF_SCOPE_ENABLED, bool);
        pub const todayhighlighted = rt.PropOf(c.XTK_PROP_TODAY_HIGHLIGHTED, bool);
        pub const grouplabel = rt.PropOf(c.XTK_PROP_GROUP_LABEL_VISIBLE, bool);
        pub const dayofweekformat = rt.PropOf(c.XTK_PROP_DAY_OF_WEEK_FORMAT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const selecteddates = rt.PropOf(c.XTK_PROP_SELECTED_DATES, []const i32);
        pub const blackoutdates = rt.PropOf(c.XTK_PROP_BLACKOUT_DATES, []const i32);
        pub const densities = rt.PropOf(c.XTK_PROP_DENSITY_BARS, []const Density);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_date = rt.EventOf(c.XTK_EVENT_DATE_SELECT, .index_bool);
        pub const on_displaychanged = rt.EventOf(c.XTK_EVENT_DISPLAY_CHANGED, .i32);
        pub const on_visiblerange = rt.EventOf(c.XTK_EVENT_REALIZE, .date_range);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const colorpicker = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const color = rt.PropOf(c.XTK_PROP_COLOR, u32);
        pub const prevcolor = rt.PropOf(c.XTK_PROP_PREV_COLOR, u32);
        pub const hasprevcolor = rt.PropOf(c.XTK_PROP_HAS_PREV_COLOR, bool);
        pub const alpha = rt.PropOf(c.XTK_PROP_ALPHA_ENABLED, bool);
        pub const morebutton = rt.PropOf(c.XTK_PROP_MORE_BUTTON_VISIBLE, bool);
        pub const spectrumvis = rt.PropOf(c.XTK_PROP_SPECTRUM_VISIBLE, bool);
        pub const previewvis = rt.PropOf(c.XTK_PROP_COLOR_PREVIEW_VISIBLE, bool);
        pub const slidervis = rt.PropOf(c.XTK_PROP_COLOR_SLIDER_VISIBLE, bool);
        pub const alphaslidervis = rt.PropOf(c.XTK_PROP_ALPHA_SLIDER_VISIBLE, bool);
        pub const channelinputvis = rt.PropOf(c.XTK_PROP_CHANNEL_INPUT_VISIBLE, bool);
        pub const alphainputvis = rt.PropOf(c.XTK_PROP_ALPHA_INPUT_VISIBLE, bool);
        pub const hexinputvis = rt.PropOf(c.XTK_PROP_HEX_INPUT_VISIBLE, bool);
        pub const spectrum = rt.PropOf(c.XTK_PROP_SPECTRUM, Spectrum);
        pub const spectrumshape = rt.PropOf(c.XTK_PROP_SPECTRUM_SHAPE, SpectrumShape);
        pub const minhue = rt.PropOf(c.XTK_PROP_MIN_HUE, i32);
        pub const maxhue = rt.PropOf(c.XTK_PROP_MAX_HUE, i32);
        pub const minsat = rt.PropOf(c.XTK_PROP_MIN_SATURATION, i32);
        pub const maxsat = rt.PropOf(c.XTK_PROP_MAX_SATURATION, i32);
        pub const minval = rt.PropOf(c.XTK_PROP_MIN_VALUE, i32);
        pub const maxval = rt.PropOf(c.XTK_PROP_MAX_VALUE, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_value = rt.EventOf(c.XTK_EVENT_VALUE_CHANGED, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const colheader = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const x = rt.PropOf(c.XTK_PROP_SCROLL_X, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_scroll = rt.EventOf(c.XTK_EVENT_SCROLL, .scroll);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const colitem = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const minw = rt.PropOf(c.XTK_PROP_MIN_WIDTH, f32);
        pub const maxw = rt.PropOf(c.XTK_PROP_MAX_WIDTH, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const textalign = rt.PropOf(c.XTK_PROP_TEXT_ALIGN, TextAlign);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const resizable = rt.PropOf(c.XTK_PROP_RESIZABLE, bool);
        pub const sort = rt.PropOf(c.XTK_PROP_SORT_DIRECTION, SortDirection);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_resize = rt.EventOf(c.XTK_EVENT_RESIZE, .f32);
        pub const on_fit = rt.EventOf(c.XTK_EVENT_FIT, .none);
        pub const on_reorder = rt.EventOf(c.XTK_EVENT_REORDER, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const commandbar = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const open = rt.PropOf(c.XTK_PROP_OPEN, bool);
        pub const sticky = rt.PropOf(c.XTK_PROP_IS_STICKY, bool);
        pub const mode = rt.PropOf(c.XTK_PROP_CLOSED_DISPLAY_MODE, AppBarMode);
        pub const labels = rt.PropOf(c.XTK_PROP_DEFAULT_LABEL_POSITION, LabelPosition);
        pub const more = rt.PropOf(c.XTK_PROP_OVERFLOW_BUTTON_VISIBILITY, OverflowButton);
        pub const dynamic = rt.PropOf(c.XTK_PROP_DYNAMIC_OVERFLOW, bool);
        pub const flat = rt.PropOf(c.XTK_PROP_FLAT, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_open = rt.EventOf(c.XTK_EVENT_OPEN, .bool);
        pub const on_opening = rt.EventOf(c.XTK_EVENT_OPENING, .none);
        pub const on_opened = rt.EventOf(c.XTK_EVENT_OPENED, .none);
        pub const on_closing = rt.EventOf(c.XTK_EVENT_CLOSING, .none);
        pub const on_closed = rt.EventOf(c.XTK_EVENT_CLOSED, .none);
        pub const on_overflowchanging = rt.EventOf(c.XTK_EVENT_OVERFLOW_CHANGING, .i32);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const appbarbutton = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const labelpos = rt.PropOf(c.XTK_PROP_LABEL_POSITION, ElementLabel);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const secondary = rt.PropOf(c.XTK_PROP_SECONDARY, bool);
        pub const order = rt.PropOf(c.XTK_PROP_DYNAMIC_OVERFLOW_ORDER, i32);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const menu = rt.Menu;
    };
    pub const appbartoggle = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const labelpos = rt.PropOf(c.XTK_PROP_LABEL_POSITION, ElementLabel);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const secondary = rt.PropOf(c.XTK_PROP_SECONDARY, bool);
        pub const order = rt.PropOf(c.XTK_PROP_DYNAMIC_OVERFLOW_ORDER, i32);
        pub const clickmode = rt.PropOf(c.XTK_PROP_CLICK_MODE, ClickMode);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_change = rt.EventOf(c.XTK_EVENT_CHANGE_BOOL, .bool);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const appbarsep = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const secondary = rt.PropOf(c.XTK_PROP_SECONDARY, bool);
        pub const order = rt.PropOf(c.XTK_PROP_DYNAMIC_OVERFLOW_ORDER, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const appbarelement = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const pl = rt.PropOf(c.XTK_PROP_PADDING_LEFT, f32);
        pub const pt = rt.PropOf(c.XTK_PROP_PADDING_TOP, f32);
        pub const pr = rt.PropOf(c.XTK_PROP_PADDING_RIGHT, f32);
        pub const pb = rt.PropOf(c.XTK_PROP_PADDING_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const secondary = rt.PropOf(c.XTK_PROP_SECONDARY, bool);
        pub const order = rt.PropOf(c.XTK_PROP_DYNAMIC_OVERFLOW_ORDER, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const p = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const px = rt.ShortOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_RIGHT });
        pub const py = rt.ShortOf(.{ c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_BOTTOM });
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const padding = rt.QuadOf(.{ c.XTK_PROP_PADDING_LEFT, c.XTK_PROP_PADDING_TOP, c.XTK_PROP_PADDING_RIGHT, c.XTK_PROP_PADDING_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const groupheader = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const navslot = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const slot = rt.PropOf(c.XTK_PROP_NAV_SLOT, NavSlot);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const titleslot = rt.PropOf(c.XTK_PROP_NAV_SLOT, TitleBarSlot);
        pub const settingsslot = rt.PropOf(c.XTK_PROP_NAV_SLOT, SettingsSlot);
        pub const tipslot = rt.PropOf(c.XTK_PROP_NAV_SLOT, TipSlot);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const frame = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const shrink = rt.PropOf(c.XTK_PROP_SHRINK, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const transition = rt.PropOf(c.XTK_PROP_FRAME_TRANSITION, NavTransitionKind);
        pub const is_back = rt.PropOf(c.XTK_PROP_FRAME_BACK, bool);
        pub const page_key = rt.PropOf(c.XTK_PROP_FRAME_PAGE_KEY, i32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const fonticon = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const fontfamily = rt.PropOf(c.XTK_PROP_FONT_FAMILY, []const u8);
        pub const fontsize = rt.PropOf(c.XTK_PROP_FONT_SIZE, f32);
        pub const fontweight = rt.PropOf(c.XTK_PROP_FONT_WEIGHT, FontWeight);
        pub const fg = rt.PropOf(c.XTK_PROP_FOREGROUND, u32);
        pub const mirrorrtl = rt.PropOf(c.XTK_PROP_MIRROR_RTL, bool);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const rectangle = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const fill = rt.PropOf(c.XTK_PROP_SHAPE_FILL, u32);
        pub const stroke = rt.PropOf(c.XTK_PROP_SHAPE_STROKE, u32);
        pub const strokewidth = rt.PropOf(c.XTK_PROP_STROKE_WIDTH, f32);
        pub const stretch = rt.PropOf(c.XTK_PROP_SHAPE_STRETCH, Stretch);
        pub const startcap = rt.PropOf(c.XTK_PROP_STROKE_START_CAP, LineCap);
        pub const endcap = rt.PropOf(c.XTK_PROP_STROKE_END_CAP, LineCap);
        pub const dashcap = rt.PropOf(c.XTK_PROP_STROKE_DASH_CAP, LineCap);
        pub const linejoin = rt.PropOf(c.XTK_PROP_STROKE_JOIN, LineJoin);
        pub const miterlimit = rt.PropOf(c.XTK_PROP_STROKE_MITER_LIMIT, f32);
        pub const dashoffset = rt.PropOf(c.XTK_PROP_STROKE_DASH_OFFSET, f32);
        pub const rx = rt.PropOf(c.XTK_PROP_RADIUS_X, f32);
        pub const ry = rt.PropOf(c.XTK_PROP_RADIUS_Y, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const fillgrad = rt.PropOf(c.XTK_PROP_SHAPE_FILL_GRAD, LinearGrad);
        pub const strokegrad = rt.PropOf(c.XTK_PROP_SHAPE_STROKE_GRAD, LinearGrad);
        pub const dasharray = rt.PropOf(c.XTK_PROP_STROKE_DASH_ARRAY, []const f32);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const ellipse = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const fill = rt.PropOf(c.XTK_PROP_SHAPE_FILL, u32);
        pub const stroke = rt.PropOf(c.XTK_PROP_SHAPE_STROKE, u32);
        pub const strokewidth = rt.PropOf(c.XTK_PROP_STROKE_WIDTH, f32);
        pub const stretch = rt.PropOf(c.XTK_PROP_SHAPE_STRETCH, Stretch);
        pub const startcap = rt.PropOf(c.XTK_PROP_STROKE_START_CAP, LineCap);
        pub const endcap = rt.PropOf(c.XTK_PROP_STROKE_END_CAP, LineCap);
        pub const dashcap = rt.PropOf(c.XTK_PROP_STROKE_DASH_CAP, LineCap);
        pub const linejoin = rt.PropOf(c.XTK_PROP_STROKE_JOIN, LineJoin);
        pub const miterlimit = rt.PropOf(c.XTK_PROP_STROKE_MITER_LIMIT, f32);
        pub const dashoffset = rt.PropOf(c.XTK_PROP_STROKE_DASH_OFFSET, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const fillgrad = rt.PropOf(c.XTK_PROP_SHAPE_FILL_GRAD, LinearGrad);
        pub const strokegrad = rt.PropOf(c.XTK_PROP_SHAPE_STROKE_GRAD, LinearGrad);
        pub const dasharray = rt.PropOf(c.XTK_PROP_STROKE_DASH_ARRAY, []const f32);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const line = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const fill = rt.PropOf(c.XTK_PROP_SHAPE_FILL, u32);
        pub const stroke = rt.PropOf(c.XTK_PROP_SHAPE_STROKE, u32);
        pub const strokewidth = rt.PropOf(c.XTK_PROP_STROKE_WIDTH, f32);
        pub const stretch = rt.PropOf(c.XTK_PROP_SHAPE_STRETCH, Stretch);
        pub const startcap = rt.PropOf(c.XTK_PROP_STROKE_START_CAP, LineCap);
        pub const endcap = rt.PropOf(c.XTK_PROP_STROKE_END_CAP, LineCap);
        pub const dashcap = rt.PropOf(c.XTK_PROP_STROKE_DASH_CAP, LineCap);
        pub const linejoin = rt.PropOf(c.XTK_PROP_STROKE_JOIN, LineJoin);
        pub const miterlimit = rt.PropOf(c.XTK_PROP_STROKE_MITER_LIMIT, f32);
        pub const dashoffset = rt.PropOf(c.XTK_PROP_STROKE_DASH_OFFSET, f32);
        pub const x1 = rt.PropOf(c.XTK_PROP_LINE_X1, f32);
        pub const y1 = rt.PropOf(c.XTK_PROP_LINE_Y1, f32);
        pub const x2 = rt.PropOf(c.XTK_PROP_LINE_X2, f32);
        pub const y2 = rt.PropOf(c.XTK_PROP_LINE_Y2, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const fillgrad = rt.PropOf(c.XTK_PROP_SHAPE_FILL_GRAD, LinearGrad);
        pub const strokegrad = rt.PropOf(c.XTK_PROP_SHAPE_STROKE_GRAD, LinearGrad);
        pub const dasharray = rt.PropOf(c.XTK_PROP_STROKE_DASH_ARRAY, []const f32);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const polyline = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const fill = rt.PropOf(c.XTK_PROP_SHAPE_FILL, u32);
        pub const stroke = rt.PropOf(c.XTK_PROP_SHAPE_STROKE, u32);
        pub const strokewidth = rt.PropOf(c.XTK_PROP_STROKE_WIDTH, f32);
        pub const stretch = rt.PropOf(c.XTK_PROP_SHAPE_STRETCH, Stretch);
        pub const startcap = rt.PropOf(c.XTK_PROP_STROKE_START_CAP, LineCap);
        pub const endcap = rt.PropOf(c.XTK_PROP_STROKE_END_CAP, LineCap);
        pub const dashcap = rt.PropOf(c.XTK_PROP_STROKE_DASH_CAP, LineCap);
        pub const linejoin = rt.PropOf(c.XTK_PROP_STROKE_JOIN, LineJoin);
        pub const miterlimit = rt.PropOf(c.XTK_PROP_STROKE_MITER_LIMIT, f32);
        pub const dashoffset = rt.PropOf(c.XTK_PROP_STROKE_DASH_OFFSET, f32);
        pub const fillrule = rt.PropOf(c.XTK_PROP_FILL_RULE, FillRule);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const fillgrad = rt.PropOf(c.XTK_PROP_SHAPE_FILL_GRAD, LinearGrad);
        pub const strokegrad = rt.PropOf(c.XTK_PROP_SHAPE_STROKE_GRAD, LinearGrad);
        pub const dasharray = rt.PropOf(c.XTK_PROP_STROKE_DASH_ARRAY, []const f32);
        pub const points = rt.PropOf(c.XTK_PROP_SHAPE_POINTS, []const Point);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const polygon = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const fill = rt.PropOf(c.XTK_PROP_SHAPE_FILL, u32);
        pub const stroke = rt.PropOf(c.XTK_PROP_SHAPE_STROKE, u32);
        pub const strokewidth = rt.PropOf(c.XTK_PROP_STROKE_WIDTH, f32);
        pub const stretch = rt.PropOf(c.XTK_PROP_SHAPE_STRETCH, Stretch);
        pub const startcap = rt.PropOf(c.XTK_PROP_STROKE_START_CAP, LineCap);
        pub const endcap = rt.PropOf(c.XTK_PROP_STROKE_END_CAP, LineCap);
        pub const dashcap = rt.PropOf(c.XTK_PROP_STROKE_DASH_CAP, LineCap);
        pub const linejoin = rt.PropOf(c.XTK_PROP_STROKE_JOIN, LineJoin);
        pub const miterlimit = rt.PropOf(c.XTK_PROP_STROKE_MITER_LIMIT, f32);
        pub const dashoffset = rt.PropOf(c.XTK_PROP_STROKE_DASH_OFFSET, f32);
        pub const fillrule = rt.PropOf(c.XTK_PROP_FILL_RULE, FillRule);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const fillgrad = rt.PropOf(c.XTK_PROP_SHAPE_FILL_GRAD, LinearGrad);
        pub const strokegrad = rt.PropOf(c.XTK_PROP_SHAPE_STROKE_GRAD, LinearGrad);
        pub const dasharray = rt.PropOf(c.XTK_PROP_STROKE_DASH_ARRAY, []const f32);
        pub const points = rt.PropOf(c.XTK_PROP_SHAPE_POINTS, []const Point);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const path = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const fill = rt.PropOf(c.XTK_PROP_SHAPE_FILL, u32);
        pub const stroke = rt.PropOf(c.XTK_PROP_SHAPE_STROKE, u32);
        pub const strokewidth = rt.PropOf(c.XTK_PROP_STROKE_WIDTH, f32);
        pub const stretch = rt.PropOf(c.XTK_PROP_SHAPE_STRETCH, Stretch);
        pub const startcap = rt.PropOf(c.XTK_PROP_STROKE_START_CAP, LineCap);
        pub const endcap = rt.PropOf(c.XTK_PROP_STROKE_END_CAP, LineCap);
        pub const dashcap = rt.PropOf(c.XTK_PROP_STROKE_DASH_CAP, LineCap);
        pub const linejoin = rt.PropOf(c.XTK_PROP_STROKE_JOIN, LineJoin);
        pub const miterlimit = rt.PropOf(c.XTK_PROP_STROKE_MITER_LIMIT, f32);
        pub const dashoffset = rt.PropOf(c.XTK_PROP_STROKE_DASH_OFFSET, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const fillgrad = rt.PropOf(c.XTK_PROP_SHAPE_FILL_GRAD, LinearGrad);
        pub const strokegrad = rt.PropOf(c.XTK_PROP_SHAPE_STROKE_GRAD, LinearGrad);
        pub const dasharray = rt.PropOf(c.XTK_PROP_STROKE_DASH_ARRAY, []const f32);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const segmented = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const sel = rt.PropOf(c.XTK_PROP_SELECTED_INDEX, i32);
        pub const nitem = rt.PropOf(c.XTK_PROP_ITEM_COUNT, i32);
        pub const dir = rt.PropOf(c.XTK_PROP_ORIENTATION, StackDirection);
        pub const mode = rt.PropOf(c.XTK_PROP_SELECTION_MODE, ListSelMode);
        pub const style = rt.PropOf(c.XTK_PROP_SEGMENTED_STYLE, SegmentedStyle);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const selranges = rt.PropOf(c.XTK_PROP_SELECTED_RANGES, []const SelRange);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_select = rt.EventOf(c.XTK_EVENT_SELECT, .i32);
        pub const on_selectranges = rt.EventOf(c.XTK_EVENT_SELECT_RANGES, .ranges);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
        pub const items = rt.ModelOf(.segments, rt.Segment);
    };
    pub const segitem = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const selected = rt.PropOf(c.XTK_PROP_SELECTED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const checked = rt.PropOf(c.XTK_PROP_CHECKED, bool);
        pub const menukind = rt.PropOf(c.XTK_PROP_MENU_ITEM_KIND, MenuItemKind);
        pub const groupname = rt.PropOf(c.XTK_PROP_GROUP_NAME, []const u8);
        pub const accel = rt.PropOf(c.XTK_PROP_ACCELERATOR_TEXT, []const u8);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const settingscard = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const description = rt.PropOf(c.XTK_PROP_DESCRIPTION, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const clickable = rt.PropOf(c.XTK_PROP_CLICK_ENABLED, bool);
        pub const actionicon = rt.PropOf(c.XTK_PROP_ACTION_ICON, []const u8);
        pub const actiontip = rt.PropOf(c.XTK_PROP_ACTION_TOOLTIP, []const u8);
        pub const actionvisible = rt.PropOf(c.XTK_PROP_ACTION_VISIBLE, bool);
        pub const @"align" = rt.PropOf(c.XTK_PROP_CONTENT_ALIGN, SettingsAlign);
        pub const wrapwidth = rt.PropOf(c.XTK_PROP_WRAP_THRESHOLD, f32);
        pub const noiconwidth = rt.PropOf(c.XTK_PROP_WRAP_NO_ICON_THRESHOLD, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_invoke = rt.EventOf(c.XTK_EVENT_INVOKE, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
    pub const settingsexpander = struct {
        pub const key = rt.Key;
        pub const focus = rt.Focus;
        pub const children = rt.Children;
        pub const context_menu = rt.Menu;
        pub const popup = rt.Children;
        pub const w = rt.PropOf(c.XTK_PROP_WIDTH, f32);
        pub const h = rt.PropOf(c.XTK_PROP_HEIGHT, f32);
        pub const grow = rt.PropOf(c.XTK_PROP_GROW, f32);
        pub const alignself = rt.PropOf(c.XTK_PROP_ALIGN_SELF, FlexAlign);
        pub const ml = rt.PropOf(c.XTK_PROP_MARGIN_LEFT, f32);
        pub const mt = rt.PropOf(c.XTK_PROP_MARGIN_TOP, f32);
        pub const mr = rt.PropOf(c.XTK_PROP_MARGIN_RIGHT, f32);
        pub const mb = rt.PropOf(c.XTK_PROP_MARGIN_BOTTOM, f32);
        pub const tip = rt.PropOf(c.XTK_PROP_TOOLTIP, []const u8);
        pub const lang = rt.PropOf(c.XTK_PROP_LANG, []const u8);
        pub const icon = rt.PropOf(c.XTK_PROP_ICON, []const u8);
        pub const description = rt.PropOf(c.XTK_PROP_DESCRIPTION, []const u8);
        pub const enabled = rt.PropOf(c.XTK_PROP_ENABLED, bool);
        pub const expanded = rt.PropOf(c.XTK_PROP_EXPANDED, bool);
        pub const wrapwidth = rt.PropOf(c.XTK_PROP_WRAP_THRESHOLD, f32);
        pub const noiconwidth = rt.PropOf(c.XTK_PROP_WRAP_NO_ICON_THRESHOLD, f32);
        pub const tabstop = rt.PropOf(c.XTK_PROP_TAB_STOP, bool);
        pub const tabindex = rt.PropOf(c.XTK_PROP_TAB_INDEX, i32);
        pub const tabnav = rt.PropOf(c.XTK_PROP_TAB_NAV, TabNav);
        pub const m = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const mx = rt.ShortOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_RIGHT });
        pub const my = rt.ShortOf(.{ c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_BOTTOM });
        pub const margin = rt.QuadOf(.{ c.XTK_PROP_MARGIN_LEFT, c.XTK_PROP_MARGIN_TOP, c.XTK_PROP_MARGIN_RIGHT, c.XTK_PROP_MARGIN_BOTTOM });
        pub const a11y = rt.A11yOf(A11yFields);
        pub const on_toggle = rt.EventOf(c.XTK_EVENT_TOGGLE, .bool);
        pub const on_expanding = rt.EventOf(c.XTK_EVENT_EXPANDING, .none);
        pub const on_collapsed = rt.EventOf(c.XTK_EVENT_COLLAPSED, .none);
        pub const on_keydown = rt.KeyEventOf(c.XTK_EVENT_KEY_DOWN, KeyEvent);
        pub const on_keyup = rt.KeyEventOf(c.XTK_EVENT_KEY_UP, KeyEvent);
    };
};

pub fn container(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.container, c.XTK_CTRL_CONTAINER, &c.flux_ctrl_container, opts);
    return rt.kids(ui, e, children);
}

pub fn text(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.text, c.XTK_CTRL_TEXT, &c.flux_ctrl_text, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn button(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.button, c.XTK_CTRL_BUTTON, &c.flux_ctrl_button, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn toggle(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.toggle, c.XTK_CTRL_TOGGLE, &c.flux_ctrl_toggle, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn checkbox(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.checkbox, c.XTK_CTRL_CHECKBOX, &c.flux_ctrl_checkbox, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn radio(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.radio, c.XTK_CTRL_RADIO, &c.flux_ctrl_radio, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn toggleswitch(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.@"switch", c.XTK_CTRL_SWITCH, &c.flux_ctrl_switch, opts);
    return e;
}

pub fn slider(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.slider, c.XTK_CTRL_SLIDER, &c.flux_ctrl_slider, opts);
    return e;
}

pub fn textbox(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.textbox, c.XTK_CTRL_TEXTBOX, &c.flux_ctrl_textbox, opts);
    rt.primary(ui, e, c.XTK_PROP_PLACEHOLDER, label);
    return e;
}

pub fn scroll(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.scroll, c.XTK_CTRL_SCROLL, &c.flux_ctrl_scroll, opts);
    if (!@hasField(@TypeOf(opts), "fill")) rt.boolProp(ui, e, c.XTK_PROP_FILL, true);
    if (!@hasField(@TypeOf(opts), "items")) rt.enumProp(ui, e, c.XTK_PROP_ALIGN_ITEMS, c.XENT_FLEX_ALIGN_STRETCH);
    return rt.kids(ui, e, children);
}

pub fn image(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.image, c.XTK_CTRL_IMAGE, &c.flux_ctrl_image, opts);
    return e;
}

pub fn progress(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.progress, c.XTK_CTRL_PROGRESS, &c.flux_ctrl_progress, opts);
    return e;
}

pub fn list(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.list, c.XTK_CTRL_LIST, &c.flux_ctrl_list, opts);
    return rt.kids(ui, e, children);
}

pub fn tab(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.tab, c.XTK_CTRL_TAB, &c.flux_ctrl_tab, opts);
    return e;
}

pub fn card(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.card, c.XTK_CTRL_CARD, &c.flux_ctrl_card, opts);
    if (!@hasField(@TypeOf(opts), "fill")) rt.boolProp(ui, e, c.XTK_PROP_FILL, false);
    return rt.kids(ui, e, children);
}

pub fn divider(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.divider, c.XTK_CTRL_DIVIDER, &c.flux_ctrl_divider, opts);
    return e;
}

pub fn canvas(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.canvas, c.XTK_CTRL_CANVAS, &c.flux_ctrl_canvas, opts);
    return rt.kids(ui, e, children);
}

pub fn password(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.password, c.XTK_CTRL_PASSWORD, &c.flux_ctrl_password, opts);
    rt.primary(ui, e, c.XTK_PROP_PLACEHOLDER, label);
    return e;
}

pub fn number(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.number, c.XTK_CTRL_NUMBER, &c.flux_ctrl_number, opts);
    return e;
}

pub fn link(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.link, c.XTK_CTRL_LINK, &c.flux_ctrl_link, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn repeat(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.repeat, c.XTK_CTRL_REPEAT, &c.flux_ctrl_repeat, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn progressring(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.progressring, c.XTK_CTRL_PROGRESSRING, &c.flux_ctrl_progressring, opts);
    return e;
}

pub fn badge(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.badge, c.XTK_CTRL_BADGE, &c.flux_ctrl_badge, opts);
    return e;
}

pub fn tooltip(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.tooltip, c.XTK_CTRL_TOOLTIP, &c.flux_ctrl_tooltip, opts);
    return rt.kids(ui, e, children);
}

pub fn flyout(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.flyout, c.XTK_CTRL_FLYOUT, &c.flux_ctrl_flyout, opts);
    return rt.kids(ui, e, children);
}

pub fn menufly(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.menufly, c.XTK_CTRL_MENUFLY, &c.flux_ctrl_menufly, opts);
    return rt.kids(ui, e, children);
}

pub fn dropdown(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.dropdown, c.XTK_CTRL_DROPDOWN, &c.flux_ctrl_dropdown, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn split(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.split, c.XTK_CTRL_SPLIT, &c.flux_ctrl_split, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn combo(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.combo, c.XTK_CTRL_COMBO, &c.flux_ctrl_combo, opts);
    rt.primary(ui, e, c.XTK_PROP_PLACEHOLDER, label);
    return e;
}

pub fn expander(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.expander, c.XTK_CTRL_EXPANDER, &c.flux_ctrl_expander, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn exphead(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.exphead, c.XTK_CTRL_EXPHEAD, &c.flux_ctrl_exphead, opts);
    return rt.kids(ui, e, children);
}

pub fn expbody(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.expbody, c.XTK_CTRL_EXPBODY, &c.flux_ctrl_expbody, opts);
    return rt.kids(ui, e, children);
}

pub fn infobar(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.infobar, c.XTK_CTRL_INFOBAR, &c.flux_ctrl_infobar, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn dialog(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.dialog, c.XTK_CTRL_DIALOG, &c.flux_ctrl_dialog, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn dialogbody(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.dialogbody, c.XTK_CTRL_DIALOGBODY, &c.flux_ctrl_dialogbody, opts);
    return rt.kids(ui, e, children);
}

pub fn menubar(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.menubar, c.XTK_CTRL_MENUBAR, &c.flux_ctrl_menubar, opts);
    return rt.kids(ui, e, children);
}

pub fn menuitem(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.menuitem, c.XTK_CTRL_MENUITEM, &c.flux_ctrl_menuitem, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn nav(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.nav, c.XTK_CTRL_NAV, &c.flux_ctrl_nav, opts);
    return rt.kids(ui, e, children);
}

pub fn navitem(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.navitem, c.XTK_CTRL_NAVITEM, &c.flux_ctrl_navitem, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn tabs(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.tabs, c.XTK_CTRL_TABS, &c.flux_ctrl_tabs, opts);
    return rt.kids(ui, e, children);
}

pub fn tabitem(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.tabitem, c.XTK_CTRL_TABITEM, &c.flux_ctrl_tabitem, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn listitem(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.listitem, c.XTK_CTRL_LISTITEM, &c.flux_ctrl_listitem, opts);
    return rt.kids(ui, e, children);
}

pub fn listbox(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.listbox, c.XTK_CTRL_LISTBOX, &c.flux_ctrl_listbox, opts);
    return rt.kids(ui, e, children);
}

pub fn gridview(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.gridview, c.XTK_CTRL_GRIDVIEW, &c.flux_ctrl_gridview, opts);
    return rt.kids(ui, e, children);
}

pub fn repeater(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.repeater, c.XTK_CTRL_REPEATER, &c.flux_ctrl_repeater, opts);
    return rt.kids(ui, e, children);
}

pub fn itemsview(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.itemsview, c.XTK_CTRL_ITEMSVIEW, &c.flux_ctrl_itemsview, opts);
    return rt.kids(ui, e, children);
}

pub fn flip(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.flip, c.XTK_CTRL_FLIP, &c.flux_ctrl_flip, opts);
    return rt.kids(ui, e, children);
}

pub fn pips(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.pips, c.XTK_CTRL_PIPS, &c.flux_ctrl_pips, opts);
    return e;
}

pub fn suggest(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.suggest, c.XTK_CTRL_SUGGEST, &c.flux_ctrl_suggest, opts);
    rt.primary(ui, e, c.XTK_PROP_PLACEHOLDER, label);
    return e;
}

pub fn togglesplit(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.togglesplit, c.XTK_CTRL_TOGGLESPLIT, &c.flux_ctrl_togglesplit, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn radiogroup(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.radiogroup, c.XTK_CTRL_RADIOGROUP, &c.flux_ctrl_radiogroup, opts);
    return rt.kids(ui, e, children);
}

pub fn rating(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.rating, c.XTK_CTRL_RATING, &c.flux_ctrl_rating, opts);
    return e;
}

pub fn selector(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.selector, c.XTK_CTRL_SELECTOR, &c.flux_ctrl_selector, opts);
    return rt.kids(ui, e, children);
}

pub fn selectoritem(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.selectoritem, c.XTK_CTRL_SELECTORITEM, &c.flux_ctrl_selectoritem, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn breadcrumb(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.breadcrumb, c.XTK_CTRL_BREADCRUMB, &c.flux_ctrl_breadcrumb, opts);
    return rt.kids(ui, e, children);
}

pub fn crumb(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.crumb, c.XTK_CTRL_CRUMB, &c.flux_ctrl_crumb, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn teachtip(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.teachtip, c.XTK_CTRL_TEACHTIP, &c.flux_ctrl_teachtip, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn tree(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.tree, c.XTK_CTRL_TREE, &c.flux_ctrl_tree, opts);
    return rt.kids(ui, e, children);
}

pub fn treeitem(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.treeitem, c.XTK_CTRL_TREEITEM, &c.flux_ctrl_treeitem, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn refresh(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.refresh, c.XTK_CTRL_REFRESH, &c.flux_ctrl_refresh, opts);
    return rt.kids(ui, e, children);
}

pub fn avatar(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.avatar, c.XTK_CTRL_AVATAR, &c.flux_ctrl_avatar, opts);
    return e;
}

pub fn pager(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.pager, c.XTK_CTRL_PAGER, &c.flux_ctrl_pager, opts);
    return e;
}

pub fn splitview(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.splitview, c.XTK_CTRL_SPLITVIEW, &c.flux_ctrl_splitview, opts);
    return rt.kids(ui, e, children);
}

pub fn splitpane(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.splitpane, c.XTK_CTRL_SPLITPANE, &c.flux_ctrl_splitpane, opts);
    return rt.kids(ui, e, children);
}

pub fn splitbody(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.splitbody, c.XTK_CTRL_SPLITBODY, &c.flux_ctrl_splitbody, opts);
    return rt.kids(ui, e, children);
}

pub fn titlebar(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.titlebar, c.XTK_CTRL_TITLEBAR, &c.flux_ctrl_titlebar, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn scrollbar(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.scrollbar, c.XTK_CTRL_SCROLLBAR, &c.flux_ctrl_scrollbar, opts);
    return e;
}

pub fn looping(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.looping, c.XTK_CTRL_LOOPING, &c.flux_ctrl_looping, opts);
    return e;
}

pub fn datepicker(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.datepicker, c.XTK_CTRL_DATEPICKER, &c.flux_ctrl_datepicker, opts);
    return e;
}

pub fn timepicker(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.timepicker, c.XTK_CTRL_TIMEPICKER, &c.flux_ctrl_timepicker, opts);
    return e;
}

pub fn calendar(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.calendar, c.XTK_CTRL_CALENDAR, &c.flux_ctrl_calendar, opts);
    return e;
}

pub fn colorpicker(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.colorpicker, c.XTK_CTRL_COLORPICKER, &c.flux_ctrl_colorpicker, opts);
    return e;
}

pub fn colheader(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.colheader, c.XTK_CTRL_COLHEADER, &c.flux_ctrl_colheader, opts);
    return rt.kids(ui, e, children);
}

pub fn colitem(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.colitem, c.XTK_CTRL_COLITEM, &c.flux_ctrl_colitem, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn commandbar(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.commandbar, c.XTK_CTRL_COMMANDBAR, &c.flux_ctrl_commandbar, opts);
    return rt.kids(ui, e, children);
}

pub fn appbarbutton(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.appbarbutton, c.XTK_CTRL_APPBARBUTTON, &c.flux_ctrl_appbarbutton, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn appbartoggle(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.appbartoggle, c.XTK_CTRL_APPBARTOGGLE, &c.flux_ctrl_appbartoggle, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn appbarsep(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.appbarsep, c.XTK_CTRL_APPBARSEP, &c.flux_ctrl_appbarsep, opts);
    return e;
}

pub fn appbarelement(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.appbarelement, c.XTK_CTRL_APPBARELEMENT, &c.flux_ctrl_appbarelement, opts);
    return rt.kids(ui, e, children);
}

pub fn groupheader(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.groupheader, c.XTK_CTRL_GROUPHEADER, &c.flux_ctrl_groupheader, opts);
    return e;
}

pub fn navslot(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.navslot, c.XTK_CTRL_NAVSLOT, &c.flux_ctrl_navslot, opts);
    return rt.kids(ui, e, children);
}

pub fn frame(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.frame, c.XTK_CTRL_FRAME, &c.flux_ctrl_frame, opts);
    return rt.kids(ui, e, children);
}

pub fn fonticon(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.fonticon, c.XTK_CTRL_FONTICON, &c.flux_ctrl_fonticon, opts);
    rt.primary(ui, e, c.XTK_PROP_ICON, label);
    return e;
}

pub fn rectangle(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.rectangle, c.XTK_CTRL_RECTANGLE, &c.flux_ctrl_rectangle, opts);
    if (!@hasField(@TypeOf(opts), "stretch")) rt.enumProp(ui, e, c.XTK_PROP_SHAPE_STRETCH, c.XTK_STRETCH_FILL);
    return e;
}

pub fn ellipse(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.ellipse, c.XTK_CTRL_ELLIPSE, &c.flux_ctrl_ellipse, opts);
    if (!@hasField(@TypeOf(opts), "stretch")) rt.enumProp(ui, e, c.XTK_PROP_SHAPE_STRETCH, c.XTK_STRETCH_FILL);
    return e;
}

pub fn line(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.line, c.XTK_CTRL_LINE, &c.flux_ctrl_line, opts);
    return e;
}

pub fn polyline(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.polyline, c.XTK_CTRL_POLYLINE, &c.flux_ctrl_polyline, opts);
    return e;
}

pub fn polygon(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.polygon, c.XTK_CTRL_POLYGON, &c.flux_ctrl_polygon, opts);
    return e;
}

pub fn path(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.path, c.XTK_CTRL_PATH, &c.flux_ctrl_path, opts);
    rt.primary(ui, e, c.XTK_PROP_PATH_DATA, label);
    return e;
}

pub fn segmented(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.segmented, c.XTK_CTRL_SEGMENTED, &c.flux_ctrl_segmented, opts);
    return rt.kids(ui, e, children);
}

pub fn segitem(ui: anytype, label: []const u8, opts: anytype) El {
    const e = rt.build(ui, schema.segitem, c.XTK_CTRL_SEGITEM, &c.flux_ctrl_segitem, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return e;
}

pub fn settingscard(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.settingscard, c.XTK_CTRL_SETTINGSCARD, &c.flux_ctrl_settingscard, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn settingsexpander(ui: anytype, label: []const u8, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.settingsexpander, c.XTK_CTRL_SETTINGSEXPANDER, &c.flux_ctrl_settingsexpander, opts);
    rt.primary(ui, e, c.XTK_PROP_TEXT, label);
    return rt.kids(ui, e, children);
}

pub fn row(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.container, c.XTK_CTRL_CONTAINER, &c.flux_ctrl_container, opts);
    rt.enumProp(ui, e, c.XTK_PROP_ORIENTATION, c.XTK_STACK_ROW);
    if (!@hasField(@TypeOf(opts), "fill")) rt.boolProp(ui, e, c.XTK_PROP_FILL, false);
    return rt.kids(ui, e, children);
}

pub fn column(ui: anytype, opts: anytype, children: anytype) El {
    const e = rt.build(ui, schema.container, c.XTK_CTRL_CONTAINER, &c.flux_ctrl_container, opts);
    rt.enumProp(ui, e, c.XTK_PROP_ORIENTATION, c.XTK_STACK_COLUMN);
    if (!@hasField(@TypeOf(opts), "fill")) rt.boolProp(ui, e, c.XTK_PROP_FILL, false);
    return rt.kids(ui, e, children);
}

pub fn iconbutton(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.button, c.XTK_CTRL_BUTTON, &c.flux_ctrl_button, opts);
    return e;
}

pub fn icontoggle(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.toggle, c.XTK_CTRL_TOGGLE, &c.flux_ctrl_toggle, opts);
    return e;
}

pub fn iconappbarbutton(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.appbarbutton, c.XTK_CTRL_APPBARBUTTON, &c.flux_ctrl_appbarbutton, opts);
    return e;
}

pub fn iconappbartoggle(ui: anytype, opts: anytype) El {
    const e = rt.build(ui, schema.appbartoggle, c.XTK_CTRL_APPBARTOGGLE, &c.flux_ctrl_appbartoggle, opts);
    return e;
}
