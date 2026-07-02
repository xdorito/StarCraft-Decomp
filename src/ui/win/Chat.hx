// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.Chat extends lib.GameAccess {
  var hudMessages: ui.win.ChatMessageBuffer;
  var channels: haxe.ds.EnumValueMap;
  var selectedChannelId: other;

  static function getMaxCharacters(channelId: other): Int {
    if (channelId == [unknown enum variant]) {
      return $Const.ChatCorpoMaxCharacters;
    }
    return $Const.ChatMaxCharacters;
  }

  static function cleanMessage(text: <none>, channelId: other): <none> {
    // getMaxCharacters@13774
    if (text.length > getMaxCharacters(channelId)) {
      return "";
    }
    // replace@490
    text = replace(text, "
", "");
    // replace@490
    text = replace(text, "", "");
    // replace@490
    text = replace(text, "	", " ");
    // htmlEscape@16268
    text = htmlEscape(text, null);
    // trim@15799
    text = trim(text);
    return text;
  }

  static function __constructor__(_: ui.win.Chat) {
    this.selectedChannelId = [unknown enum variant];
    this.channels = new haxe.ds.EnumValueMap@2251();
    this.hudMessages = new ui.win.ChatMessageBuffer@2248($Const.ChatHudMaxMessages);
    if (this.channels == null) {
    } else {
      if (this.channels. == null) {
        this.channels. = this.channels;
      }
    }
    // set@13569
    this.channels.set([unknown enum variant], new ui.win.ChatMessageBuffer@2248($Const.ChatMaxProximityMessages));
    if (this.channels == null) {
    } else {
      if (this.channels. == null) {
        this.channels. = this.channels;
      }
    }
    // set@13569
    this.channels.set([unknown enum variant], new ui.win.ChatMessageBuffer@2248($Const.ChatMaxCorpoMessages));
  }

  function formatMessage(_: other): <none> {
    // startsWith@15800
    if (startsWith(m.text, "@emote_")) {
      if (m.sender != null) {
      }
      if (m.sender == $Game._inst.me) {
        return null;
      }
      // split@7
      var s = m.text.split("_");
      if (s.length <= 1) {
      }
      // __add__@21
      // resolve@551
      var inf = $Data.icon.resolve("EmoteCommand_" + s.array[1], true, false);
      if (inf == null) {
        return null;
      }
      // getName@6895
      // replace@490
      // __add__@21
      // __add__@21
      return "<emote>" + replace(inf.desc, "::name::", m.sender.getName()) + "</emote>";
    }
    var userTag = if (m.sender == $Game._inst.me) {
      "myname";
    } else {
      "username";
    };
    var name = if (m.sender != null) {
      // getName@6895
      m.sender.getName();
    } else {
      "";
    };
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    return "<" + userTag + ">" + name + "</" + userTag + ">: " + m.text;
  }

  function receiveMessage(_: other) {
    // push@13769
    this.hudMessages.push(message);
    // get@13570
    // push@13769
    this.channels.get(message.channelId).push(message);
  }

  function getChannel(_: other): ui.win.ChatMessageBuffer {
    // get@13570
    return this.channels.get(cid);
  }

  function isMuted(): Bool {
    return $Main.PREFS.chatMute;
  }

  function setMuted(_: Bool) {
    // isMuted@13767
    if (b != this.isMuted()) {
      $Main.PREFS.chatMute = b;
      savePrefs();
    }
  }
}

class ui.win.ChatMessageBuffer {
  var items: hl.types.ArrayObj;
  var counter: Int;

  static function __constructor__(capacity: ui.win.ChatMessageBuffer, _: Int) {
    this.counter = 0;
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    // resize@83
    this.items.resize(capacity);
  }

  function push(_: other) {
    var i = this.counter % this.items.length;
    if (this.items.length <= i) {
      // __expand@84
      this.items.__expand(i);
    }
    this.items.array[i] = m;
    this.counter++;
    this.counter = this.counter;
  }

  function forEach(_: Function) {
    var capacity = this.items.length;
    var wc = this.counter % capacity;
    if (capacity <= this.counter) {
      while (capacity > wc) {
        var i = wc;
        i++;
        if (this.items.length <= i) {
        }
        f(this.items.array[i]);
      }
    }
    while (reg6 > 0) {
      i = 0;
      i++;
      if (this.items.length <= i) {
      }
      f(this.items.array[i]);
    }
  }

  function get(_: Int): other {
    var capacity = this.items.length;
    var low = this.counter - capacity;
    if (low > mi) {
      return null;
    }
    var i = mi % capacity;
    if (this.items.length <= i) {
    }
    return this.items.array[i];
  }
}

