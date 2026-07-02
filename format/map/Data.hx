// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.map.$Data extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.mappings = <none>(alloc_array([missing expr], 0));
    this.sourceRoot = "";
    this.version = 3;
  }
}

class format.map._Data.$DataRaw_Impl_ extends hl.Class {

  dynamic function get_names(): hl.types.ArrayObj {
    // field@15987
    return field(this, "names");
  }

  dynamic function get_sources(): hl.types.ArrayObj {
    // field@15987
    return field(this, "sources");
  }

  dynamic function get_version(): Int {
    // field@15987
    return field(this, "version");
  }

  dynamic function get_sourceRoot(): <none> {
    // field@15987
    return field(this, "sourceRoot");
  }

  dynamic function get_mappings(): <none> {
    // field@15987
    return field(this, "mappings");
  }

  dynamic function get_file(): <none> {
    // field@15987
    return field(this, "file");
  }

  dynamic function get_sourcesContent(): hl.types.ArrayObj {
    // field@15987
    return field(this, "sourcesContent");
  }
}

class format.map._Data.$SourcePos_Impl_ extends hl.Class {

  dynamic function set_originalLine(v: other): other {
    // setField@15989
    setField(this, "originalLine", v);
    return v;
  }

  dynamic function set_name(v: <none>): <none> {
    // setField@15989
    setField(this, "name", v);
    return v;
  }

  dynamic function get_generatedLine(): Int {
    // field@15987
    return field(this, "generatedLine");
  }

  dynamic function set_generatedLine(v: Int): Int {
    // setField@15989
    setField(this, "generatedLine", v);
    return v;
  }

  dynamic function get_name(): <none> {
    // field@15987
    return field(this, "name");
  }

  dynamic function set_originalColumn(v: other): other {
    // setField@15989
    setField(this, "originalColumn", v);
    return v;
  }

  dynamic function set_source(v: <none>): <none> {
    // setField@15989
    setField(this, "source", v);
    return v;
  }

  dynamic function get_generatedColumn(): Int {
    // field@15987
    return field(this, "generatedColumn");
  }

  dynamic function _hx_new(): Dynamic {
    return new dynobj@10325();
  }

  dynamic function set_generatedColumn(v: Int): Int {
    // setField@15989
    setField(this, "generatedColumn", v);
    return v;
  }

  dynamic function get_originalLine(): other {
    // field@15987
    return field(this, "originalLine");
  }

  dynamic function get_source(): <none> {
    // field@15987
    return field(this, "source");
  }

  dynamic function get_originalColumn(): other {
    // field@15987
    return field(this, "originalColumn");
  }
}

class format.map._Data.$Mapping_Impl_ extends hl.Class {
  var GENERATED_COLUMN: Int;
  var SOURCE: Int;
  var LINE: Int;
  var COLUMN: Int;
  var NAME: Int;

  dynamic function offsetGeneratedColumn(offset: Int) {
    if (this.length <= 0) {
      // __expand@332
      this.__expand(0);
    }
    this.bytes[0 << 2] = this.bytes[0 << 2] + offset;
  }

  dynamic function get_name(): Int {
    if (this.length <= 4) {
    }
    return this.bytes[0 << 2];
  }

  dynamic function hasColumn(): Bool {
    if (this.length > 3) {
    }
    return false;
  }

  dynamic function offsetSource(offset: Int) {
    if (this.length <= 1) {
      // __expand@332
      this.__expand(1);
    }
    this.bytes[1 << 2] = this.bytes[1 << 2] + offset;
  }

  dynamic function offsetColumn(offset: Int) {
    if (this.length <= 3) {
      // __expand@332
      this.__expand(3);
    }
    this.bytes[3 << 2] = this.bytes[3 << 2] + offset;
  }

  dynamic function hasName(): Bool {
    if (this.length > 4) {
    }
    return false;
  }

  dynamic function hasLine(): Bool {
    if (this.length > 2) {
    }
    return false;
  }

  dynamic function _hx_new(): hl.types.ArrayBytes_Int {
    return data;
  }

  dynamic function get_source(): Int {
    if (this.length <= 1) {
    }
    return this.bytes[0 << 2];
  }

  dynamic function get_line(): Int {
    if (this.length <= 2) {
    }
    return this.bytes[0 << 2];
  }

  dynamic function hasSource(): Bool {
    if (this.length > 1) {
    }
    return false;
  }

  dynamic function get_generatedColumn(): Int {
    if (this.length <= 0) {
    }
    return this.bytes[0 << 2];
  }

