// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.hud.$HudArrow extends hl.Class {
  var ref: domkit.CompHudArrow;

  dynamic function __constructor__(_: h2d.Object) {
    this.selfAlpha = 1;
    this.sideTransitionAlpha = 1;
    this.targetAlpha = 1;
    // __constructor__@8366
    __constructor__(this, parent);
    this.pivot = null;
    this.infos = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hud-arrow", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hud-arrow", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pivot";
    new dynobj@10325()["id"] = "pivot";
    // createNew@3842
    var tmp1 = createNew("object", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pivot = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("object", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "infos"});
    this.infos = tmp3.obj;
  }
}

class ui.comp.hud.$SpaceObjectHud extends hl.Class {
  var ref: domkit.CompSpaceObjectHud;

  dynamic function getHorizonPoint(planetRadius: Float, fromPos: h3d.VectorImpl, toPos: h3d.VectorImpl): h3d.VectorImpl {
    // math_sqrt@15808
    var cosA = planetRadius / math_sqrt(fromPos.x - planetPos.x * fromPos.x - planetPos.x + fromPos.y - planetPos.y * fromPos.y - planetPos.y + fromPos.z - planetPos.z * fromPos.z - planetPos.z);
    // math_sqrt@15808
    var sinA = math_sqrt(1 - cosA * cosA);
    // math_sqrt@15808
    var _this.x = toPos.x - planetPos.x * 1 / math_sqrt(0);
    var _this.y = toPos.y - planetPos.y * 1 / math_sqrt(0);
    var _this.z = toPos.z - planetPos.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    _this.x = fromPos.x - planetPos.x * 1 / math_sqrt(0);
    _this.y = fromPos.y - planetPos.y * 1 / math_sqrt(0);
    _this.z = fromPos.z - planetPos.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    var right.x = _this.y * _this.z - _this.z * _this.y * 1 / math_sqrt(0);
    var right.y = _this.z * _this.x - _this.x * _this.z * 1 / math_sqrt(0);
    var right.z = _this.x * _this.y - _this.y * _this.x * 1 / math_sqrt(0);
    var up.x = _this.y * right.z - _this.z * right.y;
    var up.y = _this.z * right.x - _this.x * right.z;
    var up.z = _this.x * right.y - _this.y * right.x;
    var hPos = new h3d.VectorImpl@664(planetPos.x + _this.x * planetRadius * cosA + up.x * planetRadius * sinA, planetPos.y + _this.y * planetRadius * cosA + up.y * planetRadius * sinA, planetPos.z + _this.z * planetRadius * cosA + up.z * planetRadius * sinA);
    return hPos;
  }

  dynamic function __constructor__(strName: h2d.Tile, obj: <none>, offset: ent.SpaceObject, parent: other, _: h2d.Object) {
    offset = if (offset == null) {
      0;
    } else {
      offset;
    };
    this.stashedCameraRelativeOffset = null;
    this.sideTransitionStickySign = 0;
    this.sideTransition = 1;
    this.stickySign = 0;
    this.showAroundPlanet = false;
    this.checkLineOfSight = true;
    this.showDistance = true;
    this.visibleShip = true;
    this.maxDistance = -1;
    this.minDistance = -1;
    this.discoverable = true;
    this.strName = strName;
    this.obj = obj;
    this.offset = offset;
    // __constructor__@8666
    __constructor__(this, parent);
    this.ico = null;
    this.titleCont = null;
    this.objectName = null;
    this.distance = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-object-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-object-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "ico";
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ico = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "titleCont";
    new dynobj@10325()["id"] = "titleCont";
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.titleCont = tmp2.obj;
    if (strName != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "objectName";
      new dynobj@10325()["id"] = "objectName";
      // createNew@3842
      tmp = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.objectName = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "distance";
    new dynobj@10325()["id"] = "distance";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distance = tmp3.obj;
    // set_tile@10266
    if (iconTile != null) {
    }
    // set_visible@3102
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(getClassName(getClass(obj)).split(".").pop().toLowerCase());
    this.name = strName;
  }

  dynamic function linearstep(max: Float, x: Float): Float {
    return 0;
    return 1;
    return x - min / max - min;
  }

  dynamic function angleBetweenTargetAndHorizon(planetRadius: Float, viewerPos: h3d.VectorImpl, dirToTarget: h3d.VectorImpl): Float {
    // math_sqrt@15808
    var distToCore = math_sqrt(viewerPos.x - planetPos.x * viewerPos.x - planetPos.x + viewerPos.y - planetPos.y * viewerPos.y - planetPos.y + viewerPos.z - planetPos.z * viewerPos.z - planetPos.z);
    var _this.x = planetPos.x - viewerPos.x * 1 / distToCore;
    var _this.y = planetPos.y - viewerPos.y * 1 / distToCore;
    var _this.z = planetPos.z - viewerPos.z * 1 / distToCore;
    var dotCoreTarget = _this.x * dirToTarget.x + _this.y * dirToTarget.y + _this.z * dirToTarget.z;
    // math_acos@16705
    var angleCoreTarget = math_acos(dotCoreTarget);
    // math_asin@16706
    var angleCoreHorizon = math_asin(planetRadius / distToCore);
    return angleCoreTarget - angleCoreHorizon;
  }
}

class ui.comp.hud.$HudArrowDefaultInfo extends hl.Class {
  var ref: domkit.CompHudArrowDefaultInfo;

