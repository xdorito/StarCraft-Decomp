// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.$Style extends hl.Class {
  var STATIC_CSS: hl.types.ArrayObj;
  var WATCH_INIT_DONE: Bool;
  var ON_WATCH_CALLB: Function;

  dynamic function __constructor__() {
    if (this.onReload == null) {
      // closure : onReload@12406
      this.onReload = this.onReload;
    }
    this.lastFrame = -1;
    this.inspectModeDetailsRight = -1;
    this.inspectModeDetails = false;
    // alloc_array@333
    // <none>@334
    this.sourceFiles = <none>(alloc_array([missing expr], 0));
    this.inspectModeActive = false;
    this.onInspectHyperlink = null;
    this.inspectDetailsKeyCode = 17;
    this.inspectKeyCode = 0;
    this.allowInspect = false;
    // alloc_array@333
    // <none>@334
    this.resources = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.currentObjects = <none>(alloc_array([missing expr], 0));
    // __constructor__@12387
    __constructor__(this);
    this.cssParser = new domkit.CssParser@2221();
    while (h2d.domkit.$Style.STATIC_CSS.length > 0) {
      if (h2d.domkit.$Style.STATIC_CSS.length <= 0) {
        var r = null;
      }
      r = h2d.domkit.$Style.STATIC_CSS.array[0];
      0++;
      // load@12388
      this.load(r, null, null);
    }
  }

  dynamic function getDisplayInfo(): <none> {
    var dom = obj.dom;
    // alloc_array@333
    // <none>@334
    var nameParts = <none>(alloc_array([missing expr], 0));
    if (dom != null) {
      // push@64
      if (dom.classes != null) {
        while (dom.classes.length > 0) {
          if (dom.classes.length <= 0) {
            var c = 0;
          }
          c = dom.classes.bytes[0 << 2];
          0++;
          // toString@18093
          // __add__@21
          // push@64
        }
      }
      if (dom.id != 0) {
        // toString@18093
        // __add__@21
        // push@64
      }
    } else {
      // getClass@15771
      // getClassName@15770
      // split@7
      // pop@63
      // __add__@21
      // __add__@21
      // push@64
    }
    // getSize@3090
    var sz = obj.getSize(null);
    // math_ceil@621
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // math_ceil@621
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // push@64
    // join@61
    return nameParts.join("");
  }

  dynamic function interpInit() {
    if (h2d.domkit.$Style.WATCH_INIT_DONE) {
      return;
    }
    h2d.domkit.$Style.WATCH_INIT_DONE = true;
    // alloc_array@333
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 1)[0] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    var waitList = <none>(alloc_array([missing expr], 1));
    // closure : <none>@27188
    var flushWait = waitList.<none>;
    // closure capture
    <construct0>().0 = waitList;
    // closure capture
    <construct0>().1 = flushWait;
    // closure : <none>@27190
    // init@27189
    var ret = init((cl: other, _: hl.Class) -> {
      if (h2d.domkit.$Style.ON_WATCH_CALLB != null) {
        if (cl.0.length <= 0) {
        }
        if (null.array[0].length == 0) {
          // delay@2867
        }
        if (cl.0.length <= 0) {
        }
        // push@64
      }
    });
    if (!ret) {
      // thrown@23
      throw thrown("No component found (missing hscript.LiveClass.init() macro)")
    }
  }

  dynamic function registerCSS(): hxd.res.Resource {
    // push@64
    return res;
  }
}

// <failed to decompile class h2d.domkit.Style>

static function <none>(_: hl.types.ArrayObj) {
  var wl = if (reg0.length <= 0) {
    null;
  } else {
    reg0.array[0];
  };
  // alloc_array@333
  // <none>@334
  if (reg0.length <= 0) {
    // __expand@84
    reg0.__expand(0);
  }
  reg0.array[0] = <none>(alloc_array([missing expr], 0));
  if (h2d.domkit.$Style.ON_WATCH_CALLB != null) {
    h2d.domkit.$Style.ON_WATCH_CALLB(wl);
  }
}

static function <none>(cl: other, _: hl.Class) {
  if (h2d.domkit.$Style.ON_WATCH_CALLB != null) {
    if (cl.0.length <= 0) {
    }
    if (null.array[0].length == 0) {
      // delay@2867
    }
    if (cl.0.length <= 0) {
    }
    // push@64
  }
}

static function <none>(_: h2d.domkit.Style) {
  // check@14
  var fs = if (hxd.fs.$LocalFileSystem.check(hxd.res.$Loader.currentInstance.fs)) {
    hxd.res.$Loader.currentInstance.fs;
  } else {
    null;
  };
  if (fs != null) {
    // clearCache@25585
    fs.clearCache();
  }
  // onChange@12405
  reg0.onChange(null);
}

static function <none>(dir: other, _: hxd.fs.FileEntry) {
  while (reg1.<field7>().l > reg1.<field7>().i) {
    reg6++;
    reg1.<field7>().i = reg6;
    if (reg1.<field7>().a.length <= reg1.<field7>().i) {
      var f = null;
    }
    f = reg1.<field7>().a.array[reg1.<field7>().i];
    if (f.<field8>()) {
      if (dir.0.length <= 0) {
      }
      dir.0.array[0](f);
    }
    // get_extension@3432
    if (f.get_extension() == "less") {
      // load@11797
      // load@12388
      dir.1.load(hxd.res.$Loader.currentInstance.load(f.<field10>()), null, null);
    }
  }
}

