// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.thread.Lock {
  var handle: other;

  static function __constructor__(_: sys.thread.Lock) {
    this.handle = lock_create();
  }

  function wait(_: other): Bool {
    // lock_wait@19320
    return lock_wait(this.handle, timeout);
  }

  function release() {
    // lock_release@19321
    lock_release(this.handle);
  }
}

class sys.thread.$Lock extends hl.Class {

  dynamic function __constructor__() {
    this.handle = lock_create();
  }
}

