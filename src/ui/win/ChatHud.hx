// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ChatHud extends ui.comp.Element {
  var chat: ui.win.Chat;
  var lastMessageCounter: Int;
  var messages: hl.types.ArrayObj;
  var historyContainer: h2d.Flow;
  static var ref: domkit.CompChatHud;

  static function __constructor__(chat: ui.win.ChatHud, parent: ui.win.Chat, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.messages = <none>(alloc_array([missing expr], 0));
    this.lastMessageCounter = 0;
    this.chat = chat;
    // __constructor__@8666
    __constructor__(this, parent);
    this.historyContainer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("chat-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("chat-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "history-container";
    new dynobj@10325()["id"] = "history-container";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.historyContainer = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "hint-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Chat";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("icon", tmp3, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get@532
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_game@8357
    // getKeyCode@4949
    // set_text@8414
    // regularUpdate@14033
    this.regularUpdate();
  }

  function syncVisibility() {
    // get_game@8357
    if (!this.get_game().me.solo) {
      if (!$Main.PREFS.demo) {
        // get_game@8357
        if (null == null) {
        } else {
          // closure : <none>@15855
        }
        // getWindow@13701
      }
    }
    if (this.get_game().ui.getWindow(ui.win.$ChatWindow, null.<none>) == null) {
    }
    // set_visible@3102
  }

  function regularUpdate() {
    // syncVisibility@14032
    this.syncVisibility();
    // isMuted@13767
    var messageDuration = $Const.ChatHudMessageDuration;
    var maxMessages = $Const.ChatHudMaxMessages;
    // get_game@8357
    var now = this.get_game().state.time;
    var oldTime = now - messageDuration;
    while (this.messages.length > 0) {
      if (this.messages.length <= 0) {
        var m = null;
      }
      m = this.messages.array[0];
      if (oldTime <= m.receptionTime) {
      }
      if (this.messages.length > maxMessages) {
        if (m.obj != null) {
          if (m.obj.parent != null) {
            m.obj.parent.visible(m.obj);
          }
        }
        // shift@66
      }
      break;
    }
    if (this.lastMessageCounter == this.chat.hudMessages.counter) {
      return;
    }
    while (this.chat.hudMessages.counter > this.lastMessageCounter) {
      var i = this.lastMessageCounter;
      i++;
      // get@13771
      m = this.chat.hudMessages.get(i);
      if (m == null) {
        continue;
      }
      // formatMessage@13764
      var str = this.chat.formatMessage(m);
      if (str == null) {
        continue;
      }
      var ft = new ui.comp.FmtText@1123(this.historyContainer);
      // set_text@8414
      // addClass@3794
      ft.dom.addClass(".chat-message");
      // push@64
    }
    this.lastMessageCounter = this.chat.hudMessages.counter;
  }

  function updateFakeMessages() {
    // closure : <none>@20047
    var generateWord = () -> {
      // math_floor@619
      var nc = 1 + math_floor(random() * 12);
      var w = "";
      var chars = "abcdefghijklmnopqrstuvwxyz";
      var i = 0;
      while (nc > i) {
        i++;
        // math_floor@619
        var ci = math_floor(random() * chars.length);
        // charAt@2
        // __add__@21
        w = w + chars.charAt(ci);
      }
      return w;
    };
    // isDown@15802
    if (isDown(17)) {
      // math_floor@619
      var wc = 1 + math_floor(random() * 12);
      var msg = "";
      while (wc > 0) {
        var i = 0;
        i++;
        if (i > 0) {
          // __add__@21
          msg = msg + " ";
        }
        // __add__@21
        msg = msg + generateWord();
      }
      // get_game@8357
      // getTime@418
      // receiveMessage@13765
      this.chat.receiveMessage({channelId: [unknown enum variant], sender: this.get_game().me, text: msg, time: now().getTime()});
    }
  }
}

class ui.win.$ChatHud extends hl.Class {
  var ref: domkit.CompChatHud;

  dynamic function __constructor__(parent: ui.win.Chat, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.messages = <none>(alloc_array([missing expr], 0));
    this.lastMessageCounter = 0;
    this.chat = chat;
    // __constructor__@8666
    __constructor__(this, parent);
    this.historyContainer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("chat-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("chat-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "history-container";
    new dynobj@10325()["id"] = "history-container";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.historyContainer = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "hint-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Chat";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("icon", tmp3, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get@532
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_game@8357
    // getKeyCode@4949
    // set_text@8414
    // regularUpdate@14033
    this.regularUpdate();
  }
}

static function <none>(): <none> {
  // math_floor@619
  var nc = 1 + math_floor(random() * 12);
  var w = "";
  var chars = "abcdefghijklmnopqrstuvwxyz";
  var i = 0;
  while (nc > i) {
    i++;
    // math_floor@619
    var ci = math_floor(random() * chars.length);
    // charAt@2
    // __add__@21
    w = w + chars.charAt(ci);
  }
  return w;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ChatHud {
  return new ui.win.ChatHud@2246(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

