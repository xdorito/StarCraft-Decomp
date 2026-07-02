// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$BuildingPlacement extends hl.Class {
  var WRONG_BUILDING: Int;
  var WRONG_FOUNDATION: Int;
  var depositExtractorBounds: h3d.col.Bounds;

  dynamic function __constructor__(b: ui.SkillInfo, forCorpo: st.ItemBase, attachToSpaceBase: other, _: other) {
    forCorpo = if (forCorpo == null) {
      false;
    } else {
      forCorpo;
    };
    attachToSpaceBase = if (attachToSpaceBase == null) {
      true;
    } else {
      attachToSpaceBase;
    };
    this.foundationsVertical = null;
    // alloc_array@333
    // <none>@334
    this.foundationsPreview = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.existingFoundations = <none>(alloc_array([missing expr], 0));
    this.inputRotate = 0;
    // alloc_array@333
    // <none>@334
    this.spaceBasesRadiusFx = <none>(alloc_array([missing expr], 0));
    // __constructor__@22685
    __constructor__(this, inf);
    this.building = b;
    this.forCorpo = forCorpo;
    // getLocalBase@6910
    var nearestSpaceBase = $Game._inst.me.getLocalBase();
    if (!attachToSpaceBase) {
      nearestSpaceBase = null;
    }
    if (nearestSpaceBase != null) {
      this.sbaseView = new ui.win.b.BaseRecapView@11682(null, null, b);
      // rawDistance@5420
      // getEffectiveRadius@17155
      // displayRadiusFx@17192
      var fxs = nearestSpaceBase.displayRadiusFx("ControlBaseRadius");
      while (fxs.length > 0) {
        if (fxs.length <= 0) {
        }
        0++;
        // push@64
      }
    } else {
      nearestSpaceBase = null;
    }
    // hasTag@6651
    if (this.building.hasTag("MainBaseBuilding")) {
      this.preview = new ent.b.BuildingPreview@3512(nearestSpaceBase, this.planet, [missing expr].id, this.persona);
    } else {
      if (nearestSpaceBase != null) {
      }
      if (null != null) {
      }
      this.preview = new ent.b.BuildingPreview@3512(nearestSpaceBase, this.planet, [missing expr].id, this.persona);
    }
    this.previewSfx = [missing expr];
    // getBounds@5385
    var bounds = new h3d.col.Bounds@672();
    bounds.xMin = this.preview.getBounds(null).xMin;
    bounds.xMax = this.preview.getBounds(null).xMax;
    bounds.yMin = this.preview.getBounds(null).yMin;
    bounds.yMax = this.preview.getBounds(null).yMax;
    bounds.zMin = this.preview.getBounds(null).zMin;
    bounds.zMax = this.preview.getBounds(null).zMax;
    if (this.preview.configFlags && 1 << 4 == 0) {
      bounds.zMin = 0;
    }
    var halfExtent = new shiro.physics.math.Vec3Impl@1637(bounds.xMax - bounds.xMin * 0.5, bounds.yMax - bounds.yMin * 0.5, bounds.zMax - bounds.zMin * 0.5);
    var shape = new shiro.physics.collision.shapes.BoxShape@4879(halfExtent);
    // createDynamic@5338
    this.body = $Game._inst.physics.createDynamic(shape, null, null);
    this.body.localOffset = new h3d.VectorImpl@664(bounds.xMin + bounds.xMax * 0.5, bounds.yMin + bounds.yMax * 0.5, bounds.zMin + bounds.zMax * 0.5);
    this.bodyBounds = bounds;
    // hasBuildingFlag@6659
    if (!this.building.hasBuildingFlag(4)) {
      // initFoundations@42432
      this.initFoundations();
    }
    var pos = this.getPreviewPosition(null);
    if (pos != null) {
      // setPosition@5423
      this.preview.setPosition(pos);
      // syncPosition@42416
      this.syncPosition();
    }
    this.preview.<field127>(false, false);
    // initHud@5641
    this.preview.initHud(null);
  }

  dynamic function getErrorFromContact(): other {
    var e = if (contact.body != null) {
      contact.body.ent;
    } else {
      null;
    };
    if (e != null) {
      // check@14
      var b = if (ent.$Building.check(e)) {
        e;
      } else {
        null;
      };
      if (b != null) {
        return Custom("building_obstructed_by", {what: b.<field86>()});
      }
      // check@14
      var r = if (ent.$PlanetResource.check(e)) {
        e;
      } else {
        null;
      };
      if (r != null) {
        // getName@8177
        return Custom("building_obstructed_by", {what: r.getName()});
      }
    }
    return InvalidAction("Deploy", "Obstructed", null);
  }

  dynamic function clampPointToSphere(center: h3d.VectorImpl, radius: Float): h3d.VectorImpl {
    var d = center.x - p.x * center.x - p.x + center.y - p.y * center.y - p.y + center.z - p.z * center.z - p.z;
    return p;
    // math_sqrt@15808
    return new h3d.VectorImpl@664(p.x - center.x * 1 / math_sqrt(0) * radius + center.x, p.y - center.y * 1 / math_sqrt(0) * radius + center.y, p.z - center.z * 1 / math_sqrt(0) * radius + center.z);
  }

  dynamic function positionChanged(p2: h3d.VectorImpl): Bool {
    return false;
  }
}

class ui.input.persona.$FoundationVerticalMode extends hl.Enum {

  dynamic function Auto(): other {
    return Auto(reg0);
  }

  dynamic function Manual(): other {
    return Manual(reg0);
  }
}

class ui.input.persona.BuildingPlacement extends ui.input.persona.PersonaSkillInput {
  var movedBuilding: ent.b.BaseBuilding;
  var alert: ui.win.OverlayAlert;
  var spaceBasesRadiusFx: hl.types.ArrayObj;
  var building: st.ItemBase;
  var forCorpo: Bool;
  var preview: ent.b.BuildingPreview;
  var inputRotate: Float;
  var existingFoundations: hl.types.ArrayObj;
  var foundationsPreview: hl.types.ArrayObj;
  var foundationsVertical: other;
  var lastFoundationInfo: other;
  var sbaseView: ui.win.b.BaseRecapView;
  var previewSfx: shiro.audio.SoundObject;
  var body: other;
  var bodyBounds: h3d.col.Bounds;
  var foundationsBody: other;
  static var WRONG_BUILDING: Int;
  static var WRONG_FOUNDATION: Int;
  static var depositExtractorBounds: h3d.col.Bounds;

  static function __constructor__(inf: ui.input.persona.BuildingPlacement, b: ui.SkillInfo, forCorpo: st.ItemBase, attachToSpaceBase: other, _: other) {
    forCorpo = if (forCorpo == null) {
      false;
    } else {
      forCorpo;
    };
    attachToSpaceBase = if (attachToSpaceBase == null) {
      true;
    } else {
      attachToSpaceBase;
    };
    this.foundationsVertical = null;
    // alloc_array@333
    // <none>@334
    this.foundationsPreview = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.existingFoundations = <none>(alloc_array([missing expr], 0));
    this.inputRotate = 0;
    // alloc_array@333
    // <none>@334
    this.spaceBasesRadiusFx = <none>(alloc_array([missing expr], 0));
    // __constructor__@22685
    __constructor__(this, inf);
    this.building = b;
    this.forCorpo = forCorpo;
    // getLocalBase@6910
    var nearestSpaceBase = $Game._inst.me.getLocalBase();
    if (!attachToSpaceBase) {
      nearestSpaceBase = null;
    }
    if (nearestSpaceBase != null) {
      this.sbaseView = new ui.win.b.BaseRecapView@11682(null, null, b);
      // rawDistance@5420
      // getEffectiveRadius@17155
      // displayRadiusFx@17192
      var fxs = nearestSpaceBase.displayRadiusFx("ControlBaseRadius");
      while (fxs.length > 0) {
        if (fxs.length <= 0) {
        }
        0++;
        // push@64
      }
    } else {
      nearestSpaceBase = null;
    }
    // hasTag@6651
    if (this.building.hasTag("MainBaseBuilding")) {
      this.preview = new ent.b.BuildingPreview@3512(nearestSpaceBase, this.planet, [missing expr].id, this.persona);
    } else {
      if (nearestSpaceBase != null) {
      }
      if (null != null) {
      }
      this.preview = new ent.b.BuildingPreview@3512(nearestSpaceBase, this.planet, [missing expr].id, this.persona);
    }
    this.previewSfx = [missing expr];
    // getBounds@5385
    var bounds = new h3d.col.Bounds@672();
    bounds.xMin = this.preview.getBounds(null).xMin;
    bounds.xMax = this.preview.getBounds(null).xMax;
    bounds.yMin = this.preview.getBounds(null).yMin;
    bounds.yMax = this.preview.getBounds(null).yMax;
    bounds.zMin = this.preview.getBounds(null).zMin;
    bounds.zMax = this.preview.getBounds(null).zMax;
    if (this.preview.configFlags && 1 << 4 == 0) {
      bounds.zMin = 0;
    }
    var halfExtent = new shiro.physics.math.Vec3Impl@1637(bounds.xMax - bounds.xMin * 0.5, bounds.yMax - bounds.yMin * 0.5, bounds.zMax - bounds.zMin * 0.5);
    var shape = new shiro.physics.collision.shapes.BoxShape@4879(halfExtent);
    // createDynamic@5338
    this.body = $Game._inst.physics.createDynamic(shape, null, null);
    this.body.localOffset = new h3d.VectorImpl@664(bounds.xMin + bounds.xMax * 0.5, bounds.yMin + bounds.yMax * 0.5, bounds.zMin + bounds.zMax * 0.5);
    this.bodyBounds = bounds;
    // hasBuildingFlag@6659
    if (!this.building.hasBuildingFlag(4)) {
      // initFoundations@42432
      this.initFoundations();
    }
    var pos = this.getPreviewPosition(null);
    if (pos != null) {
      // setPosition@5423
      this.preview.setPosition(pos);
      // syncPosition@42416
      this.syncPosition();
    }
    this.preview.<field127>(false, false);
    // initHud@5641
    this.preview.initHud(null);
  }

