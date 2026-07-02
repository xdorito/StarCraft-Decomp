// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.WarningElement extends ui.comp.BaseElement {
  var window: ui.win.Warning;
  var appearTime: Float;
  var duration: other;
  var keepFunc: Function;
  var text: ui.comp.FmtText;
  static var ref: domkit.CompWarningElement;

  static function __constructor__(win: ui.win.WarningElement, parent: ui.win.Warning, _: h2d.Object) {
    this.window = win;
    // __constructor__@8366
    __constructor__(this, parent);
    this.text = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("warning-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("warning-element", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco left"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco right"});
    // set_text@8414
  }

  function get_message(): <none> {
    return this.text.text;
  }

  function set_message(_: <none>): <none> {
    // set_text@8414
    return this.text.set_text(v);
  }

  function set(duration: <none>, keep: other, _: Function) {
    // set_text@8414
    this.duration = duration;
    this.keepFunc = keep;
    // get_game@8357
    this.appearTime = this.get_game().state.time;
  }

  function needRemove(): Bool {
    if (this.keepFunc != null) {
      return this.keepFunc();
    }
    // get_game@8357
    if (this.duration != null) {
    }
    return false;
  }

  function refresh() {
    // get_game@8357
    this.appearTime = this.get_game().state.time;
  }

  function keep() {
    // closure : <none>@27601
    this.keepFunc = () -> {
      return false;
    };
  }

  function stop() {
    // removeWarning@10700
    this.window.removeWarning(this);
  }
}

class ui.win.Warning extends ui.Window {
  var pool: hl.types.ArrayObj;
  var activeWarnings: hl.types.ArrayObj;
  var content: h2d.Flow;
  static var ref: domkit.CompWarning;

  static function __constructor__(_: ui.win.Warning) {
    // alloc_array@333
    // <none>@334
    this.activeWarnings = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pool = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
    // set_visible@10235
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    var i = this.activeWarnings.length;
    while (i > 0) {
      reg5--;
      if (this.activeWarnings.length <= reg5) {
        var w = null;
      }
      w = this.activeWarnings.array[reg5];
      // needRemove@10691
      if (w.needRemove()) {
        // removeWarning@10700
        this.removeWarning(w);
      }
    }
  }

  function add(duration: <none>, keep: other, _: Function): ui.win.WarningElement {
    // set_visible@10235
    // getWarning@10698
    var w = this.getWarning(msg);
    if (w != null) {
      // refresh@10692
      w.refresh();
    } else {
      // allocWarning@10699
      w = this.allocWarning();
      // set@10690
      w.set(msg, duration, keep);
      // addChild@3103
      this.content.addChild(w);
      // push@64
    }
    return w;
  }

  function clear() {
    var i = this.activeWarnings.length;
    while (i > 0) {
      reg4--;
      if (this.activeWarnings.length <= reg4) {
      }
      // removeWarning@10700
      this.removeWarning(this.activeWarnings.array[reg4]);
    }
  }

  function getWarning(_: <none>): ui.win.WarningElement {
    while (this.activeWarnings.length > 0) {
      if (this.activeWarnings.length <= 0) {
        var w = null;
      }
      w = this.activeWarnings.array[0];
      0++;
      // toLowerCase@1
      // toLowerCase@1
      if (w.text.text.toLowerCase() == msg.toLowerCase()) {
        return w;
      }
    }
    return null;
  }

  function allocWarning(): ui.win.WarningElement {
    if (this.pool.length > 0) {
      // pop@63
      return this.pool.pop();
    }
    return new ui.win.WarningElement@1097(this, null);
  }

  function removeWarning(_: ui.win.WarningElement) {
    // remove@74
    // push@64
    if (w != null) {
      if (w.parent != null) {
        w.parent.visible(w);
      }
    }
    if (this.activeWarnings.length == 0) {
      // set_visible@10235
    }
  }

  function init() {
    // init@10236
    this.init();
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("warning", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("warning", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "pivot"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
  }
}

class ui.win.$Warning extends hl.Class {
  var ref: domkit.CompWarning;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.activeWarnings = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pool = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
    // set_visible@10235
  }
}

class ui.win.$WarningElement extends hl.Class {
  var ref: domkit.CompWarningElement;

  dynamic function __constructor__(parent: ui.win.Warning, _: h2d.Object) {
    this.window = win;
    // __constructor__@8366
    __constructor__(this, parent);
    this.text = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("warning-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("warning-element", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco left"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco right"});
    // set_text@8414
  }
}

static function <none>(): Bool {
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.WarningElement {
  return new ui.win.WarningElement@1097(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

