// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.seq.$StationUndockingSequence extends hl.Class {

  dynamic function __constructor__(station: ent.Ship, access: ent.b.Station, instanceID: other, _: Int) {
    // alloc_array@333
    // <none>@334
    this.extraSfx = <none>(alloc_array([missing expr], 0));
    this.savedStatus = null;
    this.transition = [unknown enum variant];
    this.station = station;
    this.access = access;
    if (ship.lastUser != null) {
    }
    if (null == ship) {
    }
    if (null != null) {
    }
    this.persona = null;
    // __constructor__@9444
    __constructor__(this, ship);
    if (this.path.path.changed) {
      // computeData@9429
      this.path.path.computeData();
    }
    if (this.path.path.samples.length <= this.path.path.samples.length - 1) {
    }
    var l = this.path.path.samples.array[this.path.path.samples.length - 1].length;
    // getPosition@9435
    var pos = this.path.path.getPosition(l);
    // getDirection@9436
    var dir = this.path.path.getDirection(l);
    // getUp@9437
    var up = this.path.path.getUp(l);
    this.targetTransform = {qw: new h3d.Quat@656(dir, up).w, qx: new h3d.Quat@656(dir, up).x, qy: new h3d.Quat@656(dir, up).y, qz: new h3d.Quat@656(dir, up).z, x: pos.x, y: pos.y, z: pos.z};
    this.savedStatus = ship.status;
  }
}

class ent.ux.seq.StationUndockingSequence extends ent.ux.CinematicSequence {
  var station: ent.b.Station;
  var access: other;
  var persona: ent.Persona;
  var targetTransform: other;
  var alert: ui.win.OverlayAlert;
  var transition: other;
  var savedStatus: other;
  var extraSfx: hl.types.ArrayObj;

  static function __constructor__(ship: ent.ux.seq.StationUndockingSequence, station: ent.Ship, access: ent.b.Station, instanceID: other, _: Int) {
    // alloc_array@333
    // <none>@334
    this.extraSfx = <none>(alloc_array([missing expr], 0));
    this.savedStatus = null;
    this.transition = [unknown enum variant];
    this.station = station;
    this.access = access;
    if (ship.lastUser != null) {
    }
    if (null == ship) {
    }
    if (null != null) {
    }
    this.persona = null;
    // __constructor__@9444
    __constructor__(this, ship);
    if (this.path.path.changed) {
      // computeData@9429
      this.path.path.computeData();
    }
    if (this.path.path.samples.length <= this.path.path.samples.length - 1) {
    }
    var l = this.path.path.samples.array[this.path.path.samples.length - 1].length;
    // getPosition@9435
    var pos = this.path.path.getPosition(l);
    // getDirection@9436
    var dir = this.path.path.getDirection(l);
    // getUp@9437
    var up = this.path.path.getUp(l);
    this.targetTransform = {qw: new h3d.Quat@656(dir, up).w, qx: new h3d.Quat@656(dir, up).x, qy: new h3d.Quat@656(dir, up).y, qz: new h3d.Quat@656(dir, up).z, x: pos.x, y: pos.y, z: pos.z};
    this.savedStatus = ship.status;
  }

  function createPath(): other {
    // getUndockPath@10567
    var path = this.station.docking.getUndockPath(this.ship, this.access, null);
    if (path == null) {
      return null;
    }
    return {currDist: 0, currSpeed: 0, path: path};
  }

  function onStart() {
    // get_isMine@9415
    if (this.get_isMine()) {
      $Game._inst.audioContext.forceLocation = "Station";
      $Game._inst.audioContext.lockUpdate = true;
      // syncControllers@4971
      $Game._inst.syncControllers(null);
      // setCinematic@13722
      $Game._inst.ui.setCinematic(true);
      if (this.alert != null) {
        // stop@13809
        this.alert.stop();
      }
      // alertCustom@13737
      this.alert = alertCustom($Game._inst.ui, $Texts.ui_msg_undocking, null, null, [unknown enum variant]);
      $Game._inst.shipCtrl.overrideIndoor = true;
      // lockInput@13204
      $Game._inst.shipCtrl.lockInput(null);
      // loadCache@11798
      // setAmbiance@13121
      $Game._inst.ambiance.setAmbiance(get_loader().loadCache("prefabs/lighting/interior.prefab", hrt.prefab.$Resource), null);
      this.transition = [unknown enum variant];
      // updateSfxAmbient@23526
      this.updateSfxAmbient("Station_Transition");
      // showHangar@10569
      this.station.docking.showHangar(this.access.room >> 8 && 255, this.access.room >> 6 && 3);
      // setPlanetsVisibility@13249
      $Game._inst.persoCtrl.setPlanetsVisibility(true);
    }
    if (this.persona != null) {
      if (this.ship != null) {
      }
      // onEnterShip@10181
      this.persona.onEnterShip(null);
    }
    this.ship.__host = null;
    // getDockPos@9472
    // set_x@8754
    // set_y@8755
    // set_z@8756
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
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
    // set_status@9130
    this.ship.__host = this.ship.__host;
  }

