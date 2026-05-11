import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/validators.dart';
import '../../providers/auth_provider.dart';
import '../../providers/router_provider.dart';
import '../../providers/wifi_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class WifiSettingsScreen extends StatefulWidget {
  const WifiSettingsScreen({super.key});

  @override
  State<WifiSettingsScreen> createState() => _WifiSettingsScreenState();
}

class _WifiSettingsScreenState extends State<WifiSettingsScreen> {
  final _ssidController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _loadWifiSettings();
  }

  @override
  void dispose() {
    _ssidController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadWifiSettings() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final router = Provider.of<RouterProvider>(context, listen: false);
    final wifi = Provider.of<WifiProvider>(context, listen: false);

    if (auth.session != null && router.currentRouter != null) {
      await wifi.fetchWifiSettings(
        brand: router.currentRouter!.brand,
        session: auth.session!,
      );

      if (wifi.wifiSettings != null) {
        _ssidController.text = wifi.wifiSettings!.ssid;
        _passwordController.text = wifi.wifiSettings!.password ?? '';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.wifiSettings),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<WifiProvider>(
        builder: (context, wifi, _) {
          if (wifi.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // WiFi Status Card
                FadeInDown(child: _buildWifiStatusCard(wifi)),
                const SizedBox(height: 32),
                // Change SSID
                FadeInUp(
                  delay: const Duration(milliseconds: 200),
                  child: Text(
                    AppStrings.changeSSID,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                const SizedBox(height: 12),
                FadeInUp(
                  delay: const Duration(milliseconds: 300),
                  child: CustomTextField(
                    controller: _ssidController,
                    label: AppStrings.newSSID,
                    hint: 'MyWiFiNetwork',
                    prefixIcon: Icons.wifi_rounded,
                    validator: Validators.validateSSID,
                  ),
                ),
                const SizedBox(height: 16),
                FadeInUp(
                  delay: const Duration(milliseconds: 400),
                  child: CustomButton(
                    text: 'Update SSID',
                    isLoading: wifi.isLoading,
                    onPressed: _changeSSID,
                  ),
                ),
                const SizedBox(height: 32),
                const Divider(),
                const SizedBox(height: 32),
                // Change Password
                FadeInUp(
                  delay: const Duration(milliseconds: 500),
                  child: Text(
                    AppStrings.changePassword,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                const SizedBox(height: 12),
                FadeInUp(
                  delay: const Duration(milliseconds: 600),
                  child: CustomTextField(
                    controller: _passwordController,
                    label: AppStrings.newPassword,
                    hint: '••••••••',
                    prefixIcon: Icons.lock_rounded,
                    obscureText: _obscurePassword,
                    validator: Validators.validateWifiPassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                      ),
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                FadeInUp(
                  delay: const Duration(milliseconds: 700),
                  child: CustomButton(
                    text: 'Update Password',
                    isLoading: wifi.isLoading,
                    onPressed: _changePassword,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildWifiStatusCard(WifiProvider wifi) {
    final settings = wifi.wifiSettings;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.wifi_rounded, color: AppColors.accent),
              const SizedBox(width: 12),
              Text(
                'Current WiFi',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildInfoRow('SSID', settings?.ssid ?? 'N/A'),
          _buildInfoRow('Encryption', settings?.encryptionName ?? 'N/A'),
          _buildInfoRow('Band', settings?.bandName ?? 'N/A'),
          _buildInfoRow('Status', settings?.isEnabled == true ? 'Enabled' : 'Disabled'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          )),
        ],
      ),
    );
  }

  Future<void> _changeSSID() async {
    if (_ssidController.text.isEmpty) return;
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final router = Provider.of<RouterProvider>(context, listen: false);
    final wifi = Provider.of<WifiProvider>(context, listen: false);

    await wifi.changeSSID(
      newSSID: _ssidController.text.trim(),
      brand: router.currentRouter!.brand,
      session: auth.session!,
    );
  }

  Future<void> _changePassword() async {
    if (_passwordController.text.isEmpty) return;
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final router = Provider.of<RouterProvider>(context, listen: false);
    final wifi = Provider.of<WifiProvider>(context, listen: false);

    await wifi.changePassword(
      newPassword: _passwordController.text.trim(),
      brand: router.currentRouter!.brand,
      session: auth.session!,
    );
  }
}
