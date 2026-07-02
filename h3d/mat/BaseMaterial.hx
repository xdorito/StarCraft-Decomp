// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$BaseMaterial extends hl.Class {

  dynamic function __constructor__(_: hxsl.Shader) {
    if (shader != null) {
      // addPass@4555
      // addShader@3472
    }
  }
}

class h3d.mat.BaseMaterial extends hxd.impl.AnyProps {
  var passes: h3d.mat.Pass;
  var name: <none>;

  static function __constructor__(shader: h3d.mat.BaseMaterial, _: hxsl.Shader) {
    if (shader != null) {
      // addPass@4555
      // addShader@3472
    }
  }

  function addPass(_: h3d.mat.Pass): h3d.mat.Pass {
    var prev = null;
    var cur = this.passes;
    while (cur != null) {
      prev = cur;
      cur = prev.nextPass;
    }
    if (prev == null) {
      this.passes = p;
    } else {
      prev.nextPass = p;
    }
    p.nextPass = null;
    return p;
  }

  function removePass(_: h3d.mat.Pass): Bool {
    var prev = null;
    var cur = this.passes;
    while (cur != null) {
      if (cur == p) {
        if (prev == null) {
          this.passes = p.nextPass;
        }
        prev.nextPass = p.nextPass;
        p.nextPass = null;
        return true;
      }
      prev = cur;
      cur = prev.nextPass;
    }
    return false;
  }

  function get_mainPass(): h3d.mat.Pass {
    return this.passes;
  }

  function getPasses(): hl.types.ArrayObj {
    var p = this.passes;
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    while (p != null) {
      // push@64
      p = p.nextPass;
    }
    return out;
  }

  function getPass(_: <none>): h3d.mat.Pass {
    var p = this.passes;
    while (p != null) {
      if (p.name == name) {
        return p;
      }
      p = p.nextPass;
    }
    return null;
  }

  function allocPass(inheritMain: <none>, _: other): h3d.mat.Pass {
    if (inheritMain == null) {
    }
    // getPass@4559
    var p = this.getPass(name);
    if (p != null) {
      return p;
    }
    if (true) {
    }
    if (true) {
      if (this.passes != null) {
        // set_batchMode@3493
      }
    }
    // addPass@4555
    return new h3d.mat.Pass@687(name, null, null);
  }

  function clone(_: h3d.mat.BaseMaterial): h3d.mat.BaseMaterial {
    if (m == null) {
      m = new h3d.mat.BaseMaterial@721(null);
    }
    // load@3464
    m.passes.load(this.passes);
    m.name = this.name;
    // set_props@4298
    return m;
  }
}

