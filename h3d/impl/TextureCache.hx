// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.TextureCache {
  var cache: hl.types.ArrayObj;
  var position: Int;
  var defaultDepthBuffer: h3d.mat.Texture;
  var defaultFormat: other;
  static var checkFlags: Int;

  static function __constructor__(_: h3d.impl.TextureCache) {
    this.position = 0;
    // alloc_array@333
    // <none>@334
    this.cache = <none>(alloc_array([missing expr], 0));
    var engine = h3d.$Engine.CURRENT;
    this.defaultFormat = h3d.mat.$Texture.nativeFormat;
    this.defaultDepthBuffer = getDefaultDepth();
    if (0 > h3d.impl.$TextureCache.checkFlags) {
      var flags = 0;
      // alloc_array@333
      alloc_array([missing expr], 6)[0] = [unknown enum variant];
      alloc_array([missing expr], 6)[1] = [unknown enum variant];
      alloc_array([missing expr], 6)[2] = [unknown enum variant];
      alloc_array([missing expr], 6)[3] = [unknown enum variant];
      alloc_array([missing expr], 6)[4] = [unknown enum variant];
      alloc_array([missing expr], 6)[5] = [unknown enum variant];
      // <none>@334
      var flagsArray = <none>(alloc_array([missing expr], 6));
      while (flagsArray.length > 0) {
        if (flagsArray.length <= 0) {
          var f = null;
        }
        f = flagsArray.array[0];
        0++;
        flags = flags || 1 << f.constructorIndex;
      }
      h3d.impl.$TextureCache.checkFlags = flags;
    }
  }

  function get(_: other): h3d.mat.Texture {
    index = if (index == null) {
      0;
    } else {
      index;
    };
    if (this.cache.length <= index) {
    }
    return this.cache.array[index];
  }

  function getNamed(_: <none>): h3d.mat.Texture {
    while (this.position > 0) {
      var i = 0;
      i++;
      if (this.cache.length <= i) {
      }
      if (this.cache.array[i].name == name) {
        if (this.cache.length <= i) {
        }
        return this.cache.array[i];
      }
    }
    return null;
  }

  function set(index: h3d.mat.Texture, _: Int) {
    if (this.cache.length <= index) {
      // __expand@84
      this.cache.__expand(index);
    }
    this.cache.array[index] = t;
  }

  function begin() {
    while (this.cache.length > this.position) {
      // pop@63
      var t = this.cache.pop();
      if (t != null) {
        // dispose@2617
        t.dispose();
      }
    }
    this.position = 0;
  }

  function matchTargetFlags(flags: h3d.mat.Texture, _: hl.types.ArrayObj): Bool {
    var enumFlags = 0;
    if (flags != null) {
      while (flags.length > 0) {
        if (flags.length <= 0) {
          var f = null;
        }
        f = flags.array[0];
        0++;
        enumFlags = enumFlags || 1 << f.constructorIndex;
      }
    }
    if (t.flags && h3d.impl.$TextureCache.checkFlags == enumFlags && h3d.impl.$TextureCache.checkFlags) {
    }
    return false;
  }

  function lookupTarget(width: <none>, height: Int, format: Int, flags: other, _: hl.types.ArrayObj): h3d.mat.Texture {
    var t = if (this.cache.length <= this.position) {
      null;
    } else {
      this.cache.array[this.position];
    };
    while (this.cache.length > this.position + 1) {
      var i = this.position + 1;
      i++;
      if (this.cache.length <= i) {
        var t2 = null;
      }
      t2 = this.cache.array[i];
      if (t2 != null) {
        if (t2.t == null) {
          // isDepth@2619
        }
        if (!t2.isDepth()) {
          if (t2.realloc != null) {
            if (t2.width == width) {
              if (t2.height == height) {
                if (t2.format == format) {
                  if (flags != null) {
                    while (flags.length > 0) {
                      if (flags.length <= 0) {
                      }
                      0++;
                    }
                  }
                  if (t2.flags && h3d.impl.$TextureCache.checkFlags != 0 || 1 << flags.array[0].constructorIndex && h3d.impl.$TextureCache.checkFlags) {
                    continue;
                  }
                  if (this.cache.length <= this.position) {
                    // __expand@84
                    this.cache.__expand(this.position);
                  }
                  this.cache.array[this.position] = t2;
                  if (this.cache.length <= i) {
                    // __expand@84
                    this.cache.__expand(i);
                  }
                  this.cache.array[i] = t;
                  return t2;
                }
              }
            }
          }
        }
      }
    }
    if (t != null) {
      if (t.name == name) {
        // dispose@2617
        t.dispose();
        t = null;
      }
    }
    if (flags == null) {
      // alloc_array@333
      // <none>@334
      flags = <none>(alloc_array([missing expr], 0));
    }
    // contains@73
    if (!flags.contains([unknown enum variant])) {
      // push@64
    }
    var newt = new h3d.mat.Texture@340(width, height, flags, format);
    // closure : <none>@26428
    if (t != null) {
    } else {
      if (this.cache.length <= this.position) {
      }
      this.cache.array[this.position] = newt;
    }
    return newt;
  }

  function allocTarget(width: <none>, height: Int, defaultDepth: Int, format: other, flags: other, _: hl.types.ArrayObj): h3d.mat.Texture {
    defaultDepth = if (defaultDepth == null) {
      true;
    } else {
      defaultDepth;
    };
    var t = if (this.cache.length <= this.position) {
      null;
    } else {
      this.cache.array[this.position];
    };
    if (format == null) {
      format = this.defaultFormat;
    }
    var alloc = false;
    if (t != null) {
      if (t.t == null) {
        // isDepth@2619
      }
      if (!t.isDepth()) {
        if (t.realloc != null) {
          if (t.width == width) {
            if (t.height == height) {
            }
          }
        }
      }
    }
    alloc = if (t.format != format) {
      true;
    } else {
      if (flags != null) {
        while (flags.length > 0) {
          if (flags.length <= 0) {
          }
          0++;
        }
      }
      if (t.flags && h3d.impl.$TextureCache.checkFlags != 0 || 1 << flags.array[0].constructorIndex && h3d.impl.$TextureCache.checkFlags) {
        true;
      } else {
        false;
      };
    };
    if (alloc) {
      // lookupTarget@3740
      t = lookupTarget(this, name, width, height, format, flags);
    }
    if (defaultDepth) {
    }
    t.depthBuffer = null;
    // setName@2608
    t.setName(name);
    this.position++;
    this.position = this.position;
    return t;
  }

  function allocTargetScale(scale: <none>, defaultDepth: Float, format: other, _: other): h3d.mat.Texture {
    defaultDepth = if (defaultDepth == null) {
      true;
    } else {
      defaultDepth;
    };
    var e = h3d.$Engine.CURRENT;
    // math_ceil@621
    // math_ceil@621
    // allocTarget@3741
    return allocTarget(this, name, math_ceil(e.width * scale), math_ceil(e.height * scale), defaultDepth, format, null);
  }

  function allocTileTarget(tile: <none>, defaultDepth: h2d.Tile, format: other, _: other): h3d.mat.Texture {
    defaultDepth = if (defaultDepth == null) {
      false;
    } else {
      defaultDepth;
    };
    // math_ceil@621
    // math_floor@619
    // math_ceil@621
    // math_floor@619
    // allocTarget@3741
    return allocTarget(this, name, math_ceil(tile.width + tile.x) - math_floor(tile.x), math_ceil(tile.height + tile.y) - math_floor(tile.y), defaultDepth, format, null);
  }

  function dispose() {
    while (this.cache.length > 0) {
      if (this.cache.length <= 0) {
        var t = null;
      }
      t = this.cache.array[0];
      0++;
      // dispose@2617
      t.dispose();
    }
    // alloc_array@333
    // <none>@334
    this.cache = <none>(alloc_array([missing expr], 0));
  }
}

