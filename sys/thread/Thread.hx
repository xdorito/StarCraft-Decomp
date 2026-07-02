// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.thread.Thread {
  var impl: other;
  var messages: other;
  var events: haxe.EventLoop;
  var isBlocking: Bool;
  var name: <none>;
  var isNative: Bool;
  static var threads: hl.types.ArrayObj;
  static var mutex: other;
  static var mainThread: sys.thread.Thread;
  static var currentTLS: other;

  dynamic function onAbort(_: haxe.Exception) {
    var name = this.name;
    name = if (name == null) {
      "";
    } else {
      // __add__@21
      " " + name;
    };
    // __add__@21
    // __add__@21
    // get_message@2489
    // __add__@21
    // get_stack@2491
    // toString@14286
    // __add__@21
    // println@454
    println("THREAD" + name + " ABORTED : " + e.get_message() + toString(e.get_stack()));
  }

  static function __constructor__(impl: sys.thread.Thread, _: other) {
    if (this.onAbort == null) {
      // closure : onAbort@2853
      this.onAbort = this.onAbort;
    }
    this.isBlocking = true;
    this.impl = impl;
    if (impl != null) {
      // getName@19311
      // set_name@2850
    }
  }

  static function readMessage(blocking: Bool): Dynamic {
    var t = current();
    if (t.messages == null) {
      // mutex_acquire@19305
      mutex_acquire(sys.thread.$Thread.mutex);
      if (t.messages == null) {
        t.messages = _hx_new();
      }
      // mutex_release@19306
      mutex_release(sys.thread.$Thread.mutex);
    }
    // deque_pop@19324
    return deque_pop(t.messages, blocking);
  }

  static function create(name: <none>, job: Function, onAbort: Function): sys.thread.Thread {
    // mutex_acquire@19305
    mutex_acquire(sys.thread.$Thread.mutex);
    var t = new sys.thread.Thread@317(null);
    t.events = new haxe.EventLoop@313();
    t.events.thread = t;
    // push@64
    // mutex_release@19306
    mutex_release(sys.thread.$Thread.mutex);
    if (onAbort != null) {
      t.onAbort = onAbort;
    }
    // closure capture
    <construct0>().0 = name;
    // closure capture
    <construct0>().1 = job;
    // closure capture
    <construct0>().2 = t;
    // closure : <none>@19325
    // thread_create@19307
    t.impl = thread_create((_: other) -> {
      reg0.2.impl = thread_current();
      if (reg0.0 != null) {
        // set_name@2850
      }
      // set_value@14402
      var exception = null;
      try {
        // set_error_handler@16392
        set_error_handler(null);
        reg0.1();
        // loop@2837
        reg0.2.events.loop();
      }
      // caught@2493
      var e = caught(set_value(sys.thread.$Thread.currentTLS, reg0.2));
      if (true) {
        exception = e;
      } else {
        throw set_value(sys.thread.$Thread.currentTLS, reg0.2)
      }
      // dispose@2852
      reg0.2.dispose();
      if (exception != null) {
        reg0.2.onAbort(exception);
      }
      // release@2860
      sys.thread.$Thread.mainThread.events.lockTime.release();
    });
    if (name != null) {
      // set_name@2850
    }
    return t;
  }

  static function hasBlocking(): Bool {
    var me = current();
    // mutex_acquire@19305
    mutex_acquire(sys.thread.$Thread.mutex);
    while (sys.thread.$Thread.threads.length > 0) {
      if (sys.thread.$Thread.threads.length <= 0) {
        var t = null;
      }
      t = sys.thread.$Thread.threads.array[0];
      0++;
      if (t.impl != me.impl) {
        if (t.isBlocking) {
          // mutex_release@19306
          mutex_release(sys.thread.$Thread.mutex);
          return true;
        }
      }
    }
    // mutex_release@19306
    mutex_release(sys.thread.$Thread.mutex);
    return false;
  }

  static function current(): sys.thread.Thread {
    // get_value@15807
    var t = get_value(sys.thread.$Thread.currentTLS);
    if (t != null) {
      return t;
    }
    var impl = thread_current();
    t = new sys.thread.Thread@317(impl);
    t.isNative = true;
    // mutex_acquire@19305
    mutex_acquire(sys.thread.$Thread.mutex);
    // push@64
    // mutex_release@19306
    mutex_release(sys.thread.$Thread.mutex);
    // set_value@14402
    return t;
  }

  function set_name(_: <none>): <none> {
    this.name = n;
    if (this.impl != null) {
      if (this.name == null) {
      }
      // setName@19309
      setName(this.impl, this.name);
    }
    return n;
  }

  function sendMessage(_: Dynamic) {
    if (this.messages == null) {
      // mutex_acquire@19305
      mutex_acquire(sys.thread.$Thread.mutex);
      if (this.messages == null) {
        this.messages = _hx_new();
      }
      // mutex_release@19306
      mutex_release(sys.thread.$Thread.mutex);
    }
    // deque_add@19326
    deque_add(this.messages, msg);
  }

  function dispose() {
    // mutex_acquire@19305
    mutex_acquire(sys.thread.$Thread.mutex);
    // remove@74
    // mutex_release@19306
    mutex_release(sys.thread.$Thread.mutex);
    // set_value@14402
    // dispose@2836
    this.events.dispose();
  }
}

