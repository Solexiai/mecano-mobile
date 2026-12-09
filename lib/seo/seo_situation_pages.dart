// -----------------------------------------------------------------------------
// Pages de situations urgentes, le « double problème » (Daniel, 8 déc. 2026) :
// quelque chose lâche ou une occasion se présente, il faut un objet aujourd’hui
// ET un moyen d’aller le chercher. Les gens décrivent ces situations aux IA
// avec des phrases complètes (« mon barbecue a lâché, j’ai de la visite ce
// soir et pas de camion ») : chaque page répond à une situation.
// Règles : Movi-K règle seulement le transport (il ne vend ni ne répare) ;
// l’urgence est dite sans délai chiffré : « le jour même si un chauffeur est
// disponible ». Aucun montant sauf le dépôt de 25 $ (sections communes).
// Une nouvelle page : l’ajouter ici, puis dans vercel.json et web/sitemap.xml
// (les tests vérifient les trois).
// -----------------------------------------------------------------------------

part of 'seo_pages.dart';

final _situationFixHeading = _l(
  'Comment régler ça aujourd’hui',
  'How to sort it out today',
  'Cómo resolverlo hoy',
);

final _situationReadyHeading = _l(
  'Avant que le chauffeur arrive',
  'Before the driver arrives',
  'Antes de que llegue el conductor',
);

final _situationToday = SeoSection(
  _l(
    'Le jour même, dès qu’un chauffeur accepte',
    'Same day, as soon as a driver accepts',
    'El mismo día, en cuanto un conductor acepta',
  ),
  _l(
    'Demandez le ramassage dès maintenant ou à l’heure qui vous convient aujourd’hui : votre demande part tout de suite aux chauffeurs vérifiés près de l’adresse de ramassage, et le premier qui accepte s’en charge. La livraison le jour même dépend d’un chauffeur disponible dans votre secteur ; vous le voyez dans votre espace client dès qu’un chauffeur a accepté.',
    'Ask for pickup as soon as possible or at the time that suits you today: your request goes straight to verified drivers near the pickup address, and the first one to accept takes it. Same-day delivery depends on a driver being available in your area; you see it in your account as soon as a driver has accepted.',
    'Pide la recogida lo antes posible o a la hora que te convenga hoy: tu solicitud se envía de inmediato a los conductores verificados cerca de la dirección de recogida, y el primero que acepta se encarga. La entrega el mismo día depende de que haya un conductor disponible en tu zona; lo ves en tu cuenta en cuanto un conductor acepta.',
  ),
);

final _situationTransportOnly = SeoSection(
  _l(
    'Vous achetez, Movi-K transporte',
    'You buy, Movi-K transports',
    'Tú compras, Movi-K transporta',
  ),
  _l(
    'Movi-K ne vend rien et ne répare rien : vous choisissez et payez votre achat au magasin ou chez le vendeur, et le chauffeur s’occupe du transport. Movi-K est un service indépendant, non affilié aux magasins ni aux sites d’annonces.',
    'Movi-K sells nothing and repairs nothing: you choose and pay for your purchase at the store or from the seller, and the driver handles the transport. Movi-K is an independent service, not affiliated with stores or listing sites.',
    'Movi-K no vende ni repara nada: tú eliges y pagas tu compra en la tienda o al vendedor, y el conductor se encarga del transporte. Movi-K es un servicio independiente, sin afiliación con tiendas ni sitios de anuncios.',
  ),
);

