// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$CharacterCreation extends hl.Class {
  var ref: domkit.CompCharacterCreation;

  dynamic function __constructor__(_: ent.Element) {
    this.breakPose = false;
    this.selectedBodyType = [unknown enum variant];
    this.selectedTab = [unknown enum variant];
    this.element = element;
    // get_game@8357
    this.selected = this.get_game().me.persona.appearance;
    // __constructor__@10257
    __constructor__(this);
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
  }
}

class ui.win.CharacterCreation extends ui.Window {
  var selectedTab: other;
  var element: ent.Element;
  var selectedBodyType: other;
  var selected: other;
  var interact: h3d.scene.Interactive;
  var breakPose: Bool;
  var saveName: <none>;
  var outfits: h2d.Flow;
  var faces: h2d.Flow;
  var haircuts: h2d.Flow;
  var nameInput: h2d.TextInput;
  static var ref: domkit.CompCharacterCreation;

  static function __constructor__(element: ui.win.CharacterCreation, _: ent.Element) {
    this.breakPose = false;
    this.selectedBodyType = [unknown enum variant];
    this.selectedTab = [unknown enum variant];
    this.element = element;
    // get_game@8357
    this.selected = this.get_game().me.persona.appearance;
    // __constructor__@10257
    __constructor__(this);
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
  }

