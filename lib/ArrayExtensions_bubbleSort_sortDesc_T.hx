// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.ArrayExtensions_bubbleSort_sortDesc_T {

  static function bubbleSort(array: hl.types.ArrayDyn, greater: Function) {
    var swapped = false;
    while (swapped) {
      swapped = false;
      // get_length@552
      while (array.get_length() - 1 > 0) {
        var i = 0;
        i++;
        if (greater(array.array(i), array.array(i + 1))) {
          var tmp = array.array(i);
          array.allowReinterpret(i, array.array(i + 1));
          array.allowReinterpret(i + 1, tmp);
          swapped = true;
        }
      }
    }
  }
}

