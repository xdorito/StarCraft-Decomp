// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$MultiMaterial extends hl.Class {

  dynamic function __constructor__(mats: h3d.prim.Primitive, parent: hl.types.ArrayObj, _: h3d.scene.Object) {
    if (mats == null) {
    } else {
      if (mats.length <= 0) {
      }
    }
    // __constructor__@4413
    __constructor__(this, prim, mats.array[0], parent);
    if (mats == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.material;
      // <none>@334
    }
    this.materials = mats;
  }
}

class h3d.scene.MultiMaterial extends h3d.scene.Mesh {
  var materials: hl.types.ArrayObj;

  static function __constructor__(prim: h3d.scene.MultiMaterial, mats: h3d.prim.Primitive, parent: hl.types.ArrayObj, _: h3d.scene.Object) {
    if (mats == null) {
    } else {
      if (mats.length <= 0) {
      }
    }
    // __constructor__@4413
    __constructor__(this, prim, mats.array[0], parent);
    if (mats == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.material;
      // <none>@334
    }
    this.materials = mats;
  }

  function getMeshMaterials(): hl.types.ArrayObj {
    // copy@78
    return this.materials.copy();
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var m = if (o == null) {
      new h3d.scene.MultiMaterial@2301(null, this.materials, null);
    } else {
      o;
    };
    // alloc_array@333
    // <none>@334
    m.materials = <none>(alloc_array([missing expr], 0));
    while (this.materials.length > 0) {
      if (this.materials.length <= 0) {
        var mat = null;
      }
      mat = this.materials.array[0];
      0++;
      if (mat == null) {
      }
      // push@64
    }
    // clone@4396
    if (m.materials.length <= 0) {
    }
    m.material = m.materials.array[0];
    return m;
  }

  function emit(_: h3d.scene.RenderContext) {
    // calcScreenRatio@4399
    this.calcScreenRatio(ctx);
    // getLodIndex@4406
    if (this.primitive.<field12>() <= this.getLodIndex()) {
      return;
    }
    while (this.materials.length > 0) {
      var i = 0;
      i++;
      if (this.materials.length <= i) {
        var m = null;
      }
      m = this.materials.array[i];
      if (m != null) {
        while (m.passes != null) {
          if (!m.passes.culled) {
            // emitPass@4033
            ctx.emitPass(m.passes, this).index = i;
          }
        }
      }
    }
  }

  function getMaterialByName(_: <none>): h3d.mat.Material {
    while (this.materials.length > 0) {
      if (this.materials.length <= 0) {
        var m = null;
      }
      m = this.materials.array[0];
      0++;
      if (m != null) {
        if (m.name == name) {
          return m;
        }
      }
    }
    // getMaterialByName@4401
    return this.getMaterialByName(name);
  }

  function getMaterials(recursive: hl.types.ArrayObj, _: other): hl.types.ArrayObj {
    recursive = if (recursive == null) {
      true;
    } else {
      recursive;
    };
    if (a == null) {
      // alloc_array@333
      // <none>@334
      a = <none>(alloc_array([missing expr], 0));
    }
    while (this.materials.length > 0) {
      if (this.materials.length <= 0) {
        var m = null;
      }
      m = this.materials.array[0];
      0++;
      if (m != null) {
        // indexOf@75
        if (0 > a.indexOf(m, null)) {
          // push@64
        }
      }
    }
    if (recursive) {
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var o = null;
        }
        o = this.children.array[0];
        0++;
      }
    }
    return a;
  }

  function draw(_: h3d.scene.RenderContext) {
    if (this.materials.length > 1) {
      // getLodIndex@4406
      this.primitive.<field7>(ctx.drawPass.index, this.getLodIndex());
    }
    this.primitive.<field10>(ctx.engine);
  }
}

