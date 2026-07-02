// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$Confirm extends hl.Class {
  var ref: domkit.CompConfirm;

  dynamic function __constructor__(callb: <none>, texts: Function, _: other) {
    this.confirmText = text;
    this.callb = callb;
    this.texts = texts;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.Confirm extends ui.Window {
  var confirmText: <none>;
  var callb: Function;
  var texts: other;
  var isLarge: Bool;
  var text: h2d.Flow;
  var yes: ui.comp.Button;
  var no: ui.comp.Button;
  static var ref: domkit.CompConfirm;

  static function __constructor__(text: ui.win.Confirm, callb: <none>, texts: Function, _: other) {
    this.confirmText = text;
    this.callb = callb;
    this.texts = texts;
    // __constructor__@10257
    __constructor__(this);
  }

  function set_isLarge(_: Bool): Bool {
    this.isLarge = b;
    // toggleClass@3797
    this.dom.toggleClass("large", b);
    return b;
  }

  function onResult(_: Bool) {
    if (this.callb != null) {
      this.callb(b);
      this.callb = null;
    }
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }

  function init() {
    // init@10236
    this.init();
    if (this.texts != null) {
    }
    var title = if (null != null) {
      null;
    } else {
      $Texts.ui_confirm_title;
    };
    if (this.texts != null) {
    }
    var textYes = if (null != null) {
      null;
    } else {
      $Texts.ui_yes;
    };
    if (this.texts != null) {
    }
    var textNo = if (null != null) {
      null;
    } else {
      $Texts.ui_no;
    };
    this.text = null;
    this.yes = null;
    this.no = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("confirm", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("confirm", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gtitle gh1"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = textYes;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "yes"});
    this.yes = tmp.obj;
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@19763
    tmp.obj.onClick = (_: other) -> {
      // onResult@15786
      reg0.1.onResult(reg0.0);
    };
    if (this.callb != null) {
      if (textNo != "") {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = textNo;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "no"});
        this.no = tmp.obj;
        // closure capture
        <construct0>().0 = false;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@19764
        tmp.obj.onClick = (_: other) -> {
          // onResult@15786
          reg0.1.onResult(reg0.0);
        };
      }
    }
    // set_enableModal@10234
    // set_enableClose@10232
    if (this.closeButton != null) {
      if (this.closeButton.parent != null) {
        this.closeButton.parent.visible(this.closeButton);
      }
    }
  }

  function onRemove() {
    if (this.callb != null) {
      this.callb(false);
    }
    // onRemove@10245
    this.onRemove();
  }
}

static function <none>(_: other) {
  // onResult@15786
  reg0.1.onResult(reg0.0);
}

static function <none>(_: other) {
  // onResult@15786
  reg0.1.onResult(reg0.0);
}