  static function getErrorFromContact(contact: other): other {
    var e = if (contact.body != null) {
      contact.body.ent;
    } else {
      null;
    };
    if (e != null) {
      // check@14
      var b = if (ent.$Building.check(e)) {
        e;
      } else {
        null;
      };
      if (b != null) {
        return Custom("building_obstructed_by", {what: b.<field86>()});
      }
      // check@14
      var r = if (ent.$PlanetResource.check(e)) {
        e;
      } else {
        null;
      };
      if (r != null) {
        // getName@8177
        return Custom("building_obstructed_by", {what: r.getName()});
      }
    }
    return InvalidAction("Deploy", "Obstructed", null);
  }

  static function clampPointToSphere(p: h3d.VectorImpl, center: h3d.VectorImpl, radius: Float): h3d.VectorImpl {
    var d = center.x - p.x * center.x - p.x + center.y - p.y * center.y - p.y + center.z - p.z * center.z - p.z;
    return p;
    // math_sqrt@15808
    return new h3d.VectorImpl@664(p.x - center.x * 1 / math_sqrt(0) * radius + center.x, p.y - center.y * 1 / math_sqrt(0) * radius + center.y, p.z - center.z * 1 / math_sqrt(0) * radius + center.z);
  }

  static function positionChanged(p1: h3d.VectorImpl, p2: h3d.VectorImpl): Bool {
    return false;
  }

  function getDepositExtractorLocalBounds(): h3d.col.Bounds {
    if (ui.input.persona.$BuildingPlacement.depositExtractorBounds == null) {
      var pr = new ent.b.BuildingPreview@3512(null, this.planet, "B_Extractor", null);
      pr = new ent.b.BuildingPreview@3512(true);
      // remove@5078
      pr.remove();
      ui.input.persona.$BuildingPlacement.depositExtractorBounds = ui.input.persona.$BuildingPlacement.depositExtractorBounds;
    }
    return ui.input.persona.$BuildingPlacement.depositExtractorBounds;
  }

  function updateFoundationsBody() {
    if (this.foundationsBody != null) {
      // disposeDynamic@5341
      $Game._inst.physics.disposeDynamic(this.foundationsBody);
      this.foundationsBody = null;
    }
    if (this.foundationsPreview.length == 0) {
      return;
    }
    // getFoundationsBoundsInPreviewSpace@42415
    var bounds = this.getFoundationsBoundsInPreviewSpace();
    var shape = new shiro.physics.collision.shapes.CompoundShape@36073();
    // toPhysicalVector@28007
    // addSubShape@41357
    shape.addSubShape(new shiro.physics.collision.shapes.BoxShape@4879([missing expr]), toPhysicalVector(new h3d.VectorImpl@664(bounds.xMin + bounds.xMax * 0.5, bounds.yMin + bounds.yMax * 0.5, bounds.zMin + bounds.zMax * 0.5), null), null);
    // createDynamic@5338
    this.foundationsBody = $Game._inst.physics.createDynamic(shape, null, null);
  }

  function getFoundationsBoundsInPreviewSpace(): h3d.col.Bounds {
    if (this.foundationsPreview.length == 0) {
      // thrown@23
      throw thrown("No foundations")
    }
    // toMatrix@4363
    this.preview.().toMatrix(null)._41 = this.preview.x;
    this.preview.().toMatrix(null)._42 = this.preview.y;
    this.preview.().toMatrix(null)._43 = this.preview.z;
    var systemToPreviewLocal = this.preview.().toMatrix(null);
    // inverse3x4@4175
    systemToPreviewLocal.inverse3x4(systemToPreviewLocal);
    var bounds = null;
    while (this.foundationsPreview.length > 0) {
      if (this.foundationsPreview.length <= 0) {
        var fnd = null;
      }
      fnd = this.foundationsPreview.array[0];
      0++;
      // from@19646
      var flags = from([unknown enum variant]);
      if (fnd.setup == null) {
        // initPrefab@5375
      }
      // getSystemPosition@11742
      var ppc = fnd.setup.getSystemPosition(22, null, flags);
      if (ppc != null) {
        // locatePrefab@5436
        var pc = fnd.locatePrefab(ppc);
      }
      pc = null;
      pc.flags = pc.flags || 524288;
      if (pc != null) {
        // getBounds@3903
      }
      // getBounds@5385
      var fBounds = new h3d.col.Bounds@672();
      fBounds.xMin = fnd.getBounds(true).xMin;
      fBounds.xMax = fnd.getBounds(true).xMax;
      fBounds.yMin = fnd.getBounds(true).yMin;
      fBounds.yMax = fnd.getBounds(true).yMax;
      fBounds.zMin = fnd.getBounds(true).zMin;
      fBounds.zMax = fnd.getBounds(true).zMax;
      pc.flags = pc.flags && 524288 ^ -1;
      // getRotation@17311
      // toMatrix@4363
      var fndLocalToPreviewLocal = fnd.getRotation().toMatrix(null);
      fndLocalToPreviewLocal._41 = fnd.x;
      fndLocalToPreviewLocal._42 = fnd.y;
      fndLocalToPreviewLocal._43 = fnd.z;
      // multiply3x4@4168
      fndLocalToPreviewLocal.multiply3x4(fndLocalToPreviewLocal, systemToPreviewLocal);
      // transform@4245
      fBounds.transform(fndLocalToPreviewLocal);
      if (bounds == null) {
        bounds = fBounds;
      }
      bounds.xMin = bounds.xMin;
      bounds.xMax = bounds.xMax;
      bounds.yMin = bounds.yMin;
      bounds.yMax = bounds.yMax;
      bounds.zMin = bounds.zMin;
      bounds.zMax = bounds.zMax;
    }
    return bounds;
  }

  function syncPosition() {
    this.preview.fnds();
    var alt = 0;
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    if (null != null) {
      // rawDistance@5420
      // check@14
      if (ent.$SpaceBase.check(this.preview.parentState)) {
      }
      // rawDistance@5420
      alt = this.preview.rawDistance(this.preview.planet) - null.rawDistance(this.preview.planet);
    }
    while (this.foundationsPreview.length > 0) {
      if (this.foundationsPreview.length <= 0) {
        var f = null;
      }
      f = this.foundationsPreview.array[0];
      0++;
      f.dheight = alt;
      // syncPosition@17308
      f.syncPosition();
    }
  }

  function isPreviewValid(): Bool {
    // isValid@17298
    if (!this.preview.isValid()) {
      return false;
    }
    while (this.foundationsPreview.length > 0) {
      if (this.foundationsPreview.length <= 0) {
        var fnd = null;
      }
      fnd = this.foundationsPreview.array[0];
      0++;
      // isValid@17298
      if (!fnd.isValid()) {
        return false;
      }
    }
    return true;
  }

  function activate(): Bool {
    if (this.planet == null) {
      return false;
    }
    // isPreviewValid@42417
    if (this.isPreviewValid()) {
      if (this.movedBuilding != null) {
        // moveBuilding@42419
        this.moveBuilding();
        // cancel@13499
        this.cancel();
      } else {
        this.deployBuilding();
        // hasBuildingFlag@6659
        var canKeepDeploying = this.building.hasBuildingFlag(5);
        if (!canKeepDeploying) {
          // cancel@13499
          this.cancel();
        }
      }
    }
    return true;
  }

  function moveBuilding() {
    var deployInf = this.getDeployInfo();
    // alloc_array@333
    // <none>@334
    var toDisconnect = <none>(alloc_array([missing expr], 0));
    // check@14
    if (ent.$SpaceBase.check(this.movedBuilding.parentState)) {
    }
    if (null.connectors == null) {
    }
    while (null.connectors.array.length > 0) {
      reg17++;
      if (null.connectors.array.length <= 0) {
        var con = null;
      }
      con = null.connectors.array.array[0];
      var cb = null;
      if (con.from == this.movedBuilding) {
        cb = con.to;
      }
      if (con.to == this.movedBuilding) {
        cb = con.from;
      }
      if (cb == null) {
        continue;
      }
      // getClosestConnectionSlotPair@5727
      var p = cb.getClosestConnectionSlotPair(this.preview, null);
      if (p == null) {
        // push@64
        continue;
      }
      var cds = p.to.pos.x - p.from.pos.x * p.to.pos.x - p.from.pos.x + p.to.pos.y - p.from.pos.y * p.to.pos.y - p.from.pos.y + p.to.pos.z - p.from.pos.z * p.to.pos.z - p.from.pos.z;
      // push@64
    }
    deployInf.toDisconnect = toDisconnect;
    // getService@12765
    // closure : <none>@42476
    // moveBuilding@16934
    $Game._inst.state.getService(st.service.$Deploy).moveBuilding(this.movedBuilding, deployInf, this.<none>);
  }

  function deployBuilding() {
    var deployInf = this.getDeployInfo();
    // getService@12765
    // closure : <none>@42477
    // deployBuilding@16935
    $Game._inst.state.getService(st.service.$Deploy).deployBuilding(this.building, deployInf, (b: ent.b.BaseBuilding) -> {
      if (b == null) {
        return;
      }
      // startConstruction@5713
      b.startConstruction();
    });
  }

