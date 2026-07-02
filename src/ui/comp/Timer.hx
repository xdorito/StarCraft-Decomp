// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$Timer extends hl.Class {
  var ref: domkit.CompTimer;

  dynamic function __constructor__(parent: Float, _: h2d.Object) {
    this.autoRebuild = false;
    this.curT = -2147483648;
    // __constructor__@8666
    __constructor__(this, parent);
    this.timeVal = time;
    this.time = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("timer", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("timer", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "time";
    new dynobj@10325()["id"] = "time";
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.time = tmp1.obj;
    // updateTime@19986
    this.updateTime();
  }
}

class ui.comp.Timer extends ui.comp.Element {
  var timeVal: Float;
  var curT: Int;
  var isRealTime: Bool;
  var autoRebuild: Bool;
  var time: ui.comp.FmtText;
  static var ref: domkit.CompTimer;

  static function __constructor__(time: ui.comp.Timer, parent: Float, _: h2d.Object) {
    this.autoRebuild = false;
    this.curT = -2147483648;
    // __constructor__@8666
    __constructor__(this, parent);
    this.timeVal = time;
    this.time = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("timer", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("timer", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "time";
    new dynobj@10325()["id"] = "time";
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.time = tmp1.obj;
    // updateTime@19986
    this.updateTime();
  }

  function set_isRealTime(_: Bool): Bool {
    this.isRealTime = v;
    // updateTime@19986
    this.updateTime();
    return v;
  }

  function updateTime() {
    if (this.isRealTime) {
      // getTime@418
    } else {
      // get_game@8357
      if (this.get_game() != null) {
      }
    }
    var dt = this.timeVal - null;
    if (this.isRealTime) {
      dt = dt / 1000;
    }
    if (this.autoRebuild) {
      // getWindow@8358
      var w = this.getWindow(null);
      if (w != null) {
        w.lineHeight();
      }
    }
    dt = 0;
    var it = dt;
    if (it != this.curT) {
      this.curT = it;
      // formatTime@20759
      // set_text@8414
    }
  }

  function draw(_: h2d.RenderContext) {
    // draw@3117
    this.draw(ctx);
    // updateTime@19986
    this.updateTime();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Timer {
  return new ui.comp.Timer@12472(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

