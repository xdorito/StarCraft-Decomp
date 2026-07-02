// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.HostileLock extends ui.Window {
  var icon: ui.comp.Icon;
  var tf_warn: ui.comp.FmtText;
  static var ref: domkit.CompHostileLock;

  static function __constructor__(_: ui.win.ship.HostileLock) {
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    this.icon = null;
    this.tf_warn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hostile-lock", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hostile-lock", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "LockWarning";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tf_warn";
    new dynobj@10325()["id"] = "tf_warn";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tf_warn = tmp.obj;
    // set_text@8414
  }

  function sync(_: h2d.RenderContext) {
    // sync@8362
    this.sync(ctx);
    // math_cos@16700
    this.alpha = 0.5 + math_cos(ctx.time * 8) * 0.5;
  }
}

class ui.win.ship.$HostileLock extends hl.Class {
  var ref: domkit.CompHostileLock;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

