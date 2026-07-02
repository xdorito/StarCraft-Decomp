// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$ItemOrder extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(player: st.ItemBase, uid: st.Player, _: Int) {
    // getKind@6667
    // __constructor__@6702
    __constructor__(this, item.getKind());
    this.item = item;
    this.uid = uid;
    this.player = player;
  }
}

class st.ItemOrder extends st.ItemBase {
  var item: st.ItemBase;
  var uid: Int;
  var player: st.Player;
  static var __clid: Int;

  static function __constructor__(item: st.ItemOrder, player: st.ItemBase, uid: st.Player, _: Int) {
    // getKind@6667
    // __constructor__@6702
    __constructor__(this, item.getKind());
    this.item = item;
    this.uid = uid;
    this.player = player;
  }

  function isSame(_: st.ItemBase): Bool {
    // check@14
    if (st.$ItemOrder.check(it)) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null == this.uid) {
    }
    return false;
  }

  function getCLID(): Int {
    return st.$ItemOrder.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@6692
    this.serialize(__ctx);
    var v = this.item;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
    // addInt@5121
    __ctx.addInt(this.uid);
    if (this.player == null) {
    } else {
      if (this.player. == null) {
        this.player. = this.player;
      }
    }
    __ctx.input(this.player);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@6693
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.item != null) {
      this.item.<field19>(mark, from);
    }
    if (this.player != null) {
      // markReferences@6925
      this.player.markReferences(mark, from);
    }
  }

  function clearReferences(_: Int) {
    if (this.item != null) {
      this.item.<field20>(mark);
    }
    if (this.player != null) {
      if (this.player.__mark && -2147483648 != 0) {
        this.player = null;
      } else {
        // clearReferences@7001
        this.player.clearReferences(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@6697
    this.unserialize(__ctx);
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
      null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@6700
      doUnserialize(__ctx);
    };
    this.item = v0;
    // getInt@5133
    this.uid = __ctx.getInt();
    this.player = __ctx.usedStructs(st.$Player, st.$Player.__clid);
  }
}

