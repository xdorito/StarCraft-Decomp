// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugSound extends hl.Class {
  var ref: domkit.CompDebugSound;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.soundParams = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.$SoundParam extends hl.Class {
  var ref: domkit.CompSoundParam;

  dynamic function __constructor__(value: <none>, parent: <none>, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sound-param", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sound-param", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // applyStyle@3795
    this.dom.applyStyle(ui.$BaseUI.current.style);
  }
}

class ui.win.debug.DebugSound extends ui.Window {
  var soundParams: hl.types.ArrayObj;
  var paramsContent: h2d.Flow;
  var paramTitle: ui.comp.FmtText;
  var soundParamContent: h2d.Flow;
  static var ref: domkit.CompDebugSound;

  static function __constructor__(_: ui.win.debug.DebugSound) {
    // alloc_array@333
    // <none>@334
    this.soundParams = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }

  function addSoundParam(kind: <none>, value: <none>, _: Dynamic) {
    // getSoundParamId@14412
    var name = this.getSoundParamId(soundId, kind);
    var param = null;
    while (this.soundParams.length > 0) {
      if (this.soundParams.length <= 0) {
      }
      0++;
      if (this.soundParams.array[0].name == name) {
        param = this.soundParams.array[0];
        break;
      }
    }
    if (param == null) {
      // string@388
      // push@64
    } else {
      // string@388
      param.value = string(value);
    }
  }

  function getSoundParamId(kind: <none>, _: <none>): <none> {
    // get@532
    var sound = $Data.sound.byId.get(soundId);
    if (sound == null) {
      return kind;
    }
    if (sound.params != null) {
      while (sound.params.length > 0) {
        reg11++;
        if (sound.params.length <= 0) {
          var p = null;
        }
        p = sound.params.array[0];
        if (p.id == kind) {
          return p.paramId;
        }
      }
    }
    return sound.id;
  }

  function sync(_: h2d.RenderContext) {
    // removeChildren@8328
    this.soundParamContent.removeChildren();
    while (this.soundParams.length > 0) {
      if (this.soundParams.length <= 0) {
        var s = null;
      }
      s = this.soundParams.array[0];
      0++;
    }
    // alloc_array@333
    // <none>@334
    this.soundParams = <none>(alloc_array([missing expr], 0));
    if (this.soundParamContent.children.length > 0) {
    }
    // sync@8362
    this.sync(ctx);
  }

  function init() {
    // init@10236
    this.init();
    this.paramsContent = null;
    this.paramTitle = null;
    this.soundParamContent = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-sound", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-sound", null);
    }
    // alloc_array@333
    // get_game@8357
    alloc_array([missing expr], 1)[0] = this.get_game().s3d;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("sound-object-inspector", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "params-content";
    new dynobj@10325()["id"] = "params-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.paramsContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "param-title"});
    this.paramTitle = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sound-param-content";
    new dynobj@10325()["id"] = "sound-param-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.soundParamContent = tmp.obj;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.SoundParam {
  return new ui.win.debug.SoundParam@14092(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

