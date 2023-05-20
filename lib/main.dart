import 'package:cyarty/myapp.dart';

import 'package:flutter/material.dart';

import 'package:cyarty/core/init_app.dart';


const kReleaseMode = true;
main() async {

  
  await InitApp.init_db();

  runApp(
  MyApp(), // Wrap your app
    
  );
}
