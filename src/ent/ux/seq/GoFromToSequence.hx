// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.seq.$GoFromToSequence extends hl.Class {

  dynamic function __constructor__(from: ent.Ship, to: h3d.VectorImpl, toDir: h3d.VectorImpl, duration: h3d.VectorImpl, _: Float) {
    this.from = from;
    this.to = to;
    this.toDir = toDir;
    this.duration = duration;
    // __constructor__@9444
    __constructor__(this, ship);
  }
}

class ent.ux.seq.GoFromToSequence extends ent.ux.CinematicSequence {
  var from: h3d.VectorImpl;
  var to: h3d.VectorImpl;
  var toDir: h3d.VectorImpl;
  var duration: Float;

  static function __constructor__(ship: ent.ux.seq.GoFromToSequence, from: ent.Ship, to: h3d.VectorImpl, toDir: h3d.VectorImpl, duration: h3d.VectorImpl, _: Float) {
    this.from = from;
    this.to = to;
    this.toDir = toDir;
    this.duration = duration;
    // __constructor__@9444
    __constructor__(this, ship);
  }

  function createPath(): other {
    return null;
    var path = new lib.FlightPath@1200(null);
    // math_sqrt@15808
    var dist = math_sqrt(this.to.x - this.from.x * this.to.x - this.from.x + this.to.y - this.from.y * this.to.y - this.from.y + this.to.z - this.from.z * this.to.z - this.from.z);
    var speed = dist / this.duration;
    // getLocalUp@5499
    // addPoint@9427
    addPoint(path, this.from, new h3d.VectorImpl@664(0, 0, 0), null, speed, new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), this.ship.getLocalUp());
    new h3d.VectorImpl@664(0, 0, 0).x = this.from.x + 0.5 * this.to.x - this.from.x;
    new h3d.VectorImpl@664(0, 0, 0).y = this.from.y + 0.5 * this.to.y - this.from.y;
    new h3d.VectorImpl@664(0, 0, 0).z = this.from.z + 0.5 * this.to.z - this.from.z;
    // getLocalUp@5499
    // addPoint@9427
    addPoint(path, new h3d.VectorImpl@664(0, 0, 0), new h3d.VectorImpl@664(0, 0, 0), null, speed, this.toDir, this.ship.getLocalUp());
    // getLocalUp@5499
    // addPoint@9427
    addPoint(path, this.to, new h3d.VectorImpl@664(0, 0, 0), null, speed, this.toDir, this.ship.getLocalUp());
    return {currDist: 0, currSpeed: 0, path: path};
  }

  function onStart() {
    // get_isMine@9415
    if (this.get_isMine()) {
      // lockInput@13204
      $Game._inst.shipCtrl.lockInput(null);
      // setCinematic@13722
      $Game._inst.ui.setCinematic(true);
    }
  }

  function doUpdate(_: Float): Bool {
    // bypassSequence@23511
    if (bypassSequence(null)) {
      return true;
    }
    if (this.path == null) {
    }
    return false;
  }

  function onEnd() {
    // get_isMine@9415
    if (this.get_isMine()) {
      // stop@9004
      this.ship.stop();
      // setCinematic@13722
      $Game._inst.ui.setCinematic(false);
      // unlockInput@13205
      $Game._inst.shipCtrl.unlockInput();
    }
    this.ship.__host = null;
    // setPosition@5423
    this.ship.setPosition(this.to);
    this.ship.__host = this.ship.__host;
  }

  function vec3Lerp(b: h3d.VectorImpl, t: h3d.VectorImpl, _: Float): h3d.VectorImpl {
    var r = new h3d.VectorImpl@664(0, 0, 0);
    r.x = a.x + t * b.x - a.x;
    r.y = a.y + t * b.y - a.y;
    r.z = a.z + t * b.z - a.z;
    return r;
  }
}

