import 'package:flutter/material.dart';
import 'package:simple_accounting/pages/user_profile_page.dart';
import 'package:simple_accounting/widgets/app_bar.dart';
import 'package:simple_accounting/widgets/settings_ListTile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xff19191F),
        appBar: CustomAppBar(title: 'Settings', showBackButton: true),
        body: RawScrollbar(
          thumbColor: Color(0xff8B9DBD),
          thickness: 4.0,
          child: ListView(
            children: [
              SettingsListTile(
                title: 'Primary Settings',
                subtitle: 'Country, Currency, Number Format etc.',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'User Profile',
                subtitle:
                    'Name Address, Logo, etc. of your organization as shown on top of invoice',
                leadingIcon: Icon(Icons.person, size: 30),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UserProfilePage()),
                  );
                },
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Discount & Tax Settings',
                subtitle: 'Configure your discount & Tax Settings',
                leadingIcon: Icon(Icons.receipt_long, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Terms and condition',
                subtitle:
                    'Manage the Terms and Condition as show on your invoice',
                leadingIcon: Icon(Icons.description, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Invoice Theme',
                subtitle: 'Select invoice Template and Theme Color',
                leadingIcon: Icon(Icons.request_quote, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Printer Settings',
                subtitle: 'Choose between Normal(A4)Thermal Printer(58mm/80mm)',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Barcode / QR code Scanner Settings',
                subtitle: 'Choose barcode and Qr code scanner',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Customize Dashboard',
                subtitle: 'Manage unwanted Widgets as show on your Dashboard.',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Enable/Disable Application Feature',
                subtitle:
                    'Customize your application according to your requirement.',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Show/Hide Fields',
                subtitle: 'Manage unnecessary fields as show on your invoice.',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Inventory Setting',
                subtitle: 'Enable/Disable Inventory',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Balance Sheet Setting',
                subtitle: 'Balance Sheet Setting',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Payment Tracking',
                subtitle:
                    'This will helps you to track individual invoices as Paid/Unpaid',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Banking Details & PayPal.Me',
                subtitle:
                    'Enter Banking Details For Invoice Or Get paid by client via PayPal.Me',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Manage fields in Documents',
                subtitle:
                    "For e.g. Rename 'Invoice'-> 'TaxInvoice' and similarly other fields on your Invoice",
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Batch Upload',
                subtitle:
                    'When you need to add lots of clients and products in app',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Backup And Restore',
                subtitle: 'Backup your Data regularly as precautionary measure',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Fix Duplicate Accounts with same name',
                subtitle:
                    'This is typically caused when you use 2 devices in Offline Mode',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Language (English)',
                subtitle: 'Language of your App',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Online Store Setting (BETA)',
                subtitle: 'Online Store Setting',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
              Divider(thickness: 0.1, height: 0.1, color: Colors.grey),
              SettingsListTile(
                title: 'Reset Data and Cloud Account',
                subtitle: 'Reset your app Data and cloud account',
                leadingIcon: Icon(Icons.settings_outlined, size: 30),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
