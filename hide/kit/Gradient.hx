// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Gradient extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
  }
}

class hide.kit.Gradient extends hide.kit.Widget {

  static function __constructor__(parent: hide.kit.Gradient, id: hide.kit.Element, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function syncValueUI() {}

  function getDefaultFallback(): Dynamic {
    // doParse@16689
    return new haxe.format.JsonParser@10669(null).doParse();
  }

  function stringToValue(_: <none>): Dynamic {
    try {
      // doParse@16689
      var parsedData = new haxe.format.JsonParser@10669(str).doParse();
    }
    if (true) {
      return null;
    }
    throw parsedData
    // getGradientData@23894
    return getGradientData(parsedData);
  }

  function valueEqual(_tmp_b: Dynamic, _: Dynamic): Bool {
    var a = _tmp_a;
    var b = _tmp_b;
    // diff@31091
    if (diff(a, b) == [unknown enum variant]) {
    }
    return false;
  }
}

