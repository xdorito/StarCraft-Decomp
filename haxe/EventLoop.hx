// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.Event {
  var prev: haxe.Event;
  var next: haxe.Event;
  var callb: Function;
  var loop: haxe.EventLoop;
  var priority: Int;
  var isBlocking: Bool;
  var toRemove: Bool;
  var nextRun: Float;

  static function __constructor__(loop: haxe.Event, p: haxe.EventLoop, _: Int) {
    this.nextRun = $Math.NEGATIVE_INFINITY;
    this.isBlocking = true;
    this.loop = loop;
    this.priority = p;
  }

  function delay(fromLastRun: other, _: other) {
    fromLastRun = if (fromLastRun == null) {
      false;
    } else {
      fromLastRun;
    };
    if (t == null) {
    } else {
      if (fromLastRun) {
        // math_isfinite@623
      }
      if (math_isfinite(this.nextRun)) {
      }
    }
    this.nextRun = sys_time() + t;
  }

  function stop() {
    // stop@2846
    this.loop.stop(this);
  }

  function start(_: Function) {
    this.callb = callb;
    // start@2845
    this.loop.start(this);
  }

  function isStopped(): Bool {
    if (!this.toRemove) {
      if (this.prev == null) {
      }
    }
    if (this.loop.events == this) {
    }
    return true;
  }
}

// <failed to decompile class haxe.EventLoop>

class haxe.$EventLoop extends hl.Class {
  var main: haxe.EventLoop;

  dynamic function hasRunningThreads(): Bool {
    return hasBlocking();
  }

  dynamic function get_main(): haxe.EventLoop {
    if (haxe.$EventLoop.main == null) {
      haxe.$EventLoop.main = new haxe.EventLoop@313();
    }
    return haxe.$EventLoop.main;
  }

  dynamic function get_current(): haxe.EventLoop {
    var events = current().events;
    if (events == null) {
      // thrown@23
      throw thrown("The current thread doesn't have an event loop.")
    }
    return events;
  }

  dynamic function __constructor__() {
    this.promiseCount = 0;
    this.mutex = _hx_new();
    this.lockTime = new sys.thread.Lock@315();
  }
}

class haxe.$Event extends hl.Class {

  dynamic function __constructor__(p: haxe.EventLoop, _: Int) {
    this.nextRun = $Math.NEGATIVE_INFINITY;
    this.isBlocking = true;
    this.loop = loop;
    this.priority = p;
  }
}

static function <none>(_: other) {
  // delay@2831
  reg0.2.delay(reg0.1, true);
  reg0.0();
}

static function <none>(_: other) {
  // stop@2832
  reg0.1.stop();
  reg0.0();
}

