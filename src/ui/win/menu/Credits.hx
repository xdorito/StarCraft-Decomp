// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$Credits extends hl.Class {
  var ref: domkit.CompCredits;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
  }
}

class ui.win.menu.$CreditsGroup extends hl.Class {
  var ref: domkit.CompCreditsGroup;

  dynamic function __constructor__(nesting: other, parent: Int, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    // copy@78
    var members = inf.members.copy();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("credits-group", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("credits-group", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logo"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "group-title"});
    // set_text@8414
    while (members.length > 0) {
      var i = 0;
      i++;
      if (members.length <= i) {
        var m = null;
      }
      m = members.array[i];
      // get_group@2393
      if (get_group(m) != null) {
        // get_group@2393
        // toLowerCase@1
        var id = get_group(m).id.toLowerCase();
        // alloc_array@333
        // get_group@2393
        alloc_array([missing expr], 2)[0] = get_group(m);
        alloc_array([missing expr], 2)[1] = nesting + 1;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("credits-group", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        // appendClasses@3805
        tmp.appendClasses("nth-" + i + " nesting-" + nesting + 1 + " " + id, null);
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (reg27 > 0) {
        if (members.length <= reg27 - 1) {
        }
        // get_group@2393
      }
      if (get_group(members.array[reg27 - 1]) != null) {
      }
      // __add__@21
      // appendClasses@3805
      tmp.appendClasses("member" + "", null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "first-name"});
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "last-name"});
      // set_text@8414
    }
  }
}

class ui.win.menu.$SoftScroll extends hl.Class {
  var ref: domkit.CompSoftScroll;

  dynamic function __constructor__(_: h2d.Object) {
    this.prevScrollPosY = -1;
    this.lastInterrupt = 0;
    this.startTime = 0;
    this.fade = 0.3;
    this.distorsion = 0.2;
    this.startDelay = 4;
    this.interruptDuration = 4;
    this.scrollSpeed = 10;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("soft-scroll", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("soft-scroll", null);
    }
    this.startTime = sys_time();
    var crawl = new shaders.ui.Crawl@19192();
    crawl.distorsion__ = this.distorsion;
    // set_filter@3095
    // closure capture
    <construct0>().0 = crawl;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27089
    // registerBind@8360
    this.registerBind((_: other) -> {
      reg0.0.distorsion__ = reg0.1.distorsion;
      var time = sys_time();
      if (reg0.1.interruptDuration <= time - reg0.1.lastInterrupt) {
      }
      var interrupted = if (reg0.1.startDelay <= time - reg0.1.startTime) {
        false;
      } else {
        true;
      };
      // toggleClass@3797
      reg0.1.dom.toggleClass("interrupted", interrupted);
      if (!interrupted) {
        // set_scrollPosY@8302
        if (reg0.1.prevScrollPosY == reg0.1.scrollPosY) {
          // getWindow@8358
          if (reg0.1.getWindow(null) != null) {
            if (reg0.1.getWindow(null).parent != null) {
              reg0.1.getWindow(null).parent.visible(reg0.1.getWindow(null));
            }
          }
          return;
        }
        reg0.1.prevScrollPosY = reg0.1.scrollPosY;
      }
    });
  }
}

class ui.win.menu.Credits extends ui.Window {
  static var ref: domkit.CompCredits;

  static function __constructor__(_: ui.win.menu.Credits) {
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
  }

