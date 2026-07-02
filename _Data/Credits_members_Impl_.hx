// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Credits_members_Impl_ {

  static function get_lastName(this: other): <none> {
    return this.lastName;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_groupId(this: other): <none> {
    return this.group;
  }

  static function get_group(this: other): other {
    // resolve@551
    return $Data.credits.resolve(this.group, null, null);
  }

  static function get_firstName(this: other): <none> {
    return this.firstName;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

