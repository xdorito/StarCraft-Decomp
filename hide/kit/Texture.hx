// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Texture extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
  }
}

class hide.kit.Texture extends hide.kit.Widget {

  static function __constructor__(parent: hide.kit.Texture, id: hide.kit.Element, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function syncValueUI() {}

  function getDefaultFallback(): Dynamic {
    return null;
  }

  function stringToValue(_: <none>): Dynamic {
    try {
      // doParse@16689
      var parsedData = new haxe.format.JsonParser@10669(obj).doParse();
    }
    if (true) {
      return null;
    }
    throw parsedData
    // getTextureType@31205
    if (getTextureType(obj) != null) {
      return obj;
    }
    return null;
  }
}

