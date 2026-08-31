const List<Map<String, dynamic>> kMockProductsJson = [
  {
    'id': 'p-001',
    'name': 'iPhone 15 Pro',
    'description':
        'Smartphone haut de gamme avec écran Super Retina XDR 6,1", puce A17 Pro et système photo professionnel. Idéal pour la photo, la vidéo et les performances au quotidien.',
    'price': 1229.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=1200&q=80',
    'category': 'Électronique',
    'rating': 4.8,
  },
  {
    'id': 'p-002',
    'name': 'Samsung Galaxy S24',
    'description':
        'Flagship Android avec écran AMOLED 120 Hz, IA intégrée et autonomie longue durée. Un compagnon fluide pour le travail comme pour le divertissement.',
    'price': 899.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?auto=format&fit=crop&w=1200&q=80',
    'category': 'Électronique',
    'rating': 4.6,
  },
  {
    'id': 'p-003',
    'name': 'MacBook Air M3',
    'description':
        'Ultrabook silencieux et ultra-fin, puce M3, jusqu’à 18 h d’autonomie. Parfait pour la productivité, la création et la mobilité.',
    'price': 1299.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80',
    'category': 'Électronique',
    'rating': 4.9,
  },
  {
    'id': 'p-004',
    'name': 'Casque Sony WH-1000XM5',
    'description':
        'Casque Bluetooth à réduction de bruit active de référence, 30 h d’autonomie et confort premium pour les voyages et le bureau.',
    'price': 379.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=1200&q=80',
    'category': 'Électronique',
    'rating': 4.7,
  },
  {
    'id': 'p-005',
    'name': 'iPad Air',
    'description':
        'Tablette polyvalente avec écran Liquid Retina, puce M2 et compatibilité Apple Pencil. Dessin, prise de notes et streaming dans un format léger.',
    'price': 699.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?auto=format&fit=crop&w=1200&q=80',
    'category': 'Électronique',
    'rating': 4.5,
  },
  {
    'id': 'p-006',
    'name': 'Veste en laine',
    'description':
        'Veste structurée en laine mélangée, coupe droite et finitions soignées. Un essentiel Mode pour la mi-saison, du bureau au week-end.',
    'price': 129.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=1200&q=80',
    'category': 'Mode',
    'rating': 4.3,
  },
  {
    'id': 'p-007',
    'name': 'Baskets Urban Runner',
    'description':
        'Baskets légères à semelle amortie, mesh respirant et style urbain. Confort toute la journée, de la ville au studio.',
    'price': 89.90,
    'imageUrl':
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=1200&q=80',
    'category': 'Mode',
    'rating': 4.4,
  },
  {
    'id': 'p-008',
    'name': 'Montre Classic Steel',
    'description':
        'Montre analogique au boîtier acier, cadran minimaliste et bracelet maille milanaise. Élégance discrète pour toutes les occasions.',
    'price': 249.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=1200&q=80',
    'category': 'Mode',
    'rating': 4.6,
  },
  {
    'id': 'p-009',
    'name': 'Lampe de bureau LED',
    'description':
        'Lampe articulée à éclairage LED réglable, plusieurs températures de blanc. Idéale pour le télétravail et la lecture du soir.',
    'price': 49.90,
    'imageUrl':
        'https://images.unsplash.com/photo-1507473882600-effad4c30482?auto=format&fit=crop&w=1200&q=80',
    'category': 'Maison',
    'rating': 4.2,
  },
  {
    'id': 'p-010',
    'name': 'Cafetière espresso',
    'description':
        'Machine espresso 15 bars, buse vapeur et tasse chauffante. Retrouvez un café de comptoir chaque matin à la maison.',
    'price': 179.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?auto=format&fit=crop&w=1200&q=80',
    'category': 'Maison',
    'rating': 4.5,
  },
  {
    'id': 'p-011',
    'name': 'Aspirateur sans fil',
    'description':
        'Aspirateur balai léger, autonomie 45 min et filtration cyclonique. Nettoyage rapide des sols et des recoins sans contrainte de fil.',
    'price': 229.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1558317374-067fb5f30001?auto=format&fit=crop&w=1200&q=80',
    'category': 'Maison',
    'rating': 4.1,
  },
  {
    'id': 'p-012',
    'name': 'Diffuseur d’huiles',
    'description':
        'Diffuseur ultrasonique silencieux, lumière d’ambiance et arrêt automatique. Créez une atmosphère apaisante dans votre intérieur.',
    'price': 39.90,
    'imageUrl':
        'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?auto=format&fit=crop&w=1200&q=80',
    'category': 'Maison',
    'rating': 4.0,
  },
  {
    'id': 'p-013',
    'name': 'Sac en cuir',
    'description':
        'Sac bandoulière en cuir pleine fleur, compartiments organisés et bandoulière ajustable. Un accessoire durable au quotidien.',
    'price': 159.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=1200&q=80',
    'category': 'Accessoires',
    'rating': 4.4,
  },
  {
    'id': 'p-014',
    'name': 'Lunettes de soleil',
    'description':
        'Monture acétate, verres polarisés UV400 et forme intemporelle. Protection solaire et style pour toutes les saisons.',
    'price': 79.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1511499767150-a48a237ac008?auto=format&fit=crop&w=1200&q=80',
    'category': 'Accessoires',
    'rating': 4.3,
  },
  {
    'id': 'p-015',
    'name': 'Chargeur MagSafe',
    'description':
        'Chargeur magnétique 15 W compatible Qi, câble tressé et alignement automatique. Recharge rapide et rangement facile.',
    'price': 45.00,
    'imageUrl':
        'https://images.unsplash.com/photo-1583394838336-acd977736f90?auto=format&fit=crop&w=1200&q=80',
    'category': 'Accessoires',
    'rating': 4.2,
  },
  {
    'id': 'p-016',
    'name': 'Coque iPhone Premium',
    'description':
        'Coque slim anti-chocs, bords surélevés et finition mate antidérapante. Protège votre smartphone sans en alourdir le design.',
    'price': 29.90,
    'imageUrl':
        'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=1200&q=80',
    'category': 'Accessoires',
    'rating': 4.1,
  },
];
