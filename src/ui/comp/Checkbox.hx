// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Checkbox extends ui.comp.Element {
  var checked: Bool;
  static var ref: domkit.CompCheckbox;

  dynamic function onChange(_: Bool) {}

  static function __constructor__(text: ui.comp.Checkbox, checked: <none>, parent: other, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@15379
      this.onChange = this.onChange;
    }
    this.checked = false;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("checkbox", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("checkbox", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "chk"});
    if (text != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // set_checked@15378
    // closure : <none>@20068
    this.onClick = this.<none>;
  }

  function toggle() {
    // set_checked@15378
    this.onChange(this.checked);
  }

  function set_checked(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("checked", b);
    this.checked = b;
    return b;
  }
}

class ui.comp.$Checkbox extends hl.Class {
  var ref: domkit.CompCheckbox;

  dynamic function __constructor__(checked: <none>, parent: other, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@15379
      this.onChange = this.onChange;
    }
    this.checked = false;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("checkbox", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("checkbox", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "chk"});
    if (text != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // set_checked@15378
    // closure : <none>@20068
    this.onClick = this.<none>;
  }
}

static function <none>(_: ui.comp.Checkbox) {
  if (!reg0.enable) {
    return;
  }
  // toggle@15377
  reg0.toggle();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Checkbox {
  return new ui.comp.Checkbox@2947(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

