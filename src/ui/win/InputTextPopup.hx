// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$InputTextPopup extends hl.Class {
  var ref: domkit.CompInputTextPopup;

  dynamic function __constructor__(desc: <none>, props: <none>, choices: other, current: hl.types.ArrayObj, callb: other, validate: Function, _: Function) {
    if (current == null) {
    }
    if (this.onClose == null) {
      // closure : onClose@18916
      this.onClose = this.onClose;
    }
    this.title = title;
    this.desc = desc;
    if (props != null) {
    }
    if (null != null) {
    }
    this.maxLen = 64;
    if (props != null) {
    }
    if (null != null) {
    }
    this.inputText = null;
    this.callb = callb;
    this.choices = choices;
    this.current = 0;
    this.validate = validate;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.InputTextPopup extends ui.Window {
  var callb: Function;
  var title: <none>;
  var desc: <none>;
  var maxLen: Int;
  var choices: hl.types.ArrayObj;
  var current: other;
  var validate: Function;
  var inputText: <none>;
  var choice: ui.comp.Select;
  var textInput: h2d.TextInput;
  var submitButton: ui.comp.Button;
  static var ref: domkit.CompInputTextPopup;

  dynamic function onClose() {
    this.callb(null);
  }

  static function __constructor__(title: ui.win.InputTextPopup, desc: <none>, props: <none>, choices: other, current: hl.types.ArrayObj, callb: other, validate: Function, _: Function) {
    if (current == null) {
    }
    if (this.onClose == null) {
      // closure : onClose@18916
      this.onClose = this.onClose;
    }
    this.title = title;
    this.desc = desc;
    if (props != null) {
    }
    if (null != null) {
    }
    this.maxLen = 64;
    if (props != null) {
    }
    if (null != null) {
    }
    this.inputText = null;
    this.callb = callb;
    this.choices = choices;
    this.current = 0;
    this.validate = validate;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    this.choice = null;
    this.textInput = null;
    this.submitButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("input-text-popup", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("input-text-popup", null);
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup form"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    if (this.choices != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "choice";
      new dynobj@10325()["id"] = "choice";
      // createNew@3842
      tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.choice = tmp.obj;
      while (this.choices.length > 0) {
        if (this.choices.length <= 0) {
          var c = null;
        }
        c = this.choices.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sel"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
    }
    if (this.choices == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text-input"});
      this.textInput = tmp.obj;
      // closure : onTextChange@18913
      tmp.obj.onChange = this.onTextChange;
      // closure : onKeyDown@18914
      tmp.obj.onKeyDown = this.onKeyDown;
    }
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
    alloc_array([missing expr], 2)[1] = $Texts.ui_submit;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "submitButton"});
    this.submitButton = tmp.obj;
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24317
    tmp.obj.onClick = (_: other) -> {
      // onResult@18915
      reg0.1.onResult(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ui_cancel;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24318
    tmp.obj.onClick = (_: other) -> {
      // onResult@18915
      reg0.1.onResult(reg0.0);
    };
    // set_enableModal@10234
    // set_enableClose@10232
    if (this.textInput != null) {
      if (this.inputText != null) {
        // set_text@12331
        this.textInput.selectionRange = {length: this.inputText.length, start: 0};
      }
      // focus@12341
      this.textInput.focus();
    }
    // onTextChange@18913
    this.onTextChange();
    if (this.current != null) {
      if (this.choice != null) {
        // set_index@18921
        this.current = null;
      }
    }
  }

  function onTextChange() {
    if (this.textInput != null) {
      // substr@8
      // set_text@12331
    }
    if (this.validate != null) {
      var err = this.validate(this.textInput.text);
      if (err == null) {
      }
      // set_enable@8663
      // set_tipText@8648
    }
  }

  function onKeyDown(_: hxd.Event) {
    if (e.keyCode != 13) {
    }
    if (e.keyCode == 108) {
      if (this.submitButton.enable) {
        // onResult@18915
        this.onResult(true);
      }
    }
  }

  function onResult(_: Bool) {
    if (!b) {
      this.callb(null);
    } else {
      if (this.choice != null) {
        if (this.choices.length <= this.choice.index) {
        }
        this.callb(this.choices.array[this.choice.index]);
      } else {
        if (this.textInput.text.length == 0) {
        }
        this.callb(this.textInput.text);
      }
    }
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }
}

static function <none>(_: other) {
  // onResult@18915
  reg0.1.onResult(reg0.0);
}

static function <none>(_: other) {
  // onResult@18915
  reg0.1.onResult(reg0.0);
}

