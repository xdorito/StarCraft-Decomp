// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.online.gamenews.$Data extends hl.Class {
  var BASE_URL: <none>;
  var CACHE_FILE: <none>;
  var DEBUG: Bool;

  dynamic function retreive(onData: Function, onError: Function) {
    var cacheDir = "cache/";
    // exists@407
    if (!exists(cacheDir)) {
      // createDirectory@444
      createDirectory(cacheDir);
    }
    // __add__@21
    if (shiro.online.gamenews.$Data.DEBUG) {
    }
    // __add__@21
    var url = shiro.online.gamenews.$Data.BASE_URL + game + "/new_system_news.json";
    // alloc_array@333
    // <none>@334
    var news = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var usedCache = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var errorCount = allocI32(alloc_bytes(4), 1);
    // closure capture
    <construct0>().0 = onData;
    // closure capture
    <construct0>().1 = onError;
    // closure capture
    <construct0>().2 = cacheDir;
    // closure capture
    <construct0>().3 = news;
    // closure capture
    <construct0>().4 = usedCache;
    // closure capture
    <construct0>().5 = errorCount;
    // closure : <none>@41302
    // closure : <none>@41306
    // easyHttp@19369
    easyHttp(url, null, (data: other, _: haxe.io.Bytes) -> {
      try {
        // toString@365
        var str = reg1.toString();
        // doParse@16689
        var json = new haxe.format.JsonParser@10669(str).doParse();
        while (json.news.length > 0) {
          if (json.news.length <= 0) {
            var n = null;
          }
          n = json.news.array[0];
          0++;
          // getTime@418
          var now = now().getTime();
          if (!shiro.online.gamenews.$Data.DEBUG) {
            // fromString@432
            // getTime@418
            if (n.dateEnd != null) {
              // fromString@432
              // getTime@418
            }
          }
          var ign = new shiro.online.gamenews.Data@35883();
          ign.id = n.id;
          ign.type = n.type;
          ign.dateStart = n.dateStart;
          ign.dateEnd = n.dateEnd;
          ign.title = n.title;
          ign.description = n.description;
          ign.link = n.link;
          ign.imageUrl = n.image;
          ign.textButton = n.textButton;
          ign.translations = n.translations;
          ign.position = n.position;
          ign.languages_to_show = n.languages_to_show;
          // encode@403
          var urlHash = encode(n.image);
          // __add__@21
          // __add__@21
          var filePath = data.2 + urlHash + ".dat";
          // exists@407
          if (exists(filePath)) {
            // push@64
            // getBytes@15993
            var foundData = getBytes(filePath);
            ign.image = foundData;
            // push@64
            if (data.5.length <= 0) {
            }
            if (data.3.length + data.5.bytes[0 << 2] == json.news.length) {
              data.0(data.3);
              // deleteUnusedCache@41303
              deleteUnusedCache(data.4);
            }
          }
          // closure capture
          <construct0>().0 = data.0;
          // closure capture
          <construct0>().1 = data.1;
          // closure capture
          <construct0>().2 = data.3;
          // closure capture
          <construct0>().3 = data.4;
          // closure capture
          <construct0>().4 = data.5;
          // closure capture
          <construct0>().5 = json;
          // closure capture
          <construct0>().6 = ign;
          // closure capture
          <construct0>().7 = filePath;
          // closure : <none>@41304
          // closure capture
          <construct0>().0 = data.0;
          // closure capture
          <construct0>().1 = data.3;
          // closure capture
          <construct0>().2 = data.4;
          // closure capture
          <construct0>().3 = data.5;
          // closure capture
          <construct0>().4 = json;
          // closure : <none>@41305
          // easyHttp@19369
          easyHttp(n.image, null, (data: other, _: haxe.io.Bytes) -> {
            try {
              data.6.image = reg1;
              // saveBytes@15995
              saveBytes(data.7, data.6.image);
              // push@64
              // push@64
              if (data.4.length <= 0) {
              }
              if (data.2.length + data.4.bytes[0 << 2] == data.5.news.length) {
                data.0(data.2);
                // deleteUnusedCache@41303
                deleteUnusedCache(data.3);
              }
            }
            // caught@2493
            var e = caught([missing expr]).__exceptionMessage();
            if (data.4.length <= 0) {
              // __expand@332
              data.4.__expand(0);
            }
            data.4.bytes[0 << 2]++;
            data.4.bytes[0 << 2] = data.4.bytes[0 << 2];
            if (data.4.length <= 0) {
            }
            if (data.2.length + data.4.bytes[0 << 2] == data.5.news.length) {
              data.0(data.2);
              // deleteUnusedCache@41303
              deleteUnusedCache(data.3);
            }
            if (data.1 != null) {
              data.1(e);
            }
          }, (e: other, _: Dynamic) -> {
            if (e.3.length <= 0) {
              // __expand@332
              e.3.__expand(0);
            }
            e.3.bytes[0 << 2]++;
            e.3.bytes[0 << 2] = e.3.bytes[0 << 2];
            if (e.3.length <= 0) {
            }
            if (e.1.length + e.3.bytes[0 << 2] == e.4.news.length) {
              e.0(e.1);
              // deleteUnusedCache@41303
              deleteUnusedCache(e.2);
            }
            new dynobj@10325()["fileName"] = "shiro/online/gamenews/Data.hx";
            new dynobj@10325()["lineNumber"] = 151;
            new dynobj@10325()["className"] = "shiro.online.gamenews.Data";
            new dynobj@10325()["methodName"] = "retreive";
            trace(reg1);
          });
          if (data.5.length <= 0) {
            // __expand@332
            data.5.__expand(0);
          }
          data.5.bytes[0 << 2]++;
          data.5.bytes[0 << 2] = data.5.bytes[0 << 2];
          if (data.5.length <= 0) {
          }
          if (data.3.length + data.5.bytes[0 << 2] == json.news.length) {
            data.0(data.3);
            // deleteUnusedCache@41303
            deleteUnusedCache(data.4);
          }
        }
      }
      // caught@2493
      var e = caught(json.news.array[0]).__exceptionMessage();
      if (data.1 != null) {
        data.1(e);
      }
    }, onError.<none>);
  }

  dynamic function retreiveChangelog(onData: Function, onError: Function) {
    // __add__@21
    if (shiro.online.gamenews.$Data.DEBUG) {
    }
    // __add__@21
    var url = shiro.online.gamenews.$Data.BASE_URL + game + "/changelog.txt";
    // closure capture
    <construct0>().0 = onData;
    // closure capture
    <construct0>().1 = onError;
    // closure : <none>@41300
    // closure : <none>@41301
    // easyHttp@19369
    easyHttp(url, null, (data: other, _: haxe.io.Bytes) -> {
      try {
        // toString@365
        data.0(reg1.toString());
      }
      // caught@2493
      var e = caught([missing expr]).__exceptionMessage();
      if (data.1 != null) {
        data.1(e);
      }
    }, onError.<none>);
  }

  dynamic function __constructor__() {}
}

