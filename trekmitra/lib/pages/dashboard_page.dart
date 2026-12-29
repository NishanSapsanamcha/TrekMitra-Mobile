import 'package:material_ui/material_ui.dart';
import 'package:trekmitra/models/user_model.dart';
import 'package:trekmitra/pages/bottom_pages/explore_page.dart';
import 'package:trekmitra/pages/bottom_pages/home_page.dart';
import 'package:trekmitra/pages/bottom_pages/profile_page.dart';
import 'package:trekmitra/pages/bottom_pages/saved_page.dart';
import 'package:trekmitra/view_models/dashboard_view_model.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.user});

  final UserModel user;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final viewModel = DashboardViewModel();

  static const _titles = ["TrekMitra", "Explore", "Saved Treks", "Profile"];

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: Text(_titles[viewModel.tabIndex])),
        // IndexedStack le tab ko scroll ra search text jogaucha
        body: IndexedStack(
          index: viewModel.tabIndex,
          children: [
            HomePage(viewModel: viewModel, user: widget.user),
            ExplorePage(viewModel: viewModel),
            SavedPage(viewModel: viewModel),
            ProfilePage(user: widget.user),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: viewModel.tabIndex,
          onDestinationSelected: viewModel.setTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: "Home",
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: "Explore",
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: "Saved",
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
