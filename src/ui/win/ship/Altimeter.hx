// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.Altimeter extends ui.Window {
  var hadOrbit: Bool;
  var hadSkill: Bool;
  var prevOrbit: ent.Planet;
  var metrics: h2d.Flow;
  var leftLadder: ui.win.ship.ScrollBitmap;
  var rightLadder: ui.win.ship.ScrollBitmap;
  var altText: ui.comp.FmtText;
  var pressureCont: h2d.Flow;
  var pressureText: ui.comp.FmtText;
  var leftHorizontalBar: h2d.Bitmap;
  var rightHorizontalBar: h2d.Bitmap;
  var nearbyRadar: ui.win.ship.NearbyResourceRadarWidget;
  static var SCROLL_SCALE: Int;
  static var MINIMIZE_CLASS: <none>;
  static var OUT_OF_ORBIT_TEXT: <none>;
  static var ref: domkit.CompAltimeter;

  static function __constructor__(_: ui.win.ship.Altimeter) {
    // __constructor__@10257
    __constructor__(this);
  }

  function get_ship(): ent.Ship {
    // get_game@8357
    return this.get_game().me.currentShip;
  }

  function init() {
    // init@10236
    this.init();
    this.metrics = null;
    this.leftLadder = null;
    this.rightLadder = null;
    this.altText = null;
    this.pressureCont = null;
    this.pressureText = null;
    this.leftHorizontalBar = null;
    this.rightHorizontalBar = null;
    this.nearbyRadar = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("altimeter", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("altimeter", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "metrics";
    new dynobj@10325()["id"] = "metrics";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.metrics = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "leftLadder";
    new dynobj@10325()["id"] = "leftLadder";
    // createNew@3842
    tmp = createNew("scroll-bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftLadder = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "rightLadder";
    new dynobj@10325()["id"] = "rightLadder";
    // createNew@3842
    tmp = createNew("scroll-bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightLadder = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "altitudeCont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "altLabel"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "altText";
    new dynobj@10325()["id"] = "altText";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.altText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pressureCont";
    new dynobj@10325()["id"] = "pressureCont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pressureCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "pressureLabel"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pressureText";
    new dynobj@10325()["id"] = "pressureText";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pressureText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "leftHorizontalBar";
    new dynobj@10325()["id"] = "leftHorizontalBar";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftHorizontalBar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "rightHorizontalBar";
    new dynobj@10325()["id"] = "rightHorizontalBar";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightHorizontalBar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "leftHorizontalBarStatic"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rightHorizontalBarStatic"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("nearby-resource-radar-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "nearbyRadar"});
    this.nearbyRadar = tmp.obj;
    // loadCache@11798
    // toTexture@7802
    var t = get_loader().loadCache("ui/comps/Backgrounds/heightLadderGradient.png", hxd.res.$Image).toTexture();
    var s = new shaders.utils.AlphaMap2D@11580(t, null);
    s.constModified = true;
    s.useSourceUVs__ = true;
    // addShader@3336
    // addShader@3336
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      if (this.get_game().me.currentShip.planet != null) {
      }
      if (!this.get_game().me.currentShip.planet.<field92>()) {
      }
    }
    this.hadOrbit = null;
    // get_game@8357
    // isUsingSkill@13206
    this.hadSkill = this.get_game().ctrl.isUsingSkill(null, true);
    // toggleClass@3797
    this.dom.toggleClass("show", this.hadOrbit);
  }

  function hasOrbit(): other {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      if (this.get_game().me.currentShip.planet != null) {
      }
      if (!this.get_game().me.currentShip.planet.<field92>()) {
      }
      return false;
    }
    return null;
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // update@13832
    this.nearbyRadar.update(dt);
    // get_game@8357
    if (this.get_game().me.currentShip == null) {
      // removeClass@3796
      this.dom.removeClass("show");
      return;
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      if (this.get_game().me.currentShip.planet != null) {
      }
      if (!this.get_game().me.currentShip.planet.<field92>()) {
      }
    }
    // toggleClass@3797
    this.dom.toggleClass("show", null);
    // get_game@8357
    // isUsingSkill@13206
    var hasSkill = this.get_game().ctrl.isUsingSkill(null, true);
    if (!this.hadSkill) {
    }
    if (hasSkill) {
      // addClass@3794
      this.dom.addClass(ui.win.ship.$Altimeter.MINIMIZE_CLASS);
    } else {
      if (this.hadSkill) {
        if (!hasSkill) {
          // removeClass@3796
          this.dom.removeClass(ui.win.ship.$Altimeter.MINIMIZE_CLASS);
        }
      }
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      if (this.get_game().me.currentShip.planet != null) {
      }
      if (!this.get_game().me.currentShip.planet.<field92>()) {
      }
    }
    this.hadOrbit = null;
    this.hadSkill = hasSkill;
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      if (this.get_game().me.currentShip.planet != null) {
      }
      if (!this.get_game().me.currentShip.planet.<field92>()) {
      }
    }
    var k = if (null) {
      // get_game@8357
      // getAltitude@5502
      var alt = this.get_game().me.currentShip.getAltitude();
      this.leftLadder.scrollShader.uvDelta__.y = -alt / ui.win.ship.$Altimeter.SCROLL_SCALE;
      this.rightLadder.scrollShader.uvDelta__.y = -alt / ui.win.ship.$Altimeter.SCROLL_SCALE;
      // math_floor@619
      // string@388
      // set_text@8414
      // get_game@8357
      -1;
    } else {
      k = 1;
      this.get_game().shipCtrl.pitch;
    };
    var delta = k * 70;
    // getProperties@8284
    this.metrics.getProperties(this.leftHorizontalBar).offsetY = delta;
    // getProperties@8284
    this.metrics.getProperties(this.rightHorizontalBar).offsetY = delta;
    this.rightHorizontalBar.alpha = 1 - k;
    this.leftHorizontalBar.alpha = 1 - k;
    if (delta == 0) {
    }
    // toggleClass@3797
    this.dom.toggleClass("horizon-locked", false);
    // get_game@8357
    // hasWater@7234
    if (this.get_game().me.currentShip.planet.hasWater()) {
      // get_game@8357
      // getPressure@7233
      var pressure = this.get_game().me.currentShip.planet.getPressure(alt);
      // math_floor@619
      // string@388
      // set_text@8414
    }
    // set_text@8414
  }

  function sync(_: h2d.RenderContext) {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      if (this.get_game().me.currentShip.planet != null) {
      }
      if (!this.get_game().me.currentShip.planet.<field92>()) {
      }
    }
    if (null) {
    }
    if (this.alpha != 0) {
    }
    // set_visible@10235
    // sync@8362
    this.sync(ctx);
  }
}

