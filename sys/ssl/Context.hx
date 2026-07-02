// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.ssl.$SNICbResult extends hl.Class {

  dynamic function __constructor__(key: sys.ssl.Certificate, _: sys.ssl.Key) {
    this.cert = cert.__x;
    this.key = key.__k;
  }
}

class sys.ssl._Context.$Context_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    // ssl_new@42153
    return ssl_new(config);
  }
}

class sys.ssl._Context.$Config_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    // conf_new@42163
    return conf_new(server);
  }
}

