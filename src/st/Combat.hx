// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class st.Combat>

class st.$Combat extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: st.Combat) {
    var v = __this.position;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    if (__this.participants == null) {
    }
    if (__this.participants.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.participants.array.length + 1);
      while (__this.participants.array.length > 0) {
        if (__this.participants.array.length <= 0) {
        }
        0++;
        if (__this.participants.array.array[0] == null) {
        }
        if (__this.participants.array.array[0]. == null) {
          __this.participants.array.array[0]. = __this.participants.array.array[0];
        }
        __ctx.input(__this.participants.array.array[0]);
      }
    }
  }

  dynamic function doUnserialize(__this: st.Combat) {
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_position@11008
    } else {
      fbits--;
      // getFloat@358
      var x_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var y_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var z_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // set_position@11008
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        var e0 = __ctx.usedStructs(ent.$Unit, ent.$Unit.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_participants@11011
  }

  dynamic function __constructor__(unit2: ent.Unit, parentState: ent.Unit, _: shiro.db.State) {
    // alloc_array@333
    // <none>@334
    this.delayedAttacks = <none>(alloc_array([missing expr], 0));
    this.databaseFlags = this.databaseFlags || 1;
    // __constructor__@5334
    __constructor__(this, parentState);
    // set_position@11008
    // getClass@15771
    if (getClass(this) == st.$Combat) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

static function <none>(item: other, attr: st.ItemBase, defaultValue: <none>, _: other): Float {
  defaultValue = if (reg3 == null) {
    0;
  } else {
    reg3;
  };
  if (item.1 != null) {
    // get@1423
  }
  if (null != null) {
  }
  // getCombatAttribute@20621
  return getCombatAttribute(attr, item.0.kind, defaultValue, null, defaultValue);
}

static function <none>(e: ent.Unit, _: ent.Unit): Bool {
  if (reg1._targetLock == e) {
    // isInBack@10942
  }
  if (reg1.combat.isInBack()) {
  }
  return false;
}

