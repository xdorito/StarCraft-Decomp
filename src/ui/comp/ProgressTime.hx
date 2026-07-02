// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$ProgressTime extends hl.Class {
  var ref: domkit.CompProgressTime;

  dynamic function __constructor__(parent: Float, _: h2d.Object) {
    this.slow = false;
    this.active = true;
    this.current = -1;
    this.duration = -1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.bar = null;
    this.remaining = null;
    this.total = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("progress-time", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("progress-time", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = 0;
    alloc_array([missing expr], 3)[2] = duration;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "bar"});
    this.bar = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "remaining";
    new dynobj@10325()["id"] = "remaining";
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.remaining = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "total"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "total"});
    this.total = tmp4.obj;
    // formatTime@20759
    // set_text@8414
    // set_duration@23107
  }
}

class ui.comp.ProgressTime extends ui.comp.Element {
  var duration: Float;
  var current: Float;
  var active: Bool;
  var slow: Bool;
  var bar: ui.comp.ProgressBar;
  var remaining: ui.comp.FmtText;
  var total: ui.comp.FmtText;
  static var ref: domkit.CompProgressTime;

  static function __constructor__(duration: ui.comp.ProgressTime, parent: Float, _: h2d.Object) {
    this.slow = false;
    this.active = true;
    this.current = -1;
    this.duration = -1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.bar = null;
    this.remaining = null;
    this.total = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("progress-time", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("progress-time", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = 0;
    alloc_array([missing expr], 3)[2] = duration;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "bar"});
    this.bar = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "remaining";
    new dynobj@10325()["id"] = "remaining";
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.remaining = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "total"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "total"});
    this.total = tmp4.obj;
    // formatTime@20759
    // set_text@8414
    // set_duration@23107
  }

  function set_duration(_: Float): Float {
    if (this.duration == v) {
      return v;
    }
    // set_max@8688
    // formatTime@20759
    // set_text@8414
    // set_visible@3102
    // set_visible@3102
    this.duration = v;
    return v;
  }

  function set_current(_: Float): Float {
    if (this.current == v) {
      return v;
    }
    return this.current;
    // set_value@8689
    // formatTime@20759
    // set_text@8414
    this.current = v;
    return v;
  }

  function set_active(_: Bool): Bool {
    if (this.active == b) {
      return b;
    }
    // toggleClass@3797
    this.dom.toggleClass("inactive", !b);
    this.active = b;
    return b;
  }

  function set_slow(_: Bool): Bool {
    if (this.slow == b) {
      return b;
    }
    // toggleClass@3797
    this.dom.toggleClass("slow", b);
    this.slow = b;
    return b;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ProgressTime {
  return new ui.comp.ProgressTime@14946(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

