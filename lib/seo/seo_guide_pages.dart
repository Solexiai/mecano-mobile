// -----------------------------------------------------------------------------
// Pages par objet et par ville (Daniel, 11 nov. 2026 : « fais déborder mon
// référencement »), puis petit déménagement, prix et enseignes (16 nov.). Chaque page a un contenu propre (ce qu’on transporte,
// comment le préparer, secteurs voisins) : pas de pages copiées où seul le
// nom change, que Google traite comme des pages satellites.
// Servies par SeoGuideScreen dans l’app et par tool/build_seo_pages.dart pour
// les robots, avec le même texte. Les règles (prix, dépôt, escaliers,
// remboursement) suivent lib/content/faq_content.dart et la page Tarifs.
// Une nouvelle vague de villes : ajouter ici, puis vercel.json et
// web/sitemap.xml (les tests vérifient les trois).
// -----------------------------------------------------------------------------

part of 'seo_pages.dart';

final _guidePrice = SeoSection(
  _l(
      'Le prix exact, avant de réserver',
      'The exact price, before you book',
      'El precio exacto, antes de reservar',
    ),
  _l(
      'Le prix dépend du trajet, du type d’objet et des options. Vous le voyez, taxes et détail inclus, avant de confirmer. Un dépôt de 25 \$ est débité à la réservation et déduit du total ; le solde est débité après la livraison.',
      'The price depends on the route, the type of item and the options. You see it, taxes and breakdown included, before you confirm. A \$25 deposit is charged when you book and deducted from the total; the balance is charged after delivery.',
      'El precio depende del trayecto, del tipo de objeto y de las opciones. Lo ves, con impuestos y desglose, antes de confirmar. Al reservar se cobra un depósito de 25 \$, que se descuenta del total; el saldo se cobra después de la entrega.',
    ),
);

final _guideDriver = SeoSection(
  _l(
      'Un chauffeur vérifié près de chez vous',
      'A verified driver near you',
      'Un conductor verificado cerca de ti',
    ),
  _l(
      'Votre demande est envoyée aux chauffeurs vérifiés près de l’adresse de ramassage. Le chauffeur voit vos photos et confirme que tout entre dans son véhicule avant d’accepter. Si aucun chauffeur n’accepte, votre dépôt est remboursé.',
      'Your request goes to verified drivers near the pickup address. The driver sees your photos and confirms everything fits in their vehicle before accepting. If no driver accepts, your deposit is refunded.',
      'Tu solicitud se envía a los conductores verificados cerca de la dirección de recogida. El conductor ve tus fotos y confirma que todo cabe en su vehículo antes de aceptar. Si ningún conductor acepta, se reembolsa tu depósito.',
    ),
);

final _objectAccess = SeoSection(
  _l(
      'Escaliers et accès',
      'Stairs and access',
      'Escaleras y acceso',
    ),
  _l(
      'Indiquez les étages, les escaliers et les accès difficiles dans votre demande. L’aide au chargement, les escaliers ou un 2e déménageur s’ajoutent au prix seulement si vous les demandez, et vous les voyez avant de confirmer.',
      'Mention floors, stairs and difficult access in your request. Loading help, stairs or a second mover are added to the price only if you ask for them, and you see them before you confirm.',
      'Indica los pisos, las escaleras y los accesos difíciles en tu solicitud. La ayuda con la carga, las escaleras o un segundo mozo se suman al precio solo si los pides, y los ves antes de confirmar.',
    ),
);

final _objectWhatHeading = _l(
      'Ce qu’on transporte',
      'What we move',
      'Lo que transportamos',
    );

final _objectPrepareHeading = _l(
      'Bien le préparer',
      'How to get it ready',
      'Cómo prepararlo',
    );

final _cityAreaHeading = _l(
      'Secteurs desservis',
      'Areas served',
      'Zonas atendidas',
    );

final _cityWhat = _l(
      'Meubles, électroménagers, matelas, téléviseurs, souffleuses et tondeuses, BBQ, matériaux de construction, achats en magasin ou sur Marketplace, petits déménagements de quelques meubles. Prenez une photo : on reconnaît l’objet pour vous.',
      'Furniture, appliances, mattresses, TVs, snow blowers and mowers, BBQs, construction materials, store or Marketplace purchases, small moves of a few pieces of furniture. Snap a photo and we recognize the item for you.',
      'Muebles, electrodomésticos, colchones, televisores, quitanieves y cortacéspedes, parrillas, materiales de construcción, compras en tienda o en Marketplace, mudanzas pequeñas de unos pocos muebles. Toma una foto y reconocemos el objeto por ti.',
    );


// Montréal et ses quartiers (Daniel, 8 déc. 2026) : beaucoup de gens n’ont pas
// d’auto, se déplacent en transport en commun et achètent leurs meubles et
// électroménagers de seconde main sans pouvoir aller les chercher.
final _cityNoCar = SeoSection(
      _l(
        'Pas d’auto ? Un chauffeur va chercher votre achat',
        'No car? A driver picks up your purchase',
        '¿Sin auto? Un conductor recoge tu compra',
      ),
      _l(
        'Vous avez trouvé un meuble ou un électroménager de seconde main à bon prix, mais vous vous déplacez en métro ou en autobus ? Donnez l’adresse du vendeur comme point de ramassage et entendez-vous avec lui sur l’heure : le chauffeur passe prendre l’objet et le livre chez vous. Vous payez le vendeur vous-même ; Movi-K s’occupe du transport, à un prix que vous voyez avant de réserver.',
        'Found a good deal on second-hand furniture or an appliance, but you get around by metro or bus? Give the seller’s address as the pickup point and agree on a time with them: the driver picks up the item and delivers it to your home. You pay the seller yourself; Movi-K handles the transport, at a price you see before you book.',
        '¿Encontraste un mueble o un electrodoméstico de segunda mano a buen precio, pero te mueves en metro o en autobús? Indica la dirección del vendedor como punto de recogida y acuerda la hora con él: el conductor recoge el objeto y lo entrega en tu casa. Tú le pagas al vendedor; Movi-K se encarga del transporte, a un precio que ves antes de reservar.',
      ),
    );


