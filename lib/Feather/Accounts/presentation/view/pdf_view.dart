

import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:share_plus/share_plus.dart';

class PdfView extends StatefulWidget {
  const PdfView({Key? key}) : super(key: key);

  @override
  State<PdfView> createState() => _PdfViewState();
}

class _PdfViewState extends State<PdfView> {

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountsCubit,AccountsState>(
      builder: (context,state){
        var cubit = AccountsCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title:const Text('Details Pdf'),
            actions: [
              InkWell(
                  onTap: (){
                    Share.shareXFiles([XFile(cubit.pdfPath!)]);
                  },
                  child: const Icon(Icons.share)),
              SizedBox(width: SizeData.s20,),
            ],
          ),
          body: PDFView(
            filePath: cubit.pdfPath,
            autoSpacing: false,
            onError: (error) {
              print(error.toString());
            },
            onPageError: (page, error) {
              print('$page: ${error.toString()}');
            },
          ),
        );
      },
    );
  }

}