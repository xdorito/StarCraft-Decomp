// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.ItemIcon extends h2d.Bitmap {
  var cur: st.ItemBase;
  var durabilityBar: ui.comp.SimpleBar;
  var : other;
  static var ref: domkit.CompItemIcon;

  static function __constructor__(it: ui.comp.ItemIcon, parent: st.ItemBase, _: h2d.Object) {
    // __constructor__@10268
    __constructor__(this, null, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-icon", null);
    }
    // set@14115
    this.set(it);
  }

  function updateDurability() {
    // getDurability@6676
    var d = this.cur.getDurability();
    var rd = this.cur.<field7>();
    if (d > 0) {
    }
    if (d == rd) {
      if (this.durabilityBar != null) {
        if (this.durabilityBar != null) {
          if (this.durabilityBar.parent != null) {
            this.durabilityBar.parent.visible(this.durabilityBar);
          }
        }
        this.durabilityBar = null;
      }
      return;
    }
    if (this.durabilityBar == null) {
      this.durabilityBar = new ui.comp.SimpleBar@2232(this);
      // addClass@3794
      this.durabilityBar.dom.addClass("durability");
    }
    // set_progress@14116
  }

  function set(_: st.ItemBase) {
    if (this.cur != null) {
      // get_type@1433
      var t = get_type(this.cur.inf);
      while (t != null) {
        // removeClass@3796
        this.dom.removeClass(t.id);
        // get_parent@1599
        t = get_parent(t);
      }
    }
    this.cur = it;
    if (it == null) {
      return;
    }
    // getInfo@6670
    var inf = it.getInfo();
    var icon = if (inf.icon != null) {
      inf.icon;
    } else {
      // get_type@1433
      get_type(inf).icon;
    };
    var color = inf.color;
    // getTile@13707
    // set_tile@10266
    // getShader@3334
    var sh = this.getShader(shaders.$ColorRemap);
    if (color != null) {
      if (sh == null) {
        sh = new shaders.ColorRemap@13431(null);
        // addShader@3336
      }
      // textureFromCDB@21120
      sh.gradient__ = textureFromCDB(color, 64);
    } else {
      if (sh != null) {
        // removeShader@3337
      }
    }
    if (inf.props.iconLevel != null) {
      var tmp = this.dom;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (inf.props.iconLevel == null) {
      } else {
        // string@388
      }
      // __add__@21
      // appendClasses@3805
      tmp.appendClasses("lv lv" + string(inf.props.iconLevel), null);
    }
    // get_type@1433
    t = get_type(it.inf);
    while (t != null) {
      // addClass@3794
      this.dom.addClass(t.id);
      // get_parent@1599
      t = get_parent(t);
    }
    // updateDurability@14114
    this.updateDurability();
  }
}

class ui.comp.SimpleBar extends h2d.Bitmap {
  var progress: Float;
  var gaugeIcon: h2d.Bitmap;
  var : other;
  static var ref: domkit.CompSimpleBar;

  static function __constructor__(parent: ui.comp.SimpleBar, _: h2d.Object) {
    this.progress = 1;
    // __constructor__@10268
    __constructor__(this, null, parent);
    this.gaugeIcon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("simple-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("simple-bar", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "gaugeIcon";
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.gaugeIcon = tmp1.obj;
  }

  function set_progress(_: Float): Float {
    this.progress = p;
    return p;
  }

  function sync(_: h2d.RenderContext) {
    // sync@3118
    this.sync(ctx);
    var p = -9;
    p = 9;
    p = this.progress;
    // set_width@10264
  }
}

class ui.comp.$SimpleBar extends hl.Class {
  var ref: domkit.CompSimpleBar;

  dynamic function __constructor__(_: h2d.Object) {
    this.progress = 1;
    // __constructor__@10268
    __constructor__(this, null, parent);
    this.gaugeIcon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("simple-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("simple-bar", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "gaugeIcon";
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.gaugeIcon = tmp1.obj;
  }
}

class ui.comp.$ItemIcon extends hl.Class {
  var ref: domkit.CompItemIcon;

  dynamic function __constructor__(parent: st.ItemBase, _: h2d.Object) {
    // __constructor__@10268
    __constructor__(this, null, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-icon", null);
    }
    // set@14115
    this.set(it);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemIcon {
  return new ui.comp.ItemIcon@2231(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.SimpleBar {
  return new ui.comp.SimpleBar@2232(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

