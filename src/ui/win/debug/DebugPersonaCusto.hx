// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugPersonaCusto extends hl.Class {
  var ref: domkit.CompDebugPersonaCusto;

  dynamic function __constructor__() {
    // get_game@8357
    this.appearance = this.get_game().me.persona.appearance;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.debug.DebugPersonaCusto extends ui.Window {
  var appearance: other;
  var woman: ui.comp.Checkbox;
  var face: ui.comp.Number;
  var faceColor: ui.comp.Number;
  var hair: ui.comp.Select;
  var hairColor: ui.comp.Select;
  var eyeColor: ui.comp.Select;
  var custoNpc: ui.comp.Select;
  var validate: ui.comp.Button;
  static var ref: domkit.CompDebugPersonaCusto;

  static function __constructor__(_: ui.win.debug.DebugPersonaCusto) {
    // get_game@8357
    this.appearance = this.get_game().me.persona.appearance;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function init() {
    // getFaceCount@14451
    var faceCount = getFaceCount(this.appearance.woman);
    var colorCount = getSkinColorCount();
    this.woman = null;
    this.face = null;
    this.faceColor = null;
    this.hair = null;
    this.hairColor = null;
    this.eyeColor = null;
    this.custoNpc = null;
    this.validate = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-persona-custo", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-persona-custo", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "entry"});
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
    tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "woman"});
    this.woman = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "entry"});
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
    tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "face"});
    this.face = tmp.obj;
    // set_minValue@19671
    // set_maxValue@19670
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "entry"});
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
    tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "faceColor"});
    this.faceColor = tmp.obj;
    // set_minValue@19671
    // set_maxValue@19670
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "entry"});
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
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hair"});
    this.hair = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "entry"});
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
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hairColor"});
    this.hairColor = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "entry"});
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
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "eyeColor"});
    this.eyeColor = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "entry"});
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
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "custoNpc"});
    this.custoNpc = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "Validate";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "validate"});
    this.validate = tmp.obj;
    // closure : <none>@22127
    var createOptions = (select: ui.comp.Select, options: hl.types.ArrayObj, getField: Function) -> {
      var selected = -1;
      while (options.length > 0) {
        if (options.length <= 0) {
          var o = null;
        }
        o = options.array[0];
        var i = 0;
        i++;
        var text = new ui.comp.FmtText@1123(null);
        // set_text@8414
        // add@18917
        select.add(text);
        if (o == getField()) {
          selected = i;
        }
      }
      // set_index@18921
    };
    // getHairOptions@14452
    // closure : <none>@22128
    createOptions(this.hair, getHairOptions(this.appearance.woman, null), reg1.<none>);
    // alloc_array@333
    // <none>@334
    while (getHairColorOptions().length > 0) {
      if (getHairColorOptions().length <= 0) {
      }
      0++;
      // push@64
    }
    // closure : <none>@22129
    createOptions(this.hairColor, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    while (getEyeColorOptions().length > 0) {
      if (getEyeColorOptions().length <= 0) {
      }
      0++;
      // push@64
    }
    // closure : <none>@22130
    reg31(this.eyeColor, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    while ($Data.custo.all.length > 0) {
      reg29++;
      if ($Data.custo.all.length <= 0) {
        var c = null;
      }
      c = $Data.custo.all.array[0];
      if (c.group == 0) {
        // push@64
      }
    }
    // closure : <none>@22131
    reg39(this.custoNpc, <none>(alloc_array([missing expr], 0)), this.<none>);
    // set_checked@15378
    // set_value@19660
    // set_value@19660
    // closure : <none>@22132
    var refreshCusto = (o: Dynamic, setField: Function) -> {
      // check@14
      var t = if (ui.comp.$FmtText.check(o)) {
        o;
      } else {
        null;
      };
      if (t == null) {
        return;
      }
      setField(t.text);
    };
    // closure : <none>@22133
    this.woman.onChange = this.<none>;
    // closure : <none>@22134
    this.face.onChange = this.<none>;
    // closure : <none>@22135
    this.faceColor.onChange = this.<none>;
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = refreshCusto;
    // closure : <none>@22136
    this.hair.onChange = (o: other, _: Int) -> {
      // getObject@18918
      // closure : <none>@22137
      o.1(o.0.hair.getObject(reg1), (s: other, _: <none>) -> {
        if (reg2 != "None") {
        }
        if (reg2 == "Delete") {
        }
        s.0.appearance.hair = null;
      });
    };
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = refreshCusto;
    // closure : <none>@22138
    this.hairColor.onChange = (o: other, _: Int) -> {
      // getObject@18918
      // closure : <none>@22139
      o.1(o.0.hairColor.getObject(reg1), (s: other, _: <none>) -> {
        if (reg2 != "None") {
        }
        if (reg2 == "Delete") {
        }
        s.0.appearance.hairColor = null;
      });
    };
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = refreshCusto;
    // closure : <none>@22140
    this.eyeColor.onChange = (o: other, _: Int) -> {
      // getObject@18918
      // closure : <none>@22141
      o.1(o.0.eyeColor.getObject(reg1), (s: other, _: <none>) -> {
        if (reg2 != "None") {
        }
        if (reg2 == "Delete") {
        }
        s.0.appearance.eyeColor = null;
      });
    };
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = refreshCusto;
    // closure : <none>@22142
    this.custoNpc.onChange = (o: other, _: Int) -> {
      // getObject@18918
      // closure : <none>@22143
      o.1(o.0.custoNpc.getObject(reg1), (s: other, _: <none>) -> {
        if (reg2 != "None") {
        }
        if (reg2 == "Delete") {
        }
        // resolve@551
        if ($Data.custo.resolve(null, null, null) != null) {
        }
        // fromKind@2125
        s.0.appearance.custo = fromKind(null);
      });
    };
    // addChild@3103
    reg1.addChild(this.validate);
    // closure : onValidate@22125
    this.validate.onClick = reg1.onValidate;
  }

  function onValidate() {
    // get_game@8357
    // closure : <none>@22144
    // setAppearance@10186
    this.get_game().me.persona.setAppearance(this.appearance, null, this.<none>);
  }
}

