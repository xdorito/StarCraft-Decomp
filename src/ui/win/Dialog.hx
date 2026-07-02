// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$DialogContext extends hl.Class {

  dynamic function __constructor__() {
    this.vars = new haxe.ds.StringMap@137();
    this.choicesErrors = new haxe.ds.StringMap@137();
    this.choicesEnabled = new haxe.ds.StringMap@137();
    this.choicesVisibility = new haxe.ds.StringMap@137();
  }
}

class ui.win.$DialogChoice extends hl.Class {
  var ref: domkit.CompDialogChoice;

  dynamic function __constructor__(c: ui.win.Dialog, idx: other, enable: Int, parent: Bool, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var element = dlg.element;
    var cost = if (c.props.specialAction == null) {
      null;
    } else {
      // get_game@8357
      // getSpecialCost@9730
      element.getSpecialCost(this.get_game().me, c.props.specialAction, null);
    };
    var isAdmin = if (c.target != null) {
      // getDialog@9687
      if (element.getDialog(c.target, true) != null) {
      }
      if (null != null) {
        if (null.flags && 1 << 1 != 0) {
        }
      }
      null;
    } else {
      false;
    };
    if (isAdmin) {
    }
    // get_verb@913
    // __add__@21
    var c.action = "" + get_verb(c).text;
    // format@18942
    var c.subText = dlg.format(c.props.subText);
    // itos@24
    // __alloc__@16
    // __add__@21
    var c.shortcut = "" + idx + 1;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("dialog-choice", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("dialog-choice", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "vgraphic"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "choice"});
    // __add__@21
    // __add__@21
    // set_text@8414
    if (c.subText != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "subtext"});
      // __add__@21
      // set_text@8414
    }
    if (cost != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cost"});
      // alloc_array@333
      if (cost.currency == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache(cost.currency);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // formatNumber@20769
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "shortcut"});
    // __add__@21
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "hgraphic"});
    // set_enable@8663
    // alloc_array@333
    // <none>@334
    var lines = <none>(alloc_array([missing expr], 0));
    if (c.props.cost != null) {
      while (c.props.cost.length > 0) {
        reg24++;
        if (c.props.cost.length <= 0) {
          var i = null;
        }
        i = c.props.cost.array[0];
        if (i.item == null) {
          var it = null;
        }
        // getCache@17608
        it = getCache(i.item);
        if (i.item == "Credits") {
          // get_game@8357
          var cur = this.get_game().me.selfCorpo.__credits / 100 + this.get_game().me.selfCorpo.__credits % 100 / 100;
        }
        // get_game@8357
        // consumableCount@7141
        cur = this.get_game().me.storage.consumableCount(it);
        if (i.count != null) {
          var count = i.count;
        }
        count = 1;
        if (count > cur) {
          // formatItem@20770
          // push@64
        }
        if (count == 0) {
          // formatItem@20770
          // push@64
        }
        // formatItem@20770
        // push@64
      }
    }
    if (c.props.gain != null) {
      while (c.props.gain.length > 0) {
        reg24++;
        if (c.props.gain.length <= 0) {
          i = null;
        }
        i = c.props.gain.array[0];
        var kind = i.item;
        if (kind == "ScriptItem") {
          if (element.inf.props.scriptItem != null) {
          }
          kind = "Unknown";
        }
        if (i.count != null) {
          count = i.count;
        }
        count = 1;
        if (kind == null) {
        }
        // getCache@17608
        // formatItem@20770
        // push@64
      }
    }
    if (lines.length > 0) {
      // join@61
      // set_tipText@8648
    }
    if (!c.props.isDanger) {
    }
    if (isAdmin) {
      // addClass@3794
      this.dom.addClass("danger");
    } else {
      if (c.props.isWarning) {
        // addClass@3794
        this.dom.addClass("warning");
      } else {
        if (c.props.isHighlight) {
          // addClass@3794
          this.dom.addClass("highlight");
        }
      }
    }
  }
}

class ui.win.$Dialog extends hl.Class {
  var ref: domkit.CompDialog;

