// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugCombatView extends hl.Class {
  var ref: domkit.CompDebugCombatView;

  dynamic function __constructor__(parent: st.Combat, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@21764
      this.onClick = this.onClick;
    }
    this.expand = false;
    this.combat = c;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.debug.$DebugCombats extends hl.Class {
  var ref: domkit.CompDebugCombats;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.DebugCombatView extends ui.comp.DynElement {
  var combat: st.Combat;
  var expand: Bool;
  var combatInfo: ui.comp.FmtText;
  static var ref: domkit.CompDebugCombatView;

  dynamic function onClick() {
    this.expand = !this.expand;
    // rebuild@15473
    this.rebuild();
  }

  static function __constructor__(c: ui.win.debug.DebugCombatView, parent: st.Combat, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@21764
      this.onClick = this.onClick;
    }
    this.expand = false;
    this.combat = c;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // init@15471
    this.init();
    this.combatInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-combat-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-combat-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "combat-info";
    new dynobj@10325()["id"] = "combat-info";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.combatInfo = tmp.obj;
    if (this.expand) {
      // closure : <none>@21768
      // registerCheckRebuild@15472
      if (this.registerCheckRebuild(this.<none>) == null) {
      }
      while (this.registerCheckRebuild(this.<none>).array.length > 0) {
        reg21++;
        if (this.registerCheckRebuild(this.<none>).array.length <= 0) {
          var p = null;
        }
        p = this.registerCheckRebuild(this.<none>).array.array[0];
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "participants-info"});
        // __add__@21
        // set_text@8414
      }
    }
  }

  function sync(_: h2d.RenderContext) {
    // getFactions@10995
    var factions = this.combat.getFactions();
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // set_text@8414
    if (factions.length <= 1) {
      // __add__@21
      // set_text@8414
    }
    // sync@8661
    this.sync(ctx);
  }
}

class ui.win.debug.DebugCombats extends ui.Window {
  static var ref: domkit.CompDebugCombats;

  static function __constructor__(_: ui.win.debug.DebugCombats) {
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-combats", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-combats", null);
    }
    // closure : <none>@21774
    // registerCheckRebuild@10254
    while (this.registerCheckRebuild(this.<none>).length > 0) {
      if (this.registerCheckRebuild(this.<none>).length <= 0) {
        var c = null;
      }
      c = this.registerCheckRebuild(this.<none>).array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = c;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("debug-combat-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
  }
}

static function <none>(_: ui.win.debug.DebugCombatView): hxbit.ArrayProxyData {
  return reg0.combat.participants;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugCombatView {
  return new ui.win.debug.DebugCombatView@13866(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: st.State): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.win.debug.DebugCombats): hl.types.ArrayObj {
  // get_game@8357
  if (null == null) {
  } else {
    // closure : <none>@21775
  }
  // getStates@4955
  return reg0.get_game().getStates(st.$Combat, null.<none>);
}

