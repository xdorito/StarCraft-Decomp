// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.ShipSkillsEditor extends ui.comp.Element {
  var skillEditorExploration: ui.comp.SkillsEditor;
  var skillEditorCombat: ui.comp.SkillsEditor;
  var btToggle: ui.comp.Button;
  static var ref: domkit.CompShipSkillsEditor;

  static function __constructor__(parent: ui.win.ship.ShipSkillsEditor, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.skillEditorExploration = null;
    this.skillEditorCombat = null;
    this.btToggle = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-skills-editor", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-skills-editor", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow subwin"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "current-skill-editor"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("skills-editor", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skillEditorExploration"});
    this.skillEditorExploration = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hide";
    new dynobj@10325()["id"] = "skillEditorCombat";
    // createNew@3842
    tmp = createNew("skills-editor", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.skillEditorCombat = tmp.obj;
    // get_game@8357
    // getAttribute@6927
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CycleSkillBar";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-toggle"});
    this.btToggle = tmp.obj;
    // closure : toggleSkillBars@15382
    tmp.obj.onClick = this.toggleSkillBars;
  }

  function toggleSkillBars() {
    // toggleClass@3797
    this.skillEditorExploration.dom.toggleClass("hide", null);
    // toggleClass@3797
    this.skillEditorCombat.dom.toggleClass("hide", null);
  }

  function get_exploration(): ui.comp.SkillsEditor {
    return this.skillEditorExploration;
  }

  function get_combat(): ui.comp.SkillsEditor {
    return this.skillEditorCombat;
  }
}

class ui.win.ship.$ShipSkillsEditor extends hl.Class {
  var ref: domkit.CompShipSkillsEditor;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.skillEditorExploration = null;
    this.skillEditorCombat = null;
    this.btToggle = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-skills-editor", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-skills-editor", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow subwin"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "current-skill-editor"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("skills-editor", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skillEditorExploration"});
    this.skillEditorExploration = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hide";
    new dynobj@10325()["id"] = "skillEditorCombat";
    // createNew@3842
    tmp = createNew("skills-editor", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.skillEditorCombat = tmp.obj;
    // get_game@8357
    // getAttribute@6927
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CycleSkillBar";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-toggle"});
    this.btToggle = tmp.obj;
    // closure : toggleSkillBars@15382
    tmp.obj.onClick = this.toggleSkillBars;
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.ShipSkillsEditor {
  return new ui.win.ship.ShipSkillsEditor@2936(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

