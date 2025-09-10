import 'package:flutter/cupertino.dart';

class CurrencyConvertorCupertinoPage extends StatefulWidget {
  const CurrencyConvertorCupertinoPage({super.key});
  @override
  State<CurrencyConvertorCupertinoPage> createState() =>
      _CurrencyConvertorCupertinoPageState();
}

class _CurrencyConvertorCupertinoPageState
    extends State<CurrencyConvertorCupertinoPage> {
  double convertAmount = 0;
  final TextEditingController textEditingController = TextEditingController();
  void convertCurrency() {
    convertAmount = double.parse(textEditingController.text) * 282;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGrey3,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemGrey3,
        middle: const Text('Currency Convertor'),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'PKR ${convertAmount.toStringAsFixed(convertAmount != 0 ? 2 : 0)}',
                style: const TextStyle(
                  fontSize: 35,
                  color: CupertinoColors.white,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.none,
                ),
              ),
              const SizedBox(height: 20),
              CupertinoTextField(
                style: TextStyle(color: CupertinoColors.black),
                controller: textEditingController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                placeholder: 'Enter amount in PKR',
                prefix: Icon(CupertinoIcons.money_dollar),
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(10),
                  color: CupertinoColors.white,
                ),
              ),
              const SizedBox(height: 20),
              CupertinoButton(
                color: CupertinoColors.black,
                borderRadius: BorderRadius.circular(8),
                onPressed: convertCurrency,
                child: const SizedBox(
                  width: double.infinity,
                  child: Text(
                    'Convert',
                    style: TextStyle(color: CupertinoColors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
