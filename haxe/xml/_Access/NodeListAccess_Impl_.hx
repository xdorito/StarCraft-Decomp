// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.xml._Access.NodeListAccess_Impl_ {

  static function resolve(this: Xml, name: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var l = <none>(alloc_array([missing expr], 0));
    // elementsNamed@2458
    var x = this.elementsNamed(name);
    while (x.hasNext()) {
      x = x.next();
      if (x.nodeType != $Xml.Document) {
        if (x.nodeType != $Xml.Element) {
          // toString@17804
          // __add__@21
          // thrown@23
          throw thrown("Invalid nodeType " + toString(x.nodeType))
        }
      }
      // push@64
    }
    return l;
  }
}

