// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.map._Data.SourcePos_Impl_ {

  static function set_originalLine(this: Dynamic, v: other): other {
    // setField@15989
    setField(this, "originalLine", v);
    return v;
  }

  static function set_name(this: Dynamic, v: <none>): <none> {
    // setField@15989
    setField(this, "name", v);
    return v;
  }

  static function get_generatedLine(this: Dynamic): Int {
    // field@15987
    return field(this, "generatedLine");
  }

  static function set_generatedLine(this: Dynamic, v: Int): Int {
    // setField@15989
    setField(this, "generatedLine", v);
    return v;
  }

  static function get_name(this: Dynamic): <none> {
    // field@15987
    return field(this, "name");
  }

  static function set_originalColumn(this: Dynamic, v: other): other {
    // setField@15989
    setField(this, "originalColumn", v);
    return v;
  }

  static function set_source(this: Dynamic, v: <none>): <none> {
    // setField@15989
    setField(this, "source", v);
    return v;
  }

  static function get_generatedColumn(this: Dynamic): Int {
    // field@15987
    return field(this, "generatedColumn");
  }

  static function _hx_new(): Dynamic {
    return new dynobj@10325();
  }

  static function set_generatedColumn(this: Dynamic, v: Int): Int {
    // setField@15989
    setField(this, "generatedColumn", v);
    return v;
  }

  static function get_originalLine(this: Dynamic): other {
    // field@15987
    return field(this, "originalLine");
  }

  static function get_source(this: Dynamic): <none> {
    // field@15987
    return field(this, "source");
  }

  static function get_originalColumn(this: Dynamic): other {
    // field@15987
    return field(this, "originalColumn");
  }
}