  dynamic function __constructor__(parent: ui.comp.hud.SpaceObjectHud, _: h2d.Object) {
    this.spHud = spHud;
    var iconTile = spHud.ico.tile;
    var strName = spHud.strName;
    // __constructor__@8366
    __constructor__(this, parent);
    this.titleCont = null;
    this.objectName = null;
    this.distance = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hud-arrow-default-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hud-arrow-default-info", null);
    }
    if (iconTile != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
      // set_src@18779
      set_src(tmp.obj, iconTile);
      // initStyle@3802
      tmp.initStyle("src", iconTile);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "titleCont";
    new dynobj@10325()["id"] = "titleCont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.titleCont = tmp.obj;
    if (strName != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "objectName";
      new dynobj@10325()["id"] = "objectName";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.objectName = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "distance";
    new dynobj@10325()["id"] = "distance";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distance = tmp.obj;
  }
}

class ui.comp.hud.SpaceObjectHud extends ui.comp.Element {
  var discoverable: Bool;
  var minDistance: Float;
  var maxDistance: Float;
  var visibleFPS: Bool;
  var visibleShip: Bool;
  var showDistance: Bool;
  var checkLineOfSight: Bool;
  var showAroundPlanet: Bool;
  var obj: ent.SpaceObject;
  var offset: Float;
  var strName: <none>;
  var hasArrow: Bool;
  var arrow: ui.comp.hud.HudArrow;
  var arrowCont: h2d.Flow;
  var arrowMargin: Float;
  var stickySign: Float;
  var sideTransition: Float;
  var sideTransitionStickySign: Float;
  var stashedCameraRelativeOffset: h3d.VectorImpl;
  var ico: h2d.Bitmap;
  var titleCont: h2d.Flow;
  var objectName: ui.comp.FmtText;
  var distance: ui.comp.FmtText;
  static var ref: domkit.CompSpaceObjectHud;

  static function getHorizonPoint(planetPos: h3d.VectorImpl, planetRadius: Float, fromPos: h3d.VectorImpl, toPos: h3d.VectorImpl): h3d.VectorImpl {
    // math_sqrt@15808
    var cosA = planetRadius / math_sqrt(fromPos.x - planetPos.x * fromPos.x - planetPos.x + fromPos.y - planetPos.y * fromPos.y - planetPos.y + fromPos.z - planetPos.z * fromPos.z - planetPos.z);
    // math_sqrt@15808
    var sinA = math_sqrt(1 - cosA * cosA);
    // math_sqrt@15808
    var _this.x = toPos.x - planetPos.x * 1 / math_sqrt(0);
    var _this.y = toPos.y - planetPos.y * 1 / math_sqrt(0);
    var _this.z = toPos.z - planetPos.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    _this.x = fromPos.x - planetPos.x * 1 / math_sqrt(0);
    _this.y = fromPos.y - planetPos.y * 1 / math_sqrt(0);
    _this.z = fromPos.z - planetPos.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    var right.x = _this.y * _this.z - _this.z * _this.y * 1 / math_sqrt(0);
    var right.y = _this.z * _this.x - _this.x * _this.z * 1 / math_sqrt(0);
    var right.z = _this.x * _this.y - _this.y * _this.x * 1 / math_sqrt(0);
    var up.x = _this.y * right.z - _this.z * right.y;
    var up.y = _this.z * right.x - _this.x * right.z;
    var up.z = _this.x * right.y - _this.y * right.x;
    var hPos = new h3d.VectorImpl@664(planetPos.x + _this.x * planetRadius * cosA + up.x * planetRadius * sinA, planetPos.y + _this.y * planetRadius * cosA + up.y * planetRadius * sinA, planetPos.z + _this.z * planetRadius * cosA + up.z * planetRadius * sinA);
    return hPos;
  }

