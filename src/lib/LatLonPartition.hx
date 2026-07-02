// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.LatLonPartition {
  var split: Int;
  var cells: hl.types.ArrayObj;
  var minLat: Int;
  var minLon: Int;
  var maxLat: Int;
  var maxLon: Int;

  static function sq(x: Float): Float {
    return x * x;
  }

  static function __constructor__(split: lib.LatLonPartition, _: Int) {
    this.split = split;
    // alloc_array@333
    // <none>@334
    var i = 0;
    while (split * split > i) {
      i++;
      // alloc_array@333
      // <none>@334
      // push@64
    }
    this.cells = <none>(alloc_array([missing expr], 0));
  }

  function normalize(_: Float): Float {
    l = l % 6.283185307179586;
    l = l + 6.283185307179586;
    return l;
  }

  function lonToX(_: Float): Int {
    // math_floor@619
    return math_floor(this.split * l / 6.283185307179586);
  }

  function latToY(_: Float): Int {
    // math_floor@619
    return math_floor(this.split * l / 3.141592653589793);
  }

  function getIndexFromLatLon(lon: Float, _: Float): Int {
    // math_floor@619
    // math_floor@619
    return math_floor(this.split * lon / 6.283185307179586) + math_floor(this.split * lat / 3.141592653589793) * this.split;
  }

  function getIndex(y: Int, _: Int): Int {
    return x + y * this.split;
  }

  function add(lon: Float, size: Float, idx: Float, _: other) {
    idx = if (idx == null) {
      0;
    } else {
      idx;
    };
    lat = lat % 6.283185307179586 + 6.283185307179586;
    lon = lon % 6.283185307179586 + 6.283185307179586;
    var p = new lib.Position@31736(lat, lon, size, idx);
    var k = this.split + this.split * this.split;
    if (this.cells.length <= k) {
    }
  }

  function remove(lon: Float, idx: Float, _: Int): Bool {
    lat = lat % 6.283185307179586 + 6.283185307179586;
    lon = lon % 6.283185307179586 + 6.283185307179586;
    // math_floor@619
    // math_floor@619
    var k = math_floor(this.split * lon / 6.283185307179586) + math_floor(this.split * lat / 3.141592653589793) * this.split;
    if (this.cells.length <= k) {
    }
    while (null.array[k].length > 0) {
      if (null.array[k].length <= 0) {
        var p = null;
      }
      p = null.array[k].array[0];
      0++;
      if (p.idx == idx) {
        if (this.cells.length <= k) {
        }
        // remove@74
        return true;
      }
    }
    return false;
  }

  function calcBlock(lon: Float, rdist: Float, _: Float) {
    // math_sin@16701
    var bias = 1 / 0.0001 + math_sin(lat);
    // math_floor@619
    this.minLat = math_floor(this.split * reg5 + 6.283185307179586 - rdist / 3.141592653589793);
    // math_floor@619
    this.maxLat = math_floor(this.split * reg8 + 6.283185307179586 + rdist / 3.141592653589793);
    // math_floor@619
    this.minLon = math_floor(this.split * reg11 + 6.283185307179586 - rdist * bias / 6.283185307179586);
    // math_floor@619
    this.maxLon = math_floor(this.split * reg13 + 6.283185307179586 + rdist * bias / 6.283185307179586);
    if (0 > this.minLat) {
      this.minLat = 0;
      this.minLon = 0;
      this.maxLon = this.split - 1;
    }
    if (this.split <= this.maxLat) {
      this.maxLat = this.split - 1;
      this.minLon = 0;
      this.maxLon = this.split - 1;
    }
  }

  function wrapX(_: Int): Int {
    if (0 > ilon) {
      return ilon + this.split;
    }
    if (this.split <= ilon) {
      return ilon - this.split;
    }
    return ilon;
  }

  function getNearCartesian(lon: Float, dist: Float, radius: Float, _: Float): Int {
    // math_atan2@16707
    var rdist = math_atan2(dist, radius);
    // calcBlock@11207
    this.calcBlock(lat, lon, rdist);
    // math_sin@16701
    // math_cos@16700
    var _this.x = radius * math_sin(lat) * math_cos(lon);
    // math_sin@16701
    // math_sin@16701
    var _this.y = radius * math_sin(lat) * math_sin(lon);
    // math_cos@16700
    var _this.z = radius * math_cos(lat);
    while (this.maxLat + 1 > this.minLat) {
      var ilat = this.minLat;
      ilat++;
      while (this.maxLon + 1 > this.minLon) {
        var ilon = this.minLon;
        ilon++;
        if (0 > ilon) {
        }
        if (this.split <= ilon) {
        }
        var k = ilon + ilat * this.split;
        if (this.cells.length <= k) {
        }
        while (null.array[k].length > 0) {
          if (null.array[k].length <= 0) {
            var p = null;
          }
          p = null.array[k].array[0];
          0++;
          // math_sin@16701
          // math_cos@16700
          var pos.x = radius * math_sin(p.lat) * math_cos(p.lon);
          // math_sin@16701
          // math_sin@16701
          var pos.y = radius * math_sin(p.lat) * math_sin(p.lon);
          // math_cos@16700
          var pos.z = radius * math_cos(p.lat);
          var d = pos.x - _this.x * pos.x - _this.x + pos.y - _this.y * pos.y - _this.y + pos.z - _this.z * pos.z - _this.z;
          return p.idx;
        }
      }
    }
    return -1;
  }

  function getNear(lon: Float, dist: Float, radius: Float, closest: Float, _: other): Int {
    closest = if (closest == null) {
      true;
    } else {
      closest;
    };
    // math_atan2@16707
    var rdist = math_atan2(dist, radius);
    // calcBlock@11207
    this.calcBlock(lat, lon, rdist);
    var idx = -1;
    while (this.maxLat + 1 > this.minLat) {
      var ilat = this.minLat;
      ilat++;
      while (this.maxLon + 1 > this.minLon) {
        var ilon = this.minLon;
        ilon++;
        if (0 > ilon) {
        }
        if (this.split <= ilon) {
        }
        var k = ilon + ilat * this.split;
        if (this.cells.length <= k) {
        }
        while (null.array[k].length > 0) {
          if (null.array[k].length <= 0) {
            var p = null;
          }
          p = null.array[k].array[0];
          0++;
          var dy = p.lat - lat % 6.283185307179586;
          dy = dy - 6.283185307179586;
          dy = dy + 6.283185307179586;
          var dx = p.lon - lon % 6.283185307179586;
          dx = dx - 6.283185307179586;
          dx = dx + 6.283185307179586;
          var d = dx * dx + dy * dy + 0 * 0;
          // math_atan2@16707
          var size = math_atan2(p.size, radius);
          if (!closest) {
            return p.idx;
          }
          idx = p.idx;
          rdist = d;
        }
      }
    }
    return idx;
  }

  function exists(_: Int): Bool {
    while (this.cells.length > 0) {
      if (this.cells.length <= 0) {
        var c = null;
      }
      c = this.cells.array[0];
      0++;
      while (c.length > 0) {
        if (c.length <= 0) {
          var p = null;
        }
        p = c.array[0];
        0++;
        if (p.idx == idx) {
          return true;
        }
      }
    }
    return false;
  }
}

class lib.$Position extends hl.Class {

  dynamic function __constructor__(lon: Float, size: Float, idx: Float, _: Int) {
    this.lat = lat;
    this.lon = lon;
    this.size = size;
    this.idx = idx;
  }
}

class lib.$LatLonPartition extends hl.Class {

  dynamic function sq(): Float {
    return x * x;
  }

  dynamic function __constructor__(_: Int) {
    this.split = split;
    // alloc_array@333
    // <none>@334
    var i = 0;
    while (split * split > i) {
      i++;
      // alloc_array@333
      // <none>@334
      // push@64
    }
    this.cells = <none>(alloc_array([missing expr], 0));
  }
}

