// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$Notification extends hl.Class {
  var ref: domkit.CompNotification;

  dynamic function __constructor__() {
    this.canRemove = false;
    this.VISIBLE_TIMER = 4;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.$UnlockedRecipes extends hl.Class {
  var ref: domkit.CompUnlockedRecipes;

  dynamic function __constructor__(_: other) {
    // getUnlocks@16552
    this.unlocks = getUnlocks(permit, null);
    // __constructor__@10257
    __constructor__(this);
    if (this.unlocks.length == 0) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
    } else {
      // get_game@8357
      // closure : <none>@27492
      // wait@10277
      this.get_game().globalEvents.wait(0, this.<none>);
    }
  }
}

class ui.win.$LevelUpNotification extends hl.Class {
  var ref: domkit.CompLevelUpNotification;

  dynamic function __constructor__(level: st.PlayerAttribute, _: Int) {
    // __constructor__@24422
    __constructor__(this);
    this.xp = xp;
    this.level = level;
    // get@532
    var inf = $Data.attribute.byId.get(xp.kind);
    // getTile@13707
    // set_tile@10266
    // set_text@8414
    // set_text@8414
  }
}

class ui.win.$TextNotification extends hl.Class {
  var ref: domkit.CompTextNotification;

  dynamic function __constructor__(_: <none>) {
    // __constructor__@24422
    __constructor__(this);
    // set_text@8414
  }
}

class ui.win.$XpGainNotification extends hl.Class {
  var ref: domkit.CompXpGainNotification;

  dynamic function __constructor__(level: st.PlayerAttribute, prevVal: Int, curVal: Int, skind: Int, _: <none>) {
    this.FILL_TIME = 1;
    // __constructor__@24422
    __constructor__(this);
    // get@532
    var inf = $Data.attribute.byId.get(xp.kind);
    // getTile@13707
    // set_tile@10266
    // set_text@8414
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // set_text@8414
    this.fillSoundKind = skind;
    // getToLevel@18878
    this.maxValue = xp.getToLevel(level);
    // set_max@8688
    // set_value@8689
    this.startValue = prevVal;
    this.targetValue = curVal;
    if (curVal == this.maxValue) {
      // get_game@8357
      // closure capture
      <construct0>().0 = xp;
      // closure capture
      <construct0>().1 = level;
      // closure : <none>@27609
      // wait@10277
      this.get_game().globalEvents.wait(this.FILL_TIME + 0.5, (_: other) -> {
      });
    }
  }
}

class ui.win.Notification extends ui.Window {
  var VISIBLE_TIMER: Float;
  var timer: Float;
  var canRemove: Bool;
  static var ref: domkit.CompNotification;

  static function __constructor__(_: ui.win.Notification) {
    this.canRemove = false;
    this.VISIBLE_TIMER = 4;
    // __constructor__@10257
    __constructor__(this);
  }

  function show() {
    // addClass@3794
    this.dom.addClass("show");
  }

  function hide() {
    // removeClass@3796
    this.dom.removeClass("show");
    this.canRemove = true;
  }

  function init() {
    // init@10236
    this.init();
    this.timer = this.VISIBLE_TIMER;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("notification", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("notification", null);
    }
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (null == null) {
    } else {
      // closure : <none>@24428
    }
    // getWindow@13701
    var notif = ui.$BaseUI.current.getWindow(ui.win.$Notification, null.<none>);
    if (notif != null) {
      if (notif != this) {
        return;
      }
    }
    if (this.canRemove) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
      return;
    }
    this.show();
    this.timer = this.timer - dt;
    this.hide();
  }
}

class ui.win.LevelUpNotification extends ui.win.Notification {
  var xp: st.PlayerAttribute;
  var level: Int;
  var unlocks: ui.win.UnlockedRecipes;
  var icon: h2d.Bitmap;
  var label: ui.comp.FmtText;
  var levelText: ui.comp.FmtText;
  static var ref: domkit.CompLevelUpNotification;

