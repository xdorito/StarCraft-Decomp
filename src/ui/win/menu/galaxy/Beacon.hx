// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$Beacon extends hl.Class {
  var ref: domkit.CompBeacon;

  dynamic function __constructor__(galaxyMap: other, planetObj: ui.win.menu.galaxy.Galaxy, s2d: h3d.scene.Object, parent: h2d.Scene, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    // getScene@3918
    this.s3d = planetObj.getScene();
    this.s2d = s2d;
    this.planetObj = planetObj;
    this.data = data;
    this.galaxyMap = galaxyMap;
    this.tip = null;
    this.title = null;
    this.icon = null;
    this.body = null;
    this.base = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("beacon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("beacon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tip";
    new dynobj@10325()["id"] = "tip";
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tip = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "title"});
    this.title = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = data.beacon;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("beacon-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "icon";
    new dynobj@10325()["id"] = "body";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.body = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "icon";
    new dynobj@10325()["id"] = "base";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.base = tmp.obj;
    // get@532
    // getTile@13707
    var __attrib = ui.$BaseUI.current.getTile($Data.icon.byId.get("BeaconBase").icon);
    // set_src@18779
    set_src(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("src", __attrib);
    // fromColor@8485
    // set_tile@10266
    // set_width@10264
    if (data.discovered != null) {
      if (data.discovered == false) {
        // set_discovered@8704
      }
    }
    if (data.discovered != null) {
    }
    if (data.discovered == false) {
    }
    // set_text@8414
    if (data.worldBeacon != null) {
      if (data.worldBeacon == true) {
        // addClass@3794
        this.dom.addClass("world");
        return;
      }
    }
    // closure capture
    <construct0>().0 = data;
    // closure capture
    <construct0>().1 = galaxyMap;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@19209
    this.tip.onOver = (_: other) -> {
      // addClass@3794
      reg0.2.tip.dom.addClass("over");
      // playSfx@8643
      reg0.2.playSfx("UI_GalaxyMap_PlanetBeacon_Hover");
    };
    // closure capture
    <construct0>().0 = galaxyMap;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@19217
    this.tip.onOut = (_: other) -> {
      // removeClass@3796
      reg0.1.tip.dom.removeClass("over");
      if ($Main.PREFS.keepTips) {
        return;
      }
      // closure : <none>@19218
      // find@3093
      // removeChild@8327
      reg0.0.planetOverlay.removeChild(reg0.0.planetOverlay.find((f: h2d.Object) -> {
        // check@14
        if (ui.win.menu.galaxy.$PlanetInspector.check(f)) {
        }
        return null;
      }));
    };
  }
}

class ui.win.menu.galaxy.Beacon extends ui.comp.Element {
  var data: other;
  var s3d: h3d.scene.Scene;
  var s2d: h2d.Scene;
  var planetObj: h3d.scene.Object;
  var galaxyMap: ui.win.menu.galaxy.Galaxy;
  var tip: ui.comp.Element;
  var title: ui.comp.FmtText;
  var icon: ui.comp.BeaconIcon;
  var body: h2d.Bitmap;
  var base: h2d.Bitmap;
  static var ref: domkit.CompBeacon;

