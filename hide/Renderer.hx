// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.$MaterialSetup extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    // __constructor__@24706
    __constructor__(this, name);
  }
}

class hide.$Renderer extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@25680
    __constructor__(this);
  }
}

class hide.$ScreenOutline extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.outlineColor__ = new h3d.VectorImpl@664(1, 1, 1);
    // __constructor__@6575
    __constructor__(this);
  }
}

class hide.$PbrRenderer extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.pbr.Environment) {
    // __constructor__@14509
    __constructor__(this, env);
  }
}

class hide.MaterialSetup extends h3d.mat.MaterialSetup {

  static function __constructor__(name: hide.MaterialSetup, _: <none>) {
    // __constructor__@24706
    __constructor__(this, name);
  }

  function createRenderer(): h3d.scene.Renderer {
    return new hide.Renderer@24830();
  }

  function getDefaults(_: <none>): Dynamic {
    if (type == "ui") {
      return {culled: false, kind: "Alpha", lighted: false, shadows: false};
    }
    // getDefaults@24696
    return this.getDefaults(type);
  }
}

class hide.Renderer extends h3d.scene.fwd.Renderer {

  static function __constructor__(_: hide.Renderer) {
    // __constructor__@25680
    __constructor__(this);
  }

  function render() {
    // math_round@16697
    // math_round@16697
    // allocTarget@3741
    var output = allocTarget(this.ctx.textures, "output", math_round(this.ctx.renderResolutionWidth * 1), math_round(this.ctx.renderResolutionHeight * 1), true, null, null);
    // setTarget@4315
    this.setTarget(output, null);
    // clear@2560
    this.ctx.engine.clear(h3d.$Engine.CURRENT.backgroundColor, 1, 0);
    // has@4319
    if (this.has("shadow")) {
      // get@4320
      // renderPass@25626
      this.renderPass(this.shadow, this.get("shadow"), null);
    }
    // has@4319
    if (this.has("depth")) {
      // get@4320
      // renderPass@25626
      this.renderPass(this.depth, this.get("depth"), null);
    }
    // has@4319
    if (this.has("normal")) {
      // get@4320
      // renderPass@25626
      this.renderPass(this.normal, this.get("normal"), null);
    }
    // get@4320
    // renderPass@25626
    this.renderPass(this.defaultPass, this.get("default"), this.frontToBack);
    // get@4320
    // renderPass@25626
    this.renderPass(this.defaultPass, this.get("alpha"), this.backToFront);
    // get@4320
    // renderPass@25626
    this.renderPass(this.defaultPass, this.get("additive"), null);
    // get@4320
    // renderPass@25626
    this.renderPass(this.defaultPass, this.get("overlay"), this.backToFront);
    // get@4320
    // renderPass@25626
    this.renderPass(this.defaultPass, this.get("ui"), this.backToFront);
    // resetTarget@4318
    this.resetTarget();
  }
}

class hide.PbrRenderer extends h3d.scene.pbr.Renderer {

  static function __constructor__(env: hide.PbrRenderer, _: h3d.scene.pbr.Environment) {
    // __constructor__@14509
    __constructor__(this, env);
  }

  function getPassByName(_: <none>): h3d.pass.Output {
    if (name != null) {
      if (name.length == 9) {
        // string_compare@2484
      }
    }
    if (string_compare(name.bytes, "highlight", name.length) != 0) {
      if (name != null) {
        if (name.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(name.bytes, "highlightBack", name.length) != 0) {
    } else {
      return this.defaultPass;
    }
    // getPassByName@14472
    return this.getPassByName(name);
  }

  function getDefaultProps(_: <none>): Dynamic {
    // getDefaultProps@14506
    var props = this.getDefaultProps(kind);
    props.sky = "Background";
    return props;
  }

  function end() {
    if (this.currentStep.constructorIndex == 7) {
      // get@4320
      // renderPass@14476
      this.renderPass(this.defaultPass, this.get("ui"), this.backToFront);
    }
    // end@14493
    this.end();
  }
}

