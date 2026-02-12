extension CurrencySymbolExtension on String {
  String get currencySymbol {
    switch (toLowerCase()) {
      case 'usd':
        return r'$';
      case 'eur':
        return '€';
      case 'gbp':
        return '£';
      case 'jpy':
        return '¥';
      case 'cny':
        return '¥';
      case 'krw':
        return '₩';
      case 'inr':
        return '₹';
      case 'cad':
        return r'CA$';
      case 'aud':
        return r'A$';
      case 'chf':
        return 'Fr';
      case 'rub':
        return '₽';
      case 'brl':
        return r'R$';
      default:
        return this;
    }
  }
}