  static function __constructor__(iconTile: ui.comp.hud.SpaceObjectHud, strName: h2d.Tile, obj: <none>, offset: ent.SpaceObject, parent: other, _: h2d.Object) {
    offset = if (offset == null) {
      0;
    } else {
      offset;
    };
    this.stashedCameraRelativeOffset = null;
    this.sideTransitionStickySign = 0;
    this.sideTransition = 1;
    this.stickySign = 0;
    this.showAroundPlanet = false;
    this.checkLineOfSight = true;
    this.showDistance = true;
    this.visibleShip = true;
    this.maxDistance = -1;
    this.minDistance = -1;
    this.discoverable = true;
    this.strName = strName;
    this.obj = obj;
    this.offset = offset;
    // __constructor__@8666
    __constructor__(this, parent);
    this.ico = null;
    this.titleCont = null;
    this.objectName = null;
    this.distance = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-object-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-object-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "ico";
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ico = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "titleCont";
    new dynobj@10325()["id"] = "titleCont";
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.titleCont = tmp2.obj;
    if (strName != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "objectName";
      new dynobj@10325()["id"] = "objectName";
      // createNew@3842
      tmp = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.objectName = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "distance";
    new dynobj@10325()["id"] = "distance";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distance = tmp3.obj;
    // set_tile@10266
    if (iconTile != null) {
    }
    // set_visible@3102
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(getClassName(getClass(obj)).split(".").pop().toLowerCase());
    this.name = strName;
  }

  static function linearstep(min: Float, max: Float, x: Float): Float {
    return 0;
    return 1;
    return x - min / max - min;
  }

  static function angleBetweenTargetAndHorizon(planetPos: h3d.VectorImpl, planetRadius: Float, viewerPos: h3d.VectorImpl, dirToTarget: h3d.VectorImpl): Float {
    // math_sqrt@15808
    var distToCore = math_sqrt(viewerPos.x - planetPos.x * viewerPos.x - planetPos.x + viewerPos.y - planetPos.y * viewerPos.y - planetPos.y + viewerPos.z - planetPos.z * viewerPos.z - planetPos.z);
    var _this.x = planetPos.x - viewerPos.x * 1 / distToCore;
    var _this.y = planetPos.y - viewerPos.y * 1 / distToCore;
    var _this.z = planetPos.z - viewerPos.z * 1 / distToCore;
    var dotCoreTarget = _this.x * dirToTarget.x + _this.y * dirToTarget.y + _this.z * dirToTarget.z;
    // math_acos@16705
    var angleCoreTarget = math_acos(dotCoreTarget);
    // math_asin@16706
    var angleCoreHorizon = math_asin(planetRadius / distToCore);
    return angleCoreTarget - angleCoreHorizon;
  }

  function appendTitle(_: h2d.Object) {
    // addChild@3103
    this.titleCont.addChild(e);
  }

  function enableArrow() {
    this.hasArrow = true;
    if (this.arrow != null) {
      return;
    }
    // getScene@3101
    if (this.getScene() == null) {
      return;
    }
    this.arrow = new ui.comp.hud.HudArrow@12248(null);
    // set@19706
    this.arrow.set(this);
    if (this.arrowCont != null) {
    } else {
      // get_game@8357
    }
    this.arrowCont = this.get_game().ui.rootArrows;
    // addChild@3103
    this.arrowCont.addChild(this.arrow);
    // getProperties@8284
    // set_isAbsolute@11079
  }

  function removeArrow() {
    this.hasArrow = false;
    if (this.arrow == null) {
      return;
    }
    if (this.arrow != null) {
      if (this.arrow.parent != null) {
        this.arrow.parent.visible(this.arrow);
      }
    }
    this.arrow = null;
    this.arrowCont = null;
  }

  function onAdd() {
    // onAdd@3107
    this.onAdd();
    if (this.hasArrow) {
      if (this.arrow == null) {
        // enableArrow@19693
        this.enableArrow();
      }
    }
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    // removeArrow@19694
    this.removeArrow();
  }

  function checkVisibility(): Bool {
    // get_game@8357
    // usingElevator@13231
    if (this.get_game().persoCtrl.usingElevator()) {
      return false;
    }
    // get_game@8357
    var ship = this.get_game().me.currentShip;
    if (ship != null) {
      // isOuterSpace@9112
      if (ship.isOuterSpace(null)) {
        // check@14
        if (ent.$System.check(this.obj)) {
        }
        if (null != null) {
          return true;
        }
        // check@14
        if (ent.$Ship.check(this.obj)) {
        }
        if (null == null) {
          return false;
        }
      }
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    // rawDistance@5420
    var rawDist = this.obj.rawDistance(this.get_game().me.persona);
    var dist = rawDist - this.offset;
    var minDist = if (this.minDistance != -1) {
      this.minDistance;
    } else {
      if (ship == null) {
        0.01;
      } else {
        0.1;
      };
    };
    if (this.maxDistance != -1) {
    }
    var validDistToObject = true;
    validDistToObject = false;
    if (validDistToObject) {
      if (this.obj != this.obj.<field45>()) {
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
        }
        // rawDistance@5420
      }
    }
    if (!false) {
    }
    var visible = if (!$Main.PREFS.hudsVisible) {
      false;
    } else {
      true;
    };
    if (ship == null) {
      if (!this.visibleFPS) {
        visible = false;
      }
    } else {
      if (!this.visibleShip) {
        visible = false;
      }
      if (visible) {
        if (this.checkLineOfSight) {
          if (this.showAroundPlanet) {
            if (this.obj.planet != null) {
              // hasLineOfSight@9008
              if (!ship.hasLineOfSight(this.obj, this.obj.planet)) {
                visible = false;
              }
            }
          } else {
            // hasLineOfSight@9008
            if (!ship.hasLineOfSight(this.obj, null)) {
              visible = false;
            }
          }
        }
      }
    }
    return visible;
  }

  function getArrowInfos(): h2d.Object {
    return new ui.comp.hud.HudArrowDefaultInfo@12253(this, null);
  }

  function updateArrow(objSystemPosOverride: Float, _: h3d.VectorImpl) {
    if (this.arrow == null) {
      return;
    }
    var pos = if (objSystemPosOverride != null) {
      // get_game@8357
      new h3d.VectorImpl@664(objSystemPosOverride.x + this.get_game().s3d.x, objSystemPosOverride.y + this.get_game().s3d.y, objSystemPosOverride.z + this.get_game().s3d.z);
    } else {
      // isOfType@387
      if (isOfType(this.obj, ent.$System)) {
        // getAbsPos@3919
        new h3d.VectorImpl@664(0, 0, 0).x = this.obj.obj.getAbsPos()._41;
        new h3d.VectorImpl@664(0, 0, 0).y = this.obj.obj.getAbsPos()._42;
        new h3d.VectorImpl@664(0, 0, 0).z = this.obj.obj.getAbsPos()._43;
        new h3d.VectorImpl@664(0, 0, 0);
      } else {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        new h3d.VectorImpl@664(this.obj.x + get_value(st.$State.CURRENT_MODE).0.s3d.x, this.obj.y + get_value(st.$State.CURRENT_MODE).0.s3d.y, this.obj.z + get_value(st.$State.CURRENT_MODE).0.s3d.z);
      };
    };
    // get_game@8357
    var camera = this.get_game().s3d.camera;
    // hasPoint@4207
    // set_visible@3102
    if (!this.arrow.visible) {
      return;
    }
    // get_innerWidth@8308
    var width = this.arrowCont.get_innerWidth();
    // get_innerHeight@8309
    var height = this.arrowCont.get_innerHeight();
    var bounds = new h2d.col.Bounds@598();
    bounds.xMin = this.arrowCont.paddingLeft;
    bounds.yMin = this.arrowCont.paddingTop;
    bounds.xMax = bounds.xMin + width;
    bounds.yMax = bounds.yMin + height;
    // math_sqrt@15808
    var _this.x = camera.target.x - camera.pos.x * 1 / math_sqrt(0);
    var _this.y = camera.target.y - camera.pos.y * 1 / math_sqrt(0);
    var _this.z = camera.target.z - camera.pos.z * 1 / math_sqrt(0);
    // project@4135
    var proj = project(camera, pos.x, pos.y, pos.z, width, height, null, null);
    // math_sqrt@15808
    var dp = _this.x * pos.x - camera.pos.x * 1 / math_sqrt(0) + _this.y * pos.y - camera.pos.y * 1 / math_sqrt(0) + _this.z * pos.z - camera.pos.z * 1 / math_sqrt(0);
    var flip = true;
    flip = false;
    if (flip) {
    }
    proj.x = proj.x;
    if (flip) {
    }
    proj.y = proj.y;
    var center.x = width / 2;
    var center.y = height / 2;
    _this.x = center.x - proj.x;
    _this.y = center.y - proj.y;
    // math_sqrt@15808
    var arrowDir = new h2d.col.PointImpl@447(_this.x * 1 / math_sqrt(0), _this.y * 1 / math_sqrt(0));
    this.stickySign = 0;
    this.sideTransition = 1;
    this.arrow.sideTransitionAlpha = 1;
    var stickyAreaWidthRatio = 0.1;
    var xBias = 0.15;
    var ySquish = 0.2;
    var sideTransitionSpeed = 4;
    var xSign = -1;
    xSign = 1;
    if (this.stickySign == 0) {
      this.stickySign = xSign;
    } else {
      xSign = this.stickySign;
      if (this.stickySign != xSign) {
        this.sideTransition = -1;
        this.sideTransitionStickySign = this.stickySign;
      }
      this.stickySign = xSign;
    }
    xSign = this.sideTransitionStickySign;
    this.sideTransition = this.sideTransition + dt * sideTransitionSpeed;
    this.sideTransition = 1;
    this.arrow.sideTransitionAlpha = this.sideTransition;
    var fac = -dp;
    _this.x = reg79 + fac * xSign * width * xBias - reg79;
    _this.y = _this.y * 1 + fac * ySquish - 1;
    // math_sqrt@15808
    arrowDir = new h2d.col.PointImpl@447(_this.x * 1 / math_sqrt(0), _this.y * 1 / math_sqrt(0));
    var ray = new h2d.col.Ray@4009();
    ray.px = center.x;
    ray.py = center.y;
    ray.lx = _this.x;
    ray.ly = _this.y;
    // normalize@19718
    ray.normalize();
    // rayIntersection@3681
    var d = bounds.rayIntersection(ray);
    var p.x = center.x + arrowDir.x * d;
    var p.y = center.y + arrowDir.y * d;
    this.arrow.posChanged = true;
    this.arrow.x = p.x;
    this.arrow.posChanged = true;
    this.arrow.y = p.y;
    // math_atan2@16707
    this.arrow.pivot.posChanged = true;
    this.arrow.pivot.rotation = math_atan2(-arrowDir.y, -arrowDir.x);
    // getSize@3090
    // math_cos@16700
    // math_cos@16700
    this.arrow.infos.posChanged = true;
    this.arrow.infos.x = -math_cos(math_atan2(-arrowDir.y, -arrowDir.x)) * this.arrow.infos.getSize(null).xMax - this.arrow.infos.getSize(null).xMin * 0.5 - this.arrow.infos.getSize(null).xMax - this.arrow.infos.getSize(null).xMin * 0.5 - math_cos(math_atan2(-arrowDir.y, -arrowDir.x)) * this.arrow.infoMargin;
    // math_sin@16701
    // math_sin@16701
    this.arrow.infos.posChanged = true;
    this.arrow.infos.y = -math_sin(math_atan2(-arrowDir.y, -arrowDir.x)) * this.arrow.infos.getSize(null).yMax - this.arrow.infos.getSize(null).yMin * 0.5 - this.arrow.infos.getSize(null).yMax - this.arrow.infos.getSize(null).yMin * 0.5 - math_sin(math_atan2(-arrowDir.y, -arrowDir.x)) * this.arrow.infoMargin;
  }

  function hasDiscovered(): Bool {
    // get_game@8357
    // isDiscovered@11312
    return this.get_game().me.progress.isDiscovered(this.obj);
  }

  function hasMissionTarget(): Bool {
    // get_game@8357
    // getCurrentTargets@12883
    while (this.get_game().state.missionManager.getCurrentTargets().length > 0) {
      if (this.get_game().state.missionManager.getCurrentTargets().length <= 0) {
        var m = null;
      }
      m = this.get_game().state.missionManager.getCurrentTargets().array[0];
      0++;
      if (m.target != this.obj) {
      }
      if (m.target.planet == this.obj) {
        return true;
      }
    }
    return false;
  }

  function isUnreachable(): Bool {
    // isOfType@387
    if (isOfType(this.obj, ent.$System)) {
      // get_game@8357
      // checkSystemTravelTo@11040
    }
    if (checkSystemTravelTo(this.get_game().me, this.obj) != null) {
    }
    return false;
  }

  function sync(_: h2d.RenderContext) {
    // check@14
    var hud = if (ui.comp.$Hud.check(this.parent)) {
      this.parent;
    } else {
      null;
    };
    var visible = this.checkVisibility();
    var alphaByOrbitHorizon = 1;
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // get_game@8357
      var ship = this.get_game().me.currentShip;
      if (ship.planet != null) {
        var planet = ship.planet;
        if (!planet.<field92>()) {
          // getSize@7218
          var td = planet.getSize() * 2;
          // getSize@7218
          if (ship.cinematicSystem != null) {
          }
          if (this.obj.<field45>() != ship.currentSystem) {
            if (ship.cinematicSystem != null) {
            }
            if (ship.cinematicSystem != null) {
            }
            if (ship.cinematicSystem != null) {
            }
          }
        } else {
          // math_sqrt@15808
        }
        // angleBetweenTargetAndHorizon@19688
        var tRad = angleBetweenTargetAndHorizon(new h3d.VectorImpl@664(planet.x, planet.y, planet.z), planet.getSize(), new h3d.VectorImpl@664(ship.x, ship.y, ship.z), new h3d.VectorImpl@664(this.obj.<field45>().x - ship.currentSystem.x - ship.x * 1 / math_sqrt(0), this.obj.<field45>().y - ship.currentSystem.y - ship.y * 1 / math_sqrt(0), this.obj.<field45>().z - ship.currentSystem.z - ship.z * 1 / math_sqrt(0)));
        var tDeg = tRad * 180 / 3.141592653589793;
        var lowAngle = $Const.DistantHudHorizonLowAngle;
        var highAngle = $Const.DistantHudHorizonHighAngle;
        // linearstep@19689
        alphaByOrbitHorizon = linearstep(lowAngle, highAngle, tDeg);
      }
    }
    var horizonPos = null;
    if (visible) {
      if (this.showAroundPlanet) {
        // get_game@8357
        var s3d = this.get_game().s3d;
        var mePos = new h3d.VectorImpl@664(s3d.camera.pos.x - s3d.x, s3d.camera.pos.y - s3d.y, s3d.camera.pos.z - s3d.z);
        var toPos = new h3d.VectorImpl@664(this.obj.x, this.obj.y, this.obj.z);
        new h3d.col.Ray@1406().px = toPos.x;
        new h3d.col.Ray@1406().py = toPos.y;
        new h3d.col.Ray@1406().pz = toPos.z;
        new h3d.col.Ray@1406().lx = mePos.x - toPos.x;
        new h3d.col.Ray@1406().ly = mePos.y - toPos.y;
        new h3d.col.Ray@1406().lz = mePos.z - toPos.z;
        // normalize@7425
        new h3d.col.Ray@1406().normalize();
        var ray = new h3d.col.Ray@1406();
        var occludingPlanet = this.obj.planet;
        if (occludingPlanet != null) {
          // getSize@7218
        } else {
          // math_sqrt@15808
        }
        if (0 > -ray.px - occludingPlanet.x * ray.lx + ray.py - occludingPlanet.y * ray.ly + ray.pz - occludingPlanet.z * ray.lz - math_sqrt(ray.px - occludingPlanet.x * ray.lx + ray.py - occludingPlanet.y * ray.ly + ray.pz - occludingPlanet.z * ray.lz * ray.px - occludingPlanet.x * ray.lx + ray.py - occludingPlanet.y * ray.ly + ray.pz - occludingPlanet.z * ray.lz - ray.px - occludingPlanet.x * ray.px - occludingPlanet.x + ray.py - occludingPlanet.y * ray.py - occludingPlanet.y + ray.pz - occludingPlanet.z * ray.pz - occludingPlanet.z - occludingPlanet.getSize() * occludingPlanet.getSize())) {
          occludingPlanet = null;
        }
      } else {
        var sys = this.obj.<field45>();
        var minD = 1000000000000000000000000000000;
        // math_sqrt@15808
        var maxD = math_sqrt(mePos.x - toPos.x * mePos.x - toPos.x + mePos.y - toPos.y * mePos.y - toPos.y + mePos.z - toPos.z * mePos.z - toPos.z);
        if (sys.planets == null) {
        }
        while (sys.planets.array.length > 0) {
          reg72++;
          if (sys.planets.array.length <= 0) {
            var pla = null;
          }
          pla = sys.planets.array.array[0];
          var plaPos.x = pla.x;
          var plaPos.y = pla.y;
          var plaPos.z = pla.z;
          var sp = new h3d.col.Sphere@953(plaPos.x, plaPos.y, plaPos.z, 0);
          sp = new h3d.col.Sphere@953(ray, true);
          if (occludingPlanet != null) {
          }
          occludingPlanet = pla;
          minD = reg58;
        }
      }
      if (occludingPlanet != null) {
        if (hud.cameraRelative) {
          if (this.stashedCameraRelativeOffset != null) {
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Dynamic cameraRelative HUD doesn't work with showAroundPlanet");
            if (null != null) {
            }
            if (null != null) {
            }
            // toString@14286
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 102;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace(toString(callStack()));
            shiro.online.$Log.maxErrorCount = 10;
            if (null == null) {
            }
            // fillExtra@14389
            fillExtra(new dynobj@10325());
            // aggregate@14390
            aggregate("stats.errors.sum", 1);
            // logError@14303
            logError("spacecraft", getVersion(), "Dynamic cameraRelative HUD doesn't work with showAroundPlanet", false, new dynobj@10325(), null, null);
          }
          this.stashedCameraRelativeOffset = new h3d.VectorImpl@664(hud.offsetX, hud.offsetY, hud.offsetZ);
          hud.cameraRelative = false;
        }
        // getSize@7218
        // getHorizonPoint@19690
        var hpos = getHorizonPoint(new h3d.VectorImpl@664(occludingPlanet.x, occludingPlanet.y, occludingPlanet.z), occludingPlanet.getSize(), mePos, toPos);
        var hposScene.x = hpos.x + s3d.x;
        var hposScene.y = hpos.y + s3d.y;
        var hposScene.z = hpos.z + s3d.z;
        // getAbsPos@3919
        var rposScene.x = hposScene.x - hud.follow.getAbsPos()._41;
        var rposScene.y = hposScene.y - hud.follow.getAbsPos()._42;
        var rposScene.z = hposScene.z - hud.follow.getAbsPos()._43;
        hud.offsetX = rposScene.x;
        hud.offsetY = rposScene.y;
        hud.offsetZ = rposScene.z;
        horizonPos = hpos;
      } else {
        if (this.stashedCameraRelativeOffset != null) {
          hud.offsetX = this.stashedCameraRelativeOffset.x;
          hud.offsetY = this.stashedCameraRelativeOffset.y;
          hud.offsetZ = this.stashedCameraRelativeOffset.z;
          hud.cameraRelative = true;
          this.stashedCameraRelativeOffset = null;
        } else {
          if (!hud.cameraRelative) {
            hud.offsetX = 0;
            hud.offsetY = 0;
            hud.offsetZ = 0;
          }
        }
      }
    }
    if (visible) {
    }
    hud.alphaTarget = 0;
    // updateArrow@19699
    this.updateArrow(ctx.elapsedTime, horizonPos);
    if (this.showDistance) {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      // rawDistance@5420
      var dist = $Const.DISTANCE_TO_NANOPARSEC * this.obj.rawDistance(this.get_game().me.persona) - this.offset;
      // isOfType@387
      if (isOfType(this.obj, ent.$Unit)) {
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
          // get_game@8357
          // getEngageDist@8889
        }
        dist = dist - this.get_game().me.currentShip.getEngageDist() * $Const.DISTANCE_TO_NANOPARSEC;
      }
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      // isOfType@387
      if (isOfType(this.get_game().me.persona, ent.$Persona)) {
        dist = dist / $Const.DISTANCE_TO_NANOPARSEC;
        // math_ceil@621
        // set_text@8414
      } else {
        // fmtDistance@514
        // set_text@8414
      }
    }
    // set_visible@3102
    // set_visible@3102
    if (this.discoverable) {
      if (!this.hasDiscovered()) {
        // hasMissionTarget@19701
        if (!this.hasMissionTarget()) {
        }
      }
    }
    var discovered = if (!$Main.PREFS.hudsVisible) {
      false;
    } else {
      true;
    };
    if (this.objectName != null) {
      if (discovered) {
      } else {
        // isOfType@387
        if (isOfType(this.obj, ent.$System)) {
          // getIdentifier@5549
        }
      }
      // set_text@8414
    }
    // toggleClass@3797
    this.dom.toggleClass("undiscovered", !discovered);
    // isUnreachable@19702
    // toggleClass@3797
    this.dom.toggleClass("unreachable", this.isUnreachable());
    // isOfType@387
    if (!isOfType(this.obj, ent.$System)) {
      // isOfType@387
    }
    if (isOfType(this.obj, ent.b.$PathwayPoint)) {
      // get_game@8357
      var over = if (this.get_game().ctrl.currentOverEntity == this.obj) {
        true;
      } else {
        false;
      };
      // toggleClass@3797
      this.dom.toggleClass("ftl-over", over);
    }
    // sync@8661
    this.sync(ctx);
  }
}

class ui.comp.hud.HudArrow extends ui.comp.BaseElement {
  var infoMargin: Float;
  var targetAlpha: Float;
  var sideTransitionAlpha: Float;
  var selfAlpha: Float;
  var spHud: ui.comp.hud.SpaceObjectHud;
  var pivot: h2d.Object;
  var infos: h2d.Object;
  static var ref: domkit.CompHudArrow;