  dynamic function __constructor__(startDlg: ent.Element, _: <none>) {
    this.playedVO = new haxe.ds.StringMap@137();
    this.element = element;
    this.script = element.script;
    this.currentPose = element.currentAnim;
    this.startPose = element.currentAnim;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    if (element.hud != null) {
      // set_visible@3102
    }
    // addClass@3794
    this.modalBg.dom.addClass("dialog");
    // set_enableInteractive@8338
    // closure : <none>@22619
    this.modalBg.interactive.onClick = this.<none>;
    this.context = new ui.win.DialogContext@1013();
    if (startDlg == null) {
      if (element.inf.dialog.length == 0) {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("No dialog for " + string(element))
      }
      if (element.inf.dialog.length <= 0) {
      }
      this.context.current = element.inf.dialog.array[0].id;
    } else {
      // getDialog@9687
      this.context.current = element.getDialog(startDlg, null).id;
    }
    // start@18935
    this.start(null);
    // isOfType@387
    // toggleClass@3797
    this.dom.toggleClass("npc", isOfType(element, ent.$Npc));
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
  }
}

class ui.win.Dialog extends ui.Window {
  var element: ent.Element;
  var textProgress: Float;
  var skipping: Bool;
  var textStr: <none>;
  var endOfTextTime: Float;
  var script: logic.script.ElementContext;
  var context: ui.win.DialogContext;
  var inf: other;
  var pauses: hl.types.ArrayBytes_Int;
  var pauseTime: Float;
  var startPose: <none>;
  var currentPose: <none>;
  var oldFaceAnimation: h3d.anim.Animation;
  var voSfx: shiro.audio.SoundObject;
  var playedVO: haxe.ds.StringMap;
  var lockChoice: Bool;
  var choicesButtons: hl.types.ArrayObj;
  var textCont: h2d.Flow;
  var text: ui.comp.FmtText;
  var choices: h2d.Flow;
  static var ref: domkit.CompDialog;

  static function __constructor__(element: ui.win.Dialog, startDlg: ent.Element, _: <none>) {
    this.playedVO = new haxe.ds.StringMap@137();
    this.element = element;
    this.script = element.script;
    this.currentPose = element.currentAnim;
    this.startPose = element.currentAnim;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    if (element.hud != null) {
      // set_visible@3102
    }
    // addClass@3794
    this.modalBg.dom.addClass("dialog");
    // set_enableInteractive@8338
    // closure : <none>@22619
    this.modalBg.interactive.onClick = this.<none>;
    this.context = new ui.win.DialogContext@1013();
    if (startDlg == null) {
      if (element.inf.dialog.length == 0) {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("No dialog for " + string(element))
      }
      if (element.inf.dialog.length <= 0) {
      }
      this.context.current = element.inf.dialog.array[0].id;
    } else {
      // getDialog@9687
      this.context.current = element.getDialog(startDlg, null).id;
    }
    // start@18935
    this.start(null);
    // isOfType@387
    // toggleClass@3797
    this.dom.toggleClass("npc", isOfType(element, ent.$Npc));
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
  }

  function init() {
    // init@10236
    this.init();
    var job = this.element.inf.props.job;
    var name = this.element.inf.props.name;
    this.textCont = null;
    this.text = null;
    this.choices = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("dialog", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("dialog", null);
    }
    if (job == null) {
    }
    if (name != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "header"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bloc-deco"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
      if (job != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "job"});
        // __add__@21
        // __add__@21
        // set_text@8414
      }
      if (name != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // set_text@8414
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "text-cont";
    new dynobj@10325()["id"] = "text-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.textCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "text";
    new dynobj@10325()["id"] = "text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.text = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "choices-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "choices-abs"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "lines"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line vert"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line bot"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line mid"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "choices";
    new dynobj@10325()["id"] = "choices";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.choices = tmp.obj;
    if (name == null) {
    }
    if (job == null) {
    }
    // toggleClass@3797
    this.dom.toggleClass("hastitle", true);
    // set_enableInteractive@8338
    // closure : <none>@22650
    this.interactive.onClick = this.<none>;
  }

  function rebuild() {
    // rebuild@10243
    this.rebuild();
    // start@18935
    this.start(false);
    this.textProgress = 1000000000;
  }

