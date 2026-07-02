// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ent.b.Region>

class ent.b.$Region extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(k: shiro.db.State, o: <none>, sk: st.Corpo, _: <none>) {
    // set_owner@13644
    // __constructor__@5702
    __constructor__(this, s, k, sk);
    // getClass@15771
    if (getClass(this) == ent.b.$Region) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.b.Region) {
    // set_owner@13644
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg14++;
          // getInt@5133
          if (__ctx.getInt() == 0) {
            break;
          }
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg20++;
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = __ctx.usedStructs(ent.$Enemy, ent.$Enemy.__clid);
          }
          if (<none>(alloc_array([missing expr], 0)) == null) {
            var e0 = null;
          }
          e0 = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
              new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
            }
            <none>(alloc_array([missing expr], 0)).array[0]["bindHost"](new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_spawned@13647
    } else {
      // set_spawned@13647
    }
  }

  dynamic function doSerialize(__this: ent.b.Region) {
    if (__this.owner == null) {
    } else {
      if (__this.owner. == null) {
        __this.owner. = __this.owner;
      }
    }
    __ctx.input(__this.owner);
    if (__ctx.visibilityGroups && 1 != 0) {
      if (__this.spawned == null) {
      }
      if (__this.spawned.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.spawned.array.length + 1);
        while (__this.spawned.array.length > 0) {
          if (__this.spawned.array.length <= 0) {
          }
          0++;
          if (__this.spawned.array.array[0] == null) {
          }
          if (__this.spawned.array.array[0].array == null) {
            // addByte@5118
            __ctx.addByte(0);
            break;
          }
          // addInt@5121
          __ctx.addInt(__this.spawned.array.array[0].array.length + 1);
          while (__this.spawned.array.array[0].array.length > 0) {
            if (__this.spawned.array.array[0].array.length <= 0) {
            }
            0++;
            if (__this.spawned.array.array[0].array.array[0] == null) {
            }
            if (__this.spawned.array.array[0].array.array[0]. == null) {
              __this.spawned.array.array[0].array.array[0]. = __this.spawned.array.array[0].array.array[0];
            }
            __ctx.input(__this.spawned.array.array[0].array.array[0]);
          }
        }
      }
    }
  }
}

