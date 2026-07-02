// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$Intercom extends hl.Class {
  var ref: domkit.CompIntercom;

  dynamic function __constructor__(title: <none>, inf: <none>, format: other, _: Function) {
    this.skip = false;
    this.wait = false;
    this.lineIndex = 0;
    this.uid = uid;
    this.title = title;
    this.inf = inf;
    if (format != null) {
    } else {
      // closure : <none>@24321
    }
    this.format = (txt: <none>) -> {
      return txt;
    };
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
    // get_game@8357
    // playSfx@13683
    this.sfx = this.get_game().ui.playSfx("UI_Event_Intercom_Loop", null);
    // get_game@8357
    // playSfx@13683
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.Intercom extends ui.Window {
  var uid: <none>;
  var title: <none>;
  var inf: other;
  var lines: hl.types.ArrayObj;
  var lineIndex: Int;
  var progress: Float;
  var wait: Bool;
  var skip: Bool;
  var sfx: shiro.audio.SoundObject;
  var voSfx: shiro.audio.SoundObject;
  var format: Function;
  var uvDelta: h3d.shader.UVDelta;
  var avatar_border: h2d.Flow;
  var pnj: h2d.Bitmap;
  var container_right: h2d.Flow;
  var container_PNJ: h2d.Flow;
  var jaune: h2d.Flow;
  var firstname_pnj: ui.comp.FmtText;
  var lastname_pnj: ui.comp.FmtText;
  var container_message: h2d.Flow;
  var header_title: h2d.Flow;
  var info_message: h2d.Flow;
  var info: ui.comp.FmtText;
  var graphic_line: h2d.Flow;
  var paragraphe: h2d.Flow;
  var message: ui.comp.FmtText;
  var btCont: h2d.Flow;
  var button: ui.comp.Button;
  var touch_button: ui.comp.FmtText;
  static var ref: domkit.CompIntercom;

  static function __constructor__(uid: ui.win.Intercom, title: <none>, inf: <none>, format: other, _: Function) {
    this.skip = false;
    this.wait = false;
    this.lineIndex = 0;
    this.uid = uid;
    this.title = title;
    this.inf = inf;
    if (format != null) {
    } else {
      // closure : <none>@24321
    }
    this.format = (txt: <none>) -> {
      return txt;
    };
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
    // get_game@8357
    // playSfx@13683
    this.sfx = this.get_game().ui.playSfx("UI_Event_Intercom_Loop", null);
    // get_game@8357
    // playSfx@13683
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    // get_game@8357
    // getKeyCode@4949
    var action = {key: this.get_game().getKeyCode("Action", null), name: $Texts.ui_intercom_continue};
    var npcName = if (this.inf.props.name != null) {
      this.inf.props.name;
    } else {
      if (this.inf.props.portrait != null) {
        // get_game@8357
        // get@532
        if (this.get_game().allNpcs.get(this.inf.props.portrait) != null) {
        }
        // getNpcName@15763
        this.getNpcName(null);
      } else {
        null;
      };
    };
    if (npcName == null) {
      npcName = "???";
    }
    // get@24322
    var avatarImage = get(this.inf.props.portrait);
    var faction = null;
    var messageText = this.format(this.title);
    this.avatar_border = null;
    this.pnj = null;
    this.container_right = null;
    this.container_PNJ = null;
    this.jaune = null;
    this.firstname_pnj = null;
    this.lastname_pnj = null;
    this.container_message = null;
    this.header_title = null;
    this.info_message = null;
    this.info = null;
    this.graphic_line = null;
    this.paragraphe = null;
    this.message = null;
    this.btCont = null;
    this.button = null;
    this.touch_button = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("intercom", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("intercom", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "container_left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "avatar_border"});
    this.avatar_border = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "avatar"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pnj";
    new dynobj@10325()["id"] = "pnj";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pnj = tmp.obj;
    // set_src@18779
    set_src(tmp.obj, avatarImage);
    // initStyle@3802
    tmp.initStyle("src", avatarImage);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "container_right"});
    this.container_right = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "container_PNJ"});
    this.container_PNJ = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "jaune"});
    this.jaune = tmp.obj;
    if (faction != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "firstname_pnj"});
      this.firstname_pnj = tmp.obj;
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "lastname_pnj"});
    this.lastname_pnj = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "container_message"});
    this.container_message = tmp.obj;
    if (messageText != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["id"] = "header_title";
      new dynobj@10325()["class"] = "gh2";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.header_title = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "info_message"});
      this.info_message = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "info"});
      this.info = tmp.obj;
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "graphic_line"});
    this.graphic_line = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "paragraphe"});
    this.paragraphe = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "message"});
    this.message = tmp.obj;
    if (action != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "buttonCont ggroup";
      new dynobj@10325()["id"] = "btCont";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.btCont = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = null;
      alloc_array([missing expr], 2)[1] = action.name;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "button"});
      this.button = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "touch_button"});
      this.touch_button = tmp.obj;
      // set_text@8414
    }
    if (this.inf.props.portrait == null) {
      // set_tileWrap@3326
      this.uvDelta = new h3d.shader.UVDelta@2266(null, null, null, null);
    }
    // closure : <none>@24323
    this.wait = true;
    // closure : next@15764
    if (this.next == null) {
    } else {
      // closure : <none>@24324
    }
    alloc_array([missing expr], 0)[0] = null;
    // closure capture
    <construct0>().0 = <none>(alloc_array([missing expr], 0));
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24325
    if (<none>(alloc_array([missing expr], 0)).length <= 0) {
    }
    <none>(alloc_array([missing expr], 0)).array[0] = (_: other) -> {
      if (reg0.1.message.maxWidth == null) {
        // get_game@8357
        if (reg0.0.length <= 0) {
        }
        // wait@10277
        reg0.1.get_game().globalEvents.wait(0, reg0.0.array[0]);
        return;
      }
      // set_visible@10235
      // alloc_array@333
      // <none>@334
      // split@7
      while (reg0.1.format(reg0.1.inf.text).split("
").length > 0) {
        if (reg0.1.format(reg0.1.inf.text).split("
").length <= 0) {
          var l = null;
        }
        l = reg0.1.format(reg0.1.inf.text).split("
").array[0];
        0++;
        // formatText@18909
        // splitText@8424
        // push@64
      }
      reg0.1.lines = <none>(alloc_array([missing expr], 0));
      // next@15764
    };
    if (<none>(alloc_array([missing expr], 0)).length <= 0) {
    }
    <none>(alloc_array([missing expr], 0)).array[0]();
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // get_game@8357
    // playSfx@13683
  }

  function getNpcName(_: other): <none> {
    if (elt == null) {
      return null;
    }
    if (elt.props.name != null) {
      if (elt.props.job != null) {
        // __add__@21
        // __add__@21
        return elt.props.job + " " + elt.props.name;
      }
    }
    if (elt.props.name != null) {
      return elt.props.name;
    }
    return elt.props.job;
  }

  function next(): Bool {
    if (!this.visible) {
      return false;
    }
    if (!this.wait) {
      this.skip = true;
      return true;
    }
    if (this.lineIndex == this.lines.length) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
      // setParam@8254
      this.sfx.setParam("Done", true);
      // release@8228
      this.sfx.release();
      if (this.voSfx != null) {
        // stop@8227
        this.voSfx.stop(null);
      }
      return true;
    }
    // get_game@8357
    // playSfx@13683
    // get_game@8357
    if (this.lineIndex == 0) {
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
    }
    // __add__@21
    // set@533
    new haxe.ds.StringMap@137().set("DynamicKey", this.uid + "_" + this.lineIndex);
    // playSfx@13683
    this.voSfx = this.get_game().ui.playSfx("NPC_VO_Intercom", new haxe.ds.StringMap@137());
    this.wait = false;
    if (this.lines.length <= this.lineIndex) {
    }
    // set_text@8414
    // set_minHeight@8335
    // syncStyle@13714
    ui.$BaseUI.current.syncStyle();
    // getSize@3090
    // set_minHeight@8335
    // set_text@8414
    return true;
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (this.uvDelta != null) {
      this.uvDelta.uvDelta__.x = random();
      this.uvDelta.uvDelta__.y = random();
      this.uvDelta.uvDelta__.z = 0;
    }
    // get_game@8357
    // isPressed@4950
    if (this.get_game().isPressed("Action", true)) {
      // next@15764
    }
    if (this.wait) {
      return;
    }
    if (this.skip) {
    }
    this.progress = this.progress + dt * $Const.DialogSpeed;
    if (this.lines.length <= this.lineIndex) {
    }
    // getTextProgress@8425
    var current = this.message.getTextProgress(this.lines.array[this.lineIndex], this.progress);
    // set_text@8414
    if (this.lines.length <= this.lineIndex) {
    }
    if (current == this.lines.array[this.lineIndex]) {
      this.progress = 0;
      this.lineIndex++;
      this.lineIndex = this.lineIndex;
      this.skip = false;
      this.wait = true;
      if (this.lineIndex == this.lines.length) {
        // set_text@10293
      }
    }
  }
}

static function <none>(txt: <none>): <none> {
  return txt;
}

static function <none>(txt: <none>): <none> {
  return txt;
}

static function <none>(_: Function) {}

static function <none>(_: other) {
  if (reg0.1.message.maxWidth == null) {
    // get_game@8357
    if (reg0.0.length <= 0) {
    }
    // wait@10277
    reg0.1.get_game().globalEvents.wait(0, reg0.0.array[0]);
    return;
  }
  // set_visible@10235
  // alloc_array@333
  // <none>@334
  // split@7
  while (reg0.1.format(reg0.1.inf.text).split("
").length > 0) {
    if (reg0.1.format(reg0.1.inf.text).split("
").length <= 0) {
      var l = null;
    }
    l = reg0.1.format(reg0.1.inf.text).split("
").array[0];
    0++;
    // formatText@18909
    // splitText@8424
    // push@64
  }
  reg0.1.lines = <none>(alloc_array([missing expr], 0));
  // next@15764
}

