// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.$Loop extends hl.Class {
  var event: dx.Event;

  dynamic function eventLoop(): Bool {
    while (dx.$Window.windows.length > 0) {
      if (dx.$Window.windows.length <= 0) {
        var w = null;
      }
      w = dx.$Window.windows.array[0];
      0++;
      // getNextEvent@3020
      if (w.getNextEvent(e)) {
        e.windowId = w.id;
        return true;
      }
    }
    return false;
  }

  dynamic function processEvents(): Bool {
    while (true) {
      // ui_loop@19286
      switch (ui_loop(false)) {
        case 0:
        case 1:
          continue;
          return false;
      }
    }
    while (eventLoop(dx.$Loop.event)) {
      // eventLoop@27882
      var ret = onEvent(dx.$Loop.event);
      if (dx.$Loop.event.type == 0) {
        if (ret) {
          return false;
        }
      }
    }
    return true;
  }
}

class dx.Loop {
  static var event: dx.Event;

  static function eventLoop(e: dx.Event): Bool {
    while (dx.$Window.windows.length > 0) {
      if (dx.$Window.windows.length <= 0) {
        var w = null;
      }
      w = dx.$Window.windows.array[0];
      0++;
      // getNextEvent@3020
      if (w.getNextEvent(e)) {
        e.windowId = w.id;
        return true;
      }
    }
    return false;
  }

  static function processEvents(onEvent: Function): Bool {
    while (true) {
      // ui_loop@19286
      switch (ui_loop(false)) {
        case 0:
        case 1:
          continue;
          return false;
      }
    }
    while (eventLoop(dx.$Loop.event)) {
      // eventLoop@27882
      var ret = onEvent(dx.$Loop.event);
      if (dx.$Loop.event.type == 0) {
        if (ret) {
          return false;
        }
      }
    }
    return true;
  }
}