  function onGlobalKey(_: hxd.Event): Bool {
    var idx = e.keyCode - 49;
    var bt = if (this.choicesButtons == null) {
      null;
    } else {
      if (this.choicesButtons.length <= idx) {
        null;
      } else {
        this.choicesButtons.array[idx];
      };
    };
    if (bt != null) {
      if (bt.enable) {
        bt.onClick();
      }
    }
    return true;
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    if (this.element.parentState.elementsLocalContext.dialog == this.context) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // call@9789
      this.element.parentState.elementsLocalContext.dialog = null;
    }
    if (this.element.hud != null) {
      // set_visible@3102
    }
    if (this.startPose != null) {
      // play@5437
      this.element.play(this.startPose, null);
    }
    if (this.oldFaceAnimation != null) {
      // check@14
      if (prefab.$NpcObject.check(this.element.obj)) {
      }
    }
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@22651
    }
    // getEntities@4954
    while (this.get_game().getEntities(ent.$Npc, null.<none>, null).length > 0) {
      if (this.get_game().getEntities(ent.$Npc, null.<none>, null).length <= 0) {
        var e = null;
      }
      e = this.get_game().getEntities(ent.$Npc, null.<none>, null).array[0];
      0++;
      // initHud@22625
      e.initHud(null);
    }
    // unlock@9704
    this.element.unlock();
    if (this.voSfx != null) {
      // stop@8227
      this.voSfx.stop(null);
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
  }

  function start(_: other) {
    runScript = if (runScript == null) {
      true;
    } else {
      runScript;
    };
    // getDialog@9687
    this.inf = this.element.getDialog(this.context.current, null);
    if (this.inf.props != null) {
    }
    if (null != null) {
      if (null && 1 << 0 != 0) {
      }
    }
    // set_enableClose@10232
    if (runScript) {
      // sync@9778
      this.script.sync();
      // syncVars@18936
      reg3.syncVars();
      // alloc_array@333
      // <none>@334
      // alloc@626
      // call@9789
      // syncVars@18936
      reg3.syncVars();
      // alloc_array@333
      // <none>@334
      // alloc@626
      // call@9789
      if (!this.visible) {
        return;
      }
      if (this.inf.id != this.context.current) {
        // getDialog@9687
        this.inf = this.element.getDialog(this.context.current, null);
        // start@18935
        reg3.start(null);
        return;
      }
    }
    this.skipping = false;
    this.textProgress = 0;
    var textInf = this.inf;
    while (true) {
      if (textInf.props != null) {
      }
      if (null != null) {
        if (this.element.dialogUsed != null) {
          // exists@534
        }
      }
      if (!false) {
        break;
      }
      // getDialog@9687
      textInf = this.element.getDialog(textInf.props.altText, null);
    }
    // format@18942
    var rawText = reg3.format(textInf.text);
    // formatText@18909
    var fullText = formatText(rawText);
    // alloc_bytes@14396
    // allocI32@53
    this.pauses = allocI32(alloc_bytes(0), 0);
    this.pauseTime = 0;
    // indexOf@5
    var p = fullText.indexOf("@", null);
    while (0 <= p) {
      // push@302
      // indexOf@5
      p = fullText.indexOf("@", p + 1);
    }
    // split@7
    // join@61
    // set_text@8414
    // set_minHeight@8335
    // syncStyle@13714
    ui.$BaseUI.current.syncStyle();
    // getSize@3090
    // set_minHeight@8335
    // set_text@8414
    // split@7
    // join@61
    // splitText@8424
    this.textStr = this.text.splitText(fullText.split("@").join(""));
    // closure : <none>@22652
    var toAnim = (file: <none>) -> {
      // split@7
      if (file.split("Anim_").length <= 1) {
      }
      // split@7
      if (file.split("Anim_").array[1].split(".fbx").length <= 0) {
      }
      return file.split("Anim_").array[1].split(".fbx").array[0];
    };
    if (this.inf.props != null) {
    }
    if (null != null) {
      this.currentPose = toAnim(this.inf.props.pose);
      // play@5437
      this.element.play(this.currentPose, null);
    }
    if (this.inf.props != null) {
    }
    if (null != null) {
      // check@14
      var npc = if (prefab.$NpcObject.check(this.element.obj)) {
        this.element.obj;
      } else {
        null;
      };
      if (npc != null) {
        // get_game@8357
        // load@14468
        // toModel@11784
        // loadAnimation@13677
        var anim = reg3.get_game().cache.loadAnimation(load(this.inf.props.face).toModel(), null, null);
        if (this.oldFaceAnimation == null) {
          this.oldFaceAnimation = npc.face.currentAnimation;
          if (this.oldFaceAnimation == null) {
            // get_game@8357
            // load@14468
            // toModel@11784
            // loadAnimation@13677
            this.oldFaceAnimation = reg3.get_game().cache.loadAnimation(load("assets/Characters/Anims/Anim_FaceNeutral.fbx").toModel(), null, null);
          }
        }
      }
    }
    if (this.inf.props != null) {
    }
    if (null != null) {
      new dynobj@10325()["loop"] = false;
      // closure : <none>@22653
      new dynobj@10325()["onEnd"] = this.<none>;
      // play@5437
      this.element.play(toAnim(this.inf.props.emote), new dynobj@10325());
    }
    if (this.element.dialogUsed == null) {
      this.element.dialogUsed = new haxe.ds.StringMap@137();
    }
    // set@533
    this.element.dialogUsed.set(this.inf.id, true);
    // get_game@8357
    // getModal@13699
    var mod = reg3.get_game().ui.getModal();
    if (mod != null) {
      if (mod != reg3) {
        // isOfType@387
      }
    }
    if (!isOfType(mod, ui.win.$Confirm)) {
      var prev = mod.onClose;
      // set_visible@10235
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = prev;
      // closure : <none>@22654
      mod.onClose = (_: other) -> {
        // set_visible@10235
        // resume@18937
        reg0.0.resume();
        reg0.1();
      };
    } else {
      // check@14
      if (prefab.$NpcObject.check(this.element.obj)) {
      }
      if (null != null) {
      }
      var man = !null;
      if (this.element.kind == null) {
      }
      // __add__@21
      if (textInf.id == null) {
      }
      // __add__@21
      var voKey = this.element.kind + "_" + textInf.id;
      // get_game@8357
      // get@532
      var inf = if (reg3.get_game().allNpcs.get(this.element.kind) != null) {
        reg3.get_game().allNpcs.get(this.element.kind).props;
      } else {
        null;
      };
      while (inf != null) {
        var found = false;
        if (man) {
          var lines = inf.props.manSoundLines;
        }
        lines = inf.props.womanSoundLines;
        if (lines != null) {
          // __add__@21
          if (textInf.id == null) {
          }
          // __add__@21
          voKey = lines + "_" + textInf.id;
          break;
        }
        while (inf.dialog.length > 0) {
          reg17++;
          if (inf.dialog.length <= 0) {
            var d = null;
          }
          d = inf.dialog.array[0];
          if (d.id == textInf.id) {
            if (inf.id == null) {
            }
            // __add__@21
            if (textInf.id == null) {
            }
            // __add__@21
            voKey = inf.id + "_" + textInf.id;
            found = true;
            break;
          }
        }
        if (found) {
          break;
        }
        // get_game@8357
        // get@532
        if (reg3.get_game().allNpcs.get(inf.props.baseElement) != null) {
        }
        inf = null;
      }
      // exists@534
      if (this.playedVO.exists(voKey)) {
        if (this.voSfx != null) {
          // stop@8227
          this.voSfx.stop(null);
        }
      } else {
        // set@533
        this.playedVO.set(voKey, true);
        // set@533
        new haxe.ds.StringMap@137().set("DynamicKey", voKey);
        // playSfx@5433
        this.voSfx = this.element.playSfx("NPC_VO", null, new haxe.ds.StringMap@137());
      }
    }
  }

  function syncVars() {
    // set@533
    this.script.interp.variables.set("currentDialog", this.context.current);
    this.element.parentState.elementsLocalContext.dialog = this.context;
  }

  function resume() {
    // isRemoved@10248
    if (this.isRemoved()) {
      return;
    }
    // syncVars@18936
    this.syncVars();
    // alloc_array@333
    // <none>@334
    // alloc@626
    // call@9789
    if (this.inf != null) {
    }
    if (null != this.context.current) {
    }
    // start@18935
    this.start(false);
  }

  function isChoiceVisible(_: other): Bool {
    // get@532
    if (this.context.choicesVisibility.get(c.target) != null) {
      if (this.context.choicesVisibility.get(c.target) == false) {
        return false;
      }
    }
    if (c.target != null) {
      // getDialog@9687
      if (this.element.getDialog(c.target, true) == null) {
        return false;
      }
    }
    return true;
  }

  function getChoices(visible: <none>, _: other): hl.types.ArrayObj {
    var inf = if (id == null) {
      this.inf;
    } else {
      // getDialog@9687
      this.element.getDialog(id, null);
    };
    // copy@78
    var choices = inf.choices.copy();
    if (inf.props != null) {
    }
    if (null != null) {
      // getChoices@18939
      // concat@60
      choices = this.getChoices(inf.props.useChoices, null).concat(choices);
    }
    if (visible) {
      // alloc_array@333
      // <none>@334
      while (choices.length > 0) {
        if (choices.length <= 0) {
          var c = null;
        }
        c = choices.array[0];
        0++;
        // isChoiceVisible@18938
        if (this.isChoiceVisible(c) != false) {
          // push@64
        }
      }
      choices = <none>(alloc_array([missing expr], 0));
      if (choices.length == 0) {
        // isOfType@387
      }
      if (!isOfType(this.element, ent.$Npc)) {
        if (inf.props != null) {
          if (inf.props.flags && 1 << 2 != 0) {
          }
        }
      }
      if (true) {
        // push@64
      }
    }
    return choices;
  }

  function initChoices() {
    // removeChildren@8328
    this.choices.removeChildren();
    // alloc_array@333
    // <none>@334
    this.choicesButtons = <none>(alloc_array([missing expr], 0));
    var count = 0;
    // getChoices@18939
    while (reg1.getChoices(null, true).length > 0) {
      if (reg1.getChoices(null, true).length <= 0) {
        var c = null;
      }
      c = reg1.getChoices(null, true).array[0];
      0++;
      // get@532
      if (this.context.choicesEnabled.get(c.target) != null) {
      }
      if (this.context.choicesEnabled.get(c.target) != false) {
        var enable = true;
      }
      enable = false;
      if (enable) {
        if (c.props.specialAction != null) {
          if (c.props.specialAction != null) {
          }
          if (c.props.specialAction != 6) {
            // get_game@8357
            // getSpecialCost@9730
            var cost = this.element.getSpecialCost(reg1.get_game().me, c.props.specialAction, null);
            if (cost != null) {
              if (cost.currency != null) {
                if (cost.currency.length == 12) {
                  // string_compare@2484
                }
              }
              if (string_compare(cost.currency.bytes, "CorpoCredits", cost.currency.length) != 0) {
                if (cost.currency != null) {
                  if (cost.currency.length == 7) {
                    // string_compare@2484
                  }
                }
              }
              if (string_compare(cost.currency.bytes, "Credits", cost.currency.length) != 0) {
                var ok = false;
                // get_game@8357
                if (reg1.get_game().me.nameRef.corpo != null) {
                }
                if (null != null) {
                  ok = true;
                }
                ok = false;
              }
              // get_game@8357
              ok = true;
              ok = false;
              if (!ok) {
                enable = false;
              }
            }
          }
        }
      }
      if (c.props.cost != null) {
        while (c.props.cost.length > 0) {
          reg14++;
          if (c.props.cost.length <= 0) {
            var i = null;
          }
          i = c.props.cost.array[0];
          if (i.item == "Credits") {
            // get_game@8357
            if (i.count != null) {
              enable = false;
            }
            continue;
          }
          // get_game@8357
          if (i.item == null) {
          }
          // getCache@17608
          // consumableCount@7141
          if (i.count != null) {
            if (i.count == 0) {
            }
          }
          if (i.count != null) {
          }
          if (1 > reg1.get_game().me.storage.consumableCount(getCache(i.item))) {
            enable = false;
          }
        }
      }
      reg13++;
      var dc = new ui.win.DialogChoice@14438(reg1, c, count, enable, this.choices);
      if (enable) {
        // closure capture
        <construct0>().0 = c;
        // closure capture
        <construct0>().1 = reg1;
        // closure : <none>@22655
        // closure capture
        <construct0>().0 = c;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@22656
      }
      if (c.props.cost.array[0] != null) {
        dc = new ui.win.DialogChoice@14438(c.props.cost.array[0]);
      }
    }
    if (reg13 > 0) {
    }
    // toggleClass@3797
    this.dom.toggleClass("show-choices", false);
  }

  function onSelectChoice(_: other) {
    if (this.lockChoice) {
      return;
    }
    this.lockChoice = true;
    // closure capture
    <construct0>().0 = c;
    // closure capture
    <construct0>().1 = reg2;
    // closure : <none>@22657
    var next = (_: other) -> {
      reg0.1.lockChoice = false;
      // removeClass@3796
      reg0.1.dom.removeClass("show-choices");
      // get_game@8357
      // set@533
      new haxe.ds.StringMap@137().set("ChoiceID", reg0.0.verb);
      // playSfx@13683
      if (reg0.0.target == null) {
        if (reg0.1 != null) {
          if (reg0.1.parent != null) {
            reg0.1.parent.visible(reg0.1);
          }
        }
        return;
      }
      reg0.1.context.current = reg0.0.target;
      // start@18935
      reg0.1.start(null);
    };
    var spe = c.props.specialAction;
    if (spe == null) {
      if (c.props.gain == null) {
      }
      if (c.props.cost != null) {
        spe = 7;
      }
    }
    if (spe != null) {
      // alloc_array@333
      // <none>@334
      var texts = <none>(alloc_array([missing expr], 0));
      if (c.props.confirmText != null) {
        // push@64
      }
      if (spe == null) {
        if (texts.length == 0) {
          if (c.props.subText != null) {
            // format@18942
            var text = reg2.format(c.props.subText);
            // get_game@8357
            // getSpecialCost@9730
            var cost = this.element.getSpecialCost(reg2.get_game().me, spe, null);
            if (cost != null) {
              if (cost.currency == null) {
              }
              // __add__@21
              // __add__@21
              // formatNumber@20769
              // __add__@21
              // __add__@21
              // __add__@21
              text = text + " (<img src="item/" + cost.currency + ""/> " + formatNumber(cost.value) + ")";
            }
            // push@64
          }
        }
      } else {
        switch (spe) {
          default:
            if (texts.length == 0) {
              if (c.props.subText != null) {
                // format@18942
                text = reg2.format(c.props.subText);
                // get_game@8357
                // getSpecialCost@9730
                cost = this.element.getSpecialCost(reg2.get_game().me, spe, null);
                if (cost != null) {
                  if (cost.currency == null) {
                  }
                  // __add__@21
                  // __add__@21
                  // formatNumber@20769
                  // __add__@21
                  // __add__@21
                  // __add__@21
                  text = text + " (<img src="item/" + cost.currency + ""/> " + formatNumber(cost.value) + ")";
                }
                // push@64
              }
            }
          case 0:
            // get_mission@939
            if (get_mission(c.props) != null) {
            }
            // push@64
          case 1:
        }
      }
      if (c.props.cost != null) {
        // alloc_array@333
        // <none>@334
        var costs = <none>(alloc_array([missing expr], 0));
        while (c.props.cost.length > 0) {
          reg18++;
          if (c.props.cost.length <= 0) {
            var i = null;
          }
          i = c.props.cost.array[0];
          if (i.item == null) {
            var it = null;
          }
          // getCache@17608
          it = getCache(i.item);
          if (i.count != null) {
            var count = i.count;
          }
          count = 1;
          if (count > 0) {
            // formatItem@20770
            // push@64
          }
        }
        if (costs.length > 0) {
          // join@61
          // push@64
        }
      }
      text = null;
      if (texts.length > 0) {
        // join@61
        text = texts.join("<br/>");
      }
      // closure capture
      <construct0>().0 = c;
      // closure capture
      <construct0>().1 = this;
      // closure capture
      <construct0>().2 = next;
      // closure capture
      <construct0>().3 = spe;
      // closure : <none>@22658
      var confirm = (_: other) -> {
        if (reg0.1.inf.props != null) {
        }
        if (null != null) {
        }
        // getChoices@18939
        // indexOf@75
        // closure : <none>@22659
        // playerSpecialAction@9766
        playerSpecialAction(reg0.1.element, reg0.3, reg0.1.inf.id, reg0.1.getChoices(null, null).indexOf(reg0.0, null), (b: other, _: Bool) -> {
          if (reg1) {
            b.2();
          } else {
            b.1.lockChoice = false;
          }
        });
      };
      if (text == null) {
        confirm();
      } else {
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = confirm;
        // closure : <none>@22660
      }
      return;
    }
    if (c.props.confirmText != null) {
    } else {
      // get_verb@913
    }
    // format@18942
    text = reg2.format(get_verb(c).props.confirmText);
    if (text != null) {
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = next;
      // closure : <none>@22661
    } else {
      next();
    }
  }

  function format(_: <none>): <none> {
    if (text == null) {
      return null;
    }
    if (this.context.vars == null) {
    } else {
      if (this.context.vars. == null) {
        this.context.vars. = this.context.vars;
      }
    }
    while (reg7.keys().hasNext()) {
      var name = {key: reg7.keys().next(), value: this.context.vars.get(reg7.keys().next())}.key;
      var value = {key: reg7.keys().next(), value: this.context.vars.get(reg7.keys().next())}.value;
      // __add__@21
      // __add__@21
      // split@7
      // string@388
      // join@61
      text = text.split("::" + name + "::").join(string(value));
    }
    return text;
  }

  function tryEnter(): Bool {
    this.skipping = true;
    return true;
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (!this.visible) {
      return;
    }
    if (this.textStr != null) {
      if (!this.skipping) {
        this.pauseTime = this.pauseTime - dt;
      } else {
        if (this.skipping) {
        }
        this.textProgress = this.textProgress + $Const.DialogSpeed * dt;
      }
      if (this.pauses.length > 0) {
        if (this.pauses.length <= 0) {
        }
        // shift@304
        this.textProgress = this.pauses.shift();
        this.pauseTime = $Const.DialogPauseTime;
      }
      // getTextProgress@8425
      var text = this.text.getTextProgress(this.textStr, this.textProgress);
      // set_text@8414
      if (text == this.textStr) {
        this.endOfTextTime = sys_time();
        this.textStr = null;
        // initChoices@18940
        this.initChoices();
      }
    }
  }
}