  function getDeployInfo(): other {
    // getOrbitCoordinates@5495
    var pos = this.planet.getOrbitCoordinates(this.preview);
    var foundations = null;
    if (this.preview.inf.props.building != null) {
      if (this.preview.inf.props.building.flags && 1 << 4 != 0) {
      }
    }
    if (!null) {
      // alloc_array@333
      // <none>@334
      foundations = <none>(alloc_array([missing expr], 0));
      // closure : <none>@42478
      var addFoundation = foundations.<none>;
      while (this.foundationsPreview.length > 0) {
        if (this.foundationsPreview.length <= 0) {
          var f = null;
        }
        f = this.foundationsPreview.array[0];
        0++;
        // push@64
      }
      while (this.existingFoundations.length > 0) {
        if (this.existingFoundations.length <= 0) {
          f = null;
        }
        f = this.existingFoundations.array[0];
        0++;
        // push@64
      }
    }
    new dynobj@10325()["planet"] = this.planet;
    // rawDistance@5420
    new dynobj@10325()["pos"] = {dist: this.planet.rawDistance(this.preview), lat: pos.lat, lon: pos.lon};
    new dynobj@10325()["light"] = this.planet.<field93>(pos.lat, pos.lon, pos.alt);
    new dynobj@10325()["rotation"] = this.preview.rotation;
    new dynobj@10325()["foundations"] = foundations;
    new dynobj@10325()["forCorpo"] = this.forCorpo;
    return new dynobj@10325();
  }

  function doRemove() {
    // doRemove@22684
    this.doRemove();
    // remove@5078
    this.preview.remove();
    if (this.previewSfx != null) {
      // release@8228
      this.previewSfx.release();
    }
    if (this.sbaseView != null) {
      if (this.sbaseView != null) {
        if (this.sbaseView.parent != null) {
          this.sbaseView.parent.visible(this.sbaseView);
        }
      }
    }
    while (this.foundationsPreview.length > 0) {
      if (this.foundationsPreview.length <= 0) {
        var p = null;
      }
      p = this.foundationsPreview.array[0];
      0++;
      // remove@5078
      p.remove();
    }
    if (this.alert != null) {
      // stop@13809
      this.alert.stop();
    }
    while (this.spaceBasesRadiusFx.length > 0) {
      if (this.spaceBasesRadiusFx.length <= 0) {
        var fx = null;
      }
      fx = this.spaceBasesRadiusFx.array[0];
      0++;
      // stop@6021
      fx.stop();
    }
    // resize@83
    this.spaceBasesRadiusFx.resize(0);
    if (this.body != null) {
      // disposeDynamic@5341
      $Game._inst.physics.disposeDynamic(this.body);
    }
    if (this.foundationsBody != null) {
      // disposeDynamic@5341
      $Game._inst.physics.disposeDynamic(this.foundationsBody);
    }
  }

  function updateKeys(_: Float) {
    // isDown@15802
    if (isDown(16)) {
      // isPressed@15801
      if (isPressed(5)) {
        this.inputRotate = -1;
      }
      // isPressed@15801
      if (isPressed(6)) {
        this.inputRotate = 1;
      }
    }
    // hasBuildingFlag@6659
    if (!this.building.hasBuildingFlag(4)) {
      var verticalDiff = 0;
      // isPressed@15801
      if (isPressed(33)) {
        verticalDiff = 1;
      }
      // isPressed@15801
      if (isPressed(34)) {
        verticalDiff = -1;
      }
      if (verticalDiff != 0) {
        // getPreviewZRange@42427
        var zRange = this.getPreviewZRange();
        // getSpaceBaseZ@42426
        var sbz = this.getSpaceBaseZ(zRange);
        zRange.x = zRange.x - sbz;
        zRange.y = zRange.y - sbz;
        var step = $Const.FoundationHeightSnap;
        // math_ceil@621
        var minZ = math_ceil(zRange.x / step);
        // math_floor@619
        var maxZ = math_floor(zRange.y / step);
        if (minZ <= maxZ) {
          switch (this.foundationsVertical.constructorIndex) {
            case 0:
              var shift = this.foundationsVertical.0;
              if (minZ > shift) {
                shift = minZ;
              } else {
                if (shift > maxZ) {
                  shift = maxZ;
                }
              }
              this.foundationsVertical = Manual(shift + verticalDiff);
            case 1:
              shift = this.foundationsVertical.0;
              if (shift > shift) {
                shift = shift;
              } else {
                if (shift > shift) {
                  shift = shift;
                }
              }
              this.foundationsVertical = Manual(shift + verticalDiff);
          }
        }
      }
    }
  }