class ui.win.ship.ScrollBitmap extends h2d.Bitmap {
  var scrollShader: h3d.shader.UVDelta;
  var : other;
  static var ref: domkit.CompScrollBitmap;

  static function __constructor__(tile: ui.win.ship.ScrollBitmap, parent: h2d.Tile, _: h2d.Object) {
    // __constructor__@10268
    __constructor__(this, tile, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("scroll-bitmap", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("scroll-bitmap", null);
    }
    this.scrollShader = new h3d.shader.UVDelta@2266(null, null, null, null);
  }

  function get_dx(): Float {
    return this.scrollShader.uvDelta__.x;
  }

  function set_dx(_: Float): Float {
    this.scrollShader.uvDelta__.x = v;
    return v;
  }

  function get_dy(): Float {
    return this.scrollShader.uvDelta__.y;
  }

  function set_dy(_: Float): Float {
    this.scrollShader.uvDelta__.y = v;
    return v;
  }
}

class ui.win.ship.$ScrollBitmap extends hl.Class {
  var ref: domkit.CompScrollBitmap;

  dynamic function __constructor__(parent: h2d.Tile, _: h2d.Object) {
    // __constructor__@10268
    __constructor__(this, tile, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("scroll-bitmap", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("scroll-bitmap", null);
    }
    this.scrollShader = new h3d.shader.UVDelta@2266(null, null, null, null);
  }
}

class ui.win.ship.$Altimeter extends hl.Class {
  var SCROLL_SCALE: Int;
  var MINIMIZE_CLASS: <none>;
  var OUT_OF_ORBIT_TEXT: <none>;
  var ref: domkit.CompAltimeter;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.ScrollBitmap {
  return new ui.win.ship.ScrollBitmap@2265(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