class ui.win.DialogChoice extends ui.comp.Element {
  static var ref: domkit.CompDialogChoice;

  static function __constructor__(dlg: ui.win.DialogChoice, c: ui.win.Dialog, idx: other, enable: Int, parent: Bool, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var element = dlg.element;
    var cost = if (c.props.specialAction == null) {
      null;
    } else {
      // get_game@8357
      // getSpecialCost@9730
      element.getSpecialCost(this.get_game().me, c.props.specialAction, null);
    };
    var isAdmin = if (c.target != null) {
      // getDialog@9687
      if (element.getDialog(c.target, true) != null) {
      }
      if (null != null) {
        if (null.flags && 1 << 1 != 0) {
        }
      }
      null;
    } else {
      false;
    };
    if (isAdmin) {
    }
    // get_verb@913
    // __add__@21
    var c.action = "" + get_verb(c).text;
    // format@18942
    var c.subText = dlg.format(c.props.subText);
    // itos@24
    // __alloc__@16
    // __add__@21
    var c.shortcut = "" + idx + 1;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("dialog-choice", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("dialog-choice", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "vgraphic"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "choice"});
    // __add__@21
    // __add__@21
    // set_text@8414
    if (c.subText != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "subtext"});
      // __add__@21
      // set_text@8414
    }
    if (cost != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cost"});
      // alloc_array@333
      if (cost.currency == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache(cost.currency);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // formatNumber@20769
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "shortcut"});
    // __add__@21
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "hgraphic"});
    // set_enable@8663
    // alloc_array@333
    // <none>@334
    var lines = <none>(alloc_array([missing expr], 0));
    if (c.props.cost != null) {
      while (c.props.cost.length > 0) {
        reg24++;
        if (c.props.cost.length <= 0) {
          var i = null;
        }
        i = c.props.cost.array[0];
        if (i.item == null) {
          var it = null;
        }
        // getCache@17608
        it = getCache(i.item);
        if (i.item == "Credits") {
          // get_game@8357
          var cur = this.get_game().me.selfCorpo.__credits / 100 + this.get_game().me.selfCorpo.__credits % 100 / 100;
        }
        // get_game@8357
        // consumableCount@7141
        cur = this.get_game().me.storage.consumableCount(it);
        if (i.count != null) {
          var count = i.count;
        }
        count = 1;
        if (count > cur) {
          // formatItem@20770
          // push@64
        }
        if (count == 0) {
          // formatItem@20770
          // push@64
        }
        // formatItem@20770
        // push@64
      }
    }
    if (c.props.gain != null) {
      while (c.props.gain.length > 0) {
        reg24++;
        if (c.props.gain.length <= 0) {
          i = null;
        }
        i = c.props.gain.array[0];
        var kind = i.item;
        if (kind == "ScriptItem") {
          if (element.inf.props.scriptItem != null) {
          }
          kind = "Unknown";
        }
        if (i.count != null) {
          count = i.count;
        }
        count = 1;
        if (kind == null) {
        }
        // getCache@17608
        // formatItem@20770
        // push@64
      }
    }
    if (lines.length > 0) {
      // join@61
      // set_tipText@8648
    }
    if (!c.props.isDanger) {
    }
    if (isAdmin) {
      // addClass@3794
      this.dom.addClass("danger");
    } else {
      if (c.props.isWarning) {
        // addClass@3794
        this.dom.addClass("warning");
      } else {
        if (c.props.isHighlight) {
          // addClass@3794
          this.dom.addClass("highlight");
        }
      }
    }
  }

  function getRawTipContent(): h2d.Object {
    // getRawTipContent@8646
    var content = this.getRawTipContent();
    if (content != null) {
      // addClass@3794
      content.dom.addClass("dialog-tip");
    }
    return content;
  }
}

