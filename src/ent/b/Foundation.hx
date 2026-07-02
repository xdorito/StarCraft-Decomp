// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.FoundationPreview extends ent.b.BuildingPreview {
  var attachement: ent.b.BaseBuilding;
  var dheight: Float;
  var overwrite: Bool;
  var lat: Int;
  var lon: Int;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.FoundationPreview) {}

  static function __constructor__(base: ent.b.FoundationPreview, planet: ent.SpaceBase, localPersona: ent.Planet, _: ent.Persona) {
    this.overwrite = false;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@17306
    __constructor__(this, base, planet, "Foundation", localPersona);
    // getClass@15771
    if (getClass(this) == ent.b.$FoundationPreview) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_altitude(): Float {
    // check@14
    if (ent.$SpaceBase.check(this.attachement.parentState)) {
    }
    var a = if (null != null) {
      null;
    } else {
      this.attachement;
    };
    // rawDistance@5420
    return a.rawDistance(a.planet) + this.dheight;
  }

  function syncPosition() {
    if (this.attachement == null) {
      return;
    }
    // check@14
    var sb = if (ent.$SpaceBase.check(this.attachement.parentState)) {
      this.attachement.parentState;
    } else {
      null;
    };
    if (sb != null) {
      // check@14
      if (ent.$SpaceBase.check(this.attachement.parentState)) {
      }
      if (null != null) {
      }
      // rawDistance@5420
      // get_mainBuilding@17123
      // getAnchorRotation@17190
      // _getPosition@17282
    } else {
      // check@14
      if (ent.$SpaceBase.check(this.attachement.parentState)) {
      }
      if (null != null) {
      }
      // rawDistance@5420
      // _getPosition@17282
    }
    // setPosition@5423
    this.setPosition(_getPosition(this.attachement.planet, this.attachement, new h3d.VectorImpl@664(this.attachement.x, this.attachement.y, this.attachement.z), this.attachement.(), this.lat, this.lon, this.attachement.rawDistance(this.attachement.planet) + this.dheight));
    // syncPosition@5666
    this.syncPosition();
  }

  function isInWorld(): Bool {
    return true;
  }

  function syncNeighbours(_: hl.types.ArrayObj) {
    // check@14
    if (ent.$SpaceBase.check(this.attachement.parentState)) {
    }
    if (null != null) {
    }
    // rawDistance@5420
    // _setVisibilityState@17276
    _setVisibilityState(this, this.lat, this.lon, this.attachement.rawDistance(this.attachement.planet) + this.dheight, previews);
  }

  function getRotation(): h3d.Quat {
    // check@14
    var sb = if (ent.$SpaceBase.check(this.attachement.parentState)) {
      this.attachement.parentState;
    } else {
      null;
    };
    if (sb != null) {
      // getAnchorRotation@17190
      // _getRotation@17279
      return _getRotation(sb.planet, new h3d.VectorImpl@664(sb.x, sb.y, sb.z), sb.getAnchorRotation());
    }
    // _getRotation@17279
    return _getRotation(this.attachement.planet, new h3d.VectorImpl@664(this.attachement.x, this.attachement.y, this.attachement.z), this.attachement.());
  }

  function show(enabled: Bool, _: other) {
    enabled = if (enabled == null) {
      false;
    } else {
      enabled;
    };
    // show@17300
    this.show(b, enabled);
    if (this.obj != null) {
      if (this.obj.flags && 2 != 0) {
      }
    }
    if (null != null) {
      if (null) {
        if (this.overwrite) {
          if (this.obj != null) {
            this.obj.flags = this.obj.flags && 2 ^ -1;
          }
        }
      }
    }
  }

  function getCLID(): Int {
    return ent.b.$FoundationPreview.__clid;
  }

  function unserializeInit() {
    // unserializeInit@5781
    this.unserializeInit();
    this.overwrite = false;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@17367
    doUnserialize(__ctx, this);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@17302
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@17303
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@17304
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@17305
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

class ent.b.$Foundation extends hl.Class {
  var __clid: Int;

  dynamic function _setVisibilityState(lat: Int, lon: Int, alt: Float, previews: hl.types.ArrayObj) {
    // getHeightStepDelta@17275
    var d1 = getHeightStepDelta(fnd, lat, lon - 1, alt, previews);
    // getHeightStepDelta@17275
    var d2 = getHeightStepDelta(fnd, lat - 1, lon, alt, previews);
    // getHeightStepDelta@17275
    var d3 = getHeightStepDelta(fnd, lat, lon + 1, alt, previews);
    // getHeightStepDelta@17275
    var d4 = getHeightStepDelta(fnd, lat + 1, lon, alt, previews);
    var sh = $Const.FoundationMaxStairSteps;
    if (-sh <= d1) {
    }
    if (d1 <= 0) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Edge_A", 1, null, true);
    if (-sh <= d2) {
    }
    if (d2 <= 0) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Edge_A", 2, null, true);
    if (-sh <= d3) {
    }
    if (d3 <= 0) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Edge_A", 3, null, true);
    if (-sh <= d4) {
    }
    if (d4 <= 0) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Edge_A", 4, null, true);
    if (-sh <= d1) {
    }
    if (0 > d1) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Stairs_Edge_A", 1, null, false);
    if (-sh <= d2) {
    }
    if (0 > d2) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Stairs_Edge_A", 2, null, false);
    if (-sh <= d3) {
    }
    if (0 > d3) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Stairs_Edge_A", 3, null, false);
    if (-sh <= d4) {
    }
    if (0 > d4) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Stairs_Edge_A", 4, null, false);
    var e1 = if (d1 == 0) {
      true;
    } else {
      false;
    };
    var e2 = if (d2 == 0) {
      true;
    } else {
      false;
    };
    var e3 = if (d3 == 0) {
      true;
    } else {
      false;
    };
    var e4 = if (d4 == 0) {
      true;
    } else {
      false;
    };
    // getHeightStepDelta@17275
    var ec1 = if (getHeightStepDelta(fnd, lat - 1, lon - 1, alt, previews) == 0) {
      true;
    } else {
      false;
    };
    // getHeightStepDelta@17275
    var ec2 = if (getHeightStepDelta(fnd, lat - 1, lon + 1, alt, previews) == 0) {
      true;
    } else {
      false;
    };
    // getHeightStepDelta@17275
    var ec3 = if (getHeightStepDelta(fnd, lat + 1, lon + 1, alt, previews) == 0) {
      true;
    } else {
      false;
    };
    // getHeightStepDelta@17275
    var ec4 = if (getHeightStepDelta(fnd, lat + 1, lon - 1, alt, previews) == 0) {
      true;
    } else {
      false;
    };
    // _setNeighbourAngle@17274
    _setNeighbourAngle(fnd, 1, e1, e2, ec1);
    // _setNeighbourAngle@17274
    _setNeighbourAngle(fnd, 2, e2, e3, ec2);
    // _setNeighbourAngle@17274
    _setNeighbourAngle(fnd, 3, e3, e4, ec3);
    // _setNeighbourAngle@17274
    _setNeighbourAngle(fnd, 4, e4, e1, ec4);
  }

  dynamic function setVisible(prefix: <none>, order: Int, type: <none>, visible: Bool) {
    order = order - 1 + fnd.rotation / 1.5707963267948966 + 0.5 % 4 + 1;
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    if (type != null) {
      // __add__@21
    }
    // __add__@21
    var name = prefix + "_0" + order + "";
    var obj = fnd.obj.cullingCollider(name);
    if (obj == null) {
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Unknown object " + string(obj) + " in foundation")
    }
    if (visible) {
      obj.flags = obj.flags || 2;
    } else {
      obj.flags = obj.flags && 2 ^ -1;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var childOf = <none>(alloc_array([missing expr], 1));
    // closure : <none>@28310
    if (childOf.length <= 0) {
      // __expand@84
      childOf.__expand(0);
    }
    childOf.array[0] = childOf.<none>;
    if (fnd.setup == null) {
      // initPrefab@5375
    }
    // getSystemPositions@11741
    while (fnd.setup.getSystemPositions(5, null, null).length > 0) {
      if (fnd.setup.getSystemPositions(5, null, null).length <= 0) {
        var p = null;
      }
      p = fnd.setup.getSystemPositions(5, null, null).array[0];
      0++;
      // locatePrefab@5436
      var o = fnd.locatePrefab(p);
      if (childOf.length <= 0) {
      }
      if (childOf.array[0](o, obj)) {
        if (!visible) {
          o.flags = o.flags || 1024;
        }
        o.flags = o.flags && 1024 ^ -1;
      }
    }
  }

  dynamic function positionToGrid(sbase: ent.SpaceBase): h3d.VectorImpl {
    var baseShift = if (sbase != null) {
      // get_mainBuilding@17123
      if (sbase.get_mainBuilding().setup == null) {
      }
      // getFoundationsShift@17284
      getFoundationsShift(sbase.get_mainBuilding().setup, null, null);
    } else {
      new h3d.VectorImpl@664(0, 0, 0);
    };
    if (sbase != null) {
      // get2dCoordinates@17191
    }
    var p2d = if (null != null) {
      null;
    } else {
      new h2d.col.PointImpl@447(0, 0);
    };
    var fw = $Const.FoundationWidth;
    pos = new h3d.VectorImpl@664(p2d.x / fw + baseShift.x, p2d.y / fw + baseShift.y, 0);
    return pos;
  }

  dynamic function getFoundationsBounds(rotate: Float, snap: other, margin: other): h3d.col.Bounds {
    snap = if (snap == null) {
      false;
    } else {
      snap;
    };
    margin = if (margin == null) {
      0;
    } else {
      margin;
    };
    var bounds = setup.collider;
    if (bounds == null) {
      new h3d.col.Bounds@672().xMin = 0;
      new h3d.col.Bounds@672().yMin = 0;
      new h3d.col.Bounds@672().zMin = 0;
      new h3d.col.Bounds@672().xMax = 1;
      new h3d.col.Bounds@672().yMax = 1;
      new h3d.col.Bounds@672().zMax = 0;
      return new h3d.col.Bounds@672();
    }
    bounds = new h3d.col.Bounds@672();
    bounds.xMin = bounds.xMin;
    bounds.xMax = bounds.xMax;
    bounds.yMin = bounds.yMin;
    bounds.yMax = bounds.yMax;
    bounds.zMin = bounds.zMin;
    bounds.zMax = bounds.zMax;
    var m = new h3d.MatrixImpl@649();
    // initRotationZ@4152
    m.initRotationZ(rotate);
    // transform@4245
    bounds.transform(m);
    var fw = $Const.FoundationWidth;
    var len.x = -bounds.xMin + margin * 2 / fw;
    var len.y = -bounds.yMin + margin * 2 / fw;
    var len.z = 0;
    if (snap) {
      // math_ceil@621
      len.x = math_ceil(len.x - 0.0000000001);
      // math_ceil@621
      len.y = math_ceil(len.y - 0.0000000001);
    }
    bounds = new h3d.col.Bounds@672();
    bounds.xMin = -len.x / 2;
    bounds.yMin = -len.y / 2;
    bounds.zMin = 0;
    bounds.xMax = -len.x / 2 + len.x;
    bounds.yMax = -len.y / 2 + len.y;
    bounds.zMax = 0;
    return bounds;
  }

  dynamic function getUpAtGridPositionB(lat: Float, lon: Float): h3d.VectorImpl {
    // getUpAtGridPosition@17272
    return getUpAtGridPosition(b.planet, new h3d.VectorImpl@664(b.x, b.y, b.z), b.(), lat, lon);
  }

  dynamic function getHeightStepDelta(lat: Int, lon: Int, alt: Float, previews: hl.types.ArrayObj): Int {
    var step = $Const.FoundationHeightSnap;
    // check@14
    var spaceBase = if (ent.$SpaceBase.check(fnd.parentState)) {
      fnd.parentState;
    } else {
      null;
    };
    if (spaceBase != null) {
      // getFoundationObj@17146
      var f = spaceBase.getFoundationObj(lat, lon);
      if (f != null) {
        // check@14
        if (ent.$SpaceBase.check(f.parentState)) {
        }
        // check@14
        if (ent.$SpaceBase.check(f.parentState)) {
        }
        // rawDistance@5420
        // math_round@16697
        return math_round(null.rawDistance(null.planet) + f.dheight - alt / step);
      }
    }
    if (previews != null) {
      f = null;
      while (previews.length > 0) {
        if (previews.length <= 0) {
        }
        0++;
        if (previews.array[0].lat == lat) {
          if (previews.array[0].lon == lon) {
            f = previews.array[0];
            break;
          }
        }
      }
    } else {
      f = null;
    }
    if (f != null) {
      // check@14
      if (ent.$SpaceBase.check(f.attachement.parentState)) {
      }
      if (null != null) {
      }
      // rawDistance@5420
      // math_round@16697
      return math_round(f.attachement.rawDistance(f.attachement.planet) + f.dheight - alt / step);
    }
    return -99;
  }

  dynamic function _getRotation(gridOrigin: h3d.VectorImpl, gridRotation: h3d.Quat): h3d.Quat {
    var p.x = gridOrigin.x - planet.x;
    var p.y = gridOrigin.y - planet.y;
    var p.z = gridOrigin.z - planet.z;
    // getUpAtGridPosition@17272
    var pRot = getUpAtGridPosition(planet, gridOrigin, gridRotation, 0, 1);
    var _this.x = pRot.y * p.z - pRot.z * p.y;
    var _this.y = pRot.z * p.x - pRot.x * p.z;
    var _this.z = pRot.x * p.y - pRot.y * p.x;
    var dir = new h3d.VectorImpl@664(_this.y * pRot.z - _this.z * pRot.y, _this.z * pRot.x - _this.x * pRot.z, _this.x * pRot.y - _this.y * pRot.x);
    var quat = new h3d.Quat@656(null, null, null, null);
    quat = new h3d.Quat@656(dir, pRot);
    return quat;
  }

  dynamic function getUpAtGridPositionSB(lat: Float, lon: Float): h3d.VectorImpl {
    // getAnchorRotation@17190
    // getUpAtGridPosition@17272
    return getUpAtGridPosition(sb.planet, new h3d.VectorImpl@664(sb.x, sb.y, sb.z), sb.getAnchorRotation(), lat, lon);
  }

  dynamic function getUpAtGridPosition(gridOrigin: h3d.VectorImpl, gridRotation: h3d.Quat, lat: Float, lon: Float): h3d.VectorImpl {
    // math_sqrt@15808
    var r = math_sqrt(gridOrigin.x - planet.x * gridOrigin.x - planet.x + gridOrigin.y - planet.y * gridOrigin.y - planet.y + gridOrigin.z - planet.z * gridOrigin.z - planet.z);
    // math_atan2@16707
    var a = math_atan2($Const.FoundationWidth, r);
    var q = new h3d.Quat@656(gridRotation.x, gridRotation.y, gridRotation.z, gridRotation.w);
    q = new h3d.Quat@656(q, [missing expr]);
    // normalize@4350
    q.normalize();
    return new h3d.VectorImpl@664(2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y);
  }

  dynamic function getFoundationsShift(rotation: other, margin: other): h3d.VectorImpl {
    rotation = if (rotation == null) {
      0;
    } else {
      rotation;
    };
    margin = if (margin == null) {
      0;
    } else {
      margin;
    };
    // getFoundationsBounds@17285
    var b = getFoundationsBounds(setup, rotation, true, margin);
    if ([missing expr] % 2 == 0) {
    }
    if ([missing expr] % 2 % 2 == 0) {
    }
    return new h3d.VectorImpl@664(0, 0, 0);
  }

  dynamic function _getPositionB(abs: Int, ord: Int, alt: Float): h3d.VectorImpl {
    // _getPosition@17282
    return _getPosition(b.planet, b, new h3d.VectorImpl@664(b.x, b.y, b.z), b.(), abs, ord, alt);
  }

  dynamic function _getPositionSB(abs: Int, ord: Int, alt: Float): h3d.VectorImpl {
    // get_mainBuilding@17123
    // getAnchorRotation@17190
    // _getPosition@17282
    return _getPosition(sb.planet, sb.get_mainBuilding(), new h3d.VectorImpl@664(sb.x, sb.y, sb.z), sb.getAnchorRotation(), abs, ord, alt);
  }

  dynamic function __constructor__(planet: ent.SpaceBase, lat: ent.Planet, lon: Int, dheight: Int, _: Float) {
    this.dismantlable = false;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@5800
    __constructor__(this, p, "Foundation");
    // setOrbit@5624
    setOrbit(this, planet, null, null, null);
    // setRelativePosition@17258
    this.setRelativePosition(lat, lon);
    this.dheight = dheight;
    // syncPosition@17259
    this.syncPosition();
    // getClass@15771
    if (getClass(this) == ent.b.$Foundation) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function getFoundationsGridRect(sysPos: h3d.VectorImpl, rotation: Float, spaceBase: ent.SpaceBase): other {
    var margin = $Const.FoundationMargin;
    // getFoundationsBounds@17285
    var bounds = getFoundationsBounds(setup, rotation, true, margin);
    // math_round@16697
    var shift.x = if (math_round(bounds.xMax - bounds.xMin) % 2 == 0) {
      0.5;
    } else {
      0;
    };
    // math_round@16697
    var shift.y = if (math_round(bounds.yMax - bounds.yMin) % 2 == 0) {
      0.5;
    } else {
      0;
    };
    var shift.z = 0;
    // positionToGrid@17283
    var gridPos.x = positionToGrid(sysPos, spaceBase).x + shift.x;
    var gridPos.y = positionToGrid(sysPos, spaceBase).y + shift.y;
    var gridPos.z = positionToGrid(sysPos, spaceBase).z + shift.z;
    // math_round@16697
    gridPos.x = math_round(gridPos.x);
    // math_round@16697
    gridPos.y = math_round(gridPos.y);
    // math_round@16697
    // math_round@16697
    // math_round@16697
    // math_round@16697
    return {minX: gridPos.x + math_round(bounds.xMin), minY: gridPos.y + math_round(bounds.yMin), sizeX: math_round(bounds.xMax - bounds.xMin), sizeY: math_round(bounds.yMax - bounds.yMin)};
  }

  dynamic function doUnserialize(__this: ent.b.Foundation) {}

  dynamic function _getPosition(mainBuilding: ent.b.BaseBuilding, gridPosition: h3d.VectorImpl, gridRotation: h3d.Quat, abs: Int, ord: Int, alt: Float): h3d.VectorImpl {
    var pp.x = planet.x;
    var pp.y = planet.y;
    var pp.z = planet.z;
    if (mainBuilding.setup == null) {
      // initPrefab@5375
    }
    // getFoundationsShift@17284
    var shift = getFoundationsShift(mainBuilding.setup, null, null);
    // getUpAtGridPosition@17272
    var up = getUpAtGridPosition(planet, gridPosition, gridRotation, abs - shift.x, ord - shift.y);
    // math_sqrt@15808
    return new h3d.VectorImpl@664(up.x * 1 / math_sqrt(0) * alt + pp.x, up.y * 1 / math_sqrt(0) * alt + pp.y, up.z * 1 / math_sqrt(0) * alt + pp.z);
  }

  dynamic function _setNeighbourAngle(order: Int, r: Bool, d: Bool, o: Bool) {
    if (o) {
    }
    if (!r) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Corner_B", order, "A", false);
    if (!o) {
      if (d) {
      }
    }
    if (!r) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Junction_A", order, "A", false);
    if (!o) {
      if (!d) {
      }
    }
    if (r) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Junction_A", order, "B", false);
    if (!o) {
      if (!d) {
      }
    }
    if (!r) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Corner_A", order, null, false);
  }

  dynamic function _getRotationB(): h3d.Quat {
    // _getRotation@17279
    return _getRotation(b.planet, new h3d.VectorImpl@664(b.x, b.y, b.z), b.());
  }

  dynamic function _getRotationSB(): h3d.Quat {
    // getAnchorRotation@17190
    // _getRotation@17279
    return _getRotation(sb.planet, new h3d.VectorImpl@664(sb.x, sb.y, sb.z), sb.getAnchorRotation());
  }
}

class ent.b.Foundation extends ent.b.BaseBuilding {
  var lat: Int;
  var lon: Int;
  var dheight: Float;
  var dismantlable: Bool;
  static var __clid: Int;

  static function _setVisibilityState(fnd: ent.b.BaseBuilding, lat: Int, lon: Int, alt: Float, previews: hl.types.ArrayObj) {
    // getHeightStepDelta@17275
    var d1 = getHeightStepDelta(fnd, lat, lon - 1, alt, previews);
    // getHeightStepDelta@17275
    var d2 = getHeightStepDelta(fnd, lat - 1, lon, alt, previews);
    // getHeightStepDelta@17275
    var d3 = getHeightStepDelta(fnd, lat, lon + 1, alt, previews);
    // getHeightStepDelta@17275
    var d4 = getHeightStepDelta(fnd, lat + 1, lon, alt, previews);
    var sh = $Const.FoundationMaxStairSteps;
    if (-sh <= d1) {
    }
    if (d1 <= 0) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Edge_A", 1, null, true);
    if (-sh <= d2) {
    }
    if (d2 <= 0) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Edge_A", 2, null, true);
    if (-sh <= d3) {
    }
    if (d3 <= 0) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Edge_A", 3, null, true);
    if (-sh <= d4) {
    }
    if (d4 <= 0) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Edge_A", 4, null, true);
    if (-sh <= d1) {
    }
    if (0 > d1) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Stairs_Edge_A", 1, null, false);
    if (-sh <= d2) {
    }
    if (0 > d2) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Stairs_Edge_A", 2, null, false);
    if (-sh <= d3) {
    }
    if (0 > d3) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Stairs_Edge_A", 3, null, false);
    if (-sh <= d4) {
    }
    if (0 > d4) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Stairs_Edge_A", 4, null, false);
    var e1 = if (d1 == 0) {
      true;
    } else {
      false;
    };
    var e2 = if (d2 == 0) {
      true;
    } else {
      false;
    };
    var e3 = if (d3 == 0) {
      true;
    } else {
      false;
    };
    var e4 = if (d4 == 0) {
      true;
    } else {
      false;
    };
    // getHeightStepDelta@17275
    var ec1 = if (getHeightStepDelta(fnd, lat - 1, lon - 1, alt, previews) == 0) {
      true;
    } else {
      false;
    };
    // getHeightStepDelta@17275
    var ec2 = if (getHeightStepDelta(fnd, lat - 1, lon + 1, alt, previews) == 0) {
      true;
    } else {
      false;
    };
    // getHeightStepDelta@17275
    var ec3 = if (getHeightStepDelta(fnd, lat + 1, lon + 1, alt, previews) == 0) {
      true;
    } else {
      false;
    };
    // getHeightStepDelta@17275
    var ec4 = if (getHeightStepDelta(fnd, lat + 1, lon - 1, alt, previews) == 0) {
      true;
    } else {
      false;
    };
    // _setNeighbourAngle@17274
    _setNeighbourAngle(fnd, 1, e1, e2, ec1);
    // _setNeighbourAngle@17274
    _setNeighbourAngle(fnd, 2, e2, e3, ec2);
    // _setNeighbourAngle@17274
    _setNeighbourAngle(fnd, 3, e3, e4, ec3);
    // _setNeighbourAngle@17274
    _setNeighbourAngle(fnd, 4, e4, e1, ec4);
  }

  static function setVisible(fnd: ent.b.BaseBuilding, prefix: <none>, order: Int, type: <none>, visible: Bool) {
    order = order - 1 + fnd.rotation / 1.5707963267948966 + 0.5 % 4 + 1;
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    if (type != null) {
      // __add__@21
    }
    // __add__@21
    var name = prefix + "_0" + order + "";
    var obj = fnd.obj.cullingCollider(name);
    if (obj == null) {
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Unknown object " + string(obj) + " in foundation")
    }
    if (visible) {
      obj.flags = obj.flags || 2;
    } else {
      obj.flags = obj.flags && 2 ^ -1;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var childOf = <none>(alloc_array([missing expr], 1));
    // closure : <none>@28310
    if (childOf.length <= 0) {
      // __expand@84
      childOf.__expand(0);
    }
    childOf.array[0] = childOf.<none>;
    if (fnd.setup == null) {
      // initPrefab@5375
    }
    // getSystemPositions@11741
    while (fnd.setup.getSystemPositions(5, null, null).length > 0) {
      if (fnd.setup.getSystemPositions(5, null, null).length <= 0) {
        var p = null;
      }
      p = fnd.setup.getSystemPositions(5, null, null).array[0];
      0++;
      // locatePrefab@5436
      var o = fnd.locatePrefab(p);
      if (childOf.length <= 0) {
      }
      if (childOf.array[0](o, obj)) {
        if (!visible) {
          o.flags = o.flags || 1024;
        }
        o.flags = o.flags && 1024 ^ -1;
      }
    }
  }

  static function positionToGrid(pos: h3d.VectorImpl, sbase: ent.SpaceBase): h3d.VectorImpl {
    var baseShift = if (sbase != null) {
      // get_mainBuilding@17123
      if (sbase.get_mainBuilding().setup == null) {
      }
      // getFoundationsShift@17284
      getFoundationsShift(sbase.get_mainBuilding().setup, null, null);
    } else {
      new h3d.VectorImpl@664(0, 0, 0);
    };
    if (sbase != null) {
      // get2dCoordinates@17191
    }
    var p2d = if (null != null) {
      null;
    } else {
      new h2d.col.PointImpl@447(0, 0);
    };
    var fw = $Const.FoundationWidth;
    pos = new h3d.VectorImpl@664(p2d.x / fw + baseShift.x, p2d.y / fw + baseShift.y, 0);
    return pos;
  }

  static function getFoundationsBounds(setup: ent.EntitySetup, rotate: Float, snap: other, margin: other): h3d.col.Bounds {
    snap = if (snap == null) {
      false;
    } else {
      snap;
    };
    margin = if (margin == null) {
      0;
    } else {
      margin;
    };
    var bounds = setup.collider;
    if (bounds == null) {
      new h3d.col.Bounds@672().xMin = 0;
      new h3d.col.Bounds@672().yMin = 0;
      new h3d.col.Bounds@672().zMin = 0;
      new h3d.col.Bounds@672().xMax = 1;
      new h3d.col.Bounds@672().yMax = 1;
      new h3d.col.Bounds@672().zMax = 0;
      return new h3d.col.Bounds@672();
    }
    bounds = new h3d.col.Bounds@672();
    bounds.xMin = bounds.xMin;
    bounds.xMax = bounds.xMax;
    bounds.yMin = bounds.yMin;
    bounds.yMax = bounds.yMax;
    bounds.zMin = bounds.zMin;
    bounds.zMax = bounds.zMax;
    var m = new h3d.MatrixImpl@649();
    // initRotationZ@4152
    m.initRotationZ(rotate);
    // transform@4245
    bounds.transform(m);
    var fw = $Const.FoundationWidth;
    var len.x = -bounds.xMin + margin * 2 / fw;
    var len.y = -bounds.yMin + margin * 2 / fw;
    var len.z = 0;
    if (snap) {
      // math_ceil@621
      len.x = math_ceil(len.x - 0.0000000001);
      // math_ceil@621
      len.y = math_ceil(len.y - 0.0000000001);
    }
    bounds = new h3d.col.Bounds@672();
    bounds.xMin = -len.x / 2;
    bounds.yMin = -len.y / 2;
    bounds.zMin = 0;
    bounds.xMax = -len.x / 2 + len.x;
    bounds.yMax = -len.y / 2 + len.y;
    bounds.zMax = 0;
    return bounds;
  }

  static function getUpAtGridPositionB(b: ent.Building, lat: Float, lon: Float): h3d.VectorImpl {
    // getUpAtGridPosition@17272
    return getUpAtGridPosition(b.planet, new h3d.VectorImpl@664(b.x, b.y, b.z), b.(), lat, lon);
  }

  static function getHeightStepDelta(fnd: ent.b.BaseBuilding, lat: Int, lon: Int, alt: Float, previews: hl.types.ArrayObj): Int {
    var step = $Const.FoundationHeightSnap;
    // check@14
    var spaceBase = if (ent.$SpaceBase.check(fnd.parentState)) {
      fnd.parentState;
    } else {
      null;
    };
    if (spaceBase != null) {
      // getFoundationObj@17146
      var f = spaceBase.getFoundationObj(lat, lon);
      if (f != null) {
        // check@14
        if (ent.$SpaceBase.check(f.parentState)) {
        }
        // check@14
        if (ent.$SpaceBase.check(f.parentState)) {
        }
        // rawDistance@5420
        // math_round@16697
        return math_round(null.rawDistance(null.planet) + f.dheight - alt / step);
      }
    }
    if (previews != null) {
      f = null;
      while (previews.length > 0) {
        if (previews.length <= 0) {
        }
        0++;
        if (previews.array[0].lat == lat) {
          if (previews.array[0].lon == lon) {
            f = previews.array[0];
            break;
          }
        }
      }
    } else {
      f = null;
    }
    if (f != null) {
      // check@14
      if (ent.$SpaceBase.check(f.attachement.parentState)) {
      }
      if (null != null) {
      }
      // rawDistance@5420
      // math_round@16697
      return math_round(f.attachement.rawDistance(f.attachement.planet) + f.dheight - alt / step);
    }
    return -99;
  }

  static function _getRotation(planet: ent.Planet, gridOrigin: h3d.VectorImpl, gridRotation: h3d.Quat): h3d.Quat {
    var p.x = gridOrigin.x - planet.x;
    var p.y = gridOrigin.y - planet.y;
    var p.z = gridOrigin.z - planet.z;
    // getUpAtGridPosition@17272
    var pRot = getUpAtGridPosition(planet, gridOrigin, gridRotation, 0, 1);
    var _this.x = pRot.y * p.z - pRot.z * p.y;
    var _this.y = pRot.z * p.x - pRot.x * p.z;
    var _this.z = pRot.x * p.y - pRot.y * p.x;
    var dir = new h3d.VectorImpl@664(_this.y * pRot.z - _this.z * pRot.y, _this.z * pRot.x - _this.x * pRot.z, _this.x * pRot.y - _this.y * pRot.x);
    var quat = new h3d.Quat@656(null, null, null, null);
    quat = new h3d.Quat@656(dir, pRot);
    return quat;
  }

  static function getUpAtGridPositionSB(sb: ent.SpaceBase, lat: Float, lon: Float): h3d.VectorImpl {
    // getAnchorRotation@17190
    // getUpAtGridPosition@17272
    return getUpAtGridPosition(sb.planet, new h3d.VectorImpl@664(sb.x, sb.y, sb.z), sb.getAnchorRotation(), lat, lon);
  }

  static function getUpAtGridPosition(planet: ent.Planet, gridOrigin: h3d.VectorImpl, gridRotation: h3d.Quat, lat: Float, lon: Float): h3d.VectorImpl {
    // math_sqrt@15808
    var r = math_sqrt(gridOrigin.x - planet.x * gridOrigin.x - planet.x + gridOrigin.y - planet.y * gridOrigin.y - planet.y + gridOrigin.z - planet.z * gridOrigin.z - planet.z);
    // math_atan2@16707
    var a = math_atan2($Const.FoundationWidth, r);
    var q = new h3d.Quat@656(gridRotation.x, gridRotation.y, gridRotation.z, gridRotation.w);
    q = new h3d.Quat@656(q, [missing expr]);
    // normalize@4350
    q.normalize();
    return new h3d.VectorImpl@664(2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y);
  }

  static function getFoundationsShift(setup: ent.EntitySetup, rotation: other, margin: other): h3d.VectorImpl {
    rotation = if (rotation == null) {
      0;
    } else {
      rotation;
    };
    margin = if (margin == null) {
      0;
    } else {
      margin;
    };
    // getFoundationsBounds@17285
    var b = getFoundationsBounds(setup, rotation, true, margin);
    if ([missing expr] % 2 == 0) {
    }
    if ([missing expr] % 2 % 2 == 0) {
    }
    return new h3d.VectorImpl@664(0, 0, 0);
  }

  static function _getPositionB(b: ent.b.BaseBuilding, abs: Int, ord: Int, alt: Float): h3d.VectorImpl {
    // _getPosition@17282
    return _getPosition(b.planet, b, new h3d.VectorImpl@664(b.x, b.y, b.z), b.(), abs, ord, alt);
  }

  static function _getPositionSB(sb: ent.SpaceBase, abs: Int, ord: Int, alt: Float): h3d.VectorImpl {
    // get_mainBuilding@17123
    // getAnchorRotation@17190
    // _getPosition@17282
    return _getPosition(sb.planet, sb.get_mainBuilding(), new h3d.VectorImpl@664(sb.x, sb.y, sb.z), sb.getAnchorRotation(), abs, ord, alt);
  }

  static function __constructor__(p: ent.b.Foundation, planet: ent.SpaceBase, lat: ent.Planet, lon: Int, dheight: Int, _: Float) {
    this.dismantlable = false;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@5800
    __constructor__(this, p, "Foundation");
    // setOrbit@5624
    setOrbit(this, planet, null, null, null);
    // setRelativePosition@17258
    this.setRelativePosition(lat, lon);
    this.dheight = dheight;
    // syncPosition@17259
    this.syncPosition();
    // getClass@15771
    if (getClass(this) == ent.b.$Foundation) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function getFoundationsGridRect(setup: ent.EntitySetup, sysPos: h3d.VectorImpl, rotation: Float, spaceBase: ent.SpaceBase): other {
    var margin = $Const.FoundationMargin;
    // getFoundationsBounds@17285
    var bounds = getFoundationsBounds(setup, rotation, true, margin);
    // math_round@16697
    var shift.x = if (math_round(bounds.xMax - bounds.xMin) % 2 == 0) {
      0.5;
    } else {
      0;
    };
    // math_round@16697
    var shift.y = if (math_round(bounds.yMax - bounds.yMin) % 2 == 0) {
      0.5;
    } else {
      0;
    };
    var shift.z = 0;
    // positionToGrid@17283
    var gridPos.x = positionToGrid(sysPos, spaceBase).x + shift.x;
    var gridPos.y = positionToGrid(sysPos, spaceBase).y + shift.y;
    var gridPos.z = positionToGrid(sysPos, spaceBase).z + shift.z;
    // math_round@16697
    gridPos.x = math_round(gridPos.x);
    // math_round@16697
    gridPos.y = math_round(gridPos.y);
    // math_round@16697
    // math_round@16697
    // math_round@16697
    // math_round@16697
    return {minX: gridPos.x + math_round(bounds.xMin), minY: gridPos.y + math_round(bounds.yMin), sizeX: math_round(bounds.xMax - bounds.xMin), sizeY: math_round(bounds.yMax - bounds.yMin)};
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Foundation) {}

  static function _getPosition(planet: ent.Planet, mainBuilding: ent.b.BaseBuilding, gridPosition: h3d.VectorImpl, gridRotation: h3d.Quat, abs: Int, ord: Int, alt: Float): h3d.VectorImpl {
    var pp.x = planet.x;
    var pp.y = planet.y;
    var pp.z = planet.z;
    if (mainBuilding.setup == null) {
      // initPrefab@5375
    }
    // getFoundationsShift@17284
    var shift = getFoundationsShift(mainBuilding.setup, null, null);
    // getUpAtGridPosition@17272
    var up = getUpAtGridPosition(planet, gridPosition, gridRotation, abs - shift.x, ord - shift.y);
    // math_sqrt@15808
    return new h3d.VectorImpl@664(up.x * 1 / math_sqrt(0) * alt + pp.x, up.y * 1 / math_sqrt(0) * alt + pp.y, up.z * 1 / math_sqrt(0) * alt + pp.z);
  }

  static function _setNeighbourAngle(fnd: ent.b.BaseBuilding, order: Int, r: Bool, d: Bool, o: Bool) {
    if (o) {
    }
    if (!r) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Corner_B", order, "A", false);
    if (!o) {
      if (d) {
      }
    }
    if (!r) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Junction_A", order, "A", false);
    if (!o) {
      if (!d) {
      }
    }
    if (r) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Straight_Junction_A", order, "B", false);
    if (!o) {
      if (!d) {
      }
    }
    if (!r) {
    }
    // setVisible@17273
    setVisible(fnd, "Foundation_Corner_A", order, null, false);
  }

  static function _getRotationB(b: ent.b.BaseBuilding): h3d.Quat {
    // _getRotation@17279
    return _getRotation(b.planet, new h3d.VectorImpl@664(b.x, b.y, b.z), b.());
  }

  static function _getRotationSB(sb: ent.SpaceBase): h3d.Quat {
    // getAnchorRotation@17190
    // _getRotation@17279
    return _getRotation(sb.planet, new h3d.VectorImpl@664(sb.x, sb.y, sb.z), sb.getAnchorRotation());
  }

  function get_altitude(): Float {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // rawDistance@5420
    return null.rawDistance(null.planet) + this.dheight;
  }

  function canBeConnected(): Bool {
    return false;
  }

  function initObject() {
    // initObject@5640
    this.initObject();
    // syncPosition@17259
    this.syncPosition();
    // getBounds@3903
    var bounds = this.obj.getBounds(null, this.obj);
    var maskMesh = new h3d.scene.Mesh@794(defaultUnitCube(), null, this.obj);
    if (maskMesh.scaleX != bounds.xMax - bounds.xMin) {
      if (true) {
        maskMesh.flags = maskMesh.flags || 1;
      } else {
        maskMesh.flags = maskMesh.flags && 1 ^ -1;
      }
      if (true) {
        if (maskMesh.flags && 131072 != 0) {
          maskMesh.flags = maskMesh.flags || 262144;
        }
      }
    }
    maskMesh.scaleX = bounds.xMax - bounds.xMin;
    if (maskMesh.scaleY != bounds.yMax - bounds.yMin) {
      if (true) {
        maskMesh.flags = maskMesh.flags || 1;
      } else {
        maskMesh.flags = maskMesh.flags && 1 ^ -1;
      }
      if (true) {
        if (maskMesh.flags && 131072 != 0) {
          maskMesh.flags = maskMesh.flags || 262144;
        }
      }
    }
    maskMesh.scaleY = bounds.yMax - bounds.yMin;
    if (maskMesh.scaleZ != bounds.zMax - bounds.zMin) {
      if (true) {
        maskMesh.flags = maskMesh.flags || 1;
      } else {
        maskMesh.flags = maskMesh.flags && 1 ^ -1;
      }
      if (true) {
        if (maskMesh.flags && 131072 != 0) {
          maskMesh.flags = maskMesh.flags || 262144;
        }
      }
    }
    maskMesh.scaleZ = bounds.zMax - bounds.zMin;
    maskMesh.flags = maskMesh.flags || 1024;
    maskMesh.flags = maskMesh.flags || 512;
    var pos.x = bounds.xMin + bounds.xMax * 0.5;
    var pos.y = bounds.yMin + bounds.yMax * 0.5;
    var pos.z = bounds.zMin + bounds.zMax * 0.5;
    if (maskMesh.x != pos.x) {
      if (true) {
        maskMesh.flags = maskMesh.flags || 1;
      } else {
        maskMesh.flags = maskMesh.flags && 1 ^ -1;
      }
      if (true) {
        if (maskMesh.flags && 131072 != 0) {
          maskMesh.flags = maskMesh.flags || 262144;
        }
      }
    }
    maskMesh.x = pos.x;
    if (maskMesh.y != pos.y) {
      if (true) {
        maskMesh.flags = maskMesh.flags || 1;
      } else {
        maskMesh.flags = maskMesh.flags && 1 ^ -1;
      }
      if (true) {
        if (maskMesh.flags && 131072 != 0) {
          maskMesh.flags = maskMesh.flags || 262144;
        }
      }
    }
    maskMesh.y = pos.y;
    if (maskMesh.z != pos.z) {
      if (true) {
        maskMesh.flags = maskMesh.flags || 1;
      } else {
        maskMesh.flags = maskMesh.flags && 1 ^ -1;
      }
      if (true) {
        if (maskMesh.flags && 131072 != 0) {
          maskMesh.flags = maskMesh.flags || 262144;
        }
      }
    }
    maskMesh.z = pos.z;
    // getPasses@4558
    var passes = maskMesh.material.getPasses();
    while (passes.length > 0) {
      if (passes.length <= 0) {
        var pass = null;
      }
      pass = passes.array[0];
      0++;
      // set_culled@3492
    }
    // registerPropsMask@7409
    this.planet.planetObj.registerPropsMask(maskMesh, 1.15, null);
  }

  function checkCanDismantle(_: st.Player): other {
    // checkCanDismantle@5767
    var err = this.checkCanDismantle(p);
    if (err != null) {
      return err;
    }
    if (!this.dismantlable) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    return null;
  }

  function allowMove(_: st.Player): Bool {
    return false;
  }

  function setRelativePosition(lon: Int, _: Int) {
    this.lat = lat;
    this.lon = lon;
    // syncPosition@17259
    this.syncPosition();
  }

  function syncPosition() {
    if (this.planet == null) {
      return;
    }
    // check@14
    var sbase = if (ent.$SpaceBase.check(this.parentState)) {
      this.parentState;
    } else {
      null;
    };
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // rawDistance@5420
    // get_mainBuilding@17123
    // getAnchorRotation@17190
    // _getPosition@17282
    // setPosition@5423
    this.setPosition(_getPosition(null.planet, null.get_mainBuilding(), new h3d.VectorImpl@664(null.x, null.y, null.z), null.getAnchorRotation(), this.lat, this.lon, null.rawDistance(null.planet) + this.dheight));
    // syncPosition@5666
    this.syncPosition();
  }

  function syncNeighbours(_: hl.types.ArrayObj) {
    this.dismantlable = true;
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null.buildings == null) {
    }
    while (null.buildings.array.length > 0) {
      reg11++;
      if (null.buildings.array.length <= 0) {
        var b = null;
      }
      b = null.buildings.array.array[0];
      if (b.fnds != null) {
        while (b.fnds.length > 0) {
          if (b.fnds.length <= 0) {
            var f = null;
          }
          f = b.fnds.array[0];
          0++;
          if (f.lat == this.lat) {
            if (f.lon == this.lon) {
              if (b.inf.props.building != null) {
                if (b.inf.props.building.flags && 1 << 8 != 0) {
                }
              }
              if (!null) {
                this.dismantlable = false;
              }
            }
          }
        }
      }
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // rawDistance@5420
    // _setVisibilityState@17276
    _setVisibilityState(this, this.lat, this.lon, null.rawDistance(null.planet) + this.dheight, null);
  }

  function getRotation(): h3d.Quat {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // getAnchorRotation@17190
    // _getRotation@17279
    return _getRotation(null.planet, new h3d.VectorImpl@664(null.x, null.y, null.z), null.getAnchorRotation());
  }

  function getInteraction(): other {
    return null;
  }

  function getCLID(): Int {
    return ent.b.$Foundation.__clid;
  }

  function unserializeInit() {
    // unserializeInit@5781
    this.unserializeInit();
    this.dismantlable = false;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@17287
    doUnserialize(__ctx, this);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

static function <none>(o: hl.types.ArrayObj, p: h3d.scene.Object, _: h3d.scene.Object): Bool {
  if (p.parent == reg2) {
    return true;
  }
  if (p.parent == null) {
    return false;
  }
  if (o.length <= 0) {
  }
  return o.array[0](p.parent, reg2);
}

