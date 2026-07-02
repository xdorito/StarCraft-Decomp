// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$ShuttleStorageUtility extends hl.Class {

  dynamic function findSwap(weightA: Int, numB: Int, weightB: Int, overA: Int, holeA: Int, holeB: Int): other {
    if (weightA > weightB) {
      // findSwap@41825
      var res = findSwap(numB, weightB, numA, weightA, -overA, holeB, holeA);
      return {x: res.y, y: res.x};
    }
    if (0 > numA) {
      // thrown@23
      throw thrown("numA must be positive")
    }
    if (0 > numB) {
      // thrown@23
      throw thrown("numB must be positive")
    }
    if (weightA <= 0) {
      // thrown@23
      throw thrown("weightA must be positive")
    }
    if (weightB <= 0) {
      // thrown@23
      throw thrown("weightB must be positive")
    }
    if (0 > holeA) {
      // thrown@23
      throw thrown("holeA must be positive")
    }
    if (0 > holeB) {
      // thrown@23
      throw thrown("holeB must be positive")
    }
    // gcd@41826
    var d = gcd(weightA, weightB);
    // math_ceil@621
    var boundMin = math_ceil(overA - holeB / d);
    // math_floor@619
    var boundMax = math_floor(overA + holeA / d);
    if (boundMin > boundMax) {
      return {x: 0, y: 0};
    }
    // math_floor@619
    var nWeightA = math_floor(weightA / d);
    // math_floor@619
    var nWeightB = math_floor(weightB / d);
    if (nWeightA > nWeightB) {
      // thrown@23
      throw thrown("weight A must be greater than weight B")
    }
    if (nWeightA <= boundMax - boundMin + 1) {
      // math_floor@619
      var y = math_floor(boundMax + numA * nWeightA / nWeightB);
      if (0 > y) {
        y = 0;
      } else {
        if (y > numB) {
          y = numB;
        }
      }
      // math_floor@619
      var x = math_floor(y * nWeightB - boundMin / nWeightA);
      if (0 > x) {
        x = 0;
      } else {
        if (x > numA) {
          x = numA;
        }
      }
      if (0 <= x) {
      }
      if (x > x) {
        // thrown@23
        throw thrown("x not in range")
      }
      if (0 <= y) {
      }
      if (y > y) {
        // thrown@23
        throw thrown("y not in range")
      }
      return {x: x, y: y};
    }
    var boundMinMod = if (0 <= boundMin % nWeightA) {
      boundMin % nWeightA;
    } else {
      boundMinMod + nWeightA;
    };
    var boundMaxMod = if (0 <= boundMax % nWeightA) {
      boundMax % nWeightA;
    } else {
      boundMaxMod + nWeightA;
    };
    // alloc_array@333
    // <none>@334
    var yVals = <none>(alloc_array([missing expr], 0));
    while (nWeightA > 0) {
      var i = 0;
      i++;
      var test = i * nWeightB % reg27;
      if (boundMinMod <= boundMaxMod) {
        if (boundMinMod <= test) {
          if (test <= boundMaxMod) {
            // push@64
          }
        }
      }
      if (test <= boundMaxMod) {
        // push@64
      }
      if (boundMinMod <= test) {
        // push@64
      }
    }
    if (yVals.length == 0) {
      return {x: 0, y: 0};
    }
    var maxY = 0;
    while (yVals.length > 0) {
      if (yVals.length <= 0) {
        var v = null;
      }
      v = yVals.array[0];
      0++;
      i = v.i;
      var target = v.target;
      // math_floor@619
      var k1 = math_floor(y - i / reg27);
      var y1 = i + k1 * reg27;
      // math_floor@619
      var k2 = math_floor(target + x * reg27 / nWeightB - i / reg27);
      var y2 = i + k2 * reg27;
      if (y1 > y2) {
        var localY = y2;
      }
      localY = y1;
      if (maxY <= localY) {
        maxY = localY;
      }
    }
    // math_floor@619
    x = if (x > math_floor(maxY * nWeightB - boundMin / reg27)) {
      math_floor(maxY * nWeightB - boundMin / reg27);
    } else {
      x;
    };
    if (0 <= x) {
    }
    if (x > x) {
      // thrown@23
      throw thrown("x not in range")
    }
    if (0 <= maxY) {
    }
    if (maxY > y) {
      // thrown@23
      throw thrown("y not in range")
    }
    return {x: x, y: maxY};
  }

  dynamic function getQuantizedSU(): Int {
    // math_round@16697
    return math_round(su * 1000);
  }

  dynamic function gcd(n: Int): Int {
    if (0 > m) {
      // thrown@23
      throw thrown("Unexpected numerator")
    }
    if (0 > n) {
      // thrown@23
      throw thrown("Unexpected divisor")
    }
    while (n != 0) {
      var t = m % n;
      m = n;
      n = t;
    }
    return m;
  }

  dynamic function exchangeWithSwap(srcCapacitySU: Float, srcPriorityUnloadItem: st.ItemBase, dst: other, dstExportItem: st.ItemBase, dstExportMax: Int) {
    var row = new haxe.iterators.ArrayIterator@8845(src);
    while (row.hasNext()) {
      row = row.next();
      if (row.count == 0) {
        // thrown@23
        throw thrown("Not expecting zero rows")
      }
    }
    var dstExportCount = dstExportMax;
    var dstExportSU = 0;
    if (dstExportItem != null) {
      dstExportCount = if (dstExportCount > dst.consumableCount(dstExportItem)) {
        dst.consumableCount(dstExportItem);
      } else {
        dstExportCount;
      };
      // get_storage@6660
      dstExportSU = dstExportItem.get_storage() * dstExportCount;
      dstExportSU = srcCapacitySU;
      // get_storage@6660
      dstExportCount = dstExportSU / dstExportItem.get_storage();
    }
    var dstCapacity = dst.getCapacities();
    var dstCapacitySU = dstCapacity.max;
    var dstSU = dstCapacity.current;
    // getWeight@21680
    var srcSU = getWeight(src, null);
    if (dstExportItem != null) {
      // storeAll@22109
      // clear@21675
      clear(src);
      // add@20254
      add(src, dstExportItem, reg14);
    } else {
      // storeAll@22109
      // clear@21675
      clear(src);
    }
    // clone@21684
    var srcOrig = clone(src);
    // closure capture
    <construct0>().0 = srcPriorityUnloadItem;
    // closure capture
    <construct0>().1 = dst;
    // closure : <none>@41823
    if ((a: other, b: st.ItemAmount, _: st.ItemAmount) -> {
      if (a.0 != null) {
        if (b.it.inf(a.0)) {
          return -1;
        }
        if (reg2.it.inf(a.0)) {
          return 1;
        }
      }
      // contains@27573
      if (contains(a.1, b.it, null)) {
        return -1;
      }
      // contains@27573
      if (contains(a.1, reg2.it, null)) {
        return 1;
      }
      // get_storage@6660
      var aw = b.it.get_storage();
      // get_storage@6660
      var bw = reg2.it.get_storage();
      return -1;
      return 1;
      return 0;
    } == null) {
    } else {
      // closure : <none>@21406
    }
    // sort@68
    srcOrig.sort((a: other, b: st.ItemAmount, _: st.ItemAmount) -> {
      if (a.0 != null) {
        if (b.it.inf(a.0)) {
          return -1;
        }
        if (reg2.it.inf(a.0)) {
          return 1;
        }
      }
      // contains@27573
      if (contains(a.1, b.it, null)) {
        return -1;
      }
      // contains@27573
      if (contains(a.1, reg2.it, null)) {
        return 1;
      }
      // get_storage@6660
      var aw = b.it.get_storage();
      // get_storage@6660
      var bw = reg2.it.get_storage();
      return -1;
      return 1;
      return 0;
    }.<none>);
    var dstRemainingRoomSU = dstCapacitySU - dstSU;
    if (dstExportItem != null) {
    }
    if (reg19 == 0) {
      var srcRow = new haxe.iterators.ArrayIterator@8845(srcOrig);
      while (srcRow.hasNext()) {
        srcRow = srcRow.next();
        // get_storage@6660
        var srcItemSU = srcRow.it.get_storage();
        var n = srcRow.count;
        // math_floor@619
        if (math_floor(dstRemainingRoomSU / srcItemSU) > srcRow.count) {
        }
        n = math_floor(dstRemainingRoomSU / srcItemSU);
        if (n == 0) {
          continue;
        }
        // remove@21681
        dstRemainingRoomSU = dstRemainingRoomSU - reg35 * srcItemSU;
      }
      return;
    }
    var remainingToExport = reg19;
    // get_storage@6660
    // getQuantizedSU@41824
    var exportItemQSU = getQuantizedSU(dstExportItem.get_storage());
    // getQuantizedSU@41824
    var srcRemainingRoomQSU = getQuantizedSU(dstExportSU - srcSU);
    // getQuantizedSU@41824
    var dstRemainingRoomQSU = getQuantizedSU(dstRemainingRoomSU);
    // alloc_bytes@14396
    // allocI32@53
    var unloads = allocI32(alloc_bytes(0), 0);
    srcRow = new haxe.iterators.ArrayIterator@8845(srcOrig);
    while (srcRow.hasNext()) {
      srcRow = srcRow.next();
      // get_storage@6660
      // getQuantizedSU@41824
      var itemQSU = getQuantizedSU(srcRow.it.get_storage());
      // findSwap@41825
      var res = findSwap(srcRow.count, itemQSU, remainingToExport, exportItemQSU, 0, srcRemainingRoomQSU, dstRemainingRoomQSU);
      remainingToExport = remainingToExport - res.y;
      if (0 > remainingToExport) {
      }
      // push@302
      var xw = res.x * itemQSU;
      var yw = res.y * exportItemQSU;
      var dw = xw - yw;
      srcRemainingRoomQSU = srcRemainingRoomQSU + dw;
      dstRemainingRoomQSU = dstRemainingRoomQSU - dw;
      if (0 > srcRemainingRoomQSU) {
        // thrown@23
        throw thrown("Src space underflow")
      }
      if (0 > dstRemainingRoomQSU) {
        // thrown@23
        throw thrown("Dst space underflow")
      }
    }
    var exportedAmount = remainingToExport - remainingToExport;
    if (exportedAmount > remainingToExport) {
      // thrown@23
      throw thrown("Exporting more than we can")
    }
    while (srcOrig.length > 0) {
      if (srcOrig.length <= 0) {
        srcRow = null;
      }
      srcRow = srcOrig.array[0];
      var i = 0;
      i++;
      if (unloads.length <= i) {
        var a = 0;
      }
      a = unloads.bytes[i << 2];
      if (a > 0) {
        var item = srcRow.it;
        // remove@21681
      }
    }
    if (reg43 > 0) {
      // add@20254
      add(src, dstExportItem, reg43);
    }
  }

  dynamic function eraseItemsOverCapacity(capacity: Float) {
    // getWeight@21680
    var w = getWeight(st, null);
    var excess = w - capacity;
    var row = new haxe.iterators.ArrayIterator@8845(st);
    while (row.hasNext()) {
      row = row.next();
      // get_storage@6660
      var itemSU = row.it.get_storage();
      var n = row.count;
      // math_ceil@621
      if (math_ceil(excess / itemSU) > row.count) {
        n = row.count;
      }
      n = math_ceil(excess / itemSU);
      break;
      continue;
      if (n == 0) {
        continue;
      }
      // remove@21681
      excess = excess - reg15 * itemSU;
      break;
    }
  }
}

static function <none>(a: other, b: st.ItemAmount, _: st.ItemAmount): Int {
  if (a.0 != null) {
    if (b.it.inf(a.0)) {
      return -1;
    }
    if (reg2.it.inf(a.0)) {
      return 1;
    }
  }
  // contains@27573
  if (contains(a.1, b.it, null)) {
    return -1;
  }
  // contains@27573
  if (contains(a.1, reg2.it, null)) {
    return 1;
  }
  // get_storage@6660
  var aw = b.it.get_storage();
  // get_storage@6660
  var bw = reg2.it.get_storage();
  return -1;
  return 1;
  return 0;
}