class shiro.online.gamenews._Data.$Data_Fields_ extends hl.Class {

  dynamic function deleteUnusedCache() {
    // readDirectory@451
    var files = readDirectory("cache/");
    while (files.length > 0) {
      if (files.length <= 0) {
        var f = null;
      }
      f = files.array[0];
      0++;
      // __add__@21
      // contains@73
      if (!usedCache.contains("cache/" + f)) {
        // __add__@21
        // deleteFile@447
        deleteFile("cache/" + f);
        // __add__@21
        new dynobj@10325()["fileName"] = "shiro/online/gamenews/Data.hx";
        new dynobj@10325()["lineNumber"] = 35;
        new dynobj@10325()["className"] = "shiro.online.gamenews._Data.Data_Fields_";
        new dynobj@10325()["methodName"] = "deleteUnusedCache";
        trace("Deleted unused cache: " + f);
      }
    }
  }
}

class shiro.online.gamenews.Data {
  var id: Int;
  var type: <none>;
  var dateStart: <none>;
  var dateEnd: <none>;
  var title: <none>;
  var description: <none>;
  var textButton: <none>;
  var link: <none>;
  var imageUrl: <none>;
  var image: haxe.io.Bytes;
  var translations: hl.types.ArrayObj;
  var fallback: shiro.online.gamenews.Data;
  var position: Int;
  var languages_to_show: hl.types.ArrayObj;
  static var BASE_URL: <none>;
  static var CACHE_FILE: <none>;
  static var DEBUG: Bool;