static function <none>(o: other, _: h2d.Object) {
  // isOfType@387
  if (isOfType(reg1, o.1)) {
    o.0(reg1);
  }
  while (reg1.children.length > 0) {
    reg11++;
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    if (o.2.length <= 0) {
    }
    o.2.array[0](c);
  }
}

static function <none>(classes: other, _: hl.types.ArrayObj) {
  // alloc_array@333
  // <none>@334
  classes.1.errors = <none>(alloc_array([missing expr], 0));
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var cl = null;
    }
    cl = reg1.array[0];
    0++;
    // onRebuild@12391
    classes.1.onRebuild(classes.0, cl);
  }
  // refreshErrors@12407
  classes.1.refreshErrors(null);
}

static function <none>(msg: h2d.domkit.Style, _: <none>) {
  // println@454
  println(reg1);
  // indexOf@75
  if (0 > msg.errors.indexOf(reg1, null)) {
    // push@64
  }
  // refreshErrors@12407
  msg.refreshErrors(null);
}

static function <none>(_: other) {
  // onChange@12405
  reg0.1.onChange(reg0.0);
}

static function <none>(o: hl.types.ArrayObj, _: h2d.Object) {
  if (reg1.dom != null) {
    reg1.dom.currentValues = null;
    reg1.dom.currentRuleStyles = null;
  }
  while (reg1.children.length > 0) {
    reg8++;
    if (reg1.children.length <= 0) {
      o = null;
    }
    o = reg1.children.array[0];
    if (o.length <= 0) {
    }
    o.array[0](o);
  }
}

static function <none>(_: h2d.Flow, _: hxd.Event) {
  // fromColor@8485
  // set_backgroundTile@8342
}

static function <none>(_: h2d.Flow, _: hxd.Event) {
  // set_backgroundTile@8342
}

static function <none>(e: other, _: hxd.Event) {
  // clearPreview@12410
  e.1.clearPreview();
  // setPreview@12413
  e.1.setPreview(e.0, true);
}

static function <none>(o: other, indent: h2d.Object, open: Int, _: Bool) {
  var btn = new h2d.Flow@1073(o.1);
  var txt = new h2d.HtmlText@1117(get(), btn);
  // getDisplayInfo@12487
  var text = getDisplayInfo(indent);
  if (indent.children.length > 0) {
    if (!reg3) {
      // __add__@21
      text = "<font color="#808080">[+] </font>" + text;
    }
  }
  // set_text@8414
  // set_paddingLeft@8311
  // set_paddingBottom@8314
  // set_paddingTop@8313
  // set_paddingRight@8312
  // set_enableInteractive@8338
  if (indent == o.0) {
    // fromColor@8485
    // set_backgroundTile@8342
  } else {
    // closure : <none>@27208
    btn.interactive.onOver = btn.<none>;
    // closure : <none>@27209
    btn.interactive.onOut = btn.<none>;
  }
  // closure capture
  <construct0>().0 = indent;
  // closure capture
  <construct0>().1 = o.2;
  // closure : <none>@27210
  btn.interactive.onPush = (e: other, _: hxd.Event) -> {
    // clearPreview@12410
    e.1.clearPreview();
    // setPreview@12413
    e.1.setPreview(e.0, true);
  };
}

static function <none>(o: other, depth: h2d.Object, _: Int) {
  if (o.2.length <= 0) {
  }
  if (o.2.bytes[0 << 2] > 50) {
    return;
  }
  if (o.3 > reg2) {
  }
  o.0(depth, o.1 + reg2, false);
  if (o.2.length <= 0) {
    // __expand@332
    o.2.__expand(0);
  }
  o.2.bytes[0 << 2]++;
  o.2.bytes[0 << 2] = o.2.bytes[0 << 2];
  if (o.3 > reg2) {
    while (depth.children.length > 0) {
      var i = 0;
      i++;
      if (o.4.length <= 0) {
      }
      // getChildAt@3137
      o.4.array[0](depth.getChildAt(i), reg2 + 1);
    }
  }
}

static function <none>(x: other, _: Xml) {
  switch (reg1.nodeType) {
    case 0:
      if (reg1.nodeType != $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, expected Element but found " + toString(reg1.nodeType))
      }
      // toLowerCase@1
      // set@533
      x.0.set(reg1.nodeName.toLowerCase(), true);
      if (reg1.nodeType != $Xml.Document) {
        if (reg1.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, expected Element or Document but found " + toString(reg1.nodeType))
        }
      }
      var c = new haxe.iterators.ArrayIterator@8845(reg1.children);
      while (c.hasNext()) {
        c = c.next();
        if (x.1.length <= 0) {
        }
        x.1.array[0](c);
      }
    case 6:
      if (reg1.nodeType != $Xml.Document) {
        if (reg1.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Bad node type, expected Element or Document but found " + toString(reg1.nodeType))
        }
      }
      c = new haxe.iterators.ArrayIterator@8845(reg1.children);
      while (c.hasNext()) {
        c = c.next();
        if (x.1.length <= 0) {
        }
        x.1.array[0](c);
      }
  }
}