class sys.thread.$Thread extends hl.Class {
  var threads: hl.types.ArrayObj;
  var mutex: other;
  var mainThread: sys.thread.Thread;
  var currentTLS: other;

  dynamic function __constructor__(_: other) {
    if (this.onAbort == null) {
      // closure : onAbort@2853
      this.onAbort = this.onAbort;
    }
    this.isBlocking = true;
    this.impl = impl;
    if (impl != null) {
      // getName@19311
      // set_name@2850
    }
  }

  dynamic function readMessage(): Dynamic {
    var t = current();
    if (t.messages == null) {
      // mutex_acquire@19305
      mutex_acquire(sys.thread.$Thread.mutex);
      if (t.messages == null) {
        t.messages = _hx_new();
      }
      // mutex_release@19306
      mutex_release(sys.thread.$Thread.mutex);
    }
    // deque_pop@19324
    return deque_pop(t.messages, blocking);
  }

  dynamic function create(job: Function, onAbort: Function): sys.thread.Thread {
    // mutex_acquire@19305
    mutex_acquire(sys.thread.$Thread.mutex);
    var t = new sys.thread.Thread@317(null);
    t.events = new haxe.EventLoop@313();
    t.events.thread = t;
    // push@64
    // mutex_release@19306
    mutex_release(sys.thread.$Thread.mutex);
    if (onAbort != null) {
      t.onAbort = onAbort;
    }
    // closure capture
    <construct0>().0 = name;
    // closure capture
    <construct0>().1 = job;
    // closure capture
    <construct0>().2 = t;
    // closure : <none>@19325
    // thread_create@19307
    t.impl = thread_create((_: other) -> {
      reg0.2.impl = thread_current();
      if (reg0.0 != null) {
        // set_name@2850
      }
      // set_value@14402
      var exception = null;
      try {
        // set_error_handler@16392
        set_error_handler(null);
        reg0.1();
        // loop@2837
        reg0.2.events.loop();
      }
      // caught@2493
      var e = caught(set_value(sys.thread.$Thread.currentTLS, reg0.2));
      if (true) {
        exception = e;
      } else {
        throw set_value(sys.thread.$Thread.currentTLS, reg0.2)
      }
      // dispose@2852
      reg0.2.dispose();
      if (exception != null) {
        reg0.2.onAbort(exception);
      }
      // release@2860
      sys.thread.$Thread.mainThread.events.lockTime.release();
    });
    if (name != null) {
      // set_name@2850
    }
    return t;
  }

  dynamic function hasBlocking(): Bool {
    var me = current();
    // mutex_acquire@19305
    mutex_acquire(sys.thread.$Thread.mutex);
    while (sys.thread.$Thread.threads.length > 0) {
      if (sys.thread.$Thread.threads.length <= 0) {
        var t = null;
      }
      t = sys.thread.$Thread.threads.array[0];
      0++;
      if (t.impl != me.impl) {
        if (t.isBlocking) {
          // mutex_release@19306
          mutex_release(sys.thread.$Thread.mutex);
          return true;
        }
      }
    }
    // mutex_release@19306
    mutex_release(sys.thread.$Thread.mutex);
    return false;
  }

  dynamic function current(): sys.thread.Thread {
    // get_value@15807
    var t = get_value(sys.thread.$Thread.currentTLS);
    if (t != null) {
      return t;
    }
    var impl = thread_current();
    t = new sys.thread.Thread@317(impl);
    t.isNative = true;
    // mutex_acquire@19305
    mutex_acquire(sys.thread.$Thread.mutex);
    // push@64
    // mutex_release@19306
    mutex_release(sys.thread.$Thread.mutex);
    // set_value@14402
    return t;
  }
}

static function <none>(_: other) {
  reg0.2.impl = thread_current();
  if (reg0.0 != null) {
    // set_name@2850
  }
  // set_value@14402
  var exception = null;
  try {
    // set_error_handler@16392
    set_error_handler(null);
    reg0.1();
    // loop@2837
    reg0.2.events.loop();
  }
  // caught@2493
  var e = caught(set_value(sys.thread.$Thread.currentTLS, reg0.2));
  if (true) {
    exception = e;
  } else {
    throw set_value(sys.thread.$Thread.currentTLS, reg0.2)
  }
  // dispose@2852
  reg0.2.dispose();
  if (exception != null) {
    reg0.2.onAbort(exception);
  }
  // release@2860
  sys.thread.$Thread.mainThread.events.lockTime.release();
}