  function init() {
    // init@10236
    this.init();
    // alloc_array@333
    // <none>@334
    while ($Data.credits.all.length > 0) {
      if ($Data.credits.all.length <= 0) {
      }
      0++;
      if ($Data.credits.all.array[0].group == 0) {
        // push@64
      }
    }
    var roots = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("credits", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("credits", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logo"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("soft-scroll", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    while (roots.length > 0) {
      if (roots.length <= 0) {
        var g = null;
      }
      g = roots.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = g;
      alloc_array([missing expr], 2)[1] = 0;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("credits-group", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // toLowerCase@1
      // __add__@21
      // appendClasses@3805
      tmp.appendClasses("nesting-0 " + g.id.toLowerCase(), null);
    }
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if ($Game._inst == null) {
      // isPressed@15801
      if (isPressed(27)) {
        // tryClose@10240
      }
    }
  }
}

class ui.win.menu.SoftScroll extends ui.comp.Element {
  var scrollSpeed: Float;
  var interruptDuration: Float;
  var startDelay: Float;
  var distorsion: Float;
  var fade: Float;
  var startTime: Float;
  var lastInterrupt: Float;
  var prevScrollPosY: Float;
  static var ref: domkit.CompSoftScroll;

  static function __constructor__(parent: ui.win.menu.SoftScroll, _: h2d.Object) {
    this.prevScrollPosY = -1;
    this.lastInterrupt = 0;
    this.startTime = 0;
    this.fade = 0.3;
    this.distorsion = 0.2;
    this.startDelay = 4;
    this.interruptDuration = 4;
    this.scrollSpeed = 10;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("soft-scroll", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("soft-scroll", null);
    }
    this.startTime = sys_time();
    var crawl = new shaders.ui.Crawl@19192();
    crawl.distorsion__ = this.distorsion;
    // set_filter@3095
    // closure capture
    <construct0>().0 = crawl;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27089
    // registerBind@8360
    this.registerBind((_: other) -> {
      reg0.0.distorsion__ = reg0.1.distorsion;
      var time = sys_time();
      if (reg0.1.interruptDuration <= time - reg0.1.lastInterrupt) {
      }
      var interrupted = if (reg0.1.startDelay <= time - reg0.1.startTime) {
        false;
      } else {
        true;
      };
      // toggleClass@3797
      reg0.1.dom.toggleClass("interrupted", interrupted);
      if (!interrupted) {
        // set_scrollPosY@8302
        if (reg0.1.prevScrollPosY == reg0.1.scrollPosY) {
          // getWindow@8358
          if (reg0.1.getWindow(null) != null) {
            if (reg0.1.getWindow(null).parent != null) {
              reg0.1.getWindow(null).parent.visible(reg0.1.getWindow(null));
            }
          }
          return;
        }
        reg0.1.prevScrollPosY = reg0.1.scrollPosY;
      }
    });
  }

  function onMouseWheel(_: hxd.Event) {
    this.lastInterrupt = sys_time();
    // onMouseWheel@8339
    this.onMouseWheel(e);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CreditsGroup {
  return new ui.win.menu.CreditsGroup@13759(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  reg0.0.distorsion__ = reg0.1.distorsion;
  var time = sys_time();
  if (reg0.1.interruptDuration <= time - reg0.1.lastInterrupt) {
  }
  var interrupted = if (reg0.1.startDelay <= time - reg0.1.startTime) {
    false;
  } else {
    true;
  };
  // toggleClass@3797
  reg0.1.dom.toggleClass("interrupted", interrupted);
  if (!interrupted) {
    // set_scrollPosY@8302
    if (reg0.1.prevScrollPosY == reg0.1.scrollPosY) {
      // getWindow@8358
      if (reg0.1.getWindow(null) != null) {
        if (reg0.1.getWindow(null).parent != null) {
          reg0.1.getWindow(null).parent.visible(reg0.1.getWindow(null));
        }
      }
      return;
    }
    reg0.1.prevScrollPosY = reg0.1.scrollPosY;
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.SoftScroll {
  return new ui.win.menu.SoftScroll@19193(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.SoftScroll, v: Float) {
  o.scrollSpeed = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.SoftScroll, v: Float) {
  o.interruptDuration = v;
}

static function <none>(o: ui.win.menu.SoftScroll, v: Float) {
  o.startDelay = v;
}

static function <none>(o: ui.win.menu.SoftScroll, v: Float) {
  o.distorsion = v;
}

static function <none>(o: ui.win.menu.SoftScroll, v: Float) {
  o.fade = v;
}

