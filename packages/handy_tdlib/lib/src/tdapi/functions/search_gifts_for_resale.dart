part of '../tdapi.dart';

/// **SearchGiftsForResale** *(searchGiftsForResale)* - TDLib function
///
/// Returns upgraded gifts that can be bought from other owners using sendResoldGift or getGiftOnChainPurchaseTransaction.. If more than one gift identifier is specified, then the rarity of the attributes in giftsForResale.models, giftsForResale.symbols, and giftsForResale.backdrops. is upgradedGiftAttributeRarityPerMille with per_mille == 0 and must not be shown.
///
/// * [giftIds]: Identifiers of the regular gifts that were upgraded to unique gifts; 1-getOption("gift_resale_search_gift_count_max") identifiers.
/// * [query]: Query to search for in names of models, symbols, and backdrops of the gifts; may be empty to return all gifts.
/// * [order]: Order in which the results will be sorted.
/// * [reverseOrder]: Pass true to sort the results in the reverse order.
/// * [forCrafting]: Pass true to get only gifts suitable for crafting; must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true.
/// * [forStars]: Pass true to get gifts that can be bought using Telegram Stars.. If none of for_stars, for_grams, and for_fragment is true, then gifts that can be bought using Telegram Stars or TON Grams are returned, except gifts sold on-chain.. The filter must be shown only if getOption("show_gift_resale_star_filter") is true and must be selected by default if getOption("select_gift_resale_star_filter_by_default") is true.
/// * [forGrams]: Pass true to get gifts that can be bought using TON Grams, including gifts sold on-chain using a fixed-price sale contract if getOption("can_buy_on_chain_fixed_price_gifts") is true.. The filter must be shown only if getOption("show_gift_resale_gram_filter") is true and must be selected by default if getOption("select_gift_resale_gram_filter_by_default") is true.
/// * [forFragment]: Pass true to get gifts sold on-chain on Fragment; may be true only if getOption("can_buy_on_chain_gifts") is true.. Must be false if for_crafting is true or if the gift will be bought for another user or a channel chat.. Must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true.
/// * [attributes]: Attributes used to filter gifts. If multiple attributes of the same type are specified, then all of them are allowed.. If no attributes of a specific type are specified, then all values for this attribute type are allowed.. Model attributes must not be specified if more than one gift identifier is specified.
/// * [offset]: Offset of the first entry to return as received from the previous request with the same order and attributes; use an empty string to get the first chunk of results.
/// * [limit]: The maximum number of gifts to return.
///
/// [GiftsForResale] is returned on completion.
final class SearchGiftsForResale extends TdFunction {
  /// **SearchGiftsForResale** *(searchGiftsForResale)* - TDLib function
  ///
  /// Returns upgraded gifts that can be bought from other owners using sendResoldGift or getGiftOnChainPurchaseTransaction.. If more than one gift identifier is specified, then the rarity of the attributes in giftsForResale.models, giftsForResale.symbols, and giftsForResale.backdrops. is upgradedGiftAttributeRarityPerMille with per_mille == 0 and must not be shown.
  ///
  /// * [giftIds]: Identifiers of the regular gifts that were upgraded to unique gifts; 1-getOption("gift_resale_search_gift_count_max") identifiers.
  /// * [query]: Query to search for in names of models, symbols, and backdrops of the gifts; may be empty to return all gifts.
  /// * [order]: Order in which the results will be sorted.
  /// * [reverseOrder]: Pass true to sort the results in the reverse order.
  /// * [forCrafting]: Pass true to get only gifts suitable for crafting; must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true.
  /// * [forStars]: Pass true to get gifts that can be bought using Telegram Stars.. If none of for_stars, for_grams, and for_fragment is true, then gifts that can be bought using Telegram Stars or TON Grams are returned, except gifts sold on-chain.. The filter must be shown only if getOption("show_gift_resale_star_filter") is true and must be selected by default if getOption("select_gift_resale_star_filter_by_default") is true.
  /// * [forGrams]: Pass true to get gifts that can be bought using TON Grams, including gifts sold on-chain using a fixed-price sale contract if getOption("can_buy_on_chain_fixed_price_gifts") is true.. The filter must be shown only if getOption("show_gift_resale_gram_filter") is true and must be selected by default if getOption("select_gift_resale_gram_filter_by_default") is true.
  /// * [forFragment]: Pass true to get gifts sold on-chain on Fragment; may be true only if getOption("can_buy_on_chain_gifts") is true.. Must be false if for_crafting is true or if the gift will be bought for another user or a channel chat.. Must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true.
  /// * [attributes]: Attributes used to filter gifts. If multiple attributes of the same type are specified, then all of them are allowed.. If no attributes of a specific type are specified, then all values for this attribute type are allowed.. Model attributes must not be specified if more than one gift identifier is specified.
  /// * [offset]: Offset of the first entry to return as received from the previous request with the same order and attributes; use an empty string to get the first chunk of results.
  /// * [limit]: The maximum number of gifts to return.
  ///
  /// [GiftsForResale] is returned on completion.
  const SearchGiftsForResale({
    required this.giftIds,
    required this.query,
    required this.order,
    required this.reverseOrder,
    required this.forCrafting,
    required this.forStars,
    required this.forGrams,
    required this.forFragment,
    required this.attributes,
    required this.offset,
    required this.limit,
  });

  /// Identifiers of the regular gifts that were upgraded to unique gifts; 1-getOption("gift_resale_search_gift_count_max") identifiers
  final List<int> giftIds;

  /// Query to search for in names of models, symbols, and backdrops of the gifts; may be empty to return all gifts
  final String query;

