// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$MergeShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.alpha__ = 0;
    this.mipLvl__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

class h3d.pass.$Merge extends hl.Class {

  dynamic function run(tex2: h3d.mat.Texture, t: Float, output: h3d.mat.Texture) {
    var engine = h3d.$Engine.CURRENT;
    if (tex1 != null) {
      if (tex2 != null) {
        if (0 <= t) {
          if (t <= 1) {
          }
        }
      }
    }
    if (output == null) {
      return;
    }
    // get@2568
    var inst = engine.resCache.get(h3d.pass.$Merge);
    if (inst == null) {
      inst = new h3d.pass.Merge@23089();
      // set@2567
      engine.resCache.set(h3d.pass.$Merge, inst);
    }
    // apply@30229
    apply(inst, tex1, tex2, t, output);
  }

  dynamic function __constructor__() {
    // __constructor__@6577
    __constructor__(this, new h3d.pass.MergeShader@23077(), null);
  }
}

class h3d.pass.Merge extends h3d.pass.ScreenFx {

  static function run(tex1: h3d.mat.Texture, tex2: h3d.mat.Texture, t: Float, output: h3d.mat.Texture) {
    var engine = h3d.$Engine.CURRENT;
    if (tex1 != null) {
      if (tex2 != null) {
        if (0 <= t) {
          if (t <= 1) {
          }
        }
      }
    }
    if (output == null) {
      return;
    }
    // get@2568
    var inst = engine.resCache.get(h3d.pass.$Merge);
    if (inst == null) {
      inst = new h3d.pass.Merge@23089();
      // set@2567
      engine.resCache.set(h3d.pass.$Merge, inst);
    }
    // apply@30229
    apply(inst, tex1, tex2, t, output);
  }

  static function __constructor__(_: h3d.pass.Merge) {
    // __constructor__@6577
    __constructor__(this, new h3d.pass.MergeShader@23077(), null);
  }

  function apply(tex2: h3d.mat.Texture, t: h3d.mat.Texture, output: Float, _: h3d.mat.Texture) {
    this.shader.tex1__ = tex1;
    this.shader.tex2__ = tex2;
    this.shader.alpha__ = t;
    var e = h3d.$Engine.CURRENT;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    e.driver.<field47>("ToDTexture merge " + tex1.id + " and " + tex2.id);
    // get_mipLevels@2595
    while (tex1.get_mipLevels() > 0) {
      var i = 0;
      i++;
      this.shader.mipLvl__ = i;
      if (tex1.flags && 2 != 0) {
        // set_slice@2625
        // set_slice@2625
        // pushTarget@2552
        pushTarget(e, output, 0, i, null);
        // render@6564
        this.render();
        // popTarget@2556
        e.popTarget();
        // set_slice@2625
        // set_slice@2625
        // pushTarget@2552
        pushTarget(e, output, 1, reg20, null);
        // render@6564
        this.render();
        // popTarget@2556
        e.popTarget();
        // set_slice@2625
        // set_slice@2625
        // pushTarget@2552
        pushTarget(e, output, 2, reg24, null);
        // render@6564
        this.render();
        // popTarget@2556
        e.popTarget();
        // set_slice@2625
        // set_slice@2625
        // pushTarget@2552
        pushTarget(e, output, 3, reg26, null);
        // render@6564
        this.render();
        // popTarget@2556
        e.popTarget();
        // set_slice@2625
        // set_slice@2625
        // pushTarget@2552
        pushTarget(e, output, 4, reg28, null);
        // render@6564
        this.render();
        // popTarget@2556
        e.popTarget();
        // set_slice@2625
        // set_slice@2625
        // pushTarget@2552
        pushTarget(e, output, 5, reg30, null);
        // render@6564
        this.render();
        // popTarget@2556
        e.popTarget();
        // set_slice@2625
        // set_slice@2625
      }
      // pushTarget@2552
      pushTarget(e, output, reg32, null, null);
      // render@6564
      this.render();
      // popTarget@2556
      e.popTarget();
    }
    e.driver.<field48>();
  }
}

