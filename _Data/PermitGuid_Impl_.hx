// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.PermitGuid_Impl_ {

  static function getKind(this: other): <none> {
    // get@1917
    if (get(this) != null) {
      return get(this).id;
    }
    return null;
  }

  static function get(this: other): other {
    if (this == 0) {
      return null;
    }
    // getUID@593
    return $Data.permit.getUID(this);
  }

  static function fromKind(kind: <none>): other {
    if (kind == null) {
      return 0;
    }
    // get@532
    // toInt@812
    return toInt($Data.permit.byId.get(kind).guid);
  }

  static function toString(this: other): <none> {
    // string@388
    return string(this);
  }
}

