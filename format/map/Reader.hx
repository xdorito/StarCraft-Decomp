// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.map.$Reader extends hl.Class {

  dynamic function __constructor__() {}
}

class format.map.Reader {
  var input: haxe.io.Input;

  static function __constructor__(_: format.map.Reader) {}

  function read(_: haxe.io.Input): format.map.Data {
    this.input = i;
    // readAll@14338
    // toString@365
    var content = i.readAll(null).toString();
    // parse@27202
    return this.parse(content);
  }

  function parse(_: <none>): format.map.Data {
    // doParse@16689
    var rawData = new haxe.format.JsonParser@10669(json).doParse();
    if (rawData == null) {
      throw new format.map.SourceMapException@21394("Failed to parse source map data.", null, null)
    }
    var ret = new format.map.Data@8977();
    // field@15987
    ret.version = field(rawData, "version");
    // field@15987
    ret.file = field(rawData, "file");
    // field@15987
    if (field(rawData, "sourceRoot") == null) {
    } else {
      // field@15987
    }
    ret.sourceRoot = field(rawData, "sourceRoot");
    // field@15987
    ret.sources = field(rawData, "sources");
    // field@15987
    if (field(rawData, "sourcesContent") == null) {
      // alloc_array@333
      // <none>@334
    } else {
      // field@15987
    }
    ret.sourcesContent = field(rawData, "sourcesContent");
    // field@15987
    ret.names = field(rawData, "names");
    // field@15987
    // split@7
    var encoded = field(rawData, "mappings").split(";");
    if (ret.mappings.length <= encoded.length - 1) {
      // __expand@84
      ret.mappings.__expand(encoded.length - 1);
    }
    ret.mappings.array[encoded.length - 1] = null;
    var previousSource = 0;
    var previousLine = 0;
    var previousColumn = 0;
    var previousName = 0;
    while (encoded.length > 0) {
      var l = 0;
      l++;
      // alloc_array@333
      // <none>@334
      if (ret.mappings.length <= l) {
        // __expand@84
        ret.mappings.__expand(l);
      }
      ret.mappings.array[l] = <none>(alloc_array([missing expr], 0));
      if (encoded.length <= l) {
      }
      if (encoded.array[l].length == 0) {
        continue;
      }
      var previousGeneratedColumn = 0;
      if (encoded.length <= l) {
      }
      // split@7
      var segments = encoded.array[l].split(",");
      if (ret.mappings.length <= l) {
      }
      if (null.array[l].length <= segments.length - 1) {
        // __expand@84
        null.array[l].__expand(segments.length - 1);
      }
      null.array[l].array[segments.length - 1] = null;
      while (segments.length > 0) {
        var s = 0;
        s++;
        if (segments.length <= s) {
        }
        // alloc_bytes@14396
        // allocI32@53
        var mapping = allocI32(alloc_bytes(0), 0);
        while (segments.array[s].length - 1 > -1) {
          while (63 != reg38 && 31) {
            if (segments.array[s].length - 1 <= -1) {
              throw new format.map.SourceMapException@21394("Failed to parse vlq: ", null, null)
            }
            -1++;
            if (97 <= -1 << 1) {
            }
            if (65 <= -1 << 1) {
            }
            if (48 <= -1 << 1) {
            }
            if (-1 << 1 == 43) {
            }
          }
          if (0 + reg38 && 31 << 0 && 1 == 1) {
          }
          // push@302
        }
        if (ret.mappings.length <= l) {
        }
        if (null.array[l].length <= s) {
          // __expand@84
          null.array[l].__expand(s);
        }
        null.array[l].array[s] = mapping;
        if (mapping.length <= 0) {
          // __expand@332
          mapping.__expand(0);
        }
        mapping.bytes[0 << 2] = mapping.bytes[0 << 2] + previousGeneratedColumn;
        if (mapping.length > 1) {
          if (mapping.length <= 1) {
            // __expand@332
            mapping.__expand(1);
          }
          mapping.bytes[1 << 2] = mapping.bytes[1 << 2] + previousSource;
          if (mapping.length <= 2) {
            // __expand@332
            mapping.__expand(2);
          }
          mapping.bytes[2 << 2] = mapping.bytes[2 << 2] + previousLine;
          if (mapping.length <= 3) {
            // __expand@332
            mapping.__expand(3);
          }
          mapping.bytes[3 << 2] = mapping.bytes[3 << 2] + previousColumn;
          if (mapping.length > 4) {
            if (mapping.length <= 4) {
              // __expand@332
              mapping.__expand(4);
            }
            mapping.bytes[4 << 2] = mapping.bytes[4 << 2] + previousName;
            if (mapping.length <= 4) {
            }
            previousName = mapping.bytes[0 << 2];
          }
          if (mapping.length <= 2) {
          }
          previousLine = mapping.bytes[0 << 2];
          if (mapping.length <= 1) {
          }
          previousSource = mapping.bytes[0 << 2];
          if (mapping.length <= 3) {
          }
          previousColumn = mapping.bytes[0 << 2];
        }
        if (mapping.length <= 0) {
        }
        previousGeneratedColumn = mapping.bytes[0 << 2];
      }
    }
    return ret;
  }
}

