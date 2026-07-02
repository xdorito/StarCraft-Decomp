// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.FmtText extends h2d.HtmlText {
  var upper: Bool;
  var maxSize: other;
  var maxSizeScaleLimit: Float;
  var : other;
  static var ref: domkit.CompFmtText;

  dynamic function onHyperlink(_: <none>) {
    // split@7
    var sp = url.split(":");
    var proto = if (sp.length <= 0) {
      null;
    } else {
      sp.array[0];
    };
    var arg = if (sp.length <= 1) {
      null;
    } else {
      sp.array[1];
    };
    if (proto != null) {
      if (proto.length == 4) {
        // string_compare@2484
      }
    }
    if (string_compare(proto.bytes, "http", proto.length) != 0) {
      if (proto != null) {
        if (proto.length == 5) {
          // string_compare@2484
        }
      }
      if (string_compare(proto.bytes, "https", proto.length) != 0) {
        if (proto != null) {
          if (proto.length == 4) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(proto.bytes, "item", proto.length) != 0) {
      if (proto != null) {
        if (proto.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(proto.bytes, "itemtype", proto.length) != 0) {
      if (proto != null) {
        if (proto.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(proto.bytes, "planet", proto.length) != 0) {
      if (proto != null) {
        if (proto.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(proto.bytes, "station", proto.length) != 0) {
      if (proto != null) {
        if (proto.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(proto.bytes, "system", proto.length) != 0) {
    } else {
      // __add__@21
      // command@459
      // resolve@551
      var item = $Data.item.resolve(arg, false, true);
      if (item.id == null) {
      } else {
        // getCache@17608
      }
      // selectItem@15831
      selectItem(getCache(item.id));
      // resolve@551
      var it = $Data.itemType.resolve(arg, false, true);
      // selectItemType@15833
      selectItemType(it);
      // getPlanet@4956
      var planet = $Game._inst.getPlanet(arg);
      if (planet != null) {
        // openGalaxyMap@13729
        $Game._inst.ui.openGalaxyMap(planet);
      }
      // split@7
      if (arg.split("_").length <= 0) {
      }
      // split@7
      if (arg.split("_").length <= 1) {
      }
      // getBuilding@4958
      var building = $Game._inst.getBuilding(arg.split("_").array[0], arg.split("_").array[1]);
      if (building != null) {
        // openGalaxyMap@13729
        $Game._inst.ui.openGalaxyMap(building);
      }
      // getSystem@4957
      var system = $Game._inst.getSystem(arg);
      if (system != null) {
        // openGalaxyMap@13729
        $Game._inst.ui.openGalaxyMap(system);
      }
    }
  }

  dynamic function formatText(_: <none>): <none> {
    if (this.upper) {
      if (text != null) {
        // indexOf@5
        if (0 > text.indexOf("<", null)) {
          // toUpperCase@0
          text = text.toUpperCase();
        } else {
          try {
            // parse@2465
            var x = parse(text);
          }
          x = null;
          if (x != null) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = null;
            // <none>@334
            var upperRec = <none>(alloc_array([missing expr], 1));
            // closure : <none>@20281
            if (upperRec.length <= 0) {
              // __expand@84
              upperRec.__expand(0);
            }
            upperRec.array[0] = upperRec.<none>;
            if (upperRec.length <= 0) {
            }
            upperRec.array[0](x);
            // print@17806
            text = print(x, null);
          }
        }
      }
    }
    return h2d.$HtmlText.defaultFormatText(text);
  }

  static function __constructor__(parent: ui.comp.FmtText, _: h2d.Object) {
    if (this.formatText == null) {
      // closure : formatText@8443
      this.formatText = this.formatText;
    }
    if (this.onHyperlink == null) {
      // closure : onHyperlink@8444
      this.onHyperlink = this.onHyperlink;
    }
    this.maxSizeScaleLimit = 0.65;
    // __constructor__@8438
    __constructor__(this, this.loadFont("default"), parent);
    // set_imageVerticalAlign@8431
    // set_lineHeightMode@8432
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fmt-text", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fmt-text", null);
    }
  }

  function parseText(_: <none>): Xml {
    try {
      // parseText@8415
      return this.parseText(text);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    // string@388
    // exceptionStack@14810
    new dynobj@10325()["rawStack"] = exceptionStack(null);
    if (true == null) {
    }
    if (true) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + string(e));
      if (new dynobj@10325() != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
    }
    shiro.online.$Log.maxErrorCount = 10;
    if (new dynobj@10325() == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), string(e), false, new dynobj@10325(), null, new dynobj@10325());
    if (!true) {
      shiro.online.$Log.errorCount--;
      shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
    }
    // parse@2465
    return parse("?");
  }

  function set_maxSize(_: other): other {
    if (this.maxSize == v) {
      return v;
    }
    if (v == null) {
      if (this.scaleX != 1) {
        this.posChanged = true;
        this.scaleX = 1;
      }
    }
    this.maxSize = v;
    // rebuild@8388
    this.rebuild();
    return v;
  }

  function set_upper(_: Bool): Bool {
    if (this.upper == b) {
      return b;
    }
    this.upper = b;
    // set_text@8414
    return b;
  }

  function initGlyphs(rebuild: <none>, _: other) {
    rebuild = if (rebuild == null) {
      true;
    } else {
      rebuild;
    };
    // initGlyphs@8420
    this.initGlyphs(text, rebuild);
    if (reg6) {
    }
    if (this.maxSize == null) {
      return;
    }
    // get_textWidth@8396
    var sx = if (this.maxSize != null) {
      // get_textWidth@8396
      this.maxSize / this.get_textWidth();
    } else {
      1;
    };
    var tryText = text;
    while (tryText.length > 0) {
      var bad = false;
      try {
        // __add__@21
        // parse@2465
      }
      bad = true;
      if (!bad) {
        try {
          // __add__@21
          // calcTextWidth@8389
          if (this.maxSize != null) {
          }
        }
      }
      if (true) {
        // substr@8
        tryText = tryText.substr(0, -1);
      }
      break;
    }
    // __add__@21
    tryText = tryText + "...";
    if (tryText != tryText) {
      // initGlyphs@8442
      this.initGlyphs(tryText, true);
      return;
    }
    sx = this.maxSizeScaleLimit;
    if (this.scaleX != sx) {
      this.posChanged = true;
      this.scaleX = sx;
      // calcAbsPos@3120
      this.calcAbsPos();
    }
  }
}

class ui.comp.$FmtText extends hl.Class {
  var ref: domkit.CompFmtText;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.formatText == null) {
      // closure : formatText@8443
      this.formatText = this.formatText;
    }
    if (this.onHyperlink == null) {
      // closure : onHyperlink@8444
      this.onHyperlink = this.onHyperlink;
    }
    this.maxSizeScaleLimit = 0.65;
    // __constructor__@8438
    __constructor__(this, this.loadFont("default"), parent);
    // set_imageVerticalAlign@8431
    // set_lineHeightMode@8432
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fmt-text", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fmt-text", null);
    }
  }
}

static function <none>(x: hl.types.ArrayObj, _: Xml) {
  switch (reg1.nodeType) {
    case 0:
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
        if (x.length <= 0) {
        }
        x.array[0](c);
      }
    case 1:
      if (reg1.nodeType != $Xml.Document) {
      }
      if (reg1.nodeType == $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, unexpected " + toString(reg1.nodeType))
      }
      // toUpperCase@0
      if (reg1.nodeType != $Xml.Document) {
      }
      if (reg1.nodeType == $Xml.Element) {
        // toString@17804
        // __add__@21
        // thrown@23
        throw thrown("Bad node type, unexpected " + toString(reg1.nodeType))
      }
      reg1.nodeValue = reg1.nodeValue.toUpperCase();
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.FmtText {
  return new ui.comp.FmtText@1123(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.FmtText, v: Bool) {
  // set_upper@8441
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(v: other, _: other): other {
  // parseNone@8584
  return v.1.parseNone(v.0, reg1);
}

static function <none>(o: ui.comp.FmtText, v: other) {
  // set_maxSize@8440
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.FmtText, v: Float) {
  o.maxSizeScaleLimit = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

