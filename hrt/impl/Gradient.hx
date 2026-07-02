// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.impl.$Gradient extends hl.Class {

  dynamic function getCache(): haxe.ds.IntMap {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var cache = engine.resCache.get(hrt.impl.$Gradient);
    if (cache == null) {
      cache = new haxe.ds.IntMap@344();
      // set@2567
      engine.resCache.set(hrt.impl.$Gradient, cache);
    }
    return cache;
  }

  dynamic function fillTexArrayFromData(data: other, idx: Int) {
    // closure : <none>@25718
    var genPixels = (data: other) -> {
      var xScale = if (data.isVertical) {
        0;
      } else {
        1;
      };
      var yScale = 1 - xScale;
      // alloc@2929
      var pixels = alloc(data.resolution * xScale + yScale, xScale + data.resolution * yScale, [unknown enum variant]);
      var vec = new h3d.Vector4Impl@323(0, 0, 0, 1);
      while (data.resolution > 0) {
        var x = 0;
        x++;
      }
      return pixels;
    };
    // uploadPixels@2616
    tex.uploadPixels(genPixels(data), 0, idx);
  }

  dynamic function getDefaultGradientData(): other {
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {color: -16777216, position: 0};
    alloc_array([missing expr], 2)[1] = {color: -1, position: 1};
    // <none>@334
    var data = {colorMode: 0, interpolation: "Linear", isVertical: false, resolution: 64, stops: <none>(alloc_array([missing expr], 2))};
    return data;
  }

  dynamic function textureFromData(forceOrientation: other): h3d.mat.Texture {
    // closure capture
    <construct0>().0 = data;
    // closure capture
    <construct0>().1 = forceOrientation;
    // closure : <none>@25719
    var genPixels = (_: other) -> {
      if (reg0.1 != null) {
      }
      var xScale = if (reg0.0.isVertical) {
        0;
      } else {
        1;
      };
      var yScale = 1 - xScale;
      // alloc@2929
      var pixels = alloc(reg0.0.resolution * xScale + yScale, xScale + reg0.0.resolution * yScale, [unknown enum variant]);
      var vec = new h3d.Vector4Impl@323(0, 0, 0, 1);
      while (reg0.0.resolution > 0) {
        var x = 0;
        x++;
      }
      return pixels;
    };
    // getDataHash@25714
    var hash = getDataHash(data, forceOrientation);
    var cache = getCache();
    // get@2580
    var entry = cache.get(hash);
    if (entry != null) {
      return entry;
    }
    // fromPixels@2882
    var texture = fromPixels(genPixels(), [unknown enum variant]);
    // closure capture
    <construct0>().0 = genPixels;
    // closure capture
    <construct0>().1 = texture;
    // closure : <none>@25720
    texture.realloc = (_: other) -> {
      // uploadPixels@2616
      reg0.1.uploadPixels(reg0.0(), null, null);
    };
    // set@2579
    cache.set(hash, texture);
    return texture;
  }

  dynamic function __constructor__() {
    this.data = {colorMode: 0, interpolation: "Linear", isVertical: false, resolution: 32, stops: new hl.types.ArrayObj@45()};
  }

  dynamic function getDataHash(forceOrientation: other): Int {
    // hash@6207
    var hash = hash(data.resolution, null);
    if (forceOrientation != null) {
    }
    if (data.isVertical) {
    }
    // hash@6207
    hash = hash(1, hash);
    // charCodeAt@3
    // hash@6207
    hash = hash(data.interpolation.charCodeAt(0), hash);
    // charCodeAt@3
    // hash@6207
    hash = hash(data.interpolation.charCodeAt(1), hash);
    // hash@6207
    hash = hash(data.colorMode, hash);
    while (data.stops.length > 0) {
      if (data.stops.length <= 0) {
        var stop = null;
      }
      stop = data.stops.array[0];
      0++;
      // hash@6207
      hash = hash(stop.color, hash);
      // hash@6207
      hash = hash(stop.position * 2147483647, hash);
    }
    return hash;
  }

  dynamic function evalData(position: Float, outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    var i = 0;
    while (data.stops.length > i) {
      if (data.stops.length <= i) {
      }
      i++;
    }
    var firstStopIdx = if (0 > i - 1) {
      0;
    } else {
      if (i - 1 > data.stops.length - 1) {
        data.stops.length - 1;
      } else {
        i - 1;
      };
    };
    var secondStopIdx = if (0 > i) {
      0;
    } else {
      if (i > data.stops.length - 1) {
        data.stops.length - 1;
      } else {
        i;
      };
    };
    var firstStop = if (data.stops.length <= firstStopIdx) {
      null;
    } else {
      data.stops.array[firstStopIdx];
    };
    var secondStop = if (data.stops.length <= secondStopIdx) {
      null;
    } else {
      data.stops.array[secondStopIdx];
    };
    var c1 = firstStop.color;
    var c2 = secondStop.color;
    var distance = secondStop.position - firstStop.position;
    var offsetFromSecondStop = secondStop.position - position;
    var blend = if (distance != 0) {
      1 - offsetFromSecondStop / distance;
    } else {
      0;
    };
    blend = 0;
    blend = 1;
    var func = if (hrt.impl.$ColorSpace.colorModes.length <= data.colorMode) {
      null;
    } else {
      hrt.impl.$ColorSpace.colorModes.array[data.colorMode];
    };
    var start = func.ARGBToValue(new hrt.impl.Color@5256(c1, true), null);
    var end = func.ARGBToValue(new hrt.impl.Color@5256(c2, true), null);
    if (data.interpolation != null) {
      if (data.interpolation.length == 8) {
      }
    }
    if (data.interpolation.length != 0) {
      if (data.interpolation != null) {
        if (data.interpolation.length == 5) {
        }
      }
    }
    if (data.interpolation.length != 0) {
      if (data.interpolation != null) {
        if (data.interpolation.length == 6) {
        }
      }
    }
    if (data.interpolation.length != 0) {
      throw hrt.impl.$ColorSpace.colorModes.array[data.colorMode]
    } else {
      var i0 = firstStopIdx - 1;
      var i3 = secondStopIdx + 1;
      if (0 > i0) {
        i0 = firstStopIdx;
      }
      if (data.stops.length <= i3) {
        i3 = data.stops.length - 1;
      }
      if (data.stops.length <= i0) {
      }
      var c0 = func.ARGBToValue(new hrt.impl.Color@5256(data.stops.array[i0].color, true), null);
      if (data.stops.length <= i3) {
      }
      var c3 = func.ARGBToValue(new hrt.impl.Color@5256(data.stops.array[i3].color, true), null);
      if (func.name == "H") {
      }
    }
    var tmp = func.valueToARGB(outVector, null);
    return outVector;
  }

  dynamic function textureFromCDB(size: Int): h3d.mat.Texture {
    if (g == null) {
      return null;
    }
    // alloc_array@333
    // <none>@334
    // get_data@17864
    while (get_data(g).colors.length > 0) {
      var i = 0;
      i++;
      // get_data@17864
      if (get_data(g).positions.length <= i) {
      }
      // get_data@17864
      if (get_data(g).colors.length <= i) {
      }
      // push@64
    }
    var d = {colorMode: 0, interpolation: "Linear", isVertical: false, resolution: size, stops: <none>(alloc_array([missing expr], 0))};
    // textureFromData@25716
    return textureFromData(d, null);
  }
}

