String twoFer([String name = '']) {
  return 'One for ${name.isNotEmpty ? name : 'you'}, one for me.';
}
