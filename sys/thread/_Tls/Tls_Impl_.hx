// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.thread._Tls.Tls_Impl_ {

  static function set_value(this: other, v: Dynamic): Dynamic {
    // tls_set@16024
    tls_set(this, v);
    return v;
  }

  static function _hx_new(): other {
    // tls_alloc@16022
    return tls_alloc(true);
  }

  static function get_value(this: other): Dynamic {
    // tls_get@16023
    return tls_get(this);
  }
}

