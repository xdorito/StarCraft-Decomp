// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.$Buffer extends hl.Class {
  var GUID: Int;

  dynamic function ofFloats(format: hxd.BufferFormat, flags: hl.types.ArrayObj): h3d.Buffer {
    // math_ceil@621
    var nvert = math_ceil(v.length / format.stride);
    var b = new h3d.Buffer@307(nvert, format, flags);
    // uploadFloats@2692
    uploadFloats(b, v, 0, nvert, null);
    return b;
  }

  dynamic function ofSubFloats(vertices: Int, format: hxd.BufferFormat, flags: hl.types.ArrayObj): h3d.Buffer {
    var b = new h3d.Buffer@307(vertices, format, flags);
    // uploadFloats@2692
    uploadFloats(b, v, 0, vertices, null);
    return b;
  }

  dynamic function __constructor__(format: Int, flags: hxd.BufferFormat, _: hl.types.ArrayObj) {
    reg6++;
    h3d.$Buffer.GUID = reg6;
    this.id = h3d.$Buffer.GUID;
    this.vertices = vertices;
    this.format = format;
    this.flags = 0;
    this.allocPos = make();
    if (flags != null) {
      while (flags.length > 0) {
        if (flags.length <= 0) {
          var f = null;
        }
        f = flags.array[0];
        0++;
        this.flags = this.flags || 1 << f.constructorIndex;
      }
    }
    this.engine = h3d.$Engine.CURRENT;
    if (this.flags && 2 == 0) {
      // allocBuffer@2675
      this.engine.mem.allocBuffer(this);
    }
  }
}

class h3d.Buffer {
  var id: Int;
  var allocPos: hxd.impl.AllocPos;
  var engine: h3d.Engine;
  var lastFrame: Int;
  var vbuf: h3d.impl.BufferData;
  var vertices: Int;
  var format: hxd.BufferFormat;
  var flags: Int;
  static var GUID: Int;

  static function ofFloats(v: hl.types.ArrayBytes_hl_F32, format: hxd.BufferFormat, flags: hl.types.ArrayObj): h3d.Buffer {
    // math_ceil@621
    var nvert = math_ceil(v.length / format.stride);
    var b = new h3d.Buffer@307(nvert, format, flags);
    // uploadFloats@2692
    uploadFloats(b, v, 0, nvert, null);
    return b;
  }

  static function ofSubFloats(v: hl.types.ArrayBytes_hl_F32, vertices: Int, format: hxd.BufferFormat, flags: hl.types.ArrayObj): h3d.Buffer {
    var b = new h3d.Buffer@307(vertices, format, flags);
    // uploadFloats@2692
    uploadFloats(b, v, 0, vertices, null);
    return b;
  }

  static function __constructor__(vertices: h3d.Buffer, format: Int, flags: hxd.BufferFormat, _: hl.types.ArrayObj) {
    reg6++;
    h3d.$Buffer.GUID = reg6;
    this.id = h3d.$Buffer.GUID;
    this.vertices = vertices;
    this.format = format;
    this.flags = 0;
    this.allocPos = make();
    if (flags != null) {
      while (flags.length > 0) {
        if (flags.length <= 0) {
          var f = null;
        }
        f = flags.array[0];
        0++;
        this.flags = this.flags || 1 << f.constructorIndex;
      }
    }
    this.engine = h3d.$Engine.CURRENT;
    if (this.flags && 2 == 0) {
      // allocBuffer@2675
      this.engine.mem.allocBuffer(this);
    }
  }

  function getMemSize(): Int {
    return this.vertices * this.format.strideBytes;
  }

  function isDisposed(): Bool {
    if (this.vbuf == null) {
    }
    return false;
  }

  function dispose() {
    if (this.vbuf != null) {
      // freeBuffer@2676
      this.engine.mem.freeBuffer(this);
      this.vbuf = null;
    }
  }