  function getPreviewPosition(_: hl.types.ArrayObj): h3d.VectorImpl {
    if ($Game._inst.cursorLocked == null) {
      return null;
    }
    if (this.preview.planet == null) {
      if (errors != null) {
        // push@64
      }
      return null;
    }
    var personaPos = new h3d.VectorImpl@664(this.persona.x, this.persona.y, this.persona.z);
    var planetCenter.x = this.preview.planet.x;
    var planetCenter.y = this.preview.planet.y;
    var planetCenter.z = this.preview.planet.z;
    // hasBuildingFlag@6659
    var needFoundation = !this.building.hasBuildingFlag(4);
    // getBounds@5385
    var b = this.preview.getBounds(null);
    if (b.xMin <= b.xMax) {
      if (b.yMin <= b.yMax) {
      }
    }
    var offsetRadius = $Const.BuildingConstructionOffset + b.xMax - b.xMin * 0.5;
    var maxDist = $Const.PersonaDeployMaxDistance + offsetRadius;
    // getCursorRay@13742
    var ray = $Game._inst.ui.getCursorRay(null, null, true);
    // math_sqrt@15808
    var _this.x = ray.lx * 1 / math_sqrt(0);
    var _this.y = ray.ly * 1 / math_sqrt(0);
    var _this.z = ray.lz * 1 / math_sqrt(0);
    // math_sqrt@15808
    var up = new h3d.VectorImpl@664(personaPos.x - planetCenter.x * 1 / math_sqrt(0), personaPos.y - planetCenter.y * 1 / math_sqrt(0), personaPos.z - planetCenter.z * 1 / math_sqrt(0));
    // getGroundHeight@37209
    var personaGroundPos = new h3d.VectorImpl@664(planetCenter.x + up.x * getGroundHeight(personaPos, this.planet), planetCenter.y + up.y * getGroundHeight(personaPos, this.planet), planetCenter.z + up.z * getGroundHeight(personaPos, this.planet));
    // hasBuildingFlag@6659
    var atAim = this.building.hasBuildingFlag(11);
    var pos = new h3d.VectorImpl@664(0, 0, 0);
    if (atAim) {
      // closure : <none>@42479
      if (this.<none> == null) {
      } else {
        // closure : <none>@42480
      }
      // rayIntersectionEx@5347
      var hitD = rayIntersectionEx($Game._inst.physics, ray, maxDist, null, this.<none>.<none>);
    }
    pos.x = ray.px + maxDist * ray.lx;
    pos.y = ray.py + maxDist * ray.ly;
    pos.z = ray.pz + maxDist * ray.lz;
    var downRay = new h3d.col.Ray@1406();
    downRay.px = pos.x + up.x;
    downRay.py = pos.y + up.y;
    downRay.pz = pos.z + up.z;
    downRay.lx = pos.x - pos.x + up.x;
    downRay.ly = pos.y - pos.y + up.y;
    downRay.lz = pos.z - pos.z + up.z;
    // normalize@7425
    downRay.normalize();
    // closure : <none>@42481
    if (this.<none> == null) {
    } else {
      // closure : <none>@42482
    }
    // rayIntersectionEx@5347
    var hitD2 = rayIntersectionEx($Game._inst.physics, downRay, reg80 * 2, null, this.<none>.<none>);
    pos.x = downRay.px + hitD2 * downRay.lx + up.x * 0.01;
    pos.y = downRay.py + hitD2 * downRay.ly + up.y * 0.01;
    pos.z = downRay.pz + hitD2 * downRay.lz + up.z * 0.01;
    var lim = -0.01;
    // math_sqrt@15808
    // math_sqrt@15808
    var forward.x = up.z * _this.x - up.x * _this.z * 1 / math_sqrt(0) * up.z - up.x * _this.y - up.y * _this.x * 1 / math_sqrt(0) * up.y * 1 / math_sqrt(0);
    var forward.y = up.x * _this.y - up.y * _this.x * 1 / math_sqrt(0) * up.x - up.y * _this.z - up.z * _this.y * 1 / math_sqrt(0) * up.z * 1 / math_sqrt(0);
    var forward.z = up.y * _this.z - up.z * _this.y * 1 / math_sqrt(0) * up.y - up.z * _this.x - up.x * _this.z * 1 / math_sqrt(0) * up.x * 1 / math_sqrt(0);
    var flatPos = new h3d.VectorImpl@664(personaGroundPos.x + forward.x * reg80, personaGroundPos.y + forward.y * reg80, personaGroundPos.z + forward.z * reg80);
    var den = lim;
    den = up.x * _this.x + up.y * _this.y + up.z * _this.z;
    var pd = -up.x * ray.px - personaGroundPos.x + up.y * ray.py - personaGroundPos.y + up.z * ray.pz - personaGroundPos.z / den;
    flatPos = new h3d.VectorImpl@664(ray.px + pd * ray.lx, ray.py + pd * ray.ly, ray.pz + pd * ray.lz);
    // clampPointToSphere@42435
    flatPos = clampPointToSphere(flatPos, personaGroundPos, reg80);
    // getGroundHeight@37209
    var groundHeight = getGroundHeight(flatPos, this.planet);
    // math_sqrt@15808
    pos.x = planetCenter.x + flatPos.x - planetCenter.x * 1 / math_sqrt(0) * groundHeight;
    pos.y = planetCenter.y + flatPos.y - planetCenter.y * 1 / math_sqrt(0) * groundHeight;
    pos.z = planetCenter.z + flatPos.z - planetCenter.z * 1 / math_sqrt(0) * groundHeight;
    var onFoundation = false;
    // hasBuildingFlag@6659
    if (!this.building.hasBuildingFlag(4)) {
    }
    if (atAim) {
      var marginUp = 50;
      var maxD = marginUp + 10;
      downRay = new h3d.col.Ray@1406();
      downRay.px = pos.x + up.x * marginUp;
      downRay.py = pos.y + up.y * marginUp;
      downRay.pz = pos.z + up.z * marginUp;
      downRay.lx = pos.x - pos.x + up.x * marginUp;
      downRay.ly = pos.y - pos.y + up.y * marginUp;
      downRay.lz = pos.z - pos.z + up.z * marginUp;
      // normalize@7425
      downRay.normalize();
      // closure : <none>@42483
      // from@19646
      if ((fraction: Float, entity: ent.Entity) -> {
        // check@14
        if (ent.b.$Foundation.check(entity)) {
        }
        if (null != null) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@42484
      }
      // rayIntersectionEx@5347
      var foundationD = rayIntersectionEx($Game._inst.physics, downRay, maxD, from([unknown enum variant]), (fraction: Float, entity: ent.Entity) -> {
        // check@14
        if (ent.b.$Foundation.check(entity)) {
        }
        if (null != null) {
        }
        return false;
      }.<none>);
      pos = new h3d.VectorImpl@664(downRay.px + foundationD * downRay.lx, downRay.py + foundationD * downRay.ly, downRay.pz + foundationD * downRay.lz);
      onFoundation = true;
    }
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    if (null != null) {
      var shift = if (needFoundation) {
        if (this.preview.setup == null) {
        }
        // getFoundationsShift@17284
        getFoundationsShift(this.preview.setup, this.preview.rotation, $Const.FoundationMargin);
      } else {
        null;
      };
      // check@14
      if (ent.$SpaceBase.check(this.preview.parentState)) {
      }
      // get_placementGrid@17124
      var grid = null.get_placementGrid();
      var p.x = 0;
      var p.y = 0;
      var p.z = 0;
      p.x = grid._41;
      p.y = grid._42;
      p.z = grid._43;
      var fwd.x = grid._11;
      var fwd.y = grid._12;
      var fwd.z = grid._13;
    } else {
      // math_sqrt@15808
    }
    fwd.x = fwd.x * 1 / math_sqrt(0);
    fwd.y = fwd.y * 1 / math_sqrt(0);
    fwd.z = fwd.z * 1 / math_sqrt(0);
    var right.x = grid._21;
    var right.y = grid._22;
    var right.z = grid._23;
    // math_sqrt@15808
    right.x = right.x * 1 / math_sqrt(0);
    right.y = right.y * 1 / math_sqrt(0);
    right.z = right.z * 1 / math_sqrt(0);
    var up.x = grid._31;
    var up.y = grid._32;
    var up.z = grid._33;
    // math_sqrt@15808
    up.x = up.x * 1 / math_sqrt(0);
    up.y = up.y * 1 / math_sqrt(0);
    up.z = up.z * 1 / math_sqrt(0);
    var x = pos.x - p.x * fwd.x + pos.y - p.y * fwd.y + pos.z - p.z * fwd.z;
    var y = pos.x - p.x * right.x + pos.y - p.y * right.y + pos.z - p.z * right.z;
    var z = pos.x - p.x * up.x + pos.y - p.y * up.y + pos.z - p.z * up.z;
    // getInfo@6670
    if (this.building.getInfo().props.building != null) {
    }
    var cellSize = if (null != null) {
      null;
    } else {
      $Const.BuildingPlacementCellsize;
    };
    if (needFoundation) {
      x = x - shift.x * cellSize;
      y = y - shift.y * cellSize;
    }
    // math_round@16697
    var xgrid = math_round(x / cellSize) * cellSize;
    // math_round@16697
    var ygrid = math_round(y / cellSize) * cellSize;
    pos = new h3d.VectorImpl@664(p.x + fwd.x * xgrid + right.x * ygrid + up.x * z, p.y + fwd.y * xgrid + right.y * ygrid + up.y * z, p.z + fwd.z * xgrid + right.z * ygrid + up.z * z);
    if (needFoundation) {
      // check@14
      if (ent.$SpaceBase.check(this.preview.parentState)) {
      }
      // get_placementGrid@17124
      grid = null.get_placementGrid();
      var xa.x = grid._11;
      var xa.y = grid._12;
      var xa.z = grid._13;
    } else {
      // math_sqrt@15808
    }
    xa.x = xa.x * 1 / math_sqrt(0);
    xa.y = xa.y * 1 / math_sqrt(0);
    xa.z = xa.z * 1 / math_sqrt(0);
    var ya.x = grid._21;
    var ya.y = grid._22;
    var ya.z = grid._23;
    // math_sqrt@15808
    ya.x = ya.x * 1 / math_sqrt(0);
    ya.y = ya.y * 1 / math_sqrt(0);
    ya.z = ya.z * 1 / math_sqrt(0);
    cellSize = $Const.FoundationWidth;
    pos = new h3d.VectorImpl@664(pos.x + xa.x * shift.x * cellSize + ya.x * shift.y * cellSize, pos.y + xa.y * shift.x * cellSize + ya.y * shift.y * cellSize, pos.z + xa.z * shift.x * cellSize + ya.z * shift.y * cellSize);
    if (onFoundation) {
      // hasBuildingFlag@6659
      if (!this.building.hasBuildingFlag(4)) {
      }
      if (atAim) {
        // check@14
        if (ent.$SpaceBase.check(this.preview.parentState)) {
        }
        if (null != null) {
          // checkIsFlat@42425
        }
      }
    }
    if (needFoundation) {
      // setPosition@5423
      this.preview.setPosition(pos);
      // getFoundationsZ@42428
      z = this.getFoundationsZ(errors);
    } else {
      // math_sqrt@15808
    }
    pos = new h3d.VectorImpl@664(pos.x - planetCenter.x * 1 / math_sqrt(0) * z + planetCenter.x, pos.y - planetCenter.y * 1 / math_sqrt(0) * z + planetCenter.y, pos.z - planetCenter.z * 1 / math_sqrt(0) * z + planetCenter.z);
    return pos;
  }

  function checkIsFlat(up: h3d.VectorImpl, errors: h3d.VectorImpl, _: hl.types.ArrayObj): Bool {
    var sameHeightCount = 0;
    // alloc_bytes@14396
    alloc_bytes(16)[0 << 2] = -1;
    0++;
    alloc_bytes(16)[0 << 2] = 1;
    0++;
    alloc_bytes(16)[0 << 2] = 0;
    0++;
    alloc_bytes(16)[0 << 2] = 0;
    0++;
    // allocI32@53
    var offsetsX = allocI32(alloc_bytes(16), 4);
    // alloc_bytes@14396
    alloc_bytes(16)[0 << 2] = 0;
    0++;
    alloc_bytes(16)[0 << 2] = 0;
    0++;
    alloc_bytes(16)[0 << 2] = -1;
    0++;
    alloc_bytes(16)[0 << 2] = 1;
    0++;
    // allocI32@53
    var offsetsY = allocI32(alloc_bytes(16), 4);
    var spacing = 0.5;
    var marginUp = 50;
    var maxD = marginUp + 10;
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    // get_placementGrid@17124
    var grid = null.get_placementGrid();
    var ax.x = grid._11;
    var ax.y = grid._12;
    var ax.z = grid._13;
    // math_sqrt@15808
    ax.x = ax.x * 1 / math_sqrt(0);
    ax.y = ax.y * 1 / math_sqrt(0);
    ax.z = ax.z * 1 / math_sqrt(0);
    var ay.x = grid._21;
    var ay.y = grid._22;
    var ay.z = grid._23;
    // math_sqrt@15808
    ay.x = ay.x * 1 / math_sqrt(0);
    ay.y = ay.y * 1 / math_sqrt(0);
    ay.z = ay.z * 1 / math_sqrt(0);
    while (offsetsX.length > 0) {
      var i = 0;
      i++;
      if (offsetsX.length <= i) {
      }
      if (offsetsY.length <= i) {
      }
      var nv.x = ax.x * offsetsX.bytes[i << 2] + ay.x * offsetsY.bytes[i << 2] * spacing;
      var nv.y = ax.y * offsetsX.bytes[i << 2] + ay.y * offsetsY.bytes[i << 2] * spacing;
      var nv.z = ax.z * offsetsX.bytes[i << 2] + ay.z * offsetsY.bytes[i << 2] * spacing;
      var nDownRay = new h3d.col.Ray@1406();
      nDownRay.px = pos.x + up.x * marginUp + nv.x;
      nDownRay.py = pos.y + up.y * marginUp + nv.y;
      nDownRay.pz = pos.z + up.z * marginUp + nv.z;
      nDownRay.lx = pos.x + nv.x - pos.x + up.x * marginUp + nv.x;
      nDownRay.ly = pos.y + nv.y - pos.y + up.y * marginUp + nv.y;
      nDownRay.lz = pos.z + nv.z - pos.z + up.z * marginUp + nv.z;
      // normalize@7425
      nDownRay.normalize();
      // closure : <none>@42485
      // from@19646
      if ((fraction: Float, entity: ent.Entity) -> {
        // check@14
        if (ent.b.$Foundation.check(entity)) {
        }
        if (null != null) {
        }
        return false;
      } == null) {
      }
      // closure : <none>@42486
      // rayIntersectionEx@5347
      var nClosestD = rayIntersectionEx($Game._inst.physics, nDownRay, maxD, from([unknown enum variant]), (fraction: Float, entity: ent.Entity) -> {
        // check@14
        if (ent.b.$Foundation.check(entity)) {
        }
        if (null != null) {
        }
        return false;
      }.<none>);
      var _this.x = nDownRay.px + nClosestD * nDownRay.lx - pos.x;
      var _this.y = nDownRay.py + nClosestD * nDownRay.ly - pos.y;
      var _this.z = nDownRay.pz + nClosestD * nDownRay.lz - pos.z;
      var deltaZ = _this.x * up.x + _this.y * up.y + _this.z * up.z;
      sameHeightCount++;
    }
    if (offsetsX.length > sameHeightCount) {
      if (errors != null) {
        // push@64
      }
      return false;
    }
    return true;
  }

  function getSpaceBaseZ(_: h2d.col.PointImpl): Float {
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    if (null == null) {
      return zRange.y - zRange.x * $Const.FoundationDefaultHeightRatio + zRange.x;
    }
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    // math_sqrt@15808
    return math_sqrt(null.x - null.planet.x * null.x - null.planet.x + null.y - null.planet.y * null.y - null.planet.y + null.z - null.planet.z * null.z - null.planet.z);
  }

  function getPreviewZRange(): h2d.col.PointImpl {
    var zRange = new h2d.col.PointImpl@447(-1000000000, 1000000000);
    while (this.foundationsPreview.length > 0) {
      if (this.foundationsPreview.length <= 0) {
        var p = null;
      }
      p = this.foundationsPreview.array[0];
      0++;
      // syncPosition@17308
      p.syncPosition();
      // getMinMaxZ@42434
      var mm = this.getMinMaxZ(p);
      zRange.x = zRange.x;
      zRange.y = zRange.y;
    }
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    if (null == null) {
      var step = $Const.FoundationHeightSnap;
      var bias = $Const.FoundationFirstBuildingHeightStepBias;
      var b = step * bias;
      zRange.x = zRange.x + b;
      zRange.y = zRange.y + b;
    }
    return zRange;
  }

  function getFoundationsZ(_: hl.types.ArrayObj): Float {
    var step = $Const.FoundationHeightSnap;
    // getPreviewZRange@42427
    var zRange = this.getPreviewZRange();
    // getSpaceBaseZ@42426
    var sbz = this.getSpaceBaseZ(zRange);
    zRange.x = zRange.x - sbz;
    zRange.y = zRange.y - sbz;
    if (this.existingFoundations.length > 0) {
      var z = 0;
      var set = false;
      while (this.existingFoundations.length > 0) {
        if (this.existingFoundations.length <= 0) {
          var f = null;
        }
        f = this.existingFoundations.array[0];
        0++;
        // check@14
        if (ent.$SpaceBase.check(f.parentState)) {
        }
        // check@14
        if (ent.$SpaceBase.check(f.parentState)) {
        }
        // rawDistance@5420
        if (zRange.x <= null.rawDistance(null.planet) + f.dheight) {
          // check@14
          if (ent.$SpaceBase.check(f.parentState)) {
          }
          // check@14
          if (ent.$SpaceBase.check(f.parentState)) {
          }
          // rawDistance@5420
          if (null.rawDistance(null.planet) + f.dheight <= zRange.y) {
          }
        }
        if (set) {
          // check@14
          if (ent.$SpaceBase.check(f.parentState)) {
          }
          // check@14
          if (ent.$SpaceBase.check(f.parentState)) {
          }
          // rawDistance@5420
          if (z != null.rawDistance(null.planet) + f.dheight) {
            if (errors != null) {
              // push@64
            }
          }
        }
        set = true;
        // check@14
        if (ent.$SpaceBase.check(f.parentState)) {
        }
        // check@14
        if (ent.$SpaceBase.check(f.parentState)) {
        }
        // rawDistance@5420
        z = null.rawDistance(null.planet) + f.dheight;
      }
      return z;
    }
    // math_ceil@621
    var minZ = math_ceil(zRange.x / step);
    // math_floor@619
    var maxZ = math_floor(zRange.y / step);
    if (minZ > maxZ) {
      if (errors != null) {
        // push@64
      }
    }
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    // positionToGrid@17283
    var previewLatLon = positionToGrid(new h3d.VectorImpl@664(this.preview.x, this.preview.y, this.preview.z), null);
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    // positionToGrid@17283
    var personaLatLon = positionToGrid(new h3d.VectorImpl@664(this.persona.x, this.persona.y, this.persona.z), null);
    var best = -1;
    var personaAlt = 0;
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    if (null != null) {
      // check@14
      if (ent.$SpaceBase.check(this.preview.parentState)) {
      }
      while (null.fndObjs.length > 0) {
        if (null.fndObjs.length <= 0) {
          f = null;
        }
        f = null.fndObjs.array[0];
        0++;
        var d = f.lat - personaLatLon.x * f.lat - personaLatLon.x + f.lon - personaLatLon.y * f.lon - personaLatLon.y + 0 * 0;
        if (best != -1) {
        }
        best = d;
        // math_round@16697
        personaAlt = math_round(f.dheight / step);
      }
    }
    if (this.foundationsVertical == null) {
      this.foundationsVertical = Auto(personaAlt);
    }
    switch (this.foundationsVertical.constructorIndex) {
      case 0:
        var fs = this.foundationsVertical.0;
        if (minZ > fs) {
          fs = minZ;
        } else {
          if (fs > maxZ) {
            fs = maxZ;
          }
        }
        return fs * step + sbz;
        fs = this.foundationsVertical.0;
        best = -1;
        var bestAlt = personaAlt;
        // check@14
        if (ent.$SpaceBase.check(this.preview.parentState)) {
        }
        if (null != null) {
          // check@14
          if (ent.$SpaceBase.check(this.preview.parentState)) {
          }
          while (null.fndObjs.length > 0) {
            if (null.fndObjs.length <= 0) {
              f = null;
            }
            f = null.fndObjs.array[0];
            0++;
            d = f.lat - previewLatLon.x * f.lat - previewLatLon.x + f.lon - previewLatLon.y * f.lon - previewLatLon.y + 0 * 0;
            var better = false;
            if (best == -1) {
              better = true;
            }
            better = true;
            if (d == best) {
              var bestDAlt = -bestAlt - bestAlt;
              bestDAlt = bestAlt - bestAlt;
              // math_round@16697
              var fDAlt = -math_round(f.dheight / step) - bestAlt;
              fDAlt = math_round(f.dheight / step) - bestAlt;
              better = false;
            }
            if (better) {
              best = d;
              // math_round@16697
              bestAlt = math_round(f.dheight / step);
            }
          }
        }
        fs = if (fs > bestAlt) {
          fs;
        } else {
          if (bestAlt > fs) {
            fs;
          } else {
            bestAlt;
          };
        };
        this.foundationsVertical = Auto(fs);
        return fs * step + sbz;
    }
    return 0;
  }

  function planetBoxBottomCollide(sysMat: h3d.col.Bounds, _: h3d.MatrixImpl): Bool {
    var lmin.x = localBounds.xMin;
    var lmin.y = localBounds.yMin;
    var lmin.z = localBounds.zMin;
    var lmax.x = localBounds.xMax;
    var lmax.y = localBounds.yMax;
    var lmax.z = localBounds.zMin;
    var nSamplesX = 4;
    var nSamplesY = 4;
    var _this.x = this.planet.x;
    var _this.y = this.planet.y;
    var _this.z = this.planet.z;
    while (nSamplesX > 0) {
      var i = 0;
      i++;
      var ax = i / reg18 - 1;
      while (nSamplesY > 0) {
        var j = 0;
        j++;
        var ay = j / reg22 - 1;
        _this.x = lmin.x + ax * lmax.x - lmin.x;
        _this.y = lmin.y + ay * lmax.y - lmin.y;
        var p.x = _this.x * sysMat._11 + _this.y * sysMat._21 + lmin.z * sysMat._31 + sysMat._41;
        var p.y = _this.x * sysMat._12 + _this.y * sysMat._22 + lmin.z * sysMat._32 + sysMat._42;
        var p.z = _this.x * sysMat._13 + _this.y * sysMat._23 + lmin.z * sysMat._33 + sysMat._43;
        var altSq = p.x - _this.x * p.x - _this.x + p.y - _this.y * p.y - _this.y + p.z - _this.z * p.z - _this.z;
        var sp = new h3d.VectorImpl@664(p.x + $Game._inst.s3d.x, p.y + $Game._inst.s3d.y, p.z + $Game._inst.s3d.z);
        // getZ@7379
        var groundAlt = this.planet.planetObj.getZ(sp);
        var collides = true;
        collides = false;
        if (collides) {
          return true;
        }
      }
    }
    return false;
  }

  function checkDeploy(): other {
    var deployInfo = this.getDeployInfo();
    // getService@12765
    // checkDeployBuilding@16919
    var res = checkDeployBuilding($Game._inst.state.getService(st.service.$Deploy), $Game._inst.me, this.building, deployInfo, this.movedBuilding);
    if (res != null) {
      return {code: res, flags: ui.input.persona.$BuildingPlacement.WRONG_BUILDING};
    }
    // toMatrix@4363
    var sysMatrix = this.preview.().toMatrix(null);
    sysMatrix._41 = this.preview.x;
    sysMatrix._42 = this.preview.y;
    sysMatrix._43 = this.preview.z;
    if (this.preview.configFlags && 1 << 4 == 0) {
      // planetBoxBottomCollide@42429
      if (this.planetBoxBottomCollide(this.bodyBounds, sysMatrix)) {
        return {code: InvalidAction("Deploy", "Obstructed", null), flags: ui.input.persona.$BuildingPlacement.WRONG_BUILDING};
      }
    }
    var resEnt = if (deployInfo.resId != null) {
      // getClientResourceById@8050
      deployInfo.planet.res.getClientResourceById(deployInfo.resId);
    } else {
      null;
    };
    // closure capture
    <construct0>().0 = resEnt;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42487
    var allowPred = (c: other, _: other) -> {
      // check@14
      var b = if (ent.b.$BaseBuilding.check(reg1.body.ent)) {
        reg1.body.ent;
      } else {
        null;
      };
      if (b != null) {
        // check@14
        if (ent.$SpaceBase.check(b.parentState)) {
        }
        if (null != null) {
        }
      }
      if (null != null) {
      }
      if (null) {
      }
      if (false) {
        return true;
      }
      // check@14
      if (ent.b.$Foundation.check(reg1.body.ent)) {
      }
      if (null != null) {
        return false;
      }
      if (c.1.movedBuilding != null) {
        if (reg1.body.ent == c.1.movedBuilding) {
          return false;
        }
      }
      if (reg1.body.ent != null) {
      }
      if (reg1.body.ent == c.0) {
      }
      return true;
    };
    // from@19646
    // from@19646
    // bestDynamicCast@5343
    var contact = bestDynamicCast($Game._inst.physics, this.body, sysMatrix, new h3d.VectorImpl@664(0, 0, 1), 0, from([unknown enum variant]) || from([unknown enum variant]), allowPred);
    if (contact != null) {
      // getErrorFromContact@42436
      return {code: getErrorFromContact(contact), flags: ui.input.persona.$BuildingPlacement.WRONG_BUILDING};
    }
    // hasBuildingFlag@6659
    if (!this.building.hasBuildingFlag(4)) {
      // closure : <none>@42488
      var fndAllowPred = this.<none>;
      // from@19646
      // from@19646
      // bestDynamicCast@5343
      contact = bestDynamicCast($Game._inst.physics, this.foundationsBody, sysMatrix, new h3d.VectorImpl@664(0, 0, 1), 0, from([unknown enum variant]) || from([unknown enum variant]), fndAllowPred);
      if (contact != null) {
        // getErrorFromContact@42436
        return {code: getErrorFromContact(contact), flags: ui.input.persona.$BuildingPlacement.WRONG_FOUNDATION};
      }
    }
    // getBounds@5385
    var buildingBoundsLocal = this.preview.getBounds(true);
    if (null == null) {
    } else {
      // closure : <none>@28008
    }
    // getEntities@4954
    var personas = $Game._inst.getEntities(ent.$Persona, null.<none>, null);
    while (personas.length > 0) {
      if (personas.length <= 0) {
        var persona = null;
      }
      persona = personas.array[0];
      0++;
      if (persona.location.constructorIndex == 2) {
        var personaPlanet = persona.location.0;
        if ($Game._inst.me.currentShip != null) {
        }
        // getCurrentPlanet@10092
        if (personaPlanet == $Game._inst.me.persona.getCurrentPlanet()) {
          var _this.x = persona.x;
          var _this.y = persona.y;
          var _this.z = persona.z;
          // toMatrix@4363
          var sysToLocal = this.preview.().toMatrix(null);
          sysToLocal._41 = this.preview.x;
          sysToLocal._42 = this.preview.y;
          sysToLocal._43 = this.preview.z;
          // inverse3x4@4175
          sysToLocal.inverse3x4(sysToLocal);
          var personaPosLocal.x = _this.x * sysToLocal._11 + _this.y * sysToLocal._21 + _this.z * sysToLocal._31 + sysToLocal._41;
          var personaPosLocal.z = _this.x * sysToLocal._13 + _this.y * sysToLocal._23 + _this.z * sysToLocal._33 + sysToLocal._43;
          var personaPosLocal.y = _this.x * sysToLocal._12 + _this.y * sysToLocal._22 + _this.z * sysToLocal._32 + sysToLocal._42;
          return {code: InvalidAction("Deploy", "OverPlayer", null), flags: ui.input.persona.$BuildingPlacement.WRONG_BUILDING};
          while (this.foundationsPreview.length > 0) {
            if (this.foundationsPreview.length <= 0) {
              var fp = null;
            }
            fp = this.foundationsPreview.array[0];
            0++;
            // getRotation@17311
            // toMatrix@4363
            sysToLocal = fp.getRotation().toMatrix(null);
            sysToLocal._41 = fp.x;
            sysToLocal._42 = fp.y;
            sysToLocal._43 = fp.z;
            // inverse3x4@4175
            sysToLocal.inverse3x4(sysToLocal);
            personaPosLocal.x = _this.x * sysToLocal._11 + _this.y * sysToLocal._21 + _this.z * sysToLocal._31 + sysToLocal._41;
            personaPosLocal.z = _this.x * sysToLocal._13 + _this.y * sysToLocal._23 + _this.z * sysToLocal._33 + sysToLocal._43;
            personaPosLocal.y = _this.x * sysToLocal._12 + _this.y * sysToLocal._22 + _this.z * sysToLocal._32 + sysToLocal._42;
            // getBounds@5385
            var foundationBoundsLocal = fp.getBounds(true);
            return {code: InvalidAction("Deploy", "OverPlayer", null), flags: ui.input.persona.$BuildingPlacement.WRONG_FOUNDATION};
          }
        }
      }
    }
    // hasTag@6651
    if (!this.building.hasTag("DepositExtractor")) {
      // hasTag@6651
      if (!this.building.hasTag("LiquidExtractor")) {
        var broadRadius = 500;
        var broadPos.x = this.preview.x;
        var broadPos.y = this.preview.y;
        var broadPos.z = this.preview.z;
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
          // thrown@23
          throw thrown("Calling client-only API on server")
        }
        // alloc_array@333
        // <none>@334
        if (deployInfo.planet.res.clientResources != null) {
        }
        if (deployInfo.planet.res.resources == null) {
          // alloc_array@333
          // <none>@334
        }
        while (deployInfo.planet.res.clientResources.length > 0) {
          if (deployInfo.planet.res.clientResources.length <= 0) {
          }
          0++;
          // isInWorld@5363
          if (deployInfo.planet.res.clientResources.array[0].isInWorld()) {
          }
          if (false) {
            // push@64
          }
        }
        res = <none>(alloc_array([missing expr], 0));
        // toMatrix@4363
        this.preview.().toMatrix(null)._41 = this.preview.x;
        this.preview.().toMatrix(null)._42 = this.preview.y;
        this.preview.().toMatrix(null)._43 = this.preview.z;
        // obbFromBoundsMatrix@22934
        var obbB = obbFromBoundsMatrix(this.bodyBounds, this.preview.().toMatrix(null), null);
        // alloc_array@333
        // <none>@334
        var obbFnd = <none>(alloc_array([missing expr], 0));
        while (this.foundationsPreview.length > 0) {
          if (this.foundationsPreview.length <= 0) {
            fp = null;
          }
          fp = this.foundationsPreview.array[0];
          0++;
          // getBounds@5385
          var fbounds = fp.getBounds(true);
          // getRotation@17311
          // toMatrix@4363
          fp.getRotation().toMatrix(null)._41 = fp.x;
          fp.getRotation().toMatrix(null)._42 = fp.y;
          fp.getRotation().toMatrix(null)._43 = fp.z;
          // obbFromBoundsMatrix@22934
          var obb = obbFromBoundsMatrix(fbounds, fp.getRotation().toMatrix(null), null);
          // push@64
        }
        var obbR = new h3d.col.OrientedBounds@3464();
        while (res.length > 0) {
          if (res.length <= 0) {
            var r = null;
          }
          r = res.array[0];
          0++;
          // isType@8195
          if (r.isType(3)) {
            // getDepositExtractorLocalBounds@42413
            var dbl = new h3d.col.Bounds@672();
            dbl.xMin = this.getDepositExtractorLocalBounds().xMin;
            dbl.xMax = this.getDepositExtractorLocalBounds().xMax;
            dbl.yMin = this.getDepositExtractorLocalBounds().yMin;
            dbl.yMax = this.getDepositExtractorLocalBounds().yMax;
            dbl.zMin = this.getDepositExtractorLocalBounds().zMin;
            dbl.zMax = this.getDepositExtractorLocalBounds().zMax;
            _this.x = dbl.xMin;
            _this.y = dbl.yMin;
            _this.z = 0;
            _this.x = dbl.xMax;
            _this.y = dbl.yMin;
            _this.z = 0;
            _this.x = dbl.xMin;
            _this.y = dbl.yMax;
            _this.z = 0;
            _this.x = dbl.xMax;
            _this.y = dbl.yMax;
            _this.z = 0;
            var diag00Sq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
            var diag10Sq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
            var diag01Sq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
            var diag11Sq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
            var minDiagSq = diag01Sq;
            minDiagSq = diag00Sq;
            // math_sqrt@15808
            var minDiag = math_sqrt(minDiagSq);
            dbl.xMin = -minDiag;
            dbl.xMax = minDiag;
            dbl.yMin = -minDiag;
            dbl.yMax = minDiag;
            // toMatrix@4363
            var rmat = this.preview.().toMatrix(null);
            rmat._41 = this.preview.x;
            rmat._42 = this.preview.y;
            rmat._43 = this.preview.z;
            rmat._41 = r.x;
            rmat._42 = r.y;
            rmat._43 = r.z;
            // obbFromBoundsMatrix@22934
          }
          // getBounds@5385
          var rBoundsLocal = r.getBounds(true);
          // getRotation@5384
          // toMatrix@4363
          r.getRotation().toMatrix(null)._41 = r.x;
          r.getRotation().toMatrix(null)._42 = r.y;
          r.getRotation().toMatrix(null)._43 = r.z;
          // obbFromBoundsMatrix@22934
          // collideOrientedBounds@16954
          if (obbB.collideOrientedBounds(obbR)) {
            return {code: InvalidAction("Deploy", "OverResource", null), flags: ui.input.persona.$BuildingPlacement.WRONG_BUILDING};
          }
          while (obbFnd.length > 0) {
            if (obbFnd.length <= 0) {
              var obbF = null;
            }
            obbF = obbFnd.array[0];
            0++;
            // collideOrientedBounds@16954
            if (obbF.collideOrientedBounds(obbR)) {
              return {code: InvalidAction("Deploy", "OverResource", null), flags: ui.input.persona.$BuildingPlacement.WRONG_FOUNDATION};
            }
          }
        }
      }
    }
    // isUnderwater@23398
    var underwater = isUnderwater(new h3d.VectorImpl@664(this.preview.x, this.preview.y, this.preview.z), deployInfo.planet, null);
    if (underwater) {
      return {code: InvalidAction("Deploy", "Underwater", null), flags: ui.input.persona.$BuildingPlacement.WRONG_BUILDING || ui.input.persona.$BuildingPlacement.WRONG_FOUNDATION};
    }
    return null;
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if (this.planet == null) {
      // cancel@13499
      this.cancel();
      return;
    }
    // alloc_array@333
    // <none>@334
    var deployErrors = <none>(alloc_array([missing expr], 0));
    if (this.inputRotate != 0) {
      // hasBuildingFlag@6659
      if (this.building.hasBuildingFlag(4)) {
        // set_rotation@5616
      } else {
        // set_rotation@5616
      }
    }
    // set_rotation@5616
    this.inputRotate = 0;
    var _this.x = this.preview.x;
    var _this.y = this.preview.y;
    var _this.z = this.preview.z;
    var previewPosition = this.getPreviewPosition(deployErrors);
    if (previewPosition != null) {
      // setPosition@5423
      this.preview.setPosition(previewPosition);
      // playSfx@5433
    }
    // syncPosition@42416
    this.syncPosition();
    // hasBuildingFlag@6659
    if (!this.building.hasBuildingFlag(4)) {
      // updateFoundationsPreview@42433
      this.updateFoundationsPreview();
    }
    var e = this.checkDeploy();
    if (e != null) {
      // push@64
    }
    var validBuildings = if (previewPosition != null) {
      true;
    } else {
      false;
    };
    var validFoundations = true;
    while (deployErrors.length > 0) {
      if (deployErrors.length <= 0) {
        e = null;
      }
      e = deployErrors.array[0];
      0++;
      if (e.flags && ui.input.persona.$BuildingPlacement.WRONG_BUILDING > 0) {
        validBuildings = false;
      }
      if (e.flags && ui.input.persona.$BuildingPlacement.WRONG_FOUNDATION > 0) {
        validFoundations = false;
      }
    }
    // isValid@17298
    if (this.preview.isValid() != validBuildings) {
      if (validBuildings) {
      }
      // playSfx@5433
    }
    this.preview.<field127>(true, validBuildings);
    while (this.foundationsPreview.length > 0) {
      if (this.foundationsPreview.length <= 0) {
        var fnd = null;
      }
      fnd = this.foundationsPreview.array[0];
      0++;
      if (fnd.obj != null) {
        if (fnd.obj.flags && 2 != 0) {
        }
      }
      if (null != null) {
        if (null) {
        }
      }
      // show@17312
      fnd.show(false, validFoundations);
    }
    var hasWarning = false;
    if (reg43) {
      if (reg47) {
        // hasTag@6651
        if (this.building.hasTag("MainBaseBuilding")) {
          var range = this.building.<field9>("ControlBaseRadius", null, null);
          // getDepositsInRange@8090
          var deps = this.planet.res.getDepositsInRange(new h3d.VectorImpl@664(this.preview.x, this.preview.y, this.preview.z), range);
          // iterator@537
          if (!deps.iterator().hasNext()) {
            hasWarning = true;
            // push@64
          } else {
            // getSunLightAtPosition@7227
            hasWarning = true;
            // push@64
          }
        }
      }
    }
    if (reg43) {
      if (reg47) {
      }
    }
    if (hasWarning) {
      if (deployErrors.length > 0) {
        if (deployErrors.length <= 0) {
        }
        // formatError@19029
        var msg = formatError(deployErrors.array[0].code);
        if (this.alert == null) {
          // alertCustom@13737
          this.alert = alertCustom($Game._inst.ui, msg, null, null, null);
          // keep@13808
          this.alert.keep();
        } else {
          // set_text@8414
        }
      }
    } else {
      if (this.alert != null) {
        // stop@13809
        this.alert.stop();
      }
      this.alert = null;
    }
  }

