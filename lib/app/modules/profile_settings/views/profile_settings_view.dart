import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_settings_controller.dart';
import '../../../widgets/costom_text_field.dart';
import '../../../../app/services/settings_service.dart';

class ProfileSettingsView extends StatefulWidget {
  const ProfileSettingsView({super.key});

  @override
  State<ProfileSettingsView> createState() => _ProfileSettingsViewState();
}

class _ProfileSettingsViewState extends State<ProfileSettingsView> {
  final ProfileSettingsController controller = Get.find<ProfileSettingsController>();
  
  final TextEditingController nameController = TextEditingController();
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isDarkTheme = false;
  bool notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    isDarkTheme = Get.find<SettingsService>().isDarkMode.value;
    nameController.text = controller.userName.value;
    ever(controller.userName, (name) => nameController.text = name);
  }

  void _showUpdateNameDialog() {
    Get.defaultDialog(
      title: "Change Username",
      content: CustomTextField(
        hint: "New Username",
        controller: nameController,
        prefixIcon: const Icon(Icons.person),
      ),
      textConfirm: "Save",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.blue,
      onConfirm: () {
        controller.updateUsername(nameController.text);
        Get.back();
      },
    );
  }

  void _showChangePasswordDialog() {
    currentPasswordController.clear();
    passwordController.clear();
    Get.defaultDialog(
      title: "Update Password",
      content: Column(
        children: [
          CustomTextField(
            hint: "Current Password",
            controller: currentPasswordController,
            prefixIcon: const Icon(Icons.lock_open),
            isPassword: true,
          ),
          const SizedBox(height: 10),
          CustomTextField(
            hint: "New Password (min 8 chars)",
            controller: passwordController,
            prefixIcon: const Icon(Icons.lock_outline),
            isPassword: true,
          ),
        ],
      ),
      textConfirm: "Update",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.blue,
      onConfirm: () {
        if (passwordController.text.isNotEmpty && currentPasswordController.text.isNotEmpty) {
          controller.changePassword(currentPasswordController.text, passwordController.text);
          Get.back();
        } else {
          Get.snackbar("Error", "Please fill in all fields", backgroundColor: Colors.orange, colorText: Colors.white);
        }
      },
    );
  }

  void _showCurrencyDialog() {
    final settingsService = Get.find<SettingsService>();
    final currencies = [
      {'label': 'Indian Rupee (₹)', 'symbol': '₹'},
      {'label': 'US Dollar (\$)', 'symbol': '\$'},
      {'label': 'Euro (€)', 'symbol': '€'},
      {'label': 'British Pound (£)', 'symbol': '£'},
    ];
    
    Get.bottomSheet(
      Container(
        color: Get.isDarkMode ? Colors.grey[900] : Colors.white,
        child: Wrap(
          children: currencies.map((currency) {
            return ListTile(
              title: Text(currency['label']!),
              onTap: () {
                settingsService.updateCurrency(currency['symbol']!);
                Get.back();
                setState(() {}); // refresh UI 
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showHelpDialog() {
    Get.defaultDialog(
      title: "Help & Support",
      middleText: "If you have any issues or feedback, please contact support at\nsupport@expensivemanager.app\n\nVersion 1.0.0",
      textConfirm: "OK",
      confirmTextColor: Colors.white,
      buttonColor: Colors.blue,
      onConfirm: () => Get.back(),
    );
  }
  
  void _showPrivacyDialog() {
    Get.defaultDialog(
      title: "Privacy Policy",
      middleText: "We take your privacy seriously. Your data is stored securely and is never shared with third parties without your explicit consent.\n\nRead our full policy online.",
      textConfirm: "Close",
      confirmTextColor: Colors.white,
      buttonColor: Colors.blue,
      onConfirm: () => Get.back(),
    );
  }

  void _showDeleteAccountDialog() {
    Get.defaultDialog(
      title: "Delete Account",
      middleText: "Are you absolutely sure you want to permanently delete your account? This action cannot be undone and you will lose all your data.",
      textConfirm: "Delete",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      onConfirm: () {
        controller.deleteAccount();
        Get.back();
      },
    );
  }

  void _exportDataCSV() {
    controller.exportDataToCSV();
  }

  void _exportDataPDF() {
    controller.exportDataToPDF();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text("Profile & Settings", style: TextStyle(color: Get.isDarkMode ? Colors.white : Colors.black)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Avatar Header
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.blueAccent,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 15),
            Obx(() => Text(
              controller.userName.value.isEmpty ? "No Name Yet" : controller.userName.value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            )),
            const SizedBox(height: 5),
            Obx(() => Text(
              controller.userEmail.value,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            )),
            
            const SizedBox(height: 30),

            // Profile Container
            _buildSection(
              title: "Account Settings",
              children: [
                _buildListTile(
                  icon: Icons.person_outline,
                  title: "Change Username",
                  onTap: _showUpdateNameDialog,
                ),
                _buildListTile(
                  icon: Icons.lock_outline,
                  title: "Change Password",
                  onTap: _showChangePasswordDialog,
                ),
                _buildListTile(
                  icon: Icons.alarm,
                  title: "Manage Reminders",
                  color: Colors.purple,
                  onTap: () => Get.toNamed('/reminderdisplay'),
                ),
              ],
            ),

            // General Settings Container
            _buildSection(
              title: "General",
              children: [
                SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), shape: BoxShape.circle),
                    child: const Icon(Icons.notifications_none, color: Colors.blue),
                  ),
                  title: const Text("Push Notifications", style: TextStyle(fontWeight: FontWeight.w500)),
                  value: notificationsEnabled,
                  onChanged: (val) => setState(() => notificationsEnabled = val),
                  activeColor: Colors.blue,
                ),
                SwitchListTile(
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.purple.withOpacity(0.1), shape: BoxShape.circle),
                    child: const Icon(Icons.dark_mode_outlined, color: Colors.purple),
                  ),
                  title: const Text("Dark Theme", style: TextStyle(fontWeight: FontWeight.w500)),
                  value: isDarkTheme,
                  onChanged: (val) {
                    setState(() => isDarkTheme = val);
                    Get.find<SettingsService>().toggleDarkMode(val);
                  },
                  activeColor: Colors.purple,
                ),
                _buildListTile(
                  icon: Icons.currency_exchange,
                  color: Colors.orange,
                  title: "Currency",
                  trailing: Obx(() => Text(Get.find<SettingsService>().currencySymbol.value, style: const TextStyle(color: Colors.grey, fontSize: 16))),
                  onTap: _showCurrencyDialog,
                ),
              ],
            ),
            
            // App Actions
            _buildSection(
              title: "More",
              children: [
                _buildListTile(
                  icon: Icons.help_outline,
                  color: Colors.teal,
                  title: "Help & Support",
                  onTap: _showHelpDialog,
                ),
                _buildListTile(
                  icon: Icons.privacy_tip_outlined,
                  color: Colors.indigo,
                  title: "Privacy Policy",
                  onTap: _showPrivacyDialog,
                ),
                _buildListTile(
                  icon: Icons.file_download_outlined,
                  color: Colors.green,
                  title: "Export Data (CSV)",
                  onTap: _exportDataCSV,
                ),
                _buildListTile(
                  icon: Icons.picture_as_pdf_outlined,
                  color: Colors.deepOrange,
                  title: "Export Data (PDF)",
                  onTap: _exportDataPDF,
                ),
                _buildListTile(
                  icon: Icons.delete_forever,
                  color: Colors.redAccent,
                  title: "Delete Account",
                  onTap: _showDeleteAccountDialog,
                ),
              ],
            ),

            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton.icon(
                onPressed: controller.logout,
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text("Log Out", style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, bottom: 8, top: 10),
          child: Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: context.theme.cardColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Get.isDarkMode ? Colors.black.withOpacity(0.5) : Colors.grey.withOpacity(0.05),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildListTile({
    required IconData icon, 
    required String title, 
    Color color = Colors.blue, 
    Widget? trailing, 
    required VoidCallback onTap
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
