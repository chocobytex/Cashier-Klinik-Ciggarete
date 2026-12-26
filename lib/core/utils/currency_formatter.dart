String formatThousands(int amount) {
  final raw = amount.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < raw.length; i++) {
    final reverseIndex = raw.length - i;
    if (i > 0 && reverseIndex % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(raw[i]);
  }
  return buffer.toString();
}

String formatRupiah(int amount) {
  return '${amount < 0 ? '-' : ''}Rp${formatThousands(amount.abs())}';
}