  function initFoundations() {
    var margin = $Const.FoundationMargin;
    if (this.preview.setup == null) {
    }
    // getFoundationsBounds@17285
    var bounds = getFoundationsBounds(this.preview.setup, this.preview.rotation, true, margin);
    // math_round@16697
    var xSize = math_round(bounds.xMax - bounds.xMin);
    // math_round@16697
    var ySize = math_round(bounds.yMax - bounds.yMin);
    // check@14
    var spaceBase = if (ent.$SpaceBase.check(this.preview.parentState)) {
      this.preview.parentState;
    } else {
      null;
    };
    var x = 0;
    while (xSize > x) {
      x++;
      var y = 0;
      while (ySize > y) {
        y++;
        var fnd = new ent.b.FoundationPreview@3515(spaceBase, this.planet, this.persona);
        // set_planet@5511
        fnd.attachement = this.preview;
        // push@64
      }
    }
  }

  function updateFoundationsPreview() {
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    var baseAnchor = if (null != null) {
      // check@14
      if (ent.$SpaceBase.check(this.preview.parentState)) {
      }
      null;
    } else {
      this.preview;
    };
    var planet = this.preview.planet;
    if (this.preview.setup == null) {
    }
    // check@14
    if (ent.$SpaceBase.check(this.preview.parentState)) {
    }
    // getFoundationsGridRect@17286
    var rect = getFoundationsGridRect(this.preview.setup, new h3d.VectorImpl@664(this.preview.x, this.preview.y, this.preview.z), this.preview.rotation, null);
    // rawDistance@5420
    // rawDistance@5420
    var alt = this.preview.rawDistance(planet) - baseAnchor.rawDistance(planet) / $Const.FoundationHeightSnap + 0.5;
    if (this.lastFoundationInfo != null) {
      if (rect.minX == this.lastFoundationInfo.minX) {
        if (rect.minY == this.lastFoundationInfo.minY) {
          if (alt == this.lastFoundationInfo.alt) {
          }
        }
      }
    }
    if (this.preview.rotation != this.lastFoundationInfo.rot) {
      this.lastFoundationInfo = {alt: alt, minX: rect.minX, minY: rect.minY, rot: this.preview.rotation};
      // alloc_array@333
      // <none>@334
      this.existingFoundations = <none>(alloc_array([missing expr], 0));
      // check@14
      var spaceBase = if (ent.$SpaceBase.check(this.preview.parentState)) {
        this.preview.parentState;
      } else {
        null;
      };
      while (rect.sizeX > 0) {
        var x = 0;
        x++;
        while (rect.sizeY > 0) {
          var y = 0;
          y++;
          if (this.foundationsPreview.length <= x * rect.sizeY + y) {
            var fnd = null;
          }
          fnd = this.foundationsPreview.array[x * rect.sizeY + y];
          fnd.lat = rect.minX + x;
          fnd.lon = rect.minY + y;
          // syncPosition@17308
          fnd.syncPosition();
          fnd.overwrite = false;
          if (spaceBase != null) {
            // getFoundationObj@17146
            var bfnd = spaceBase.getFoundationObj(fnd.lat, fnd.lon);
            if (bfnd != null) {
              if (this.movedBuilding != null) {
                // hasFoundationAtGridPosition@5724
              }
              if (!this.movedBuilding.hasFoundationAtGridPosition(fnd.lat, fnd.lon)) {
                // push@64
                fnd.overwrite = true;
              }
            }
          }
          // isValid@17298
          // show@17312
          fnd.show(true, fnd.isValid());
        }
      }
      if (this.preview.inf.props.building != null) {
        if (this.preview.inf.props.building.flags && 1 << 4 != 0) {
        }
      }
      if (!null) {
        // check@14
        if (ent.$SpaceBase.check(this.preview.parentState)) {
        }
        if (null != null) {
          // check@14
          if (ent.$SpaceBase.check(this.preview.parentState)) {
          }
          while (null.fndObjs.length > 0) {
            if (null.fndObjs.length <= 0) {
              var f = null;
            }
            f = null.fndObjs.array[0];
            0++;
            // syncNeighbours@17260
            f.syncNeighbours(this.foundationsPreview);
          }
        }
        while (this.foundationsPreview.length > 0) {
          if (this.foundationsPreview.length <= 0) {
            f = null;
          }
          f = this.foundationsPreview.array[0];
          0++;
          // syncNeighbours@17310
          f.syncNeighbours(this.foundationsPreview);
        }
      }
      // updateFoundationsBody@42414
      this.updateFoundationsBody();
    }
  }

