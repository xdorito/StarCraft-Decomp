// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass._CubeCopy.$CubeCopyShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.mat__ = new h3d.MatrixImpl@649();
    // __constructor__@6575
    __constructor__(this);
  }
}

class h3d.pass.$CubeCopy extends hl.Class {

  dynamic function run(to: h3d.mat.Texture, blend: other, mip: other) {
    mip = if (mip == null) {
      0;
    } else {
      mip;
    };
    var engine = h3d.$Engine.CURRENT;
    if (to != null) {
      if (from != null) {
        if (blend != null) {
        }
        if (blend == [unknown enum variant]) {
          if (mip == 0) {
            if (engine.driver.<field46>(from, to)) {
              return;
            }
          }
        }
      }
    }
    // get@2568
    var inst = engine.resCache.get(h3d.pass.$CubeCopy);
    if (inst == null) {
      inst = new h3d.pass.CubeCopy@23058();
      // set@2567
      engine.resCache.set(h3d.pass.$CubeCopy, inst);
    }
    // apply@30202
    apply(inst, from, to, blend, mip);
  }

  dynamic function __constructor__() {
    // alloc_array@333
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[0] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[1] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[2] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[3] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[4] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[5] = L(allocF64(alloc_bytes(96), 12));
    // <none>@334
    this.cubeDir = <none>(alloc_array([missing expr], 6));
    // __constructor__@6577
    __constructor__(this, new h3d.pass._CubeCopy.CubeCopyShader@23048(), null);
  }
}

class h3d.pass.CubeCopy extends h3d.pass.ScreenFx {
  var cubeDir: hl.types.ArrayObj;

  static function run(from: h3d.mat.Texture, to: h3d.mat.Texture, blend: other, mip: other) {
    mip = if (mip == null) {
      0;
    } else {
      mip;
    };
    var engine = h3d.$Engine.CURRENT;
    if (to != null) {
      if (from != null) {
        if (blend != null) {
        }
        if (blend == [unknown enum variant]) {
          if (mip == 0) {
            if (engine.driver.<field46>(from, to)) {
              return;
            }
          }
        }
      }
    }
    // get@2568
    var inst = engine.resCache.get(h3d.pass.$CubeCopy);
    if (inst == null) {
      inst = new h3d.pass.CubeCopy@23058();
      // set@2567
      engine.resCache.set(h3d.pass.$CubeCopy, inst);
    }
    // apply@30202
    apply(inst, from, to, blend, mip);
  }

  static function __constructor__(_: h3d.pass.CubeCopy) {
    // alloc_array@333
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[0] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[1] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[2] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[3] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[4] = L(allocF64(alloc_bytes(96), 12));
    // alloc_bytes@14396
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    alloc_bytes(96)[0 << 3] = -1;
    0++;
    alloc_bytes(96)[0 << 3] = 0;
    0++;
    // allocF64@57
    // L@26658
    alloc_array([missing expr], 6)[5] = L(allocF64(alloc_bytes(96), 12));
    // <none>@334
    this.cubeDir = <none>(alloc_array([missing expr], 6));
    // __constructor__@6577
    __constructor__(this, new h3d.pass._CubeCopy.CubeCopyShader@23048(), null);
  }

  function apply(to: h3d.mat.Texture, blend: h3d.mat.Texture, mip: other, _: other) {
    mip = if (mip == null) {
      0;
    } else {
      mip;
    };
    this.shader.texture__ = from;
    if (to != null) {
      // get_engine@6559
      // pushTarget@2552
      pushTarget(this.get_engine(), to, 0, mip, null);
    }
    if (this.cubeDir.length <= 0) {
    }
    this.shader.mat__ = this.cubeDir.array[0];
    if (blend == null) {
    }
    // setBlendMode@3467
    this.pass.setBlendMode(blend);
    // render@6564
    this.render();
    if (to != null) {
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
    if (to != null) {
      // get_engine@6559
      // pushTarget@2552
      pushTarget(this.get_engine(), to, 1, reg12, null);
    }
    if (this.cubeDir.length <= 1) {
    }
    this.shader.mat__ = this.cubeDir.array[1];
    if (reg22 == null) {
    }
    // setBlendMode@3467
    this.pass.setBlendMode(reg22);
    // render@6564
    this.render();
    if (to != null) {
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
    if (to != null) {
      // get_engine@6559
      // pushTarget@2552
      pushTarget(this.get_engine(), to, 2, reg17, null);
    }
    if (this.cubeDir.length <= 2) {
    }
    this.shader.mat__ = this.cubeDir.array[2];
    if (reg22 == null) {
    }
    // setBlendMode@3467
    this.pass.setBlendMode(reg22);
    // render@6564
    this.render();
    if (to != null) {
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
    if (to != null) {
      // get_engine@6559
      // pushTarget@2552
      pushTarget(this.get_engine(), to, 3, reg24, null);
    }
    if (this.cubeDir.length <= 3) {
    }
    this.shader.mat__ = this.cubeDir.array[3];
    if (reg22 == null) {
    }
    // setBlendMode@3467
    this.pass.setBlendMode(reg22);
    // render@6564
    this.render();
    if (to != null) {
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
    if (to != null) {
      // get_engine@6559
      // pushTarget@2552
      pushTarget(this.get_engine(), to, 4, reg26, null);
    }
    if (this.cubeDir.length <= 4) {
    }
    this.shader.mat__ = this.cubeDir.array[4];
    if (reg22 == null) {
    }
    // setBlendMode@3467
    this.pass.setBlendMode(reg22);
    // render@6564
    this.render();
    if (to != null) {
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
    if (to != null) {
      // get_engine@6559
      // pushTarget@2552
      pushTarget(this.get_engine(), to, 5, reg28, null);
    }
    if (this.cubeDir.length <= 5) {
    }
    this.shader.mat__ = this.cubeDir.array[5];
    if (reg22 == null) {
    }
    // setBlendMode@3467
    this.pass.setBlendMode(reg22);
    // render@6564
    this.render();
    if (to != null) {
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
    this.shader.texture__ = null;
  }
}