  function doUpdate(_: Float): Bool {
    // bypassSequence@23511
    if (bypassSequence(null)) {
      return true;
    }
    // checkTransition@23525
    this.checkTransition();
    if (this.path == null) {
    }
    return false;
  }

  function onEnd() {
    // get_isMine@9415
    if (this.get_isMine()) {
      if (this.alert != null) {
        // stop@13809
        this.alert.stop();
      }
      this.alert = null;
      // setCinematic@13722
      $Game._inst.ui.setCinematic(false);
      $Game._inst.shipCtrl.overrideIndoor = null;
      // unlockInput@13205
      $Game._inst.ctrl.unlockInput();
      // checkTransition@23525
      this.checkTransition();
      // shipUpdate@23527
      this.shipUpdate();
      // setSpeed@8762
      // stopTransition@13178
      $Game._inst.ctrl.stopTransition();
    }
    this.ship.__host = null;
    if (this.ship.dynamicSyncPos != null) {
    }
    if (true != false) {
      this.ship.dynamicSyncPos = new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z);
    }
    // set_status@9130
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
    // syncControllers@4971
    $Game._inst.syncControllers(null);
    $Game._inst.audioContext.forceLocation = null;
    $Game._inst.audioContext.lockUpdate = false;
    $Game._inst.needSyncWorld = true;
  }

  function checkTransition() {
    // getDockConfig@9471
    var entrance = this.station.getDockConfig(this.access.room).entrance;
    var prefab = entrance.docking;
    // locatePrefab@5436
    var obj = this.station.locatePrefab(prefab);
    // getAbsPos@3919
    var p.x = 0;
    var p.y = 0;
    var p.z = 0;
    p.x = this.ship.obj.getAbsPos()._41;
    p.y = this.ship.obj.getAbsPos()._42;
    p.z = this.ship.obj.getAbsPos()._43;
    switch (this.transition.constructorIndex) {
      case 2:
        // getBounds@3903
        $Game._inst.audioContext.forceLocation = null;
        $Game._inst.audioContext.lockUpdate = false;
        // play@16634
        // updateSfxAmbient@23526
        this.updateSfxAmbient(null);
        this.transition = [unknown enum variant];
      case 3:
        // getBounds@3903
        this.transition = [unknown enum variant];
        // play@16634
        // updateSfxAmbient@23526
        this.updateSfxAmbient("Corridor");
        // shipUpdate@23527
        this.shipUpdate();
        $Game._inst.shipCtrl.overrideIndoor = false;
    }
  }

  function updateSfxAmbient(_: <none>) {
    var locID = if (this.transition == [unknown enum variant]) {
      if ($Game._inst.me.currentShip.cinematicSystem != null) {
      }
      $Game._inst.me.currentShip.currentSystem.inf.id;
    } else {
      this.station.soInf.id;
    };
    if (locID != null) {
    }
    // set@533
    new haxe.ds.StringMap@137().set("LocationID", "None");
    if (room != null) {
    }
    // set@533
    new haxe.ds.StringMap@137().set("Room", "None");
    // setParams@8257
    shiro.audio.$Audio.AMBIENT.setParams(new haxe.ds.StringMap@137());
  }

  function shipUpdate() {
    // get_isMine@9415
    if (this.get_isMine()) {
      // loadCache@11798
      // setAmbiance@13121
      $Game._inst.ambiance.setAmbiance(get_loader().loadCache("prefabs/lighting/space.prefab", hrt.prefab.$Resource), null);
    }
  }
}