  dynamic function getSourcePos(map: format.map.Data, generatedLine: Int): Dynamic {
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

  dynamic function offsetName(offset: Int) {
    if (this.length <= 4) {
      // __expand@332
      this.__expand(4);
    }
    this.bytes[4 << 2] = this.bytes[4 << 2] + offset;
  }

  dynamic function offsetLine(offset: Int) {
    if (this.length <= 2) {
      // __expand@332
      this.__expand(2);
    }
    this.bytes[2 << 2] = this.bytes[2 << 2] + offset;
  }

  dynamic function get_column(): Int {
    if (this.length <= 3) {
    }
    return this.bytes[0 << 2];
  }
}

class format.map.Data {
  var version: Int;
  var file: <none>;
  var sourceRoot: <none>;
  var sources: hl.types.ArrayObj;
  var sourcesContent: hl.types.ArrayObj;
  var names: hl.types.ArrayObj;
  var mappings: hl.types.ArrayObj;

  static function __constructor__(_: format.map.Data) {
    // alloc_array@333
    // <none>@334
    this.mappings = <none>(alloc_array([missing expr], 0));
    this.sourceRoot = "";
    this.version = 3;
  }

  function originalPositionFor(column: Int, _: other): Dynamic {
    column = if (column == null) {
      0;
    } else {
      column;
    };
    if (1 <= line) {
    }
    if (line > this.mappings.length) {
      return null;
    }
    var pos = null;
    if (this.mappings.length <= line - 1) {
    }
    while (null.array[line - 1].length > 0) {
      if (null.array[line - 1].length <= 0) {
        var mapping = null;
      }
      mapping = null.array[line - 1].array[0];
      0++;
      if (mapping.length <= 0) {
      }
      if (mapping.bytes[0 << 2] <= column) {
        // setField@15989
        setField(_hx_new(), "generatedLine", line);
        if (mapping.length <= 0) {
        }
        // setField@15989
        setField(_hx_new(), "generatedColumn", mapping.bytes[0 << 2]);
        if (mapping.length > 1) {
          if (mapping.length <= 2) {
          }
          // setField@15989
          setField(_hx_new(), "originalLine", mapping.bytes[0 << 2] + 1);
          if (mapping.length <= 3) {
          }
          // setField@15989
          setField(_hx_new(), "originalColumn", mapping.bytes[0 << 2]);
          if (mapping.length <= 1) {
          }
          if (this.sources.length <= mapping.bytes[0 << 2]) {
          }
          // __add__@21
          // setField@15989
          setField(_hx_new(), "source", this.sourceRoot + this.sources.array[mapping.bytes[0 << 2]]);
          if (mapping.length > 4) {
            if (mapping.length <= 4) {
            }
            if (this.names.length <= mapping.bytes[0 << 2]) {
            }
            // setField@15989
            setField(_hx_new(), "name", this.names.array[mapping.bytes[0 << 2]]);
          }
        }
        pos = _hx_new();
        break;
      }
    }
    return pos;
  }

  function eachMapping(_: Function) {
    while (this.mappings.length > 0) {
      var line = 0;
      line++;
      if (this.mappings.length <= line) {
      }
      while (null.array[line].length > 0) {
        if (null.array[line].length <= 0) {
          var mapping = null;
        }
        mapping = null.array[line].array[0];
        0++;
        // setField@15989
        setField(_hx_new(), "generatedLine", line + 1);
        if (mapping.length <= 0) {
        }
        // setField@15989
        setField(_hx_new(), "generatedColumn", mapping.bytes[0 << 2]);
        if (mapping.length > 1) {
          if (mapping.length <= 2) {
          }
          // setField@15989
          setField(_hx_new(), "originalLine", mapping.bytes[0 << 2] + 1);
          if (mapping.length <= 3) {
          }
          // setField@15989
          setField(_hx_new(), "originalColumn", mapping.bytes[0 << 2]);
          if (mapping.length <= 1) {
          }
          if (this.sources.length <= mapping.bytes[0 << 2]) {
          }
          // __add__@21
          // setField@15989
          setField(_hx_new(), "source", this.sourceRoot + this.sources.array[mapping.bytes[0 << 2]]);
          if (mapping.length > 4) {
            if (mapping.length <= 4) {
            }
            if (this.names.length <= mapping.bytes[0 << 2]) {
            }
            // setField@15989
            setField(_hx_new(), "name", this.names.array[mapping.bytes[0 << 2]]);
          }
        }
        callback(_hx_new());
      }
    }
  }
}