  static function retreive(game: <none>, onData: Function, onError: Function) {
    var cacheDir = "cache/";
    // exists@407
    if (!exists(cacheDir)) {
      // createDirectory@444
      createDirectory(cacheDir);
    }
    // __add__@21
    if (shiro.online.gamenews.$Data.DEBUG) {
    }
    // __add__@21
    var url = shiro.online.gamenews.$Data.BASE_URL + game + "/new_system_news.json";
    // alloc_array@333
    // <none>@334
    var news = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var usedCache = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var errorCount = allocI32(alloc_bytes(4), 1);
    // closure capture
    <construct0>().0 = onData;
    // closure capture
    <construct0>().1 = onError;
    // closure capture
    <construct0>().2 = cacheDir;
    // closure capture
    <construct0>().3 = news;
    // closure capture
    <construct0>().4 = usedCache;
    // closure capture
    <construct0>().5 = errorCount;
    // closure : <none>@41302
    // closure : <none>@41306
    // easyHttp@19369
    easyHttp(url, null, (data: other, _: haxe.io.Bytes) -> {
      try {
        // toString@365
        var str = reg1.toString();
        // doParse@16689
        var json = new haxe.format.JsonParser@10669(str).doParse();
        while (json.news.length > 0) {
          if (json.news.length <= 0) {
            var n = null;
          }
          n = json.news.array[0];
          0++;
          // getTime@418
          var now = now().getTime();
          if (!shiro.online.gamenews.$Data.DEBUG) {
            // fromString@432
            // getTime@418
            if (n.dateEnd != null) {
              // fromString@432
              // getTime@418
            }
          }
          var ign = new shiro.online.gamenews.Data@35883();
          ign.id = n.id;
          ign.type = n.type;
          ign.dateStart = n.dateStart;
          ign.dateEnd = n.dateEnd;
          ign.title = n.title;
          ign.description = n.description;
          ign.link = n.link;
          ign.imageUrl = n.image;
          ign.textButton = n.textButton;
          ign.translations = n.translations;
          ign.position = n.position;
          ign.languages_to_show = n.languages_to_show;
          // encode@403
          var urlHash = encode(n.image);
          // __add__@21
          // __add__@21
          var filePath = data.2 + urlHash + ".dat";
          // exists@407
          if (exists(filePath)) {
            // push@64
            // getBytes@15993
            var foundData = getBytes(filePath);
            ign.image = foundData;
            // push@64
            if (data.5.length <= 0) {
            }
            if (data.3.length + data.5.bytes[0 << 2] == json.news.length) {
              data.0(data.3);
              // deleteUnusedCache@41303
              deleteUnusedCache(data.4);
            }
          }
          // closure capture
          <construct0>().0 = data.0;
          // closure capture
          <construct0>().1 = data.1;
          // closure capture
          <construct0>().2 = data.3;
          // closure capture
          <construct0>().3 = data.4;
          // closure capture
          <construct0>().4 = data.5;
          // closure capture
          <construct0>().5 = json;
          // closure capture
          <construct0>().6 = ign;
          // closure capture
          <construct0>().7 = filePath;
          // closure : <none>@41304
          // closure capture
          <construct0>().0 = data.0;
          // closure capture
          <construct0>().1 = data.3;
          // closure capture
          <construct0>().2 = data.4;
          // closure capture
          <construct0>().3 = data.5;
          // closure capture
          <construct0>().4 = json;
          // closure : <none>@41305
          // easyHttp@19369
          easyHttp(n.image, null, (data: other, _: haxe.io.Bytes) -> {
            try {
              data.6.image = reg1;
              // saveBytes@15995
              saveBytes(data.7, data.6.image);
              // push@64
              // push@64
              if (data.4.length <= 0) {
              }
              if (data.2.length + data.4.bytes[0 << 2] == data.5.news.length) {
                data.0(data.2);
                // deleteUnusedCache@41303
                deleteUnusedCache(data.3);
              }
            }
            // caught@2493
            var e = caught([missing expr]).__exceptionMessage();
            if (data.4.length <= 0) {
              // __expand@332
              data.4.__expand(0);
            }
            data.4.bytes[0 << 2]++;
            data.4.bytes[0 << 2] = data.4.bytes[0 << 2];
            if (data.4.length <= 0) {
            }
            if (data.2.length + data.4.bytes[0 << 2] == data.5.news.length) {
              data.0(data.2);
              // deleteUnusedCache@41303
              deleteUnusedCache(data.3);
            }
            if (data.1 != null) {
              data.1(e);
            }
          }, (e: other, _: Dynamic) -> {
            if (e.3.length <= 0) {
              // __expand@332
              e.3.__expand(0);
            }
            e.3.bytes[0 << 2]++;
            e.3.bytes[0 << 2] = e.3.bytes[0 << 2];
            if (e.3.length <= 0) {
            }
            if (e.1.length + e.3.bytes[0 << 2] == e.4.news.length) {
              e.0(e.1);
              // deleteUnusedCache@41303
              deleteUnusedCache(e.2);
            }
            new dynobj@10325()["fileName"] = "shiro/online/gamenews/Data.hx";
            new dynobj@10325()["lineNumber"] = 151;
            new dynobj@10325()["className"] = "shiro.online.gamenews.Data";
            new dynobj@10325()["methodName"] = "retreive";
            trace(reg1);
          });
          if (data.5.length <= 0) {
            // __expand@332
            data.5.__expand(0);
          }
          data.5.bytes[0 << 2]++;
          data.5.bytes[0 << 2] = data.5.bytes[0 << 2];
          if (data.5.length <= 0) {
          }
          if (data.3.length + data.5.bytes[0 << 2] == json.news.length) {
            data.0(data.3);
            // deleteUnusedCache@41303
            deleteUnusedCache(data.4);
          }
        }
      }
      // caught@2493
      var e = caught(json.news.array[0]).__exceptionMessage();
      if (data.1 != null) {
        data.1(e);
      }
    }, onError.<none>);
  }