  static function __constructor__(data: ui.win.menu.galaxy.Beacon, galaxyMap: other, planetObj: ui.win.menu.galaxy.Galaxy, s2d: h3d.scene.Object, parent: h2d.Scene, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    // getScene@3918
    this.s3d = planetObj.getScene();
    this.s2d = s2d;
    this.planetObj = planetObj;
    this.data = data;
    this.galaxyMap = galaxyMap;
    this.tip = null;
    this.title = null;
    this.icon = null;
    this.body = null;
    this.base = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("beacon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("beacon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tip";
    new dynobj@10325()["id"] = "tip";
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tip = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "title"});
    this.title = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = data.beacon;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("beacon-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "icon";
    new dynobj@10325()["id"] = "body";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.body = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "icon";
    new dynobj@10325()["id"] = "base";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.base = tmp.obj;
    // get@532
    // getTile@13707
    var __attrib = ui.$BaseUI.current.getTile($Data.icon.byId.get("BeaconBase").icon);
    // set_src@18779
    set_src(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("src", __attrib);
    // fromColor@8485
    // set_tile@10266
    // set_width@10264
    if (data.discovered != null) {
      if (data.discovered == false) {
        // set_discovered@8704
      }
    }
    if (data.discovered != null) {
    }
    if (data.discovered == false) {
    }
    // set_text@8414
    if (data.worldBeacon != null) {
      if (data.worldBeacon == true) {
        // addClass@3794
        this.dom.addClass("world");
        return;
      }
    }
    // closure capture
    <construct0>().0 = data;
    // closure capture
    <construct0>().1 = galaxyMap;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@19209
    this.tip.onOver = (_: other) -> {
      // addClass@3794
      reg0.2.tip.dom.addClass("over");
      // playSfx@8643
      reg0.2.playSfx("UI_GalaxyMap_PlanetBeacon_Hover");
    };
    // closure capture
    <construct0>().0 = galaxyMap;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@19217
    this.tip.onOut = (_: other) -> {
      // removeClass@3796
      reg0.1.tip.dom.removeClass("over");
      if ($Main.PREFS.keepTips) {
        return;
      }
      // closure : <none>@19218
      // find@3093
      // removeChild@8327
      reg0.0.planetOverlay.removeChild(reg0.0.planetOverlay.find((f: h2d.Object) -> {
        // check@14
        if (ui.win.menu.galaxy.$PlanetInspector.check(f)) {
        }
        return null;
      }));
    };
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    var cam = this.s3d.camera;
    // check@14
    if (ent.$Planet.check(this.data.location)) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    var isAsteroid = if (null) {
      true;
    } else {
      false;
    };
    // getAbsPos@3919
    var pAbs = this.planetObj.getAbsPos();
    var pForward.x = pAbs._11;
    var pForward.y = pAbs._12;
    var pForward.z = pAbs._13;
    // math_sqrt@15808
    pForward.x = pForward.x * 1 / math_sqrt(0);
    pForward.y = pForward.y * 1 / math_sqrt(0);
    pForward.z = pForward.z * 1 / math_sqrt(0);
    var pPos.x = 0;
    var pPos.y = 0;
    var pPos.z = 0;
    pPos.x = pAbs._41;
    pPos.y = pAbs._42;
    pPos.z = pAbs._43;
    // getRotationQuat@3952
    var pRot = this.planetObj.getRotationQuat();
    // getBounds@3903
    var pSize = this.planetObj.getBounds(null, null).zMax - this.planetObj.getBounds(null, null).zMin / 2;
    var worldUp.x = 0;
    var worldUp.y = 0;
    var worldUp.z = 1;
    if (!isAsteroid) {
    } else {
      // math_sqrt@15808
    }
    // toMatrix@4363
    var baseWorldPos = new h3d.VectorImpl@664(pPos.x + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).x * pRot.toMatrix(null)._11 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).y * pRot.toMatrix(null)._21 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).z * pRot.toMatrix(null)._31, pPos.y + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).x * pRot.toMatrix(null)._12 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).y * pRot.toMatrix(null)._22 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).z * pRot.toMatrix(null)._32, pPos.z + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).x * pRot.toMatrix(null)._13 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).y * pRot.toMatrix(null)._23 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.position.x - this.data.location.x, this.data.position.y - this.data.location.y, this.data.position.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).z * pRot.toMatrix(null)._33);
    var isBehind = true;
    isBehind = false;
    if (isBehind) {
      if (!isAsteroid) {
      } else {
        // math_sqrt@15808
      }
      var dir = new h3d.VectorImpl@664(this.data.position.x - this.data.location.x * 1 / math_sqrt(0), this.data.position.y - this.data.location.y * 1 / math_sqrt(0), this.data.position.z - this.data.location.z * 1 / math_sqrt(0));
      // toMatrix@4363
      dir = new h3d.VectorImpl@664(dir.x * pRot.toMatrix(null)._11 + dir.y * pRot.toMatrix(null)._21 + dir.z * pRot.toMatrix(null)._31, dir.x * pRot.toMatrix(null)._12 + dir.y * pRot.toMatrix(null)._22 + dir.z * pRot.toMatrix(null)._32, dir.x * pRot.toMatrix(null)._13 + dir.y * pRot.toMatrix(null)._23 + dir.z * pRot.toMatrix(null)._33);
      dir.x = 0;
    } else {
      // math_sqrt@15808
    }
    dir.x = dir.x * 1 / math_sqrt(0);
    dir.y = dir.y * 1 / math_sqrt(0);
    dir.z = dir.z * 1 / math_sqrt(0);
    baseWorldPos = new h3d.VectorImpl@664(pPos.x + dir.x * pSize, pPos.y + dir.y * pSize, pPos.z + dir.z * pSize);
    // worldToScreenPos@19044
    var baseScreenPos = this.worldToScreenPos(baseWorldPos);
    var c.x = this.s2d.width / 2;
    var c.y = this.s2d.height / 2;
    var v.x = baseScreenPos.x - c.x;
    var v.y = baseScreenPos.y - c.y;
    // math_pow@620
    // math_pow@620
    // math_sqrt@15808
    var vLength = math_sqrt(math_pow(v.x, 2) + math_pow(v.y, 2));
    var screenHeightRatio = this.s2d.height / 1080;
    var tipPosScreen = if (this.data.worldBeacon) {
      baseScreenPos;
    } else {
      new h2d.col.PointImpl@447(c.x + v.x / vLength * $Const.BeaconWheelRadius * screenHeightRatio, c.y + v.y / vLength * $Const.BeaconWheelRadius * screenHeightRatio);
    };
    this.tip.posChanged = true;
    this.tip.x = tipPosScreen.x - this.tip.calculatedWidth / 2;
    this.tip.posChanged = true;
    this.tip.y = tipPosScreen.y - this.tip.calculatedHeight / 2;
    this.base.posChanged = true;
    this.base.x = tipPosScreen.x - this.base.width / 2;
    this.base.posChanged = true;
    this.base.y = tipPosScreen.y - this.base.height / 2;
    if (!isBehind) {
    }
    if (!this.data.worldBeacon) {
    }
    // set_visible@3102
    if (this.data.worldBeacon) {
      if (isBehind) {
      }
    }
    if (!isAsteroid) {
    }
    // set_visible@3102
    if (isBehind) {
    }
    if (isAsteroid) {
    }
    this.tip.alpha = 1;
    if (this.tip.visible) {
      if (this.data.forwardPosition != null) {
        if (!isAsteroid) {
        } else {
          // math_sqrt@15808
        }
        // toMatrix@4363
        var forwardWorldPos = new h3d.VectorImpl@664(pPos.x + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).x * pRot.toMatrix(null)._11 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).y * pRot.toMatrix(null)._21 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).z * pRot.toMatrix(null)._31, pPos.y + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).x * pRot.toMatrix(null)._12 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).y * pRot.toMatrix(null)._22 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).z * pRot.toMatrix(null)._32, pPos.z + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).x * pRot.toMatrix(null)._13 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).y * pRot.toMatrix(null)._23 + new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).x * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).y * 1 / math_sqrt(0) * pSize, new h3d.VectorImpl@664(this.data.forwardPosition.x - this.data.location.x, this.data.forwardPosition.y - this.data.location.y, this.data.forwardPosition.z - this.data.location.z).z * 1 / math_sqrt(0) * pSize).z * pRot.toMatrix(null)._33);
        // worldToScreenPos@19044
        var forwardScreenPos = this.worldToScreenPos(forwardWorldPos);
        var diff.x = forwardScreenPos.x - tipPosScreen.x;
        var diff.y = forwardScreenPos.y - tipPosScreen.y;
        // math_atan2@16707
        // math_pow@620
        this.icon.posChanged = true;
        this.icon.rotation = this.icon.rotation + 1 - math_pow(0.7, ctx.elapsedTime * hxd.$Timer.wantedFPS) * math_atan2(diff.y, diff.x) - 1.5707963267948966 - this.icon.rotation;
      }
    }
    var bodyOffset = this.tip.calculatedWidth / 2 + 5;
    var bodyVector = new h3d.VectorImpl@664(tipPosScreen.x - tipPosScreen.x, tipPosScreen.y - tipPosScreen.y, 0);
    // math_sqrt@15808
    bodyVector = new h3d.VectorImpl@664(bodyVector.x - bodyVector.x * 1 / math_sqrt(0), bodyVector.y - bodyVector.y * 1 / math_sqrt(0), bodyVector.z - bodyVector.z * 1 / math_sqrt(0));
    // math_sqrt@15808
    // set_height@10265
    // math_sqrt@15808
    // math_sqrt@15808
    tipPosScreen = new h2d.col.PointImpl@447(tipPosScreen.x - bodyVector.x * 1 / math_sqrt(0) * bodyOffset, tipPosScreen.y - bodyVector.y * 1 / math_sqrt(0) * bodyOffset);
    this.body.posChanged = true;
    this.body.x = tipPosScreen.x + this.body.width / 2;
    this.body.posChanged = true;
    this.body.y = tipPosScreen.y;
    var _this.x = this.tip.x - this.body.x;
    var _this.y = this.tip.y - this.body.y;
    var _this.z = 0 - 0;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    var p.x = tipPosScreen.x;
    var p.y = tipPosScreen.y;
    var p.z = 0;
    // math_sqrt@15808
    bodyVector.x = bodyVector.x * 1 / math_sqrt(0);
    bodyVector.y = bodyVector.y * 1 / math_sqrt(0);
    bodyVector.z = bodyVector.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    // math_acos@16705
    this.body.posChanged = true;
    this.body.rotation = math_acos(bodyVector.x * 1 / math_sqrt(0) * 0 + bodyVector.y * 1 / math_sqrt(0) * -1 + bodyVector.z * 1 / math_sqrt(0) * 0);
    this.body.posChanged = true;
    this.body.rotation = -this.body.rotation - 6.283185307179586;
  }

  function worldToScreenPos(_: h3d.VectorImpl): h2d.col.PointImpl {
    var cam = this.s3d.camera;
    // update@4123
    cam.update();
    // project@4135
    var pt = project(cam, pos.x, pos.y, pos.z, this.s2d.width, this.s2d.height, null, null);
    return new h2d.col.PointImpl@447(pt.x, pt.y);
  }

  function screenToWorldPos(_: h2d.col.PointImpl): h3d.VectorImpl {
    var cam = this.s3d.camera;
    // update@4123
    cam.update();
    // unproject@4121
    return cam.unproject(pos.x / this.s2d.width - 0.5 * 2, -pos.y / this.s2d.height - 0.5 * 2, 0.1);
  }
}

static function <none>(_: other) {
  // addClass@3794
  reg0.2.tip.dom.addClass("over");
  // playSfx@8643
  reg0.2.playSfx("UI_GalaxyMap_PlanetBeacon_Hover");
}

static function <none>(f: h2d.Object): ui.win.menu.galaxy.PlanetInspector {
  // check@14
  if (ui.win.menu.galaxy.$PlanetInspector.check(f)) {
  }
  return null;
}

static function <none>(_: other) {
  // removeClass@3796
  reg0.1.tip.dom.removeClass("over");
  if ($Main.PREFS.keepTips) {
    return;
  }
  // closure : <none>@19218
  // find@3093
  // removeChild@8327
  reg0.0.planetOverlay.removeChild(reg0.0.planetOverlay.find((f: h2d.Object) -> {
    // check@14
    if (ui.win.menu.galaxy.$PlanetInspector.check(f)) {
    }
    return null;
  }));
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.Beacon {
  return new ui.win.menu.galaxy.Beacon@11766(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

