// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$Missile extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(explosion: hrt.prefab.Resource, mspeed: hrt.prefab.Resource, target: Float, targetPoint: ent.Entity, system: h3d.VectorImpl, _: ent.System) {
    if (this.onHit == null) {
      // closure : onHit@23443
      this.onHit = this.onHit;
    }
    this.res = res;
    this.mspeed = mspeed;
    this.target = target;
    this.targetPoint = targetPoint;
    this.explosionRes = explosion;
    // __constructor__@17540
    __constructor__(this, system);
    // getClass@15771
    if (getClass(this) == ent.ux.tool.$Missile) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.ux.tool.Missile extends ent.ux.UXObject {
  var target: ent.Entity;
  var targetPoint: h3d.VectorImpl;
  var res: hrt.prefab.Resource;
  var mspeed: Float;
  var explosionRes: hrt.prefab.Resource;
  static var __clid: Int;

  dynamic function onHit(_: Bool) {}

  static function __constructor__(res: ent.ux.tool.Missile, explosion: hrt.prefab.Resource, mspeed: hrt.prefab.Resource, target: Float, targetPoint: ent.Entity, system: h3d.VectorImpl, _: ent.System) {
    if (this.onHit == null) {
      // closure : onHit@23443
      this.onHit = this.onHit;
    }
    this.res = res;
    this.mspeed = mspeed;
    this.target = target;
    this.targetPoint = targetPoint;
    this.explosionRes = explosion;
    // __constructor__@17540
    __constructor__(this, system);
    // getClass@15771
    if (getClass(this) == ent.ux.tool.$Missile) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function getModel(): hxd.res.Resource {
    return this.res;
  }

  function getTargetPoint(): h3d.VectorImpl {
    if (this.target != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // getAbsPos@3919
      return new h3d.VectorImpl@664(this.targetPoint.x * this.target.obj.getAbsPos()._11 + this.targetPoint.y * this.target.obj.getAbsPos()._21 + this.targetPoint.z * this.target.obj.getAbsPos()._31 + this.target.obj.getAbsPos()._41 - get_value(st.$State.CURRENT_MODE).0.s3d.x, this.targetPoint.x * this.target.obj.getAbsPos()._12 + this.targetPoint.y * this.target.obj.getAbsPos()._22 + this.targetPoint.z * this.target.obj.getAbsPos()._32 + this.target.obj.getAbsPos()._42 - get_value(st.$State.CURRENT_MODE).0.s3d.y, this.targetPoint.x * this.target.obj.getAbsPos()._13 + this.targetPoint.y * this.target.obj.getAbsPos()._23 + this.targetPoint.z * this.target.obj.getAbsPos()._33 + this.target.obj.getAbsPos()._43 - get_value(st.$State.CURRENT_MODE).0.s3d.z);
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    return new h3d.VectorImpl@664(this.targetPoint.x - get_value(st.$State.CURRENT_MODE).0.s3d.x, this.targetPoint.y - get_value(st.$State.CURRENT_MODE).0.s3d.y, this.targetPoint.z - get_value(st.$State.CURRENT_MODE).0.s3d.z);
  }

  function getTargetDir(): h3d.VectorImpl {
    // getTargetPoint@23441
    // math_sqrt@15808
    return new h3d.VectorImpl@664(this.getTargetPoint().x - this.x * 1 / math_sqrt(0), this.getTargetPoint().y - this.y * 1 / math_sqrt(0), this.getTargetPoint().z - this.z * 1 / math_sqrt(0));
  }

  function update(_: Float) {
    if (this.target != null) {
      // isRemoved@5414
      if (this.target.isRemoved()) {
        this.onHit(false);
        // remove@5078
        this.remove();
        return;
      }
    }
    // getTargetDir@23442
    var dir = this.getTargetDir();
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    var velocity.x = dir.x * this.mspeed * dt * $Const.NANOPARSEC_TO_DISTANCE;
    var velocity.y = dir.y * this.mspeed * dt * $Const.NANOPARSEC_TO_DISTANCE;
    var velocity.z = dir.z * this.mspeed * dt * $Const.NANOPARSEC_TO_DISTANCE;
    // update@8751
    this.update(dt);
    // setPosition@5423
    this.setPosition(new h3d.VectorImpl@664(this.x + velocity.x, this.y + velocity.y, this.z + velocity.z));
    // getTargetDir@23442
    var newDir = this.getTargetDir();
    if (this.target != null) {
      // fromPrefabRes@21634
      new dynobj@10325()["offset"] = this.targetPoint;
      // playFx@5432
    } else {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      // fromPrefabRes@21634
      new dynobj@10325()["world"] = true;
      new dynobj@10325()["worldPosition"] = new h3d.VectorImpl@664(this.x, this.y, this.z);
      // playFx@5432
    }
    this.onHit(true);
    // remove@5078
    this.remove();
  }

  function getCLID(): Int {
    return ent.ux.tool.$Missile.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@17536
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@17537
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@17538
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@17539
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

