// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$AttribCalc extends hl.Class {
  var _CUR: other;

  dynamic function get(): lib.AttribCalc {
    var c = get_CUR();
    if (c == null) {
      c = new lib.AttribCalc@4380();
    } else {
      // set_CUR@20992
    }
    c.attr = a;
    return c;
  }

  dynamic function set_CUR(): lib.AttribCalc {
    // set_value@14402
    return set_value(lib.$AttribCalc._CUR, v);
  }

  dynamic function get_CUR(): lib.AttribCalc {
    // get_value@15807
    return get_value(lib.$AttribCalc._CUR);
  }

  dynamic function __constructor__() {}
}

class lib.AttribCalc {
  var attr: <none>;
  var tot: Float;
  var max: Float;
  var count: Int;
  static var _CUR: other;

  static function get(a: <none>): lib.AttribCalc {
    var c = get_CUR();
    if (c == null) {
      c = new lib.AttribCalc@4380();
    } else {
      // set_CUR@20992
    }
    c.attr = a;
    return c;
  }

  static function set_CUR(v: lib.AttribCalc): lib.AttribCalc {
    // set_value@14402
    return set_value(lib.$AttribCalc._CUR, v);
  }

  static function get_CUR(): lib.AttribCalc {
    // get_value@15807
    return get_value(lib.$AttribCalc._CUR);
  }

  static function __constructor__(_: lib.AttribCalc) {}

  function add(_: Float) {
    if (v != 0) {
      this.tot = this.tot + v;
      this.max = v;
      this.count++;
      this.count = this.count;
    }
  }

  function get_value(): Float {
    // get@532
    var inf = $Data.attribute.byId.get(this.attr);
    if (inf.props.flags && 1 << 12 != 0) {
      this.tot = this.tot / 100;
      this.max = this.max / 100;
    }
    if (inf.props.flags && 1 << 10 != 0) {
      var v = this.max;
      this.max = 0;
      this.tot = 0;
      this.count = 0;
      // set_CUR@20992
      return v;
    }
    v = this.tot;
    this.max = 0;
    this.tot = 0;
    this.count = 0;
    // set_CUR@20992
    return v;
  }
}

