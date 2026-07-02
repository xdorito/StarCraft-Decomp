// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.$Gc extends hl.Class {

  dynamic function stats(): other {
    var tot = 0;
    var count = 0;
    var mem = 0;
    // gc_stats@31220
    gc_stats(tot, count, mem);
    return {allocationCount: count, currentMemory: mem, totalAllocated: tot};
  }

  dynamic function dumpMemory() {
    if (fileName == null) {
    }
    // toUtf8@11
    // gc_dump_memory@31222
    gc_dump_memory("hlmemory.dump".toUtf8());
  }

  dynamic function getLiveObjects(maxCount: other): other {
    maxCount = if (maxCount == null) {
      0;
    } else {
      maxCount;
    };
    // alloc_array@333
    var arr = alloc_array([missing expr], maxCount);
    // gc_get_live_objects@31224
    var count = gc_get_live_objects(cl.__type__, arr);
    var objs = new hl.types.ArrayDyn@122();
    while (maxCount > 0) {
      var i = 0;
      i++;
      if (arr[i] == null) {
        break;
      }
      // push@559
    }
    return {count: count, objs: objs};
  }
}

class hl.Gc {

  static function stats(): other {
    var tot = 0;
    var count = 0;
    var mem = 0;
    // gc_stats@31220
    gc_stats(tot, count, mem);
    return {allocationCount: count, currentMemory: mem, totalAllocated: tot};
  }

  static function dumpMemory(fileName: <none>) {
    if (fileName == null) {
    }
    // toUtf8@11
    // gc_dump_memory@31222
    gc_dump_memory("hlmemory.dump".toUtf8());
  }

  static function getLiveObjects(cl: hl.Class, maxCount: other): other {
    maxCount = if (maxCount == null) {
      0;
    } else {
      maxCount;
    };
    // alloc_array@333
    var arr = alloc_array([missing expr], maxCount);
    // gc_get_live_objects@31224
    var count = gc_get_live_objects(cl.__type__, arr);
    var objs = new hl.types.ArrayDyn@122();
    while (maxCount > 0) {
      var i = 0;
      i++;
      if (arr[i] == null) {
        break;
      }
      // push@559
    }
    return {count: count, objs: objs};
  }
}

