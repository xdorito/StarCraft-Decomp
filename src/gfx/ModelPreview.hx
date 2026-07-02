// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$ModelPreview extends hl.Class {

  dynamic function cleanPreviewObject(prefab: hrt.prefab.Resource, keepFX: other) {
    if (keepFX == null) {
    }
    // alloc_array@333
    // <none>@334
    var toRemove = <none>(alloc_array([missing expr], 0));
    if (prefab != null) {
      // fromPrefab@11752
      var setup = fromPrefab(prefab);
      // alloc_bytes@14396
      alloc_bytes(8)[0 << 2] = 5;
      0++;
      alloc_bytes(8)[0 << 2] = 13;
      0++;
      // allocI32@53
      var props = allocI32(alloc_bytes(8), 2);
      while (props.length > 0) {
        if (props.length <= 0) {
          var p = 0;
        }
        p = props.bytes[0 << 2];
        0++;
        // getSystemPositions@11741
        while (setup.getSystemPositions(p, null, null).length > 0) {
          if (setup.getSystemPositions(p, null, null).length <= 0) {
            var n = null;
          }
          n = setup.getSystemPositions(p, null, null).array[0];
          0++;
          // locateObject@11753
          var m = locateObject(n, preview);
          if (m != null) {
            // push@64
          }
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var markRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@28783
    if (markRec.length <= 0) {
      // __expand@84
      markRec.__expand(0);
    }
    markRec.array[0] = markRec.<none>;
    if (markRec.length <= 0) {
    }
    markRec.array[0](preview, null);
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = "collider";
    alloc_array([missing expr], 5)[1] = "collide";
    alloc_array([missing expr], 5)[2] = "ladder";
    alloc_array([missing expr], 5)[3] = "gameplay";
    alloc_array([missing expr], 5)[4] = "editor";
    // <none>@334
    var names = <none>(alloc_array([missing expr], 5));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var getRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = toRemove;
    // closure capture
    <construct0>().2 = names;
    // closure capture
    <construct0>().3 = getRec;
    // closure : <none>@28784
    if (getRec.length <= 0) {
      // __expand@84
      getRec.__expand(0);
    }
    getRec.array[0] = (o: other, _: h3d.scene.Object) -> {
      var lowerCase = if (reg1.name != null) {
        // toLowerCase@1
        reg1.name.toLowerCase();
      } else {
        null;
      };
      // indexOf@75
      if (o.2.indexOf(lowerCase, null) != -1) {
        // push@64
      } else {
        // isOfType@387
        if (!isOfType(reg1, hrt.prefab.fx.$FX)) {
          // isOfType@387
          if (!isOfType(reg1, hrt.prefab.fx.$FXAnimation)) {
            // isOfType@387
            if (!isOfType(reg1, hrt.prefab.l3d.$TrailObj)) {
              // isOfType@387
            }
          }
        }
        if (isOfType(reg1, h3d.scene.$Light)) {
          if (!o.0) {
            // push@64
          }
        } else {
          // isOfType@387
          if (isOfType(reg1, h3d.$Camera)) {
            // push@64
          } else {
            while (reg1.children.length > 0) {
              reg18++;
              if (reg1.children.length <= 0) {
                var c = null;
              }
              c = reg1.children.array[0];
              if (o.3.length <= 0) {
              }
              o.3.array[0](c);
            }
          }
        }
      }
    };
    if (getRec.length <= 0) {
    }
    getRec.array[0](preview);
    while (toRemove.length > 0) {
      if (toRemove.length <= 0) {
        var c = null;
      }
      c = toRemove.array[0];
      0++;
      if (c != null) {
        if (c.parent != null) {
          // removeChild@3915
          c.parent.removeChild(c);
        }
      }
    }
  }

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.root = root;
    this.positionSlot = root.cullingCollider("Position");
    this.zoneBounds = root.cullingCollider("Zone");
  }
}

// <failed to decompile class gfx.ModelPreview>

static function <none>(o: hl.types.ArrayObj, ignore: h3d.scene.Object, _: other) {
  ignore = if (reg2 == null) {
    false;
  } else {
    reg2;
  };
  if (!ignore) {
    // isOfType@387
    if (!isOfType(ignore, hrt.prefab.fx.$FX)) {
      // isOfType@387
      if (!isOfType(ignore, hrt.prefab.fx.$FXAnimation)) {
        // isOfType@387
        if (!isOfType(ignore, hrt.prefab.l3d.$TrailObj)) {
          // isOfType@387
        }
      }
    }
    if (isOfType(ignore, h3d.scene.$Light)) {
      ignore = true;
    }
  }
  if (ignore) {
    ignore.flags = ignore.flags || 1024;
    if (true) {
      ignore.flags = ignore.flags || 512;
    } else {
      ignore.flags = ignore.flags && 512 ^ -1;
    }
  }
  while (ignore.children.length > 0) {
    reg13++;
    if (ignore.children.length <= 0) {
      o = null;
    }
    o = ignore.children.array[0];
    if (o.length <= 0) {
    }
    o.array[0](o, ignore);
  }
}

static function <none>(o: other, _: h3d.scene.Object) {
  var lowerCase = if (reg1.name != null) {
    // toLowerCase@1
    reg1.name.toLowerCase();
  } else {
    null;
  };
  // indexOf@75
  if (o.2.indexOf(lowerCase, null) != -1) {
    // push@64
  } else {
    // isOfType@387
    if (!isOfType(reg1, hrt.prefab.fx.$FX)) {
      // isOfType@387
      if (!isOfType(reg1, hrt.prefab.fx.$FXAnimation)) {
        // isOfType@387
        if (!isOfType(reg1, hrt.prefab.l3d.$TrailObj)) {
          // isOfType@387
        }
      }
    }
    if (isOfType(reg1, h3d.scene.$Light)) {
      if (!o.0) {
        // push@64
      }
    } else {
      // isOfType@387
      if (isOfType(reg1, h3d.$Camera)) {
        // push@64
      } else {
        while (reg1.children.length > 0) {
          reg18++;
          if (reg1.children.length <= 0) {
            var c = null;
          }
          c = reg1.children.array[0];
          if (o.3.length <= 0) {
          }
          o.3.array[0](c);
        }
      }
    }
  }
}

