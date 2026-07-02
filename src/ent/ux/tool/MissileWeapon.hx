// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$MissileWeapon extends hl.Class {

  dynamic function __constructor__(unit: <none>, attachment: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@23437
    __constructor__(this, kind, unit, attachment, eid);
  }
}

class ent.ux.tool.MissileWeapon extends ent.ux.Weapon {
  var latestMissile: ent.ux.tool.Missile;

  static function __constructor__(kind: ent.ux.tool.MissileWeapon, unit: <none>, attachment: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@23437
    __constructor__(this, kind, unit, attachment, eid);
  }

  function getBurstTargetPosition(): h3d.VectorImpl {
    // getBurstTargetPosition@23431
    var p = this.getBurstTargetPosition();
    p = new h3d.VectorImpl@664(p.x + $Game._inst.s3d.x, p.y + $Game._inst.s3d.y, p.z + $Game._inst.s3d.z);
    if (this.unit != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
      }
      if (this.unit.__host == null) {
        var e = null;
      } else {
        if (this.unit.toolTarget == null) {
          e = null;
        } else {
          switch (this.unit.toolTarget.constructorIndex) {
            default:
              e = null;
            case 2:
              // hi64get@14398
              // check@14
              if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
              }
              e = null;
            case 3:
              // hi64get@14398
              // check@14
              if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
              }
              if (null != null) {
                // getClientResourceById@8050
              }
              e = null;
          }
        }
      }
    } else {
      e = null;
    }
    if (e != null) {
      // getInvPos@3902
      p.x = p.x * e.obj.getInvPos()._11 + p.y * e.obj.getInvPos()._21 + p.z * e.obj.getInvPos()._31 + e.obj.getInvPos()._41;
      p.y = p.x * e.obj.getInvPos()._12 + p.y * e.obj.getInvPos()._22 + p.z * e.obj.getInvPos()._32 + e.obj.getInvPos()._42;
      p.z = p.x * e.obj.getInvPos()._13 + p.y * e.obj.getInvPos()._23 + p.z * e.obj.getInvPos()._33 + e.obj.getInvPos()._43;
    }
    return p;
  }

  function onBurstStart() {
    // fromPrefabRes@21634
    new dynobj@10325()["follow"] = this.barrelObj;
    // playFx@10744
    if (this.unit != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
      }
      if (this.unit.__host == null) {
      } else {
        if (this.unit.toolTarget == null) {
        } else {
          switch (this.unit.toolTarget.constructorIndex) {
            case 2:
              // hi64get@14398
              // check@14
              if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
              }
            case 3:
              // hi64get@14398
              // check@14
              if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
              }
              if (null != null) {
                // getClientResourceById@8050
              }
          }
        }
      }
    }
    if (this.unit.cinematicSystem != null) {
    }
    if ([missing expr] == null) {
    }
    this.latestMissile = new ent.ux.tool.Missile@15253(new h3d.VectorImpl@664(reg47.x - [missing expr].x, reg47.y - [missing expr].y, reg47.z - [missing expr].z));
    // closure capture
    <construct0>().0 = new ent.ux.tool.Missile@15253(new h3d.VectorImpl@664(reg47.x - [missing expr].x, reg47.y - [missing expr].y, reg47.z - [missing expr].z));
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@28523
    new ent.ux.tool.Missile@15253(new h3d.VectorImpl@664(reg47.x - [missing expr].x, reg47.y - [missing expr].y, reg47.z - [missing expr].z)).onHit = (b: other, _: Bool) -> {
      if (b.1.latestMissile == b.0) {
        b.1.latestMissile = null;
      }
    };
  }
}

static function <none>(b: other, _: Bool) {
  if (b.1.latestMissile == b.0) {
    b.1.latestMissile = null;
  }
}

