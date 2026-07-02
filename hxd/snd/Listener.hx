// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$Listener extends hl.Class {

  dynamic function __constructor__() {
    this.position = new h3d.VectorImpl@664(0, 0, 0);
    this.velocity = new h3d.VectorImpl@664(0, 0, 0);
    this.direction = new h3d.VectorImpl@664(1, 0, 0);
    this.up = new h3d.VectorImpl@664(0, 0, 1);
  }
}

class hxd.snd.Listener {
  var position: h3d.VectorImpl;
  var direction: h3d.VectorImpl;
  var velocity: h3d.VectorImpl;
  var up: h3d.VectorImpl;

  static function __constructor__(_: hxd.snd.Listener) {
    this.position = new h3d.VectorImpl@664(0, 0, 0);
    this.velocity = new h3d.VectorImpl@664(0, 0, 0);
    this.direction = new h3d.VectorImpl@664(1, 0, 0);
    this.up = new h3d.VectorImpl@664(0, 0, 1);
  }

  function syncCamera(_: h3d.Camera) {
    this.position.x = cam.pos.x;
    this.position.y = cam.pos.y;
    this.position.z = cam.pos.z;
    this.direction.x = cam.target.x - cam.pos.x;
    this.direction.y = cam.target.y - cam.pos.y;
    this.direction.z = cam.target.z - cam.pos.z;
    // math_sqrt@15808
    this.direction.x = this.direction.x * 1 / math_sqrt(0);
    this.direction.y = this.direction.y * 1 / math_sqrt(0);
    this.direction.z = this.direction.z * 1 / math_sqrt(0);
    this.up.x = cam.up.x;
    this.up.y = cam.up.y;
    this.up.z = cam.up.z;
  }
}