  static function __constructor__(parent: ui.comp.hud.HudArrow, _: h2d.Object) {
    this.selfAlpha = 1;
    this.sideTransitionAlpha = 1;
    this.targetAlpha = 1;
    // __constructor__@8366
    __constructor__(this, parent);
    this.pivot = null;
    this.infos = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hud-arrow", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hud-arrow", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pivot";
    new dynobj@10325()["id"] = "pivot";
    // createNew@3842
    var tmp1 = createNew("object", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pivot = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("object", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "infos"});
    this.infos = tmp3.obj;
  }

  function get_arrowRotation(): Float {
    return this.pivot.rotation;
  }

  function set_arrowRotation(_: Float): Float {
    this.pivot.posChanged = true;
    this.pivot.rotation = v;
    // getSize@3090
    var infoSize = this.infos.getSize(null);
    // math_cos@16700
    // math_cos@16700
    this.infos.posChanged = true;
    this.infos.x = -math_cos(v) * infoSize.xMax - infoSize.xMin * 0.5 - infoSize.xMax - infoSize.xMin * 0.5 - math_cos(v) * this.infoMargin;
    // math_sin@16701
    // math_sin@16701
    this.infos.posChanged = true;
    this.infos.y = -math_sin(v) * infoSize.yMax - infoSize.yMin * 0.5 - infoSize.yMax - infoSize.yMin * 0.5 - math_sin(v) * this.infoMargin;
    return this.pivot.rotation;
  }

