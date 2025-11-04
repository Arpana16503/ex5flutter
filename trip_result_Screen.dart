import 'package:flutter/material.dart';
import 'trip_data_model.dart';

class TripResultScreen extends StatelessWidget {
  const TripResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trip = ModalRoute.of(context)!.settings.arguments as Trip;
    final totalcost = trip.travelcost +trip.hotel+trip.food +trip.other;
    final average =totalcost/trip.noofdays;
    final isExpensive = totalcost >50000;
    

    return Scaffold(
      appBar: AppBar(title: Text("Trip Detail Screen"),backgroundColor: Colors.amberAccent,),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text("Name: ${trip.name}"),
                subtitle: Text("Destination: ${trip.destination}"),
              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(Icons.calendar_view_month),
                title: Text("No. of days"),
                subtitle: Text(" ${trip.noofdays} days"),
              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(Icons.attach_money),
                title: Text("Expense Categories"),
                
                subtitle: Text(" ${trip.travelcost} = Travel Cost, ${trip.hotel} = Hostel cost, ${trip.food} = Food Expense, ${trip.other} = Other Expense"),

              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(Icons.attach_money),
                title: Text("Total Average cost per day:"),
                subtitle: Text("Average: ${average.toStringAsFixed(2)}"),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                isExpensive
                    ? "Expensive Trip – Consider Budget Options!"
                    : "Trip within budget!",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isExpensive ? Colors.red : Colors.green,
                ),
              ),
            ), 
          ]
        )
      )
    );
  }
}
