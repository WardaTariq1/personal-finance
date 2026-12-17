import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance/feature.dart';
void main(){
test('totals validated expenses',(){final r=validateEntry({'merchant':'Cafe','amount':'450','category':'Food','date':'2026-12-01'});expect(total([r,r]),900);});
}
