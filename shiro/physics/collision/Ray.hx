// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.$Ray extends hl.Class {

  dynamic function __constructor__() {}

  dynamic function fromHeaps(): other {
    var r = new shiro.physics.collision.Ray@1899();
    var pos.x = v.px;
    var pos.y = v.py;
    var pos.z = v.pz;
    var dir.x = v.lx;
    var dir.y = v.ly;
    var dir.z = v.lz;
    r.origin.x = pos.x;
    r.origin.y = pos.y;
    r.origin.z = pos.z;
    r.direction.x = dir.x;
    r.direction.y = dir.y;
    r.direction.z = dir.z;
    return r;
  }
}

class shiro.physics.collision.Ray {
  var origin: other;
  var direction: other;

  static function __constructor__(_: other) {}

  static function fromHeaps(v: h3d.col.Ray): other {
    var r = new shiro.physics.collision.Ray@1899();
    var pos.x = v.px;
    var pos.y = v.py;
    var pos.z = v.pz;
    var dir.x = v.lx;
    var dir.y = v.ly;
    var dir.z = v.lz;
    r.origin.x = pos.x;
    r.origin.y = pos.y;
    r.origin.z = pos.z;
    r.direction.x = dir.x;
    r.direction.y = dir.y;
    r.direction.z = dir.z;
    return r;
  }

  function clone(): other {
    var ray = new shiro.physics.collision.Ray@1899();
    ray.origin.x = this.origin.x;
    ray.origin.y = this.origin.y;
    ray.origin.z = this.origin.z;
    ray.direction.x = this.direction.x;
    ray.direction.y = this.direction.y;
    ray.direction.z = this.direction.z;
    return ray;
  }

  function load(_: other) {
    this.origin.x = r.origin.x;
    this.origin.y = r.origin.y;
    this.origin.z = r.origin.z;
    this.direction.x = r.direction.x;
    this.direction.y = r.direction.y;
    this.direction.z = r.direction.z;
  }

  function setOrigin(y: Float, z: Float, _: Float) {
    this.origin.x = x;
    this.origin.y = y;
    this.origin.z = z;
  }

  function set_origin(_: other): other {
    this.origin.x = o.x;
    this.origin.y = o.y;
    this.origin.z = o.z;
    return this.origin;
  }

  function setDirection(ly: Float, lz: Float, _: Float) {
    this.direction.x = lx;
    this.direction.y = ly;
    this.direction.z = lz;
  }

  function set_direction(_: other): other {
    this.direction.x = dir.x;
    this.direction.y = dir.y;
    this.direction.z = dir.z;
    return this.direction;
  }

  function getPoint(_: Float): other {
    return new shiro.physics.math.Vec3Impl@1637(this.origin.x + this.direction.x * fraction, this.origin.y + this.direction.y * fraction, this.origin.z + this.direction.z * fraction);
  }

  function toHeaps(): h3d.col.Ray {
    var ray = new h3d.col.Ray@1406();
    ray.px = this.origin.x;
    ray.py = this.origin.y;
    ray.pz = this.origin.z;
    ray.lx = this.origin.x;
    ray.ly = this.origin.y;
    ray.lz = this.origin.z;
    return ray;
  }
}

