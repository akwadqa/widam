import '../../../items/domain/item_details/item_details.dart';
import '../../../items/presentation/mubadara_item/utils/mubadara_item_details_x.dart';
import '../../application/cart_service.dart';
import '../../domain/cart/cart.dart';

extension CartLineAmountsX on ItemDetails {
  /// The price of [quantity] pieces without the slaughter fee, which the API
  /// includes in the line's price, and with the feast options, which it
  /// doesn't.
  double lineTotal(num quantity) =>
      (price.discountedPrice - slaughterFee + (feastCharge ?? 0)) * quantity;
}

extension CartAmountsX on Cart {
  /// The slaughter fees that the API includes in [Cart.total].
  double get slaughterFees => getAllCartItems(cartContent)
      .fold(0, (sum, item) => sum + item.slaughterFee * (item.qtyInCart ?? 0));

  double get productsTotal =>
      total - slaughterFees - (totalFeastCharges ?? 0);
}