class hrt.impl.Gradient {
  var data: other;

  static function getCache(): haxe.ds.IntMap {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var cache = engine.resCache.get(hrt.impl.$Gradient);
    if (cache == null) {
      cache = new haxe.ds.IntMap@344();
      // set@2567
      engine.resCache.set(hrt.impl.$Gradient, cache);
    }
    return cache;
  }

  static function fillTexArrayFromData(tex: h3d.mat.TextureArray, data: other, idx: Int) {
    // closure : <none>@25718
    var genPixels = (data: other) -> {
      var xScale = if (data.isVertical) {
        0;
      } else {
        1;
      };
      var yScale = 1 - xScale;
      // alloc@2929
      var pixels = alloc(data.resolution * xScale + yScale, xScale + data.resolution * yScale, [unknown enum variant]);
      var vec = new h3d.Vector4Impl@323(0, 0, 0, 1);
      while (data.resolution > 0) {
        var x = 0;
        x++;
      }
      return pixels;
    };
    // uploadPixels@2616
    tex.uploadPixels(genPixels(data), 0, idx);
  }

  static function getDefaultGradientData(): other {
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {color: -16777216, position: 0};
    alloc_array([missing expr], 2)[1] = {color: -1, position: 1};
    // <none>@334
    var data = {colorMode: 0, interpolation: "Linear", isVertical: false, resolution: 64, stops: <none>(alloc_array([missing expr], 2))};
    return data;
  }

