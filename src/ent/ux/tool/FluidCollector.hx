// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$FluidCollector extends hl.Class {

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    // getPrefab@28504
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
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    new dynobj@10325()["offset"] = new h3d.VectorImpl@664(3, 0, 0.75);
    // playFx@10744
    this.fx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Tools/Water_Aspirator.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // setParameter@6019
    this.fx.setParameter("Fade", 0);
  }
}

class ent.ux.tool.FluidCollector extends ent.ux.ExternalTool {
  var anim: h3d.anim.Animation;
  var fx: gfx.FxHandler;
  var targetFxAlpha: Float;

  static function __constructor__(kind: ent.ux.tool.FluidCollector, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    // getPrefab@28504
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
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    new dynobj@10325()["offset"] = new h3d.VectorImpl@664(3, 0, 0.75);
    // playFx@10744
    this.fx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Tools/Water_Aspirator.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // setParameter@6019
    this.fx.setParameter("Fade", 0);
  }

  function getPrefab(): hrt.prefab.Resource {
    // load@14468
    // toPrefab@11790
    return load(this.inf.visual.model).toPrefab();
  }

  function playEffect(_: <none>) {
    this.anim.frameCount(0);
    this.anim.speed = 1;
    this.anim.pause = false;
  }

  function endEffect() {
    this.anim.speed = -1;
    this.anim.pause = false;
  }

  function update(_: Float) {
    // update@10750
    this.update(dt);
    // getParameter@6020
    var fade = this.fx.getParameter("Fade");
    if (fade != null) {
    }
    if (fade != this.targetFxAlpha) {
      if (fade != this.targetFxAlpha) {
      }
      if (1 > 0) {
      }
    }
    fade = fade + dt - dt;
    // setParameter@6019
    this.fx.setParameter("Fade", fade);
  }

  function toggleFx(_: Bool) {
    if (b) {
    }
    this.targetFxAlpha = 0;
  }
}