  function getMinMaxZ(_: ent.Building): h2d.col.PointImpl {
    // closure : <none>@42489
    var getGroundHeight = ent.<none>;
    // closure capture
    <construct0>().0 = ent;
    // closure capture
    <construct0>().1 = getGroundHeight;
    // closure : <none>@42490
    var getPositionsHeights = (kind: other, _: Int) -> {
      // alloc_bytes@14396
      // allocF64@57
      var heights = allocF64(alloc_bytes(0), 0);
      if (kind.0.setup == null) {
      }
      // getSystemPositions@11741
      var positions = kind.0.setup.getSystemPositions(reg1, null, null);
      while (positions.length > 0) {
        if (positions.length <= 0) {
          var f = null;
        }
        f = positions.array[0];
        0++;
        // check@14
        if (hrt.prefab.$Object3D.check(f)) {
        }
        var obj = null;
        if (obj == null) {
          continue;
        }
        // check@14
        if (hrt.prefab.l3d.$Polygon.check(reg20)) {
          var fpoly = reg20;
        }
        fpoly = null;
        if (fpoly != null) {
          // getPolygonBounds@20975
          while (fpoly.getPolygonBounds().length > 0) {
            reg24++;
            if (fpoly.getPolygonBounds().length <= 0) {
              var p = null;
            }
            p = fpoly.getPolygonBounds().array[0];
            // push@166
          }
        }
        // push@166
      }
      return heights;
    };
    var tops = getPositionsHeights(14);
    var bottoms = getPositionsHeights(15);
    if (tops.length != 0) {
    }
    if (bottoms.length == 0) {
      // getGroundHeight@37209
      var height = getGroundHeight(new h3d.VectorImpl@664(ent.x, ent.y, ent.z), ent.planet);
      return new h2d.col.PointImpl@447(height, reg20);
    }
    if (tops.length <= 0) {
    }
    while (tops.length > 1) {
      reg23++;
      if (tops.length <= 1) {
      }
    }
    var min = tops.bytes[1 << 3];
    var max = if (bottoms.length <= 0) {
      0;
    } else {
      bottoms.bytes[0 << 3];
    };
    while (bottoms.length > 1) {
      reg23++;
      if (bottoms.length <= 1) {
      }
    }
    return new h2d.col.PointImpl@447(min, bottoms.bytes[1 << 3]);
  }
}

