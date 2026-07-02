// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.http.$HttpBase extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    if (this.onData == null) {
      // closure : onData@19376
      this.onData = this.onData;
    }
    if (this.onBytes == null) {
      // closure : onBytes@19377
      this.onBytes = this.onBytes;
    }
    if (this.onError == null) {
      // closure : onError@19378
      this.onError = this.onError;
    }
    if (this.onStatus == null) {
      // closure : onStatus@19379
      this.onStatus = this.onStatus;
    }
    this.url = url;
    // alloc_array@333
    // <none>@334
    this.headers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    this.emptyOnData = this.onData;
  }
}

class haxe.http.HttpBase {
  var url: <none>;
  var responseBytes: haxe.io.Bytes;
  var responseAsString: <none>;
  var postData: <none>;
  var postBytes: haxe.io.Bytes;
  var headers: hl.types.ArrayObj;
  var params: hl.types.ArrayObj;
  var emptyOnData: Function;

  dynamic function onError(_: <none>) {}

  dynamic function onData(_: <none>) {}

  dynamic function onBytes(_: haxe.io.Bytes) {}

  dynamic function onStatus(_: Int) {}

  static function __constructor__(url: haxe.http.HttpBase, _: <none>) {
    if (this.onData == null) {
      // closure : onData@19376
      this.onData = this.onData;
    }
    if (this.onBytes == null) {
      // closure : onBytes@19377
      this.onBytes = this.onBytes;
    }
    if (this.onError == null) {
      // closure : onError@19378
      this.onError = this.onError;
    }
    if (this.onStatus == null) {
      // closure : onStatus@19379
      this.onStatus = this.onStatus;
    }
    this.url = url;
    // alloc_array@333
    // <none>@334
    this.headers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    this.emptyOnData = this.onData;
  }

  function setHeader(value: <none>, _: <none>) {
    while (this.headers.length > 0) {
      var i = 0;
      i++;
      if (this.headers.length <= i) {
      }
      if (this.headers.array[i].name == name) {
        if (this.headers.length <= i) {
          // __expand@84
          this.headers.__expand(i);
        }
        this.headers.array[i] = {name: name, value: value};
        return;
      }
    }
    // push@64
  }

  function addHeader(value: <none>, _: <none>) {
    // push@64
  }

  function setPostBytes(_: haxe.io.Bytes) {
    this.postBytes = data;
    this.postData = null;
  }

  function hasOnData(): Bool {
    // fun_compare@16407
    return !fun_compare(this.onData, this.emptyOnData);
  }

  function success(_: haxe.io.Bytes) {
    this.responseBytes = data;
    this.responseAsString = null;
    // hasOnData@19380
    if (this.hasOnData()) {
      // get_responseData@19382
      this.onData(this.get_responseData());
    }
    this.onBytes(this.responseBytes);
  }

  function get_responseData(): <none> {
    if (this.responseAsString == null) {
      if (this.responseBytes != null) {
        // getString@364
        this.responseAsString = this.responseBytes.getString(0, this.responseBytes.length, [unknown enum variant]);
      }
    }
    return this.responseAsString;
  }
}

