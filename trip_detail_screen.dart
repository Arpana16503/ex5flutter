import 'package:flutter/material.dart';
import 'trip_data_model.dart';

class TripDetailsScreen extends StatefulWidget {
  const TripDetailsScreen({super.key});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  //state
  final _formkey = GlobalKey<FormState>();
  final _namecontroller = TextEditingController();
  final _destinationcontroller = TextEditingController();
  final _noofdayscontroller = TextEditingController();
  final _travelcostcontroller = TextEditingController();
  final _hotelcontroller = TextEditingController();
  final _foodexpensecontroller = TextEditingController();
  final _otherexpensecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Trip Details Screen"), backgroundColor: Colors.amberAccent,),
      body:Container(
        padding: EdgeInsets.all(20),
        child: Form(key: _formkey,
        child: SingleChildScrollView(
          child: Column(
            children:[TextFormField(
              controller: _namecontroller,
              decoration: InputDecoration(
                labelText: "Enter Traveller Name:",
                border:OutlineInputBorder()
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Enter Traveller Name!";
                }
                return null;
              },
              ),
              SizedBox(height: 20,),
              TextFormField(
              controller: _destinationcontroller,
              decoration: InputDecoration(
                labelText: "Enter the destination:",
                border:OutlineInputBorder()
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Enter Traveller Name!";
                }
                return null;
              },
              ),
              SizedBox(height: 20,),
              TextFormField(
              controller: _noofdayscontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter no. of days:",
                border:OutlineInputBorder()
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Enter no. of days!";
                }
                return null;
              },
              ),
              SizedBox(height: 20,),
              TextFormField(
              controller: _travelcostcontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Travel cost:",
                border:OutlineInputBorder()
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Enter Traveller cost!";
                }
                return null;
              },
              ),
              SizedBox(height: 20,),
              TextFormField(
              controller: _hotelcontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Hotel Cost:",
                border:OutlineInputBorder()
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Enter Hostel cost!";
                }
                return null;
              },
              ),
              SizedBox(height: 20,),
              TextFormField(
              controller: _foodexpensecontroller,
              decoration: InputDecoration(
                labelText: "Enter food expense:",
                border:OutlineInputBorder()
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Enter food expense!";
                }
                return null;
              },
              ),
              SizedBox(height: 20,),
              TextFormField(
              controller: _otherexpensecontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Other Expenses:",
                border:OutlineInputBorder()
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "Enter other expenses!";
                }
                return null;
              },
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
                onPressed: (){
                  if(_formkey.currentState!.validate()){
                      final trip = Trip(
                        name: _namecontroller.text, 
                        destination: _destinationcontroller.text, 
                        noofdays: int.parse(_noofdayscontroller.text), 
                        travelcost: int.parse(_travelcostcontroller.text), 
                        hotel: int.parse(_hotelcontroller.text), 
                        food: int.parse(_foodexpensecontroller.text),
                        other: int.parse(_otherexpensecontroller.text));

                      Navigator.pushNamed(
                        context, 
                        '/result',
                        arguments: trip);
                  }
                },
                child: Text("Submit Details"))

              ],
          ),
        ))
      )
    );
  }
}