// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.thread._Tls.$Tls_Impl_ extends hl.Class {

  dynamic function set_value(v: Dynamic): Dynamic {
    // tls_set@16024
    tls_set(this, v);
    return v;
  }

  dynamic function _hx_new(): other {
    // tls_alloc@16022
    return tls_alloc(true);
  }

  dynamic function get_value(): Dynamic {
    // tls_get@16023
    return tls_get(this);
  }
}

