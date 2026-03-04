Best Practises to refactor analyse Screen
    - Extract Reusable Widgets
        - Extract Components from long screen files =150 lines
        - and put them in widgets and use this widgets in screen to make it shorter.
    - Try to create this Folder Structure
        - Pesentation/screens/ScreenDetailPage/screen_details_page.dart
        - Pesentation/screens/ScreenDetailPage/widgets/component_screen_details_page.dart
    Apply this on features/properties/presentation/screens/

    - Apply MVVM Architecture (Apply this on all the App)
        - Data (Abstract class Service && Service(here implement it))
        - Model
        - ViewModel
        - Presentaions
    - Agency folder Apply MVVM Architecture