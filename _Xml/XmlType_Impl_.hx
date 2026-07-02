// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Xml.XmlType_Impl_ {

  static function toString(this: Int): <none> {
    switch (this) {
      case 0:
        return "Element";
        return "PCData";
        return "CData";
        return "Comment";
        return "DocType";
        return "ProcessingInstruction";
        return "Document";
    }
    return null;
  }
}

