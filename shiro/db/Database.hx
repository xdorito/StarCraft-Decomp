// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.$Database extends hl.Class {

  dynamic function __constructor__(_: Int) {
    if (this.onUpdateFail == null) {
      // closure : onUpdateFail@13050
      this.onUpdateFail = this.onUpdateFail;
    }
    if (this.onFatalError == null) {
      // closure : onFatalError@13051
      this.onFatalError = this.onFatalError;
    }
    this.autoVersioning = true;
    this.serverID = serverID;
    if (0 <= serverID) {
    }
    if (131072 <= serverID) {
      // thrown@23
      throw thrown("Invalid ServerDB ID")
    }
    this.seed = serverID << 18;
    // random@386
    this.increment = random(262144);
    this.deadlock = new shiro.db.DataObject@854();
    this.deadlock.dataSize = -1;
  }
}