  static function __constructor__(xp: ui.win.LevelUpNotification, level: st.PlayerAttribute, _: Int) {
    // __constructor__@24422
    __constructor__(this);
    this.xp = xp;
    this.level = level;
    // get@532
    var inf = $Data.attribute.byId.get(xp.kind);
    // getTile@13707
    // set_tile@10266
    // set_text@8414
    // set_text@8414
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    if (this.unlocks != null) {
      if (this.unlocks != null) {
        if (this.unlocks.parent != null) {
          this.unlocks.parent.visible(this.unlocks);
        }
      }
    }
  }

  function show() {
    // show@24423
    this.show();
    // get_game@8357
    // findLevelPermit@11334
    var permit = this.get_game().me.progress.findLevelPermit(this.xp.kind, this.level);
    if (permit != null) {
      this.unlocks = new ui.win.UnlockedRecipes@16159(permit);
    }
  }

  function hide() {
    // hide@24424
    this.hide();
    if (this.unlocks != null) {
      // removeClass@3796
      this.unlocks.dom.removeClass("show");
    }
  }

  function init() {
    // init@24425
    this.init();
    this.icon = null;
    this.label = null;
    this.levelText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("level-up-notification", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("level-up-notification", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "background"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "label"});
    this.label = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "levelText"});
    this.levelText = tmp.obj;
  }
}

class ui.win.XpGainNotification extends ui.win.Notification {
  var FILL_TIME: Float;
  var curFillTime: Float;
  var targetValue: Float;
  var startValue: Float;
  var maxValue: Int;
  var fillSoundKind: <none>;
  var fillSound: shiro.audio.SoundObject;
  var icon: h2d.Bitmap;
  var label: ui.comp.FmtText;
  var gauge: ui.comp.ProgressBar;
  var gain: ui.comp.FmtText;
  static var ref: domkit.CompXpGainNotification;

  static function __constructor__(xp: ui.win.XpGainNotification, level: st.PlayerAttribute, prevVal: Int, curVal: Int, skind: Int, _: <none>) {
    this.FILL_TIME = 1;
    // __constructor__@24422
    __constructor__(this);
    // get@532
    var inf = $Data.attribute.byId.get(xp.kind);
    // getTile@13707
    // set_tile@10266
    // set_text@8414
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // set_text@8414
    this.fillSoundKind = skind;
    // getToLevel@18878
    this.maxValue = xp.getToLevel(level);
    // set_max@8688
    // set_value@8689
    this.startValue = prevVal;
    this.targetValue = curVal;
    if (curVal == this.maxValue) {
      // get_game@8357
      // closure capture
      <construct0>().0 = xp;
      // closure capture
      <construct0>().1 = level;
      // closure : <none>@27609
      // wait@10277
      this.get_game().globalEvents.wait(this.FILL_TIME + 0.5, (_: other) -> {
      });
    }
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    if (this.fillSound != null) {
      // stop@8227
      this.fillSound.stop(null);
      this.fillSound = null;
    }
  }

  function sync(_: h2d.RenderContext) {
    // sync@8362
    this.sync(ctx);
    this.curFillTime = this.curFillTime + ctx.elapsedTime;
    var t = this.curFillTime / this.FILL_TIME;
    var v = this.startValue + 0.5 * this.targetValue - this.startValue;
    // progressTo@8696
    this.gauge.progressTo(v, 1000, null);
    if (this.fillSoundKind != null) {
      if (this.fillSound == null) {
        // get_game@8357
        // playSfx@13683
        this.fillSound = this.get_game().ui.playSfx(this.fillSoundKind, null);
      }
      var fillRatio = v / this.maxValue;
      // setParam@8254
      this.fillSound.setParam("Value", fillRatio);
      // setParam@8254
      this.fillSound.setParam("Done", 0);
    } else {
      if (this.fillSound != null) {
        // setParam@8254
        this.fillSound.setParam("Done", 1);
        // release@8228
        this.fillSound.release();
        this.fillSound = null;
      }
    }
  }

  function init() {
    // init@24425
    this.init();
    this.icon = null;
    this.label = null;
    this.gauge = null;
    this.gain = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("xp-gain-notification", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("xp-gain-notification", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "label"});
    this.label = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "gauge"});
    this.gauge = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "gain"});
    this.gain = tmp.obj;
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.win.UnlockedRecipes) {
  // addClass@3794
  reg0.dom.addClass("show");
}

static function <none>(_: other) {}

