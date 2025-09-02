/// API endpoints and configuration constants
/// Used by: All feature services
class ApiEndpoints {
  static const String baseUrl =
      'https://medycart.in/new/ec_admin/medycart_apis/';

  // Authentication
  static const String loginApi = '${baseUrl}login_api.php';
  static const String loginDeliveryBoyApi =
      '${baseUrl}delivery_boy_login_api.php';
  static const String registerApi = '${baseUrl}registration_api.php';
  static const String updateProfileApi = '${baseUrl}update_profile_api.php';

  // Main Category
  static const String mainCategoriesApi = '${baseUrl}main_category_api.php';

  // Category
  static const String categoryApi = '${baseUrl}category_api.php';

  // Subcategory
  static const String subcategoryApi = '${baseUrl}sub_category_api.php';

  // Products
  static const String productsApi = '${baseUrl}import_products_api.php';

  // Orders
  static const String orderListApi = '${baseUrl}order_list_api.php';
  static const String orderDetailsApi = '${baseUrl}order_list_api.php';
  static const String orderItemsApi = '${baseUrl}order_items_api.php';
  static const String getOrderStatusApi = '${baseUrl}get_order_status_api.php';

  // Areas
  static const String areasApi = '${baseUrl}areas_api.php';

  // Cart
  static const String addToCartApi = '${baseUrl}add_to_cart_api.php';
  static const String updateCartItemQty = '${baseUrl}update_cart_item_api.php';
  static const String getCartItems = '${baseUrl}get_cart_items_api.php';
  static const String postFinalCheckout = '${baseUrl}checkout_api.php';

  // static const String deleteCartItem = '${baseUrl}cart_incre_decre_api.php'; // If required in future

  // Banners
  static const String sliderApi = '${baseUrl}slider_api.php';

  // Images
  static const String imageBaseUrl =
      'https://medycart.in/new/ec_admin/item_images/';
  static const String bannerImageBaseUrl =
      'https://medycart.in/new/ec_admin/banner_adds/';
  static const String mainCategoryImageBaseUrl =
      'https://medycart.in/new/ec_admin/category_images/';
  static const String categoryImageBaseUrl =
      'https://medycart.in/new/ec_admin/sub_product_images/';
  static const String subcategoryImageBaseUrl =
      'https://medycart.in/new/ec_admin/sub_cat_images/';
}
