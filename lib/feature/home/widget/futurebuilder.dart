import '../model/productmodel.dart';
import 'package:material_ui/material_ui.dart';
import 'grideviewcard.dart';
class Futurebuilder extends StatelessWidget {
  const Futurebuilder({
    super.key,
    required this.future,

  });
  final Future<List<Productmodel>> future;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Productmodel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text("No Data"));
        } else {
          List<Productmodel> products = snapshot.data!;
         
          return Grideviewcard(productmodel:products);
        }
      },
    );
  }
}
