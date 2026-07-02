// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.seq.$LandingPadDockingSequence extends hl.Class {

  dynamic function getPath(ship: ent.Ship, from: other): lib.FlightPath {
    if (from == null) {
      // getRotation@8738
      // toMatrix@4363
      var m = ship.getRotation().toMatrix(null);
      m._41 = ship.x;
      m._42 = ship.y;
      m._43 = ship.z;
    } else {
      // math_sqrt@15808
    }
    new h3d.VectorImpl@664(m._11, m._12, m._13).x = new h3d.VectorImpl@664(m._11, m._12, m._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._11, m._12, m._13).y = new h3d.VectorImpl@664(m._11, m._12, m._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._11, m._12, m._13).z = new h3d.VectorImpl@664(m._11, m._12, m._13).z * 1 / math_sqrt(0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(m._31, m._32, m._33).x = new h3d.VectorImpl@664(m._31, m._32, m._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._31, m._32, m._33).y = new h3d.VectorImpl@664(m._31, m._32, m._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._31, m._32, m._33).z = new h3d.VectorImpl@664(m._31, m._32, m._33).z * 1 / math_sqrt(0);
    from = {qw: new h3d.Quat@656(new h3d.VectorImpl@664(m._11, m._12, m._13), new h3d.VectorImpl@664(m._31, m._32, m._33)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(m._11, m._12, m._13), new h3d.VectorImpl@664(m._31, m._32, m._33)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(m._11, m._12, m._13), new h3d.VectorImpl@664(m._31, m._32, m._33)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(m._11, m._12, m._13), new h3d.VectorImpl@664(m._31, m._32, m._33)).z, x: m._41, y: m._42, z: m._43};
    var path = new lib.FlightPath@1200(null);
    if (ship != null) {
    }
    if (null == null) {
      return null;
    }
    // getRotation@5721
    // toMatrix@4363
    var lpm = landingPad.getRotation().toMatrix(null);
    lpm._41 = landingPad.x;
    lpm._42 = landingPad.y;
    lpm._43 = landingPad.z;
    if (landingPad.setup == null) {
      // initPrefab@5375
    }
    // getSystemPosition@11742
    // getAbsPos@4870
    var dest = landingPad.setup.getSystemPosition(1, null, null).getAbsPos(null);
    var gear.x = 0;
    var gear.y = 0;
    if (ship.model.size != null) {
    }
    var gear.z = -null / 2;
    dest._41 = dest._41 - gear.x;
    dest._42 = dest._42 - gear.y;
    dest._43 = dest._43 - gear.z;
    // clone@4182
    var padAir = dest.clone();
    padAir._43 = padAir._43 + $Const.DockingPadZPathAnchor;
    // multiply@4170
    padAir.multiply(padAir, lpm);
    // multiply@4170
    dest.multiply(dest, lpm);
    // addPoint@9427
    addPoint(path, new h3d.VectorImpl@664(from.x, from.y, from.z), new h3d.VectorImpl@664(0, 0, 0), null, $Const.DockingPadApproachSpeed / $Const.DISTANCE_TO_NANOPARSEC, new h3d.VectorImpl@664(1 - 2 * from.qy * from.qy + from.qz * from.qz, 2 * from.qx * from.qy + from.qz * from.qw, 2 * from.qx * from.qz - from.qy * from.qw), new h3d.VectorImpl@664(2 * from.qx * from.qz + from.qy * from.qw, 2 * from.qy * from.qz - from.qx * from.qw, 1 - 2 * from.qx * from.qx + from.qy * from.qy));
    new h3d.VectorImpl@664(0, 0, 0).x = padAir._41;
    new h3d.VectorImpl@664(0, 0, 0).y = padAir._42;
    new h3d.VectorImpl@664(0, 0, 0).z = padAir._43;
    // math_sqrt@15808
    new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).x = new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).y = new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).z = new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).z * 1 / math_sqrt(0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).x = new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).y = new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).z = new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).z * 1 / math_sqrt(0);
    // addPoint@9427
    addPoint(path, new h3d.VectorImpl@664(0, 0, 0), new h3d.VectorImpl@664(0, 0, 0), null, $Const.DockingPadApproachSpeed / $Const.DISTANCE_TO_NANOPARSEC, new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13), new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33));
    new h3d.VectorImpl@664(0, 0, 0).x = dest._41;
    new h3d.VectorImpl@664(0, 0, 0).y = dest._42;
    new h3d.VectorImpl@664(0, 0, 0).z = dest._43;
    // math_sqrt@15808
    new h3d.VectorImpl@664(dest._11, dest._12, dest._13).x = new h3d.VectorImpl@664(dest._11, dest._12, dest._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(dest._11, dest._12, dest._13).y = new h3d.VectorImpl@664(dest._11, dest._12, dest._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(dest._11, dest._12, dest._13).z = new h3d.VectorImpl@664(dest._11, dest._12, dest._13).z * 1 / math_sqrt(0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(dest._31, dest._32, dest._33).x = new h3d.VectorImpl@664(dest._31, dest._32, dest._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(dest._31, dest._32, dest._33).y = new h3d.VectorImpl@664(dest._31, dest._32, dest._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(dest._31, dest._32, dest._33).z = new h3d.VectorImpl@664(dest._31, dest._32, dest._33).z * 1 / math_sqrt(0);
    // addPoint@9427
    addPoint(path, new h3d.VectorImpl@664(0, 0, 0), new h3d.VectorImpl@664(0, 0, 0), null, $Const.DockingPadDownSpeed / $Const.DISTANCE_TO_NANOPARSEC, new h3d.VectorImpl@664(dest._11, dest._12, dest._13), new h3d.VectorImpl@664(dest._31, dest._32, dest._33));
    return path;
  }

  dynamic function __constructor__(landingPad: ent.Ship, from: ent.b.LandingPad, _: other) {
    this.landingPad = landingPad;
    this.from = from;
    this.persona = ship.lastUser.persona;
    this.savedLocation = this.persona.location;
    // __constructor__@9444
    __constructor__(this, ship);
    // getPoint@9428
    this.to = this.path.path.getPoint(this.path.path.pts.length - 1);
  }
}

class ent.ux.seq.LandingPadDockingSequence extends ent.ux.CinematicSequence {
  var landingPad: ent.b.LandingPad;
  var from: other;
  var persona: ent.Persona;
  var to: other;
  var savedLocation: other;

  static function getPath(landingPad: ent.b.LandingPad, ship: ent.Ship, from: other): lib.FlightPath {
    if (from == null) {
      // getRotation@8738
      // toMatrix@4363
      var m = ship.getRotation().toMatrix(null);
      m._41 = ship.x;
      m._42 = ship.y;
      m._43 = ship.z;
    } else {
      // math_sqrt@15808
    }
    new h3d.VectorImpl@664(m._11, m._12, m._13).x = new h3d.VectorImpl@664(m._11, m._12, m._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._11, m._12, m._13).y = new h3d.VectorImpl@664(m._11, m._12, m._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._11, m._12, m._13).z = new h3d.VectorImpl@664(m._11, m._12, m._13).z * 1 / math_sqrt(0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(m._31, m._32, m._33).x = new h3d.VectorImpl@664(m._31, m._32, m._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._31, m._32, m._33).y = new h3d.VectorImpl@664(m._31, m._32, m._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._31, m._32, m._33).z = new h3d.VectorImpl@664(m._31, m._32, m._33).z * 1 / math_sqrt(0);
    from = {qw: new h3d.Quat@656(new h3d.VectorImpl@664(m._11, m._12, m._13), new h3d.VectorImpl@664(m._31, m._32, m._33)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(m._11, m._12, m._13), new h3d.VectorImpl@664(m._31, m._32, m._33)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(m._11, m._12, m._13), new h3d.VectorImpl@664(m._31, m._32, m._33)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(m._11, m._12, m._13), new h3d.VectorImpl@664(m._31, m._32, m._33)).z, x: m._41, y: m._42, z: m._43};
    var path = new lib.FlightPath@1200(null);
    if (ship != null) {
    }
    if (null == null) {
      return null;
    }
    // getRotation@5721
    // toMatrix@4363
    var lpm = landingPad.getRotation().toMatrix(null);
    lpm._41 = landingPad.x;
    lpm._42 = landingPad.y;
    lpm._43 = landingPad.z;
    if (landingPad.setup == null) {
      // initPrefab@5375
    }
    // getSystemPosition@11742
    // getAbsPos@4870
    var dest = landingPad.setup.getSystemPosition(1, null, null).getAbsPos(null);
    var gear.x = 0;
    var gear.y = 0;
    if (ship.model.size != null) {
    }
    var gear.z = -null / 2;
    dest._41 = dest._41 - gear.x;
    dest._42 = dest._42 - gear.y;
    dest._43 = dest._43 - gear.z;
    // clone@4182
    var padAir = dest.clone();
    padAir._43 = padAir._43 + $Const.DockingPadZPathAnchor;
    // multiply@4170
    padAir.multiply(padAir, lpm);
    // multiply@4170
    dest.multiply(dest, lpm);
    // addPoint@9427
    addPoint(path, new h3d.VectorImpl@664(from.x, from.y, from.z), new h3d.VectorImpl@664(0, 0, 0), null, $Const.DockingPadApproachSpeed / $Const.DISTANCE_TO_NANOPARSEC, new h3d.VectorImpl@664(1 - 2 * from.qy * from.qy + from.qz * from.qz, 2 * from.qx * from.qy + from.qz * from.qw, 2 * from.qx * from.qz - from.qy * from.qw), new h3d.VectorImpl@664(2 * from.qx * from.qz + from.qy * from.qw, 2 * from.qy * from.qz - from.qx * from.qw, 1 - 2 * from.qx * from.qx + from.qy * from.qy));
    new h3d.VectorImpl@664(0, 0, 0).x = padAir._41;
    new h3d.VectorImpl@664(0, 0, 0).y = padAir._42;
    new h3d.VectorImpl@664(0, 0, 0).z = padAir._43;
    // math_sqrt@15808
    new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).x = new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).y = new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).z = new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13).z * 1 / math_sqrt(0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).x = new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).y = new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).z = new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33).z * 1 / math_sqrt(0);
    // addPoint@9427
    addPoint(path, new h3d.VectorImpl@664(0, 0, 0), new h3d.VectorImpl@664(0, 0, 0), null, $Const.DockingPadApproachSpeed / $Const.DISTANCE_TO_NANOPARSEC, new h3d.VectorImpl@664(padAir._11, padAir._12, padAir._13), new h3d.VectorImpl@664(padAir._31, padAir._32, padAir._33));
    new h3d.VectorImpl@664(0, 0, 0).x = dest._41;
    new h3d.VectorImpl@664(0, 0, 0).y = dest._42;
    new h3d.VectorImpl@664(0, 0, 0).z = dest._43;
    // math_sqrt@15808
    new h3d.VectorImpl@664(dest._11, dest._12, dest._13).x = new h3d.VectorImpl@664(dest._11, dest._12, dest._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(dest._11, dest._12, dest._13).y = new h3d.VectorImpl@664(dest._11, dest._12, dest._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(dest._11, dest._12, dest._13).z = new h3d.VectorImpl@664(dest._11, dest._12, dest._13).z * 1 / math_sqrt(0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(dest._31, dest._32, dest._33).x = new h3d.VectorImpl@664(dest._31, dest._32, dest._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(dest._31, dest._32, dest._33).y = new h3d.VectorImpl@664(dest._31, dest._32, dest._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(dest._31, dest._32, dest._33).z = new h3d.VectorImpl@664(dest._31, dest._32, dest._33).z * 1 / math_sqrt(0);
    // addPoint@9427
    addPoint(path, new h3d.VectorImpl@664(0, 0, 0), new h3d.VectorImpl@664(0, 0, 0), null, $Const.DockingPadDownSpeed / $Const.DISTANCE_TO_NANOPARSEC, new h3d.VectorImpl@664(dest._11, dest._12, dest._13), new h3d.VectorImpl@664(dest._31, dest._32, dest._33));
    return path;
  }

  static function __constructor__(ship: ent.ux.seq.LandingPadDockingSequence, landingPad: ent.Ship, from: ent.b.LandingPad, _: other) {
    this.landingPad = landingPad;
    this.from = from;
    this.persona = ship.lastUser.persona;
    this.savedLocation = this.persona.location;
    // __constructor__@9444
    __constructor__(this, ship);
    // getPoint@9428
    this.to = this.path.path.getPoint(this.path.path.pts.length - 1);
  }

  function get_isMine(): Bool {
    if (this.ship.lastUser == $Game._inst.me) {
    }
    return false;
  }

  function createPath(): other {
    // getPath@23534
    var path = getPath(this.landingPad, this.ship, this.from);
    if (path == null) {
      return null;
    }
    return {currDist: 0, currSpeed: this.ship.maxSpeed * this.ship.thrust, path: path};
  }

  function onStart() {
    if (this.ship != null) {
    }
    // onEnterShip@10181
    this.persona.onEnterShip(null);
    this.ship.__host = null;
    if (this.ship.dynamicSyncPos != null) {
    }
    if (false != false) {
      this.ship.__host = null;
      // set_x@8754
      // set_y@8755
      // set_z@8756
      this.ship.__host = this.ship.__host;
      this.ship.dynamicSyncPos = null;
    }
    // set_thrust@8726
    // set_x@8754
    // set_y@8755
    // set_z@8756
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
    this.ship.__host = this.ship.__host;
    this.persona.__host = null;
    // set_location@10086
    this.persona.__host = this.persona.__host;
    this.persona.player.__host = null;
    // set_currentShip@7014
    this.persona.player.__host = this.persona.player.__host;
    // get_isMine@23529
    if (this.get_isMine()) {
      // lockInput@13204
      $Game._inst.shipCtrl.lockInput(null);
      // setCinematic@13722
      $Game._inst.ui.setCinematic(true);
      // syncControllers@4971
      $Game._inst.syncControllers(null);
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
    this.ship.__host = null;
    if (this.ship.dynamicSyncPos != null) {
    }
    if (true != false) {
      this.ship.dynamicSyncPos = new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z);
    }
    // set_status@9130
    // set_maxSpeed@8792
    // set_thrust@8726
    if (this.to != null) {
      // getLocalUp@5499
      // set_x@8754
      // set_y@8755
      // set_z@8756
      // set_rotateX@8716
      // set_rotateY@8717
      // set_rotateZ@8718
      // set_rotateUpX@8719
      // set_rotateUpY@8720
      // set_rotateUpZ@8721
    }
    // syncPosition@8731
    this.ship.syncPosition();
    this.ship.__host = this.ship.__host;
    this.persona.__host = null;
    // set_location@10086
    this.persona.__host = this.persona.__host;
    this.persona.player.__host = null;
    // set_currentShip@7014
    this.persona.player.__host = this.persona.player.__host;
    // get_isMine@23529
    if (this.get_isMine()) {
      // onExitShip@10182
      this.persona.onExitShip();
      // setCinematic@13722
      $Game._inst.ui.setCinematic(false);
      // syncControllers@4971
      $Game._inst.syncControllers(null);
      // unlockInput@13205
      $Game._inst.shipCtrl.unlockInput();
    }
  }
}

