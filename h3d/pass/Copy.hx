// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$Copy extends hl.Class {

  dynamic function run(to: h3d.mat.Texture, blend: other, pass: h3d.mat.Pass, layer: other, toMip: other, fromMip: other) {
    var engine = h3d.$Engine.CURRENT;
    if (to != null) {
      if (from != null) {
        if (blend != null) {
        }
        if (blend == [unknown enum variant]) {
          if (pass == null) {
            if (layer == null) {
              if (toMip == null) {
                if (fromMip == null) {
                  if (engine.driver.<field46>(from, to)) {
                    return;
                  }
                }
              }
            }
          }
        }
      }
    }
    // get@2568
    var inst = engine.resCache.get(h3d.pass.$Copy);
    if (inst == null) {
      inst = new h3d.pass.Copy@16510();
      // set@2567
      engine.resCache.set(h3d.pass.$Copy, inst);
    }
    // apply@24908
    apply(inst, from, to, blend, pass, layer, toMip, fromMip);
  }

  dynamic function __constructor__() {
    // __constructor__@6577
    __constructor__(this, new h3d.pass._Copy.CopyShader@16512(), null);
  }
}

class h3d.pass._Copy.$CopyShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@6575
    __constructor__(this);
  }
}

class h3d.pass._Copy.$ArrayCopyShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.layer__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

class h3d.pass.$ArrayCopy extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@6577
    __constructor__(this, new h3d.pass._Copy.ArrayCopyShader@23034(), null);
  }

  dynamic function run(fromLayer: Int, to: h3d.mat.Texture, blend: other, pass: h3d.mat.Pass, layer: other) {
    var engine = h3d.$Engine.CURRENT;
    if (to != null) {
      if (from != null) {
        if (blend != null) {
        }
        if (blend == [unknown enum variant]) {
          if (pass == null) {
            if (engine.driver.<field46>(from, to)) {
              return;
            }
          }
        }
      }
    }
    // get@2568
    var inst = engine.resCache.get(h3d.pass.$ArrayCopy);
    if (inst == null) {
      inst = new h3d.pass.ArrayCopy@23044();
      // set@2567
      engine.resCache.set(h3d.pass.$ArrayCopy, inst);
    }
    // apply@30190
    apply(inst, from, fromLayer, to, blend, pass, layer);
  }
}

class h3d.pass.Copy extends h3d.pass.ScreenFx {

  static function run(from: h3d.mat.Texture, to: h3d.mat.Texture, blend: other, pass: h3d.mat.Pass, layer: other, toMip: other, fromMip: other) {
    var engine = h3d.$Engine.CURRENT;
    if (to != null) {
      if (from != null) {
        if (blend != null) {
        }
        if (blend == [unknown enum variant]) {
          if (pass == null) {
            if (layer == null) {
              if (toMip == null) {
                if (fromMip == null) {
                  if (engine.driver.<field46>(from, to)) {
                    return;
                  }
                }
              }
            }
          }
        }
      }
    }
    // get@2568
    var inst = engine.resCache.get(h3d.pass.$Copy);
    if (inst == null) {
      inst = new h3d.pass.Copy@16510();
      // set@2567
      engine.resCache.set(h3d.pass.$Copy, inst);
    }
    // apply@24908
    apply(inst, from, to, blend, pass, layer, toMip, fromMip);
  }

  static function __constructor__(_: h3d.pass.Copy) {
    // __constructor__@6577
    __constructor__(this, new h3d.pass._Copy.CopyShader@16512(), null);
  }

  function apply(to: h3d.mat.Texture, blend: h3d.mat.Texture, customPass: other, layer: h3d.mat.Pass, toMip: other, fromMip: other, _: other) {
    if (to != null) {
      // get_engine@6559
      if (layer != null) {
      }
      if (toMip != null) {
      }
      // pushTarget@2552
      pushTarget(this.get_engine(), to, 0, 0, [unknown enum variant]);
    }
    this.shader.texture__ = from;
    var oldStartingMip = from.__startingMip;
    if (fromMip != null) {
      if (from.flags && 512 != 0) {
        from.flags = from.flags || 65536;
      }
      // set___startingMip@2626
    }
    if (customPass != null) {
      if (blend != null) {
        // setBlendMode@3467
        customPass.setBlendMode(blend);
      }
      var h = customPass.shaders;
      while (h.next != null) {
        h = h.next;
      }
      h.next = this.pass.shaders;
      var old = this.pass;
      this.pass = customPass;
      // render@6564
      this.render();
      this.pass = old;
      h.next = null;
    } else {
      if (blend != null) {
      }
      // setBlendMode@3467
      this.pass.setBlendMode([unknown enum variant]);
      // render@6564
      this.render();
    }
    if (from.flags && 512 != 0) {
      from.flags = from.flags || 65536;
    }
    // set___startingMip@2626
    this.shader.texture__ = null;
    if (to != null) {
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
  }
}

class h3d.pass.ArrayCopy extends h3d.pass.ScreenFx {

  static function __constructor__(_: h3d.pass.ArrayCopy) {
    // __constructor__@6577
    __constructor__(this, new h3d.pass._Copy.ArrayCopyShader@23034(), null);
  }

  static function run(from: h3d.mat.TextureArray, fromLayer: Int, to: h3d.mat.Texture, blend: other, pass: h3d.mat.Pass, layer: other) {
    var engine = h3d.$Engine.CURRENT;
    if (to != null) {
      if (from != null) {
        if (blend != null) {
        }
        if (blend == [unknown enum variant]) {
          if (pass == null) {
            if (engine.driver.<field46>(from, to)) {
              return;
            }
          }
        }
      }
    }
    // get@2568
    var inst = engine.resCache.get(h3d.pass.$ArrayCopy);
    if (inst == null) {
      inst = new h3d.pass.ArrayCopy@23044();
      // set@2567
      engine.resCache.set(h3d.pass.$ArrayCopy, inst);
    }
    // apply@30190
    apply(inst, from, fromLayer, to, blend, pass, layer);
  }

  function apply(fromLayer: h3d.mat.TextureArray, to: Int, blend: h3d.mat.Texture, customPass: other, layer: h3d.mat.Pass, _: other) {
    if (to != null) {
      // get_engine@6559
      if (layer != null) {
      }
      // pushTarget@2552
      pushTarget(this.get_engine(), to, 0, null, null);
    }
    this.shader.texture__ = from;
    this.shader.layer__ = fromLayer;
    if (customPass != null) {
      if (blend != null) {
        // setBlendMode@3467
        customPass.setBlendMode(blend);
      }
      var h = customPass.shaders;
      while (h.next != null) {
        h = h.next;
      }
      h.next = this.pass.shaders;
      var old = this.pass;
      this.pass = customPass;
      // render@6564
      this.render();
      this.pass = old;
      h.next = null;
    } else {
      if (blend == null) {
      }
      // setBlendMode@3467
      this.pass.setBlendMode(blend);
      // render@6564
      this.render();
    }
    this.shader.texture__ = null;
    this.shader.layer__ = 0;
    if (to != null) {
      // get_engine@6559
      // popTarget@2556
      this.get_engine().popTarget();
    }
  }
}