  static function textureFromData(data: other, forceOrientation: other): h3d.mat.Texture {
    // closure capture
    <construct0>().0 = data;
    // closure capture
    <construct0>().1 = forceOrientation;
    // closure : <none>@25719
    var genPixels = (_: other) -> {
      if (reg0.1 != null) {
      }
      var xScale = if (reg0.0.isVertical) {
        0;
      } else {
        1;
      };
      var yScale = 1 - xScale;
      // alloc@2929
      var pixels = alloc(reg0.0.resolution * xScale + yScale, xScale + reg0.0.resolution * yScale, [unknown enum variant]);
      var vec = new h3d.Vector4Impl@323(0, 0, 0, 1);
      while (reg0.0.resolution > 0) {
        var x = 0;
        x++;
      }
      return pixels;
    };
    // getDataHash@25714
    var hash = getDataHash(data, forceOrientation);
    var cache = getCache();
    // get@2580
    var entry = cache.get(hash);
    if (entry != null) {
      return entry;
    }
    // fromPixels@2882
    var texture = fromPixels(genPixels(), [unknown enum variant]);
    // closure capture
    <construct0>().0 = genPixels;
    // closure capture
    <construct0>().1 = texture;
    // closure : <none>@25720
    texture.realloc = (_: other) -> {
      // uploadPixels@2616
      reg0.1.uploadPixels(reg0.0(), null, null);
    };
    // set@2579
    cache.set(hash, texture);
    return texture;
  }

  static function __constructor__(_: hrt.impl.Gradient) {
    this.data = {colorMode: 0, interpolation: "Linear", isVertical: false, resolution: 32, stops: new hl.types.ArrayObj@45()};
  }

  static function getDataHash(data: other, forceOrientation: other): Int {
    // hash@6207
    var hash = hash(data.resolution, null);
    if (forceOrientation != null) {
    }
    if (data.isVertical) {
    }
    // hash@6207
    hash = hash(1, hash);
    // charCodeAt@3
    // hash@6207
    hash = hash(data.interpolation.charCodeAt(0), hash);
    // charCodeAt@3
    // hash@6207
    hash = hash(data.interpolation.charCodeAt(1), hash);
    // hash@6207
    hash = hash(data.colorMode, hash);
    while (data.stops.length > 0) {
      if (data.stops.length <= 0) {
        var stop = null;
      }
      stop = data.stops.array[0];
      0++;
      // hash@6207
      hash = hash(stop.color, hash);
      // hash@6207
      hash = hash(stop.position * 2147483647, hash);
    }
    return hash;
  }