  function uploadFloats(bufPos: hl.types.ArrayBytes_hl_F32, vertices: Int, startVertice: Int, _: other) {
    startVertice = if (startVertice == null) {
      0;
    } else {
      startVertice;
    };
    if (0 <= startVertice) {
      if (0 <= vertices) {
      }
    }
    if (startVertice + vertices > this.vertices) {
      // thrown@23
      throw thrown("Invalid vertices count")
    }
    if (vertices == 0) {
      return;
    }
    if (this.format.hasLowPrecision) {
      // alloc@350
      var bytes = alloc(vertices * this.format.strideBytes);
      var bytesPos = 0;
      var index = bufPos;
      var inputs = new haxe.iterators.ArrayIterator@8845(this.format.inputs);
      var _ = 0;
      while (vertices > _) {
        _++;
        inputs.current = 0;
        var input = inputs;
        while (input.hasNext()) {
          input = input.next();
          if (input.type == 9) {
            var elementCount = 1;
          }
          elementCount = input.type;
          var step = 0;
          switch (input.precision) {
            case 0:
              var i = 0;
              while (elementCount > i) {
                i++;
                reg29++;
                if (buf.length <= index) {
                }
                // setFloat@360
                bytes.setFloat(bytesPos + step, buf.bytes[index << 2]);
                step = step + 4;
              }
            case 1:
              i = 0;
              while (reg26 > i) {
                i++;
                reg28++;
                if (buf.length <= reg29) {
                }
                // float32to16@2727
                var f = float32to16(buf.bytes[reg29 << 2], null);
                if (bytes.length <= bytesPos + step + 1) {
                  // thrown@23
                  throw thrown([unknown enum variant])
                }
                step = step + 2;
              }
            case 2:
              i = 0;
              while (reg26 > i) {
                i++;
                reg28++;
                if (buf.length <= reg28) {
                }
                // float32toU8@2731
                f = float32toU8(buf.bytes[reg28 << 2]);
                // set@352
                bytes.set(bytesPos + step, f);
                step++;
              }
            case 3:
              i = 0;
              while (reg26 > i) {
                i++;
                reg28++;
                if (buf.length <= reg28) {
                }
                // float32toS8@2729
                f = float32toS8(buf.bytes[reg28 << 2]);
                // set@352
                bytes.set(bytesPos + step, f);
                step++;
              }
          }
          if (input.type == 9) {
          }
          if (hxd._BufferFormat.$Precision_Impl_.SIZES.length <= input.precision) {
          }
          bytesPos = bytesPos + input.type * hxd._BufferFormat.$Precision_Impl_.SIZES.bytes[0 << 2];
          if (bytesPos && 3 != 0) {
            bytesPos = bytesPos + 4 - bytesPos && 3;
          }
        }
      }
      // uploadBytes@2693
      uploadBytes(this, bytes, 0, reg18, startVertice);
      return;
    }
    this.engine.driver.<field40>(this, reg19, reg18, buf, index);
  }

  function uploadBytes(dataPos: haxe.io.Bytes, vertices: Int, startVertice: Int, _: other) {
    startVertice = if (startVertice == null) {
      0;
    } else {
      startVertice;
    };
    if (0 <= startVertice) {
      if (0 <= vertices) {
      }
    }
    if (startVertice + vertices > this.vertices) {
      // thrown@23
      throw thrown("Invalid vertices count")
    }
    if (vertices == 0) {
      return;
    }
    this.engine.driver.<field41>(this, startVertice, vertices, data, dataPos);
  }

  function readBytes(bytesPosition: haxe.io.Bytes, vertices: Int, startVertice: Int, _: other) {
    startVertice = if (startVertice == null) {
      0;
    } else {
      startVertice;
    };
    if (0 <= startVertice) {
      if (0 <= vertices) {
      }
    }
    if (startVertice + vertices > this.vertices) {
      // thrown@23
      throw thrown("Invalid vertices count")
    }
    this.engine.driver.<field44>(this, startVertice, vertices, bytes, bytesPosition);
  }

  function readBytesAsync(bytesPosition: haxe.io.Bytes, vertices: Int, startVertice: Int, callback: other, _: Function) {
    startVertice = if (startVertice == null) {
      0;
    } else {
      startVertice;
    };
    if (0 <= startVertice) {
      if (0 <= vertices) {
      }
    }
    if (startVertice + vertices > this.vertices) {
      // thrown@23
      throw thrown("Invalid vertices count")
    }
    this.engine.driver.<field45>(this, startVertice, vertices, bytes, bytesPosition, callback);
  }

  function getHandle(): h3d.BufferHandle {
    return this.engine.driver.<field58>(this);
  }
}

