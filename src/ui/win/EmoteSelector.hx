// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$EmoteSelector extends hl.Class {
  var PREFIX: <none>;
  var ref: domkit.CompEmoteSelector;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // addClass@3794
    this.dom.addClass("select-window");
    // set_enableClose@10232
    // set_enableModal@10234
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

class ui.win.EmoteSelector extends ui.Window {
  static var PREFIX: <none>;
  static var ref: domkit.CompEmoteSelector;

  static function __constructor__(_: ui.win.EmoteSelector) {
    // __constructor__@10257
    __constructor__(this);
    // addClass@3794
    this.dom.addClass("select-window");
    // set_enableClose@10232
    // set_enableModal@10234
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
    // alloc_array@333
    // <none>@334
    var emotes = <none>(alloc_array([missing expr], 0));
    while ($Data.icon.all.length > 0) {
      reg12++;
      if ($Data.icon.all.length <= 0) {
        var inf = null;
      }
      inf = $Data.icon.all.array[0];
      // split@7
      var split = inf.id.split("_");
      if (split.length <= 0) {
      }
      if (split.array[0] != ui.win.$EmoteSelector.PREFIX) {
        continue;
      }
      // push@64
    }
    var numCols = 3;
    var emptySlots = numCols - emotes.length % numCols % numCols;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("emote-selector", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("emote-selector", null);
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "emotes"});
    while (emotes.length > 0) {
      if (emotes.length <= 0) {
        inf = null;
      }
      inf = emotes.array[0];
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (i % numCols == 0) {
      }
      // appendClasses@3805
      tmp.appendClasses(null, {e: true, next: false});
      // closure capture
      <construct0>().0 = inf;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22811
      tmp.obj.onClick = (_: other) -> {
        // onSelect@15857
        reg0.1.onSelect(reg0.0);
      };
      // set_tipText@8648
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getTile@13707
      var __attrib = ui.$BaseUI.current.getTile(inf.icon);
      // set_src@18779
      set_src(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("src", __attrib);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "border"});
    }
    while (emptySlots > 0) {
      i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (i + reg11.length % numCols == 0) {
      }
      // appendClasses@3805
      tmp.appendClasses(null, {e: true, empty: true, next: false});
    }
  }

  function onSelect(_: other) {
    // tryClose@10240
    // split@7
    var kind = if (emote.id.split("_").length <= 1) {
      null;
    } else {
      emote.id.split("_").array[1];
    };
    // get_game@8357
    // playEmote@13239
    this.get_game().persoCtrl.playEmote(kind);
    // get_game@8357
    // __add__@21
    // rpcSendChatMessage@7119
    this.get_game().me.rpcSendChatMessage("@emote_" + kind, [unknown enum variant]);
  }
}

static function <none>(_: other) {
  // onSelect@15857
  reg0.1.onSelect(reg0.0);
}

