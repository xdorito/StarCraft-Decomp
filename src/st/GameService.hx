// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$GameService extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__() {
    this.databaseFlags = this.databaseFlags || 1;
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$GameService) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.service.$MissionManager extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.tempPinned = <none>(alloc_array([missing expr], 0));
    this.pendingChecks = new haxe.ds.IntMap@344();
    this.cachedActiveSteps = new haxe.ds.IntMap@344();
    this.apiCache = new haxe.ds.Int64Map@156();
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$MissionManager) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: st.service.MissionManager) {}
}

class st.GameService extends st.State {
  static var __clid: Int;

  static function __constructor__(_: st.GameService) {
    this.databaseFlags = this.databaseFlags || 1;
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$GameService) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function getService(_: hl.Class): st.GameService {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getService@12765
    return get_value(st.$State.CURRENT_MODE).0.state.getService(cl);
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode != 1) {
    }
    if (mode == 0) {
      if (client != null) {
      }
      return false;
    }
    // networkAllow@5006
    return this.networkAllow(mode, prop, client);
  }

  function isCurrentServer(): Bool {
    return true;
  }

  function getCLID(): Int {
    return st.$GameService.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

class st.service.$Teleport extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__() {
    this.lastDest = null;
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$Teleport) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: st.service.Teleport) {}
}