  static function evalData(data: other, position: Float, outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    var i = 0;
    while (data.stops.length > i) {
      if (data.stops.length <= i) {
      }
      i++;
    }
    var firstStopIdx = if (0 > i - 1) {
      0;
    } else {
      if (i - 1 > data.stops.length - 1) {
        data.stops.length - 1;
      } else {
        i - 1;
      };
    };
    var secondStopIdx = if (0 > i) {
      0;
    } else {
      if (i > data.stops.length - 1) {
        data.stops.length - 1;
      } else {
        i;
      };
    };
    var firstStop = if (data.stops.length <= firstStopIdx) {
      null;
    } else {
      data.stops.array[firstStopIdx];
    };
    var secondStop = if (data.stops.length <= secondStopIdx) {
      null;
    } else {
      data.stops.array[secondStopIdx];
    };
    var c1 = firstStop.color;
    var c2 = secondStop.color;
    var distance = secondStop.position - firstStop.position;
    var offsetFromSecondStop = secondStop.position - position;
    var blend = if (distance != 0) {
      1 - offsetFromSecondStop / distance;
    } else {
      0;
    };
    blend = 0;
    blend = 1;
    var func = if (hrt.impl.$ColorSpace.colorModes.length <= data.colorMode) {
      null;
    } else {
      hrt.impl.$ColorSpace.colorModes.array[data.colorMode];
    };
    var start = func.ARGBToValue(new hrt.impl.Color@5256(c1, true), null);
    var end = func.ARGBToValue(new hrt.impl.Color@5256(c2, true), null);
    if (data.interpolation != null) {
      if (data.interpolation.length == 8) {
      }
    }
    if (data.interpolation.length != 0) {
      if (data.interpolation != null) {
        if (data.interpolation.length == 5) {
        }
      }
    }
    if (data.interpolation.length != 0) {
      if (data.interpolation != null) {
        if (data.interpolation.length == 6) {
        }
      }
    }
    if (data.interpolation.length != 0) {
      throw hrt.impl.$ColorSpace.colorModes.array[data.colorMode]
    } else {
      var i0 = firstStopIdx - 1;
      var i3 = secondStopIdx + 1;
      if (0 > i0) {
        i0 = firstStopIdx;
      }
      if (data.stops.length <= i3) {
        i3 = data.stops.length - 1;
      }
      if (data.stops.length <= i0) {
      }
      var c0 = func.ARGBToValue(new hrt.impl.Color@5256(data.stops.array[i0].color, true), null);
      if (data.stops.length <= i3) {
      }
      var c3 = func.ARGBToValue(new hrt.impl.Color@5256(data.stops.array[i3].color, true), null);
      if (func.name == "H") {
      }
    }
    var tmp = func.valueToARGB(outVector, null);
    return outVector;
  }

  static function textureFromCDB(g: other, size: Int): h3d.mat.Texture {
    if (g == null) {
      return null;
    }
    // alloc_array@333
    // <none>@334
    // get_data@17864
    while (get_data(g).colors.length > 0) {
      var i = 0;
      i++;
      // get_data@17864
      if (get_data(g).positions.length <= i) {
      }
      // get_data@17864
      if (get_data(g).colors.length <= i) {
      }
      // push@64
    }
    var d = {colorMode: 0, interpolation: "Linear", isVertical: false, resolution: size, stops: <none>(alloc_array([missing expr], 0))};
    // textureFromData@25716
    return textureFromData(d, null);
  }

  function eval(outVector: Float, _: h3d.Vector4Impl): h3d.Vector4Impl {
    // evalData@23895
    return evalData(this.data, position, outVector);
  }

  function toTexture(): h3d.mat.Texture {
    // textureFromData@25716
    return textureFromData(this.data, null);
  }
}

static function <none>(data: other): hxd.Pixels {
  var xScale = if (data.isVertical) {
    0;
  } else {
    1;
  };
  var yScale = 1 - xScale;
  // alloc@2929
  var pixels = alloc(data.resolution * xScale + yScale, xScale + data.resolution * yScale, [unknown enum variant]);
  var vec = new h3d.Vector4Impl@323(0, 0, 0, 1);
  while (data.resolution > 0) {
    var x = 0;
    x++;
  }
  return pixels;
}

static function <none>(_: other): hxd.Pixels {
  if (reg0.1 != null) {
  }
  var xScale = if (reg0.0.isVertical) {
    0;
  } else {
    1;
  };
  var yScale = 1 - xScale;
  // alloc@2929
  var pixels = alloc(reg0.0.resolution * xScale + yScale, xScale + reg0.0.resolution * yScale, [unknown enum variant]);
  var vec = new h3d.Vector4Impl@323(0, 0, 0, 1);
  while (reg0.0.resolution > 0) {
    var x = 0;
    x++;
  }
  return pixels;
}

static function <none>(_: other) {
  // uploadPixels@2616
  reg0.1.uploadPixels(reg0.0(), null, null);
}