  static function retreiveChangelog(game: <none>, onData: Function, onError: Function) {
    // __add__@21
    if (shiro.online.gamenews.$Data.DEBUG) {
    }
    // __add__@21
    var url = shiro.online.gamenews.$Data.BASE_URL + game + "/changelog.txt";
    // closure capture
    <construct0>().0 = onData;
    // closure capture
    <construct0>().1 = onError;
    // closure : <none>@41300
    // closure : <none>@41301
    // easyHttp@19369
    easyHttp(url, null, (data: other, _: haxe.io.Bytes) -> {
      try {
        // toString@365
        data.0(reg1.toString());
      }
      // caught@2493
      var e = caught([missing expr]).__exceptionMessage();
      if (data.1 != null) {
        data.1(e);
      }
    }, onError.<none>);
  }

  static function __constructor__(_: shiro.online.gamenews.Data) {}
}

static function <none>(data: other, _: haxe.io.Bytes) {
  try {
    // toString@365
    data.0(reg1.toString());
  }
  // caught@2493
  var e = caught([missing expr]).__exceptionMessage();
  if (data.1 != null) {
    data.1(e);
  }
}

static function <none>(e: Function, _: Dynamic) {
  if (e != null) {
    e(reg1);
  }
}

static function <none>(data: other, _: haxe.io.Bytes) {
  try {
    data.6.image = reg1;
    // saveBytes@15995
    saveBytes(data.7, data.6.image);
    // push@64
    // push@64
    if (data.4.length <= 0) {
    }
    if (data.2.length + data.4.bytes[0 << 2] == data.5.news.length) {
      data.0(data.2);
      // deleteUnusedCache@41303
      deleteUnusedCache(data.3);
    }
  }
  // caught@2493
  var e = caught([missing expr]).__exceptionMessage();
  if (data.4.length <= 0) {
    // __expand@332
    data.4.__expand(0);
  }
  data.4.bytes[0 << 2]++;
  data.4.bytes[0 << 2] = data.4.bytes[0 << 2];
  if (data.4.length <= 0) {
  }
  if (data.2.length + data.4.bytes[0 << 2] == data.5.news.length) {
    data.0(data.2);
    // deleteUnusedCache@41303
    deleteUnusedCache(data.3);
  }
  if (data.1 != null) {
    data.1(e);
  }
}

static function <none>(e: other, _: Dynamic) {
  if (e.3.length <= 0) {
    // __expand@332
    e.3.__expand(0);
  }
  e.3.bytes[0 << 2]++;
  e.3.bytes[0 << 2] = e.3.bytes[0 << 2];
  if (e.3.length <= 0) {
  }
  if (e.1.length + e.3.bytes[0 << 2] == e.4.news.length) {
    e.0(e.1);
    // deleteUnusedCache@41303
    deleteUnusedCache(e.2);
  }
  new dynobj@10325()["fileName"] = "shiro/online/gamenews/Data.hx";
  new dynobj@10325()["lineNumber"] = 151;
  new dynobj@10325()["className"] = "shiro.online.gamenews.Data";
  new dynobj@10325()["methodName"] = "retreive";
  trace(reg1);
}

