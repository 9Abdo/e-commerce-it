
import 'package:material_ui/material_ui.dart';

import '../widget/orderitem.dart';


class PendingPageView extends StatelessWidget {
  const PendingPageView({super.key});

  @override
  Widget build(BuildContext context) {
   

    return  Column(
              children: [
                SizedBox(height: 10),

                Expanded(
                  child: ListView.builder(
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      

                      return OrderItem(
                        id:"1",
                        status: "Pending",
                        date: "12 Aug 2026",
                        price: 220,
                        onTap: () {
                          
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          

        
      
    
  }
}