  /// Order in which the results will be sorted
  final GiftForResaleOrder order;

  /// Pass true to sort the results in the reverse order
  final bool reverseOrder;

  /// Pass true to get only gifts suitable for crafting; must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true
  final bool forCrafting;

  /// Pass true to get gifts that can be bought using Telegram Stars.. If none of for_stars, for_grams, and for_fragment is true, then gifts that can be bought using Telegram Stars or TON Grams are returned, except gifts sold on-chain.. The filter must be shown only if getOption("show_gift_resale_star_filter") is true and must be selected by default if getOption("select_gift_resale_star_filter_by_default") is true
  final bool forStars;

  /// Pass true to get gifts that can be bought using TON Grams, including gifts sold on-chain using a fixed-price sale contract if getOption("can_buy_on_chain_fixed_price_gifts") is true.. The filter must be shown only if getOption("show_gift_resale_gram_filter") is true and must be selected by default if getOption("select_gift_resale_gram_filter_by_default") is true
  final bool forGrams;

  /// Pass true to get gifts sold on-chain on Fragment; may be true only if getOption("can_buy_on_chain_gifts") is true.. Must be false if for_crafting is true or if the gift will be bought for another user or a channel chat.. Must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true
  final bool forFragment;

  /// Attributes used to filter gifts. If multiple attributes of the same type are specified, then all of them are allowed.. If no attributes of a specific type are specified, then all values for this attribute type are allowed.. Model attributes must not be specified if more than one gift identifier is specified
  final List<UpgradedGiftAttributeId> attributes;

  /// Offset of the first entry to return as received from the previous request with the same order and attributes; use an empty string to get the first chunk of results
  final String offset;

  /// The maximum number of gifts to return
  final int limit;

  /// Convert model to TDLib JSON format
  @override
  Map<String, dynamic> toJson([dynamic extra]) {
    return {
      "@type": defaultObjectId,
      "gift_ids": giftIds.map((i) => i).toList(),
      "query": query,
      "order": order.toJson(),
      "reverse_order": reverseOrder,
      "for_crafting": forCrafting,
      "for_stars": forStars,
      "for_grams": forGrams,
      "for_fragment": forFragment,
      "attributes": attributes.map((i) => i.toJson()).toList(),
      "offset": offset,
      "limit": limit,
      "@extra": extra,
    };
  }

  /// Copy model with modified properties.
  ///
  /// Properties:
  /// * [gift_ids]: Identifiers of the regular gifts that were upgraded to unique gifts; 1-getOption("gift_resale_search_gift_count_max") identifiers
  /// * [query]: Query to search for in names of models, symbols, and backdrops of the gifts; may be empty to return all gifts
  /// * [order]: Order in which the results will be sorted
  /// * [reverse_order]: Pass true to sort the results in the reverse order
  /// * [for_crafting]: Pass true to get only gifts suitable for crafting; must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true
  /// * [for_stars]: Pass true to get gifts that can be bought using Telegram Stars.. If none of for_stars, for_grams, and for_fragment is true, then gifts that can be bought using Telegram Stars or TON Grams are returned, except gifts sold on-chain.. The filter must be shown only if getOption("show_gift_resale_star_filter") is true and must be selected by default if getOption("select_gift_resale_star_filter_by_default") is true
  /// * [for_grams]: Pass true to get gifts that can be bought using TON Grams, including gifts sold on-chain using a fixed-price sale contract if getOption("can_buy_on_chain_fixed_price_gifts") is true.. The filter must be shown only if getOption("show_gift_resale_gram_filter") is true and must be selected by default if getOption("select_gift_resale_gram_filter_by_default") is true
  /// * [for_fragment]: Pass true to get gifts sold on-chain on Fragment; may be true only if getOption("can_buy_on_chain_gifts") is true.. Must be false if for_crafting is true or if the gift will be bought for another user or a channel chat.. Must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true
  /// * [attributes]: Attributes used to filter gifts. If multiple attributes of the same type are specified, then all of them are allowed.. If no attributes of a specific type are specified, then all values for this attribute type are allowed.. Model attributes must not be specified if more than one gift identifier is specified
  /// * [offset]: Offset of the first entry to return as received from the previous request with the same order and attributes; use an empty string to get the first chunk of results
  /// * [limit]: The maximum number of gifts to return
  SearchGiftsForResale copyWith({
    List<int>? giftIds,
    String? query,
    GiftForResaleOrder? order,
    bool? reverseOrder,
    bool? forCrafting,
    bool? forStars,
    bool? forGrams,
    bool? forFragment,
    List<UpgradedGiftAttributeId>? attributes,
    String? offset,
    int? limit,
  }) =>
      SearchGiftsForResale(
        giftIds: giftIds ?? this.giftIds,
        query: query ?? this.query,
        order: order ?? this.order,
        reverseOrder: reverseOrder ?? this.reverseOrder,
        forCrafting: forCrafting ?? this.forCrafting,
        forStars: forStars ?? this.forStars,
        forGrams: forGrams ?? this.forGrams,
        forFragment: forFragment ?? this.forFragment,
        attributes: attributes ?? this.attributes,
        offset: offset ?? this.offset,
        limit: limit ?? this.limit,
      );

  /// TDLib object type
  static const String defaultObjectId = 'searchGiftsForResale';

  /// Convert model to TDLib JSON format, encoded into String.
  @override
  String toString() => jsonEncode(toJson());

  /// TDLib object type for current class instance
  @override
  String get currentObjectId => defaultObjectId;
}
