// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl._UI.Sentinel_Impl_ {

  static function tick(this: other) {
    // ui_sentinel_tick@19303
    ui_sentinel_tick(this);
  }

  static function set_pause(this: other, p: Bool): Bool {
    // ui_sentinel_pause@19301
    ui_sentinel_pause(this, p);
    return p;
  }

  static function get_pause(this: other): Bool {
    // ui_sentinel_is_paused@19299
    return ui_sentinel_is_paused(this);
  }

  static function _hx_new(timeout: Float, callback: Function): other {
    // ui_start_sentinel@19297
    return ui_start_sentinel(timeout, callback);
  }
}

