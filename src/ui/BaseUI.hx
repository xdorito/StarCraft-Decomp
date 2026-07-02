// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.BaseUI {
  var s2d: h2d.Scene;
  var root: h2d.Flow;
  var rootArrows: h2d.Flow;
  var rootHuds: h2d.Object;
  var rootPopups: h2d.Object;
  var layout: ui.comp.Layout;
  var style: h2d.domkit.Style;
  var windows: hl.types.ArrayObj;
  var regularElapsed: Float;
  var currentTip: ui.comp.tip.TipContent;
  var isGalaxy: Bool;
  static var CURSORS: haxe.ds.StringMap;
  static var DEFAULT_FONTS: haxe.ds.StringMap;
  static var CURSOR_INIT: Bool;
  static var RES_ICON_CACHE: haxe.ds.StringMap;
  static var current: ui.BaseUI;

  static function makeIcon(id: <none>, build: Function): h2d.Tile {
    // get@532
    var t = ui.$BaseUI.RES_ICON_CACHE.get(id);
    if (t != null) {
      // isDisposed@8461
      if (!t.isDisposed()) {
        return t;
      }
    }
    var ico = build();
    // applyStyle@3795
    ico.dom.applyStyle(ui.$BaseUI.current.style);
    var b = ico.parentContainer(null, null);
    [missing expr][0] = [unknown enum variant];
    var tex = new h3d.mat.Texture@340([missing expr], [missing expr], [missing expr], null);
    tex = new h3d.mat.Texture@340();
    // set@533
    ui.$BaseUI.RES_ICON_CACHE.set(id, [missing expr]);
    return [missing expr];
  }

  static function resolveFont(fnt: h2d.Font, txt: h2d.Text): h2d.Font {
    var lang = getLang();
    if (lang != "zh") {
    }
    var fid = if (lang == "ru") {
      1;
    } else {
      0;
    };
    var val = txt.text;
    if (val != null) {
      if (val.length > 0) {
        // charCodeAt@3
        // isCJKRU@18894
        if (!isCJKRU(val.charCodeAt(0))) {
          // charCodeAt@3
          // isCJKRU@18894
        }
        if (isCJKRU(val.charCodeAt(val.length - 1))) {
          fid = 1;
        }
      }
    }
    if (fnt.subFonts.length <= fid) {
      fid = 0;
    }
    if (fnt.subFonts.length <= fid) {
    }
    return fnt.subFonts.array[fid];
  }

  static function loadImage(url: <none>): h2d.Tile {
    if (url == null) {
      return null;
    }
    // split@7
    var parts = url.split("/");
    // shift@66
    var base = parts.shift();
    // shift@66
    var kind = parts.shift();
    if (base == null) {
      return null;
    }
    if (base != null) {
      if (base.length == 4) {
        // string_compare@2484
      }
    }
    if (string_compare(base.bytes, "farm", base.length) != 0) {
      if (base != null) {
        if (base.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(base.bytes, "icon", base.length) != 0) {
      if (base != null) {
        if (base.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(base.bytes, "item", base.length) != 0) {
      if (base != null) {
        if (base.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(base.bytes, "poi", base.length) != 0) {
      if (base != null) {
        if (base.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(base.bytes, "res", base.length) != 0) {
      return null;
      // resolve@551
      var inf = $Data.farm.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      var it = new st.ItemPlant@11614([missing expr]);
      // closure : <none>@18905
      // makeIcon@13720
      var t = makeIcon(inf.id, it.<none>);
      // scaleToSize@8471
      t.scaleToSize(24, 24);
      return t;
      // resolve@551
      inf = $Data.icon.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      // getTile@13707
      t = ui.$BaseUI.current.getTile(inf.icon);
      if (t != null) {
      }
      if (null != null) {
        if (t != null) {
          // scaleToSize@8471
          t.scaleToSize(22, 22);
        }
      }
      return t;
      // resolve@551
      inf = $Data.item.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      // closure : <none>@18906
      // makeIcon@13720
      t = makeIcon(inf.id, inf.<none>);
      // scaleToSize@8471
      t.scaleToSize(24, 24);
      return t;
      // resolve@551
      inf = $Data.resource.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      // shift@66
      // parseInt@389
      var index = parseInt(parts.shift());
      // __add__@21
      // __add__@21
      if (index == null) {
      } else {
        // string@388
      }
      // __add__@21
      // closure capture
      <construct0>().0 = inf;
      // closure capture
      <construct0>().1 = index;
      // closure : <none>@18907
      // makeIcon@13720
      t = makeIcon("_" + inf.id + "@" + string(index), (_: other) -> {
        return new ui.comp.ResourceIcon@2268(reg0.0.id, reg0.1, null);
      });
      // math_ceil@621
      // scaleToSize@8471
      t.scaleToSize(math_ceil(t.width * 26 / t.height), 26);
      return t;
    }
    // resolve@551
    inf = $Data.resource.resolve(kind, true, null);
    if (inf == null) {
      return null;
    }
    // __add__@21
    // closure : <none>@18908
    // makeIcon@13720
    t = makeIcon("_" + inf.id, inf.<none>);
    // math_ceil@621
    // scaleToSize@8471
    t.scaleToSize(math_ceil(t.width * 26 / t.height), 26);
    return t;
  }

  static function loadFont(name: <none>): h2d.Font {
    // get@532
    var fnt = ui.$BaseUI.DEFAULT_FONTS.get(name);
    if (fnt == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ui/BaseUI.hx";
      new dynobj@10325()["lineNumber"] = 251;
      new dynobj@10325()["className"] = "ui.BaseUI";
      new dynobj@10325()["methodName"] = "loadFont";
      trace("Missing font " + name);
      fnt = get();
      // set@533
      ui.$BaseUI.DEFAULT_FONTS.set(name, fnt);
    }
    return fnt;
  }

  static function __constructor__(s2d: ui.BaseUI, _: h2d.Scene) {
    this.isGalaxy = false;
    this.regularElapsed = 0;
    // alloc_array@333
    // <none>@334
    this.windows = <none>(alloc_array([missing expr], 0));
    this.s2d = s2d;
    this.root = new h2d.Flow@1073(null);
    // create@3841
    this.root.dom = create("flow", this.root, {class: "root"});
    // set_fillHeight@8316
    this.layout = new ui.comp.Layout@2217(this.root);
    if (ui.$BaseUI.current != null) {
      this.style = ui.$BaseUI.current.style;
    } else {
      this.style = new h2d.domkit.Style@2220();
      // loadStyle@13697
      this.loadStyle();
    }
    if (ui.$BaseUI.current == null) {
      ui.$BaseUI.current = this;
    }
    // addObject@12397
    this.style.addObject(this.root);
    // add@3148
    s2d.add(this.root, 4, null);
    // closure : loadFont@13718
    h2d.$HtmlText.defaultLoadFont = (name: <none>) -> {
      // get@532
      var fnt = ui.$BaseUI.DEFAULT_FONTS.get(name);
      if (fnt == null) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/ui/BaseUI.hx";
        new dynobj@10325()["lineNumber"] = 251;
        new dynobj@10325()["className"] = "ui.BaseUI";
        new dynobj@10325()["methodName"] = "loadFont";
        trace("Missing font " + name);
        fnt = get();
        // set@533
        ui.$BaseUI.DEFAULT_FONTS.set(name, fnt);
      }
      return fnt;
    };
    // closure : formatText@18909
    h2d.$HtmlText.defaultFormatText = (text: <none>) -> {
      if (text == null) {
        return "(null)";
      }
      // trim@15799
      text = trim(text);
      // formatHtmlRec@20767
      text = formatHtmlRec(text, null);
      // replace@614
      text = lib.$Tools.formatText_SPACES.replace(text, "<br/>");
      // split@7
      // join@61
      text = text.split("€").join("<img src="item/Credits"/>");
      // split@7
      // join@61
      text = text.split("…").join("...");
      return text;
    };
    // closure : loadImage@13719
    h2d.$HtmlText.defaultLoadImage = (url: <none>) -> {
      if (url == null) {
        return null;
      }
      // split@7
      var parts = url.split("/");
      // shift@66
      var base = parts.shift();
      // shift@66
      var kind = parts.shift();
      if (base == null) {
        return null;
      }
      if (base != null) {
        if (base.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(base.bytes, "farm", base.length) != 0) {
        if (base != null) {
          if (base.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(base.bytes, "icon", base.length) != 0) {
        if (base != null) {
          if (base.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(base.bytes, "item", base.length) != 0) {
        if (base != null) {
          if (base.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(base.bytes, "poi", base.length) != 0) {
        if (base != null) {
          if (base.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(base.bytes, "res", base.length) != 0) {
        return null;
        // resolve@551
        var inf = $Data.farm.resolve(kind, true, null);
        if (inf == null) {
          return null;
        }
        var it = new st.ItemPlant@11614([missing expr]);
        // closure : <none>@18905
        // makeIcon@13720
        var t = makeIcon(inf.id, it.<none>);
        // scaleToSize@8471
        t.scaleToSize(24, 24);
        return t;
        // resolve@551
        inf = $Data.icon.resolve(kind, true, null);
        if (inf == null) {
          return null;
        }
        // getTile@13707
        t = ui.$BaseUI.current.getTile(inf.icon);
        if (t != null) {
        }
        if (null != null) {
          if (t != null) {
            // scaleToSize@8471
            t.scaleToSize(22, 22);
          }
        }
        return t;
        // resolve@551
        inf = $Data.item.resolve(kind, true, null);
        if (inf == null) {
          return null;
        }
        // closure : <none>@18906
        // makeIcon@13720
        t = makeIcon(inf.id, inf.<none>);
        // scaleToSize@8471
        t.scaleToSize(24, 24);
        return t;
        // resolve@551
        inf = $Data.resource.resolve(kind, true, null);
        if (inf == null) {
          return null;
        }
        // shift@66
        // parseInt@389
        var index = parseInt(parts.shift());
        // __add__@21
        // __add__@21
        if (index == null) {
        } else {
          // string@388
        }
        // __add__@21
        // closure capture
        <construct0>().0 = inf;
        // closure capture
        <construct0>().1 = index;
        // closure : <none>@18907
        // makeIcon@13720
        t = makeIcon("_" + inf.id + "@" + string(index), (_: other) -> {
          return new ui.comp.ResourceIcon@2268(reg0.0.id, reg0.1, null);
        });
        // math_ceil@621
        // scaleToSize@8471
        t.scaleToSize(math_ceil(t.width * 26 / t.height), 26);
        return t;
      }
      // resolve@551
      inf = $Data.resource.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      // __add__@21
      // closure : <none>@18908
      // makeIcon@13720
      t = makeIcon("_" + inf.id, inf.<none>);
      // math_ceil@621
      // scaleToSize@8471
      t.scaleToSize(math_ceil(t.width * 26 / t.height), 26);
      return t;
    };
    // closure : resolveFont@13716
    h2d.$Text.resolveSubFont = (fnt: h2d.Font, txt: h2d.Text) -> {
      var lang = getLang();
      if (lang != "zh") {
      }
      var fid = if (lang == "ru") {
        1;
      } else {
        0;
      };
      var val = txt.text;
      if (val != null) {
        if (val.length > 0) {
          // charCodeAt@3
          // isCJKRU@18894
          if (!isCJKRU(val.charCodeAt(0))) {
            // charCodeAt@3
            // isCJKRU@18894
          }
          if (isCJKRU(val.charCodeAt(val.length - 1))) {
            fid = 1;
          }
        }
      }
      if (fnt.subFonts.length <= fid) {
        fid = 0;
      }
      if (fnt.subFonts.length <= fid) {
      }
      return fnt.subFonts.array[fid];
    };
    // onResize@13710
    this.onResize();
    // closure : _onSetCursor@13717
    hxd.$System.setCursor = (c: other) -> {
      // onSetCursor@13686
      ui.$BaseUI.current.onSetCursor(c);
    };
    this.rootHuds = new h2d.Object@425(null);
    // create@3841
    this.rootHuds.dom = create("object", this.rootHuds, null);
    // add@3148
    s2d.add(this.rootHuds, 2, null);
    // addObject@12397
    this.style.addObject(this.rootHuds);
    this.rootArrows = new h2d.Flow@1073(null);
    // create@3841
    this.rootArrows.dom = create("flow", this.rootArrows, {class: "root-arrows"});
    // add@3148
    s2d.add(this.rootArrows, 1, null);
    // addObject@12397
    this.style.addObject(this.rootArrows);
    this.rootPopups = new h2d.Flow@1073(null);
    // create@3841
    this.rootPopups.dom = create("flow", this.rootPopups, {class: "root-popups"});
    // add@3148
    s2d.add(this.rootPopups, 5, null);
    // addObject@12397
    this.style.addObject(this.rootPopups);
    // setLang@13693
    this.setLang();
  }

  static function _onSetCursor(c: other) {
    // onSetCursor@13686
    ui.$BaseUI.current.onSetCursor(c);
  }

  function playSfx(params: <none>, _: haxe.ds.StringMap): shiro.audio.SoundObject {
    // play@16634
    return play(kind, null, params);
  }

  function dispose() {
    // set_allowInspect@12408
    if (ui.$BaseUI.current == this) {
      ui.$BaseUI.current = null;
    }
    // copy@78
    while (this.style.currentObjects.copy().length > 0) {
      if (this.style.currentObjects.copy().length <= 0) {
        var o = null;
      }
      o = this.style.currentObjects.copy().array[0];
      0++;
      // getScene@3101
      if (o.getScene() == this.s2d) {
        // removeObject@12398
        this.style.removeObject(o);
      }
    }
  }

  function getMousePos(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447([missing expr], [missing expr]);
  }

  function onSetCursor(_: other) {
    switch (c.constructorIndex) {
      default:
        var ik = null;
      case 0:
        ik = "DefaultCursor";
      case 1:
        ik = "ButtonCursor";
      case 2:
        ik = "GrapCursor";
    }
    if (ik != null) {
      // getCursor@13688
      c = this.getCursor(ik);
    }
    // setNativeCursor@16496
    setNativeCursor(c);
  }

  function loadCursor(offsetX: other, offsetY: other, _: other): other {
    offsetX = if (offsetX == null) {
      0;
    } else {
      offsetX;
    };
    offsetY = if (offsetY == null) {
      0;
    } else {
      offsetY;
    };
    var w = if (inf.width != null) {
      inf.width;
    } else {
      1;
    };
    var h = if (inf.height != null) {
      inf.height;
    } else {
      1;
    };
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    var key = inf.file + ":" + w + ":" + h + ":" + inf.x + ":" + inf.y + ":" + offsetX + ":" + offsetY;
    // get@532
    var c = ui.$BaseUI.CURSORS.get(key);
    if (c != null) {
      return c;
    }
    // load@14468
    // toImage@11788
    // getPixels@7797
    // sub@2903
    var img = sub(load(inf.file).toImage().getPixels([unknown enum variant], null), inf.x * inf.size, inf.y * inf.size, reg14 * inf.size, reg14 * inf.size);
    var bmp = new hxd.BitmapData@384(img.width, img.height);
    // setPixels@2947
    bmp.setPixels(img);
    [missing expr][0] = bmp;
    c = Custom(new hxd.CustomCursor@420([missing expr], 0, reg14, reg14));
    return c;
  }

  function getCursor(_: <none>): other {
    // get@532
    var inf = $Data.icon.byId.get(kind);
    if (inf.props.cursor != null) {
    }
    if (inf.props.cursor != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    // loadCursor@13687
    return this.loadCursor(inf.icon, 0, 0);
  }

  function message(title: <none>, vars: <none>, onOk: Dynamic, _: Function): ui.win.Confirm {
    // closure : <none>@18910
    if (title != null) {
    }
    return new ui.win.Confirm@10462(text, onOk.<none>, {no: "", title: $Texts.ui_message_title, yes: $Texts.ui_continue_btn});
  }

  function confirm(vars: <none>, onOk: Dynamic, _: Function): ui.win.Confirm {
    // get@532
    var inf = $Data.icon.byId.get(text);
    text = if (inf.props.confirmText != null) {
      inf.props.confirmText;
    } else {
      inf.text;
    };
    if (vars != null) {
      // fields@15986
      while (fields(vars).length > 0) {
        if (fields(vars).length <= 0) {
          var v = null;
        }
        v = fields(vars).array[0];
        0++;
        // __add__@21
        // __add__@21
        // split@7
        // field@15987
        // string@388
        // __add__@21
        // join@61
        text = text.split("::" + v + "::").join("" + string(field(vars, v)));
      }
    }
    // closure : <none>@18911
    var w = new ui.win.Confirm@10462(text, onOk.<none>, null);
    return w;
  }

  function ask(onText: <none>, onCancel: Function, validate: Function, props: Function, _: other) {
    // get@532
    var inf = $Data.icon.byId.get(kind);
    // closure capture
    <construct0>().0 = onText;
    // closure capture
    <construct0>().1 = onCancel;
    // closure : <none>@18929
  }

  function chooseValue(values: <none>, onChoice: hl.types.ArrayObj, onCancel: Function, _: Function) {
    // get@532
    var inf = $Data.icon.byId.get(text);
    // alloc_array@333
    // <none>@334
    while (values.length > 0) {
      if (values.length <= 0) {
        var v = null;
      }
      v = values.array[0];
      0++;
      // push@64
    }
    // closure capture
    <construct0>().0 = values;
    // closure capture
    <construct0>().1 = onChoice;
    // closure capture
    <construct0>().2 = onCancel;
    // closure : <none>@18930
  }

  function setLang() {
    var lang = getLang();
    if (lang != "zh") {
    }
    if (lang != "ru") {
    }
    // toggleClass@3797
    this.layout.dom.toggleClass("cjk", true);
  }

  function onCdbReload() {
    ui.$BaseUI.RES_ICON_CACHE = new haxe.ds.StringMap@137();
    // copy@78
    while (this.windows.copy().length > 0) {
      if (this.windows.copy().length <= 0) {
        var w = null;
      }
      w = this.windows.copy().array[0];
      0++;
      w.lineHeight();
    }
  }

  function setTip(anchor: h2d.Object, _: h2d.Object): ui.comp.tip.TipContent {
    // removeTip@13696
    this.removeTip(null);
    // check@14
    var tip = if (ui.comp.tip.$TipContent.check(elt)) {
      elt;
    } else {
      null;
    };
    if (tip == null) {
      tip = new ui.comp.tip.TipContent@2222(elt, null);
    }
    tip.anchor = anchor;
    // check@14
    elt = if (ui.comp.$Element.check(anchor)) {
      anchor;
    } else {
      null;
    };
    if (elt != null) {
      tip.position = elt.tipPosition;
    }
    this.currentTip = tip;
    if (elt != null) {
      if (elt.dom != null) {
        // getClasses@3790
        var c = elt.dom.getClasses().iterator();
        while (c.hasNext()) {
          c = c.next();
          // __add__@21
          // toString@18093
          // __add__@21
          // addClass@3794
          tip.dom.addClass(elt.dom.component.name + "-" + toString(c));
        }
      }
    }
    // add@3148
    this.s2d.add(tip, 7, null);
    // addObject@12397
    this.style.addObject(tip);
    return tip;
  }

  function removeTip(_: h2d.Object) {
    if (this.currentTip != null) {
      if (anchor != null) {
      }
      if (this.currentTip.anchor == anchor) {
        if (!$Main.PREFS.keepTips) {
          if (this.currentTip != null) {
            if (this.currentTip.parent != null) {
              this.currentTip.parent.visible(this.currentTip);
            }
          }
          // removeObject@12398
          this.style.removeObject(this.currentTip);
          this.currentTip = null;
        }
      }
    }
  }

  function loadStyle() {
    // alloc_array@333
    // loadCache@11798
    alloc_array([missing expr], 2)[0] = get_loader().loadCache("ui/style/fonts.less", hxd.res.$Resource);
    // loadCache@11798
    alloc_array([missing expr], 2)[1] = get_loader().loadCache("ui/style/common.less", hxd.res.$Resource);
    // <none>@334
    // loadComponents@12389
    this.style.loadComponents("ui/style", <none>(alloc_array([missing expr], 2)));
    // closure : loadDefaults@13698
    this.style.onReload = this.loadDefaults;
    // loadDefaults@13698
    this.loadDefaults();
  }

  function loadDefaults() {
    var parser = new h2d.domkit.CustomParser@1467();
    while (this.style.data.rules.length > 0) {
      if (this.style.data.rules.length <= 0) {
        var r = null;
      }
      r = this.style.data.rules.array[0];
      0++;
      // toString@18093
      if (toString(r.cl.id) != null) {
        if (toString(r.cl.id) != null) {
          if (toString(r.cl.id).length == 12) {
            // string_compare@2484
          }
        }
        if (string_compare(toString(r.cl.id).bytes, "defaultFonts", toString(r.cl.id).length) != 0) {
          if (toString(r.cl.id) != null) {
            if (toString(r.cl.id).length == 11) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(toString(r.cl.id).bytes, "defaultTags", toString(r.cl.id).length) != 0) {
          break;
          while (r.style.length > 0) {
            if (r.style.length <= 0) {
              var s = null;
            }
            s = r.style.array[0];
            0++;
            if (s.p.name == "font") {
              // parseFont@8607
              var font = parser.parseFont(s.value);
              // toString@18093
              // set@533
              ui.$BaseUI.DEFAULT_FONTS.set(toString(r.cl.className), font);
            }
          }
          break;
        }
        while (r.style.length > 0) {
          if (r.style.length <= 0) {
            s = null;
          }
          s = r.style.array[0];
          0++;
          if (s.p.name == "tags") {
            // parseTagDefinitions@8618
            var tags = parser.parseTagDefinitions(s.value);
            while (tags.length > 0) {
              if (tags.length <= 0) {
                var t = null;
              }
              t = tags.array[0];
              0++;
              // defineDefaultHtmlTag@8437
              defineDefaultHtmlTag(t.name, t.color, t.font);
            }
          }
        }
      }
    }
  }

  function getModal(): ui.Window {
    while (this.windows.length > 0) {
      var i = 0;
      i++;
      if (this.windows.length <= this.windows.length - 1 - i) {
        var w = null;
      }
      w = this.windows.array[this.windows.length - 1 - i];
      // get_enableModal@10233
      if (!w.get_enableModal()) {
        // isOfType@387
      }
      if (isOfType(w, ui.win.menu.$MenuWindow)) {
        return w;
      }
    }
    return null;
  }

  function hasModal(): Bool {
    // getModal@13699
    if (this.getModal() != null) {
    }
    return false;
  }

  function getWindow(f: hl.Class, _: Function): ui.Window {
    while (this.windows.length > 0) {
      if (this.windows.length <= 0) {
        var w = null;
      }
      w = this.windows.array[0];
      0++;
      // check@14
      if (cl.check(w)) {
        var winst = w;
      }
      winst = null;
      if (winst != null) {
        if (f != null) {
        }
        if (f(winst)) {
          return winst;
        }
      }
    }
    return null;
  }

  function getWindows(f: hl.Class, _: Function): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var res = <none>(alloc_array([missing expr], 0));
    while (this.windows.length > 0) {
      if (this.windows.length <= 0) {
        var w = null;
      }
      w = this.windows.array[0];
      0++;
      // check@14
      if (cl.check(w)) {
        var winst = w;
      }
      winst = null;
      if (winst != null) {
        if (f != null) {
        }
        if (f(winst)) {
          // push@64
        }
      }
    }
    return res;
  }

  function closeDialog() {
    if (null == null) {
    } else {
      // closure : <none>@18950
    }
    // getWindow@13701
    if (this.getWindow(ui.win.$Dialog, null.<none>) != null) {
      if (this.getWindow(ui.win.$Dialog, null.<none>) != null) {
        if (this.getWindow(ui.win.$Dialog, null.<none>).parent != null) {
          this.getWindow(ui.win.$Dialog, null.<none>).parent.visible(this.getWindow(ui.win.$Dialog, null.<none>));
        }
      }
    }
  }

  function toggleWindow(state: hl.Class, _: other): ui.Window {
    // getWindow@13701
    var w = this.getWindow(cl, null);
    if (w != null) {
      if (state != null) {
        if (state == true) {
          return w;
        }
      }
      if (w != null) {
        if (w.parent != null) {
          w.parent.visible(w);
        }
      }
      return null;
    }
    if (state != null) {
      if (state == false) {
        return null;
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createInstance@16368
    return createInstance(cl, alloc(<none>(alloc_array([missing expr], 0)), true));
  }

  function rebuildWindow(_: hl.Class) {
    // getWindow@13701
    var w = this.getWindow(cl, null);
    if (w != null) {
      w.lineHeight();
    }
  }

  function getIcon(_: <none>): h2d.Tile {
    // get@532
    var inf = $Data.icon.byId.get(i).icon;
    if (inf == null) {
      return null;
    }
    // getTile@13707
    return this.getTile(inf);
  }

  function getTile(_: other): h2d.Tile {
    if (tilePos == null) {
      // fromColor@8485
      return fromColor(16711935, 16, 16, null);
    }
    // load@14468
    // toTile@11786
    var t = load(tilePos.file).toTile();
    var sz = tilePos.size;
    if (tilePos.width == null) {
    }
    if (tilePos.height == null) {
    }
    // sub@8464
    return sub(t, tilePos.x * sz, tilePos.y * sz, tilePos.width * sz, tilePos.height * sz, null, null);
  }

  function text(parent: <none>, _: other): ui.comp.FmtText {
    var t = new ui.comp.FmtText@1123(null);
    // set_text@8414
    if (parent != null) {
    }
    return t;
  }

  function isSmallWindow(): Bool {
    if (1900 > this.s2d.width) {
    }
    return false;
  }

  function onResize() {
    // isSmallWindow@13709
    var small = this.isSmallWindow();
    // toggleClass@3797
    this.root.dom.toggleClass("small-window", small);
    var engine = h3d.$Engine.CURRENT;
    var scaleRatio = engine.height / 1080;
    var defScale = if (1600 <= engine.height) {
      1.5;
    } else {
      1;
    };
    if (scaleRatio > 1) {
      defScale = 1;
    }
    if ($Main.PREFS.scaleUI != null) {
    }
    // set_scaleMode@3165
    while (this.windows.length > 0) {
      if (this.windows.length <= 0) {
        var w = null;
      }
      w = this.windows.array[0];
      0++;
      // toggleClass@3797
      w.dom.toggleClass("small-window", small);
      w.overflow();
    }
  }

  function isValidScaleUI(_: Float): Bool {
    var engine = h3d.$Engine.CURRENT;
    var scaleRatio = engine.height / 1080;
    var zoomLevel = scaleRatio * scaleUI;
    return false;
    return false;
  }

  function updateUI(_: Float) {
    this.regularElapsed = this.regularElapsed + dt;
    var ET = 0.5;
    // regularUpdate@13713
    this.regularUpdate(ET);
    this.regularElapsed = this.regularElapsed - ET;
    while (this.windows.length > 0) {
      if (this.windows.length <= 0) {
        var w = null;
      }
      w = this.windows.array[0];
      0++;
      w.paddingLeft(dt);
    }
    // syncStyle@13714
    this.syncStyle();
  }

  function regularUpdate(_: Float) {
    while (this.windows.length > 0) {
      if (this.windows.length <= 0) {
        var w = null;
      }
      w = this.windows.array[0];
      0++;
      w.paddingRight(dt);
    }
  }

  function syncStyle() {
    // sync@12399
  }

  function onGlobalKey(_: hxd.Event) {
    while (this.windows.length > 0) {
      var i = 0;
      i++;
      if (this.windows.length <= this.windows.length - 1 - i) {
        var w = null;
      }
      w = this.windows.array[this.windows.length - 1 - i];
      if (w.colWidth(e)) {
        break;
      }
    }
  }
}

class ui.$BaseUI extends hl.Class {
  var CURSORS: haxe.ds.StringMap;
  var DEFAULT_FONTS: haxe.ds.StringMap;
  var CURSOR_INIT: Bool;
  var RES_ICON_CACHE: haxe.ds.StringMap;
  var current: ui.BaseUI;

  dynamic function makeIcon(build: Function): h2d.Tile {
    // get@532
    var t = ui.$BaseUI.RES_ICON_CACHE.get(id);
    if (t != null) {
      // isDisposed@8461
      if (!t.isDisposed()) {
        return t;
      }
    }
    var ico = build();
    // applyStyle@3795
    ico.dom.applyStyle(ui.$BaseUI.current.style);
    var b = ico.parentContainer(null, null);
    [missing expr][0] = [unknown enum variant];
    var tex = new h3d.mat.Texture@340([missing expr], [missing expr], [missing expr], null);
    tex = new h3d.mat.Texture@340();
    // set@533
    ui.$BaseUI.RES_ICON_CACHE.set(id, [missing expr]);
    return [missing expr];
  }

  dynamic function resolveFont(txt: h2d.Text): h2d.Font {
    var lang = getLang();
    if (lang != "zh") {
    }
    var fid = if (lang == "ru") {
      1;
    } else {
      0;
    };
    var val = txt.text;
    if (val != null) {
      if (val.length > 0) {
        // charCodeAt@3
        // isCJKRU@18894
        if (!isCJKRU(val.charCodeAt(0))) {
          // charCodeAt@3
          // isCJKRU@18894
        }
        if (isCJKRU(val.charCodeAt(val.length - 1))) {
          fid = 1;
        }
      }
    }
    if (fnt.subFonts.length <= fid) {
      fid = 0;
    }
    if (fnt.subFonts.length <= fid) {
    }
    return fnt.subFonts.array[fid];
  }

  dynamic function loadImage(): h2d.Tile {
    if (url == null) {
      return null;
    }
    // split@7
    var parts = url.split("/");
    // shift@66
    var base = parts.shift();
    // shift@66
    var kind = parts.shift();
    if (base == null) {
      return null;
    }
    if (base != null) {
      if (base.length == 4) {
        // string_compare@2484
      }
    }
    if (string_compare(base.bytes, "farm", base.length) != 0) {
      if (base != null) {
        if (base.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(base.bytes, "icon", base.length) != 0) {
      if (base != null) {
        if (base.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(base.bytes, "item", base.length) != 0) {
      if (base != null) {
        if (base.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(base.bytes, "poi", base.length) != 0) {
      if (base != null) {
        if (base.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(base.bytes, "res", base.length) != 0) {
      return null;
      // resolve@551
      var inf = $Data.farm.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      var it = new st.ItemPlant@11614([missing expr]);
      // closure : <none>@18905
      // makeIcon@13720
      var t = makeIcon(inf.id, it.<none>);
      // scaleToSize@8471
      t.scaleToSize(24, 24);
      return t;
      // resolve@551
      inf = $Data.icon.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      // getTile@13707
      t = ui.$BaseUI.current.getTile(inf.icon);
      if (t != null) {
      }
      if (null != null) {
        if (t != null) {
          // scaleToSize@8471
          t.scaleToSize(22, 22);
        }
      }
      return t;
      // resolve@551
      inf = $Data.item.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      // closure : <none>@18906
      // makeIcon@13720
      t = makeIcon(inf.id, inf.<none>);
      // scaleToSize@8471
      t.scaleToSize(24, 24);
      return t;
      // resolve@551
      inf = $Data.resource.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      // shift@66
      // parseInt@389
      var index = parseInt(parts.shift());
      // __add__@21
      // __add__@21
      if (index == null) {
      } else {
        // string@388
      }
      // __add__@21
      // closure capture
      <construct0>().0 = inf;
      // closure capture
      <construct0>().1 = index;
      // closure : <none>@18907
      // makeIcon@13720
      t = makeIcon("_" + inf.id + "@" + string(index), (_: other) -> {
        return new ui.comp.ResourceIcon@2268(reg0.0.id, reg0.1, null);
      });
      // math_ceil@621
      // scaleToSize@8471
      t.scaleToSize(math_ceil(t.width * 26 / t.height), 26);
      return t;
    }
    // resolve@551
    inf = $Data.resource.resolve(kind, true, null);
    if (inf == null) {
      return null;
    }
    // __add__@21
    // closure : <none>@18908
    // makeIcon@13720
    t = makeIcon("_" + inf.id, inf.<none>);
    // math_ceil@621
    // scaleToSize@8471
    t.scaleToSize(math_ceil(t.width * 26 / t.height), 26);
    return t;
  }

  dynamic function loadFont(): h2d.Font {
    // get@532
    var fnt = ui.$BaseUI.DEFAULT_FONTS.get(name);
    if (fnt == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ui/BaseUI.hx";
      new dynobj@10325()["lineNumber"] = 251;
      new dynobj@10325()["className"] = "ui.BaseUI";
      new dynobj@10325()["methodName"] = "loadFont";
      trace("Missing font " + name);
      fnt = get();
      // set@533
      ui.$BaseUI.DEFAULT_FONTS.set(name, fnt);
    }
    return fnt;
  }

  dynamic function __constructor__(_: h2d.Scene) {
    this.isGalaxy = false;
    this.regularElapsed = 0;
    // alloc_array@333
    // <none>@334
    this.windows = <none>(alloc_array([missing expr], 0));
    this.s2d = s2d;
    this.root = new h2d.Flow@1073(null);
    // create@3841
    this.root.dom = create("flow", this.root, {class: "root"});
    // set_fillHeight@8316
    this.layout = new ui.comp.Layout@2217(this.root);
    if (ui.$BaseUI.current != null) {
      this.style = ui.$BaseUI.current.style;
    } else {
      this.style = new h2d.domkit.Style@2220();
      // loadStyle@13697
      this.loadStyle();
    }
    if (ui.$BaseUI.current == null) {
      ui.$BaseUI.current = this;
    }
    // addObject@12397
    this.style.addObject(this.root);
    // add@3148
    s2d.add(this.root, 4, null);
    // closure : loadFont@13718
    h2d.$HtmlText.defaultLoadFont = (name: <none>) -> {
      // get@532
      var fnt = ui.$BaseUI.DEFAULT_FONTS.get(name);
      if (fnt == null) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/ui/BaseUI.hx";
        new dynobj@10325()["lineNumber"] = 251;
        new dynobj@10325()["className"] = "ui.BaseUI";
        new dynobj@10325()["methodName"] = "loadFont";
        trace("Missing font " + name);
        fnt = get();
        // set@533
        ui.$BaseUI.DEFAULT_FONTS.set(name, fnt);
      }
      return fnt;
    };
    // closure : formatText@18909
    h2d.$HtmlText.defaultFormatText = (text: <none>) -> {
      if (text == null) {
        return "(null)";
      }
      // trim@15799
      text = trim(text);
      // formatHtmlRec@20767
      text = formatHtmlRec(text, null);
      // replace@614
      text = lib.$Tools.formatText_SPACES.replace(text, "<br/>");
      // split@7
      // join@61
      text = text.split("€").join("<img src="item/Credits"/>");
      // split@7
      // join@61
      text = text.split("…").join("...");
      return text;
    };
    // closure : loadImage@13719
    h2d.$HtmlText.defaultLoadImage = (url: <none>) -> {
      if (url == null) {
        return null;
      }
      // split@7
      var parts = url.split("/");
      // shift@66
      var base = parts.shift();
      // shift@66
      var kind = parts.shift();
      if (base == null) {
        return null;
      }
      if (base != null) {
        if (base.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(base.bytes, "farm", base.length) != 0) {
        if (base != null) {
          if (base.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(base.bytes, "icon", base.length) != 0) {
        if (base != null) {
          if (base.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(base.bytes, "item", base.length) != 0) {
        if (base != null) {
          if (base.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(base.bytes, "poi", base.length) != 0) {
        if (base != null) {
          if (base.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(base.bytes, "res", base.length) != 0) {
        return null;
        // resolve@551
        var inf = $Data.farm.resolve(kind, true, null);
        if (inf == null) {
          return null;
        }
        var it = new st.ItemPlant@11614([missing expr]);
        // closure : <none>@18905
        // makeIcon@13720
        var t = makeIcon(inf.id, it.<none>);
        // scaleToSize@8471
        t.scaleToSize(24, 24);
        return t;
        // resolve@551
        inf = $Data.icon.resolve(kind, true, null);
        if (inf == null) {
          return null;
        }
        // getTile@13707
        t = ui.$BaseUI.current.getTile(inf.icon);
        if (t != null) {
        }
        if (null != null) {
          if (t != null) {
            // scaleToSize@8471
            t.scaleToSize(22, 22);
          }
        }
        return t;
        // resolve@551
        inf = $Data.item.resolve(kind, true, null);
        if (inf == null) {
          return null;
        }
        // closure : <none>@18906
        // makeIcon@13720
        t = makeIcon(inf.id, inf.<none>);
        // scaleToSize@8471
        t.scaleToSize(24, 24);
        return t;
        // resolve@551
        inf = $Data.resource.resolve(kind, true, null);
        if (inf == null) {
          return null;
        }
        // shift@66
        // parseInt@389
        var index = parseInt(parts.shift());
        // __add__@21
        // __add__@21
        if (index == null) {
        } else {
          // string@388
        }
        // __add__@21
        // closure capture
        <construct0>().0 = inf;
        // closure capture
        <construct0>().1 = index;
        // closure : <none>@18907
        // makeIcon@13720
        t = makeIcon("_" + inf.id + "@" + string(index), (_: other) -> {
          return new ui.comp.ResourceIcon@2268(reg0.0.id, reg0.1, null);
        });
        // math_ceil@621
        // scaleToSize@8471
        t.scaleToSize(math_ceil(t.width * 26 / t.height), 26);
        return t;
      }
      // resolve@551
      inf = $Data.resource.resolve(kind, true, null);
      if (inf == null) {
        return null;
      }
      // __add__@21
      // closure : <none>@18908
      // makeIcon@13720
      t = makeIcon("_" + inf.id, inf.<none>);
      // math_ceil@621
      // scaleToSize@8471
      t.scaleToSize(math_ceil(t.width * 26 / t.height), 26);
      return t;
    };
    // closure : resolveFont@13716
    h2d.$Text.resolveSubFont = (fnt: h2d.Font, txt: h2d.Text) -> {
      var lang = getLang();
      if (lang != "zh") {
      }
      var fid = if (lang == "ru") {
        1;
      } else {
        0;
      };
      var val = txt.text;
      if (val != null) {
        if (val.length > 0) {
          // charCodeAt@3
          // isCJKRU@18894
          if (!isCJKRU(val.charCodeAt(0))) {
            // charCodeAt@3
            // isCJKRU@18894
          }
          if (isCJKRU(val.charCodeAt(val.length - 1))) {
            fid = 1;
          }
        }
      }
      if (fnt.subFonts.length <= fid) {
        fid = 0;
      }
      if (fnt.subFonts.length <= fid) {
      }
      return fnt.subFonts.array[fid];
    };
    // onResize@13710
    this.onResize();
    // closure : _onSetCursor@13717
    hxd.$System.setCursor = (c: other) -> {
      // onSetCursor@13686
      ui.$BaseUI.current.onSetCursor(c);
    };
    this.rootHuds = new h2d.Object@425(null);
    // create@3841
    this.rootHuds.dom = create("object", this.rootHuds, null);
    // add@3148
    s2d.add(this.rootHuds, 2, null);
    // addObject@12397
    this.style.addObject(this.rootHuds);
    this.rootArrows = new h2d.Flow@1073(null);
    // create@3841
    this.rootArrows.dom = create("flow", this.rootArrows, {class: "root-arrows"});
    // add@3148
    s2d.add(this.rootArrows, 1, null);
    // addObject@12397
    this.style.addObject(this.rootArrows);
    this.rootPopups = new h2d.Flow@1073(null);
    // create@3841
    this.rootPopups.dom = create("flow", this.rootPopups, {class: "root-popups"});
    // add@3148
    s2d.add(this.rootPopups, 5, null);
    // addObject@12397
    this.style.addObject(this.rootPopups);
    // setLang@13693
    this.setLang();
  }

  dynamic function _onSetCursor() {
    // onSetCursor@13686
    ui.$BaseUI.current.onSetCursor(c);
  }
}

static function <none>(_: st.ItemPlant): h2d.Object {
  return new ui.comp.ItemIcon@2231(reg0, null);
}

static function <none>(_: other): h2d.Object {
  if (reg0.id == null) {
  }
  return new ui.comp.ItemIcon@2231(null, null);
}

static function <none>(_: other): h2d.Object {
  return new ui.comp.ResourceIcon@2268(reg0.0.id, reg0.1, null);
}

static function <none>(_: other): h2d.Object {
  return new ui.comp.ResourceIcon@2268(reg0.id, null, null);
}

static function <none>(b: Function, _: Bool) {
  if (b != null) {
    b();
  }
}

static function <none>(b: Function, _: Bool) {
  if (reg1) {
    b();
  }
}

static function <none>(text: other, _: <none>) {
  if (reg1 != null) {
    text.0(reg1);
  } else {
    if (text.1 != null) {
      text.1();
    }
  }
}

static function <none>(text: other, _: <none>) {
  if (reg1 != null) {
    while (text.0.length > 0) {
      if (text.0.length <= 0) {
      }
      0++;
      if (text.0.array[0].label == reg1) {
        break;
      }
    }
    text.1(text.0.array[0].value);
  } else {
    if (text.2 != null) {
      text.2();
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