static function <none>(select: ui.comp.Select, options: hl.types.ArrayObj, getField: Function) {
  var selected = -1;
  while (options.length > 0) {
    if (options.length <= 0) {
      var o = null;
    }
    o = options.array[0];
    var i = 0;
    i++;
    var text = new ui.comp.FmtText@1123(null);
    // set_text@8414
    // add@18917
    select.add(text);
    if (o == getField()) {
      selected = i;
    }
  }
  // set_index@18921
}

static function <none>(_: ui.win.debug.DebugPersonaCusto): <none> {
  return reg0.appearance.hair;
}

static function <none>(_: ui.win.debug.DebugPersonaCusto): <none> {
  return reg0.appearance.hairColor;
}

static function <none>(_: ui.win.debug.DebugPersonaCusto): <none> {
  return reg0.appearance.eyeColor;
}

static function <none>(_: ui.win.debug.DebugPersonaCusto): <none> {
  // get@2123
  if (get(reg0.appearance.custo) != null) {
  }
  return null;
}

static function <none>(o: Dynamic, setField: Function) {
  // check@14
  var t = if (ui.comp.$FmtText.check(o)) {
    o;
  } else {
    null;
  };
  if (t == null) {
    return;
  }
  setField(t.text);
}

static function <none>(b: ui.win.debug.DebugPersonaCusto, _: Bool) {
  b.appearance.woman = reg1;
  // rebuild@10243
  b.rebuild();
}

static function <none>(_: ui.win.debug.DebugPersonaCusto) {
  reg0.appearance.face = reg0.face.value;
}

static function <none>(_: ui.win.debug.DebugPersonaCusto) {
  reg0.appearance.faceColor = reg0.faceColor.value;
}

static function <none>(s: other, _: <none>) {
  if (reg2 != "None") {
  }
  if (reg2 == "Delete") {
  }
  s.0.appearance.hair = null;
}

static function <none>(o: other, _: Int) {
  // getObject@18918
  // closure : <none>@22137
  o.1(o.0.hair.getObject(reg1), (s: other, _: <none>) -> {
    if (reg2 != "None") {
    }
    if (reg2 == "Delete") {
    }
    s.0.appearance.hair = null;
  });
}

static function <none>(s: other, _: <none>) {
  if (reg2 != "None") {
  }
  if (reg2 == "Delete") {
  }
  s.0.appearance.hairColor = null;
}

static function <none>(o: other, _: Int) {
  // getObject@18918
  // closure : <none>@22139
  o.1(o.0.hairColor.getObject(reg1), (s: other, _: <none>) -> {
    if (reg2 != "None") {
    }
    if (reg2 == "Delete") {
    }
    s.0.appearance.hairColor = null;
  });
}

static function <none>(s: other, _: <none>) {
  if (reg2 != "None") {
  }
  if (reg2 == "Delete") {
  }
  s.0.appearance.eyeColor = null;
}

static function <none>(o: other, _: Int) {
  // getObject@18918
  // closure : <none>@22141
  o.1(o.0.eyeColor.getObject(reg1), (s: other, _: <none>) -> {
    if (reg2 != "None") {
    }
    if (reg2 == "Delete") {
    }
    s.0.appearance.eyeColor = null;
  });
}

static function <none>(s: other, _: <none>) {
  if (reg2 != "None") {
  }
  if (reg2 == "Delete") {
  }
  // resolve@551
  if ($Data.custo.resolve(null, null, null) != null) {
  }
  // fromKind@2125
  s.0.appearance.custo = fromKind(null);
}

static function <none>(o: other, _: Int) {
  // getObject@18918
  // closure : <none>@22143
  o.1(o.0.custoNpc.getObject(reg1), (s: other, _: <none>) -> {
    if (reg2 != "None") {
    }
    if (reg2 == "Delete") {
    }
    // resolve@551
    if ($Data.custo.resolve(null, null, null) != null) {
    }
    // fromKind@2125
    s.0.appearance.custo = fromKind(null);
  });
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(b: ui.win.debug.DebugPersonaCusto, _: Bool) {
  // tryClose@10240
  // get_game@8357
  if (null == null) {
  } else {
    // closure : <none>@22191
  }
  // getWindow@13701
  if (b.get_game().ui.getWindow(ui.win.menu.$PlayerInfo, null.<none>) != null) {
    // refreshModelView@22146
    b.get_game().ui.getWindow(ui.win.menu.$PlayerInfo, null.<none>).refreshModelView();
  }
}

