// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.dat._EquippedItem.EquippedItem_Fields_ {

  static function indexOfItem(preset: hl.types.ArrayObj, item: st.ItemBase): Int {
    while (preset.length > 0) {
      var i = 0;
      i++;
      if (preset.length <= i) {
      }
      if (preset.array[i].<field13>().inf(item)) {
        return i;
      }
    }
    return -1;
  }
}

