// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.thread._Mutex.$Mutex_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    // mutex_alloc@19304
    return mutex_alloc(true);
  }
}

