// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.FlightPath {
  var pts: hl.types.ArrayObj;
  var samples: hl.types.ArrayObj;
  var changed: Bool;
  var sampling: Int;
  var currSpeed: Float;
  static var UP: h3d.VectorImpl;

  static function __constructor__(sampling: lib.FlightPath, _: other) {
    if (sampling == null) {
    }
    this.currSpeed = 0.01;
    this.changed = false;
    // alloc_array@333
    // <none>@334
    this.pts = <none>(alloc_array([missing expr], 0));
    this.sampling = 25;
    this.changed = true;
  }

  function set_sampling(_: Int): Int {
    this.sampling = v;
    this.changed = true;
    return this.sampling;
  }

  function get_totalLength(): Float {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    return this.samples.array[this.samples.length - 1].length;
  }

  function get_numSample(): Int {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    return this.samples.length;
  }

  function get_numPoint(): Int {
    return this.pts.length;
  }

  function addPoint(control: h3d.VectorImpl, controlBack: h3d.VectorImpl, speed: h3d.VectorImpl, dir: other, up: h3d.VectorImpl, _: h3d.VectorImpl) {
    if (speed != null) {
    }
    this.currSpeed = this.currSpeed;
    var pt = {control: control, controlBack: controlBack, dir: dir, length: 0, pos: pos, speed: this.currSpeed, up: up};
    // push@64
    this.changed = true;
  }

  function getPoint(_: Int): other {
    var pt = if (this.pts.length <= index) {
      null;
    } else {
      this.pts.array[index];
    };
    return {qw: new h3d.Quat@656(pt.dir, pt.up).w, qx: new h3d.Quat@656(pt.dir, pt.up).x, qy: new h3d.Quat@656(pt.dir, pt.up).y, qz: new h3d.Quat@656(pt.dir, pt.up).z, x: pt.pos.x, y: pt.pos.y, z: pt.pos.z};
  }

  function computeData() {
    this.samples = null;
    if (2 <= this.pts.length) {
      // alloc_array@333
      // <none>@334
      this.samples = <none>(alloc_array([missing expr], 0));
      var totalLength = 0;
      if (this.pts.length <= 0) {
      }
      if (this.pts.length <= 0) {
      }
      if (this.pts.array[0].dir != null) {
      } else {
        if (this.pts.length <= 0) {
        }
        // math_sqrt@15808
      }
      if (this.pts.length <= 0) {
      }
      if (this.pts.array[0].up != null) {
      }
      if (this.pts.length <= 0) {
      }
      // push@64
      while (this.pts.length > 1) {
        var i = 1;
        i++;
        if (this.pts.length <= i - 1) {
          var prev = null;
        }
        prev = this.pts.array[i - 1];
        if (this.pts.length <= i) {
          var curr = null;
        }
        curr = this.pts.array[i];
        var p0 = prev.pos;
        var p1.x = prev.pos.x + prev.control.x;
        var p1.y = prev.pos.y + prev.control.y;
        var p1.z = prev.pos.z + prev.control.z;
        if (curr.controlBack != null) {
        }
        var p2.x = curr.pos.x + new h3d.VectorImpl@664(curr.control.x * -1, curr.control.y * -1, curr.control.z * -1).x;
        var p2.y = curr.pos.y + new h3d.VectorImpl@664(curr.control.x * -1, curr.control.y * -1, curr.control.z * -1).y;
        var p2.z = curr.pos.z + new h3d.VectorImpl@664(curr.control.x * -1, curr.control.y * -1, curr.control.z * -1).z;
        var p3 = curr.pos;
        var _this.x = 0;
        var _this.y = 0;
        var _this.z = 0;
        _this.x = p0.x;
        _this.y = p0.y;
        _this.z = p0.z;
        while (this.sampling + 1 > 1) {
          var j = 1;
          j++;
          var t = j / this.sampling;
          var p.x = t * t * t * -p0.x + 3 * p1.x - 3 * p2.x + p3.x + t * t * 3 * p0.x - 6 * p1.x + 3 * p2.x + t * -3 * p0.x + 3 * p1.x + p0.x;
          var p.y = t * t * t * -p0.y + 3 * p1.y - 3 * p2.y + p3.y + t * t * 3 * p0.y - 6 * p1.y + 3 * p2.y + t * -3 * p0.y + 3 * p1.y + p0.y;
          var p.z = t * t * t * -p0.z + 3 * p1.z - 3 * p2.z + p3.z + t * t * 3 * p0.z - 6 * p1.z + 3 * p2.z + t * -3 * p0.z + 3 * p1.z + p0.z;
          var dir = new h3d.VectorImpl@664(3 * t * t * -p0.x + 3 * p1.x - 3 * p2.x + p3.x + 2 * t * 3 * p0.x - 6 * p1.x + 3 * p2.x + -3 * p0.x + 3 * p1.x, 3 * t * t * -p0.y + 3 * p1.y - 3 * p2.y + p3.y + 2 * t * 3 * p0.y - 6 * p1.y + 3 * p2.y + -3 * p0.y + 3 * p1.y, 3 * t * t * -p0.z + 3 * p1.z - 3 * p2.z + p3.z + 2 * t * 3 * p0.z - 6 * p1.z + 3 * p2.z + -3 * p0.z + 3 * p1.z);
          if (prev.dir != null) {
            if (curr.dir != null) {
              dir = new h3d.VectorImpl@664(prev.dir.x * 1 - t + curr.dir.x * t, prev.dir.y * 1 - t + curr.dir.y * t, prev.dir.z * 1 - t + curr.dir.z * t);
            }
          }
          if (prev.dir != null) {
            dir = new h3d.VectorImpl@664(prev.dir.x * 1 - t + dir.x * t, prev.dir.y * 1 - t + dir.y * t, prev.dir.z * 1 - t + dir.z * t);
          }
          if (curr.dir != null) {
            dir = new h3d.VectorImpl@664(dir.x * 1 - t + curr.dir.x * t, dir.y * 1 - t + curr.dir.y * t, dir.z * 1 - t + curr.dir.z * t);
          }
          // math_sqrt@15808
          dir.x = dir.x * 1 / math_sqrt(0);
          dir.y = dir.y * 1 / math_sqrt(0);
          dir.z = dir.z * 1 / math_sqrt(0);
          if (curr.up != null) {
            var up = curr.up;
          }
          up = lib.$FlightPath.UP;
          if (prev.up != null) {
            // math_sqrt@15808
            up = new h3d.VectorImpl@664(prev.up.x * 1 - t + up.x * t * 1 / math_sqrt(0), prev.up.y * 1 - t + up.y * t * 1 / math_sqrt(0), prev.up.z * 1 - t + up.z * t * 1 / math_sqrt(0));
          }
          // math_sqrt@15808
          totalLength = totalLength + math_sqrt(p.x - _this.x * p.x - _this.x + p.y - _this.y * p.y - _this.y + p.z - _this.z * p.z - _this.z);
          // push@64
          _this.x = p.x;
          _this.y = p.y;
          _this.z = p.z;
        }
        curr.length = totalLength;
      }
    }
    this.changed = false;
  }

  function getSamplePosAt(_: Int): h3d.VectorImpl {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= index) {
    }
    if (this.samples.length <= index) {
    }
    if (this.samples.length <= index) {
    }
    return new h3d.VectorImpl@664(this.samples.array[index].x, this.samples.array[index].y, this.samples.array[index].z);
  }

  function getSampleDirAt(_: Int): h3d.VectorImpl {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= index) {
    }
    if (this.samples.length <= index) {
    }
    if (this.samples.length <= index) {
    }
    return new h3d.VectorImpl@664(this.samples.array[index].dirX, this.samples.array[index].dirY, this.samples.array[index].dirZ);
  }

  function getSampleUpAt(_: Int): h3d.VectorImpl {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= index) {
    }
    if (this.samples.length <= index) {
    }
    if (this.samples.length <= index) {
    }
    return new h3d.VectorImpl@664(this.samples.array[index].upX, this.samples.array[index].upY, this.samples.array[index].upZ);
  }

  function getPositionAt(_: Int): h3d.VectorImpl {
    if (this.pts.length <= index) {
    }
    return this.pts.array[index].pos;
  }

  function getControlAt(_: Int): h3d.VectorImpl {
    if (this.pts.length <= index) {
    }
    return this.pts.array[index].control;
  }

  function getPosition(_: Float): h3d.VectorImpl {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples == null) {
      return null;
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    distance = 0;
    distance = this.samples.array[this.samples.length - 1].length;
    if (distance == 0) {
      if (this.changed) {
        // computeData@9429
        this.computeData();
      }
      if (this.samples.length <= 0) {
      }
      if (this.samples.length <= 0) {
      }
      if (this.samples.length <= 0) {
      }
      return new h3d.VectorImpl@664(this.samples.array[0].x, this.samples.array[0].y, this.samples.array[0].z);
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    if (distance == this.samples.array[this.samples.length - 1].length) {
      if (this.changed) {
        // computeData@9429
        this.computeData();
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      return new h3d.VectorImpl@664(this.samples.array[this.samples.length - 1].x, this.samples.array[this.samples.length - 1].y, this.samples.array[this.samples.length - 1].z);
    }
    var i = this.samples.length;
    while (i > 0) {
      reg10--;
      if (this.samples.length <= reg10) {
        var curr = null;
      }
      curr = this.samples.array[reg10];
      if (this.samples.length <= reg10 + 1) {
        var next = null;
      }
      next = this.samples.array[reg10 + 1];
      var localT = distance - curr.length / next.length - curr.length;
      var x = curr.x + localT * next.x - curr.x;
      var y = curr.y + localT * next.y - curr.y;
      var z = curr.z + localT * next.z - curr.z;
      return new h3d.VectorImpl@664(x, y, z);
    }
    return null;
  }

  function getDirection(_: Float): h3d.VectorImpl {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples == null) {
      return null;
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    distance = 0;
    distance = this.samples.array[this.samples.length - 1].length;
    if (distance == 0) {
      if (this.changed) {
        // computeData@9429
        this.computeData();
      }
      if (this.samples.length <= 0) {
      }
      if (this.samples.length <= 0) {
      }
      if (this.samples.length <= 0) {
      }
      return new h3d.VectorImpl@664(this.samples.array[0].dirX, this.samples.array[0].dirY, this.samples.array[0].dirZ);
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    if (distance == this.samples.array[this.samples.length - 1].length) {
      if (this.changed) {
        // computeData@9429
        this.computeData();
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      return new h3d.VectorImpl@664(this.samples.array[this.samples.length - 1].dirX, this.samples.array[this.samples.length - 1].dirY, this.samples.array[this.samples.length - 1].dirZ);
    }
    var i = this.samples.length;
    while (i > 0) {
      reg10--;
      if (this.samples.length <= reg10) {
        var curr = null;
      }
      curr = this.samples.array[reg10];
      if (this.samples.length <= reg10 + 1) {
        var next = null;
      }
      next = this.samples.array[reg10 + 1];
      var localT = distance - curr.length / next.length - curr.length;
      var dx = curr.dirX + localT * next.dirX - curr.dirX;
      var dy = curr.dirY + localT * next.dirY - curr.dirY;
      var dz = curr.dirZ + localT * next.dirZ - curr.dirZ;
      return new h3d.VectorImpl@664(dx, dy, dz);
    }
    return null;
  }

  function getUp(_: Float): h3d.VectorImpl {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples == null) {
      return null;
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    distance = 0;
    distance = this.samples.array[this.samples.length - 1].length;
    if (distance == 0) {
      if (this.changed) {
        // computeData@9429
        this.computeData();
      }
      if (this.samples.length <= 0) {
      }
      if (this.samples.length <= 0) {
      }
      if (this.samples.length <= 0) {
      }
      return new h3d.VectorImpl@664(this.samples.array[0].upX, this.samples.array[0].upY, this.samples.array[0].upZ);
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    if (distance == this.samples.array[this.samples.length - 1].length) {
      if (this.changed) {
        // computeData@9429
        this.computeData();
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      if (this.samples.length <= this.samples.length - 1) {
      }
      return new h3d.VectorImpl@664(this.samples.array[this.samples.length - 1].upX, this.samples.array[this.samples.length - 1].upY, this.samples.array[this.samples.length - 1].upZ);
    }
    var i = this.samples.length;
    while (i > 0) {
      reg10--;
      if (this.samples.length <= reg10) {
        var curr = null;
      }
      curr = this.samples.array[reg10];
      if (this.samples.length <= reg10 + 1) {
        var next = null;
      }
      next = this.samples.array[reg10 + 1];
      var localT = distance - curr.length / next.length - curr.length;
      var ux = curr.upX + localT * next.upX - curr.upX;
      var uy = curr.upY + localT * next.upY - curr.upY;
      var uz = curr.upZ + localT * next.upZ - curr.upZ;
      return new h3d.VectorImpl@664(ux, uy, uz);
    }
    return null;
  }

  function getQuaternion(_: Float): h3d.Quat {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656([missing expr], [missing expr]);
    return q;
  }

  function getTargetSpeed(_: Float): Float {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples == null) {
      return 0;
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    distance = 0;
    distance = this.samples.array[this.samples.length - 1].length;
    if (distance == 0) {
      if (this.samples.length <= 0) {
      }
      return this.samples.array[0].speed;
    }
    var i = this.pts.length;
    while (i > 0) {
      reg9--;
      if (this.pts.length <= reg9) {
        var curr = null;
      }
      curr = this.pts.array[reg9];
      if (this.pts.length <= reg9 + 1) {
        var next = null;
      }
      next = this.pts.array[reg9 + 1];
      return next.speed;
    }
    return 0;
  }

  function getSpeed(_: Float): Float {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples == null) {
      return 0;
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    distance = 0;
    distance = this.samples.array[this.samples.length - 1].length;
    if (distance == 0) {
      if (this.samples.length <= 0) {
      }
      return this.samples.array[0].speed;
    }
    var i = this.pts.length;
    while (i > 0) {
      reg9--;
      if (this.pts.length <= reg9) {
        var curr = null;
      }
      curr = this.pts.array[reg9];
      if (this.pts.length <= reg9 + 1) {
        var next = null;
      }
      next = this.pts.array[reg9 + 1];
      var t = distance - curr.length / next.length - curr.length;
      return curr.speed + t * next.speed - curr.speed;
    }
    return 0;
  }

  function getNextT(_: Float): Float {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples == null) {
      return 0;
    }
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples.length <= this.samples.length - 1) {
    }
    distance = 0;
    distance = this.samples.array[this.samples.length - 1].length;
    if (distance == 0) {
      return 0;
    }
    var i = this.pts.length;
    while (i > 0) {
      reg9--;
      if (this.pts.length <= reg9) {
        var curr = null;
      }
      curr = this.pts.array[reg9];
      if (this.pts.length <= reg9 + 1) {
        var next = null;
      }
      next = this.pts.array[reg9 + 1];
      return distance - curr.length / next.length - curr.length;
    }
    return 0;
  }

  function getClosestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    if (this.changed) {
      // computeData@9429
      this.computeData();
    }
    if (this.samples == null) {
      return null;
    }
    // closure : <none>@37141
    var closestPointOnLine = (start: h3d.VectorImpl, end: h3d.VectorImpl, p: h3d.VectorImpl) -> {
      var length = end.x - start.x * end.x - start.x + end.y - start.y * end.y - start.y + end.z - start.z * end.z - start.z;
      if (length == 0) {
        return start;
      }
      var t = p.x - start.x * end.x - start.x + p.y - start.y * end.y - start.y + p.z - start.z * end.z - start.z / length;
      return start;
      return end;
      return new h3d.VectorImpl@664(start.x + end.x - start.x * t, start.y + end.y - start.y * t, start.z + end.z - start.z * t);
    };
    var bestDist = $Math.POSITIVE_INFINITY;
    if (this.pts.length <= 0) {
    }
    var best = this.pts.array[0].pos;
    while (this.pts.length - 1 > 0) {
      var i = 0;
      i++;
      if (this.pts.length <= i) {
      }
      var start = this.pts.array[i].pos;
      if (this.pts.length <= i + 1) {
      }
      var end = this.pts.array[i + 1].pos;
      var closest = closestPointOnLine(start, end, p);
      var dist = closest.x - p.x * closest.x - p.x + closest.y - p.y * closest.y - p.y + closest.z - p.z * closest.z - p.z;
      bestDist = dist;
      best = closest;
    }
    return best;
  }
}

class lib.$FlightPath extends hl.Class {
  var UP: h3d.VectorImpl;

  dynamic function __constructor__(_: other) {
    if (sampling == null) {
    }
    this.currSpeed = 0.01;
    this.changed = false;
    // alloc_array@333
    // <none>@334
    this.pts = <none>(alloc_array([missing expr], 0));
    this.sampling = 25;
    this.changed = true;
  }
}

static function <none>(start: h3d.VectorImpl, end: h3d.VectorImpl, p: h3d.VectorImpl): h3d.VectorImpl {
  var length = end.x - start.x * end.x - start.x + end.y - start.y * end.y - start.y + end.z - start.z * end.z - start.z;
  if (length == 0) {
    return start;
  }
  var t = p.x - start.x * end.x - start.x + p.y - start.y * end.y - start.y + p.z - start.z * end.z - start.z / length;
  return start;
  return end;
  return new h3d.VectorImpl@664(start.x + end.x - start.x * t, start.y + end.y - start.y * t, start.z + end.z - start.z * t);
}