class h3d.impl.$TextureCache extends hl.Class {
  var checkFlags: Int;

  dynamic function __constructor__() {
    this.position = 0;
    // alloc_array@333
    // <none>@334
    this.cache = <none>(alloc_array([missing expr], 0));
    var engine = h3d.$Engine.CURRENT;
    this.defaultFormat = h3d.mat.$Texture.nativeFormat;
    this.defaultDepthBuffer = getDefaultDepth();
    if (0 > h3d.impl.$TextureCache.checkFlags) {
      var flags = 0;
      // alloc_array@333
      alloc_array([missing expr], 6)[0] = [unknown enum variant];
      alloc_array([missing expr], 6)[1] = [unknown enum variant];
      alloc_array([missing expr], 6)[2] = [unknown enum variant];
      alloc_array([missing expr], 6)[3] = [unknown enum variant];
      alloc_array([missing expr], 6)[4] = [unknown enum variant];
      alloc_array([missing expr], 6)[5] = [unknown enum variant];
      // <none>@334
      var flagsArray = <none>(alloc_array([missing expr], 6));
      while (flagsArray.length > 0) {
        if (flagsArray.length <= 0) {
          var f = null;
        }
        f = flagsArray.array[0];
        0++;
        flags = flags || 1 << f.constructorIndex;
      }
      h3d.impl.$TextureCache.checkFlags = flags;
    }
  }
}

static function <none>() {}

