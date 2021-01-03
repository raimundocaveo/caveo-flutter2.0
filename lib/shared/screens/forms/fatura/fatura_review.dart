import 'package:caveo/shared/components/page_container.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_view.dart';
import 'package:flutter/material.dart';

class FaturaReview extends StatefulWidget {
  final Fatura fatura;
  final bool enableSubmit;

  FaturaReview({this.fatura, this.enableSubmit});

  @override
  _FaturaReviewState createState() => _FaturaReviewState();
}

class _FaturaReviewState extends State<FaturaReview> {
  @override
  Widget build(BuildContext context) {
    return PageContainer(
      rounded: true,
      pageTitle: "Detalhes da Nota Fiscal",
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: FaturaView(
          fatura: widget.fatura,
        ),
      ),
    );
  }
}