  function init() {
    // init@10236
    reg1.init();
    // getPossibleAppearance@10487
    var opts = getPossibleAppearance(this.selected.woman, true);
    // alloc_bytes@14396
    // allocI32@53
    while (getEyeColorOptions().length > 0) {
      if (getEyeColorOptions().length <= 0) {
        var c = null;
      }
      c = getEyeColorOptions().array[0];
      0++;
      // push@302
    }
    var eyeColors = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    while (getHairColorOptions().length > 0) {
      if (getHairColorOptions().length <= 0) {
        c = null;
      }
      c = getHairColorOptions().array[0];
      0++;
      // push@302
    }
    var hairColors = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    var skinColors = allocI32(alloc_bytes(0), 0);
    while (opts.skinColors.length > 0) {
      if (opts.skinColors.length <= 0) {
        c = 0;
      }
      c = opts.skinColors.bytes[0 << 2];
      0++;
      // push@302
    }
    this.outfits = null;
    this.faces = null;
    this.haircuts = null;
    this.nameInput = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("character-creation", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("character-creation", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tabs"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.character_creation_body;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    if (this.selectedTab == [unknown enum variant]) {
    }
    // set_selected@10289
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20021
    tmp.obj.onClick = (_: other) -> {
      // openTab@20008
      reg0.1.openTab(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.character_creation_face;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    if (this.selectedTab == [unknown enum variant]) {
    }
    // set_selected@10289
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20022
    tmp.obj.onClick = (_: other) -> {
      // openTab@20008
      reg0.1.openTab(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.character_creation_hair;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    if (this.selectedTab == [unknown enum variant]) {
    }
    // set_selected@10289
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20023
    tmp.obj.onClick = (_: other) -> {
      // openTab@20008
      reg0.1.openTab(reg0.0);
    };
    if (this.selectedTab == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "body content"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "type"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = Face(1, false, 0);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if (this.selectedBodyType == [unknown enum variant]) {
      }
      // set_selected@10289
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@20024
      tmp.obj.onClick = (_: other) -> {
        // selectBodyType@20009
        reg0.1.selectBodyType(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = Face(1, true, 0);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if (this.selectedBodyType == [unknown enum variant]) {
      }
      // set_selected@10289
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@20025
      tmp.obj.onClick = (_: other) -> {
        // selectBodyType@20009
        reg0.1.selectBodyType(reg0.0);
      };
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "ggroup";
      new dynobj@10325()["id"] = "outfits";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.outfits = tmp.obj;
    }
    if (this.selectedTab == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "face content"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "ggroup";
      new dynobj@10325()["id"] = "faces";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.faces = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = skinColors;
      // closure : selectSkinColor@20012
      alloc_array([missing expr], 2)[1] = reg1.selectSkinColor;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("color-group", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = eyeColors;
      // closure : selectEyeColor@20013
      alloc_array([missing expr], 2)[1] = reg1.selectEyeColor;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("color-group", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    if (this.selectedTab == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "hair content"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "ggroup";
      new dynobj@10325()["id"] = "haircuts";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.haircuts = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = hairColors;
      // closure : selectHairColor@20015
      alloc_array([missing expr], 2)[1] = reg1.selectHairColor;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("color-group", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = hairColors;
      // closure : selectSecondaryHairColor@20016
      alloc_array([missing expr], 2)[1] = reg1.selectSecondaryHairColor;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("color-group", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "footer"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "name-input"});
    this.nameInput = tmp.obj;
    // closure : onTextChange@20018
    tmp.obj.onChange = reg1.onTextChange;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.character_creation_validate;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure : validate@20019
    tmp.obj.onClick = reg1.validate;
    if (this.saveName != null) {
    }
    // set_text@12331
    if (this.selectedTab == [unknown enum variant]) {
    }
    // getApi@9692
    // setCamera@9914
    this.element.getApi().setCamera("CloseCamera", true);
    switch (this.selectedTab.constructorIndex) {
      case 0:
        while (opts.skins.length > 0) {
          if (opts.skins.length <= 0) {
            c = null;
          }
          c = opts.skins.array[0];
          0++;
          var b = new ui.comp.CustoButton@2274(Kind(c.id), this.outfits);
          // closure capture
          <construct0>().0 = this;
          // closure capture
          <construct0>().1 = c;
          // closure : <none>@20026
          b.onClick = (_: other) -> {
            // selectOutfit@20010
            reg0.0.selectOutfit(reg0.1.id);
          };
          // fromKind@2125
          if (this.selected.custo == fromKind(c.id)) {
            // set_selected@10289
          }
        }
      case 1:
        while (opts.faceCount + 1 > 1) {
          var i = 1;
          i++;
          // getPreferedFaceColor@14453
          var skinColor = getPreferedFaceColor(this.selected.woman, i);
          b = new ui.comp.CustoButton@2274(Face(i, this.selected.woman, skinColor), this.faces);
          // closure capture
          <construct0>().0 = this;
          // closure capture
          <construct0>().1 = i;
          // closure capture
          <construct0>().2 = skinColor;
          // closure : <none>@20027
          b.onClick = (_: other) -> {
            // selectFace@20011
            reg0.0.selectFace(reg0.1, reg0.2);
          };
          if (this.selected.face == i) {
            // set_selected@10289
          }
        }
      case 2:
        while (opts.hairs.length > 0) {
          if (opts.hairs.length <= 0) {
            var h = null;
          }
          h = opts.hairs.array[0];
          0++;
          if (h != null) {
          }
          // closure capture
          <construct0>().0 = this;
          // closure capture
          <construct0>().1 = reg67;
          // closure : <none>@20028
          new ui.comp.CustoButton@2274(Haircut("None", this.selected.woman), this.haircuts).onClick = (_: other) -> {
            // selectHair@20014
            reg0.0.selectHair(reg0.1);
          };
          if (this.selected.hair == reg67) {
            // set_selected@10289
          }
        }
    }
    // set_enableModal@10234
    $Main.PREFS.forceShowHelmet = false;
    // get_game@8357
    new dynobj@10325()["loop"] = true;
    // closure : <none>@20029
    new dynobj@10325()["allowBreak"] = this.<none>;
    new dynobj@10325()["optional"] = true;
    // play@10120
    reg1.get_game().me.persona.play("PosePortrait", new dynobj@10325());
    // initInteractive@20006
    reg1.initInteractive();
  }

  function initInteractive() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var down = <none>(alloc_array([missing expr], 1));
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var start = allocF64(alloc_bytes(8), 1);
    this.interact = new h3d.scene.Interactive@898(new h3d.col.Capsule@5682(new h3d.VectorImpl@664(0, 0, 0), new h3d.VectorImpl@664(0, 0, 2), 0.5), [missing expr].me.persona.obj);
    // set_cursor@3994
    // closure capture
    <construct0>().0 = down;
    // closure capture
    <construct0>().1 = start;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@20040
    this.interact.onPush = (e: other, _: hxd.Event) -> {
      if (reg1.button == 0) {
        if (e.0.length <= 0) {
          // __expand@84
          e.0.__expand(0);
        }
        e.0.array[0] = true;
        // get_game@8357
        // get_mouseX@3177
        if (e.1.length <= 0) {
          // __expand@196
          e.1.__expand(0);
        }
        e.1.bytes[0 << 3] = e.2.get_game().s2d.get_mouseX();
      }
    };
    // closure : <none>@20041
    this.interact.onReleaseOutside = down.<none>;
    this.interact.onRelease = down.<none>;
    // closure capture
    <construct0>().0 = down;
    // closure capture
    <construct0>().1 = start;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@20042
    this.interact.onMove = (e: other, _: hxd.Event) -> {
      if (e.0.length <= 0) {
      }
      if (e.0.array[0]) {
        // get_game@8357
        // get_mouseX@3177
        if (e.1.length <= 0) {
        }
        var dx = e.2.get_game().s2d.get_mouseX() - e.1.bytes[0 << 3];
        if (e.1.length <= 0) {
          // __expand@196
          e.1.__expand(0);
        }
        e.1.bytes[0 << 3] = e.1.bytes[0 << 3] + dx;
        // get_game@8357
        // rotate@3947
        rotate(e.2.get_game().me.persona.tpsObj, 0, 0, -dx * 0.01, null);
      }
    };
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    if (this.interact != null) {
      if (this.interact.parent != null) {
        // removeChild@3915
        this.interact.parent.removeChild(this.interact);
      }
    }
    // get_game@8357
    // setRotation@3948
    this.get_game().me.persona.tpsObj.setRotation(0, 0, 0);
    this.breakPose = true;
  }

  function openTab(_: other) {
    if (tab == this.selectedTab) {
      return;
    }
    this.selectedTab = tab;
    // rebuild@10243
    this.rebuild();
  }

  function selectBodyType(_: other) {
    if (type == this.selectedBodyType) {
      return;
    }
    this.selectedBodyType = type;
    if (type == [unknown enum variant]) {
    }
    this.selected.woman = false;
    // getPossibleAppearance@10487
    var opts = getPossibleAppearance(this.selected.woman, true);
    if (this.selected.face > opts.faceCount) {
      this.selected.face = 2;
    }
    // getPreferedFaceColor@14453
    this.selected.faceColor = getPreferedFaceColor(this.selected.woman, this.selected.face);
    // indexOf@75
    if (0 > opts.hairs.indexOf(this.selected.hair, null)) {
      this.selected.hair = null;
    }
    // onChange@20017
    this.onChange();
    // rebuild@10243
    this.rebuild();
  }

  function selectOutfit(_: <none>) {
    // fromKind@2125
    if (fromKind(kind) == this.selected.custo) {
      return;
    }
    // fromKind@2125
    this.selected.custo = fromKind(kind);
    // onChange@20017
    this.onChange();
    // rebuild@10243
    this.rebuild();
  }

  function selectFace(skinColor: Int, _: Int) {
    if (face == this.selected.face) {
      return;
    }
    this.selected.face = face;
    this.selected.faceColor = skinColor;
    // onChange@20017
    this.onChange();
    // rebuild@10243
    this.rebuild();
  }

  function selectSkinColor(_: other) {
    var colorIndex = -1;
    while (getSkinColors().length > 0) {
      if (getSkinColors().length <= 0) {
        var c = 0;
      }
      c = getSkinColors().bytes[0 << 2];
      var i = 0;
      i++;
      if (color != null) {
        if (color == c) {
          colorIndex = i;
          break;
        }
      }
    }
    if (this.selected.faceColor != colorIndex) {
    }
    if (colorIndex == -1) {
      return;
    }
    this.selected.faceColor = colorIndex;
    // onChange@20017
    this.onChange();
    // initInteractive@20006
    this.initInteractive();
  }

  function selectEyeColor(_: other) {
    var colorName = null;
    while (getEyeColorOptions().length > 0) {
      if (getEyeColorOptions().length <= 0) {
        var c = null;
      }
      c = getEyeColorOptions().array[0];
      0++;
      if (color != null) {
        if (color == c.color) {
          colorName = c.name;
          break;
        }
      }
    }
    if (this.selected.eyeColor != colorName) {
    }
    if (colorName == null) {
      return;
    }
    this.selected.eyeColor = colorName;
    // onChange@20017
    this.onChange();
    // initInteractive@20006
    this.initInteractive();
  }

  function selectHair(_: <none>) {
    if (this.selected.hair == hair) {
      return;
    }
    this.selected.hair = hair;
    // onChange@20017
    this.onChange();
    // rebuild@10243
    this.rebuild();
  }

  function selectHairColor(_: other) {
    var colorName = null;
    while (getHairColorOptions().length > 0) {
      if (getHairColorOptions().length <= 0) {
        var c = null;
      }
      c = getHairColorOptions().array[0];
      0++;
      if (color != null) {
        if (color == c.color) {
          colorName = c.name;
          break;
        }
      }
    }
    if (this.selected.hairColor != colorName) {
    }
    if (colorName == null) {
      return;
    }
    this.selected.hairColor = colorName;
    // onChange@20017
    this.onChange();
    // initInteractive@20006
    this.initInteractive();
  }

  function selectSecondaryHairColor(_: other) {
    var colorName = null;
    while (getHairColorOptions().length > 0) {
      if (getHairColorOptions().length <= 0) {
        var c = null;
      }
      c = getHairColorOptions().array[0];
      0++;
      if (color != null) {
        if (color == c.color) {
          colorName = c.name;
          break;
        }
      }
    }
    if (this.selected.hairColor2 != colorName) {
    }
    if (colorName == null) {
      return;
    }
    this.selected.hairColor2 = colorName;
    // onChange@20017
    this.onChange();
    // initInteractive@20006
    this.initInteractive();
  }

  function onChange() {
    // get_game@8357
    var persona = this.get_game().me.persona;
    // getRotationQuat@3952
    // toEuler@4353
    var angle = persona.tpsObj.getRotationQuat().toEuler().z;
    persona.__host = null;
    if (persona.appearance.woman != this.selected.woman) {
      if (persona.appearance.obj != null) {
      }
    }
    persona.appearance.woman = this.selected.woman;
    if (persona.appearance.face != this.selected.face) {
      if (persona.appearance.obj != null) {
      }
    }
    persona.appearance.face = this.selected.face;
    if (persona.appearance.faceColor != this.selected.faceColor) {
      if (persona.appearance.obj != null) {
      }
    }
    persona.appearance.faceColor = this.selected.faceColor;
    if (persona.appearance.hair != this.selected.hair) {
      if (persona.appearance.obj != null) {
      }
    }
    persona.appearance.hair = this.selected.hair;
    if (persona.appearance.hairColor != this.selected.hairColor) {
      if (persona.appearance.obj != null) {
      }
    }
    persona.appearance.hairColor = this.selected.hairColor;
    if (persona.appearance.hairColor2 != this.selected.hairColor2) {
      if (persona.appearance.obj != null) {
      }
    }
    persona.appearance.hairColor2 = this.selected.hairColor2;
    if (persona.appearance.eyeColor != this.selected.eyeColor) {
      if (persona.appearance.obj != null) {
      }
    }
    persona.appearance.eyeColor = this.selected.eyeColor;
    if (persona.appearance.obj != null) {
    }
    persona.appearance.custo = this.selected.custo;
    persona.__host = persona.__host;
    // rebuild@10118
    persona.rebuild();
    // setRotation@3948
    persona.tpsObj.setRotation(0, 0, angle);
  }

  function onTextChange() {
    // substr@8
    // set_text@12331
    this.saveName = this.nameInput.text;
  }

  function validate() {
    // get_game@8357
    // closure : <none>@20043
    // setName@7086
    this.get_game().me.setName(this.nameInput.text, this.<none>);
  }
}

static function <none>(_: other) {
  // openTab@20008
  reg0.1.openTab(reg0.0);
}

static function <none>(_: other) {
  // openTab@20008
  reg0.1.openTab(reg0.0);
}

static function <none>(_: other) {
  // openTab@20008
  reg0.1.openTab(reg0.0);
}

static function <none>(_: other) {
  // selectBodyType@20009
  reg0.1.selectBodyType(reg0.0);
}

static function <none>(_: other) {
  // selectBodyType@20009
  reg0.1.selectBodyType(reg0.0);
}

static function <none>(_: other) {
  // selectOutfit@20010
  reg0.0.selectOutfit(reg0.1.id);
}

static function <none>(_: other) {
  // selectFace@20011
  reg0.0.selectFace(reg0.1, reg0.2);
}

static function <none>(_: other) {
  // selectHair@20014
  reg0.0.selectHair(reg0.1);
}

static function <none>(_: ui.win.CharacterCreation): Bool {
  return reg0.breakPose;
}

static function <none>(e: other, _: hxd.Event) {
  if (reg1.button == 0) {
    if (e.0.length <= 0) {
      // __expand@84
      e.0.__expand(0);
    }
    e.0.array[0] = true;
    // get_game@8357
    // get_mouseX@3177
    if (e.1.length <= 0) {
      // __expand@196
      e.1.__expand(0);
    }
    e.1.bytes[0 << 3] = e.2.get_game().s2d.get_mouseX();
  }
}

static function <none>(e: hl.types.ArrayObj, _: hxd.Event) {
  if (reg1.button == 0) {
    if (e.length <= 0) {
      // __expand@84
      e.__expand(0);
    }
    e.array[0] = false;
  }
}

static function <none>(e: other, _: hxd.Event) {
  if (e.0.length <= 0) {
  }
  if (e.0.array[0]) {
    // get_game@8357
    // get_mouseX@3177
    if (e.1.length <= 0) {
    }
    var dx = e.2.get_game().s2d.get_mouseX() - e.1.bytes[0 << 3];
    if (e.1.length <= 0) {
      // __expand@196
      e.1.__expand(0);
    }
    e.1.bytes[0 << 3] = e.1.bytes[0 << 3] + dx;
    // get_game@8357
    // rotate@3947
    rotate(e.2.get_game().me.persona.tpsObj, 0, 0, -dx * 0.01, null);
  }
}

static function <none>(_: ui.win.CharacterCreation, _: Bool) {
  // getApi@9692
  // resetCamera@9915
  _.element.getApi().resetCamera();
  // get_game@8357
  // resetLocomotion@10078
  _.get_game().me.persona.resetLocomotion();
  if (_ != null) {
    if (_.parent != null) {
      _.parent.visible(_);
    }
  }
}

static function <none>(valid: ui.win.CharacterCreation, _: Bool) {
  if (reg1) {
    // get_game@8357
    // closure : <none>@20044
    // setAppearance@10186
    valid.get_game().me.persona.setAppearance(valid.selected, null, valid.<none>);
  } else {
    // get_game@8357
    // alertCustom@13737
  }
}

