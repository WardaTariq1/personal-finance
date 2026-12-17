class FieldSpec{
 final String key,label,hint;final bool numeric;
 const FieldSpec(this.key,this.label,this.hint,[this.numeric=false]);
}
String requiredField(Map<String,String> m,String key){final value=m[key]?.trim()??'';if(value.isEmpty)throw Exception('$key is required');return value;}
double positive(Map<String,String> m,String key,{bool allowZero=false}){final n=double.tryParse(requiredField(m,key));if(n==null||!n.isFinite||n<0||(!allowZero&&n==0))throw Exception('Enter a valid $key');return n;}

const appTitle='LedgerLens';const appSubtitle='SPENDING OVERVIEW';const task='finance';const formTitle='Record transaction';const historyTitle='Transaction history';const imageEnabled=true;
const assistantHint='Ask about spending patterns or attach a receipt to extract merchant, date and total. Review before entering any transaction.';
const featureFields=[FieldSpec('merchant','Merchant or description','Coffee shop'),FieldSpec('amount','Amount','450',true),FieldSpec('category','Category','Food'),FieldSpec('date','Date (YYYY-MM-DD)','2026-12-01')];
Map<String,String> validateEntry(Map<String,String> m){requiredField(m,'merchant');positive(m,'amount');requiredField(m,'category');final date=requiredField(m,'date');if(!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(date)||DateTime.tryParse(date)==null)throw Exception('Enter date as YYYY-MM-DD');return m;}
double total(List<Map<String,String>> rows)=>rows.fold(0.0,(a,b)=>a+double.parse(b['amount']!));
String summary(List<Map<String,String>> rows)=>'Total recorded: ${total(rows).toStringAsFixed(2)}';
String entryTitle(Map<String,String> r)=>r['merchant']!;
String entryDetails(Map<String,String> r)=>"${r['amount']} · ${r['category']} · ${r['date']}";
String assistantContext(List<Map<String,String>> rows){final groups=<String,double>{};for(final r in rows){final k=r['category']!;groups[k]=(groups[k]??0)+double.parse(r['amount']!);}return 'Recorded total: ${total(rows)}; category totals: $groups. Currency not specified.';}