  function set(_: ui.comp.hud.SpaceObjectHud) {
    this.infos.blendMode();
    var info = elt.colWidth();
    if (info != null) {
      this.infos.x(info);
    }
    this.spHud = elt;
  }

  function sync(_: h2d.RenderContext) {
    // check@14
    var hud = if (ui.comp.$Hud.check(this.spHud.parent)) {
      this.spHud.parent;
    } else {
      null;
    };
    var dt = ctx.elapsedTime;
    this.selfAlpha = this.selfAlpha + dt * ui.comp.$Hud.FADE_IN_SPEED;
    this.selfAlpha = this.selfAlpha - dt * ui.comp.$Hud.FADE_OUT_SPEED;
    this.alpha = this.selfAlpha * hud.alpha * this.sideTransitionAlpha;
    // sync@8362
    this.sync(ctx);
  }
}

class ui.comp.hud.HudArrowDefaultInfo extends ui.comp.BaseElement {
  var spHud: ui.comp.hud.SpaceObjectHud;
  var titleCont: h2d.Flow;
  var objectName: ui.comp.FmtText;
  var distance: ui.comp.FmtText;
  static var ref: domkit.CompHudArrowDefaultInfo;

  static function __constructor__(spHud: ui.comp.hud.HudArrowDefaultInfo, parent: ui.comp.hud.SpaceObjectHud, _: h2d.Object) {
    this.spHud = spHud;
    var iconTile = spHud.ico.tile;
    var strName = spHud.strName;
    // __constructor__@8366
    __constructor__(this, parent);
    this.titleCont = null;
    this.objectName = null;
    this.distance = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hud-arrow-default-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hud-arrow-default-info", null);
    }
    if (iconTile != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
      // set_src@18779
      set_src(tmp.obj, iconTile);
      // initStyle@3802
      tmp.initStyle("src", iconTile);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "titleCont";
    new dynobj@10325()["id"] = "titleCont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.titleCont = tmp.obj;
    if (strName != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "objectName";
      new dynobj@10325()["id"] = "objectName";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.objectName = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "distance";
    new dynobj@10325()["id"] = "distance";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distance = tmp.obj;
  }

  function sync(_: h2d.RenderContext) {
    // set_visible@3102
    if (this.distance.visible) {
      // set_text@8414
    }
    if (this.objectName != null) {
      if (this.spHud.objectName != null) {
      }
      // set_text@8414
    }
    // sync@8362
    this.sync(ctx);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.SpaceObjectHud {
  return new ui.comp.hud.SpaceObjectHud@12247(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.hud.SpaceObjectHud, v: Bool) {
  o.visibleFPS = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.hud.SpaceObjectHud, v: Bool) {
  o.visibleShip = v;
}

static function <none>(o: ui.comp.hud.SpaceObjectHud, v: Bool) {
  o.showDistance = v;
}

static function <none>(o: ui.comp.hud.SpaceObjectHud, v: Bool) {
  o.checkLineOfSight = v;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.HudArrow {
  return new ui.comp.hud.HudArrow@12248(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.HudArrowDefaultInfo {
  return new ui.comp.hud.HudArrowDefaultInfo@12253(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

