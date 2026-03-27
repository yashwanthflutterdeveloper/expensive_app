import 'package:espensive_manager/app/modules/home/savings_page/widgets/AddTransaction_Page.dart';
import 'package:espensive_manager/app/modules/profile_settings/bindings/profile_settings_binding.dart';
import 'package:espensive_manager/app/modules/auth/views/signup_page.dart';
import 'package:espensive_manager/app/modules/home/savings_page/widgets/addincome_saving_page.dart';
import 'package:get/get.dart';
import '../modules/home/savings_page/widgets/addexpense_saving_page.dart';
import '../modules/home/savings_page/widgets/saving_display.dart';
import '../routes/app_routes.dart';
import 'package:espensive_manager/app/modules/Reminders/views/reminderpage.dart';
import 'package:espensive_manager/app/modules/Reminders/bindings/remindersPage_bindings.dart';
import 'package:espensive_manager/app/modules/bottom_nav/widgets/bottom_nav_widgets.dart';
import 'package:espensive_manager/app/modules/bottom_nav/bindings/bottom_nav_binding.dart';
import 'package:espensive_manager/app/modules/splash/view/splash.dart';
import 'package:espensive_manager/app/modules/splash/bindings/splash_binding.dart';
import 'package:espensive_manager/app/modules/onboarding/view/onboardingPage.dart';
import 'package:espensive_manager/app/modules/onboarding/bindings/onboarding_binding.dart';
import 'package:espensive_manager/app/modules/auth/views/login_page.dart';
import 'package:espensive_manager/app/modules/auth/bindings/auth_binding.dart';
import 'package:espensive_manager/app/modules/home/dashboard/views/dashboard_page.dart';
import 'package:espensive_manager/app/modules/home/dashboard/bindings/top_dashboard_binding.dart';
import 'package:espensive_manager/app/modules/home/dashboard/bindings/middle_dashboard_binding.dart';
import 'package:espensive_manager/app/modules/home/goals/views/addgoals.dart';
import 'package:espensive_manager/app/modules/home/goals/bindings/addgoals_binding.dart';
import 'package:espensive_manager/app/modules/home/savings_page/views/saving_main_page.dart';
import 'package:espensive_manager/app/modules/home/savings_page/bindings/add_income_saving_binding.dart';
import 'package:espensive_manager/app/modules/home/savings_page/bindings/expense_binding.dart';
import 'package:espensive_manager/app/modules/home/notification/views/notification_list_widget.dart';
import 'package:espensive_manager/app/modules/home/notification/bindings/notification_binding.dart';
import 'package:espensive_manager/app/modules/home/totals_spending_income/views/total_spending_exp_main_page.dart';
import 'package:espensive_manager/app/modules/home/totals_spending_income/bindings/total_spending_exp_main_binding.dart';
import 'package:espensive_manager/app/modules/home/transactions/binding/transactionbinding.dart';
import 'package:espensive_manager/app/modules/goalspage/views/goals_dispaly_page.dart';
import 'package:espensive_manager/app/modules/goalspage/bindings/goals_display_bindings.dart';
import 'package:espensive_manager/app/modules/reminderdisplay/view/reminderdisplay_view.dart';
import 'package:espensive_manager/app/modules/reminderdisplay/bindings/reminderdisplay_bindings.dart';
import 'package:espensive_manager/app/modules/home/dashboard/widgets/budget_charts.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingPage(),
      binding: onboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.bottomNav,  // standardized
      page: () => BottomNavScreen(),
      bindings: [
        BottomNavBarBinding(),
        TopDashboardBinding(),
        MiddleDashboardBinding(),
        GoalBinding(),
        TransactionBinding(),
        NotificationBinding(),
        GoalsDisplayBindings(),
        ReminderDisplayBindings(),
        ReminderPageBindings(),
        ProfileSettingsBinding(),
      ],
    ),

    GetPage(
      name: AppRoutes.addgoal,
      page: () => AddGoalPage(),
      bindings: [GoalBinding()],
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardPage(),
      bindings: [
        TopDashboardBinding(),
        MiddleDashboardBinding(),
        IncomeBinding(),
        ExpenseBinding(),
        NotificationBinding(),
      ],
    ),

    GetPage(
      name: AppRoutes.saving,
      page: () => SavingMainPage(),
      bindings: [IncomeBinding(), ExpenseBinding(), NotificationBinding()],
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => NotificationPage(),
      bindings: [NotificationBinding()],
    ),
    GetPage(
      name: AppRoutes.reminder,
      page: () => AddReminderPage(),
      bindings: [ReminderPageBindings()],
    ),
    GetPage(
      name: AppRoutes.reminderdisplay,
      page: () => ReminderDashboardPage(),
    ),
    GetPage(
      name: AppRoutes.budgetChartsPage,
      page: () => BudgetChartsPage(),
    ),
    GetPage(
      name: AppRoutes.totalspendingexpPage,
      page: () => DashboardDetailPage(),
      bindings: [Totalbinding()],
    ),
    GetPage(
      name: "/incomeDetail",
      page: () => const DashboardDetailPage(),
    ),
    GetPage(
      name: "/expenseDetail",
      page: () => const DashboardDetailPage(),
    ),
    GetPage(
      name: "/totalDetail",
      page: () => const DashboardDetailPage(),
    ),

    GetPage(
      name: '/addtransactions',
      page: () {
        final type = Get.arguments as TransactionType;
        return AddTransactionPage(type: type);
      },
      bindings: [
        IncomeBinding(),
        ExpenseBinding(),
        NotificationBinding()
      ],
    )

  ];
}
