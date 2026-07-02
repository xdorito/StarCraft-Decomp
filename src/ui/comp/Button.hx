// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Button extends ui.comp.Element {
  var defaultText: <none>;
  var icon: <none>;
  var isIcon: Bool;
  var isTab: Bool;
  var style: other;
  var allowSpamClick: Bool;
  var confirmText: <none>;
  var confirmTextFun: Function;
  var lastClickFrame: Int;
  var ico: h2d.Bitmap;
  var label: ui.comp.FmtText;
  static var ref: domkit.CompButton;

  dynamic function onOver() {
    if (this.enable) {
      // playSfx@8643
      this.playSfx("UI_Button_Hover");
    }
  }

  dynamic function needValidate(): Bool {
    return true;
  }

  static function __constructor__(icon: ui.comp.Button, text: <none>, tile: <none>, parent: h2d.Tile, _: h2d.Object) {
    if (this.onOver == null) {
      // closure : onOver@10283
      this.onOver = this.onOver;
    }
    if (this.needValidate == null) {
      // closure : needValidate@10284
      this.needValidate = this.needValidate;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.ico = null;
    this.label = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("button", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("button", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "ico";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ico = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "label";
    new dynobj@10325()["id"] = "label";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.label = tmp.obj;
    // set_visible@3102
    this.defaultText = text;
    // set_icon@10286
    if (tile != null) {
      // set_visible@3102
      // set_tile@10266
      // set_text@10293
    } else {
      if (text != null) {
        // set_text@10293
      }
    }
    // closure capture
    <construct0>().0 = icon;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@19761
    this.interactive.onClick = (e: other, _: hxd.Event) -> {
      var frame = hxd.$Timer.frameCount;
      if (frame == e.1.lastClickFrame) {
        if (!e.1.allowSpamClick) {
          return;
        }
      }
      e.1.lastClickFrame = frame;
      if (reg1.button == 0) {
      }
      if (e.1.enable) {
        var infIco = if (e.0 != null) {
          // get@532
          $Data.icon.byId.get(e.0);
        } else {
          null;
        };
        if (e.1.confirmText == null) {
        }
        if (e.1.confirmTextFun != null) {
          if (e.1.needValidate()) {
            var text = if (e.1.confirmTextFun != null) {
              e.1.confirmTextFun();
            } else {
              e.1.confirmText;
            };
            if (text != null) {
              // closure : <none>@19762
              return;
            }
          }
        }
        // playSfx@8643
        e.1.playSfx("UI_Button_Click_Gen");
        e.1.onClick();
      } else {
        if (reg1.button == 1) {
          if (e.1.enable) {
            e.1.onRightClick();
          }
        }
      }
    };
  }

  function set_style(_: other): other {
    if (s == null) {
    } else {
      // enumConstructor@16378
      // toLowerCase@1
    }
    // setClassKind@3806
    this.dom.setClassKind("style", enumConstructor(s).toLowerCase());
    this.style = s;
    return s;
  }

  function getSoundParams(): haxe.ds.StringMap {
    // getSoundParams@8644
    var params = this.getSoundParams();
    if (this.icon != null) {
    }
    // set@533
    params.set("ButtonID", "Ok");
    return params;
  }

  function reflow() {
    if (this.maxWidth != null) {
      // set_maxSize@8440
      if (this.label.maxSize != null) {
        if (this.label.maxSize <= 50) {
          // set_maxSize@8440
        }
      }
    }
    // reflow@8352
    this.reflow();
  }

  function set_icon(_: <none>): <none> {
    if (this.icon == icon) {
      return icon;
    }
    if (this.icon != null) {
      // toLowerCase@1
      // removeClass@3796
      this.dom.removeClass(this.icon.toLowerCase());
    }
    this.icon = icon;
    var infIco = if (icon != null) {
      // get@532
      $Data.icon.byId.get(icon);
    } else {
      null;
    };
    // set_visible@3102
    if (infIco != null) {
    }
    if (null != null) {
    }
    this.confirmText = null;
    if (infIco == null) {
      return icon;
    }
    if (infIco != null) {
    }
    if (null != null) {
      // set_visible@3102
      // getTile@13707
      // set_tile@10266
    }
    if (this.defaultText != null) {
    }
    // set_text@10293
    if (infIco.desc != null) {
      // get_shortcut@1146
      var shortcut = if (get_shortcut(infIco.props) != null) {
        // get_game@8357
        // getIconKeyCode@4948
        // __add__@21
        // __add__@21
        "" + this.get_game().getIconKeyCode(icon) + " ";
      } else {
        "";
      };
      if (infIco.desc != "") {
        // __add__@21
      }
      // set_tipText@8648
    }
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(icon.toLowerCase());
    return icon;
  }

  function get_text(): <none> {
    return this.label.text;
  }

  function get_selected(): Bool {
    // hasClass@3791
    return this.dom.hasClass("selected");
  }

  function set_selected(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("selected", b);
    return b;
  }

  function get_selectable(): Bool {
    // hasClass@3791
    return this.dom.hasClass("selectable");
  }

  function set_selectable(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("selectable", b);
    return b;
  }

  function set_isTab(_: Bool): Bool {
    if (this.isTab == b) {
      return b;
    }
    this.isTab = b;
    // toggleClass@3797
    this.dom.toggleClass("is-tab", b);
    // set_selectable@10291
    return b;
  }

  function set_text(_: <none>): <none> {
    if (t == null) {
      // set_visible@3102
      // set_text@8414
      // addClass@3794
      this.dom.addClass("notext");
      return t;
    }
    // set_text@8414
    if (this.isIcon) {
      // addClass@3794
      this.dom.addClass("notext");
      // set_visible@3102
    } else {
      // removeClass@3796
      this.dom.removeClass("notext");
      // set_visible@3102
    }
    return this.label.text;
  }

  function set_isIcon(_: Bool): Bool {
    if (this.isIcon == b) {
      return b;
    }
    this.isIcon = b;
    // get_text@10287
    // set_text@10293
    return b;
  }
}

class ui.comp.$Button extends hl.Class {
  var ref: domkit.CompButton;

  dynamic function __constructor__(text: <none>, tile: <none>, parent: h2d.Tile, _: h2d.Object) {
    if (this.onOver == null) {
      // closure : onOver@10283
      this.onOver = this.onOver;
    }
    if (this.needValidate == null) {
      // closure : needValidate@10284
      this.needValidate = this.needValidate;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.ico = null;
    this.label = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("button", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("button", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "ico";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ico = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "label";
    new dynobj@10325()["id"] = "label";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.label = tmp.obj;
    // set_visible@3102
    this.defaultText = text;
    // set_icon@10286
    if (tile != null) {
      // set_visible@3102
      // set_tile@10266
      // set_text@10293
    } else {
      if (text != null) {
        // set_text@10293
      }
    }
    // closure capture
    <construct0>().0 = icon;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@19761
    this.interactive.onClick = (e: other, _: hxd.Event) -> {
      var frame = hxd.$Timer.frameCount;
      if (frame == e.1.lastClickFrame) {
        if (!e.1.allowSpamClick) {
          return;
        }
      }
      e.1.lastClickFrame = frame;
      if (reg1.button == 0) {
      }
      if (e.1.enable) {
        var infIco = if (e.0 != null) {
          // get@532
          $Data.icon.byId.get(e.0);
        } else {
          null;
        };
        if (e.1.confirmText == null) {
        }
        if (e.1.confirmTextFun != null) {
          if (e.1.needValidate()) {
            var text = if (e.1.confirmTextFun != null) {
              e.1.confirmTextFun();
            } else {
              e.1.confirmText;
            };
            if (text != null) {
              // closure : <none>@19762
              return;
            }
          }
        }
        // playSfx@8643
        e.1.playSfx("UI_Button_Click_Gen");
        e.1.onClick();
      } else {
        if (reg1.button == 1) {
          if (e.1.enable) {
            e.1.onRightClick();
          }
        }
      }
    };
  }
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    // playSfx@8643
    b.1.playSfx("UI_Button_Click_Gen");
    b.1.onClick();
  }
}

static function <none>(e: other, _: hxd.Event) {
  var frame = hxd.$Timer.frameCount;
  if (frame == e.1.lastClickFrame) {
    if (!e.1.allowSpamClick) {
      return;
    }
  }
  e.1.lastClickFrame = frame;
  if (reg1.button == 0) {
  }
  if (e.1.enable) {
    var infIco = if (e.0 != null) {
      // get@532
      $Data.icon.byId.get(e.0);
    } else {
      null;
    };
    if (e.1.confirmText == null) {
    }
    if (e.1.confirmTextFun != null) {
      if (e.1.needValidate()) {
        var text = if (e.1.confirmTextFun != null) {
          e.1.confirmTextFun();
        } else {
          e.1.confirmText;
        };
        if (text != null) {
          // closure : <none>@19762
          return;
        }
      }
    }
    // playSfx@8643
    e.1.playSfx("UI_Button_Click_Gen");
    e.1.onClick();
  } else {
    if (reg1.button == 1) {
      if (e.1.enable) {
        e.1.onRightClick();
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Button {
  return new ui.comp.Button@1105(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(v: other, _: other): <none> {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: ui.comp.Button, v: <none>) {
  // set_icon@10286
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: ui.comp.Button, v: Bool) {}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Button, v: Bool) {
  // set_isTab@10292
}

static function <none>(o: ui.comp.Button, v: Bool) {
  // set_selectable@10291
}

static function <none>(o: ui.comp.Button, v: other) {
  // set_style@10281
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(o: ui.comp.Button, v: Bool) {
  o.allowSpamClick = v;
}

