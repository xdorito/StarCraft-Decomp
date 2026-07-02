// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$Radiator extends hl.Class {

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.wasHeating = false;
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    // getPrefab@28510
    var p = this.getPrefab().reloadedVersion();
    // get@4782
    var model = p.get(hrt.prefab.$Model, null);
    // load@14468
    // toModel@11784
    // loadAnimation@13677
    var a = $Game._inst.cache.loadAnimation(load(model.source).toModel(), null, null);
    a.loop = false;
    a.pause = true;
    this.anim = obj.flags(a);
  }
}

class ent.ux.tool.Radiator extends ent.ux.ExternalTool {
  var anim: h3d.anim.Animation;
  var wasHeating: Bool;

  static function __constructor__(kind: ent.ux.tool.Radiator, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.wasHeating = false;
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    // getPrefab@28510
    var p = this.getPrefab().reloadedVersion();
    // get@4782
    var model = p.get(hrt.prefab.$Model, null);
    // load@14468
    // toModel@11784
    // loadAnimation@13677
    var a = $Game._inst.cache.loadAnimation(load(model.source).toModel(), null, null);
    a.loop = false;
    a.pause = true;
    this.anim = obj.flags(a);
  }

  function getPrefab(): hrt.prefab.Resource {
    // load@14468
    // toPrefab@11790
    return load(this.inf.visual.model).toPrefab();
  }

  function update(_: Float) {
    // update@10750
    this.update(dt);
    // check@14
    var ship = if (ent.$Ship.check(this.unit)) {
      this.unit;
    } else {
      null;
    };
    if (ship != null) {
    }
    if (null != null) {
      // getOverheatProgress@10636
    }
    var heatValue = if (null != null) {
      null;
    } else {
      0;
    };
    var heating = true;
    heating = false;
    if (heating != this.wasHeating) {
      this.wasHeating = heating;
      if (heating) {
        // startEffect@28512
        this.startEffect();
      } else {
        // endEffect@28513
        this.endEffect();
      }
    }
    var emissiveValue = 0;
    emissiveValue = 30;
    emissiveValue = heatValue * 250;
    while (this.obj.children(null, null).length > 0) {
      if (this.obj.children(null, null).length <= 0) {
        var mat = null;
      }
      mat = this.obj.children(null, null).array[0];
      0++;
      if (mat.name != "Gradient_Red") {
        continue;
      }
      // getShader@3478
      if (mat.passes.getShader(h3d.shader.pbr.$PropsTexture) != null) {
        mat.passes.getShader(h3d.shader.pbr.$PropsTexture).emissiveValue__ = emissiveValue;
      }
      // getShader@3478
      if (mat.passes.getShader(h3d.shader.pbr.$PropsValues) != null) {
        mat.passes.getShader(h3d.shader.pbr.$PropsValues).emissiveValue__ = emissiveValue;
      }
    }
  }

  function startEffect() {
    this.anim.frameCount(0);
    this.anim.speed = 1;
    this.anim.pause = false;
  }

  function endEffect() {
    this.anim.speed = -1;
    this.anim.pause = false;
  }
}