static function <none>(data: other, _: haxe.io.Bytes) {
  try {
    // toString@365
    var str = reg1.toString();
    // doParse@16689
    var json = new haxe.format.JsonParser@10669(str).doParse();
    while (json.news.length > 0) {
      if (json.news.length <= 0) {
        var n = null;
      }
      n = json.news.array[0];
      0++;
      // getTime@418
      var now = now().getTime();
      if (!shiro.online.gamenews.$Data.DEBUG) {
        // fromString@432
        // getTime@418
        if (n.dateEnd != null) {
          // fromString@432
          // getTime@418
        }
      }
      var ign = new shiro.online.gamenews.Data@35883();
      ign.id = n.id;
      ign.type = n.type;
      ign.dateStart = n.dateStart;
      ign.dateEnd = n.dateEnd;
      ign.title = n.title;
      ign.description = n.description;
      ign.link = n.link;
      ign.imageUrl = n.image;
      ign.textButton = n.textButton;
      ign.translations = n.translations;
      ign.position = n.position;
      ign.languages_to_show = n.languages_to_show;
      // encode@403
      var urlHash = encode(n.image);
      // __add__@21
      // __add__@21
      var filePath = data.2 + urlHash + ".dat";
      // exists@407
      if (exists(filePath)) {
        // push@64
        // getBytes@15993
        var foundData = getBytes(filePath);
        ign.image = foundData;
        // push@64
        if (data.5.length <= 0) {
        }
        if (data.3.length + data.5.bytes[0 << 2] == json.news.length) {
          data.0(data.3);
          // deleteUnusedCache@41303
          deleteUnusedCache(data.4);
        }
      }
      // closure capture
      <construct0>().0 = data.0;
      // closure capture
      <construct0>().1 = data.1;
      // closure capture
      <construct0>().2 = data.3;
      // closure capture
      <construct0>().3 = data.4;
      // closure capture
      <construct0>().4 = data.5;
      // closure capture
      <construct0>().5 = json;
      // closure capture
      <construct0>().6 = ign;
      // closure capture
      <construct0>().7 = filePath;
      // closure : <none>@41304
      // closure capture
      <construct0>().0 = data.0;
      // closure capture
      <construct0>().1 = data.3;
      // closure capture
      <construct0>().2 = data.4;
      // closure capture
      <construct0>().3 = data.5;
      // closure capture
      <construct0>().4 = json;
      // closure : <none>@41305
      // easyHttp@19369
      easyHttp(n.image, null, (data: other, _: haxe.io.Bytes) -> {
        try {
          data.6.image = reg1;
          // saveBytes@15995
          saveBytes(data.7, data.6.image);
          // push@64
          // push@64
          if (data.4.length <= 0) {
          }
          if (data.2.length + data.4.bytes[0 << 2] == data.5.news.length) {
            data.0(data.2);
            // deleteUnusedCache@41303
            deleteUnusedCache(data.3);
          }
        }
        // caught@2493
        var e = caught([missing expr]).__exceptionMessage();
        if (data.4.length <= 0) {
          // __expand@332
          data.4.__expand(0);
        }
        data.4.bytes[0 << 2]++;
        data.4.bytes[0 << 2] = data.4.bytes[0 << 2];
        if (data.4.length <= 0) {
        }
        if (data.2.length + data.4.bytes[0 << 2] == data.5.news.length) {
          data.0(data.2);
          // deleteUnusedCache@41303
          deleteUnusedCache(data.3);
        }
        if (data.1 != null) {
          data.1(e);
        }
      }, (e: other, _: Dynamic) -> {
        if (e.3.length <= 0) {
          // __expand@332
          e.3.__expand(0);
        }
        e.3.bytes[0 << 2]++;
        e.3.bytes[0 << 2] = e.3.bytes[0 << 2];
        if (e.3.length <= 0) {
        }
        if (e.1.length + e.3.bytes[0 << 2] == e.4.news.length) {
          e.0(e.1);
          // deleteUnusedCache@41303
          deleteUnusedCache(e.2);
        }
        new dynobj@10325()["fileName"] = "shiro/online/gamenews/Data.hx";
        new dynobj@10325()["lineNumber"] = 151;
        new dynobj@10325()["className"] = "shiro.online.gamenews.Data";
        new dynobj@10325()["methodName"] = "retreive";
        trace(reg1);
      });
      if (data.5.length <= 0) {
        // __expand@332
        data.5.__expand(0);
      }
      data.5.bytes[0 << 2]++;
      data.5.bytes[0 << 2] = data.5.bytes[0 << 2];
      if (data.5.length <= 0) {
      }
      if (data.3.length + data.5.bytes[0 << 2] == json.news.length) {
        data.0(data.3);
        // deleteUnusedCache@41303
        deleteUnusedCache(data.4);
      }
    }
  }
  // caught@2493
  var e = caught(json.news.array[0]).__exceptionMessage();
  if (data.1 != null) {
    data.1(e);
  }
}

static function <none>(e: Function, _: Dynamic) {
  if (e != null) {
    e(reg1);
  }
}

