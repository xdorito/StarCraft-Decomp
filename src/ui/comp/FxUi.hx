// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.FxUi extends ui.comp.BaseElement {
  var src: <none>;
  var fx2dAnimation: hrt.prefab.fx.FX2DAnimation;
  var container: h2d.Flow;
  static var ref: domkit.CompFxUi;

  static function __constructor__(parent: ui.comp.FxUi, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.container = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fx-ui", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fx-ui", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "container"});
    this.container = tmp.obj;
    // set_visible@3102
  }

  function set_src(_: <none>): <none> {
    if (this.src != null) {
      if (this.src == v) {
        return this.src;
      }
      if (this.fx2dAnimation != null) {
        if (this.fx2dAnimation != null) {
          if (this.fx2dAnimation.parent != null) {
            this.fx2dAnimation.parent.visible(this.fx2dAnimation);
          }
        }
      }
    }
    this.fx2dAnimation = null;
    if (v != null) {
      if (v.length > 0) {
        // load@14468
        var res = load(v);
        if (res != null) {
          // to@11792
          // loadPrefab@14045
          var fx = this.loadPrefab(res.to(hrt.prefab.$Resource), null, this.container);
          // check@14
          if (hrt.prefab.fx.$FX2DAnimation.check(fx)) {
          }
          this.fx2dAnimation = null;
          // set_visible@3102
          if (this.fx2dAnimation.events != null) {
            while (this.fx2dAnimation.events.length > 0) {
              if (this.fx2dAnimation.events.length <= 0) {
                var e = null;
              }
              e = this.fx2dAnimation.events.array[0];
              0++;
              var prefix = "sfx_";
              // startsWith@15800
              if (startsWith(e.evt.name, prefix)) {
                // closure capture
                <construct0>().0 = e;
                // closure capture
                <construct0>().1 = prefix;
                // closure : <none>@23688
                e.play = (_: other) -> {
                  // substr@8
                  // resolve@551
                  var snd = $Data.sound.resolve(reg0.0.evt.name.substr(reg0.1.length, null), true, null);
                  if (snd != null) {
                    // playSfx@13683
                  }
                };
              }
            }
          }
        }
      }
    }
    // playAnim@14038
    this.playAnim(null);
    this.src = v;
    return v;
  }

  function playAnim(_: Function) {
    if (this.fx2dAnimation == null) {
      return;
    }
    // set_visible@3102
    // set_visible@3102
    if (onEnd != null) {
      // closure capture
      <construct0>().0 = onEnd;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@23689
      this.fx2dAnimation.onEnd = (_: other) -> {
        reg0.0();
        if (reg0.1.fx2dAnimation != null) {
          if (reg0.1.fx2dAnimation.parent != null) {
            reg0.1.fx2dAnimation.parent.visible(reg0.1.fx2dAnimation);
          }
        }
      };
    }
  }

  function hideAnim() {
    if (this.fx2dAnimation != null) {
      if (this.fx2dAnimation.visible) {
        // setTime@14050
        this.fx2dAnimation.setTime(0);
        // set_visible@3102
        // set_visible@3102
      }
    }
  }

  function setBitmapSrc(tile: <none>, _: h2d.Tile) {
    // getObjectByName@3139
    var portrait = this.fx2dAnimation.getObjectByName(id);
    // set_tile@10266
    // get@4782
    var bitmapPrefab = this.fx2dAnimation.prefab.get(null, id);
    // getCenterRatio@23699
    var cRatio = getCenterRatio(bitmapPrefab.dx, bitmapPrefab.dy);
    if (cRatio.length <= 0) {
    }
    if (cRatio.length <= 1) {
    }
    if (cRatio.bytes[1 << 3] == null) {
    }
    if (cRatio.bytes[0 << 3] == null) {
    }
    portrait.tile.dx = -0.5 * portrait.tile.width;
    portrait.tile.dy = -0.5 * portrait.tile.height;
  }

  function setColor(color: <none>, _: Int) {
    // getObjectByName@3139
    var drawable = this.fx2dAnimation.getObjectByName(id);
    var colorMult = drawable.smooth(shaders.$ColorMult);
    if (colorMult == null) {
      colorMult = new shaders.ColorMult@15496();
      // addShader@3336
    }
    colorMult.color__ = new h3d.VectorImpl@664(color >> 16 && 255 * 0.00392156862745098, color >> 8 && 255 * 0.00392156862745098, color && 255 * 0.00392156862745098);
  }

  function setAtlasSrc(src: <none>, _: <none>) {
    // getObjectByName@3139
    var anim = this.fx2dAnimation.getObjectByName(id);
    // load@11797
    // to@11792
    // getAnim@23723
    var tiles = hxd.res.$Loader.currentInstance.load(src).to(hxd.res.$Atlas).getAnim(null, null, null);
    // get@4782
    var atlasPrefab = this.fx2dAnimation.prefab.get(null, id);
    if (atlasPrefab.forcePivotCenter) {
      while (tiles.length > 0) {
        if (tiles.length <= 0) {
          var t = null;
        }
        t = tiles.array[0];
        0++;
        if (0.5 == null) {
        }
        if (0.5 == null) {
        }
        t.dx = -0.5 * t.width;
        t.dy = -0.5 * t.height;
      }
    }
    // play@23715
    anim.play(tiles, null);
    anim.pause = true;
  }

  function setText(str: <none>, escape: <none>, _: other) {
    escape = if (escape == null) {
      true;
    } else {
      escape;
    };
    // getObjectByName@3139
    var text = this.fx2dAnimation.getObjectByName(id);
    if (str != null) {
      if (escape) {
        // htmlEscape@16268
        // set_text@8414
      } else {
        // set_text@8414
      }
    } else {
      // set_text@8414
    }
  }

  function setVisible(visible: <none>, _: other) {
    visible = if (visible == null) {
      true;
    } else {
      visible;
    };
    // getObjectByName@3139
    var obj = this.fx2dAnimation.getObjectByName(id);
    if (obj != null) {
    }
  }

  function loadPrefab(p: hrt.prefab.Resource, parent: hrt.prefab.Prefab, _: h2d.Object): h2d.Object {
    if (p == null) {
      p = res.reloadedVersion();
    }
    var prevChild = 0;
    if (parent != null) {
      prevChild = parent.children.length;
    }
    var sh = new hrt.prefab.ContextShared@775(res.entry.<field10>(), parent, null, null);
    if (parent != null) {
      if (parent.children.length == prevChild + 1) {
        return [missing expr];
      }
      return null;
    }
    if ([missing expr]) {
    }
    if (null != null) {
    }
    return null;
  }
}

class ui.comp.$FxUi extends hl.Class {
  var ref: domkit.CompFxUi;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.container = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fx-ui", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fx-ui", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "container"});
    this.container = tmp.obj;
    // set_visible@3102
  }
}

static function <none>(_: other) {
  // substr@8
  // resolve@551
  var snd = $Data.sound.resolve(reg0.0.evt.name.substr(reg0.1.length, null), true, null);
  if (snd != null) {
    // playSfx@13683
  }
}

static function <none>(_: other) {
  reg0.0();
  if (reg0.1.fx2dAnimation != null) {
    if (reg0.1.fx2dAnimation.parent != null) {
      reg0.1.fx2dAnimation.parent.visible(reg0.1.fx2dAnimation);
    }
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.FxUi {
  return new ui.comp.FxUi@2244(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

