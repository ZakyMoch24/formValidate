import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form dab Validasi Data',
      theme: ThemeData(
        
        primarySwatch: Colors.blue,
      ),
      home: Home(),
    );
  }
}


class Home extends StatefulWidget {
  
  @override
  State  createState() => HomeState();
}

class HomeState extends State <Home> {
  GlobalKey<FormState> FormKey = GlobalKey<FormState>();
  GlobalKey<ScaffoldState> scaffoldkey = GlobalKey<ScaffoldState>();

  void validateInput(){
    FormState? form = this.FormKey.currentState;

    SnackBar massage = SnackBar(content: Text('proses validasi success'));

    if(form != null){
      if(form.validate()){
        ScaffoldMessenger.of(context).showSnackBar(massage);
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldkey,
      appBar: AppBar(
        title: Text('Demo Form'),
      ),
      body: Container(
        margin: EdgeInsets.all(20.0),
        child: Form(
          key: this.FormKey,
          child: Column(
            children: <Widget>[
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Masukan Nama',
                  labelText: 'Nama',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.text,
                validator: (value){
                  if(value.toString().isEmpty){
                    return 'Nama tidak boleh kosong';
                  }
                },
              ),
            
          
              TextFormField   (
              decoration: InputDecoration(
                hintText: 'no hp',
                border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                validator: (value){
                  if  (value.toString().isEmpty){
                    return 'No HP tidak boleh kosong';
                  }
                },
              ),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value){
                  if(value.toString().isEmpty){
                    return 'Email tidak boleh kosong';
                  }
                },
              ),
              Container(
                height: 10.0,
              ),
              ElevatedButton(
              onPressed: validateInput,
              child: Text('Validasi'),
            )
          ],
        ),
      ),
    ),
  ); 
}
}