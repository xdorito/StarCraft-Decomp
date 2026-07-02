// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$Numpad extends hl.Class {
  var ref: domkit.CompNumpad;

  dynamic function __constructor__(_: <none>) {
    if (this.onValidate == null) {
      // closure : onValidate@25199
      this.onValidate = this.onValidate;
    }
    // __constructor__@10257
    __constructor__(this);
    this.answer = answer;
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ui.win.elt.Numpad extends ui.Window {
  var answer: <none>;
  var index: Int;
  var num: ui.comp.FmtText;
  var btn: hl.types.ArrayObj;
  var backBtn: ui.comp.Button;
  var valBtn: ui.comp.Button;
  static var ref: domkit.CompNumpad;

  dynamic function onValidate(_: Bool) {}

  static function __constructor__(answer: ui.win.elt.Numpad, _: <none>) {
    if (this.onValidate == null) {
      // closure : onValidate@25199
      this.onValidate = this.onValidate;
    }
    // __constructor__@10257
    __constructor__(this);
    this.answer = answer;
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function init() {
    // init@10236
    this.init();
    var text = "____";
    this.num = null;
    // alloc_array@333
    // <none>@334
    this.btn = <none>(alloc_array([missing expr], 0));
    this.backBtn = null;
    this.valBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("numpad", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("numpad", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "num";
    new dynobj@10325()["id"] = "num";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.num = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "7";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25201
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "8";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25202
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "9";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25203
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "4";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25204
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "5";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25205
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "6";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25206
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "1";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25207
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "2";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25208
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "3";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25209
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "Back";
    alloc_array([missing expr], 2)[1] = "";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "back-btn"});
    this.backBtn = tmp.obj;
    // closure : back@25197
    tmp.obj.onClick = this.back;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "0";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "btn"});
    // push@64
    // closure : <none>@25210
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "Validate";
    alloc_array([missing expr], 2)[1] = "";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "val-btn"});
    this.valBtn = tmp.obj;
    // closure : validate@25198
    tmp.obj.onClick = this.validate;
    // set_enable@8663
    // set_enable@8663
  }

  function pressNum(_: <none>) {
    var cur = this.num.text;
    // indexOf@5
    if (cur.indexOf("_", null) == -1) {
      return;
    }
    // substring@9
    var prev = cur.substring(0, this.index);
    // substring@9
    var post = cur.substring(this.index + 1, null);
    // __add__@21
    // __add__@21
    // set_text@8414
    this.index++;
    this.index = this.index;
    // indexOf@5
    var completed = if (this.num.text.indexOf("_", null) == -1) {
      true;
    } else {
      false;
    };
    if (completed) {
      while (this.btn.length > 0) {
        if (this.btn.length <= 0) {
          var b = null;
        }
        b = this.btn.array[0];
        0++;
        // set_enable@8663
      }
    }
    // set_enable@8663
    // set_enable@8663
  }

  function back() {
    var cur = this.num.text;
    this.index--;
    this.index = this.index;
    if (0 > this.index) {
      this.index = 0;
    }
    // substring@9
    var prev = cur.substring(0, this.index);
    // substring@9
    var post = cur.substring(this.index + 1, null);
    // __add__@21
    // __add__@21
    // set_text@8414
    while (this.btn.length > 0) {
      if (this.btn.length <= 0) {
        var b = null;
      }
      b = this.btn.array[0];
      0++;
      // set_enable@8663
    }
    // set_enable@8663
    if (this.index != 0) {
    }
    // set_enable@8663
  }

  function validate() {
    if (this.num.text == this.answer) {
      this.onValidate(true);
    } else {
      this.onValidate(false);
    }
  }
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("7");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("8");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("9");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("4");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("5");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("6");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("1");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("2");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("3");
}

static function <none>(_: ui.win.elt.Numpad) {
  // pressNum@25196
  reg0.pressNum("0");
}