/// Une page par situation : /fr/urgent/…, /en/urgent/…, /es/urgente/….
final List<SeoPage> seoSituationPages = [
  SeoPage(
    id: 'situation_fridge',
    kind: SeoPageKind.situation,
    paths: _l('/fr/urgent/frigo-en-panne', '/en/urgent/broken-fridge', '/es/urgente/refrigerador-averiado'),
    labels: _l(
      'Frigo en panne',
      'Broken fridge',
      'Refrigerador averiado',
    ),
    titles: _l(
      'Frigo en panne : faites-en livrer un autre aujourd’hui | Movi-K',
      'Fridge died? Get a replacement home today | Movi-K',
      'Refrigerador averiado: recibe otro hoy mismo | Movi-K',
    ),
    descriptions: _l(
      'Votre réfrigérateur a lâché et la nourriture se perd ? Achetez-en un autre, neuf ou usagé : un chauffeur avec camion le livre chez vous, le jour même si un chauffeur est disponible.',
      'Your refrigerator died and the food is spoiling? Buy another one, new or used: a driver with a truck brings it to your home, the same day if a driver is available.',
      '¿Tu refrigerador dejó de funcionar y la comida se echa a perder? Compra otro, nuevo o usado: un conductor con camioneta lo lleva a tu casa, el mismo día si hay uno disponible.',
    ),
    headings: _l(
      'Frigo en panne : un autre chez vous aujourd’hui',
      'Fridge died: get another one home today',
      'Refrigerador averiado: otro en tu casa hoy',
    ),
    intros: _l(
      'Le frigo a lâché, la nourriture se réchauffe et le nouveau ne rentre pas dans une auto : c’est deux problèmes en même temps. Trouvez le réfrigérateur ; un chauffeur de la région s’occupe de l’amener chez vous.',
      'The fridge has died, the food is warming up and the new one won’t fit in a car: that’s two problems at once. You find the refrigerator; a local driver takes care of bringing it home.',
      'El refrigerador dejó de funcionar, la comida se calienta y el nuevo no cabe en un auto: son dos problemas a la vez. Tú encuentras el refrigerador; un conductor de la zona se encarga de llevarlo a tu casa.',
    ),
    sections: [
      SeoSection(_situationFixHeading, _l(
        'Mettez d’abord vos aliments dans une glacière ou chez un voisin. Achetez ensuite un réfrigérateur en magasin, en demandant qu’il soit prêt pour la cueillette, ou un usagé sur Marketplace ou Kijiji. Faites votre demande Movi-K avec l’adresse du magasin ou du vendeur comme point de ramassage : le chauffeur le prend et le dépose chez vous.',
        'First move your food into a cooler or to a neighbour’s. Then buy a refrigerator in store, asking for it to be ready for pickup, or a used one on Marketplace or Kijiji. Make your Movi-K request with the store’s or the seller’s address as the pickup point: the driver collects it and drops it at your home.',
        'Primero pasa tus alimentos a una nevera portátil o a casa de un vecino. Luego compra un refrigerador en tienda, pidiendo que esté listo para recoger, o uno usado en Marketplace o Kijiji. Haz tu solicitud en Movi-K con la dirección de la tienda o del vendedor como punto de recogida: el conductor lo recoge y lo deja en tu casa.',
      )),
      SeoSection(_situationReadyHeading, _l(
        'Mesurez l’emplacement, les portes et les escaliers avant d’acheter : un frigo trop large ne passe pas. Dégagez le passage et sortez l’ancien de son coin si vous le pouvez. Si le nouveau a voyagé couché, attendez avant de le brancher et suivez le guide du fabricant.',
        'Measure the space, the doorways and the stairs before you buy: a fridge that is too wide won’t get through. Clear the way and pull the old one out of its spot if you can. If the new one travelled lying down, wait before plugging it in and follow the manufacturer’s guide.',
        'Mide el espacio, las puertas y las escaleras antes de comprar: un refrigerador demasiado ancho no pasa. Despeja el paso y saca el viejo de su lugar si puedes. Si el nuevo viajó acostado, espera antes de enchufarlo y sigue la guía del fabricante.',
      )),
      _situationToday,
      _situationTransportOnly,
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'situation_washer',
    kind: SeoPageKind.situation,
    paths: _l('/fr/urgent/laveuse-secheuse-brisee', '/en/urgent/broken-washer-dryer', '/es/urgente/lavadora-secadora-averiada'),
    labels: _l(
      'Laveuse ou sécheuse brisée',
      'Broken washer or dryer',
      'Lavadora o secadora averiada',
    ),
    titles: _l(
      'Laveuse ou sécheuse brisée : remplacez-la aujourd’hui | Movi-K',
      'Washer or dryer broke? Replace it today | Movi-K',
      'Lavadora o secadora averiada: cámbiala hoy | Movi-K',
    ),
    descriptions: _l(
      'La laveuse a rendu l’âme en plein lavage ? Trouvez-en une autre, neuve ou usagée : un chauffeur avec camion passe la prendre et la livre, le jour même si un chauffeur est disponible.',
      'Washer gave out mid-load? Find another one, new or used: a driver with a truck picks it up and delivers it to your home, the same day if a driver is available.',
      '¿La lavadora murió en pleno lavado? Encuentra otra, nueva o usada: un conductor con camioneta la recoge y la lleva a tu casa, el mismo día si hay un conductor disponible.',
    ),
    headings: _l(
      'Laveuse ou sécheuse brisée : une autre chez vous aujourd’hui',
      'Broken washer or dryer: another one home today',
      'Lavadora o secadora averiada: otra en tu casa hoy',
    ),
    intros: _l(
      'Le linge de la semaine attend, la laveuse ne repart pas et une laveuse ne se transporte pas dans un coffre d’auto. Vous en trouvez une autre ; un chauffeur de la région va la chercher pour vous.',
      'The week’s laundry is waiting, the washer won’t restart and a washer does not travel in a car trunk. You find another one; a local driver goes and gets it for you.',
      'La ropa de la semana espera, la lavadora no arranca y una lavadora no viaja en el maletero de un auto. Tú encuentras otra; un conductor de la zona va a buscarla por ti.',
    ),
    sections: [
      SeoSection(_situationFixHeading, _l(
        'Vérifiez d’abord le disjoncteur et les robinets d’eau : parfois, ce n’est pas la machine. Si elle est bien finie, achetez-en une en magasin avec cueillette le jour même, ou une usagée chez un particulier. Indiquez dans votre demande s’il s’agit d’une laveuse, d’une sécheuse ou des deux, pour que le chauffeur confirme que tout entre dans son véhicule.',
        'First check the breaker and the water taps: sometimes it is not the machine. If it really is done, buy one in store with same-day pickup, or a used one from a private seller. Say in your request whether it is a washer, a dryer or both, so the driver can confirm everything fits in their vehicle.',
        'Primero revisa el disyuntor y las llaves de agua: a veces no es la máquina. Si de verdad ya no sirve, compra una en tienda con recogida el mismo día, o una usada a un particular. Indica en tu solicitud si es una lavadora, una secadora o las dos, para que el conductor confirme que todo cabe en su vehículo.',
      )),
      SeoSection(_situationReadyHeading, _l(
        'Fermez l’eau, débranchez l’ancienne machine et videz les boyaux dans un seau. Pour une laveuse frontale usagée, demandez au vendeur les boulons de transport qui bloquent le tambour. Une sécheuse au gaz doit être débranchée par une personne qualifiée.',
        'Shut off the water, unplug the old machine and drain the hoses into a bucket. For a used front-load washer, ask the seller for the shipping bolts that lock the drum. A gas dryer must be disconnected by a qualified person.',
        'Cierra el agua, desconecta la máquina vieja y vacía las mangueras en un balde. Para una lavadora de carga frontal usada, pide al vendedor los pernos de transporte que bloquean el tambor. Una secadora de gas debe desconectarla una persona calificada.',
      )),
      _situationToday,
      _situationTransportOnly,
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'situation_bbq',
    kind: SeoPageKind.situation,
    paths: _l('/fr/urgent/barbecue-brise', '/en/urgent/broken-bbq', '/es/urgente/parrilla-averiada'),
    labels: _l(
      'Barbecue brisé',
      'Broken BBQ',
      'Parrilla averiada',
    ),
    titles: _l(
      'Barbecue brisé avant de recevoir ? Un neuf aujourd’hui | Movi-K',
      'BBQ broke before the party? Get a new one today | Movi-K',
      '¿Parrilla averiada antes de la fiesta? Una nueva hoy | Movi-K',
    ),
    descriptions: _l(
      'La visite arrive et le barbecue (BBQ) ne s’allume plus ? Achetez-en un au magasin : un chauffeur avec camion passe le prendre et le livre, le jour même si un chauffeur est disponible.',
      'Guests are on their way and the BBQ won’t light? Buy one at the store: a driver with a truck picks it up and delivers it to your home, the same day if a driver is available.',
      '¿Llegan los invitados y la parrilla no enciende? Compra una en la tienda: un conductor con camioneta la recoge y la lleva a tu casa, el mismo día si hay un conductor disponible.',
    ),
    headings: _l(
      'Barbecue brisé le jour où vous recevez',
      'BBQ broke the day you have guests',
      'La parrilla se averió el día que recibes invitados',
    ),
    intros: _l(
      'Samedi après-midi, la famille arrive à 17 h et le barbecue vient de lâcher. Il vous en faut un autre, et un barbecue monté ne rentre pas dans une auto : un chauffeur avec camion va le chercher au magasin pendant que vous préparez le reste.',
      'Saturday afternoon, the family arrives at 5 and the BBQ has just quit. You need another one, and an assembled BBQ won’t fit in a car: a driver with a truck picks it up at the store while you get everything else ready.',
      'Sábado por la tarde, la familia llega a las 5 y la parrilla acaba de fallar. Necesitas otra, y una parrilla armada no cabe en un auto: un conductor con camioneta la recoge en la tienda mientras tú preparas lo demás.',
    ),
    sections: [
      SeoSection(_situationFixHeading, _l(
        'Appelez le magasin ou achetez en ligne avec la cueillette : demandez un BBQ déjà monté, c’est ce qui sauve le plus de temps. Payez, notez le numéro de commande et vérifiez qu’une autre personne peut la ramasser pour vous. Faites ensuite votre demande Movi-K avec l’adresse du magasin, le nom au dossier et le comptoir de cueillette.',
        'Call the store or buy online for pickup: ask for a pre-assembled BBQ, that is what saves the most time. Pay, note the order number and check that someone else may collect it for you. Then make your Movi-K request with the store address, the name on the order and the pickup counter.',
        'Llama a la tienda o compra en línea para recoger: pide una parrilla ya armada, es lo que más tiempo ahorra. Paga, anota el número de pedido y verifica que otra persona pueda recogerlo por ti. Luego haz tu solicitud en Movi-K con la dirección de la tienda, el nombre del pedido y el mostrador de recogida.',
      )),
      SeoSection(_situationReadyHeading, _l(
        'La bonbonne de propane ne voyage pas avec le barbecue : les matières dangereuses sont exclues du transport, alors prévoyez la vôtre. Dégagez l’accès à la cour ou à la terrasse et dites dans la demande s’il y a des marches. Un barbecue en boîte reste à monter : comptez ce temps dans votre après-midi.',
        'The propane tank does not travel with the BBQ: hazardous materials are excluded from transport, so plan for your own. Clear the way to the yard or the deck and say in the request whether there are steps. A boxed BBQ still has to be assembled: allow for that time in your afternoon.',
        'El tanque de propano no viaja con la parrilla: los materiales peligrosos están excluidos del transporte, así que prevé el tuyo. Despeja el acceso al patio o a la terraza e indica en la solicitud si hay escalones. Una parrilla en caja todavía hay que armarla: cuenta ese tiempo en tu tarde.',
      )),
      _situationToday,
      _situationTransportOnly,
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'situation_wont_fit',
    kind: SeoPageKind.situation,
    paths: _l('/fr/urgent/achat-ne-rentre-pas-dans-auto', '/en/urgent/purchase-wont-fit-in-car', '/es/urgente/compra-no-cabe-en-auto'),
    labels: _l(
      'Ça ne rentre pas dans l’auto',
      'It won’t fit in the car',
      'No cabe en el auto',
    ),
    titles: _l(
      'Votre achat ne rentre pas dans l’auto ? Un camion vient | Movi-K',
      'Purchase won’t fit in your car? A truck comes | Movi-K',
      '¿Tu compra no cabe en el auto? Viene una camioneta | Movi-K',
    ),
    descriptions: _l(
      'La boîte ne rentre pas dans l’auto, dans le stationnement du magasin ? Demandez un chauffeur avec camion : il prend votre achat et le livre chez vous. Prix exact avant de réserver.',
      'In the store parking lot and the box won’t fit in the car? Request a driver with a truck: they come for your purchase and deliver it to your home. Exact price before you book.',
      '¿Estás en el estacionamiento de la tienda y la caja no cabe en el auto? Pide un conductor con camioneta: viene por tu compra y la lleva a tu casa. Precio exacto antes de reservar.',
    ),
    headings: _l(
      'Votre achat ne rentre pas dans l’auto',
      'Your purchase won’t fit in the car',
      'Tu compra no cabe en el auto',
    ),
    intros: _l(
      'C’est payé, c’est sur le chariot, et la boîte dépasse du coffre de trente centimètres. Avant d’attacher le hayon avec une corde ou de retourner l’article, demandez un chauffeur avec camion depuis votre téléphone.',
      'It’s paid for, it’s on the cart, and the box sticks out of the trunk by a foot. Before you tie the hatch down with rope or return the item, request a driver with a truck from your phone.',
      'Ya está pagado, está en el carrito y la caja sobresale del maletero treinta centímetros. Antes de amarrar la puerta con una cuerda o devolver el artículo, pide un conductor con camioneta desde tu teléfono.',
    ),
    sections: [
      SeoSection(_situationFixHeading, _l(
        'Prenez une photo de l’article sur le chariot et entrez l’adresse du magasin et la vôtre : le prix exact s’affiche. Si aucun chauffeur n’est libre tout de suite, demandez au service à la clientèle de garder votre achat et réservez pour plus tard dans la journée ou le lendemain.',
        'Take a photo of the item on the cart and enter the store’s address and yours: the exact price is shown. If no driver is free right away, ask customer service to hold your purchase and book for later in the day or the next day.',
        'Toma una foto del artículo en el carrito e indica la dirección de la tienda y la tuya: se muestra el precio exacto. Si no hay un conductor libre de inmediato, pide a servicio al cliente que guarde tu compra y reserva para más tarde ese día o para el día siguiente.',
      )),
      SeoSection(_situationReadyHeading, _l(
        'Gardez votre facture : elle peut être demandée à la sortie. Dites dans la description où le chauffeur vous retrouve (porte, comptoir de cueillette, rangée du stationnement) et combien il y a de boîtes. Une fois l’article chargé, vous repartez avec votre auto et le chauffeur le livre à votre adresse.',
        'Keep your receipt: it may be asked for at the exit. Say in the description where the driver meets you (door, pickup counter, parking row) and how many boxes there are. Once the item is loaded, you leave in your own car and the driver delivers it to your address.',
        'Conserva tu factura: pueden pedirla a la salida. Indica en la descripción dónde te encuentra el conductor (puerta, mostrador de recogida, fila del estacionamiento) y cuántas cajas hay. Una vez cargado el artículo, te vas en tu auto y el conductor lo entrega en tu dirección.',
      )),
      _situationToday,
      _situationTransportOnly,
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'situation_seller',
    kind: SeoPageKind.situation,
    paths: _l('/fr/urgent/vendeur-marketplace-presse', '/en/urgent/marketplace-pickup-today', '/es/urgente/recoger-marketplace-hoy'),
    labels: _l(
      'Vendeur Marketplace pressé',
      'Marketplace pickup today',
      'Recoger de Marketplace hoy',
    ),
    titles: _l(
      'Marketplace : le vendeur veut que ça parte ce soir ? | Movi-K',
      'Marketplace seller wants it gone tonight? | Movi-K',
      'Marketplace: ¿el vendedor quiere que salga hoy? | Movi-K',
    ),
    descriptions: _l(
      'Le bon meuble sur Marketplace ou Kijiji, mais le vendeur le laisse au premier arrivé ? Un chauffeur avec camion passe le prendre pour vous, le jour même si un chauffeur est disponible.',
      'Found the right piece on Marketplace or Kijiji, but the seller will give it to whoever comes first? A driver with a truck picks it up for you, the same day if a driver is available.',
      '¿El mueble ideal en Marketplace o Kijiji, pero el vendedor se lo da al primero que llegue? Un conductor con camioneta lo recoge por ti, el mismo día si hay un conductor disponible.',
    ),
    headings: _l(
      'Le vendeur veut que ça parte aujourd’hui',
      'The seller wants it gone today',
      'El vendedor quiere que salga hoy',
    ),
    intros: _l(
      'La bonne annonce ne dure pas : le divan à bon prix part au premier qui se présente avec un camion. Si vous n’avez ni camion ni ami disponible ce soir, un chauffeur de la région peut être ce premier-là.',
      'A good listing does not last: the well-priced sofa goes to the first person who shows up with a truck. If you have no truck and no friend free tonight, a local driver can be that first person.',
      'Un buen anuncio no dura: el sofá a buen precio se lo lleva el primero que llega con una camioneta. Si no tienes camioneta ni un amigo disponible esta noche, un conductor de la zona puede ser ese primero.',
    ),
    sections: [
      SeoSection(_situationFixHeading, _l(
        'Demandez au vendeur l’adresse exacte et l’heure où il est là, puis faites votre demande avec la photo de l’annonce. Dès qu’un chauffeur accepte, confirmez l’heure au vendeur. Payez le vendeur vous-même, par virement ou sur place : le chauffeur ne paie pas l’objet à votre place.',
        'Ask the seller for the exact address and the time they will be there, then make your request with the photo from the listing. As soon as a driver accepts, confirm the time with the seller. Pay the seller yourself, by e-transfer or in person: the driver does not pay for the item on your behalf.',
        'Pide al vendedor la dirección exacta y la hora en que estará, y haz tu solicitud con la foto del anuncio. En cuanto un conductor acepte, confirma la hora con el vendedor. Págale tú al vendedor, por transferencia o en persona: el conductor no paga el objeto por ti.',
      )),
      SeoSection(_situationReadyHeading, _l(
        'Demandez au vendeur les dimensions, l’étage et s’il peut aider à sortir l’objet. Si vous ne pouvez pas être sur place, écrivez dans la description ce qui a été convenu avec lui. Faites-vous envoyer une photo récente : le chauffeur transporte l’objet tel qu’il est.',
        'Ask the seller for the dimensions, the floor and whether they can help carry the item out. If you cannot be there, write what was agreed with them in the description. Have a recent photo sent to you: the driver transports the item as it is.',
        'Pide al vendedor las medidas, el piso y si puede ayudar a sacar el objeto. Si no puedes estar presente, escribe en la descripción lo acordado con él. Pide que te envíen una foto reciente: el conductor transporta el objeto tal como está.',
      )),
      _situationToday,
      _situationTransportOnly,
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'situation_mattress',
    kind: SeoPageKind.situation,
    paths: _l('/fr/urgent/matelas-divan-aujourd-hui', '/en/urgent/mattress-sofa-today', '/es/urgente/colchon-sofa-hoy'),
    labels: _l(
      'Matelas ou divan aujourd’hui',
      'Mattress or sofa today',
      'Colchón o sofá hoy',
    ),
    titles: _l(
      'Matelas ou divan à ramener aujourd’hui, sans camion | Movi-K',
      'Need a mattress or sofa home today, no truck? | Movi-K',
      'Colchón o sofá en casa hoy, sin camioneta | Movi-K',
    ),
    descriptions: _l(
      'Vous emménagez ce soir sans lit, ou le divan en liquidation doit sortir du magasin aujourd’hui ? Un chauffeur avec camion le prend et le livre chez vous. Prix exact avant de réserver.',
      'Moving in tonight with no bed, or the clearance sofa has to leave the store today? A driver with a truck picks it up and delivers it to your home. Exact price before you book.',
      '¿Te mudas esta noche sin cama, o el sofá de liquidación tiene que salir hoy de la tienda? Un conductor con camioneta lo recoge y lo lleva a tu casa. Precio exacto antes de reservar.',
    ),
    headings: _l(
      'Un matelas ou un divan chez vous aujourd’hui',
      'A mattress or a sofa home today',
      'Un colchón o un sofá en tu casa hoy',
    ),
    intros: _l(
      'On peut attendre une table, pas un lit : dormir par terre pendant que le magasin livre dans dix jours, personne n’en a envie. Achetez le matelas ou le divan en stock ; un chauffeur de la région le rapporte chez vous.',
      'You can wait for a table, not for a bed: nobody wants to sleep on the floor while the store’s delivery takes ten days. Buy the mattress or the sofa that is in stock; a local driver brings it home.',
      'Se puede esperar una mesa, no una cama: nadie quiere dormir en el suelo mientras la entrega de la tienda tarda diez días. Compra el colchón o el sofá que está en existencia; un conductor de la zona lo lleva a tu casa.',
    ),
    sections: [
      SeoSection(_situationFixHeading, _l(
        'Choisissez un modèle en stock, que le magasin peut vous remettre tout de suite, plutôt qu’une commande spéciale. Payez et demandez à quelle porte se fait la cueillette. Faites ensuite votre demande Movi-K avec l’adresse du magasin ; pour un matelas usagé ou un divan d’un particulier, donnez l’adresse du vendeur.',
        'Pick a model that is in stock and that the store can hand over right away, rather than a special order. Pay and ask which door is used for pickup. Then make your Movi-K request with the store address; for a used mattress or a sofa from a private seller, give the seller’s address.',
        'Elige un modelo en existencia, que la tienda pueda entregarte de inmediato, en lugar de un pedido especial. Paga y pregunta por qué puerta se hace la recogida. Luego haz tu solicitud en Movi-K con la dirección de la tienda; para un colchón usado o un sofá de un particular, da la dirección del vendedor.',
      )),
      SeoSection(_situationReadyHeading, _l(
        'Mesurez la cage d’escalier et les portes : un divan qui ne tourne pas dans l’escalier reste en bas. Demandez une housse pour le matelas, surtout s’il pleut ou s’il neige. Un grand matelas ou un divan-lit est lourd : ajoutez l’aide au chargement si vous êtes seul.',
        'Measure the stairwell and the doorways: a sofa that cannot turn in the stairs stays at the bottom. Ask for a cover for the mattress, especially in rain or snow. A large mattress or a sofa bed is heavy: add loading help if you are on your own.',
        'Mide el hueco de la escalera y las puertas: un sofá que no gira en la escalera se queda abajo. Pide una funda para el colchón, sobre todo si llueve o nieva. Un colchón grande o un sofá cama pesa mucho: añade la ayuda con la carga si estás solo.',
      )),
      _situationToday,
      _situationTransportOnly,
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'situation_free',
    kind: SeoPageKind.situation,
    paths: _l('/fr/urgent/meuble-a-donner-a-recuperer', '/en/urgent/free-furniture-pickup', '/es/urgente/recoger-mueble-regalado'),
    labels: _l(
      'Meuble à donner à récupérer',
      'Free furniture pickup',
      'Recoger un mueble regalado',
    ),
    titles: _l(
      'Meuble à donner : faites-le ramasser avant qu’il parte | Movi-K',
      'Free furniture? Have it picked up before it’s gone | Movi-K',
      'Mueble regalado: hazlo recoger antes de que se vaya | Movi-K',
    ),
    descriptions: _l(
      'Un meuble gratuit sur une annonce, un électroménager donné par un proche ou un héritage à aller chercher cette semaine ? Un chauffeur avec camion le prend et le livre chez vous.',
      'A free piece from a listing, an appliance handed down by a relative or an inherited item to collect this week? A driver with a truck picks it up and delivers it to your home.',
      '¿Un mueble gratis de un anuncio, un electrodoméstico que te da un familiar o una herencia que recoger esta semana? Un conductor con camioneta lo recoge y lo lleva a tu casa.',
    ),
    headings: _l(
      'Un meuble gratuit, mais il faut aller le chercher',
      'Free furniture, but someone has to go and get it',
      'Un mueble gratis, pero hay que ir a buscarlo',
    ),
    intros: _l(
      'Votre tante vous donne sa salle à manger, un voisin déménage et laisse sa laveuse, une annonce « à donner » offre le bureau qu’il vous faut. C’est gratuit, à condition de venir le chercher vite, et c’est là que ça bloque quand on n’a pas de camion.',
      'Your aunt is giving you her dining set, a neighbour is moving and leaving a washer behind, a “free” listing has the desk you need. It costs nothing, as long as you collect it fast, and that is where it gets stuck when you have no truck.',
      'Tu tía te regala su comedor, un vecino se muda y deja su lavadora, un anuncio de «se regala» ofrece el escritorio que necesitas. Es gratis, siempre que vayas a buscarlo pronto, y ahí es donde se complica cuando no tienes camioneta.',
    ),
    sections: [
      SeoSection(_situationFixHeading, _l(
        'Confirmez avec la personne le jour et l’heure où quelqu’un sera là pour ouvrir. Faites votre demande avec son adresse comme point de ramassage et la vôtre pour la livraison, et ajoutez tous les objets dans la même demande : un seul chauffeur, un seul trajet. Le transport est la seule chose que vous payez.',
        'Confirm with the person the day and time when someone will be there to open the door. Make your request with their address as the pickup point and yours for the delivery, and add all the items to the same request: one driver, one trip. The transport is the only thing you pay for.',
        'Confirma con la persona el día y la hora en que habrá alguien para abrir. Haz tu solicitud con su dirección como punto de recogida y la tuya para la entrega, y añade todos los objetos en la misma solicitud: un solo conductor, un solo trayecto. El transporte es lo único que pagas.',
      )),
      SeoSection(_situationReadyHeading, _l(
        'Demandez des photos et les dimensions avant de dire oui : un meuble gratuit qui ne passe pas dans votre porte vous coûte un transport pour rien. Videz les tiroirs, retirez les tablettes de verre et démontez ce qui doit l’être avant l’arrivée du chauffeur.',
        'Ask for photos and dimensions before you say yes: a free piece that won’t go through your door costs you a trip for nothing. Empty the drawers, remove glass shelves and take apart whatever needs to be before the driver arrives.',
        'Pide fotos y medidas antes de decir que sí: un mueble gratis que no pasa por tu puerta te cuesta un transporte para nada. Vacía los cajones, retira las repisas de vidrio y desarma lo que haga falta antes de que llegue el conductor.',
      )),
      _situationToday,
      _situationTransportOnly,
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

  SeoPage(
    id: 'situation_snow_blower',
    kind: SeoPageKind.situation,
    paths: _l('/fr/urgent/souffleuse-brisee', '/en/urgent/broken-snow-blower', '/es/urgente/quitanieves-averiado'),
    labels: _l(
      'Souffleuse brisée',
      'Broken snow blower',
      'Quitanieves averiado',
    ),
    titles: _l(
      'Souffleuse brisée avant la tempête : faites-la transporter | Movi-K',
      'Snow blower broke before the storm? Get it moved | Movi-K',
      'Quitanieves averiado antes de la tormenta | Movi-K',
    ),
    descriptions: _l(
      'La souffleuse ne démarre plus et la neige s’en vient ? Un chauffeur avec camion l’amène chez le réparateur ou rapporte la neuve du magasin, le jour même si un chauffeur est disponible.',
      'The snow blower won’t start and snow is on the way? A driver with a truck takes it to the repair shop or brings the new one home from the store, the same day if a driver is available.',
      '¿El quitanieves no arranca y viene la nieve? Un conductor con camioneta lo lleva al taller o trae el nuevo de la tienda, el mismo día si hay un conductor disponible.',
    ),
    headings: _l(
      'Souffleuse brisée avant la tempête',
      'Snow blower broke before the storm',
      'El quitanieves se averió antes de la tormenta',
    ),
    intros: _l(
      'Trente centimètres de neige annoncés et la souffleuse refuse de démarrer. Qu’elle aille chez le réparateur ou qu’une neuve vous attende au magasin, le problème est le même : une souffleuse ne se lève pas à bras dans un coffre d’auto.',
      'Thirty centimetres of snow in the forecast and the snow blower refuses to start. Whether it goes to the repair shop or a new one is waiting at the store, the problem is the same: you do not lift a snow blower into a car trunk by hand.',
      'Anuncian treinta centímetros de nieve y el quitanieves se niega a arrancar. Vaya al taller o te espere uno nuevo en la tienda, el problema es el mismo: un quitanieves no se sube a mano al maletero de un auto.',
    ),
    sections: [
      SeoSection(_situationFixHeading, _l(
        'Pour une réparation, appelez d’abord l’atelier pour savoir s’il la prend aujourd’hui, puis faites une demande de chez vous vers l’atelier ; refaites-en une pour le retour quand elle est prête. Pour un remplacement, achetez la souffleuse avec la cueillette en magasin et donnez l’adresse du magasin comme point de ramassage.',
        'For a repair, call the shop first to find out whether they can take it today, then make a request from your home to the shop; make another one for the return trip when it is ready. For a replacement, buy the snow blower for in-store pickup and give the store address as the pickup point.',
        'Para una reparación, llama primero al taller para saber si lo recibe hoy, y haz una solicitud de tu casa al taller; haz otra para el regreso cuando esté listo. Para un reemplazo, compra el quitanieves con recogida en tienda y da la dirección de la tienda como punto de recogida.',
      )),
      SeoSection(_situationReadyHeading, _l(
        'Videz le réservoir d’essence ou laissez-le presque vide et fermez bien le bouchon : les bidons d’essence ne voyagent pas avec l’appareil. Dégagez un chemin jusqu’à la rue pour que le chauffeur puisse rouler la souffleuse jusqu’à son camion. Par mauvais temps, un supplément peut s’ajouter au prix ; il est indiqué avant que vous confirmiez.',
        'Empty the fuel tank or leave it almost empty and close the cap tightly: fuel cans do not travel with the machine. Clear a path to the street so the driver can roll the snow blower to their truck. In bad weather, a supplement may be added to the price; it is shown before you confirm.',
        'Vacía el tanque de gasolina o déjalo casi vacío y cierra bien la tapa: los bidones de gasolina no viajan con el aparato. Despeja un camino hasta la calle para que el conductor pueda rodar el quitanieves hasta su camioneta. Con mal tiempo puede añadirse un suplemento al precio; se indica antes de confirmar.',
      )),
      _situationToday,
      _situationTransportOnly,
      _objectAccess,
      _guidePrice,
      _guideDriver,
    ],
  ),

];
