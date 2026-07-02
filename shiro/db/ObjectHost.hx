// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class shiro.db.ObjectHost>

class shiro.db.$ObjectHost extends hl.Class {

  dynamic function __constructor__(_: shiro.db.ObjectDB) {
    // alloc_array@333
    // <none>@334
    this.toClear = <none>(alloc_array([missing expr], 0));
    this.markCount = 0;
    // __constructor__@13068
    __constructor__(this);
    this.db = db;
    // closure : flushProps@13069
    db.flushChanges = this.flushProps;
  }
}