class ui.win.$ChatMessageBuffer extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.counter = 0;
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    // resize@83
    this.items.resize(capacity);
  }
}

class ui.win.$Chat extends hl.Class {

  dynamic function getMaxCharacters(): Int {
    if (channelId == [unknown enum variant]) {
      return $Const.ChatCorpoMaxCharacters;
    }
    return $Const.ChatMaxCharacters;
  }

  dynamic function cleanMessage(channelId: other): <none> {
    // getMaxCharacters@13774
    if (text.length > getMaxCharacters(channelId)) {
      return "";
    }
    // replace@490
    text = replace(text, "
", "");
    // replace@490
    text = replace(text, "", "");
    // replace@490
    text = replace(text, "	", " ");
    // htmlEscape@16268
    text = htmlEscape(text, null);
    // trim@15799
    text = trim(text);
    return text;
  }

  dynamic function __constructor__() {
    this.selectedChannelId = [unknown enum variant];
    this.channels = new haxe.ds.EnumValueMap@2251();
    this.hudMessages = new ui.win.ChatMessageBuffer@2248($Const.ChatHudMaxMessages);
    if (this.channels == null) {
    } else {
      if (this.channels. == null) {
        this.channels. = this.channels;
      }
    }
    // set@13569
    this.channels.set([unknown enum variant], new ui.win.ChatMessageBuffer@2248($Const.ChatMaxProximityMessages));
    if (this.channels == null) {
    } else {
      if (this.channels. == null) {
        this.channels. = this.channels;
      }
    }
    // set@13569
    this.channels.set([unknown enum variant], new ui.win.ChatMessageBuffer@2248($Const.ChatMaxCorpoMessages));
  }
}

class ui.win.$ChatWindow extends hl.Class {
  var slowUpdateSeconds: Float;
  var ref: domkit.CompChatWindow;

  dynamic function __constructor__(_: ui.win.Chat) {
    this.prevInputHeight = -1;
    this.prevAnchorMessage = null;
    this.prevAnchorMessageY = -1;
    this.prevScrollY = -1;
    this.followLastMessage = true;
    this.nextSlowUpdateTime = 0;
    // alloc_array@333
    // <none>@334
    this.messages = <none>(alloc_array([missing expr], 0));
    this.lastMessageCounter = 0;
    // alloc_array@333
    // <none>@334
    this.tabs = <none>(alloc_array([missing expr], 0));
    this.chat = chat;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    this.modalBg.alpha = 0;
    // set_group@10242
    // get_game@8357
    // syncVisibility@14032
    this.get_game().ui.huds.chatHud.syncVisibility();
  }

  dynamic function isScrolledToBottom(): Bool {
    var h = f.contentHeight - f.calculatedHeight;
    return false;
  }
}

// <failed to decompile class ui.win.ChatWindow>

static function <none>(ic: <none>, enabled: other): ui.comp.Button {
  enabled = if (enabled == null) {
    true;
  } else {
    enabled;
  };
  var b = new ui.comp.Button@1105(ic, null, null, null);
  b = new ui.comp.Button@1105(true);
  // set_enable@8663
  return b;
}

static function <none>(_: other) {
  // setCurrentTab@15842
  reg0.1.setCurrentTab(reg0.0.cid);
}

static function <none>(_: ui.win.ChatWindow) {
  if (reg0.followLastMessage) {
    reg0.followLastMessage = false;
    // scrollToBottom@15838
    reg0.scrollToBottom();
  } else {
    // get_textHeight@8395
    if (reg0.prevInputHeight != reg0.input.get_textHeight()) {
      // get_textHeight@8395
      reg0.prevInputHeight = reg0.input.get_textHeight();
      // scrollToBottom@15838
      reg0.scrollToBottom();
    } else {
      if (reg0.prevAnchorMessage != null) {
        var am = null;
        while (reg0.messages.length > 0) {
          if (reg0.messages.length <= 0) {
          }
          0++;
          if (reg0.messages.array[0].m == reg0.prevAnchorMessage) {
            am = reg0.messages.array[0];
            break;
          }
        }
        if (am != null) {
          var dy = am.obj.y - reg0.prevAnchorMessageY;
          // set_scrollPosY@8302
        }
      }
    }
  }
  reg0.prevAnchorMessage = null;
}

static function <none>(m: ui.win.ChatWindow, _: other) {
  var obj = new ui.comp.FmtText@1123(m.historyList);
  // formatMessage@13764
  var str = m.chat.formatMessage(reg1);
  if (str == null) {
    return;
  }
  // set_text@8414
  // addClass@3794
  obj.dom.addClass(".chat-message");
  // push@64
}

