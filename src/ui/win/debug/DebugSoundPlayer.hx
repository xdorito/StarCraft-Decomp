// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugSoundPlayer extends hl.Class {
  var ref: domkit.CompDebugSoundPlayer;

  dynamic function __constructor__() {
    this.sfx = null;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.DebugSoundPlayer extends ui.Window {
  var sfx: shiro.audio.SoundObject;
  var soundList: h2d.Flow;
  static var ref: domkit.CompDebugSoundPlayer;

  static function __constructor__(_: ui.win.debug.DebugSoundPlayer) {
    this.sfx = null;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    reg1.init();
    // set_enableModal@10234
    // set_enableClose@10232
    this.soundList = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-sound-player", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-sound-player", null);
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "soundList"});
    this.soundList = tmp.obj;
    // copy@78
    var sounds = $Data.sound.all.copy();
    // closure : <none>@22249
    if ((a: other, b: other) -> {
      if (a.id == null) {
      }
      // __add__@21
      var sa = "" + a.id;
      if (b.id == null) {
      }
      // __add__@21
      var sb = "" + b.id;
      if (sb > sa) {
        return -1;
      }
      if (sa > sb) {
        return 1;
      }
      return 0;
    } == null) {
    } else {
      // closure : <none>@22250
    }
    // sort@68
    sounds.sort((a: other, b: other) -> {
      if (a.id == null) {
      }
      // __add__@21
      var sa = "" + a.id;
      if (b.id == null) {
      }
      // __add__@21
      var sb = "" + b.id;
      if (sb > sa) {
        return -1;
      }
      if (sa > sb) {
        return 1;
      }
      return 0;
    }.<none>);
    while (sounds.length > 0) {
      if (sounds.length <= 0) {
        var sound = null;
      }
      sound = sounds.array[0];
      0++;
      if (sound.id == null) {
      }
      // closure capture
      <construct0>().0 = sound;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22251
    }
  }

  function play(_: <none>) {
    var game = $Game._inst;
    var entity = if (game.me.persona != null) {
      game.me.persona;
    } else {
      game.me.currentShip;
    };
    // stop@22247
    this.stop();
    // play@16634
    this.sfx = play(kind, null, null);
    this.sfx.entity = entity;
    this.sfx.follow = entity.obj;
  }

  function stop() {
    if (this.sfx != null) {
      // stop@8227
      this.sfx.stop(null);
      // release@8228
      this.sfx.release();
      this.sfx = null;
    }
  }
}

static function <none>(a: other, b: other): Int {
  if (a.id == null) {
  }
  // __add__@21
  var sa = "" + a.id;
  if (b.id == null) {
  }
  // __add__@21
  var sb = "" + b.id;
  if (sb > sa) {
    return -1;
  }
  if (sa > sb) {
    return 1;
  }
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // play@22246
  reg0.1.play(reg0.0.id);
}