static function <none>(e: ui.win.Dialog, _: hxd.Event) {
  e.interactive.onClick(reg1);
}

static function <none>(_: ui.win.Dialog, _: hxd.Event) {
  if (!_.skipping) {
    if (_.textStr == null) {
    }
    _.skipping = true;
  } else {
    // getChoices@18939
    if (_.getChoices(null, true).length == 0) {
      if (_ != null) {
        if (_.parent != null) {
          _.parent.visible(_);
        }
      }
    }
  }
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(file: <none>): <none> {
  // split@7
  if (file.split("Anim_").length <= 1) {
  }
  // split@7
  if (file.split("Anim_").array[1].split(".fbx").length <= 0) {
  }
  return file.split("Anim_").array[1].split(".fbx").array[0];
}

static function <none>(_: ui.win.Dialog) {
  if (reg0.currentPose != null) {
    // play@5437
    reg0.element.play(reg0.currentPose, null);
  }
}

static function <none>(_: other) {
  // set_visible@10235
  // resume@18937
  reg0.0.resume();
  reg0.1();
}

static function <none>(_: other) {
  // onSelectChoice@18941
  reg0.1.onSelectChoice(reg0.0);
}

static function <none>(_: other) {
  // get_game@8357
  // set@533
  new haxe.ds.StringMap@137().set("ChoiceID", reg0.0.verb);
  // playSfx@13683
}

static function <none>(_: other) {
  reg0.1.lockChoice = false;
  // removeClass@3796
  reg0.1.dom.removeClass("show-choices");
  // get_game@8357
  // set@533
  new haxe.ds.StringMap@137().set("ChoiceID", reg0.0.verb);
  // playSfx@13683
  if (reg0.0.target == null) {
    if (reg0.1 != null) {
      if (reg0.1.parent != null) {
        reg0.1.parent.visible(reg0.1);
      }
    }
    return;
  }
  reg0.1.context.current = reg0.0.target;
  // start@18935
  reg0.1.start(null);
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    b.2();
  } else {
    b.1.lockChoice = false;
  }
}

static function <none>(_: other) {
  if (reg0.1.inf.props != null) {
  }
  if (null != null) {
  }
  // getChoices@18939
  // indexOf@75
  // closure : <none>@22659
  // playerSpecialAction@9766
  playerSpecialAction(reg0.1.element, reg0.3, reg0.1.inf.id, reg0.1.getChoices(null, null).indexOf(reg0.0, null), (b: other, _: Bool) -> {
    if (reg1) {
      b.2();
    } else {
      b.1.lockChoice = false;
    }
  });
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    b.1();
  } else {
    b.0.lockChoice = false;
  }
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    b.1();
  } else {
    b.0.lockChoice = false;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.DialogChoice {
  return new ui.win.DialogChoice@14438(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

