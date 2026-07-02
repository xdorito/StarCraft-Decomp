// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe._Int64.$Int64_Impl_ extends hl.Class {
  var MASK: other;

  dynamic function parseString(): other {
    // parseString@19439
    return parseString(sParam);
  }

  dynamic function fromFloat(): other {
    // fromFloat@19440
    return fromFloat(f);
  }

  dynamic function neg(): other {
    return -x;
  }
}

static function <none>(): other {
  var v = 65535;
  return v || v << 16;
}

