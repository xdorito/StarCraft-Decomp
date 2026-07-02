// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$MainLoop extends hl.Class {

  dynamic function add(priority: other): haxe.Event {
    priority = if (priority == null) {
      0;
    } else {
      priority;
    };
    // add@2842
    return get_main().add(f, priority);
  }
}

class haxe.MainLoop {

  static function add(f: Function, priority: other): haxe.Event {
    priority = if (priority == null) {
      0;
    } else {
      priority;
    };
    // add@2842
    return get_main().add(f, priority);
  }
}

