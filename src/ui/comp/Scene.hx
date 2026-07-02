// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Scene extends ui.comp.Element {
  var currentLighting: h3d.scene.Object;
  var scene: h2d.Scene3D;
  var allowMouse: Bool;
  static var ref: domkit.CompScene;

  static function __constructor__(parent: ui.comp.Scene, _: h2d.Object) {
    this.allowMouse = true;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("scene", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("scene", null);
    }
    this.scene = new h2d.Scene3D@2918($Game._inst.sevents, this);
    // create@3841
    this.scene.dom = create("flow", this.scene, {class: "contentScene"});
    var renderer = new gfx.Renderer@10392();
    // set_renderer@3967
    // initSpacecraftGlobals@14517
    renderer.initSpacecraftGlobals();
  }

  function set_allowMouse(_: Bool): Bool {
    if (this.allowMouse == b) {
      return b;
    }
    if (b) {
    }
    // set_events@15689
    this.allowMouse = b;
    return b;
  }

  function get_s2d(): h2d.Scene {
    return this.scene.s2d;
  }

  function get_s3d(): h3d.scene.Scene {
    return this.scene.s3d;
  }

  function set_skyColor(_: other): other {
    if (v == null) {
    }
    this.scene.backgroundColor = v && 16777215;
    return v;
  }

  function setLighting(_: hrt.prefab.Resource) {
    // closure capture
    <construct0>().0 = res;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26426
    // watch@4757
    res.watch((_: other) -> {
      // setLighting@15688
      reg0.1.setLighting(reg0.0);
    });
    var prefab = res.reloadedVersion();
    if (this.currentLighting != null) {
      if (this.currentLighting != null) {
        if (this.currentLighting.parent != null) {
          // removeChild@3915
          this.currentLighting.parent.removeChild(this.currentLighting);
        }
      }
    }
    this.currentLighting = new h3d.scene.Object@653(this.scene.s3d);
    // fromObject3D@14418
    var cloned = prefab.<field23>(fromObject3D(this.currentLighting));
    var render = cloned.<field11>(hrt.prefab.$RenderProps, null, true);
    // applyProps@13140
  }
}

class ui.comp.$Scene extends hl.Class {
  var ref: domkit.CompScene;

  dynamic function __constructor__(_: h2d.Object) {
    this.allowMouse = true;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("scene", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("scene", null);
    }
    this.scene = new h2d.Scene3D@2918($Game._inst.sevents, this);
    // create@3841
    this.scene.dom = create("flow", this.scene, {class: "contentScene"});
    var renderer = new gfx.Renderer@10392();
    // set_renderer@3967
    // initSpacecraftGlobals@14517
    renderer.initSpacecraftGlobals();
  }
}

static function <none>(_: other) {
  // setLighting@15688
  reg0.1.setLighting(reg0.0);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Scene {
  return new ui.comp.Scene@2917(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

