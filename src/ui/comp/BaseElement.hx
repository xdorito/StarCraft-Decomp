// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.BaseElement extends h2d.Flow {
  var rebuildFilter: h2d.filter.ColorMatrix;
  var bindList: hl.types.ArrayObj;
  var : other;
  static var ref: domkit.CompBaseElement;

  static function __constructor__(parent: ui.comp.BaseElement, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.bindList = <none>(alloc_array([missing expr], 0));
    // __constructor__@8355
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("base-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("base-element", null);
    }
  }

  function get_gui(): ui.BaseUI {
    return ui.$BaseUI.current;
  }

  function get_game(): Game {
    return $Game._inst;
  }

  function getWindow(_: hl.Class): ui.Window {
    var p = this.parent;
    if (cl == null) {
      cl = ui.$Window;
    }
    while (p != null) {
      // check@14
      if (cl.check(p)) {
        var w = p;
      }
      w = null;
      if (w != null) {
        return w;
      }
      p = p.parent;
    }
    return null;
  }

  function applyStyle(_: h2d.Object) {
    if (obj == null) {
      obj = this;
    }
    // applyStyle@3795
    obj.dom.applyStyle(ui.$BaseUI.current.style);
  }

  function registerBind(_: Function) {
    // push@64
    f();
  }

  function __registerCheckRebuild(onRebuild: Function, _: Function): Dynamic {
    var value = f();
    // isOfType@387
    if (isOfType(value, hl.types.$ArrayBase)) {
      value = value.copy();
    }
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = onRebuild;
    // closure capture
    <construct0>().2 = value;
    // closure : <none>@18121
    // registerBind@8360
    this.registerBind((_: other) -> {
      var value2 = reg0.0();
      // check@14
      var arr2 = if (hl.types.$ArrayBase.check(value2)) {
        value2;
      } else {
        null;
      };
      if (arr2 != null) {
        // check@14
        var arr1 = if (hl.types.$ArrayBase.check(reg0.2)) {
          reg0.2;
        } else {
          null;
        };
        if (arr1 != null) {
          // get_length@552
          // get_length@552
        }
        if (arr1.get_length() != arr2.get_length()) {
          reg0.1();
          return;
        }
        // get_length@552
        while (arr1.get_length() > 0) {
          var i = 0;
          i++;
          if (arr1.array(i) != arr2.array(i)) {
            reg0.1();
            return;
          }
        }
      } else {
        if (reg0.2 != value2) {
          reg0.1();
          return;
        }
      }
    });
    return value;
  }

  function sync(_: h2d.RenderContext) {
    var cur = this.bindList;
    while (cur.length > 0) {
      if (cur.length <= 0) {
        var f = null;
      }
      f = cur.array[0];
      0++;
      f();
      if (this.bindList != cur) {
        // applyStyle@3795
        this.dom.applyStyle(ui.$BaseUI.current.style);
        break;
      }
    }
    // sync@8329
    this.sync(ctx);
  }

  function get_backgroundType(): other {
    // isOfType@387
    if (isOfType(this.background, shiro.ui.$DynamicBackground)) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function transition(_: <none>) {
    // addClass@3794
    this.dom.addClass(name);
    // get_game@8357
    // closure capture
    <construct0>().0 = name;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@18126
    // wait@10277
    this.get_game().globalEvents.wait(0, (_: other) -> {
      // removeClass@3796
      reg0.1.dom.removeClass(reg0.0);
    });
  }

  function set_backgroundType(_: other): other {
    if (v == null) {
      if (this.background != null) {
        // isOfType@387
        if (isOfType(this.background, shiro.ui.$DynamicBackground)) {
          // set_backgroundTile@8342
        }
      }
    } else {
      switch (v.constructorIndex) {
        case 0:
          if (this.background != null) {
            // isOfType@387
            if (isOfType(this.background, shiro.ui.$DynamicBackground)) {
              // set_backgroundTile@8342
            }
          }
        case 1:
          if (this.background != null) {
            // isOfType@387
          }
          if (!isOfType(this.background, shiro.ui.$DynamicBackground)) {
            if (this.background != null) {
              if (this.background != null) {
                if (this.background.parent != null) {
                  this.background.parent.visible(this.background);
                }
              }
              this.background = null;
            }
            var b = new shiro.ui.DynamicBackground@11223(null, null);
            this.backgroundTile = b.tile;
            // addChildAt@8323
            this.addChildAt(b, 0);
            // create@3841
            b.dom = create("dynamic-background", b, {id: "background"});
            // getProperties@8284
            // set_isAbsolute@11079
            this.background = b;
          }
      }
    }
    return v;
  }
}

class ui.comp.$BaseElement extends hl.Class {
  var ref: domkit.CompBaseElement;

  dynamic function __constructor__(_: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.bindList = <none>(alloc_array([missing expr], 0));
    // __constructor__@8355
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("base-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("base-element", null);
    }
  }
}

static function <none>(_: other) {
  var value2 = reg0.0();
  // check@14
  var arr2 = if (hl.types.$ArrayBase.check(value2)) {
    value2;
  } else {
    null;
  };
  if (arr2 != null) {
    // check@14
    var arr1 = if (hl.types.$ArrayBase.check(reg0.2)) {
      reg0.2;
    } else {
      null;
    };
    if (arr1 != null) {
      // get_length@552
      // get_length@552
    }
    if (arr1.get_length() != arr2.get_length()) {
      reg0.1();
      return;
    }
    // get_length@552
    while (arr1.get_length() > 0) {
      var i = 0;
      i++;
      if (arr1.array(i) != arr2.array(i)) {
        reg0.1();
        return;
      }
    }
  } else {
    if (reg0.2 != value2) {
      reg0.1();
      return;
    }
  }
}

static function <none>(_: other) {
  // removeClass@3796
  reg0.1.dom.removeClass(reg0.0);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.BaseElement {
  return new ui.comp.BaseElement@1094(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

