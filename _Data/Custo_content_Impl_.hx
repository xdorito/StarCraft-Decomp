// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Custo_content_Impl_ {

  static function get_price(this: other): Int {
    return this.price;
  }

  static function get_custoId(this: other): <none> {
    return this.custo;
  }

  static function get_col(this: other): Int {
    return this.col;
  }

  static function get_custo(this: other): other {
    if (this.custo == null) {
      return null;
    }
    // resolve@551
    return $Data.custo.resolve(this.custo, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_width(this: other): Int {
    return this.width;
  }

  static function get_height(this: other): Int {
    return this.height;
  }

  static function get_row(this: other): Int {
    return this.row;
  }

  static function toDef(this: other): other {
    return this;
  }
}

