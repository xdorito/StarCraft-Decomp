// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$DeployPathwayExit extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // __constructor__@20568
    __constructor__(this, inf);
    var win = new ui.win.SelectPathwayHolderDialog@18819();
    // closure : cancel@13499
    win.onClose = this.cancel;
    // closure : <none>@42448
    win.onSelectItem = this.<none>;
    this.selectWindow = win;
    var shape = new shiro.physics.collision.shapes.SphereShape@7396($Const.PathwayDeployDistance);
    // createDynamic@5338
    this.collisionBody = $Game._inst.physics.createDynamic(shape, null, null);
  }
}

class ui.input.DeployPathwayExit extends ui.input.SkillInput {
  var selectWindow: ui.Window;
  var collisionBody: other;

  static function __constructor__(inf: ui.input.DeployPathwayExit, _: ui.SkillInfo) {
    // __constructor__@20568
    __constructor__(this, inf);
    var win = new ui.win.SelectPathwayHolderDialog@18819();
    // closure : cancel@13499
    win.onClose = this.cancel;
    // closure : <none>@42448
    win.onSelectItem = this.<none>;
    this.selectWindow = win;
    var shape = new shiro.physics.collision.shapes.SphereShape@7396($Const.PathwayDeployDistance);
    // createDynamic@5338
    this.collisionBody = $Game._inst.physics.createDynamic(shape, null, null);
  }

  function doRemove() {
    // doRemove@20566
    this.doRemove();
    // closure : <none>@42449
    this.selectWindow.onClose = () -> {
    };
    if (this.selectWindow != null) {
      if (this.selectWindow.parent != null) {
        this.selectWindow.parent.visible(this.selectWindow);
      }
    }
    // disposeDynamic@5341
    $Game._inst.physics.disposeDynamic(this.collisionBody);
  }

  function checkCanUse(): other {
    // getHolders@26788
    if (getHolders($Game._inst.me).length == 0) {
      return InvalidAction("DeployPathwayExit", "NoPathwayHolder", null);
    }
    if (this.skill.attachment == null) {
      return InvalidAction("GenericMessage", "NoAmmoSelected", null);
    }
    var player = $Game._inst.me;
    // getCompatibleAttachments@20587
    var possibleAttachments = getCompatibleAttachments(this.skill.inf, player);
    // contains@73
    if (!possibleAttachments.contains(this.skill.attachment)) {
      return InvalidAction("GenericMessage", "InvalidData", null);
    }
    // hasAmmo@11291
    if (!player.storage.hasAmmo(this.skill.attachment, 1)) {
      return InvalidAction("GenericMessage", "NoAmmo", null);
    }
    // checkCanUse@20563
    return this.checkCanUse();
  }

  function deploy(_: ent.b.PathwayHolder) {
    var ship = $Game._inst.me.currentShip;
    // getRotation@8738
    // toMatrix@4363
    var sysMat = ship.getRotation().toMatrix(null);
    sysMat._41 = ship.x;
    sysMat._42 = ship.y;
    sysMat._43 = ship.z;
    // getDirection@4186
    sysMat._41 = sysMat._41 + sysMat.getDirection().x * $Const.PathwayDeployDistance;
    sysMat._42 = sysMat._42 + sysMat.getDirection().y * $Const.PathwayDeployDistance;
    sysMat._43 = sysMat._43 + sysMat.getDirection().z * $Const.PathwayDeployDistance;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var hasHit = <none>(alloc_array([missing expr], 1));
    // from@19646
    // from@19646
    // closure : <none>@42450
    // dynamicCast@5344
    dynamicCast($Game._inst.physics, this.collisionBody, sysMat, new h3d.VectorImpl@664(1, 0, 0), 0, from([unknown enum variant]) || from([unknown enum variant]), hasHit.<none>);
    if (hasHit.length <= 0) {
    }
    if (hasHit.array[0]) {
      // formatError@19029
      // alertCustom@13737
      return;
    }
    var po = {qw: new h3d.Quat@656(sysMat).w, qx: new h3d.Quat@656(sysMat).x, qy: new h3d.Quat@656(sysMat).y, qz: new h3d.Quat@656(sysMat).z, x: sysMat._41, y: sysMat._42, z: sysMat._43};
    // check@14
    if (ent.$SpaceBase.check(h.parentState)) {
    }
    // closure : <none>@42451
    // playerDeployPathwayExit@17407
    null.sharedData.playerDeployPathwayExit(h, po, ship.<none>);
  }
}

static function <none>(h: ui.input.DeployPathwayExit, _: ent.b.PathwayHolder) {
  if (reg1 != null) {
    // deploy@42447
    h.deploy(reg1);
  }
  // cancel@13499
  h.cancel();
}

static function <none>() {}

static function <none>(contact: hl.types.ArrayObj, _: other): Bool {
  if (reg1.body.ent == $Game._inst.me.currentShip) {
    return false;
  }
  if (contact.length <= 0) {
    // __expand@84
    contact.__expand(0);
  }
  contact.array[0] = true;
  return true;
}

static function <none>(success: ent.Ship, _: Bool) {
  if (reg1) {
    if (success.cinematicSystem != null) {
    }
    // syncClientPathways@5543
    success.currentSystem.syncClientPathways();
  }
}

