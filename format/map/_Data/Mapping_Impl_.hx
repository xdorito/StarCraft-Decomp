// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.map._Data.Mapping_Impl_ {
  static var GENERATED_COLUMN: Int;
  static var SOURCE: Int;
  static var LINE: Int;
  static var COLUMN: Int;
  static var NAME: Int;

  static function offsetGeneratedColumn(this: hl.types.ArrayBytes_Int, offset: Int) {
    if (this.length <= 0) {
      // __expand@332
      this.__expand(0);
    }
    this.bytes[0 << 2] = this.bytes[0 << 2] + offset;
  }

  static function get_name(this: hl.types.ArrayBytes_Int): Int {
    if (this.length <= 4) {
    }
    return this.bytes[0 << 2];
  }

  static function hasColumn(this: hl.types.ArrayBytes_Int): Bool {
    if (this.length > 3) {
    }
    return false;
  }

  static function offsetSource(this: hl.types.ArrayBytes_Int, offset: Int) {
    if (this.length <= 1) {
      // __expand@332
      this.__expand(1);
    }
    this.bytes[1 << 2] = this.bytes[1 << 2] + offset;
  }

  static function offsetColumn(this: hl.types.ArrayBytes_Int, offset: Int) {
    if (this.length <= 3) {
      // __expand@332
      this.__expand(3);
    }
    this.bytes[3 << 2] = this.bytes[3 << 2] + offset;
  }

  static function hasName(this: hl.types.ArrayBytes_Int): Bool {
    if (this.length > 4) {
    }
    return false;
  }

  static function hasLine(this: hl.types.ArrayBytes_Int): Bool {
    if (this.length > 2) {
    }
    return false;
  }

  static function _hx_new(data: hl.types.ArrayBytes_Int): hl.types.ArrayBytes_Int {
    return data;
  }

  static function get_source(this: hl.types.ArrayBytes_Int): Int {
    if (this.length <= 1) {
    }
    return this.bytes[0 << 2];
  }

  static function get_line(this: hl.types.ArrayBytes_Int): Int {
    if (this.length <= 2) {
    }
    return this.bytes[0 << 2];
  }

  static function hasSource(this: hl.types.ArrayBytes_Int): Bool {
    if (this.length > 1) {
    }
    return false;
  }

  static function get_generatedColumn(this: hl.types.ArrayBytes_Int): Int {
    if (this.length <= 0) {
    }
    return this.bytes[0 << 2];
  }

  static function getSourcePos(this: hl.types.ArrayBytes_Int, map: format.map.Data, generatedLine: Int): Dynamic {
    var pos = _hx_new();
    // setField@15989
    setField(pos, "generatedLine", generatedLine);
    if (this.length <= 0) {
    }
    // setField@15989
    setField(pos, "generatedColumn", this.bytes[0 << 2]);
    if (this.length > 1) {
      if (this.length <= 2) {
      }
      // setField@15989
      setField(pos, "originalLine", this.bytes[0 << 2] + 1);
      if (this.length <= 3) {
      }
      // setField@15989
      setField(pos, "originalColumn", this.bytes[0 << 2]);
      if (this.length <= 1) {
      }
      if (map.sources.length <= this.bytes[0 << 2]) {
      }
      // __add__@21
      // setField@15989
      setField(pos, "source", map.sourceRoot + map.sources.array[this.bytes[0 << 2]]);
      if (this.length > 4) {
        if (this.length <= 4) {
        }
        if (map.names.length <= this.bytes[0 << 2]) {
        }
        // setField@15989
        setField(pos, "name", map.names.array[this.bytes[0 << 2]]);
      }
    }
    return pos;
  }

  static function offsetName(this: hl.types.ArrayBytes_Int, offset: Int) {
    if (this.length <= 4) {
      // __expand@332
      this.__expand(4);
    }
    this.bytes[4 << 2] = this.bytes[4 << 2] + offset;
  }

  static function offsetLine(this: hl.types.ArrayBytes_Int, offset: Int) {
    if (this.length <= 2) {
      // __expand@332
      this.__expand(2);
    }
    this.bytes[2 << 2] = this.bytes[2 << 2] + offset;
  }

  static function get_column(this: hl.types.ArrayBytes_Int): Int {
    if (this.length <= 3) {
    }
    return this.bytes[0 << 2];
  }
}

