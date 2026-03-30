


import 'package:flutter/material.dart';
import 'package:posproject/Constant/Screen.dart';
import 'package:posproject/Controller/SalesQuotationController/SalesQuotationController.dart';
import 'package:provider/provider.dart';

class NewAlretdialog extends StatefulWidget {
  const NewAlretdialog({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  State<NewAlretdialog> createState() => _NewAlretdialogState();
}

class _NewAlretdialogState extends State<NewAlretdialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.all(0),
      insetPadding: EdgeInsets.all(0),
      content: Container(
          width: Screens.width(context)*0.5,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            
            Container(
              width: Screens.width(context),
              height: Screens.padingHeight(context)*0.06,
              child: ElevatedButton(
                onPressed: (){}, 
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      alignment: Alignment.centerRight,
                      // color: Colors.amber,
                      width: Screens.width(context)*0.25,
                      child: Text("Alert",
                      style: widget.theme.textTheme.bodyMedium!.copyWith(
                        color: Colors.white
                      ),
                      ),
                    ),
      
                    InkWell(
                      onTap: (){
                       setState((){
                        Navigator.pop(context);
          
                       }); 
      
                      },
                      child: Container(
                         alignment: Alignment.centerRight,
                            width: Screens.width(context)*0.15,
                        child: Icon(Icons.close,
                        
                        ),
                      ),
                    ),
                  ],
                )),
            ),
      
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Screens.width(context)*0.03,
                vertical: Screens.padingHeight(context)*0.03
              ),
              child: Column(
                children: [
                  Container(
                    child: Text("Do you want to open document as ?",
                    style: widget.theme.textTheme.bodyMedium!.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold
                  
                    ),
                    ),
                  ),
                  SizedBox(
                    height: Screens.padingHeight(context)*0.02,
                  ),
                  Container(
                    width:Screens.width(context)*0.25 ,
                    // color: Colors.amber,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: ElevatedButton(
                            onPressed:context
                                          .watch<SalesQuotationCon>()
                                          .isloadingprint ==true?(){}: (){
                              setState((){
                                 context
                                          .read<SalesQuotationCon>()
                                          .callPrintApi(context, widget.theme);
                    
                              });
                            }, 
                            child:context
                                          .watch<SalesQuotationCon>()
                                          .isloadingprint ==true?
                                          Center(
                                            child: SizedBox(
                                              width: Screens.width(context)*0.015,
                                              height: Screens.padingHeight(context)*0.03,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ): Text("With Discount")
                            ),
                          
                        ),
                        Container(
                          child: ElevatedButton(
                            onPressed:context
                                          .watch<SalesQuotationCon>()
                                          .isloadingprint2 ==true?(){}: (){
                              context
                                          .read<SalesQuotationCon>()
                                          .callPrintApi22(context, widget.theme,);
                            }, 
                            child:context
                                          .watch<SalesQuotationCon>()
                                          .isloadingprint2 ==true?
                                          Center(
                                            child: SizedBox(
                                              width: Screens.width(context)*0.015,
                                              height: Screens.padingHeight(context)*0.03,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ):
                                           Text("Without Discount")
                            ),
                          
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}