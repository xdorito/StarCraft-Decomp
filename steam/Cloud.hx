// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.$Cloud extends hl.Class {

  dynamic function size(): Int {
    // toUtf8@11
    // get_file_size@16289
    return get_file_size(name.toUtf8());
  }

  dynamic function write(data: haxe.io.Bytes): Bool {
    // toUtf8@11
    if (new haxe.io.BytesDataImpl@54(data.b, data.length) == null) {
    }
    // file_write@16298
    return file_write(name.toUtf8(), new haxe.io.BytesDataImpl@54(data.b, data.length).bytes, data.length);
  }

  dynamic function isEnabledForApp(): Bool {
    return is_cloud_enabled_for_app();
  }

  dynamic function delete(): Bool {
    // toUtf8@11
    // file_delete@16300
    return file_delete(name.toUtf8());
  }

  dynamic function isEnabled(): Bool {
    if (is_cloud_enabled_for_app()) {
    }
    if (is_cloud_enabled_for_account()) {
    }
    return false;
  }

  dynamic function count(): Int {
    return get_file_count();
  }

  dynamic function enable() {
    // set_cloud_enabled_for_app@16307
    set_cloud_enabled_for_app(b);
  }

  dynamic function isEnabledForAccount(): Bool {
    return is_cloud_enabled_for_account();
  }

  dynamic function read(): haxe.io.Bytes {
    // exists@16286
    if (!exists(name)) {
      return null;
    }
    var len = 0;
    // toUtf8@11
    // file_read@16293
    var fileData = file_read(name.toUtf8(), len);
    if (fileData == null) {
      return null;
    }
    return new haxe.io.Bytes@51(fileData, len);
  }

  dynamic function exists(): Bool {
    // toUtf8@11
    // file_exists@16287
    return file_exists(name.toUtf8());
  }

  dynamic function share(onResult: Function): other {
    // toUtf8@11
    // closure : <none>@16296
    // file_share@16295
    return file_share(name.toUtf8(), onResult.<none>);
  }

  dynamic function quota(): other {
    var total = 0;
    var available = 0;
    // get_quota@16291
    get_quota(total, available);
    return {available: available, total: total};
  }
}

class steam.Cloud {

  static function size(name: <none>): Int {
    // toUtf8@11
    // get_file_size@16289
    return get_file_size(name.toUtf8());
  }

  static function write(name: <none>, data: haxe.io.Bytes): Bool {
    // toUtf8@11
    if (new haxe.io.BytesDataImpl@54(data.b, data.length) == null) {
    }
    // file_write@16298
    return file_write(name.toUtf8(), new haxe.io.BytesDataImpl@54(data.b, data.length).bytes, data.length);
  }

  static function isEnabledForApp(): Bool {
    return is_cloud_enabled_for_app();
  }

  static function delete(name: <none>): Bool {
    // toUtf8@11
    // file_delete@16300
    return file_delete(name.toUtf8());
  }

  static function isEnabled(): Bool {
    if (is_cloud_enabled_for_app()) {
    }
    if (is_cloud_enabled_for_account()) {
    }
    return false;
  }

  static function count(): Int {
    return get_file_count();
  }

  static function enable(b: Bool) {
    // set_cloud_enabled_for_app@16307
    set_cloud_enabled_for_app(b);
  }

  static function isEnabledForAccount(): Bool {
    return is_cloud_enabled_for_account();
  }

  static function read(name: <none>): haxe.io.Bytes {
    // exists@16286
    if (!exists(name)) {
      return null;
    }
    var len = 0;
    // toUtf8@11
    // file_read@16293
    var fileData = file_read(name.toUtf8(), len);
    if (fileData == null) {
      return null;
    }
    return new haxe.io.Bytes@51(fileData, len);
  }

  static function exists(name: <none>): Bool {
    // toUtf8@11
    // file_exists@16287
    return file_exists(name.toUtf8());
  }

  static function share(name: <none>, onResult: Function): other {
    // toUtf8@11
    // closure : <none>@16296
    // file_share@16295
    return file_share(name.toUtf8(), onResult.<none>);
  }

  static function quota(): other {
    var total = 0;
    var available = 0;
    // get_quota@16291
    get_quota(total, available);
    return {available: available, total: total};
  }
}

static function <none>(uid: Function, error: hl.Bytes, _: Bool) {
  if (reg2) {
  }
  uid(error);
}

