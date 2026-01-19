import 'package:e_card_maker/card/ShareCard/receive_card.dart';
import 'package:flutter/material.dart';

class GeofenchingSharing extends StatefulWidget {
  const GeofenchingSharing({Key? key}) : super(key: key);

  @override
  State<GeofenchingSharing> createState() => _GeofenchingSharingState();
}

class _GeofenchingSharingState extends State<GeofenchingSharing> {
  bool isChecked = true;
  Future<void> _showAlertBox() async {
    showDialog(
        context: context,
        builder: (builder) {
          return AlertDialog(
              title: const Center(child: Text('Available Users'),),
              shape:const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10.0))),
              scrollable: true,
              content:  SizedBox(
                height: 300,
                width: double.maxFinite,
                child: SingleChildScrollView(
                  reverse:false,
                    child: SizedBox(
                      height: 300,
                      width: double.maxFinite,
                      child: ListView.builder(
                          shrinkWrap: true,
                        itemCount: 10,
                        itemBuilder:(context,index){
                          return ListTile(
                              leading: Checkbox(
                                value: isChecked,
                                onChanged: (value) {
                                  setState(() {
                                    isChecked = value!;
                                  });
                                },
                              ),
                              title: Row(
                                children: const [
                                  Text('Abhinav Shukla')
                                ],
                              ));
                        }
                      ),
                    )
                ),
              ),
              actions: [
                Center(
                    child: ElevatedButton(
                        onPressed: (){

                        },
                    child:const Text('Send')
                )
                )

              ]);
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShareCard'),
        centerTitle: true,
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          const SizedBox(
            height: 15,
          ),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            ElevatedButton(
                onPressed: () async => _showAlertBox(),
                child: const Text('Sender')),
            ElevatedButton(
                onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (builder)=>const ReceiverCard())),
                child: const Text('Receiver')
            )
          ]),
        ],
      ),
    );
  }
}
