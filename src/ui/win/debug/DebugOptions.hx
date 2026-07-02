// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugOptions extends hl.Class {
  var ref: domkit.CompDebugOptions;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.DebugOptions extends ui.Window {
  var gameOptions: h2d.Flow;
  var playerOptions: h2d.Flow;
  var shapesOptions: h2d.Flow;
  static var ref: domkit.CompDebugOptions;

  static function __constructor__(_: ui.win.debug.DebugOptions) {
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    reg1.init();
    this.gameOptions = null;
    this.playerOptions = null;
    this.shapesOptions = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-options", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-options", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "header"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "options-column"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "options";
    new dynobj@10325()["id"] = "gameOptions";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.gameOptions = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "options-column"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "options";
    new dynobj@10325()["id"] = "playerOptions";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.playerOptions = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "options-column"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "options";
    new dynobj@10325()["id"] = "shapesOptions";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shapesOptions = tmp.obj;
    // set_enableModal@10234
    // set_enableClose@10232
    // alloc_array@333
    // <none>@334
    var prefs = <none>(alloc_array([missing expr], 0));
    // fields@15986
    while (fields($Main.PREFS).length > 0) {
      if (fields($Main.PREFS).length <= 0) {
        var f = null;
      }
      f = fields($Main.PREFS).array[0];
      0++;
      // field@15987
      // isOfType@387
      if (isOfType(field($Main.PREFS, f), hl.BaseType)) {
        if (f == "admin") {
          continue;
        }
        // push@64
      }
    }
    // closure : <none>@22112
    if ((a: <none>, b: <none>) -> {
      if (b > a) {
        return -1;
      }
      if (a > b) {
        return 1;
      }
      return 0;
    } == null) {
    } else {
      // closure : <none>@22113
    }
    // sort@68
    prefs.sort((a: <none>, b: <none>) -> {
      if (b > a) {
        return -1;
      }
      if (a > b) {
        return 1;
      }
      return 0;
    }.<none>);
    while (prefs.length > 0) {
      if (prefs.length <= 0) {
        f = null;
      }
      f = prefs.array[0];
      0++;
      // field@15987
      var fieldValue = field($Main.PREFS, f);
      var checkbox = new ui.comp.Checkbox@2947(f, fieldValue, this.gameOptions);
      // closure capture
      <construct0>().0 = f;
      // closure capture
      <construct0>().1 = fieldValue;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@22114
      checkbox.onChange = (b: other, _: Bool) -> {
        // setField@15989
        setField($Main.PREFS, b.0, !b.1);
        savePrefs();
        // get_game@8357
        // onPrefsChange@4983
        b.2.get_game().onPrefsChange();
      };
    }
    // get_game@8357
    if (reg1.get_game().me != null) {
      // allEnums@16382
      while (allEnums(lib.utils.$PlayerCheatFlags).length > 0) {
        if (allEnums(lib.utils.$PlayerCheatFlags).length <= 0) {
          var e = null;
        }
        e = allEnums(lib.utils.$PlayerCheatFlags).array[0];
        0++;
        // enumConstructor@16378
        var flagName = enumConstructor(e);
        checkbox = new ui.comp.Checkbox@2947(flagName, isOfType(field($Main.PREFS, f), hl.BaseType), this.playerOptions);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = e;
        // closure : <none>@22115
        checkbox.onChange = (b: other, _: Bool) -> {
          // get_game@8357
          // setAdminFlag@15947
          // rebuild@10243
          b.0.rebuild();
        };
      }
      while (12 > 0) {
        e = 0;
        e++;
        if (e == 0) {
          continue;
        }
        // getName@22116
        flagName = getName(e);
        checkbox = new ui.comp.Checkbox@2947(flagName, isOfType(field($Main.PREFS, f), hl.BaseType), this.shapesOptions);
        // closure capture
        <construct0>().0 = e;
        // closure : <none>@22118
        checkbox.onChange = (b: other, _: Bool) -> {
          // setEnabled@22119
          setEnabled(b.0, reg1);
          savePrefs();
        };
      }
    }
  }
}

static function <none>(a: <none>, b: <none>): Int {
  if (b > a) {
    return -1;
  }
  if (a > b) {
    return 1;
  }
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(b: other, _: Bool) {
  // setField@15989
  setField($Main.PREFS, b.0, !b.1);
  savePrefs();
  // get_game@8357
  // onPrefsChange@4983
  b.2.get_game().onPrefsChange();
}

static function <none>(b: other, _: Bool) {
  // get_game@8357
  // setAdminFlag@15947
  // rebuild@10243
  b.0.rebuild();
}

static function <none>(b: other, _: Bool) {
  // setEnabled@22119
  setEnabled(b.0, reg1);
  savePrefs();
}