/// Une page par type d’objet : /fr/transport/…, /en/transport/…, /es/transporte/….
final List<SeoPage> seoObjectPages = [

  SeoPage(
    id: 'object_fridge',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/refrigerateur', '/en/transport/refrigerator', '/es/transporte/refrigerador'),
    labels: _l(
      'Réfrigérateur',
      'Refrigerator',
      'Refrigerador',
    ),
    titles: _l(
      'Transport de réfrigérateur avec un chauffeur local | Movi-K',
      'Refrigerator delivery with a local driver | Movi-K',
      'Transporte de refrigerador con un conductor local | Movi-K',
    ),
    descriptions: _l(
      'Un réfrigérateur à déplacer, neuf ou acheté sur Marketplace ? Prenez une photo, voyez le prix exact et un chauffeur avec camion le livre chez vous.',
      'A refrigerator to move, new or bought on Marketplace? Snap a photo, see the exact price and a driver with a truck brings it to your door.',
      '¿Un refrigerador que mover, nuevo o comprado en Marketplace? Toma una foto, ve el precio exacto y un conductor con camioneta lo lleva a tu casa.',
    ),
    headings: _l(
      'Transport de réfrigérateur',
      'Refrigerator delivery',
      'Transporte de refrigerador',
    ),
    intros: _l(
      'Un réfrigérateur ne rentre pas dans une auto et pèse lourd. Un chauffeur de la région vient le chercher au magasin, chez le vendeur ou chez vous, et le dépose à la bonne adresse.',
      'A refrigerator won’t fit in a car and it’s heavy. A local driver picks it up at the store, at the seller’s or at your place, and drops it off at the right address.',
      'Un refrigerador no cabe en un auto y pesa mucho. Un conductor de la zona lo recoge en la tienda, en casa del vendedor o en la tuya, y lo deja en la dirección correcta.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Réfrigérateur standard, côte à côte ou à portes françaises, mini-frigo, frigo de bar ou de garage. Ajoutez la cuisinière, le congélateur ou d’autres objets dans la même demande.',
      'Standard, side-by-side or French-door refrigerators, mini fridges, bar or garage fridges. Add the stove, the freezer or other items to the same request.',
      'Refrigerador estándar, de dos puertas o de puertas francesas, minibar, refrigerador de bar o de garaje. Añade la estufa, el congelador u otros objetos en la misma solicitud.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Videz-le et retirez ou fixez les tablettes et les bacs. Débranchez-le la veille pour qu’il dégivre, épongez l’eau et collez les portes avec un ruban qui ne laisse pas de traces. À l’arrivée, attendez avant de le rebrancher, surtout s’il a voyagé couché : suivez le guide du fabricant.',
      'Empty it and remove or secure the shelves and bins. Unplug it the day before so it defrosts, wipe up the water and tape the doors shut with tape that leaves no marks. On arrival, wait before plugging it back in, especially if it travelled lying down: follow the manufacturer’s guide.',
      'Vacíalo y retira o asegura las bandejas y los cajones. Desconéctalo la víspera para que se descongele, seca el agua y cierra las puertas con cinta que no deje marcas. Al llegar, espera antes de volver a enchufarlo, sobre todo si viajó acostado: sigue la guía del fabricante.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_washer',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/laveuse-secheuse', '/en/transport/washer-dryer', '/es/transporte/lavadora-secadora'),
    labels: _l(
      'Laveuse et sécheuse',
      'Washer and dryer',
      'Lavadora y secadora',
    ),
    titles: _l(
      'Transport de laveuse et sécheuse sans louer de camion | Movi-K',
      'Washer and dryer delivery, no truck rental | Movi-K',
      'Transporte de lavadora y secadora sin alquilar camión | Movi-K',
    ),
    descriptions: _l(
      'Une laveuse ou une sécheuse à faire livrer ? Une photo suffit : vous voyez le prix exact, taxes incluses, et un chauffeur vérifié s’occupe du transport.',
      'A washer or dryer to deliver? One photo is enough: you see the exact price, taxes included, and a verified driver handles the move.',
      '¿Una lavadora o secadora que transportar? Basta una foto: ves el precio exacto, con impuestos, y un conductor verificado se encarga del traslado.',
    ),
    headings: _l(
      'Transport de laveuse et de sécheuse',
      'Washer and dryer delivery',
      'Transporte de lavadora y secadora',
    ),
    intros: _l(
      'Une laveuse neuve à rapporter du magasin, une paire laveuse-sécheuse achetée d’occasion ou un déménagement d’appartement : un chauffeur avec le bon véhicule s’en occupe.',
      'A new washer from the store, a used washer-dryer pair or an apartment move: a driver with the right vehicle takes care of it.',
      'Una lavadora nueva de la tienda, un par lavadora-secadora de segunda mano o una mudanza de apartamento: un conductor con el vehículo adecuado se encarga.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Laveuse à chargement frontal ou par le haut, sécheuse, ensemble superposé, laveuse compacte. Les deux appareils peuvent voyager dans la même demande.',
      'Front-load or top-load washers, dryers, stacked sets, compact washers. Both machines can travel in the same request.',
      'Lavadora de carga frontal o superior, secadora, conjunto apilable, lavadora compacta. Los dos aparatos pueden viajar en la misma solicitud.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Fermez l’eau, débranchez les boyaux et videz l’eau qui reste dans la laveuse. Si vous avez gardé les boulons de transport, remettez-les : ils bloquent le tambour pendant la route. Une sécheuse au gaz doit être débranchée par une personne qualifiée.',
      'Turn off the water, disconnect the hoses and drain the water left in the washer. If you kept the shipping bolts, put them back: they lock the drum on the road. A gas dryer must be disconnected by a qualified person.',
      'Cierra el agua, desconecta las mangueras y vacía el agua que queda en la lavadora. Si guardaste los pernos de transporte, vuelve a ponerlos: bloquean el tambor durante el trayecto. Una secadora a gas debe desconectarla una persona calificada.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_stove',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/cuisiniere-lave-vaisselle', '/en/transport/stove-dishwasher', '/es/transporte/estufa-lavavajillas'),
    labels: _l(
      'Cuisinière et lave-vaisselle',
      'Stove and dishwasher',
      'Estufa y lavavajillas',
    ),
    titles: _l(
      'Transport de cuisinière ou de lave-vaisselle | Movi-K',
      'Stove and dishwasher delivery | Movi-K',
      'Transporte de estufa o lavavajillas | Movi-K',
    ),
    descriptions: _l(
      'Cuisinière, four encastrable ou lave-vaisselle à faire livrer ? Prenez une photo, voyez le prix exact avant de réserver et un chauffeur de la région s’en charge.',
      'A stove, wall oven or dishwasher to deliver? Snap a photo, see the exact price before you book and a local driver takes care of it.',
      '¿Una estufa, un horno empotrado o un lavavajillas que transportar? Toma una foto, ve el precio exacto antes de reservar y un conductor local se encarga.',
    ),
    headings: _l(
      'Transport de cuisinière et de lave-vaisselle',
      'Stove and dishwasher delivery',
      'Transporte de estufa y lavavajillas',
    ),
    intros: _l(
      'Une cuisinière neuve, un lave-vaisselle à remplacer ou des électroménagers de cuisine achetés en lot : un chauffeur vient les chercher et les livre à votre porte.',
      'A new stove, a dishwasher to replace or kitchen appliances bought as a set: a driver picks them up and delivers them to your door.',
      'Una estufa nueva, un lavavajillas que reemplazar o electrodomésticos de cocina comprados en lote: un conductor los recoge y los entrega en tu puerta.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Cuisinière électrique ou au gaz, four encastrable, plaque de cuisson, hotte, lave-vaisselle, four à micro-ondes de comptoir.',
      'Electric or gas stoves, wall ovens, cooktops, range hoods, dishwashers, countertop microwaves.',
      'Estufa eléctrica o a gas, horno empotrado, placa de cocina, campana, lavavajillas, microondas de encimera.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Videz le four et retirez les grilles et le tiroir. Une cuisinière électrique se débranche simplement ; une cuisinière au gaz doit être débranchée par une personne qualifiée. Pour un lave-vaisselle, fermez l’eau, débranchez le boyau et videz l’eau qui reste.',
      'Empty the oven and remove the racks and drawer. An electric stove simply unplugs; a gas stove must be disconnected by a qualified person. For a dishwasher, turn off the water, disconnect the hose and drain the remaining water.',
      'Vacía el horno y retira las rejillas y el cajón. Una estufa eléctrica simplemente se desenchufa; una estufa a gas debe desconectarla una persona calificada. Para un lavavajillas, cierra el agua, desconecta la manguera y vacía el agua que queda.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_freezer',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/congelateur', '/en/transport/freezer', '/es/transporte/congelador'),
    labels: _l(
      'Congélateur',
      'Freezer',
      'Congelador',
    ),
    titles: _l(
      'Transport de congélateur coffre ou vertical | Movi-K',
      'Chest or upright freezer delivery | Movi-K',
      'Transporte de congelador horizontal o vertical | Movi-K',
    ),
    descriptions: _l(
      'Un congélateur coffre ou vertical à déménager ou à aller chercher ? Prenez une photo, voyez le prix exact et réservez un chauffeur avec le bon véhicule.',
      'A chest or upright freezer to move or pick up? Snap a photo, see the exact price and book a driver with the right vehicle.',
      '¿Un congelador horizontal o vertical que mudar o recoger? Toma una foto, ve el precio exacto y reserva un conductor con el vehículo adecuado.',
    ),
    headings: _l(
      'Transport de congélateur',
      'Freezer delivery',
      'Transporte de congelador',
    ),
    intros: _l(
      'Un congélateur pour le sous-sol, le garage ou le chalet est lourd et encombrant. Un chauffeur de la région le transporte pour vous, du magasin ou du vendeur jusqu’à chez vous.',
      'A freezer for the basement, garage or cottage is heavy and bulky. A local driver moves it for you, from the store or the seller to your home.',
      'Un congelador para el sótano, el garaje o la cabaña es pesado y voluminoso. Un conductor de la zona lo transporta por ti, de la tienda o del vendedor hasta tu casa.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Congélateur coffre, congélateur vertical, congélateur de garage, réfrigérateur-congélateur d’appoint.',
      'Chest freezers, upright freezers, garage freezers, backup fridge-freezers.',
      'Congelador horizontal, congelador vertical, congelador de garaje, refrigerador-congelador de apoyo.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Videz-le, débranchez-le la veille et laissez-le dégivrer, puis épongez l’eau. Fixez le couvercle ou les portes avec du ruban. À l’arrivée, attendez avant de le rebrancher et laissez-le refroidir avant de le remplir, selon le guide du fabricant.',
      'Empty it, unplug it the day before and let it defrost, then wipe up the water. Tape the lid or doors shut. On arrival, wait before plugging it back in and let it cool down before filling it, as the manufacturer’s guide says.',
      'Vacíalo, desconéctalo la víspera y deja que se descongele; luego seca el agua. Asegura la tapa o las puertas con cinta. Al llegar, espera antes de volver a enchufarlo y deja que se enfríe antes de llenarlo, según la guía del fabricante.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_sofa',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/divan-sofa', '/en/transport/sofa', '/es/transporte/sofa'),
    labels: _l(
      'Divan et sectionnel',
      'Sofa and sectional',
      'Sofá y seccional',
    ),
    titles: _l(
      'Livraison de divan, sofa ou sectionnel | Movi-K',
      'Sofa and sectional delivery | Movi-K',
      'Entrega de sofá o seccional | Movi-K',
    ),
    descriptions: _l(
      'Un divan, un sofa-lit ou un sectionnel trop gros pour votre auto ? Prenez une photo, voyez le prix exact et un chauffeur vérifié le livre chez vous.',
      'A sofa, sofa bed or sectional too big for your car? Snap a photo, see the exact price and a verified driver delivers it to your home.',
      '¿Un sofá, sofá cama o seccional demasiado grande para tu auto? Toma una foto, ve el precio exacto y un conductor verificado lo lleva a tu casa.',
    ),
    headings: _l(
      'Livraison de divan et de sectionnel',
      'Sofa and sectional delivery',
      'Entrega de sofá y seccional',
    ),
    intros: _l(
      'Le divan parfait trouvé sur Marketplace, un sectionnel que le magasin ne livre pas assez vite ou un sofa à donner à un proche : un chauffeur de la région le transporte pour vous.',
      'The perfect sofa found on Marketplace, a sectional the store can’t deliver soon enough or a couch to give to a relative: a local driver moves it for you.',
      'El sofá perfecto encontrado en Marketplace, un seccional que la tienda no entrega a tiempo o un sofá para regalar a un familiar: un conductor de la zona lo transporta por ti.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Divan, causeuse, sofa-lit, sectionnel en plusieurs morceaux, fauteuil inclinable, futon.',
      'Sofas, loveseats, sofa beds, multi-piece sectionals, recliners, futons.',
      'Sofá, sofá de dos plazas, sofá cama, seccional de varias piezas, sillón reclinable, futón.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Retirez les coussins et les pattes qui se dévissent : un sectionnel voyage mieux en morceaux. Selon le véhicule du chauffeur, la boîte peut être ouverte : s’il pleut ou s’il neige, emballez le divan dans du plastique. Mesurez les portes et les cages d’escalier à l’arrivée.',
      'Remove the cushions and any legs that unscrew: a sectional travels better in pieces. Depending on the driver’s vehicle, the box may be open: if it rains or snows, wrap the sofa in plastic. Measure the doors and stairwells at the destination.',
      'Retira los cojines y las patas que se desatornillan: un seccional viaja mejor en piezas. Según el vehículo del conductor, la caja puede ir abierta: si llueve o nieva, envuelve el sofá en plástico. Mide las puertas y las escaleras en el destino.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_bed',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/lit-matelas', '/en/transport/bed-mattress', '/es/transporte/cama-colchon'),
    labels: _l(
      'Lit et matelas',
      'Bed and mattress',
      'Cama y colchón',
    ),
    titles: _l(
      'Livraison de matelas, lit ou sommier | Movi-K',
      'Mattress, bed and box spring delivery | Movi-K',
      'Entrega de colchón, cama o somier | Movi-K',
    ),
    descriptions: _l(
      'Un matelas, un sommier ou un lit complet à faire livrer, neuf ou usagé ? Prenez une photo, voyez le prix exact et réservez un chauffeur de la région.',
      'A mattress, box spring or full bed to deliver, new or used? Snap a photo, see the exact price and book a local driver.',
      '¿Un colchón, un somier o una cama completa que entregar, nuevos o usados? Toma una foto, ve el precio exacto y reserva un conductor local.',
    ),
    headings: _l(
      'Livraison de lit et de matelas',
      'Bed and mattress delivery',
      'Entrega de cama y colchón',
    ),
    intros: _l(
      'Un matelas roulé dans sa boîte rentre parfois dans l’auto ; un matelas king, un sommier ou une base de lit, rarement. Un chauffeur s’en charge, du magasin ou du vendeur jusqu’à chez vous.',
      'A rolled mattress in its box sometimes fits in a car; a king mattress, a box spring or a bed frame rarely does. A driver takes care of it, from the store or the seller to your home.',
      'Un colchón enrollado en su caja a veces cabe en el auto; un colchón king, un somier o una base de cama, casi nunca. Un conductor se encarga, de la tienda o del vendedor hasta tu casa.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Matelas de toutes tailles, sommier, base de lit, lit superposé, lit de bébé, tête de lit, lit ajustable.',
      'Mattresses of every size, box springs, bed frames, bunk beds, cribs, headboards, adjustable beds.',
      'Colchones de todos los tamaños, somier, base de cama, litera, cuna, cabecero, cama ajustable.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Glissez le matelas dans une housse ou un grand sac de plastique pour le garder propre et au sec. Démontez la base du lit et gardez les vis dans un sac collé au cadre.',
      'Slip the mattress into a cover or a large plastic bag to keep it clean and dry. Take the bed frame apart and keep the screws in a bag taped to the frame.',
      'Mete el colchón en una funda o una bolsa grande de plástico para mantenerlo limpio y seco. Desarma la base de la cama y guarda los tornillos en una bolsa pegada al marco.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_dresser',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/commode-armoire', '/en/transport/dresser-wardrobe', '/es/transporte/comoda-armario'),
    labels: _l(
      'Commode et armoire',
      'Dresser and wardrobe',
      'Cómoda y armario',
    ),
    titles: _l(
      'Transport de commode, armoire ou bibliothèque | Movi-K',
      'Dresser, wardrobe and bookcase delivery | Movi-K',
      'Transporte de cómoda, armario o librero | Movi-K',
    ),
    descriptions: _l(
      'Une commode, une armoire, une bibliothèque ou une table à déplacer ? Prenez une photo, voyez le prix exact et un chauffeur de la région la livre chez vous.',
      'A dresser, wardrobe, bookcase or table to move? Snap a photo, see the exact price and a local driver delivers it to your home.',
      '¿Una cómoda, un armario, un librero o una mesa que mover? Toma una foto, ve el precio exacto y un conductor local la lleva a tu casa.',
    ),
    headings: _l(
      'Transport de commode, d’armoire et de bibliothèque',
      'Dresser, wardrobe and bookcase delivery',
      'Transporte de cómoda, armario y librero',
    ),
    intros: _l(
      'Un meuble en bois massif trouvé sur Marketplace, l’armoire de grand-maman ou la nouvelle bibliothèque du magasin : un chauffeur de la région les transporte pour vous.',
      'Solid wood furniture found on Marketplace, grandma’s wardrobe or the new bookcase from the store: a local driver moves them for you.',
      'Un mueble de madera maciza de Marketplace, el armario de la abuela o el librero nuevo de la tienda: un conductor de la zona los transporta por ti.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Commode, armoire, bibliothèque, buffet, meuble télé, table et chaises, bureau, coiffeuse.',
      'Dressers, wardrobes, bookcases, sideboards, TV stands, tables and chairs, desks, vanities.',
      'Cómoda, armario, librero, aparador, mueble de TV, mesa y sillas, escritorio, tocador.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Videz les tiroirs ou fixez-les avec du ruban ou une pellicule plastique. Retirez les miroirs et le verre et emballez-les à part. Une bibliothèque haute voyage mieux vide et, si possible, démontée.',
      'Empty the drawers or secure them with tape or plastic wrap. Remove mirrors and glass and wrap them separately. A tall bookcase travels better empty and, if possible, taken apart.',
      'Vacía los cajones o asegúralos con cinta o film plástico. Retira los espejos y el vidrio y envuélvelos aparte. Un librero alto viaja mejor vacío y, si es posible, desarmado.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_tv',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/televiseur', '/en/transport/tv', '/es/transporte/televisor'),
    labels: _l(
      'Téléviseur',
      'TV',
      'Televisor',
    ),
    titles: _l(
      'Transport de téléviseur grand écran | Movi-K',
      'Big-screen TV delivery | Movi-K',
      'Transporte de televisor de pantalla grande | Movi-K',
    ),
    descriptions: _l(
      'Un grand téléviseur ou un meuble télé à faire livrer ? Prenez une photo, voyez le prix exact et réservez un chauffeur de la région en quelques minutes.',
      'A big TV or TV stand to deliver? Snap a photo, see the exact price and book a local driver in a few minutes.',
      '¿Un televisor grande o un mueble de TV que entregar? Toma una foto, ve el precio exacto y reserva un conductor local en pocos minutos.',
    ),
    headings: _l(
      'Transport de téléviseur',
      'TV delivery',
      'Transporte de televisor',
    ),
    intros: _l(
      'Un téléviseur de 65 pouces voyage mal sur la banquette arrière. Un chauffeur vient le chercher au magasin ou chez le vendeur et le livre chez vous.',
      'A 65-inch TV doesn’t travel well on the back seat. A driver picks it up at the store or the seller’s and delivers it to your home.',
      'Un televisor de 65 pulgadas no viaja bien en el asiento trasero. Un conductor lo recoge en la tienda o en casa del vendedor y lo entrega en tu casa.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Téléviseur de toutes tailles, meuble télé, barre de son et caisson, écran de projection, moniteur.',
      'TVs of every size, TV stands, sound bars and subwoofers, projector screens, monitors.',
      'Televisores de todos los tamaños, muebles de TV, barras de sonido y subwoofers, pantallas de proyección, monitores.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Utilisez la boîte d’origine si vous l’avez gardée ; sinon, protégez l’écran avec une couverture épaisse. Retirez le pied ou le support mural et gardez les vis avec la télé. Un écran plat voyage debout, jamais à plat sur l’écran.',
      'Use the original box if you kept it; otherwise protect the screen with a thick blanket. Remove the stand or wall mount and keep the screws with the TV. A flat screen travels upright, never lying on its screen.',
      'Usa la caja original si la guardaste; si no, protege la pantalla con una manta gruesa. Retira el pie o el soporte de pared y guarda los tornillos con el televisor. Una pantalla plana viaja de pie, nunca acostada sobre la pantalla.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_yard',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/souffleuse-tondeuse', '/en/transport/snow-blower-lawn-mower', '/es/transporte/quitanieves-cortacesped'),
    labels: _l(
      'Souffleuse et tondeuse',
      'Snow blower and mower',
      'Quitanieves y cortacésped',
    ),
    titles: _l(
      'Transport de souffleuse à neige ou de tondeuse | Movi-K',
      'Snow blower and lawn mower delivery | Movi-K',
      'Transporte de quitanieves o cortacésped | Movi-K',
    ),
    descriptions: _l(
      'Une souffleuse à neige, une tondeuse ou un tracteur à pelouse à aller chercher, à faire réparer ou à vendre ? Une photo, le prix exact et un chauffeur avec camion.',
      'A snow blower, lawn mower or lawn tractor to pick up, take for repair or sell? One photo, the exact price and a driver with a truck.',
      '¿Un quitanieves, un cortacésped o un tractor de césped que recoger, llevar a reparar o vender? Una foto, el precio exacto y un conductor con camioneta.',
    ),
    headings: _l(
      'Transport de souffleuse et de tondeuse',
      'Snow blower and lawn mower delivery',
      'Transporte de quitanieves y cortacésped',
    ),
    intros: _l(
      'Avant la première bordée de neige ou au printemps, une souffleuse ou une tondeuse doit souvent changer d’adresse : un achat, une réparation ou une vente. Un chauffeur avec le bon véhicule s’en occupe.',
      'Before the first snowfall or in spring, a snow blower or mower often has to change places: a purchase, a repair or a sale. A driver with the right vehicle takes care of it.',
      'Antes de la primera nevada o en primavera, un quitanieves o un cortacésped a menudo tiene que cambiar de lugar: una compra, una reparación o una venta. Un conductor con el vehículo adecuado se encarga.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Souffleuse à neige, tondeuse à pousser ou autotractée, tracteur à pelouse, coupe-bordure, génératrice, laveuse à pression.',
      'Snow blowers, push or self-propelled mowers, lawn tractors, trimmers, generators, pressure washers.',
      'Quitanieves, cortacésped de empuje o autopropulsado, tractor de césped, desbrozadora, generador, hidrolavadora.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Videz le réservoir d’essence ou laissez-le presque vide, et fermez bien le bouchon : les bidons d’essence ne voyagent pas avec l’appareil. Précisez dans la demande si l’appareil roule et s’il démarre : le chauffeur prévoit mieux le chargement.',
      'Empty the fuel tank or leave it nearly empty, and close the cap tightly: fuel cans don’t travel with the machine. Say in the request whether the machine rolls and starts: the driver can plan the loading better.',
      'Vacía el tanque de gasolina o déjalo casi vacío, y cierra bien el tapón: los bidones de gasolina no viajan con el aparato. Indica en la solicitud si el aparato rueda y si arranca: así el conductor prepara mejor la carga.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_patio',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/meubles-patio-bbq', '/en/transport/patio-furniture-bbq', '/es/transporte/muebles-patio-parrilla'),
    labels: _l(
      'Patio et BBQ',
      'Patio and BBQ',
      'Patio y parrilla',
    ),
    titles: _l(
      'Transport de BBQ et de meubles de patio | Movi-K',
      'BBQ and patio furniture delivery | Movi-K',
      'Transporte de parrilla y muebles de patio | Movi-K',
    ),
    descriptions: _l(
      'Un BBQ, un ensemble de patio ou des chaises Adirondack à faire livrer ? Prenez une photo, voyez le prix exact et un chauffeur de la région s’en charge.',
      'A BBQ, a patio set or Adirondack chairs to deliver? Snap a photo, see the exact price and a local driver takes care of it.',
      '¿Una parrilla, un juego de patio o sillas Adirondack que entregar? Toma una foto, ve el precio exacto y un conductor local se encarga.',
    ),
    headings: _l(
      'Transport de BBQ et de meubles de patio',
      'BBQ and patio furniture delivery',
      'Transporte de parrilla y muebles de patio',
    ),
    intros: _l(
      'Un BBQ assemblé ne rentre dans aucune auto, et un ensemble de patio non plus. Un chauffeur le transporte du magasin, du vendeur ou du chalet jusqu’à chez vous.',
      'An assembled BBQ won’t fit in any car, and neither will a patio set. A driver moves it from the store, the seller or the cottage to your home.',
      'Una parrilla armada no cabe en ningún auto, y un juego de patio tampoco. Un conductor lo transporta de la tienda, del vendedor o de la cabaña hasta tu casa.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'BBQ au gaz, au charbon ou à granules, ensemble de patio, chaises, parasol, foyer extérieur, remise en kit.',
      'Gas, charcoal or pellet BBQs, patio sets, chairs, umbrellas, outdoor fire pits, shed kits.',
      'Parrillas de gas, carbón o pellets, juegos de patio, sillas, sombrillas, fogatas exteriores, cobertizos en kit.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Pour un BBQ au propane, retirez la bonbonne : les matières dangereuses sont exclues du transport. Videz le bac à graisse et fixez le couvercle. Empilez les chaises et retirez les coussins.',
      'For a propane BBQ, remove the tank: hazardous materials are excluded from transport. Empty the grease tray and secure the lid. Stack the chairs and remove the cushions.',
      'Para una parrilla de propano, retira el tanque: los materiales peligrosos están excluidos del transporte. Vacía la bandeja de grasa y asegura la tapa. Apila las sillas y retira los cojines.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_materials',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/materiaux-construction', '/en/transport/construction-materials', '/es/transporte/materiales-construccion'),
    labels: _l(
      'Matériaux de construction',
      'Construction materials',
      'Materiales de construcción',
    ),
    titles: _l(
      'Livraison de matériaux de construction | Movi-K',
      'Construction materials delivery | Movi-K',
      'Entrega de materiales de construcción | Movi-K',
    ),
    descriptions: _l(
      'Bois, gypse, contreplaqué ou sacs de béton à faire livrer de la quincaillerie au chantier ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Lumber, drywall, plywood or bags of concrete to bring from the hardware store to the job site? Snap a photo, see the exact price and book a driver.',
      '¿Madera, paneles de yeso, contrachapado o sacos de cemento de la ferretería a la obra? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de matériaux de construction',
      'Construction materials delivery',
      'Entrega de materiales de construcción',
    ),
    intros: _l(
      'Pour une rénovation ou un petit chantier, pas besoin de louer un camion pour quelques planches et des sacs de béton : un chauffeur avec camionnette ou remorque vient les chercher pour vous.',
      'For a renovation or a small project, no need to rent a truck for a few boards and bags of concrete: a driver with a pickup or a trailer picks them up for you.',
      'Para una renovación o una obra pequeña, no hace falta alquilar un camión por unas tablas y sacos de cemento: un conductor con camioneta o remolque los recoge por ti.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Bois d’œuvre, panneaux de gypse, contreplaqué, sacs de béton ou de terre, revêtement de plancher, portes et fenêtres, isolant, palettes de matériaux.',
      'Lumber, drywall panels, plywood, bags of concrete or soil, flooring, doors and windows, insulation, pallets of materials.',
      'Madera, paneles de yeso, contrachapado, sacos de cemento o tierra, revestimiento de suelo, puertas y ventanas, aislante, palés de materiales.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Regroupez tout au même endroit, prêt à charger. Indiquez la longueur des pièces les plus longues et le nombre de sacs dans la description : le chauffeur voit vos photos et confirme que tout entre dans son véhicule avant d’accepter.',
      'Gather everything in one spot, ready to load. Give the length of the longest pieces and the number of bags in the description: the driver sees your photos and confirms everything fits in their vehicle before accepting.',
      'Reúne todo en un mismo lugar, listo para cargar. Indica el largo de las piezas más largas y el número de sacos en la descripción: el conductor ve tus fotos y confirma que todo cabe en su vehículo antes de aceptar.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_marketplace',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/achats-marketplace', '/en/transport/marketplace-purchases', '/es/transporte/compras-marketplace'),
    labels: _l(
      'Achats Marketplace',
      'Marketplace purchases',
      'Compras de Marketplace',
    ),
    titles: _l(
      'Livraison d’achats Marketplace et Kijiji | Movi-K',
      'Marketplace and Kijiji purchase delivery | Movi-K',
      'Entrega de compras de Marketplace y Kijiji | Movi-K',
    ),
    descriptions: _l(
      'Un meuble ou un électroménager trouvé sur Marketplace ou Kijiji, mais pas de camion ? Prenez une photo, voyez le prix exact et un chauffeur va le chercher chez le vendeur.',
      'Found furniture or an appliance on Marketplace or Kijiji but have no truck? Snap a photo, see the exact price and a driver picks it up at the seller’s.',
      '¿Encontraste un mueble o un electrodoméstico en Marketplace o Kijiji pero no tienes camioneta? Toma una foto, ve el precio exacto y un conductor lo recoge.',
    ),
    headings: _l(
      'Livraison de vos achats Marketplace',
      'Delivery for your Marketplace purchases',
      'Entrega de tus compras de Marketplace',
    ),
    intros: _l(
      'La bonne affaire est à l’autre bout de la ville et elle ne rentre pas dans votre auto. Un chauffeur de la région va la chercher chez le vendeur et vous la livre.',
      'The great deal is across town and it won’t fit in your car. A local driver picks it up at the seller’s and delivers it to you.',
      'La gran oferta está al otro lado de la ciudad y no cabe en tu auto. Un conductor de la zona la recoge en casa del vendedor y te la entrega.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Meubles, électroménagers, matériaux, équipement de sport ou de jardin achetés sur Facebook Marketplace, Kijiji ou dans une vente de garage.',
      'Furniture, appliances, materials, sports or garden equipment bought on Facebook Marketplace, Kijiji or at a garage sale.',
      'Muebles, electrodomésticos, materiales, equipo deportivo o de jardín comprados en Facebook Marketplace, Kijiji o en una venta de garaje.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Entendez-vous avec le vendeur sur l’heure du ramassage et réglez l’achat directement avec lui : Movi-K s’occupe seulement du transport. Prenez une photo de l’objet ou de l’annonce pour votre demande et donnez l’adresse exacte du vendeur.',
      'Agree on a pickup time with the seller and settle the purchase directly with them: Movi-K only handles the transport. Take a photo of the item or the listing for your request and give the seller’s exact address.',
      'Acuerda con el vendedor la hora de recogida y paga la compra directamente: Movi-K solo se encarga del transporte. Toma una foto del objeto o del anuncio para tu solicitud y da la dirección exacta del vendedor.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_store',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/achats-en-magasin', '/en/transport/store-purchases', '/es/transporte/compras-en-tienda'),
    labels: _l(
      'Achats en magasin',
      'Store purchases',
      'Compras en tienda',
    ),
    titles: _l(
      'Livraison de vos achats en magasin | Movi-K',
      'Delivery for your store purchases | Movi-K',
      'Entrega de tus compras en tienda | Movi-K',
    ),
    descriptions: _l(
      'Votre achat chez IKEA, Costco, Canadian Tire ou à la quincaillerie ne rentre pas dans l’auto ? Prenez une photo, voyez le prix exact et un chauffeur le livre.',
      'Your purchase from IKEA, Costco, Canadian Tire or the hardware store won’t fit in the car? Snap a photo, see the exact price and a driver brings it home.',
      '¿Tu compra en IKEA, Costco, Canadian Tire o la ferretería no cabe en el auto? Toma una foto, ve el precio exacto y un conductor la lleva a tu casa.',
    ),
    headings: _l(
      'Livraison de vos achats en magasin',
      'Delivery for your store purchases',
      'Entrega de tus compras en tienda',
    ),
    intros: _l(
      'À la caisse, c’est trop tard pour se demander si ça rentre dans l’auto. Réservez un chauffeur : il passe au magasin et livre votre achat chez vous.',
      'At the checkout, it’s too late to wonder whether it fits in the car. Book a driver: they stop by the store and deliver your purchase to your home.',
      'En la caja ya es tarde para preguntarse si cabe en el auto. Reserva un conductor: pasa por la tienda y entrega tu compra en tu casa.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Meubles en boîte, électroménagers, matelas, matériaux de quincaillerie, achats en entrepôt-club : grandes surfaces comme IKEA, Costco, Canadian Tire ou Home Depot, magasins de meubles et quincailleries. Movi-K est un service indépendant, non affilié à ces magasins.',
      'Flat-pack furniture, appliances, mattresses, hardware supplies, warehouse-club purchases: big-box stores such as IKEA, Costco, Canadian Tire or Home Depot, furniture stores and hardware stores. Movi-K is an independent service, not affiliated with these stores.',
      'Muebles en caja, electrodomésticos, colchones, materiales de ferretería, compras en tiendas de almacén: grandes superficies como IKEA, Costco, Canadian Tire o Home Depot, tiendas de muebles y ferreterías. Movi-K es un servicio independiente, sin afiliación con estas tiendas.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Payez votre achat et gardez la facture à portée de main. Donnez l’adresse du magasin comme adresse de ramassage et précisez dans la description la porte ou le comptoir de cueillette et le nom au dossier.',
      'Pay for your purchase and keep the receipt handy. Enter the store address as the pickup address and add the pickup door or counter and the name on the order in the description.',
      'Paga tu compra y ten la factura a mano. Indica la dirección de la tienda como dirección de recogida y precisa en la descripción la puerta o el mostrador de entrega y el nombre del pedido.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  // ---------------------------------------------------------------------------
  // Phrases que les gens tapent (Daniel, 16 nov. 2026 : « arrange-moi ça pour
  // que ça fasse une fusée ») : petit déménagement, prix d’une livraison et
  // achats par enseigne. Aucun montant de tarif ici : seul le dépôt de 25 $
  // est un chiffre public. Chaque page d’enseigne dit « non affilié ».
  // ---------------------------------------------------------------------------

  SeoPage(
    id: 'object_small_move',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/petit-demenagement', '/en/transport/small-move', '/es/transporte/mudanza-pequena'),
    labels: _l(
      'Petit déménagement',
      'Small move',
      'Mudanza pequeña',
    ),
    titles: _l(
      'Petit déménagement : quelques meubles, un prix fixe | Movi-K',
      'Small move: a few pieces of furniture, one fixed price | Movi-K',
      'Mudanza pequeña: unos muebles, un precio fijo | Movi-K',
    ),
    descriptions: _l(
      'Un lit, un divan et quelques boîtes à déménager ? Pas de tarif à l’heure ni de minimum d’heures : prenez une photo, voyez le prix exact et un chauffeur avec camion s’en charge.',
      'A bed, a sofa and a few boxes to move? No hourly rate and no minimum hours: snap a photo, see the exact price and a driver with a truck takes care of it.',
      '¿Una cama, un sofá y unas cajas que mudar? Sin tarifa por hora ni mínimo de horas: toma una foto, ve el precio exacto y un conductor con camioneta se encarga.',
    ),
    headings: _l(
      'Petit déménagement, sans louer de camion',
      'Small moves, without renting a truck',
      'Mudanzas pequeñas, sin alquilar un camión',
    ),
    intros: _l(
      'Une chambre à vider, un premier appartement, un proche qui part en résidence : pour quelques meubles et des boîtes, pas besoin d’une équipe de déménageurs ni d’un camion loué pour la journée. Un chauffeur de la région s’occupe du transport.',
      'A room to clear out, a first apartment, a relative moving into a residence: for a few pieces of furniture and some boxes, you don’t need a moving crew or a truck rented for the day. A local driver handles the transport.',
      'Un cuarto que vaciar, un primer apartamento, un familiar que se muda a una residencia: para unos muebles y unas cajas no hace falta un equipo de mudanza ni un camión alquilado por un día. Un conductor de la zona se encarga del transporte.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Le contenu d’une chambre ou d’un petit logement : lit et matelas, divan, commode, table et chaises, électroménagers, téléviseur, boîtes et bacs. Ajoutez tous vos objets dans la même demande : le chauffeur voit vos photos et confirme que tout entre dans son véhicule. Pour une maison complète, une entreprise de déménagement reste le bon choix.',
      'The contents of a bedroom or a small home: bed and mattress, sofa, dresser, table and chairs, appliances, TV, boxes and bins. Add all your items to the same request: the driver sees your photos and confirms everything fits in their vehicle. For a whole house, a moving company is still the right choice.',
      'El contenido de un cuarto o de una vivienda pequeña: cama y colchón, sofá, cómoda, mesa y sillas, electrodomésticos, televisor, cajas y contenedores. Añade todos tus objetos en la misma solicitud: el conductor ve tus fotos y confirma que todo cabe en su vehículo. Para una casa completa, una empresa de mudanzas sigue siendo la mejor opción.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Fermez et identifiez vos boîtes, videz les tiroirs, démontez le lit et la table si vous le pouvez et protégez les matelas avec une housse. Regroupez tout près de la sortie. Besoin de bras ? Demandez l’aide au chargement ou un 2e déménageur dans votre demande.',
      'Close and label your boxes, empty the drawers, take the bed and the table apart if you can and protect mattresses with a cover. Gather everything near the exit. Need extra hands? Ask for loading help or a second mover in your request.',
      'Cierra y rotula tus cajas, vacía los cajones, desarma la cama y la mesa si puedes y protege los colchones con una funda. Agrupa todo cerca de la salida. ¿Necesitas ayuda? Pide ayuda con la carga o un segundo mozo en tu solicitud.',
    )),
      SeoSection(_l(
      'Pas de tarif à l’heure',
      'No hourly rate',
      'Sin tarifa por hora',
    ), _l(
      'Vous ne payez pas à l’heure et il n’y a pas de minimum d’heures : le prix est calculé pour votre trajet et vos objets, et celui que vous acceptez est figé.',
      'You don’t pay by the hour and there is no minimum number of hours: the price is calculated for your route and your items, and the one you accept is locked.',
      'No pagas por hora ni hay un mínimo de horas: el precio se calcula para tu trayecto y tus objetos, y el que aceptas queda fijado.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_price_guide',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/prix-livraison-meuble', '/en/transport/furniture-delivery-cost', '/es/transporte/precio-entrega-muebles'),
    labels: _l(
      'Prix d’une livraison',
      'Delivery cost',
      'Precio de una entrega',
    ),
    titles: _l(
      'Combien coûte la livraison d’un meuble ou d’un frigo ? | Movi-K',
      'How much does furniture or fridge delivery cost? | Movi-K',
      '¿Cuánto cuesta entregar un mueble o un refrigerador? | Movi-K',
    ),
    descriptions: _l(
      'Ce qui fait le prix d’une livraison de meuble ou d’électroménager : trajet, poids, escaliers, aide. Pas de tarif à l’heure : votre prix exact s’affiche avant de réserver.',
      'What makes up the price of a furniture or appliance delivery: route, weight, stairs, help. No hourly rate: your exact price is shown before you book.',
      'Qué determina el precio de una entrega de muebles o electrodomésticos: trayecto, peso, escaleras, ayuda. Sin tarifa por hora: tu precio exacto se muestra antes de reservar.',
    ),
    headings: _l(
      'Combien coûte une livraison de meuble ou d’électroménager ?',
      'How much does furniture or appliance delivery cost?',
      '¿Cuánto cuesta una entrega de muebles o electrodomésticos?',
    ),
    intros: _l(
      'La réponse honnête : ça dépend de votre trajet et de vos objets, et vous n’avez pas à deviner. Avec une photo et vos adresses, vous obtenez votre prix exact, taxes incluses, avant de décider.',
      'The honest answer: it depends on your route and your items, and you don’t have to guess. With a photo and your addresses, you get your exact price, taxes included, before you decide.',
      'La respuesta honesta: depende de tu trayecto y de tus objetos, y no tienes que adivinar. Con una foto y tus direcciones obtienes tu precio exacto, con impuestos, antes de decidir.',
    ),
    sections: [
      SeoSection(_l(
      'Ce qui fait le prix',
      'What makes up the price',
      'Qué determina el precio',
    ), _l(
      'Quatre choses : la distance et la durée du trajet, le type d’objet (un supplément de manutention peut s’ajouter pour un objet lourd comme un réfrigérateur ou un divan), les options que vous demandez (aide au chargement, escaliers, 2e déménageur) et les frais de service avec la TPS et la TVQ, affichés dans le détail.',
      'Four things: the distance and time of the route, the type of item (a handling supplement may apply to a heavy item such as a refrigerator or a sofa), the options you ask for (loading help, stairs, a second mover) and the service fee with GST and QST, shown in the breakdown.',
      'Cuatro cosas: la distancia y la duración del trayecto, el tipo de objeto (puede añadirse un suplemento de manipulación para un objeto pesado como un refrigerador o un sofá), las opciones que pides (ayuda con la carga, escaleras, un segundo mozo) y el cargo de servicio con la TPS y la TVQ, que se muestran en el desglose.',
    )),
      SeoSection(_l(
      'À l’heure ou à prix fixe ?',
      'Hourly or fixed price?',
      '¿Por hora o a precio fijo?',
    ), _l(
      'Bien des transporteurs facturent à l’heure, avec un minimum d’heures et le carburant en plus : on connaît le total une fois le travail fini. Avec Movi-K, le prix est calculé d’avance pour votre trajet et vos objets, et celui que vous acceptez est figé. Par mauvais temps, un supplément peut s’ajouter : il est indiqué avant que vous confirmiez.',
      'Many carriers charge by the hour, with a minimum number of hours plus fuel: you know the total once the job is done. With Movi-K, the price is calculated ahead for your route and your items, and the one you accept is locked. In bad weather, a supplement may be added: it is shown before you confirm.',
      'Muchos transportistas cobran por hora, con un mínimo de horas y el combustible aparte: el total se conoce al terminar el trabajo. Con Movi-K, el precio se calcula por adelantado para tu trayecto y tus objetos, y el que aceptas queda fijado. Con mal tiempo puede añadirse un suplemento: se indica antes de confirmar.',
    )),
      SeoSection(_l(
      'Payer seulement ce qu’il faut',
      'Pay only for what you need',
      'Paga solo lo necesario',
    ), _l(
      'L’aide au chargement, les escaliers et le 2e déménageur ne s’ajoutent au prix que si vous les demandez : choisissez seulement ce dont vous avez besoin. Plusieurs objets ? Mettez-les dans la même demande : un seul chauffeur, un seul trajet.',
      'Loading help, stairs and a second mover are added to the price only if you ask for them: choose only what you need. Several items? Put them in the same request: one driver, one trip.',
      'La ayuda con la carga, las escaleras y un segundo mozo solo se suman al precio si los pides: elige solo lo que necesitas. ¿Varios objetos? Ponlos en la misma solicitud: un solo conductor, un solo trayecto.',
    )),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_ikea',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/livraison-ikea', '/en/transport/ikea-delivery', '/es/transporte/entrega-ikea'),
    labels: _l(
      'Achats IKEA',
      'IKEA purchases',
      'Compras en IKEA',
    ),
    titles: _l(
      'Livraison de vos achats IKEA par un chauffeur local | Movi-K',
      'Delivery for your IKEA purchases by a local driver | Movi-K',
      'Entrega de tus compras de IKEA con un conductor local | Movi-K',
    ),
    descriptions: _l(
      'Vos boîtes IKEA ne rentrent pas dans l’auto ? Un chauffeur indépendant passe au magasin de Montréal, Boucherville ou Québec et les livre chez vous. Prix exact avant de réserver.',
      'Your IKEA boxes won’t fit in the car? An independent driver stops by the Montréal, Boucherville or Québec City store and delivers them to your home. Exact price before you book.',
      '¿Tus cajas de IKEA no caben en el auto? Un conductor independiente pasa por la tienda de Montreal, Boucherville o Quebec y las lleva a tu casa. Precio exacto antes de reservar.',
    ),
    headings: _l(
      'Livraison de vos achats IKEA',
      'Delivery for your IKEA purchases',
      'Entrega de tus compras de IKEA',
    ),
    intros: _l(
      'Une armoire en boîtes de plus de deux mètres, un matelas roulé, une cuisine complète sur un chariot : le stationnement d’IKEA est rempli de gens qui se demandent comment tout ramener. Un chauffeur avec camion le fait pour vous.',
      'A wardrobe in boxes over two metres long, a rolled mattress, a full kitchen on a cart: the IKEA parking lot is full of people wondering how to get it all home. A driver with a truck does it for you.',
      'Un armario en cajas de más de dos metros, un colchón enrollado, una cocina completa en un carrito: el estacionamiento de IKEA está lleno de gente que se pregunta cómo llevarlo todo a casa. Un conductor con camioneta lo hace por ti.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Meubles en boîtes plates, armoires, lits et matelas, divans, bureaux, étagères, cuisines et comptoirs achetés chez IKEA, en magasin ou préparés pour la cueillette. Movi-K est un service indépendant, non affilié à IKEA : nous transportons vos achats ; le montage n’est pas inclus.',
      'Flat-pack furniture, wardrobes, beds and mattresses, sofas, desks, shelving, kitchens and countertops bought at IKEA, in store or prepared for pickup. Movi-K is an independent service, not affiliated with IKEA: we transport your purchases; assembly is not included.',
      'Muebles en caja plana, armarios, camas y colchones, sofás, escritorios, estanterías, cocinas y encimeras comprados en IKEA, en tienda o preparados para recoger. Movi-K es un servicio independiente, sin afiliación con IKEA: transportamos tus compras; el montaje no está incluido.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Payez vos articles et notez votre numéro de commande. Donnez l’adresse du magasin comme adresse de ramassage et précisez si le chauffeur vous rejoint à la sortie des caisses ou au comptoir de cueillette. Comptez les boîtes : un meuble IKEA en compte souvent plusieurs, et le chauffeur doit toutes les voir sur votre photo ou dans votre description.',
      'Pay for your items and note your order number. Enter the store address as the pickup address and say whether the driver meets you past the checkouts or at the pickup counter. Count the boxes: one IKEA piece often comes in several, and the driver needs to see them all in your photo or your description.',
      'Paga tus artículos y anota tu número de pedido. Indica la dirección de la tienda como dirección de recogida y precisa si el conductor te encuentra a la salida de las cajas o en el mostrador de recogida. Cuenta las cajas: un mueble de IKEA suele venir en varias, y el conductor debe verlas todas en tu foto o en tu descripción.',
    )),
      SeoSection(_l(
      'Loin d’un magasin IKEA ?',
      'Far from an IKEA store?',
      '¿Lejos de una tienda IKEA?',
    ), _l(
      'Granby, Sherbrooke, Drummondville ou ailleurs : il n’y a pas de limite de distance. Votre demande est envoyée aux chauffeurs proches du magasin, et le prix du trajet complet s’affiche avant que vous confirmiez.',
      'Granby, Sherbrooke, Drummondville or elsewhere: there is no distance limit. Your request goes to drivers near the store, and the price for the whole trip is shown before you confirm.',
      'Granby, Sherbrooke, Drummondville u otro lugar: no hay límite de distancia. Tu solicitud se envía a los conductores cerca de la tienda, y el precio del trayecto completo se muestra antes de confirmar.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_costco',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/livraison-costco', '/en/transport/costco-delivery', '/es/transporte/entrega-costco'),
    labels: _l(
      'Achats Costco',
      'Costco purchases',
      'Compras en Costco',
    ),
    titles: _l(
      'Livraison de vos gros achats Costco à domicile | Movi-K',
      'Home delivery for your large Costco purchases | Movi-K',
      'Entrega a domicilio de tus compras grandes de Costco | Movi-K',
    ),
    descriptions: _l(
      'Téléviseur, ensemble de patio, matelas ou cabanon acheté chez Costco et trop gros pour l’auto ? Un chauffeur indépendant le prend à l’entrepôt et le livre. Prix exact avant de réserver.',
      'A TV, patio set, mattress or shed bought at Costco that’s too big for the car? An independent driver picks it up at the warehouse and delivers it. Exact price before you book.',
      '¿Un televisor, un juego de patio, un colchón o un cobertizo de Costco que no cabe en el auto? Un conductor independiente lo recoge en el almacén y lo entrega en tu casa.',
    ),
    headings: _l(
      'Livraison de vos achats Costco',
      'Delivery for your Costco purchases',
      'Entrega de tus compras de Costco',
    ),
    intros: _l(
      'On entre chez Costco pour du papier essuie-tout et on ressort avec un téléviseur de 85 pouces ou un ensemble de patio. Si la boîte dépasse du coffre, un chauffeur avec camion la rapporte chez vous.',
      'You walk into Costco for paper towels and walk out with an 85-inch TV or a patio set. If the box sticks out of the trunk, a driver with a truck brings it home for you.',
      'Entras a Costco por toallas de papel y sales con un televisor de 85 pulgadas o un juego de patio. Si la caja no cabe en el maletero, un conductor con camioneta la lleva a tu casa.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Téléviseurs grand format, matelas, meubles, ensembles de patio, BBQ, cabanons et abris en boîte, modules de jeux, pneus, électroménagers et grosses commandes pour un commerce ou un événement. Movi-K est un service indépendant, non affilié à Costco, et ne remplace pas la livraison d’épicerie.',
      'Large TVs, mattresses, furniture, patio sets, BBQs, boxed sheds and shelters, play sets, tires, appliances and big orders for a business or an event. Movi-K is an independent service, not affiliated with Costco, and does not replace grocery delivery.',
      'Televisores grandes, colchones, muebles, juegos de patio, parrillas, cobertizos y toldos en caja, juegos infantiles, neumáticos, electrodomésticos y pedidos grandes para un negocio o un evento. Movi-K es un servicio independiente, sin afiliación con Costco, y no sustituye la entrega de comestibles.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Passez à la caisse avant l’arrivée du chauffeur et gardez votre facture : elle est vérifiée à la sortie de l’entrepôt. Attendez-le avec votre chariot près de la sortie ou dans le stationnement, et indiquez dans la description où vous trouver. Le chauffeur ne magasine pas à votre place : il transporte ce que vous avez déjà payé.',
      'Check out before the driver arrives and keep your receipt: it is checked at the warehouse exit. Wait with your cart near the exit or in the parking lot, and say in the description where to find you. The driver does not shop for you: they transport what you have already paid for.',
      'Paga en la caja antes de que llegue el conductor y conserva tu factura: la revisan a la salida del almacén. Espéralo con tu carrito cerca de la salida o en el estacionamiento, e indica en la descripción dónde encontrarte. El conductor no compra por ti: transporta lo que ya pagaste.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_canadian_tire',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/livraison-canadian-tire', '/en/transport/canadian-tire-delivery', '/es/transporte/entrega-canadian-tire'),
    labels: _l(
      'Achats Canadian Tire',
      'Canadian Tire purchases',
      'Compras en Canadian Tire',
    ),
    titles: _l(
      'Livraison de vos gros achats Canadian Tire | Movi-K',
      'Delivery for your large Canadian Tire purchases | Movi-K',
      'Entrega de tus compras grandes de Canadian Tire | Movi-K',
    ),
    descriptions: _l(
      'Souffleuse, BBQ, cabanon, vélo ou jeu de pneus acheté chez Canadian Tire ? Un chauffeur indépendant avec camion passe au magasin et le livre chez vous. Prix exact avant de réserver.',
      'A snow blower, BBQ, shed, bike or set of tires bought at Canadian Tire? An independent driver with a truck stops by the store and delivers it to your home. Exact price before you book.',
      '¿Un quitanieves, una parrilla, un cobertizo, una bicicleta o neumáticos comprados en Canadian Tire? Un conductor independiente con camioneta pasa por la tienda y los lleva a tu casa.',
    ),
    headings: _l(
      'Livraison de vos achats Canadian Tire',
      'Delivery for your Canadian Tire purchases',
      'Entrega de tus compras de Canadian Tire',
    ),
    intros: _l(
      'La souffleuse en solde, le BBQ déjà monté ou le cabanon en boîte : chez Canadian Tire, les meilleurs achats sont souvent ceux qui n’entrent pas dans une auto. Un chauffeur de la région passe les prendre.',
      'The snow blower on sale, the pre-assembled BBQ or the boxed shed: at Canadian Tire, the best buys are often the ones that won’t fit in a car. A local driver picks them up.',
      'El quitanieves en oferta, la parrilla ya armada o el cobertizo en caja: en Canadian Tire, las mejores compras suelen ser las que no caben en un auto. Un conductor de la zona pasa a recogerlas.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Souffleuses et tondeuses, BBQ, meubles et abris de jardin, cabanons en boîte, vélos, équipement d’entraînement, coffres à outils, pneus et jantes, kayaks. Movi-K est un service indépendant, non affilié à Canadian Tire.',
      'Snow blowers and mowers, BBQs, garden furniture and shelters, boxed sheds, bikes, fitness equipment, tool chests, tires and rims, kayaks. Movi-K is an independent service, not affiliated with Canadian Tire.',
      'Quitanieves y cortacéspedes, parrillas, muebles y toldos de jardín, cobertizos en caja, bicicletas, equipo de ejercicio, cajas de herramientas, neumáticos y llantas, kayaks. Movi-K es un servicio independiente, sin afiliación con Canadian Tire.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Achetez en magasin ou commandez en ligne avec la cueillette, puis réservez votre chauffeur. Donnez l’adresse du magasin et précisez s’il faut passer au service à la clientèle, au comptoir de cueillette ou au centre-jardin. Gardez votre facture ou votre confirmation de commande sous la main pour le ramassage.',
      'Buy in store or order online for pickup, then book your driver. Give the store address and say whether to go to customer service, the pickup counter or the garden centre. Keep your receipt or order confirmation handy for the pickup.',
      'Compra en tienda o pide en línea para recoger, y luego reserva tu conductor. Da la dirección de la tienda y precisa si hay que pasar por servicio al cliente, el mostrador de recogida o el centro de jardín. Ten a mano tu factura o la confirmación del pedido para la recogida.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'object_hardware_store',
    kind: SeoPageKind.object,
    paths: _l('/fr/transport/livraison-quincaillerie', '/en/transport/hardware-store-delivery', '/es/transporte/entrega-ferreteria'),
    labels: _l(
      'Achats en quincaillerie',
      'Hardware store purchases',
      'Compras en ferretería',
    ),
    titles: _l(
      'Livraison Rona, Home Depot, BMR, Canac et Patrick Morin | Movi-K',
      'Rona, Home Depot, BMR, Canac and Patrick Morin delivery | Movi-K',
      'Entrega desde Rona, Home Depot, BMR, Canac y Patrick Morin | Movi-K',
    ),
    descriptions: _l(
      'Bois, gypse, portes, fenêtres ou meuble-lavabo achetés chez Rona, Home Depot, BMR, Canac ou Patrick Morin ? Un chauffeur indépendant avec camion les livre au chantier ou à la maison.',
      'Lumber, drywall, doors, windows or a vanity bought at Rona, Home Depot, BMR, Canac or Patrick Morin? An independent driver with a truck delivers them to your job site or home.',
      '¿Madera, yeso, puertas, ventanas o un mueble de baño comprados en Rona, Home Depot, BMR, Canac o Patrick Morin? Un conductor independiente con camioneta los lleva a tu obra o tu casa.',
    ),
    headings: _l(
      'Livraison de vos achats en quincaillerie',
      'Delivery for your hardware store purchases',
      'Entrega de tus compras en ferretería',
    ),
    intros: _l(
      'Il manque dix feuilles de gypse pour finir le sous-sol et la remorque est chez le beau-frère. Un chauffeur avec pickup ou camion cube passe à la quincaillerie et dépose le tout au chantier.',
      'You’re ten sheets of drywall short of finishing the basement and the trailer is at your brother-in-law’s. A driver with a pickup or box truck stops at the hardware store and drops everything at the job site.',
      'Faltan diez planchas de yeso para terminar el sótano y el remolque está en casa de tu cuñado. Un conductor con camioneta o camión caja pasa por la ferretería y deja todo en la obra.',
    ),
    sections: [
      SeoSection(_objectWhatHeading, _l(
      'Bois de charpente, contreplaqué, gypse, isolant, portes et fenêtres, meubles-lavabos, bains et douches, planchers en boîte, sacs de béton, outils et électroménagers. Rona, Home Depot, BMR, Canac, Patrick Morin ou votre quincaillerie de quartier : Movi-K est un service indépendant, non affilié à ces magasins.',
      'Framing lumber, plywood, drywall, insulation, doors and windows, vanities, tubs and showers, boxed flooring, bags of concrete, tools and appliances. Rona, Home Depot, BMR, Canac, Patrick Morin or your neighbourhood hardware store: Movi-K is an independent service, not affiliated with these stores.',
      'Madera de construcción, contrachapado, yeso, aislante, puertas y ventanas, muebles de baño, bañeras y duchas, pisos en caja, sacos de hormigón, herramientas y electrodomésticos. Rona, Home Depot, BMR, Canac, Patrick Morin o tu ferretería de barrio: Movi-K es un servicio independiente, sin afiliación con estas tiendas.',
    )),
      SeoSection(_objectPrepareHeading, _l(
      'Faites préparer votre commande au comptoir des entrepreneurs ou à la cour à bois et notez son numéro. Indiquez les longueurs les plus longues et le nombre de feuilles ou de sacs dans votre description : le chauffeur vérifie que la charge convient à son véhicule. Prévoyez quelqu’un sur place pour recevoir les matériaux.',
      'Have your order prepared at the contractor desk or the lumber yard and note its number. Give the longest lengths and the number of sheets or bags in your description: the driver checks that the load suits their vehicle. Have someone on site to receive the materials.',
      'Pide que preparen tu pedido en el mostrador de contratistas o en el patio de madera y anota su número. Indica los largos máximos y la cantidad de planchas o sacos en tu descripción: el conductor verifica que la carga sea adecuada para su vehículo. Asegúrate de que haya alguien en el lugar para recibir los materiales.',
    )),
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

];


/// Une page par ville, par vagues : /fr/villes/…, /en/cities/…, /es/ciudades/….
final List<SeoPage> seoCityPages = [

  SeoPage(
    id: 'city_bromont',
    kind: SeoPageKind.city,
    city: 'Bromont',
    paths: _l('/fr/villes/bromont', '/en/cities/bromont', '/es/ciudades/bromont'),
    labels: _l(
      'Bromont',
      'Bromont',
      'Bromont',
    ),
    titles: _l(
      'Livraison et transport de meubles à Bromont | Movi-K',
      'Furniture delivery in Bromont | Movi-K',
      'Entrega de muebles en Bromont | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Bromont et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Bromont? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Bromont o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Bromont',
      'Furniture and appliance delivery in Bromont',
      'Entrega de muebles y electrodomésticos en Bromont',
    ),
    intros: _l(
      'Entre la montagne et le parc scientifique, Bromont déménage souvent : un divan pour le condo, une laveuse pour le chalet ou un achat fait à Granby, un chauffeur de la région s’en occupe.',
      'Between the mountain and the science park, Bromont moves a lot: a sofa for the condo, a washer for the chalet or something bought in Granby, a local driver takes care of it.',
      'Entre la montaña y el parque científico, en Bromont siempre hay algo que mover: un sofá para el condominio, una lavadora para la cabaña o una compra hecha en Granby; un conductor de la zona se encarga.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Bromont, Granby, Shefford, Brigham, Cowansville, Lac-Brome et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Bromont, Granby, Shefford, Brigham, Cowansville, Lac-Brome and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Bromont, Granby, Shefford, Brigham, Cowansville, Lac-Brome y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Bromont',
      'What we deliver in Bromont',
      'Lo que entregamos en Bromont',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_cowansville',
    kind: SeoPageKind.city,
    city: 'Cowansville',
    paths: _l('/fr/villes/cowansville', '/en/cities/cowansville', '/es/ciudades/cowansville'),
    labels: _l(
      'Cowansville',
      'Cowansville',
      'Cowansville',
    ),
    titles: _l(
      'Livraison et transport de meubles à Cowansville | Movi-K',
      'Furniture delivery in Cowansville | Movi-K',
      'Entrega de muebles en Cowansville | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Cowansville et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Cowansville? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Cowansville o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Cowansville',
      'Furniture and appliance delivery in Cowansville',
      'Entrega de muebles y electrodomésticos en Cowansville',
    ),
    intros: _l(
      'À Cowansville et partout dans Brome-Missisquoi, un réfrigérateur, un lit ou des matériaux pour la rénovation se rendent chez vous sans camion à louer.',
      'In Cowansville and throughout Brome-Missisquoi, a refrigerator, a bed or renovation materials get to your home without renting a truck.',
      'En Cowansville y en todo Brome-Missisquoi, un refrigerador, una cama o materiales de renovación llegan a tu casa sin alquilar un camión.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Cowansville, Bromont, Brigham, Dunham, Sutton, Lac-Brome, Farnham et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Cowansville, Bromont, Brigham, Dunham, Sutton, Lac-Brome, Farnham and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Cowansville, Bromont, Brigham, Dunham, Sutton, Lac-Brome, Farnham y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Cowansville',
      'What we deliver in Cowansville',
      'Lo que entregamos en Cowansville',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_waterloo',
    kind: SeoPageKind.city,
    city: 'Waterloo',
    paths: _l('/fr/villes/waterloo', '/en/cities/waterloo', '/es/ciudades/waterloo'),
    labels: _l(
      'Waterloo',
      'Waterloo',
      'Waterloo',
    ),
    titles: _l(
      'Livraison et transport de meubles à Waterloo | Movi-K',
      'Furniture delivery in Waterloo | Movi-K',
      'Entrega de muebles en Waterloo | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Waterloo et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Waterloo? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Waterloo o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Waterloo',
      'Furniture and appliance delivery in Waterloo',
      'Entrega de muebles y electrodomésticos en Waterloo',
    ),
    intros: _l(
      'Au bord de son lac, entre Granby et les Cantons-de-l’Est, Waterloo se fait livrer meubles, électroménagers et achats Marketplace sans emprunter de camion.',
      'On the shore of its lake, between Granby and the Eastern Townships, Waterloo gets furniture, appliances and Marketplace purchases delivered without borrowing a truck.',
      'A orillas de su lago, entre Granby y los Cantones del Este, Waterloo recibe muebles, electrodomésticos y compras de Marketplace sin pedir prestado un camión.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Waterloo, Shefford, Granby, Warden, Saint-Joachim-de-Shefford et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Waterloo, Shefford, Granby, Warden, Saint-Joachim-de-Shefford and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Waterloo, Shefford, Granby, Warden, Saint-Joachim-de-Shefford y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Waterloo',
      'What we deliver in Waterloo',
      'Lo que entregamos en Waterloo',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_saint_hyacinthe',
    kind: SeoPageKind.city,
    city: 'Saint-Hyacinthe',
    paths: _l('/fr/villes/saint-hyacinthe', '/en/cities/saint-hyacinthe', '/es/ciudades/saint-hyacinthe'),
    labels: _l(
      'Saint-Hyacinthe',
      'Saint-Hyacinthe',
      'Saint-Hyacinthe',
    ),
    titles: _l(
      'Livraison et transport de meubles à Saint-Hyacinthe | Movi-K',
      'Furniture delivery in Saint-Hyacinthe | Movi-K',
      'Entrega de muebles en Saint-Hyacinthe | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Saint-Hyacinthe et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Saint-Hyacinthe? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Saint-Hyacinthe o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Saint-Hyacinthe',
      'Furniture and appliance delivery in Saint-Hyacinthe',
      'Entrega de muebles y electrodomésticos en Saint-Hyacinthe',
    ),
    intros: _l(
      'À Saint-Hyacinthe, la technopole agroalimentaire, un électroménager acheté en ville ou un meuble trouvé sur Marketplace arrive chez vous avec un chauffeur de la région.',
      'In Saint-Hyacinthe, the agri-food technopole, an appliance bought in town or furniture found on Marketplace reaches your home with a local driver.',
      'En Saint-Hyacinthe, la tecnópolis agroalimentaria, un electrodoméstico comprado en la ciudad o un mueble de Marketplace llega a tu casa con un conductor de la zona.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Saint-Hyacinthe, Saint-Dominique, Saint-Pie, Sainte-Madeleine, Saint-Damase, Saint-Simon et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Saint-Hyacinthe, Saint-Dominique, Saint-Pie, Sainte-Madeleine, Saint-Damase, Saint-Simon and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Saint-Hyacinthe, Saint-Dominique, Saint-Pie, Sainte-Madeleine, Saint-Damase, Saint-Simon y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Saint-Hyacinthe',
      'What we deliver in Saint-Hyacinthe',
      'Lo que entregamos en Saint-Hyacinthe',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_saint_jean_sur_richelieu',
    kind: SeoPageKind.city,
    city: 'Saint-Jean-sur-Richelieu',
    paths: _l('/fr/villes/saint-jean-sur-richelieu', '/en/cities/saint-jean-sur-richelieu', '/es/ciudades/saint-jean-sur-richelieu'),
    labels: _l(
      'Saint-Jean-sur-Richelieu',
      'Saint-Jean-sur-Richelieu',
      'Saint-Jean-sur-Richelieu',
    ),
    titles: _l(
      'Livraison et transport de meubles à Saint-Jean-sur-Richelieu | Movi-K',
      'Furniture delivery in Saint-Jean-sur-Richelieu | Movi-K',
      'Entrega de muebles en Saint-Jean-sur-Richelieu | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Saint-Jean-sur-Richelieu et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Saint-Jean-sur-Richelieu? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Saint-Jean-sur-Richelieu o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Saint-Jean-sur-Richelieu',
      'Furniture and appliance delivery in Saint-Jean-sur-Richelieu',
      'Entrega de muebles y electrodomésticos en Saint-Jean-sur-Richelieu',
    ),
    intros: _l(
      'Le long du Richelieu, de Saint-Jean à Iberville : un divan, une laveuse ou des boîtes à déplacer se réservent en quelques minutes, sans louer de camion.',
      'Along the Richelieu, from Saint-Jean to Iberville: a sofa, a washer or boxes to move can be booked in a few minutes, without renting a truck.',
      'A lo largo del Richelieu, de Saint-Jean a Iberville: un sofá, una lavadora o cajas que mover se reservan en pocos minutos, sin alquilar un camión.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Saint-Jean-sur-Richelieu, Iberville, Chambly, Carignan, Mont-Saint-Grégoire, Saint-Alexandre et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Saint-Jean-sur-Richelieu, Iberville, Chambly, Carignan, Mont-Saint-Grégoire, Saint-Alexandre and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Saint-Jean-sur-Richelieu, Iberville, Chambly, Carignan, Mont-Saint-Grégoire, Saint-Alexandre y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Saint-Jean-sur-Richelieu',
      'What we deliver in Saint-Jean-sur-Richelieu',
      'Lo que entregamos en Saint-Jean-sur-Richelieu',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_sherbrooke',
    kind: SeoPageKind.city,
    city: 'Sherbrooke',
    paths: _l('/fr/villes/sherbrooke', '/en/cities/sherbrooke', '/es/ciudades/sherbrooke'),
    labels: _l(
      'Sherbrooke',
      'Sherbrooke',
      'Sherbrooke',
    ),
    titles: _l(
      'Livraison et transport de meubles à Sherbrooke | Movi-K',
      'Furniture delivery in Sherbrooke | Movi-K',
      'Entrega de muebles en Sherbrooke | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Sherbrooke et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Sherbrooke? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Sherbrooke o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Sherbrooke',
      'Furniture and appliance delivery in Sherbrooke',
      'Entrega de muebles y electrodomésticos en Sherbrooke',
    ),
    intros: _l(
      'Capitale de l’Estrie et ville étudiante : un frigo pour l’appartement, un lit pour la rentrée ou un divan acheté sur Marketplace, autour du 1er juillet comme le reste de l’année.',
      'Capital of the Eastern Townships and a student city: a fridge for the apartment, a bed for the new school year or a sofa bought on Marketplace, around July 1st and all year long.',
      'Capital de la Estrie y ciudad universitaria: un refrigerador para el apartamento, una cama para el inicio de clases o un sofá de Marketplace, alrededor del 1 de julio y todo el año.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Sherbrooke, Fleurimont, Lennoxville, Rock Forest, Magog, Ascot Corner, Compton et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Sherbrooke, Fleurimont, Lennoxville, Rock Forest, Magog, Ascot Corner, Compton and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Sherbrooke, Fleurimont, Lennoxville, Rock Forest, Magog, Ascot Corner, Compton y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Sherbrooke',
      'What we deliver in Sherbrooke',
      'Lo que entregamos en Sherbrooke',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_magog',
    kind: SeoPageKind.city,
    city: 'Magog',
    paths: _l('/fr/villes/magog', '/en/cities/magog', '/es/ciudades/magog'),
    labels: _l(
      'Magog',
      'Magog',
      'Magog',
    ),
    titles: _l(
      'Livraison et transport de meubles à Magog | Movi-K',
      'Furniture delivery in Magog | Movi-K',
      'Entrega de muebles en Magog | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Magog et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Magog? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Magog o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Magog',
      'Furniture and appliance delivery in Magog',
      'Entrega de muebles y electrodomésticos en Magog',
    ),
    intros: _l(
      'Entre le lac Memphrémagog et le mont Orford : faites livrer les meubles du chalet, les électroménagers ou les meubles de patio sans vous casser le dos.',
      'Between Lake Memphremagog and Mount Orford: get cottage furniture, appliances or patio furniture delivered without breaking your back.',
      'Entre el lago Memphrémagog y el monte Orford: haz entregar los muebles de la cabaña, los electrodomésticos o los muebles de patio sin romperte la espalda.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Magog, Orford, Austin, Eastman, Sainte-Catherine-de-Hatley, Sherbrooke et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Magog, Orford, Austin, Eastman, Sainte-Catherine-de-Hatley, Sherbrooke and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Magog, Orford, Austin, Eastman, Sainte-Catherine-de-Hatley, Sherbrooke y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Magog',
      'What we deliver in Magog',
      'Lo que entregamos en Magog',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_drummondville',
    kind: SeoPageKind.city,
    city: 'Drummondville',
    paths: _l('/fr/villes/drummondville', '/en/cities/drummondville', '/es/ciudades/drummondville'),
    labels: _l(
      'Drummondville',
      'Drummondville',
      'Drummondville',
    ),
    titles: _l(
      'Livraison et transport de meubles à Drummondville | Movi-K',
      'Furniture delivery in Drummondville | Movi-K',
      'Entrega de muebles en Drummondville | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Drummondville et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Drummondville? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Drummondville o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Drummondville',
      'Furniture and appliance delivery in Drummondville',
      'Entrega de muebles y electrodomésticos en Drummondville',
    ),
    intros: _l(
      'Au Centre-du-Québec, à mi-chemin entre Montréal et Québec : un réfrigérateur, une commode ou des matériaux arrivent chez vous avec un chauffeur de la région.',
      'In Centre-du-Québec, halfway between Montreal and Quebec City: a refrigerator, a dresser or materials reach your home with a local driver.',
      'En Centre-du-Québec, a medio camino entre Montreal y Quebec: un refrigerador, una cómoda o materiales llegan a tu casa con un conductor de la zona.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Drummondville, Saint-Cyrille-de-Wendover, Saint-Germain-de-Grantham, Wickham, Saint-Lucien et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Drummondville, Saint-Cyrille-de-Wendover, Saint-Germain-de-Grantham, Wickham, Saint-Lucien and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Drummondville, Saint-Cyrille-de-Wendover, Saint-Germain-de-Grantham, Wickham, Saint-Lucien y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Drummondville',
      'What we deliver in Drummondville',
      'Lo que entregamos en Drummondville',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_longueuil',
    kind: SeoPageKind.city,
    city: 'Longueuil',
    paths: _l('/fr/villes/longueuil', '/en/cities/longueuil', '/es/ciudades/longueuil'),
    labels: _l(
      'Longueuil',
      'Longueuil',
      'Longueuil',
    ),
    titles: _l(
      'Livraison et transport de meubles à Longueuil | Movi-K',
      'Furniture delivery in Longueuil | Movi-K',
      'Entrega de muebles en Longueuil | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Longueuil et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Longueuil? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Longueuil o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Longueuil',
      'Furniture and appliance delivery in Longueuil',
      'Entrega de muebles y electrodomésticos en Longueuil',
    ),
    intros: _l(
      'Sur la Rive-Sud, du Vieux-Longueuil à Saint-Hubert : un achat en grande surface ou un meuble de Marketplace est livré sans louer de camion.',
      'On the South Shore, from Old Longueuil to Saint-Hubert: a big-box store purchase or a Marketplace find is delivered without renting a truck.',
      'En la Rive-Sud, del Viejo Longueuil a Saint-Hubert: una compra en una gran tienda o un mueble de Marketplace se entrega sin alquilar un camión.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Longueuil, Vieux-Longueuil, Saint-Hubert, Greenfield Park, Boucherville, Saint-Lambert et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Longueuil, Vieux-Longueuil, Saint-Hubert, Greenfield Park, Boucherville, Saint-Lambert and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Longueuil, Vieux-Longueuil, Saint-Hubert, Greenfield Park, Boucherville, Saint-Lambert y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Longueuil',
      'What we deliver in Longueuil',
      'Lo que entregamos en Longueuil',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_brossard',
    kind: SeoPageKind.city,
    city: 'Brossard',
    paths: _l('/fr/villes/brossard', '/en/cities/brossard', '/es/ciudades/brossard'),
    labels: _l(
      'Brossard',
      'Brossard',
      'Brossard',
    ),
    titles: _l(
      'Livraison et transport de meubles à Brossard | Movi-K',
      'Furniture delivery in Brossard | Movi-K',
      'Entrega de muebles en Brossard | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Brossard et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Brossard? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Brossard o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Brossard',
      'Furniture and appliance delivery in Brossard',
      'Entrega de muebles y electrodomésticos en Brossard',
    ),
    intros: _l(
      'Brossard et ses grands magasins : ce qui ne rentre pas dans l’auto au Quartier DIX30 ou ailleurs se rend chez vous avec un chauffeur de la région.',
      'Brossard and its big stores: whatever won’t fit in the car at Quartier DIX30 or elsewhere gets to your home with a local driver.',
      'Brossard y sus grandes tiendas: lo que no cabe en el auto en el Quartier DIX30 o en otro lugar llega a tu casa con un conductor de la zona.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Brossard, Saint-Lambert, La Prairie, Candiac, Longueuil, Carignan et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Brossard, Saint-Lambert, La Prairie, Candiac, Longueuil, Carignan and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Brossard, Saint-Lambert, La Prairie, Candiac, Longueuil, Carignan y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Brossard',
      'What we deliver in Brossard',
      'Lo que entregamos en Brossard',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_montreal',
    kind: SeoPageKind.city,
    city: 'Montréal',
    paths: _l('/fr/villes/montreal', '/en/cities/montreal', '/es/ciudades/montreal'),
    labels: _l(
      'Montréal',
      'Montreal',
      'Montreal',
    ),
    titles: _l(
      'Livraison et transport de meubles à Montréal | Movi-K',
      'Furniture delivery in Montreal | Movi-K',
      'Entrega de muebles en Montreal | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Montréal et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Montreal? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Montreal o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Montréal',
      'Furniture and appliance delivery in Montreal',
      'Entrega de muebles y electrodomésticos en Montreal',
    ),
    intros: _l(
      'Montréal sans auto : le divan, le frigo ou la laveuse de seconde main trouvés sur Marketplace ou Kijiji se rendent chez vous, même si vous vous déplacez en métro, en autobus ou à vélo.',
      'Montréal without a car: the second-hand sofa, fridge or washer you found on Marketplace or Kijiji gets to your home, even if you get around by metro, bus or bike.',
      'Montreal sin auto: el sofá, el refrigerador o la lavadora de segunda mano que encontraste en Marketplace o Kijiji llegan a tu casa, aunque te muevas en metro, autobús o bicicleta.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Montréal, Plateau-Mont-Royal, Rosemont, Hochelaga-Maisonneuve, Villeray, Verdun, Ahuntsic, Saint-Laurent et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Montreal, Plateau-Mont-Royal, Rosemont, Hochelaga-Maisonneuve, Villeray, Verdun, Ahuntsic, Saint-Laurent and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Montreal, Plateau-Mont-Royal, Rosemont, Hochelaga-Maisonneuve, Villeray, Verdun, Ahuntsic, Saint-Laurent y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Montréal',
      'What we deliver in Montreal',
      'Lo que entregamos en Montreal',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_laval',
    kind: SeoPageKind.city,
    city: 'Laval',
    paths: _l('/fr/villes/laval', '/en/cities/laval', '/es/ciudades/laval'),
    labels: _l(
      'Laval',
      'Laval',
      'Laval',
    ),
    titles: _l(
      'Livraison et transport de meubles à Laval | Movi-K',
      'Furniture delivery in Laval | Movi-K',
      'Entrega de muebles en Laval | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Laval et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Laval? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Laval o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Laval',
      'Furniture and appliance delivery in Laval',
      'Entrega de muebles y electrodomésticos en Laval',
    ),
    intros: _l(
      'De Chomedey à Sainte-Rose : un électroménager neuf, un lit ou un meuble usagé est livré chez vous par un chauffeur de la région.',
      'From Chomedey to Sainte-Rose: a new appliance, a bed or a used piece of furniture is delivered to your home by a local driver.',
      'De Chomedey a Sainte-Rose: un electrodoméstico nuevo, una cama o un mueble usado se entrega en tu casa con un conductor de la zona.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Laval, Chomedey, Sainte-Rose, Vimont, Fabreville, Laval-des-Rapides, Auteuil et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Laval, Chomedey, Sainte-Rose, Vimont, Fabreville, Laval-des-Rapides, Auteuil and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Laval, Chomedey, Sainte-Rose, Vimont, Fabreville, Laval-des-Rapides, Auteuil y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Laval',
      'What we deliver in Laval',
      'Lo que entregamos en Laval',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_quebec',
    kind: SeoPageKind.city,
    city: 'Québec',
    paths: _l('/fr/villes/quebec', '/en/cities/quebec', '/es/ciudades/quebec'),
    labels: _l(
      'Québec',
      'Quebec City',
      'Quebec',
    ),
    titles: _l(
      'Livraison et transport de meubles à Québec | Movi-K',
      'Furniture delivery in Quebec City | Movi-K',
      'Entrega de muebles en Quebec | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Québec et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Quebec City? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Quebec o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Québec',
      'Furniture and appliance delivery in Quebec City',
      'Entrega de muebles y electrodomésticos en Quebec',
    ),
    intros: _l(
      'De Sainte-Foy à Charlesbourg en passant par Limoilou : un réfrigérateur, un divan ou des boîtes se déplacent sans camion à louer.',
      'From Sainte-Foy to Charlesbourg by way of Limoilou: a refrigerator, a sofa or boxes move without a rental truck.',
      'De Sainte-Foy a Charlesbourg pasando por Limoilou: un refrigerador, un sofá o cajas se mueven sin alquilar un camión.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Québec, Sainte-Foy, Charlesbourg, Beauport, Limoilou, L’Ancienne-Lorette, Lévis et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Quebec City, Sainte-Foy, Charlesbourg, Beauport, Limoilou, L’Ancienne-Lorette, Lévis and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Quebec, Sainte-Foy, Charlesbourg, Beauport, Limoilou, L’Ancienne-Lorette, Lévis y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Québec',
      'What we deliver in Quebec City',
      'Lo que entregamos en Quebec',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  // --- Vague 2 (8 déc. 2026) : Rive-Sud, Rive-Nord et autres régions. Les pages
  // de villes sont celles que ChatGPT propose déjà (Analytics, 7-8 déc.). ---
  SeoPage(
    id: 'city_la_prairie',
    kind: SeoPageKind.city,
    city: 'La Prairie',
    paths: _l('/fr/villes/la-prairie', '/en/cities/la-prairie', '/es/ciudades/la-prairie'),
    labels: _l(
      'La Prairie',
      'La Prairie',
      'La Prairie',
    ),
    titles: _l(
      'Livraison et transport de meubles à La Prairie | Movi-K',
      'Furniture delivery in La Prairie | Movi-K',
      'Entrega de muebles en La Prairie | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à La Prairie et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around La Prairie? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en La Prairie o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à La Prairie',
      'Furniture and appliance delivery in La Prairie',
      'Entrega de muebles y electrodomésticos en La Prairie',
    ),
    intros: _l(
      'La Prairie, entre le fleuve et l’autoroute 30 : un divan trouvé sur Marketplace ou un électroménager acheté à Brossard se rend chez vous avec un chauffeur de la Rive-Sud.',
      'La Prairie, between the river and Highway 30: a sofa found on Marketplace or an appliance bought in Brossard gets to your home with a South Shore driver.',
      'La Prairie, entre el río y la autopista 30: un sofá encontrado en Marketplace o un electrodoméstico comprado en Brossard llega a tu casa con un conductor de la Rive-Sud.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'La Prairie, Saint-Philippe, Brossard, Candiac, Saint-Constant, Delson et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'La Prairie, Saint-Philippe, Brossard, Candiac, Saint-Constant, Delson and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'La Prairie, Saint-Philippe, Brossard, Candiac, Saint-Constant, Delson y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à La Prairie',
      'What we deliver in La Prairie',
      'Lo que entregamos en La Prairie',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_boucherville',
    kind: SeoPageKind.city,
    city: 'Boucherville',
    paths: _l('/fr/villes/boucherville', '/en/cities/boucherville', '/es/ciudades/boucherville'),
    labels: _l(
      'Boucherville',
      'Boucherville',
      'Boucherville',
    ),
    titles: _l(
      'Livraison et transport de meubles à Boucherville | Movi-K',
      'Furniture delivery in Boucherville | Movi-K',
      'Entrega de muebles en Boucherville | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Boucherville et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Boucherville? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Boucherville o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Boucherville',
      'Furniture and appliance delivery in Boucherville',
      'Entrega de muebles y electrodomésticos en Boucherville',
    ),
    intros: _l(
      'Boucherville et son IKEA : la bibliothèque, le matelas ou la cuisine en boîtes qui ne rentrent pas dans l’auto arrivent chez vous avec un chauffeur de la région.',
      'Boucherville and its IKEA: the bookcase, mattress or flat-packed kitchen that won’t fit in the car reaches your home with a local driver.',
      'Boucherville y su IKEA: la librería, el colchón o la cocina en cajas que no caben en el auto llegan a tu casa con un conductor de la zona.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Boucherville, Varennes, Sainte-Julie, Saint-Bruno-de-Montarville, Saint-Hubert, Longueuil et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Boucherville, Varennes, Sainte-Julie, Saint-Bruno-de-Montarville, Saint-Hubert, Longueuil and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Boucherville, Varennes, Sainte-Julie, Saint-Bruno-de-Montarville, Saint-Hubert, Longueuil y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Boucherville',
      'What we deliver in Boucherville',
      'Lo que entregamos en Boucherville',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_chambly',
    kind: SeoPageKind.city,
    city: 'Chambly',
    paths: _l('/fr/villes/chambly', '/en/cities/chambly', '/es/ciudades/chambly'),
    labels: _l(
      'Chambly',
      'Chambly',
      'Chambly',
    ),
    titles: _l(
      'Livraison et transport de meubles à Chambly | Movi-K',
      'Furniture delivery in Chambly | Movi-K',
      'Entrega de muebles en Chambly | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Chambly et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Chambly? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Chambly o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Chambly',
      'Furniture and appliance delivery in Chambly',
      'Entrega de muebles y electrodomésticos en Chambly',
    ),
    intros: _l(
      'Chambly, au bord du bassin et du Richelieu : un meuble, un électroménager ou quelques boîtes se déplacent sans louer de camion, avec un chauffeur du coin.',
      'Chambly, by the basin and the Richelieu River: a piece of furniture, an appliance or a few boxes move without renting a truck, with a nearby driver.',
      'Chambly, junto a la cuenca y el río Richelieu: un mueble, un electrodoméstico o unas cajas se trasladan sin alquilar un camión, con un conductor cercano.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Chambly, Carignan, Richelieu, Saint-Mathias-sur-Richelieu, Marieville, Saint-Basile-le-Grand et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Chambly, Carignan, Richelieu, Saint-Mathias-sur-Richelieu, Marieville, Saint-Basile-le-Grand and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Chambly, Carignan, Richelieu, Saint-Mathias-sur-Richelieu, Marieville, Saint-Basile-le-Grand y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Chambly',
      'What we deliver in Chambly',
      'Lo que entregamos en Chambly',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_chateauguay',
    kind: SeoPageKind.city,
    city: 'Châteauguay',
    paths: _l('/fr/villes/chateauguay', '/en/cities/chateauguay', '/es/ciudades/chateauguay'),
    labels: _l(
      'Châteauguay',
      'Châteauguay',
      'Châteauguay',
    ),
    titles: _l(
      'Livraison et transport de meubles à Châteauguay | Movi-K',
      'Furniture delivery in Châteauguay | Movi-K',
      'Entrega de muebles en Châteauguay | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Châteauguay et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Châteauguay? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Châteauguay o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Châteauguay',
      'Furniture and appliance delivery in Châteauguay',
      'Entrega de muebles y electrodomésticos en Châteauguay',
    ),
    intros: _l(
      'Châteauguay, sur la rive sud du lac Saint-Louis : un achat de magasin, une trouvaille Kijiji ou une cuisinière arrivent chez vous avec un chauffeur de la région.',
      'Châteauguay, on the south shore of Lake Saint-Louis: a store purchase, a Kijiji find or a stove arrives at your home with a local driver.',
      'Châteauguay, en la orilla sur del lago Saint-Louis: una compra en tienda, un hallazgo de Kijiji o una estufa llegan a tu casa con un conductor de la zona.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Châteauguay, Mercier, Léry, Beauharnois, Sainte-Martine, Saint-Isidore et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Châteauguay, Mercier, Léry, Beauharnois, Sainte-Martine, Saint-Isidore and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Châteauguay, Mercier, Léry, Beauharnois, Sainte-Martine, Saint-Isidore y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Châteauguay',
      'What we deliver in Châteauguay',
      'Lo que entregamos en Châteauguay',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_candiac',
    kind: SeoPageKind.city,
    city: 'Candiac',
    paths: _l('/fr/villes/candiac', '/en/cities/candiac', '/es/ciudades/candiac'),
    labels: _l(
      'Candiac',
      'Candiac',
      'Candiac',
    ),
    titles: _l(
      'Livraison et transport de meubles à Candiac | Movi-K',
      'Furniture delivery in Candiac | Movi-K',
      'Entrega de muebles en Candiac | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Candiac et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Candiac? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Candiac o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Candiac',
      'Furniture and appliance delivery in Candiac',
      'Entrega de muebles y electrodomésticos en Candiac',
    ),
    intros: _l(
      'Candiac, au carrefour des autoroutes 15 et 30 : meuble neuf, laveuse ou achat entre voisins, un chauffeur passe le prendre et le dépose chez vous.',
      'Candiac, where Highways 15 and 30 meet: new furniture, a washer or a purchase from a neighbour, a driver picks it up and drops it at your home.',
      'Candiac, en el cruce de las autopistas 15 y 30: mueble nuevo, lavadora o compra entre vecinos, un conductor lo recoge y lo deja en tu casa.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Candiac, Delson, Sainte-Catherine, Saint-Constant, La Prairie, Saint-Philippe et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Candiac, Delson, Sainte-Catherine, Saint-Constant, La Prairie, Saint-Philippe and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Candiac, Delson, Sainte-Catherine, Saint-Constant, La Prairie, Saint-Philippe y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Candiac',
      'What we deliver in Candiac',
      'Lo que entregamos en Candiac',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_terrebonne',
    kind: SeoPageKind.city,
    city: 'Terrebonne',
    paths: _l('/fr/villes/terrebonne', '/en/cities/terrebonne', '/es/ciudades/terrebonne'),
    labels: _l(
      'Terrebonne',
      'Terrebonne',
      'Terrebonne',
    ),
    titles: _l(
      'Livraison et transport de meubles à Terrebonne | Movi-K',
      'Furniture delivery in Terrebonne | Movi-K',
      'Entrega de muebles en Terrebonne | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Terrebonne et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Terrebonne? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Terrebonne o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Terrebonne',
      'Furniture and appliance delivery in Terrebonne',
      'Entrega de muebles y electrodomésticos en Terrebonne',
    ),
    intros: _l(
      'Terrebonne, Lachenaie et La Plaine : pour le réfrigérateur, le sectionnel ou la remise en boîte qui ne rentre pas dans la voiture, un chauffeur de la Rive-Nord s’en occupe.',
      'Terrebonne, Lachenaie and La Plaine: for the fridge, the sectional or the boxed shed that won’t fit in the car, a North Shore driver takes care of it.',
      'Terrebonne, Lachenaie y La Plaine: para el refrigerador, el seccional o el cobertizo en caja que no cabe en el auto, un conductor de la Rive-Nord se encarga.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Terrebonne, Mascouche, Bois-des-Filion, Lorraine, Sainte-Anne-des-Plaines, Laval et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Terrebonne, Mascouche, Bois-des-Filion, Lorraine, Sainte-Anne-des-Plaines, Laval and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Terrebonne, Mascouche, Bois-des-Filion, Lorraine, Sainte-Anne-des-Plaines, Laval y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Terrebonne',
      'What we deliver in Terrebonne',
      'Lo que entregamos en Terrebonne',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_repentigny',
    kind: SeoPageKind.city,
    city: 'Repentigny',
    paths: _l('/fr/villes/repentigny', '/en/cities/repentigny', '/es/ciudades/repentigny'),
    labels: _l(
      'Repentigny',
      'Repentigny',
      'Repentigny',
    ),
    titles: _l(
      'Livraison et transport de meubles à Repentigny | Movi-K',
      'Furniture delivery in Repentigny | Movi-K',
      'Entrega de muebles en Repentigny | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Repentigny et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Repentigny? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Repentigny o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Repentigny',
      'Furniture and appliance delivery in Repentigny',
      'Entrega de muebles y electrodomésticos en Repentigny',
    ),
    intros: _l(
      'Repentigny, à la pointe est de la Rive-Nord : un matelas, une cuisinière ou un ensemble de patio se livrent le jour qui vous convient, sans louer de camion.',
      'Repentigny, at the eastern tip of the North Shore: a mattress, a stove or a patio set is delivered on the day that suits you, without renting a truck.',
      'Repentigny, en el extremo este de la Rive-Nord: un colchón, una estufa o un juego de patio se entregan el día que te convenga, sin alquilar un camión.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Repentigny, Charlemagne, L’Assomption, L’Épiphanie, Saint-Sulpice, Lavaltrie et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Repentigny, Charlemagne, L’Assomption, L’Épiphanie, Saint-Sulpice, Lavaltrie and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Repentigny, Charlemagne, L’Assomption, L’Épiphanie, Saint-Sulpice, Lavaltrie y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Repentigny',
      'What we deliver in Repentigny',
      'Lo que entregamos en Repentigny',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_saint_jerome',
    kind: SeoPageKind.city,
    city: 'Saint-Jérôme',
    paths: _l('/fr/villes/saint-jerome', '/en/cities/saint-jerome', '/es/ciudades/saint-jerome'),
    labels: _l(
      'Saint-Jérôme',
      'Saint-Jérôme',
      'Saint-Jérôme',
    ),
    titles: _l(
      'Livraison et transport de meubles à Saint-Jérôme | Movi-K',
      'Furniture delivery in Saint-Jérôme | Movi-K',
      'Entrega de muebles en Saint-Jérôme | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Saint-Jérôme et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Saint-Jérôme? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Saint-Jérôme o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Saint-Jérôme',
      'Furniture and appliance delivery in Saint-Jérôme',
      'Entrega de muebles y electrodomésticos en Saint-Jérôme',
    ),
    intros: _l(
      'Saint-Jérôme, porte des Laurentides : un meuble pour le chalet, une souffleuse ou des matériaux se rendent à destination avec un chauffeur de la région.',
      'Saint-Jérôme, gateway to the Laurentians: furniture for the cottage, a snow blower or building materials reach their destination with a local driver.',
      'Saint-Jérôme, puerta de las Laurentides: un mueble para la cabaña, un quitanieves o materiales llegan a su destino con un conductor de la zona.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Saint-Jérôme, Mirabel, Prévost, Saint-Colomban, Sainte-Sophie, Blainville et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Saint-Jérôme, Mirabel, Prévost, Saint-Colomban, Sainte-Sophie, Blainville and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Saint-Jérôme, Mirabel, Prévost, Saint-Colomban, Sainte-Sophie, Blainville y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Saint-Jérôme',
      'What we deliver in Saint-Jérôme',
      'Lo que entregamos en Saint-Jérôme',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_trois_rivieres',
    kind: SeoPageKind.city,
    city: 'Trois-Rivières',
    paths: _l('/fr/villes/trois-rivieres', '/en/cities/trois-rivieres', '/es/ciudades/trois-rivieres'),
    labels: _l(
      'Trois-Rivières',
      'Trois-Rivières',
      'Trois-Rivières',
    ),
    titles: _l(
      'Livraison et transport de meubles à Trois-Rivières | Movi-K',
      'Furniture delivery in Trois-Rivières | Movi-K',
      'Entrega de muebles en Trois-Rivières | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Trois-Rivières et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Trois-Rivières? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Trois-Rivières o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Trois-Rivières',
      'Furniture and appliance delivery in Trois-Rivières',
      'Entrega de muebles y electrodomésticos en Trois-Rivières',
    ),
    intros: _l(
      'Trois-Rivières et la Mauricie : d’un magasin à votre porte, ou d’un vendeur Marketplace à votre logement, un chauffeur transporte ce qui ne rentre pas dans l’auto.',
      'Trois-Rivières and the Mauricie region: from a store to your door, or from a Marketplace seller to your place, a driver carries what won’t fit in the car.',
      'Trois-Rivières y la región de Mauricie: de una tienda a tu puerta, o de un vendedor de Marketplace a tu vivienda, un conductor transporta lo que no cabe en el auto.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Trois-Rivières, Cap-de-la-Madeleine, Pointe-du-Lac, Bécancour, Nicolet, Shawinigan et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Trois-Rivières, Cap-de-la-Madeleine, Pointe-du-Lac, Bécancour, Nicolet, Shawinigan and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Trois-Rivières, Cap-de-la-Madeleine, Pointe-du-Lac, Bécancour, Nicolet, Shawinigan y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Trois-Rivières',
      'What we deliver in Trois-Rivières',
      'Lo que entregamos en Trois-Rivières',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_gatineau',
    kind: SeoPageKind.city,
    city: 'Gatineau',
    paths: _l('/fr/villes/gatineau', '/en/cities/gatineau', '/es/ciudades/gatineau'),
    labels: _l(
      'Gatineau',
      'Gatineau',
      'Gatineau',
    ),
    titles: _l(
      'Livraison et transport de meubles à Gatineau | Movi-K',
      'Furniture delivery in Gatineau | Movi-K',
      'Entrega de muebles en Gatineau | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Gatineau et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Gatineau? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Gatineau o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Gatineau',
      'Furniture and appliance delivery in Gatineau',
      'Entrega de muebles y electrodomésticos en Gatineau',
    ),
    intros: _l(
      'Gatineau, de Hull à Aylmer et Buckingham : meuble, électroménager ou achat en ligne à ramasser, un chauffeur de l’Outaouais le livre chez vous.',
      'Gatineau, from Hull to Aylmer and Buckingham: furniture, an appliance or an online purchase to pick up, an Outaouais driver delivers it to your home.',
      'Gatineau, de Hull a Aylmer y Buckingham: mueble, electrodoméstico o compra en línea por recoger, un conductor del Outaouais lo entrega en tu casa.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Gatineau, Hull, Aylmer, Buckingham, Chelsea, Cantley et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Gatineau, Hull, Aylmer, Buckingham, Chelsea, Cantley and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Gatineau, Hull, Aylmer, Buckingham, Chelsea, Cantley y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Gatineau',
      'What we deliver in Gatineau',
      'Lo que entregamos en Gatineau',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_levis',
    kind: SeoPageKind.city,
    city: 'Lévis',
    paths: _l('/fr/villes/levis', '/en/cities/levis', '/es/ciudades/levis'),
    labels: _l(
      'Lévis',
      'Lévis',
      'Lévis',
    ),
    titles: _l(
      'Livraison et transport de meubles à Lévis | Movi-K',
      'Furniture delivery in Lévis | Movi-K',
      'Entrega de muebles en Lévis | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Lévis et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Lévis? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Lévis o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Lévis',
      'Furniture and appliance delivery in Lévis',
      'Entrega de muebles y electrodomésticos en Lévis',
    ),
    intros: _l(
      'Lévis, sur la rive sud de Québec : un divan, une laveuse ou des achats trop gros pour l’auto traversent la ville ou le pont avec un chauffeur de la région.',
      'Lévis, on the south shore across from Québec City: a sofa, a washer or purchases too big for the car cross town or the bridge with a local driver.',
      'Lévis, en la orilla sur frente a Quebec: un sofá, una lavadora o compras demasiado grandes para el auto cruzan la ciudad o el puente con un conductor de la zona.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Lévis, Saint-Romuald, Charny, Saint-Nicolas, Saint-Jean-Chrysostome, Québec et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Lévis, Saint-Romuald, Charny, Saint-Nicolas, Saint-Jean-Chrysostome, Québec and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Lévis, Saint-Romuald, Charny, Saint-Nicolas, Saint-Jean-Chrysostome, Québec y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Lévis',
      'What we deliver in Lévis',
      'Lo que entregamos en Lévis',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_victoriaville',
    kind: SeoPageKind.city,
    city: 'Victoriaville',
    paths: _l('/fr/villes/victoriaville', '/en/cities/victoriaville', '/es/ciudades/victoriaville'),
    labels: _l(
      'Victoriaville',
      'Victoriaville',
      'Victoriaville',
    ),
    titles: _l(
      'Livraison et transport de meubles à Victoriaville | Movi-K',
      'Furniture delivery in Victoriaville | Movi-K',
      'Entrega de muebles en Victoriaville | Movi-K',
    ),
    descriptions: _l(
      'Meuble, électroménager, achat Marketplace ou petit déménagement à Victoriaville et dans les environs ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Furniture, an appliance, a Marketplace purchase or a small move in or around Victoriaville? Snap a photo, see the exact price and book a local driver.',
      '¿Un mueble, un electrodoméstico, una compra de Marketplace o una mudanza pequeña en Victoriaville o alrededores? Toma una foto, ve el precio exacto y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Victoriaville',
      'Furniture and appliance delivery in Victoriaville',
      'Entrega de muebles y electrodomésticos en Victoriaville',
    ),
    intros: _l(
      'Victoriaville et les Bois-Francs : un meuble d’ici, un électroménager ou une souffleuse se déplacent d’une adresse à l’autre avec un chauffeur du coin.',
      'Victoriaville and the Bois-Francs region: locally made furniture, an appliance or a snow blower moves from one address to another with a nearby driver.',
      'Victoriaville y la región de Bois-Francs: un mueble local, un electrodoméstico o un quitanieves se trasladan de una dirección a otra con un conductor cercano.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Victoriaville, Arthabaska, Princeville, Warwick, Plessisville, Kingsey Falls et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Victoriaville, Arthabaska, Princeville, Warwick, Plessisville, Kingsey Falls and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Victoriaville, Arthabaska, Princeville, Warwick, Plessisville, Kingsey Falls y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Victoriaville',
      'What we deliver in Victoriaville',
      'Lo que entregamos en Victoriaville',
    ), _cityWhat),
      _guidePrice,
      _guideDriver,
    ],
  ),

  // --- Quartiers de Montréal (8 déc. 2026) : acheteurs sans auto, meubles et
  // électroménagers de seconde main. ---
  SeoPage(
    id: 'city_rosemont',
    kind: SeoPageKind.city,
    city: 'Rosemont',
    paths: _l('/fr/villes/rosemont', '/en/cities/rosemont', '/es/ciudades/rosemont'),
    labels: _l(
      'Rosemont',
      'Rosemont',
      'Rosemont',
    ),
    titles: _l(
      'Livraison et transport de meubles à Rosemont | Movi-K',
      'Furniture delivery in Rosemont | Movi-K',
      'Entrega de muebles en Rosemont | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Rosemont, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Rosemont, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Rosemont, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Rosemont',
      'Furniture and appliance delivery in Rosemont',
      'Entrega de muebles y electrodomésticos en Rosemont',
    ),
    intros: _l(
      'Rosemont et La Petite-Patrie : un meuble usagé repéré à quelques stations de métro ne se ramène pas en autobus ; un chauffeur le prend chez le vendeur et le livre à votre porte.',
      'Rosemont and La Petite-Patrie: a second-hand piece spotted a few metro stops away can’t come home on the bus; a driver picks it up from the seller and brings it to your door.',
      'Rosemont y La Petite-Patrie: un mueble usado visto a unas estaciones de metro no se trae en autobús; un conductor lo recoge con el vendedor y lo lleva a tu puerta.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Rosemont, La Petite-Patrie, Plateau-Mont-Royal, Villeray, Mercier, Saint-Léonard et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Rosemont, La Petite-Patrie, Plateau-Mont-Royal, Villeray, Mercier, Saint-Léonard and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Rosemont, La Petite-Patrie, Plateau-Mont-Royal, Villeray, Mercier, Saint-Léonard y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Rosemont',
      'What we deliver in Rosemont',
      'Lo que entregamos en Rosemont',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_villeray',
    kind: SeoPageKind.city,
    city: 'Villeray',
    paths: _l('/fr/villes/villeray', '/en/cities/villeray', '/es/ciudades/villeray'),
    labels: _l(
      'Villeray',
      'Villeray',
      'Villeray',
    ),
    titles: _l(
      'Livraison et transport de meubles à Villeray | Movi-K',
      'Furniture delivery in Villeray | Movi-K',
      'Entrega de muebles en Villeray | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Villeray, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Villeray, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Villeray, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Villeray',
      'Furniture and appliance delivery in Villeray',
      'Entrega de muebles y electrodomésticos en Villeray',
    ),
    intros: _l(
      'Villeray, Parc-Extension et Saint-Michel : pas besoin d’emprunter une auto pour le frigo ou la table trouvés en ligne, un chauffeur fait le trajet pour vous.',
      'Villeray, Parc-Extension and Saint-Michel: no need to borrow a car for the fridge or table you found online, a driver makes the trip for you.',
      'Villeray, Parc-Extension y Saint-Michel: no hace falta pedir prestado un auto para el refrigerador o la mesa que encontraste en línea, un conductor hace el viaje por ti.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Villeray, Parc-Extension, Saint-Michel, Ahuntsic, Rosemont, Outremont et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Villeray, Parc-Extension, Saint-Michel, Ahuntsic, Rosemont, Outremont and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Villeray, Parc-Extension, Saint-Michel, Ahuntsic, Rosemont, Outremont y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Villeray',
      'What we deliver in Villeray',
      'Lo que entregamos en Villeray',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_verdun',
    kind: SeoPageKind.city,
    city: 'Verdun',
    paths: _l('/fr/villes/verdun', '/en/cities/verdun', '/es/ciudades/verdun'),
    labels: _l(
      'Verdun',
      'Verdun',
      'Verdun',
    ),
    titles: _l(
      'Livraison et transport de meubles à Verdun | Movi-K',
      'Furniture delivery in Verdun | Movi-K',
      'Entrega de muebles en Verdun | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Verdun, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Verdun, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Verdun, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Verdun',
      'Furniture and appliance delivery in Verdun',
      'Entrega de muebles y electrodomésticos en Verdun',
    ),
    intros: _l(
      'Verdun et L’Île-des-Sœurs : la commode ou la laveuse de seconde main achetée ailleurs en ville arrive chez vous sans auto et sans location de camion.',
      'Verdun and Nuns’ Island: the second-hand dresser or washer bought elsewhere in the city reaches your home with no car and no truck rental.',
      'Verdun y L’Île-des-Sœurs: la cómoda o la lavadora de segunda mano comprada en otra parte de la ciudad llega a tu casa sin auto y sin alquilar un camión.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Verdun, L’Île-des-Sœurs, Pointe-Saint-Charles, Saint-Henri, LaSalle, Ville-Émard et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Verdun, L’Île-des-Sœurs, Pointe-Saint-Charles, Saint-Henri, LaSalle, Ville-Émard and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Verdun, L’Île-des-Sœurs, Pointe-Saint-Charles, Saint-Henri, LaSalle, Ville-Émard y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Verdun',
      'What we deliver in Verdun',
      'Lo que entregamos en Verdun',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_hochelaga_maisonneuve',
    kind: SeoPageKind.city,
    city: 'Hochelaga-Maisonneuve',
    paths: _l('/fr/villes/hochelaga-maisonneuve', '/en/cities/hochelaga-maisonneuve', '/es/ciudades/hochelaga-maisonneuve'),
    labels: _l(
      'Hochelaga-Maisonneuve',
      'Hochelaga-Maisonneuve',
      'Hochelaga-Maisonneuve',
    ),
    titles: _l(
      'Livraison et transport de meubles à Hochelaga-Maisonneuve | Movi-K',
      'Furniture delivery in Hochelaga-Maisonneuve | Movi-K',
      'Entrega de muebles en Hochelaga-Maisonneuve | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Hochelaga-Maisonneuve, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Hochelaga-Maisonneuve, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Hochelaga-Maisonneuve, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Hochelaga-Maisonneuve',
      'Furniture and appliance delivery in Hochelaga-Maisonneuve',
      'Entrega de muebles y electrodomésticos en Hochelaga-Maisonneuve',
    ),
    intros: _l(
      'Hochelaga-Maisonneuve et Mercier : équiper un logement à petit prix avec de l’usagé, c’est plus simple quand un chauffeur va chercher le divan ou la cuisinière à votre place.',
      'Hochelaga-Maisonneuve and Mercier: furnishing a home on a budget with second-hand finds is simpler when a driver fetches the sofa or the stove for you.',
      'Hochelaga-Maisonneuve y Mercier: amueblar una vivienda con poco dinero y cosas usadas es más fácil cuando un conductor va por el sofá o la estufa en tu lugar.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Hochelaga-Maisonneuve, Mercier, Rosemont, Ville-Marie, Anjou, Montréal-Est et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Hochelaga-Maisonneuve, Mercier, Rosemont, Ville-Marie, Anjou, Montréal-Est and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Hochelaga-Maisonneuve, Mercier, Rosemont, Ville-Marie, Anjou, Montréal-Est y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Hochelaga-Maisonneuve',
      'What we deliver in Hochelaga-Maisonneuve',
      'Lo que entregamos en Hochelaga-Maisonneuve',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_cote_des_neiges',
    kind: SeoPageKind.city,
    city: 'Côte-des-Neiges',
    paths: _l('/fr/villes/cote-des-neiges', '/en/cities/cote-des-neiges', '/es/ciudades/cote-des-neiges'),
    labels: _l(
      'Côte-des-Neiges',
      'Côte-des-Neiges',
      'Côte-des-Neiges',
    ),
    titles: _l(
      'Livraison et transport de meubles à Côte-des-Neiges | Movi-K',
      'Furniture delivery in Côte-des-Neiges | Movi-K',
      'Entrega de muebles en Côte-des-Neiges | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Côte-des-Neiges, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Côte-des-Neiges, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Côte-des-Neiges, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Côte-des-Neiges',
      'Furniture and appliance delivery in Côte-des-Neiges',
      'Entrega de muebles y electrodomésticos en Côte-des-Neiges',
    ),
    intros: _l(
      'Côte-des-Neiges, près de l’université : étudiants et nouveaux arrivants meublent leur logement avec de l’usagé, et un chauffeur transporte ce qui ne se porte pas dans le métro.',
      'Côte-des-Neiges, near the university: students and newcomers furnish their homes second-hand, and a driver carries what can’t be taken on the metro.',
      'Côte-des-Neiges, cerca de la universidad: estudiantes y recién llegados amueblan su vivienda con cosas usadas, y un conductor transporta lo que no se puede llevar en el metro.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Côte-des-Neiges, Outremont, Mont-Royal, Snowdon, Notre-Dame-de-Grâce, Westmount et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Côte-des-Neiges, Outremont, Mont-Royal, Snowdon, Notre-Dame-de-Grâce, Westmount and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Côte-des-Neiges, Outremont, Mont-Royal, Snowdon, Notre-Dame-de-Grâce, Westmount y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Côte-des-Neiges',
      'What we deliver in Côte-des-Neiges',
      'Lo que entregamos en Côte-des-Neiges',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_notre_dame_de_grace',
    kind: SeoPageKind.city,
    city: 'Notre-Dame-de-Grâce',
    paths: _l('/fr/villes/notre-dame-de-grace', '/en/cities/notre-dame-de-grace', '/es/ciudades/notre-dame-de-grace'),
    labels: _l(
      'Notre-Dame-de-Grâce',
      'Notre-Dame-de-Grâce',
      'Notre-Dame-de-Grâce',
    ),
    titles: _l(
      'Livraison et transport de meubles à Notre-Dame-de-Grâce | Movi-K',
      'Furniture delivery in Notre-Dame-de-Grâce | Movi-K',
      'Entrega de muebles en Notre-Dame-de-Grâce | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Notre-Dame-de-Grâce, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Notre-Dame-de-Grâce, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Notre-Dame-de-Grâce, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Notre-Dame-de-Grâce',
      'Furniture and appliance delivery in Notre-Dame-de-Grâce',
      'Entrega de muebles y electrodomésticos en Notre-Dame-de-Grâce',
    ),
    intros: _l(
      'Notre-Dame-de-Grâce et Côte-Saint-Luc : une bibliothèque, un matelas ou un électroménager achetés d’un particulier se rendent chez vous le jour choisi.',
      'Notre-Dame-de-Grâce and Côte-Saint-Luc: a bookcase, a mattress or an appliance bought from a private seller gets to your home on the day you choose.',
      'Notre-Dame-de-Grâce y Côte-Saint-Luc: una librería, un colchón o un electrodoméstico comprados a un particular llegan a tu casa el día que elijas.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Notre-Dame-de-Grâce, Côte-Saint-Luc, Montréal-Ouest, Hampstead, Westmount, Lachine et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Notre-Dame-de-Grâce, Côte-Saint-Luc, Montréal-Ouest, Hampstead, Westmount, Lachine and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Notre-Dame-de-Grâce, Côte-Saint-Luc, Montréal-Ouest, Hampstead, Westmount, Lachine y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Notre-Dame-de-Grâce',
      'What we deliver in Notre-Dame-de-Grâce',
      'Lo que entregamos en Notre-Dame-de-Grâce',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_ahuntsic',
    kind: SeoPageKind.city,
    city: 'Ahuntsic',
    paths: _l('/fr/villes/ahuntsic', '/en/cities/ahuntsic', '/es/ciudades/ahuntsic'),
    labels: _l(
      'Ahuntsic',
      'Ahuntsic',
      'Ahuntsic',
    ),
    titles: _l(
      'Livraison et transport de meubles à Ahuntsic | Movi-K',
      'Furniture delivery in Ahuntsic | Movi-K',
      'Entrega de muebles en Ahuntsic | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Ahuntsic, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Ahuntsic, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Ahuntsic, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Ahuntsic',
      'Furniture and appliance delivery in Ahuntsic',
      'Entrega de muebles y electrodomésticos en Ahuntsic',
    ),
    intros: _l(
      'Ahuntsic et Cartierville : d’une annonce Kijiji dans un autre quartier à votre salon, un chauffeur fait le transport pendant que vous l’attendez chez vous.',
      'Ahuntsic and Cartierville: from a Kijiji ad in another neighbourhood to your living room, a driver does the hauling while you wait at home.',
      'Ahuntsic y Cartierville: de un anuncio de Kijiji en otro barrio a tu sala, un conductor hace el transporte mientras lo esperas en casa.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Ahuntsic, Cartierville, Bordeaux, Saint-Laurent, Montréal-Nord, Laval et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Ahuntsic, Cartierville, Bordeaux, Saint-Laurent, Montréal-Nord, Laval and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Ahuntsic, Cartierville, Bordeaux, Saint-Laurent, Montréal-Nord, Laval y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Ahuntsic',
      'What we deliver in Ahuntsic',
      'Lo que entregamos en Ahuntsic',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_saint_laurent',
    kind: SeoPageKind.city,
    city: 'Saint-Laurent',
    paths: _l('/fr/villes/saint-laurent', '/en/cities/saint-laurent', '/es/ciudades/saint-laurent'),
    labels: _l(
      'Saint-Laurent',
      'Saint-Laurent',
      'Saint-Laurent',
    ),
    titles: _l(
      'Livraison et transport de meubles à Saint-Laurent | Movi-K',
      'Furniture delivery in Saint-Laurent | Movi-K',
      'Entrega de muebles en Saint-Laurent | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Saint-Laurent, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Saint-Laurent, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Saint-Laurent, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Saint-Laurent',
      'Furniture and appliance delivery in Saint-Laurent',
      'Entrega de muebles y electrodomésticos en Saint-Laurent',
    ),
    intros: _l(
      'Saint-Laurent, où se trouve l’IKEA de Montréal : meuble neuf ou usagé, un chauffeur le livre quand l’auto manque ou qu’elle est trop petite.',
      'Saint-Laurent, home of the Montréal IKEA: new or second-hand furniture, a driver delivers it when you have no car or the car is too small.',
      'Saint-Laurent, donde está el IKEA de Montreal: mueble nuevo o usado, un conductor lo entrega cuando no tienes auto o es demasiado pequeño.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Saint-Laurent, Cartierville, Mont-Royal, Dorval, Pierrefonds, Ahuntsic et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Saint-Laurent, Cartierville, Mont-Royal, Dorval, Pierrefonds, Ahuntsic and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Saint-Laurent, Cartierville, Mont-Royal, Dorval, Pierrefonds, Ahuntsic y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Saint-Laurent',
      'What we deliver in Saint-Laurent',
      'Lo que entregamos en Saint-Laurent',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_lasalle',
    kind: SeoPageKind.city,
    city: 'LaSalle',
    paths: _l('/fr/villes/lasalle', '/en/cities/lasalle', '/es/ciudades/lasalle'),
    labels: _l(
      'LaSalle',
      'LaSalle',
      'LaSalle',
    ),
    titles: _l(
      'Livraison et transport de meubles à LaSalle | Movi-K',
      'Furniture delivery in LaSalle | Movi-K',
      'Entrega de muebles en LaSalle | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à LaSalle, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in LaSalle, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en LaSalle, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à LaSalle',
      'Furniture and appliance delivery in LaSalle',
      'Entrega de muebles y electrodomésticos en LaSalle',
    ),
    intros: _l(
      'LaSalle et Lachine : un sofa usagé, un congélateur ou un vélo d’occasion traversent la ville avec un chauffeur, sans demander un service à un ami qui a une auto.',
      'LaSalle and Lachine: a used sofa, a freezer or a second-hand bike crosses the city with a driver, without asking a favour from a friend who has a car.',
      'LaSalle y Lachine: un sofá usado, un congelador o una bicicleta de segunda mano cruzan la ciudad con un conductor, sin pedirle el favor a un amigo con auto.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'LaSalle, Lachine, Verdun, Ville-Émard, Côte-Saint-Paul, Dorval et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'LaSalle, Lachine, Verdun, Ville-Émard, Côte-Saint-Paul, Dorval and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'LaSalle, Lachine, Verdun, Ville-Émard, Côte-Saint-Paul, Dorval y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à LaSalle',
      'What we deliver in LaSalle',
      'Lo que entregamos en LaSalle',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_montreal_nord',
    kind: SeoPageKind.city,
    city: 'Montréal-Nord',
    paths: _l('/fr/villes/montreal-nord', '/en/cities/montreal-nord', '/es/ciudades/montreal-nord'),
    labels: _l(
      'Montréal-Nord',
      'Montréal-Nord',
      'Montréal-Nord',
    ),
    titles: _l(
      'Livraison et transport de meubles à Montréal-Nord | Movi-K',
      'Furniture delivery in Montréal-Nord | Movi-K',
      'Entrega de muebles en Montréal-Nord | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Montréal-Nord, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Montréal-Nord, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Montréal-Nord, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Montréal-Nord',
      'Furniture and appliance delivery in Montréal-Nord',
      'Entrega de muebles y electrodomésticos en Montréal-Nord',
    ),
    intros: _l(
      'Montréal-Nord et Saint-Léonard : meubler un logement sans se ruiner, avec des meubles et des électroménagers de seconde main livrés à votre adresse.',
      'Montréal-Nord and Saint-Léonard: furnish a home without breaking the bank, with second-hand furniture and appliances delivered to your address.',
      'Montréal-Nord y Saint-Léonard: amuebla una vivienda sin gastar de más, con muebles y electrodomésticos de segunda mano entregados en tu dirección.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Montréal-Nord, Saint-Léonard, Saint-Michel, Rivière-des-Prairies, Anjou, Ahuntsic et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Montréal-Nord, Saint-Léonard, Saint-Michel, Rivière-des-Prairies, Anjou, Ahuntsic and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Montréal-Nord, Saint-Léonard, Saint-Michel, Rivière-des-Prairies, Anjou, Ahuntsic y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Montréal-Nord',
      'What we deliver in Montréal-Nord',
      'Lo que entregamos en Montréal-Nord',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  // Le Plateau : « au », pas « à » (le test des titres accepte les deux).
  SeoPage(
    id: 'city_plateau_mont_royal',
    kind: SeoPageKind.city,
    city: 'Plateau-Mont-Royal',
    paths: _l('/fr/villes/plateau-mont-royal', '/en/cities/plateau-mont-royal', '/es/ciudades/plateau-mont-royal'),
    labels: _l(
      'Plateau-Mont-Royal',
      'Plateau-Mont-Royal',
      'Plateau-Mont-Royal',
    ),
    titles: _l(
      'Livraison et transport de meubles au Plateau-Mont-Royal | Movi-K',
      'Furniture delivery in the Plateau-Mont-Royal | Movi-K',
      'Entrega de muebles en el Plateau-Mont-Royal | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement au Plateau-Mont-Royal, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in the Plateau-Mont-Royal, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en el Plateau-Mont-Royal, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers au Plateau-Mont-Royal',
      'Furniture and appliance delivery in the Plateau-Mont-Royal',
      'Entrega de muebles y electrodomésticos en el Plateau-Mont-Royal',
    ),
    intros: _l(
      'Le Plateau-Mont-Royal et le Mile End, quartiers d’escaliers extérieurs et de rues sans stationnement : un meuble usagé trouvé en ligne se rend chez vous avec un chauffeur, sans auto.',
      'The Plateau-Mont-Royal and Mile End, neighbourhoods of outdoor staircases and streets with no parking: a second-hand piece found online gets to your home with a driver, no car needed.',
      'El Plateau-Mont-Royal y Mile End, barrios de escaleras exteriores y calles sin estacionamiento: un mueble usado encontrado en línea llega a tu casa con un conductor, sin auto.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Plateau-Mont-Royal, Mile End, Outremont, La Petite-Patrie, Centre-Sud, Ville-Marie et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Plateau-Mont-Royal, Mile End, Outremont, La Petite-Patrie, Centre-Sud, Ville-Marie and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Plateau-Mont-Royal, Mile End, Outremont, La Petite-Patrie, Centre-Sud, Ville-Marie y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre au Plateau-Mont-Royal',
      'What we deliver in the Plateau-Mont-Royal',
      'Lo que entregamos en el Plateau-Mont-Royal',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  // --- Autres quartiers de Montréal (8 déc. 2026, liste de Daniel) : une page
  // pour les noms que les gens tapent ; les micro-secteurs sont cités dans
  // « Secteurs desservis ». ---
  SeoPage(
    id: 'city_centre_ville_montreal',
    kind: SeoPageKind.city,
    city: 'Centre-ville de Montréal',
    paths: _l('/fr/villes/centre-ville-montreal', '/en/cities/centre-ville-montreal', '/es/ciudades/centre-ville-montreal'),
    labels: _l(
      'Centre-ville de Montréal',
      'Downtown Montréal',
      'Centro de Montreal',
    ),
    titles: _l(
      'Livraison et transport de meubles au centre-ville de Montréal | Movi-K',
      'Furniture delivery in downtown Montréal | Movi-K',
      'Entrega de muebles en el centro de Montreal | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement au centre-ville de Montréal, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in downtown Montréal, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en el centro de Montreal, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers au centre-ville de Montréal',
      'Furniture and appliance delivery in downtown Montréal',
      'Entrega de muebles y electrodomésticos en el centro de Montreal',
    ),
    intros: _l(
      'Au centre-ville de Montréal, on vit souvent sans auto : le divan, le bureau ou le frigo de seconde main achetés ailleurs en ville arrivent à votre immeuble avec un chauffeur.',
      'In downtown Montréal, many people live without a car: the second-hand sofa, desk or fridge bought elsewhere in the city arrives at your building with a driver.',
      'En el centro de Montreal, mucha gente vive sin auto: el sofá, el escritorio o el refrigerador de segunda mano comprados en otra parte de la ciudad llegan a tu edificio con un conductor.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Centre-ville de Montréal, Vieux-Montréal, Quartier latin, Le Village, Quartier des spectacles, Milton-Parc, Quartier chinois et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Centre-ville de Montréal, Vieux-Montréal, Quartier latin, Le Village, Quartier des spectacles, Milton-Parc, Quartier chinois and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Centre-ville de Montréal, Vieux-Montréal, Quartier latin, Le Village, Quartier des spectacles, Milton-Parc, Quartier chinois y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre au centre-ville de Montréal',
      'What we deliver in downtown Montréal',
      'Lo que entregamos en el centro de Montreal',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_saint_henri',
    kind: SeoPageKind.city,
    city: 'Saint-Henri',
    paths: _l('/fr/villes/saint-henri', '/en/cities/saint-henri', '/es/ciudades/saint-henri'),
    labels: _l(
      'Saint-Henri',
      'Saint-Henri',
      'Saint-Henri',
    ),
    titles: _l(
      'Livraison et transport de meubles à Saint-Henri | Movi-K',
      'Furniture delivery in Saint-Henri | Movi-K',
      'Entrega de muebles en Saint-Henri | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Saint-Henri, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Saint-Henri, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Saint-Henri, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Saint-Henri',
      'Furniture and appliance delivery in Saint-Henri',
      'Entrega de muebles y electrodomésticos en Saint-Henri',
    ),
    intros: _l(
      'Saint-Henri, la Petite-Bourgogne et Pointe-Saint-Charles : entre le canal de Lachine et le marché Atwater, un meuble trouvé en ligne se rend chez vous sans emprunter d’auto.',
      'Saint-Henri, Little Burgundy and Pointe-Saint-Charles: between the Lachine Canal and Atwater Market, a piece of furniture found online gets to your home without borrowing a car.',
      'Saint-Henri, Petite-Bourgogne y Pointe-Saint-Charles: entre el canal de Lachine y el mercado Atwater, un mueble encontrado en línea llega a tu casa sin pedir prestado un auto.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Saint-Henri, Petite-Bourgogne, Pointe-Saint-Charles, Côte-Saint-Paul, Ville-Émard, Westmount et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Saint-Henri, Petite-Bourgogne, Pointe-Saint-Charles, Côte-Saint-Paul, Ville-Émard, Westmount and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Saint-Henri, Petite-Bourgogne, Pointe-Saint-Charles, Côte-Saint-Paul, Ville-Émard, Westmount y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Saint-Henri',
      'What we deliver in Saint-Henri',
      'Lo que entregamos en Saint-Henri',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_griffintown',
    kind: SeoPageKind.city,
    city: 'Griffintown',
    paths: _l('/fr/villes/griffintown', '/en/cities/griffintown', '/es/ciudades/griffintown'),
    labels: _l(
      'Griffintown',
      'Griffintown',
      'Griffintown',
    ),
    titles: _l(
      'Livraison et transport de meubles à Griffintown | Movi-K',
      'Furniture delivery in Griffintown | Movi-K',
      'Entrega de muebles en Griffintown | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Griffintown, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Griffintown, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Griffintown, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Griffintown',
      'Furniture and appliance delivery in Griffintown',
      'Entrega de muebles y electrodomésticos en Griffintown',
    ),
    intros: _l(
      'Griffintown et ses tours à condos : peu de stationnement, pas d’auto, mais un sectionnel ou une laveuse à faire livrer ? Un chauffeur s’en charge.',
      'Griffintown and its condo towers: little parking, no car, but a sectional or a washer to get delivered? A driver takes care of it.',
      'Griffintown y sus torres de condominios: poco estacionamiento, sin auto, ¿pero un seccional o una lavadora por entregar? Un conductor se encarga.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Griffintown, Petite-Bourgogne, Vieux-Montréal, Cité du Multimédia, Pointe-Saint-Charles, Centre-ville et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Griffintown, Petite-Bourgogne, Vieux-Montréal, Cité du Multimédia, Pointe-Saint-Charles, Centre-ville and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Griffintown, Petite-Bourgogne, Vieux-Montréal, Cité du Multimédia, Pointe-Saint-Charles, Centre-ville y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Griffintown',
      'What we deliver in Griffintown',
      'Lo que entregamos en Griffintown',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_mile_end',
    kind: SeoPageKind.city,
    city: 'Mile End',
    paths: _l('/fr/villes/mile-end', '/en/cities/mile-end', '/es/ciudades/mile-end'),
    labels: _l(
      'Mile End',
      'Mile End',
      'Mile End',
    ),
    titles: _l(
      'Livraison et transport de meubles au Mile End | Movi-K',
      'Furniture delivery in Mile End | Movi-K',
      'Entrega de muebles en Mile End | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement au Mile End, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Mile End, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Mile End, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers au Mile End',
      'Furniture and appliance delivery in Mile End',
      'Entrega de muebles y electrodomésticos en Mile End',
    ),
    intros: _l(
      'Le Mile End, entre l’avenue du Parc et le boulevard Saint-Laurent : la table d’atelier, le fauteuil rétro ou l’étagère dénichés en ligne arrivent chez vous sans auto.',
      'Mile End, between Park Avenue and Saint-Laurent Boulevard: the workshop table, retro armchair or shelf you tracked down online arrives at your home, no car needed.',
      'Mile End, entre la avenida du Parc y el bulevar Saint-Laurent: la mesa de taller, el sillón retro o el estante que encontraste en línea llegan a tu casa sin auto.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Mile End, Plateau-Mont-Royal, Outremont, Petite Italie, Parc-Extension, Rosemont et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Mile End, Plateau-Mont-Royal, Outremont, Petite Italie, Parc-Extension, Rosemont and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Mile End, Plateau-Mont-Royal, Outremont, Petite Italie, Parc-Extension, Rosemont y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre au Mile End',
      'What we deliver in Mile End',
      'Lo que entregamos en Mile End',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_parc_extension',
    kind: SeoPageKind.city,
    city: 'Parc-Extension',
    paths: _l('/fr/villes/parc-extension', '/en/cities/parc-extension', '/es/ciudades/parc-extension'),
    labels: _l(
      'Parc-Extension',
      'Parc-Extension',
      'Parc-Extension',
    ),
    titles: _l(
      'Livraison et transport de meubles à Parc-Extension | Movi-K',
      'Furniture delivery in Parc-Extension | Movi-K',
      'Entrega de muebles en Parc-Extension | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Parc-Extension, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Parc-Extension, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Parc-Extension, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Parc-Extension',
      'Furniture and appliance delivery in Parc-Extension',
      'Entrega de muebles y electrodomésticos en Parc-Extension',
    ),
    intros: _l(
      'Parc-Extension, où beaucoup de familles s’installent pour la première fois à Montréal : meubler un logement avec de l’usagé devient simple quand un chauffeur va chercher les achats.',
      'Parc-Extension, where many families settle in Montréal for the first time: furnishing a home second-hand gets simple when a driver goes to pick up the purchases.',
      'Parc-Extension, donde muchas familias se instalan por primera vez en Montreal: amueblar una vivienda con cosas usadas se vuelve sencillo cuando un conductor va por las compras.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Parc-Extension, Villeray, Mont-Royal, Outremont, Mile End, Saint-Michel et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Parc-Extension, Villeray, Mont-Royal, Outremont, Mile End, Saint-Michel and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Parc-Extension, Villeray, Mont-Royal, Outremont, Mile End, Saint-Michel y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Parc-Extension',
      'What we deliver in Parc-Extension',
      'Lo que entregamos en Parc-Extension',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_saint_michel',
    kind: SeoPageKind.city,
    city: 'Saint-Michel',
    paths: _l('/fr/villes/saint-michel', '/en/cities/saint-michel', '/es/ciudades/saint-michel'),
    labels: _l(
      'Saint-Michel',
      'Saint-Michel',
      'Saint-Michel',
    ),
    titles: _l(
      'Livraison et transport de meubles à Saint-Michel | Movi-K',
      'Furniture delivery in Saint-Michel | Movi-K',
      'Entrega de muebles en Saint-Michel | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Saint-Michel, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Saint-Michel, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Saint-Michel, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Saint-Michel',
      'Furniture and appliance delivery in Saint-Michel',
      'Entrega de muebles y electrodomésticos en Saint-Michel',
    ),
    intros: _l(
      'Saint-Michel, le long du boulevard Pie-IX : un frigo, une cuisinière ou un lit de seconde main se rendent chez vous sans auto ni camion loué.',
      'Saint-Michel, along Pie-IX Boulevard: a second-hand fridge, stove or bed gets to your home with no car and no rented truck.',
      'Saint-Michel, a lo largo del bulevar Pie-IX: un refrigerador, una estufa o una cama de segunda mano llegan a tu casa sin auto ni camión alquilado.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Saint-Michel, Villeray, Saint-Léonard, Montréal-Nord, Rosemont, Ahuntsic et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Saint-Michel, Villeray, Saint-Léonard, Montréal-Nord, Rosemont, Ahuntsic and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Saint-Michel, Villeray, Saint-Léonard, Montréal-Nord, Rosemont, Ahuntsic y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Saint-Michel',
      'What we deliver in Saint-Michel',
      'Lo que entregamos en Saint-Michel',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_petite_italie',
    kind: SeoPageKind.city,
    city: 'Petite Italie',
    paths: _l('/fr/villes/petite-italie', '/en/cities/petite-italie', '/es/ciudades/petite-italie'),
    labels: _l(
      'Petite Italie',
      'Little Italy',
      'Petite Italie',
    ),
    titles: _l(
      'Livraison et transport de meubles à la Petite Italie | Movi-K',
      'Furniture delivery in Little Italy | Movi-K',
      'Entrega de muebles en la Petite Italie | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à la Petite Italie, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Little Italy, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en la Petite Italie, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à la Petite Italie',
      'Furniture and appliance delivery in Little Italy',
      'Entrega de muebles y electrodomésticos en la Petite Italie',
    ),
    intros: _l(
      'La Petite Italie, autour du marché Jean-Talon : on y fait ses courses à pied, mais le buffet ou le matelas achetés d’occasion ont besoin d’un chauffeur.',
      'Little Italy, around Jean-Talon Market: you shop on foot here, but the second-hand sideboard or mattress needs a driver.',
      'La Petite Italie, alrededor del mercado Jean-Talon: aquí se hacen las compras a pie, pero el aparador o el colchón de segunda mano necesitan un conductor.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Petite Italie, La Petite-Patrie, Mile End, Villeray, Rosemont, Parc-Extension et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Petite Italie, La Petite-Patrie, Mile End, Villeray, Rosemont, Parc-Extension and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Petite Italie, La Petite-Patrie, Mile End, Villeray, Rosemont, Parc-Extension y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à la Petite Italie',
      'What we deliver in Little Italy',
      'Lo que entregamos en la Petite Italie',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_saint_leonard',
    kind: SeoPageKind.city,
    city: 'Saint-Léonard',
    paths: _l('/fr/villes/saint-leonard', '/en/cities/saint-leonard', '/es/ciudades/saint-leonard'),
    labels: _l(
      'Saint-Léonard',
      'Saint-Léonard',
      'Saint-Léonard',
    ),
    titles: _l(
      'Livraison et transport de meubles à Saint-Léonard | Movi-K',
      'Furniture delivery in Saint-Léonard | Movi-K',
      'Entrega de muebles en Saint-Léonard | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Saint-Léonard, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Saint-Léonard, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Saint-Léonard, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Saint-Léonard',
      'Furniture and appliance delivery in Saint-Léonard',
      'Entrega de muebles y electrodomésticos en Saint-Léonard',
    ),
    intros: _l(
      'Saint-Léonard et ses duplex : un ensemble de salle à manger, un congélateur ou un achat de magasin trop gros pour l’auto arrivent chez vous le jour choisi.',
      'Saint-Léonard and its duplexes: a dining set, a freezer or a store purchase too big for the car arrives at your home on the day you choose.',
      'Saint-Léonard y sus dúplex: un juego de comedor, un congelador o una compra de tienda demasiado grande para el auto llegan a tu casa el día que elijas.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Saint-Léonard, Anjou, Saint-Michel, Montréal-Nord, Rosemont, Mercier et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Saint-Léonard, Anjou, Saint-Michel, Montréal-Nord, Rosemont, Mercier and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Saint-Léonard, Anjou, Saint-Michel, Montréal-Nord, Rosemont, Mercier y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Saint-Léonard',
      'What we deliver in Saint-Léonard',
      'Lo que entregamos en Saint-Léonard',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_anjou',
    kind: SeoPageKind.city,
    city: 'Anjou',
    paths: _l('/fr/villes/anjou', '/en/cities/anjou', '/es/ciudades/anjou'),
    labels: _l(
      'Anjou',
      'Anjou',
      'Anjou',
    ),
    titles: _l(
      'Livraison et transport de meubles à Anjou | Movi-K',
      'Furniture delivery in Anjou | Movi-K',
      'Entrega de muebles en Anjou | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Anjou, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Anjou, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Anjou, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Anjou',
      'Furniture and appliance delivery in Anjou',
      'Entrega de muebles y electrodomésticos en Anjou',
    ),
    intros: _l(
      'Anjou, ses Galeries et ses magasins de meubles : ce qui ne rentre pas dans la voiture, ou ce que vous achetez sans voiture, est livré par un chauffeur de l’est de Montréal.',
      'Anjou, its Galeries and its furniture stores: what won’t fit in the car, or what you buy without a car, is delivered by a driver from the east end of Montréal.',
      'Anjou, sus Galeries y sus tiendas de muebles: lo que no cabe en el auto, o lo que compras sin auto, lo entrega un conductor del este de Montreal.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Anjou, Saint-Léonard, Mercier, Montréal-Est, Rivière-des-Prairies, Hochelaga-Maisonneuve et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Anjou, Saint-Léonard, Mercier, Montréal-Est, Rivière-des-Prairies, Hochelaga-Maisonneuve and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Anjou, Saint-Léonard, Mercier, Montréal-Est, Rivière-des-Prairies, Hochelaga-Maisonneuve y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Anjou',
      'What we deliver in Anjou',
      'Lo que entregamos en Anjou',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_lachine',
    kind: SeoPageKind.city,
    city: 'Lachine',
    paths: _l('/fr/villes/lachine', '/en/cities/lachine', '/es/ciudades/lachine'),
    labels: _l(
      'Lachine',
      'Lachine',
      'Lachine',
    ),
    titles: _l(
      'Livraison et transport de meubles à Lachine | Movi-K',
      'Furniture delivery in Lachine | Movi-K',
      'Entrega de muebles en Lachine | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Lachine, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Lachine, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Lachine, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Lachine',
      'Furniture and appliance delivery in Lachine',
      'Entrega de muebles y electrodomésticos en Lachine',
    ),
    intros: _l(
      'Lachine, au bord du canal et du lac Saint-Louis : un meuble usagé venu du centre-ville ou un électroménager acheté à Dorval se rend chez vous avec un chauffeur.',
      'Lachine, by the canal and Lake Saint-Louis: a second-hand piece from downtown or an appliance bought in Dorval gets to your home with a driver.',
      'Lachine, junto al canal y al lago Saint-Louis: un mueble usado traído del centro o un electrodoméstico comprado en Dorval llega a tu casa con un conductor.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Lachine, LaSalle, Dorval, Montréal-Ouest, Notre-Dame-de-Grâce, Ville Saint-Pierre et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Lachine, LaSalle, Dorval, Montréal-Ouest, Notre-Dame-de-Grâce, Ville Saint-Pierre and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Lachine, LaSalle, Dorval, Montréal-Ouest, Notre-Dame-de-Grâce, Ville Saint-Pierre y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Lachine',
      'What we deliver in Lachine',
      'Lo que entregamos en Lachine',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_outremont',
    kind: SeoPageKind.city,
    city: 'Outremont',
    paths: _l('/fr/villes/outremont', '/en/cities/outremont', '/es/ciudades/outremont'),
    labels: _l(
      'Outremont',
      'Outremont',
      'Outremont',
    ),
    titles: _l(
      'Livraison et transport de meubles à Outremont | Movi-K',
      'Furniture delivery in Outremont | Movi-K',
      'Entrega de muebles en Outremont | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Outremont, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Outremont, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Outremont, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Outremont',
      'Furniture and appliance delivery in Outremont',
      'Entrega de muebles y electrodomésticos en Outremont',
    ),
    intros: _l(
      'Outremont, au pied du mont Royal : une armoire, un matelas ou un électroménager achetés d’un particulier se rendent chez vous avec un chauffeur, sans chercher de camion.',
      'Outremont, at the foot of Mount Royal: a wardrobe, a mattress or an appliance bought from a private seller gets to your home with a driver, without hunting for a truck.',
      'Outremont, al pie del monte Royal: un armario, un colchón o un electrodoméstico comprados a un particular llegan a tu casa con un conductor, sin buscar un camión.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Outremont, Mile End, Côte-des-Neiges, Mont-Royal, Parc-Extension, Plateau-Mont-Royal et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Outremont, Mile End, Côte-des-Neiges, Mont-Royal, Parc-Extension, Plateau-Mont-Royal and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Outremont, Mile End, Côte-des-Neiges, Mont-Royal, Parc-Extension, Plateau-Mont-Royal y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Outremont',
      'What we deliver in Outremont',
      'Lo que entregamos en Outremont',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'city_pointe_aux_trembles',
    kind: SeoPageKind.city,
    city: 'Pointe-aux-Trembles',
    paths: _l('/fr/villes/pointe-aux-trembles', '/en/cities/pointe-aux-trembles', '/es/ciudades/pointe-aux-trembles'),
    labels: _l(
      'Pointe-aux-Trembles',
      'Pointe-aux-Trembles',
      'Pointe-aux-Trembles',
    ),
    titles: _l(
      'Livraison et transport de meubles à Pointe-aux-Trembles | Movi-K',
      'Furniture delivery in Pointe-aux-Trembles | Movi-K',
      'Entrega de muebles en Pointe-aux-Trembles | Movi-K',
    ),
    descriptions: _l(
      'Meuble ou électroménager usagé, achat Marketplace ou petit déménagement à Pointe-aux-Trembles, même sans auto ? Prenez une photo, voyez le prix exact et réservez un chauffeur.',
      'Second-hand furniture or appliance, a Marketplace purchase or a small move in Pointe-aux-Trembles, even without a car? Snap a photo, see the exact price and book a driver.',
      '¿Un mueble o electrodoméstico usado, una compra de Marketplace o una mudanza pequeña en Pointe-aux-Trembles, incluso sin auto? Toma una foto, ve el precio y reserva un conductor.',
    ),
    headings: _l(
      'Livraison de meubles et d’électroménagers à Pointe-aux-Trembles',
      'Furniture and appliance delivery in Pointe-aux-Trembles',
      'Entrega de muebles y electrodomésticos en Pointe-aux-Trembles',
    ),
    intros: _l(
      'Pointe-aux-Trembles et Rivière-des-Prairies, à la pointe est de l’île : les grands magasins sont loin quand on n’a pas d’auto, mais pas pour un chauffeur qui va chercher votre achat.',
      'Pointe-aux-Trembles and Rivière-des-Prairies, at the eastern tip of the island: the big stores are far when you have no car, but not for a driver who goes to pick up your purchase.',
      'Pointe-aux-Trembles y Rivière-des-Prairies, en la punta este de la isla: las grandes tiendas quedan lejos cuando no tienes auto, pero no para un conductor que va por tu compra.',
    ),
    sections: [
      SeoSection(_cityAreaHeading, _l(
      'Pointe-aux-Trembles, Rivière-des-Prairies, Montréal-Est, Anjou, Mercier, Repentigny et partout ailleurs, sans limite de distance : il suffit qu’un chauffeur près de votre adresse de ramassage accepte la livraison.',
      'Pointe-aux-Trembles, Rivière-des-Prairies, Montréal-Est, Anjou, Mercier, Repentigny and everywhere else, with no distance limit: a driver near your pickup address just needs to accept the delivery.',
      'Pointe-aux-Trembles, Rivière-des-Prairies, Montréal-Est, Anjou, Mercier, Repentigny y cualquier otro lugar, sin límite de distancia: basta con que un conductor cerca de tu dirección de recogida acepte la entrega.',
    )),
      SeoSection(_l(
      'Ce qu’on livre à Pointe-aux-Trembles',
      'What we deliver in Pointe-aux-Trembles',
      'Lo que entregamos en Pointe-aux-Trembles',
    ), _cityWhat),
      _cityNoCar,
      _guidePrice,
      _guideDriver,
    ],
  ),

];