static function <none>(result: ui.input.persona.BuildingPlacement, _: other) {
  if (reg1.constructorIndex == 1) {
    var items = reg1.0;
    // isEmpty@21686
    if (!isEmpty(items)) {
      // popItems@13734
      $Game._inst.ui.popItems(items, null);
      // playSfx@13683
    }
    // check@14
    if (ent.$SpaceBase.check(result.movedBuilding.parentState)) {
    }
    if (null.connectors == null) {
    }
    while (null.connectors.array.length > 0) {
      reg4++;
      if (null.connectors.array.length <= 0) {
        var con = null;
      }
      con = null.connectors.array.array[0];
      // isConnecting@6607
      if (con.isConnecting(result.movedBuilding)) {
        // init@5366
        con.init();
      }
    }
  }
}

static function <none>(b: ent.b.BaseBuilding) {
  if (b == null) {
    return;
  }
  // startConstruction@5713
  b.startConstruction();
}

static function <none>(lat: hl.types.ArrayObj, lon: Int, _: Int) {
  var alt = 0;
  while (lat.length > 0) {
    if (lat.length <= 0) {
      var f = null;
    }
    f = lat.array[0];
    0++;
    alt = f.dheight;
    if (f.lat == lon) {
      if (f.lon == reg2) {
        return;
      }
    }
  }
  // push@64
}

