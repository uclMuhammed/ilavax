enum Routes {
  login('/login'),
  register('/register'),
  forgotPassword('/forgot-password'),
  home('/home'),
  emailVerification('/email-verification'),
  profile('/profile'),
  plansDetail('/plans_detail'),
  filteredPlans('/filtered_plans'),
  testScreen('/test_screen'),
  tags('/tags');

  final String value;
  const Routes(this.value);
}
