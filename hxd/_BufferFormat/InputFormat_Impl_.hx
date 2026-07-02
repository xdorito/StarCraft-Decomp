// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._BufferFormat.InputFormat_Impl_ {
  static var DFloat: Int;
  static var DVec2: Int;
  static var DVec3: Int;
  static var DVec4: Int;
  static var DMat3x4: Int;
  static var DMat4: Int;
  static var DBytes4: Int;

  static function fromInt(v: Int): Int {
    return v;
  }

  static function fromHXSL(t: other): Int {
    switch (t.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported buffer type " + string(t))
        return 1;
        switch (t.0) {
          default:
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported buffer type " + string(t))
            if (t.1.constructorIndex == 1) {
              return 2;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported buffer type " + string(t))
            if (t.1.constructorIndex == 1) {
              return 3;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported buffer type " + string(t))
            if (t.1.constructorIndex == 1) {
              return 4;
            }
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported buffer type " + string(t))
        }
        return 16;
        return 12;
        if (t.0 == 4) {
          return 9;
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported buffer type " + string(t))
    }
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function _hx_new(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    switch (this) {
      case 1:
        return "DFloat";
        return "DVec2";
        return "DVec3";
        return "DVec4";
        return "DBytes4";
        return "DMat3x4";
        return "DMat4";
    }
    return null;
  }

  static function getSize(this: Int): Int {
    if (this == 9) {
      return 1;
    }
    return this;
  }
}