static function <none>(fraction: ui.input.persona.BuildingPlacement, entity: Float, _: ent.Entity): Bool {
  if (reg2 != fraction.planet) {
    // check@14
    if (ent.b.$Foundation.check(reg2)) {
    }
  }
  if (null == null) {
  }
  return true;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(fraction: ui.input.persona.BuildingPlacement, entity: Float, _: ent.Entity): Bool {
  if (reg2 != fraction.planet) {
    // check@14
    if (ent.b.$Foundation.check(reg2)) {
    }
  }
  if (null == null) {
  }
  return true;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(fraction: Float, entity: ent.Entity): Bool {
  // check@14
  if (ent.b.$Foundation.check(entity)) {
  }
  if (null != null) {
  }
  return false;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(fraction: Float, entity: ent.Entity): Bool {
  // check@14
  if (ent.b.$Foundation.check(entity)) {
  }
  if (null != null) {
  }
  return false;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(c: other, _: other): Bool {
  // check@14
  var b = if (ent.b.$BaseBuilding.check(reg1.body.ent)) {
    reg1.body.ent;
  } else {
    null;
  };
  if (b != null) {
    // check@14
    if (ent.$SpaceBase.check(b.parentState)) {
    }
    if (null != null) {
    }
  }
  if (null != null) {
  }
  if (null) {
  }
  if (false) {
    return true;
  }
  // check@14
  if (ent.b.$Foundation.check(reg1.body.ent)) {
  }
  if (null != null) {
    return false;
  }
  if (c.1.movedBuilding != null) {
    if (reg1.body.ent == c.1.movedBuilding) {
      return false;
    }
  }
  if (reg1.body.ent != null) {
  }
  if (reg1.body.ent == c.0) {
  }
  return true;
}

static function <none>(c: ui.input.persona.BuildingPlacement, _: other): Bool {
  if (c.movedBuilding != null) {
    if (reg1.body.ent == c.movedBuilding) {
      return false;
    }
  }
  // check@14
  if (ent.b.$Foundation.check(reg1.body.ent)) {
  }
  if (null != null) {
    return false;
  }
  // check@14
  var b = if (ent.b.$BaseBuilding.check(reg1.body.ent)) {
    reg1.body.ent;
  } else {
    null;
  };
  if (b != null) {
    if (b.fnds != null) {
      if (b.fnds.length > 0) {
        return false;
      }
    }
  }
  return true;
}

static function <none>(o: ent.Building, p: hrt.prefab.Object3D, _: h3d.VectorImpl): Float {
  if (reg2 != null) {
    // getAbsPos@4870
    p = new h3d.VectorImpl@664(reg2.x * p.getAbsPos(true)._11 + reg2.y * p.getAbsPos(true)._21 + reg2.z * p.getAbsPos(true)._31 + p.getAbsPos(true)._41, reg2.x * p.getAbsPos(true)._12 + reg2.y * p.getAbsPos(true)._22 + reg2.z * p.getAbsPos(true)._32 + p.getAbsPos(true)._42, reg2.x * p.getAbsPos(true)._13 + reg2.y * p.getAbsPos(true)._23 + reg2.z * p.getAbsPos(true)._33 + p.getAbsPos(true)._43);
  } else {
    // getAbsPos@4870
    p = new h3d.VectorImpl@664(0, 0, 0);
    p.x = p.getAbsPos(true)._41;
    p.y = p.getAbsPos(true)._42;
    p.z = p.getAbsPos(true)._43;
  }
  // getAbsPos@3919
  var spos = new h3d.VectorImpl@664(p.x * o.obj.getAbsPos()._11 + p.y * o.obj.getAbsPos()._21 + p.z * o.obj.getAbsPos()._31 + o.obj.getAbsPos()._41 - $Game._inst.s3d.x, p.x * o.obj.getAbsPos()._12 + p.y * o.obj.getAbsPos()._22 + p.z * o.obj.getAbsPos()._32 + o.obj.getAbsPos()._42 - $Game._inst.s3d.y, p.x * o.obj.getAbsPos()._13 + p.y * o.obj.getAbsPos()._23 + p.z * o.obj.getAbsPos()._33 + o.obj.getAbsPos()._43 - $Game._inst.s3d.z);
  // getGroundHeight@37209
  var height = getGroundHeight(spos, o.planet);
  // getAbsPos@4870
  height = height - p.getAbsPos(null)._43;
  return height;
}

static function <none>(kind: other, _: Int): hl.types.ArrayBytes_Float {
  // alloc_bytes@14396
  // allocF64@57
  var heights = allocF64(alloc_bytes(0), 0);
  if (kind.0.setup == null) {
  }
  // getSystemPositions@11741
  var positions = kind.0.setup.getSystemPositions(reg1, null, null);
  while (positions.length > 0) {
    if (positions.length <= 0) {
      var f = null;
    }
    f = positions.array[0];
    0++;
    // check@14
    if (hrt.prefab.$Object3D.check(f)) {
    }
    var obj = null;
    if (obj == null) {
      continue;
    }
    // check@14
    if (hrt.prefab.l3d.$Polygon.check(reg20)) {
      var fpoly = reg20;
    }
    fpoly = null;
    if (fpoly != null) {
      // getPolygonBounds@20975
      while (fpoly.getPolygonBounds().length > 0) {
        reg24++;
        if (fpoly.getPolygonBounds().length <= 0) {
          var p = null;
        }
        p = fpoly.getPolygonBounds().array[0];
        // push@166
      }
    }
    // push@166
  }
  return heights;
}

