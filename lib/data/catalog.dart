// lib/data/catalog.dart
import 'package:jewelry_desktop/models/product_detail.dart';

List<ProductDetail> demoProductDetails() => const [
  ProductDetail(
    id: "p1",
    category: "Necklace Set",
    title: "Kundan Pearl Choker Set",
    subtitle: "Necklace + Earrings • Festive",
    price: 1299,
    mrp: 1999,
    rating: 4.8,
    images: ["images/necklace_1.png", "images/necklace_2.png", "images/necklace_3.png"],
    finishes: ["Gold", "Rose Gold"],
    description: "Photo-ready kundan + pearl choker set with premium finish.",
  ),
  // ...
];
List<ProductDetail> demoSaleProducts() => const [
  ProductDetail(
    id: "s1",
    category: "Earrings",
    title: "Oxidized Jhumka Earrings",
    subtitle: "Lightweight • Daily wear",
    price: 399,
    mrp: 799,
    rating: 4.7,
    images: ["images/earrings.png"],
    finishes: ["Silver"],
    description: "Classic oxidized jhumkas for everyday wear.",
  ),
];
List<ProductDetail> demoProductDetailsNewArrivals() => const [
  ProductDetail(
    id: "na-1",
    category: "Earrings",
    title: "Pearl Kundan Studs",
    subtitle: "Everyday • Lightweight",
    price: 349,
    mrp: 799,
    rating: 4.6,
    images: ["images/earrings.png"],
    finishes: ["Gold", "Silver"],
    description: "Studs that look premium in photos.",
  ),
];
