/// Movi-k translation dictionary — French (default), English, Spanish.
/// Structured as a flat key -> {locale: value} map to keep all UI text
/// centralized and avoid hardcoded mixed-language strings in widgets.
class AppStrings {
  AppStrings._();

  static const Map<String, Map<String, String>> _t = {
    // ---------- App ----------
    'app_name': {'fr': 'Movi-k', 'en': 'Movi-k', 'es': 'Movi-k'},
    'tagline': {
      'fr': 'Livrer. Réparer. Là où vous êtes.',
      'en': 'Move it. Fix it. Wherever you are.',
      'es': 'Mover. Reparar. Donde estés.',
    },
    // ---------- Nav ----------
    'nav_home': {'fr': 'Accueil', 'en': 'Home', 'es': 'Inicio'},
    'nav_delivery': {'fr': 'Livraison', 'en': 'Delivery', 'es': 'Entrega'},
    'nav_mechanic': {
      'fr': 'Mécanicien mobile',
      'en': 'Mobile Mechanic',
      'es': 'Mecánico móvil',
    },
    'nav_become_provider': {
      'fr': 'Devenir fournisseur',
      'en': 'Become a Provider',
      'es': 'Convertirse en proveedor',
    },
    'nav_become_driver': {
      'fr': 'Devenir chauffeur',
      'en': 'Become a Driver',
      'es': 'Convertirse en conductor',
    },
    'nav_become_mechanic': {
      'fr': 'Devenir mécanicien',
      'en': 'Become a Mobile Mechanic',
      'es': 'Convertirse en mecánico',
    },
    'nav_pricing': {'fr': 'Tarifs', 'en': 'Pricing', 'es': 'Precios'},
    'nav_safety': {'fr': 'Sécurité', 'en': 'Safety', 'es': 'Seguridad'},
    'nav_faq': {'fr': 'FAQ', 'en': 'FAQ', 'es': 'Preguntas'},
    'nav_about': {'fr': 'À propos', 'en': 'About', 'es': 'Acerca de'},
    'nav_contact': {'fr': 'Contact', 'en': 'Contact', 'es': 'Contacto'},
    'nav_how_it_works': {
      'fr': 'Comment ça marche',
      'en': 'How it works',
      'es': 'Cómo funciona',
    },
    'nav_sign_in': {'fr': 'Connexion', 'en': 'Sign In', 'es': 'Iniciar sesión'},
    'nav_get_started': {
      'fr': 'Commencer',
      'en': 'Get Started',
      'es': 'Comenzar',
    },
    'nav_dashboard': {
      'fr': 'Tableau de bord',
      'en': 'Dashboard',
      'es': 'Panel',
    },
    'nav_my_requests': {
      'fr': 'Mes demandes',
      'en': 'My Requests',
      'es': 'Mis solicitudes',
    },
    'nav_my_bookings': {
      'fr': 'Mes réservations',
      'en': 'My Bookings',
      'es': 'Mis reservas',
    },
    'nav_messages': {'fr': 'Messages', 'en': 'Messages', 'es': 'Mensajes'},
    'nav_saved_addresses': {
      'fr': 'Adresses enregistrées',
      'en': 'Saved Addresses',
      'es': 'Direcciones guardadas',
    },
    'nav_favourites': {'fr': 'Favoris', 'en': 'Favourites', 'es': 'Favoritos'},
    'nav_profile': {'fr': 'Profil', 'en': 'Profile', 'es': 'Perfil'},
    'nav_settings': {
      'fr': 'Paramètres',
      'en': 'Settings',
      'es': 'Configuración',
    },
    'nav_logout': {'fr': 'Déconnexion', 'en': 'Logout', 'es': 'Cerrar sesión'},
    'nav_available_jobs': {
      'fr': 'Accueil',
      'en': 'Home',
      'es': 'Inicio',
    },
    'nav_calendar': {'fr': 'Calendrier', 'en': 'Calendar', 'es': 'Calendario'},
    'nav_my_services': {
      'fr': 'Mes services',
      'en': 'My Services',
      'es': 'Mis servicios',
    },
    'nav_my_vehicle': {
      'fr': 'Mon véhicule',
      'en': 'My Vehicle',
      'es': 'Mi vehículo',
    },
    'nav_service_area': {
      'fr': 'Zone de service',
      'en': 'Service Area',
      'es': 'Área de servicio',
    },
    'nav_earnings': {'fr': 'Revenus', 'en': 'Earnings', 'es': 'Ganancias'},
    'nav_reviews': {'fr': 'Avis', 'en': 'Reviews', 'es': 'Reseñas'},
    'nav_documents': {'fr': 'Documents', 'en': 'Documents', 'es': 'Documentos'},
    'nav_admin': {
      'fr': 'Administration',
      'en': 'Admin',
      'es': 'Administración',
    },
    'nav_provider_space': {
      'fr': 'Espace fournisseur',
      'en': 'Provider area',
      'es': 'Espacio de proveedor',
    },

    // ---------- Home ----------
    'home_hero_headline': {
      'fr': 'Livrer. Réparer. Là où vous êtes.',
      'en': 'Move it. Fix it. Wherever you are.',
      'es': 'Mover. Reparar. Donde estés.',
    },
    'home_hero_subheadline': {
      'fr':
          'Faites livrer un gros objet ou faites venir un mécanicien directement à votre véhicule.',
      'en':
          'Book a trusted local driver for a large delivery or have a mobile mechanic come directly to your vehicle.',
      'es':
          'Reserva un conductor local de confianza para una entrega grande o haz que un mecánico móvil venga directamente a tu vehículo.',
    },
    'home_cta_need_service': {
      'fr': "J'ai besoin d'un service",
      'en': 'I need a service',
      'es': 'Necesito un servicio',
    },
    'home_cta_offer_service': {
      'fr': 'Je veux offrir mes services',
      'en': 'I want to offer my services',
      'es': 'Quiero ofrecer mis servicios',
    },

    'home_card_delivery_title': {
      'fr': "J'ai besoin d'une livraison",
      'en': 'I need a delivery',
      'es': 'Necesito una entrega',
    },
    'home_card_delivery_desc': {
      'fr':
          "Avez-vous acheté quelque chose qui ne rentre pas dans votre véhicule? Trouvez un chauffeur local de confiance avec le bon véhicule.",
      'en':
          'Bought something that does not fit in your vehicle? Find a trusted local driver with the right vehicle.',
      'es':
          '¿Compraste algo que no cabe en tu vehículo? Encuentra un conductor local de confianza con el vehículo adecuado.',
    },
    'home_card_delivery_cta': {
      'fr': 'Trouver un chauffeur',
      'en': 'Find a Driver',
      'es': 'Encontrar un conductor',
    },
    'home_card_delivery_cta2': {
      'fr': 'Devenir chauffeur',
      'en': 'Become a Driver',
      'es': 'Convertirse en conductor',
    },

    'home_card_mechanic_title': {
      'fr': "J'ai besoin d'un mécanicien mobile",
      'en': 'I need a mobile mechanic',
      'es': 'Necesito un mecánico móvil',
    },
    'home_card_mechanic_desc': {
      'fr':
          'Problème de véhicule? Réservez un mécanicien mobile qualifié qui vient chez vous, au travail ou sur la route.',
      'en':
          'Vehicle problem? Book a qualified mobile mechanic who comes to your home, workplace or roadside location.',
      'es':
          '¿Problema con el vehículo? Reserva un mecánico móvil calificado que viene a tu casa, trabajo o carretera.',
    },
    'home_card_mechanic_cta': {
      'fr': 'Trouver un mécanicien',
      'en': 'Find a Mechanic',
      'es': 'Encontrar un mecánico',
    },
    'home_card_mechanic_cta2': {
      'fr': 'Devenir mécanicien mobile',
      'en': 'Become a Mobile Mechanic',
      'es': 'Convertirse en mecánico móvil',
    },

    'home_examples': {'fr': 'Exemples', 'en': 'Examples', 'es': 'Ejemplos'},

    'home_final_headline': {
      'fr': 'Une plateforme. Deux services locaux essentiels.',
      'en': 'One platform. Two essential local services.',
      'es': 'Una plataforma. Dos servicios locales esenciales.',
    },
    'home_final_sub': {
      'fr':
          "Que vous ayez besoin de faire livrer un gros objet ou d'envoyer un mécanicien à votre véhicule, Movi-k vous aide à trouver le bon fournisseur local.",
      'en':
          'Whether you need a large item delivered or a mechanic sent to your vehicle, Movi-k helps you find the right local provider.',
      'es':
          'Ya sea que necesites entregar un artículo grande o enviar un mecánico a tu vehículo, Movi-k te ayuda a encontrar el proveedor local adecuado.',
    },
    'home_final_cta1': {
      'fr': 'Demander un service',
      'en': 'Request a Service',
      'es': 'Solicitar un servicio',
    },
    'home_final_cta2': {
      'fr': 'Devenir fournisseur',
      'en': 'Become a Provider',
      'es': 'Convertirse en proveedor',
    },
    'home_trust_statement': {
      'fr':
          'Fournisseurs locaux. Profils transparents. Réservations flexibles.',
      'en': 'Local providers. Transparent profiles. Flexible bookings.',
      'es': 'Proveedores locales. Perfiles transparentes. Reservas flexibles.',
    },

    // ---------- Common ----------
    'common_next': {'fr': 'Suivant', 'en': 'Next', 'es': 'Siguiente'},
    'common_back': {'fr': 'Retour', 'en': 'Back', 'es': 'Atrás'},
    'common_submit': {'fr': 'Envoyer', 'en': 'Submit', 'es': 'Enviar'},
    'common_cancel': {'fr': 'Annuler', 'en': 'Cancel', 'es': 'Cancelar'},
    'common_confirm': {'fr': 'Confirmer', 'en': 'Confirm', 'es': 'Confirmar'},
    'common_save': {'fr': 'Enregistrer', 'en': 'Save', 'es': 'Guardar'},
    'common_continue': {'fr': 'Continuer', 'en': 'Continue', 'es': 'Continuar'},
    'common_optional': {'fr': 'optionnel', 'en': 'optional', 'es': 'opcional'},
    'common_required': {'fr': 'requis', 'en': 'required', 'es': 'requerido'},
    'common_coming_soon': {
      'fr': 'Bientôt disponible',
      'en': 'Coming soon',
      'es': 'Próximamente',
    },
    'common_demo_data': {
      'fr': 'Données de démonstration',
      'en': 'Demonstration data',
      'es': 'Datos de demostración',
    },
    'common_loading': {
      'fr': 'Chargement…',
      'en': 'Loading…',
      'es': 'Cargando…',
    },
    'common_error': {
      'fr': 'Une erreur est survenue',
      'en': 'An error occurred',
      'es': 'Ocurrió un error',
    },
    // Phase 7, Bloc X (X-10) — message générique affiché quand un kill
    // switch serveur (system_config/runtime_flags) refuse une action. Ne
    // révèle JAMAIS le nom du flag, sa valeur, ni le fonctionnement interne
    // — voir functions/src/lib/runtimeFlags.ts (KILL_SWITCH_ERROR_CODE).
    'service_temporarily_unavailable': {
      'fr':
          'Service temporairement indisponible. Merci de réessayer plus tard.',
      'en': 'Service temporarily unavailable. Please try again later.',
      'es':
          'Servicio temporalmente no disponible. Inténtelo de nuevo más tarde.',
    },
    'common_empty': {
      'fr': "Rien à afficher pour l'instant",
      'en': 'Nothing to show yet',
      'es': 'Nada que mostrar todavía',
    },
    'common_retry': {'fr': 'Réessayer', 'en': 'Retry', 'es': 'Reintentar'},
    // Bloc K2 (K2-3) : connecteur date/heure localisé, ex. "12/01/2026 à 14:30"
    // (fr) / "01/12/2026 at 2:30 PM"-style (en, connecteur seul ici) / "a las" (es).
    'datetime_connector_at': {'fr': 'à', 'en': 'at', 'es': 'a las'},
    'common_see_all': {'fr': 'Tout voir', 'en': 'See all', 'es': 'Ver todo'},
    'common_load_more': {
      'fr': 'Afficher plus',
      'en': 'Load more',
      'es': 'Mostrar más',
    },
    'common_upload_photo': {
      'fr': 'Ajouter des photos',
      'en': 'Upload photos',
      'es': 'Subir fotos',
    },
    'common_yes': {'fr': 'Oui', 'en': 'Yes', 'es': 'Sí'},
    'common_no': {'fr': 'Non', 'en': 'No', 'es': 'No'},

    // ---------- Auth ----------
    'auth_welcome': {
      'fr': 'Bienvenue sur Movi-k',
      'en': 'Welcome to Movi-k',
      'es': 'Bienvenido a Movi-k',
    },
    'auth_email': {
      'fr': 'Adresse courriel',
      'en': 'Email address',
      'es': 'Correo electrónico',
    },
    'auth_full_name': {
      'fr': 'Nom complet',
      'en': 'Full name',
      'es': 'Nombre completo',
    },
    'auth_phone': {
      'fr': 'Numéro de téléphone',
      'en': 'Phone number',
      'es': 'Número de teléfono',
    },
    'auth_send_link': {
      'fr': 'Envoyer le lien magique',
      'en': 'Send magic link',
      'es': 'Enviar enlace mágico',
    },
    'auth_magic_link_desc': {
      'fr':
          'Nous vous envoyons un lien sécurisé sans mot de passe pour vous connecter.',
      'en': 'We send you a secure passwordless link to sign in.',
      'es': 'Te enviamos un enlace seguro sin contraseña para iniciar sesión.',
    },
    'auth_check_inbox': {
      'fr': 'Vérifiez votre boîte de réception',
      'en': 'Check your inbox',
      'es': 'Revisa tu bandeja de entrada',
    },
    'auth_demo_notice': {
      'fr':
          "Mode démonstration : la connexion se fait localement sur cet appareil, sans envoi réel de courriel.",
      'en':
          'Demo mode: sign-in happens locally on this device, no real email is sent.',
      'es':
          'Modo demo: el inicio de sesión ocurre localmente en este dispositivo, no se envía correo real.',
    },
    'auth_choose_role': {
      'fr': 'Choisissez votre profil',
      'en': 'Choose your role',
      'es': 'Elige tu perfil',
    },
    'auth_role_customer': {'fr': 'Client', 'en': 'Customer', 'es': 'Cliente'},
    'auth_role_driver': {'fr': 'Chauffeur', 'en': 'Driver', 'es': 'Conductor'},
    'auth_role_mechanic': {
      'fr': 'Mécanicien mobile',
      'en': 'Mobile mechanic',
      'es': 'Mecánico móvil',
    },
    'auth_continue_as': {
      'fr': 'Continuer en tant que',
      'en': 'Continue as',
      'es': 'Continuar como',
    },
    'auth_logged_in_as': {
      'fr': 'Connecté en tant que',
      'en': 'Logged in as',
      'es': 'Conectado como',
    },
    'auth_password': {
      'fr': 'Mot de passe',
      'en': 'Password',
      'es': 'Contraseña',
    },
    // CLI-01 / DRV-08 (2026-10-28) : mot de passe oublié.
    'auth_forgot_password': {
      'fr': 'Mot de passe oublié ?',
      'en': 'Forgot your password?',
      'es': '¿Olvidó su contraseña?',
    },
    'auth_reset_title': {
      'fr': 'Réinitialiser le mot de passe',
      'en': 'Reset your password',
      'es': 'Restablecer la contraseña',
    },
    'auth_reset_body': {
      'fr': 'Nous vous enverrons un courriel avec un lien pour choisir un nouveau mot de passe.',
      'en': 'We will email you a link to choose a new password.',
      'es': 'Le enviaremos un correo con un enlace para elegir una nueva contraseña.',
    },
    'auth_reset_send': {
      'fr': 'Envoyer le lien',
      'en': 'Send the link',
      'es': 'Enviar el enlace',
    },
    'auth_reset_sent': {
      'fr': 'Si un compte existe pour cette adresse, un courriel vient de partir. Vérifiez aussi vos courriels indésirables.',
      'en': 'If an account exists for this address, an email is on its way. Check your spam folder too.',
      'es': 'Si existe una cuenta con esta dirección, acabamos de enviar un correo. Revise también el correo no deseado.',
    },
    'auth_cancel': {
      'fr': 'Annuler',
      'en': 'Cancel',
      'es': 'Cancelar',
    },
    // 2026-11-22 : arrivée depuis la demande de livraison (prix à voir).
    'auth_booking_title': {
      'fr': 'Créez votre compte pour voir votre prix',
      'en': 'Create your account to see your price',
      'es': 'Crea tu cuenta para ver tu precio',
    },
    'auth_booking_subtitle': {
      'fr': 'Votre demande est conservée. Il ne reste que votre nom, votre courriel et un mot de passe : le prix s’affiche tout de suite après.',
      'en': 'Your request is saved. Just your name, email and a password: your price shows right after.',
      'es': 'Tu solicitud está guardada. Solo tu nombre, correo y una contraseña: el precio aparece enseguida.',
    },
    'auth_intro_subtitle': {
      'fr': 'Connectez-vous ou créez un compte Movi-K pour continuer.',
      'en': 'Sign in or create a Movi-K account to continue.',
      'es': 'Inicia sesión o crea una cuenta Movi-K para continuar.',
    },
    'auth_sign_in': {
      'fr': 'Se connecter',
      'en': 'Sign in',
      'es': 'Iniciar sesión',
    },
    'auth_create_account': {
      'fr': 'Créer un compte',
      'en': 'Create an account',
      'es': 'Crear una cuenta',
    },
    'auth_create_my_account': {
      'fr': 'Créer mon compte',
      'en': 'Create my account',
      'es': 'Crear mi cuenta',
    },
    'auth_driver_redirect_message': {
      'fr':
          "Le parcours chauffeur a son propre formulaire d'inscription complet.",
      'en': 'The driver journey has its own complete sign-up form.',
      'es':
          'El proceso de conductor tiene su propio formulario de registro completo.',
    },
    'auth_mechanic_redirect_message': {
      'fr':
          "Le parcours mécanicien mobile a son propre formulaire d'inscription.",
      'en': 'The mobile mechanic journey has its own sign-up form.',
      'es':
          'El proceso de mecánico móvil tiene su propio formulario de registro.',
    },
    'auth_error_missing_credentials': {
      'fr': 'Courriel et mot de passe requis.',
      'en': 'Email and password are required.',
      'es': 'Correo electrónico y contraseña son obligatorios.',
    },
    'auth_error_missing_name': {
      'fr': 'Le nom complet est requis.',
      'en': 'Full name is required.',
      'es': 'El nombre completo es obligatorio.',
    },
    'auth_error_generic': {
      'fr': 'Une erreur est survenue. Réessayez.',
      'en': 'An error occurred. Please try again.',
      'es': 'Ocurrió un error. Inténtelo de nuevo.',
    },

    // ---------- Delivery ----------
    'delivery_hero_headline': {
      'fr':
          "Besoin de transporter quelque chose? On trouve le bon chauffeur local.",
      'en': "Need something moved? We'll find the right local driver.",
      'es': '¿Necesitas mover algo? Encontramos al conductor local adecuado.',
    },
    'delivery_hero_sub': {
      'fr':
          "Pas de camion? Pas de remorque? Aucun problème. Décrivez ce qui doit être transporté et choisissez un fournisseur disponible.",
      'en':
          "No pickup? No trailer? No problem. Describe what needs to be transported and choose an available provider.",
      'es':
          '¿Sin camioneta? ¿Sin remolque? No hay problema. Describe qué necesitas transportar y elige un proveedor disponible.',
    },
    'delivery_step1_title': {
      'fr': "Informations sur l'objet",
      'en': 'Item information',
      'es': 'Información del artículo',
    },
    'delivery_step2_title': {
      'fr': 'Emplacements',
      'en': 'Locations',
      'es': 'Ubicaciones',
    },
    'delivery_step3_title': {
      'fr': 'Fournisseurs disponibles',
      'en': 'Provider matching',
      'es': 'Proveedores disponibles',
    },
    'delivery_step4_title': {
      'fr': 'Réservation',
      'en': 'Booking',
      'es': 'Reserva',
    },

    'delivery_item_category': {
      'fr': "Catégorie d'objet",
      'en': 'Item category',
      'es': 'Categoría de artículo',
    },
    'delivery_item_description': {
      'fr': 'Description',
      'en': 'Description',
      'es': 'Descripción',
    },
    'delivery_item_dimensions': {
      'fr': 'Dimensions approximatives',
      'en': 'Approximate dimensions',
      'es': 'Dimensiones aproximadas',
    },
    'delivery_item_weight': {
      'fr': 'Poids approximatif',
      'en': 'Approximate weight',
      'es': 'Peso aproximado',
    },
    'delivery_item_quantity': {
      'fr': 'Quantité',
      'en': 'Quantity',
      'es': 'Cantidad',
    },
    // Bloc L (L-1) : labels accessibles pour les boutons +/- icon-only de
    // quantité (aucun texte visible sinon, nécessaire pour lecteur d'écran).
    'delivery_item_quantity_decrease': {
      'fr': 'Diminuer la quantité',
      'en': 'Decrease quantity',
      'es': 'Disminuir cantidad',
    },
    'delivery_item_quantity_increase': {
      'fr': 'Augmenter la quantité',
      'en': 'Increase quantity',
      'es': 'Aumentar cantidad',
    },
    'delivery_item_stairs': {
      'fr': 'Escaliers, ascenseur ou manutention spéciale',
      'en': 'Stairs, elevator or special handling',
      'es': 'Escaleras, ascensor o manejo especial',
    },
    'delivery_item_loading_help': {
      'fr': "Aide au chargement nécessaire",
      'en': 'Loading assistance needed',
      'es': 'Ayuda de carga necesaria',
    },
    'delivery_item_unloading_help': {
      'fr': 'Aide au déchargement nécessaire',
      'en': 'Unloading assistance needed',
      'es': 'Ayuda de descarga necesaria',
    },
    'delivery_item_bulky': {
      'fr': 'Objet volumineux',
      'en': 'Bulky item',
      'es': 'Objeto voluminoso',
    },
    'delivery_breakdown_base': {
      'fr': 'Valeur de base de la mission',
      'en': 'Mission base value',
      'es': 'Valor base de la misión',
    },
    'delivery_breakdown_service_fee': {
      'fr': 'Frais de service',
      'en': 'Service fee',
      'es': 'Tarifa de servicio',
    },
    'delivery_breakdown_tax': {'fr': 'Taxes', 'en': 'Taxes', 'es': 'Impuestos'},
    'delivery_breakdown_discount': {
      'fr': 'Remise',
      'en': 'Discount',
      'es': 'Descuento',
    },

    'delivery_pickup_address': {
      'fr': "Adresse d'enlèvement",
      'en': 'Pickup address',
      'es': 'Dirección de recogida',
    },
    'delivery_dropoff_address': {
      'fr': 'Adresse de livraison',
      'en': 'Delivery address',
      'es': 'Dirección de entrega',
    },
    'delivery_pref_date': {
      'fr': 'Date préférée',
      'en': 'Preferred date',
      'es': 'Fecha preferida',
    },
    'delivery_pref_time': {
      'fr': 'Plage horaire préférée',
      'en': 'Preferred time window',
      'es': 'Horario preferido',
    },
    'delivery_contact_instructions': {
      'fr': 'Instructions de contact',
      'en': 'Contact instructions',
      'es': 'Instrucciones de contacto',
    },
    'delivery_access_details': {
      'fr': "Détails d'accès",
      'en': 'Access details',
      'es': 'Detalles de acceso',
    },
    'delivery_extra_stop': {
      'fr': 'Arrêt additionnel (optionnel)',
      'en': 'Optional additional stop',
      'es': 'Parada adicional (opcional)',
    },

    'delivery_find_drivers': {
      'fr': 'Chauffeurs disponibles',
      'en': 'Available drivers',
      'es': 'Conductores disponibles',
    },
    'delivery_confirm_request': {
      'fr': 'Confirmer la demande',
      'en': 'Confirm Request',
      'es': 'Confirmar solicitud',
    },

    'delivery_status_submitted': {
      'fr': 'Demande envoyée',
      'en': 'Request submitted',
      'es': 'Solicitud enviada',
    },
    'delivery_status_awaiting': {
      'fr': 'En attente de réponse du fournisseur',
      'en': 'Awaiting provider response',
      'es': 'Esperando respuesta del proveedor',
    },
    'delivery_status_accepted': {
      'fr': 'Acceptée',
      'en': 'Accepted',
      'es': 'Aceptada',
    },
    'delivery_status_on_the_way': {
      'fr': 'Le fournisseur est en route',
      'en': 'Provider on the way',
      'es': 'El proveedor está en camino',
    },
    'delivery_status_pickup_done': {
      'fr': 'Enlèvement complété',
      'en': 'Pickup completed',
      'es': 'Recogida completada',
    },
    'delivery_status_in_progress': {
      'fr': 'Livraison en cours',
      'en': 'Delivery in progress',
      'es': 'Entrega en progreso',
    },
    'delivery_status_delivered': {
      'fr': 'Livré',
      'en': 'Delivered',
      'es': 'Entregado',
    },
    'delivery_status_cancelled': {
      'fr': 'Annulée',
      'en': 'Cancelled',
      'es': 'Cancelada',
    },
    'delivery_status_disputed': {
      'fr': 'En litige',
      'en': 'Disputed',
      'es': 'En disputa',
    },

    // ---------- Mission status (MissionStatus — flux Firebase réel) ----------
    'mission_status_draft': {
      'fr': 'Brouillon',
      'en': 'Draft',
      'es': 'Borrador',
    },
    'mission_status_quoted': {
      'fr': 'Prix calculé',
      'en': 'Price calculated',
      'es': 'Precio calculado',
    },
    'mission_status_searchingdriver': {
      'fr': 'Recherche d\'un chauffeur…',
      'en': 'Searching for a driver…',
      'es': 'Buscando un conductor…',
    },
    'mission_status_offered': {
      'fr': 'Proposée à des chauffeurs',
      'en': 'Offered to drivers',
      'es': 'Ofrecida a conductores',
    },
    'mission_status_assigned': {
      'fr': 'Chauffeur assigné',
      'en': 'Driver assigned',
      'es': 'Conductor asignado',
    },
    'mission_status_drivertopickup': {
      'fr': 'Chauffeur en route vers l\'enlèvement',
      'en': 'Driver heading to pickup',
      'es': 'Conductor en camino a la recogida',
    },
    'mission_status_arrivedatpickup': {
      'fr': 'Chauffeur arrivé à l\'enlèvement',
      'en': 'Driver arrived at pickup',
      'es': 'Conductor llegó a la recogida',
    },
    'mission_status_pickedup': {
      'fr': 'Objet(s) récupéré(s)',
      'en': 'Item(s) picked up',
      'es': 'Artículo(s) recogido(s)',
    },
    'mission_status_intransit': {
      'fr': 'En transit',
      'en': 'In transit',
      'es': 'En tránsito',
    },
    'mission_status_arrivedatdropoff': {
      'fr': 'Chauffeur arrivé à la livraison',
      'en': 'Driver arrived at dropoff',
      'es': 'Conductor llegó a la entrega',
    },
    'mission_status_delivered': {
      'fr': 'Livré',
      'en': 'Delivered',
      'es': 'Entregado',
    },
    'mission_status_completed': {
      'fr': 'Terminée',
      'en': 'Completed',
      'es': 'Completada',
    },
    'mission_status_cancelled': {
      'fr': 'Annulée',
      'en': 'Cancelled',
      'es': 'Cancelada',
    },
    'mission_status_disputed': {
      'fr': 'En litige',
      'en': 'Disputed',
      'es': 'En disputa',
    },
    'mission_status_refunded': {
      'fr': 'Remboursée',
      'en': 'Refunded',
      'es': 'Reembolsada',
    },
    'mission_status_paymentfailed': {
      'fr': 'Paiement refusé',
      'en': 'Payment declined',
      'es': 'Pago rechazado',
    },
    'mission_status_unknown': {
      'fr': 'Statut inconnu',
      'en': 'Unknown status',
      'es': 'Estado desconocido',
    },

    // ---------- Delivery flow (Firebase réel — Phase 4) ----------
    'delivery_login_required': {
      'fr': 'Connectez-vous pour créer une demande de livraison.',
      'en': 'Sign in to create a delivery request.',
      'es': 'Inicia sesión para crear una solicitud de entrega.',
    },
    'delivery_sign_in_button': {
      'fr': 'Se connecter',
      'en': 'Sign in',
      'es': 'Iniciar sesión',
    },
    'delivery_quote_login_required': {
      'fr':
          'Connectez-vous pour calculer votre prix et poursuivre la réservation.',
      'en': 'Sign in to calculate your price and continue your booking.',
      'es': 'Inicia sesión para calcular tu precio y continuar la reserva.',
    },
    'delivery_step_addresses_title': {
      'fr': 'Adresses',
      'en': 'Addresses',
      'es': 'Direcciones',
    },
    'delivery_step_vehicle_title': {
      'fr': 'Véhicule requis',
      'en': 'Required vehicle',
      'es': 'Vehículo requerido',
    },
    'delivery_step_quote_title': {
      'fr': 'Prix',
      'en': 'Price',
      'es': 'Precio',
    },
    // ---------- Adresse réelle + autocomplete + géocodage ----------
    // (MOVI-K — CORRECTION UX LIVRAISON) : remplace les anciens champs
    // séparés adresse/ville/code postal/latitude/longitude par un unique
    // champ d'adresse avec suggestions. `delivery_lat`/`delivery_lng`/
    // `delivery_coordinates_note` (SUPPRIMÉS) exposaient des données
    // techniques que le client ne doit jamais voir ni saisir.
    'delivery_address_needs_number': {
      'fr': 'Cette adresse n’a pas de numéro de porte. Ajoutez-le (ex. 150 Rue de Candiac) et choisissez la suggestion complète.',
      'en': 'This address has no street number. Add it (e.g. 150 Rue de Candiac) and pick the full suggestion.',
      'es': 'Esta dirección no tiene número de puerta. Agréguelo (p. ej. 150 Rue de Candiac) y elija la sugerencia completa.',
    },
    'delivery_address_guidance': {
      'fr':
          'Commencez à saisir une adresse et sélectionnez-la dans les suggestions.',
      'en': 'Start typing an address and select it from the suggestions.',
      'es':
          'Comience a escribir una dirección y selecciónela de las sugerencias.',
    },
    'delivery_address_no_suggestions': {
      'fr': 'Aucune suggestion trouvée pour cette adresse.',
      'en': 'No suggestions found for this address.',
      'es': 'No se encontraron sugerencias para esta dirección.',
    },
    'delivery_address_provider_unavailable': {
      'fr':
          'Service de recherche d\'adresse temporairement indisponible. Réessayez.',
      'en': 'Address search service temporarily unavailable. Please try again.',
      'es':
          'Servicio de búsqueda de direcciones temporalmente no disponible. Inténtalo de nuevo.',
    },
    'delivery_address_invalid_selection': {
      'fr': 'Veuillez sélectionner une adresse valide dans les suggestions.',
      'en': 'Please select a valid address from the suggestions.',
      'es': 'Por favor seleccione una dirección válida de las sugerencias.',
    },
    'delivery_required_vehicle': {
      'fr': 'Type de véhicule requis',
      'en': 'Required vehicle type',
      'es': 'Tipo de vehículo requerido',
    },
    'delivery_get_quote': {
      'fr': 'Obtenir un prix',
      'en': 'Get a price',
      'es': 'Obtener un precio',
    },
    'delivery_getting_quote': {
      'fr': 'Calcul du prix en cours…',
      'en': 'Calculating price…',
      'es': 'Calculando el precio…',
    },
    'delivery_quote_error': {
      'fr': 'Impossible de calculer le prix. Réessayez.',
      'en': 'Unable to calculate the price. Please try again.',
      'es': 'No se pudo calcular el precio. Inténtalo de nuevo.',
    },
    'delivery_quote_total': {
      'fr': 'Total estimé (prix officiel)',
      'en': 'Estimated total (official price)',
      'es': 'Total estimado (precio oficial)',
    },
    'delivery_quote_distance_note': {
      'fr': 'Distance et durée calculées selon un itinéraire routier réel.',
      'en': 'Distance and duration calculated from a real driving route.',
      'es':
          'Distancia y duración calculadas según una ruta real por carretera.',
    },
    'delivery_quote_expires_note': {
      'fr': 'Ce prix expire après un court délai — confirmez rapidement.',
      'en': 'This price expires after a short delay — confirm quickly.',
      'es':
          'Este precio expira después de un breve plazo — confirma rápidamente.',
    },
    'delivery_confirm_and_create': {
      'fr': 'Confirmer et créer la mission',
      'en': 'Confirm and create mission',
      'es': 'Confirmar y crear la misión',
    },
    'delivery_creating_mission': {
      'fr': 'Création de la mission…',
      'en': 'Creating mission…',
      'es': 'Creando misión…',
    },
    'delivery_mission_error': {
      'fr': 'La création de la mission a échoué. Réessayez.',
      'en': 'Mission creation failed. Please try again.',
      'es': 'La creación de la misión falló. Inténtalo de nuevo.',
    },
    'delivery_mission_created_title': {
      'fr': 'Mission créée !',
      'en': 'Mission created!',
      'es': '¡Misión creada!',
    },
    'delivery_searching_driver_desc': {
      'fr':
          'Nous recherchons un chauffeur disponible pour votre mission. Vous serez notifié dès qu\'un chauffeur l\'accepte.',
      'en':
          'We are searching for an available driver for your mission. You will be notified as soon as a driver accepts it.',
      'es':
          'Estamos buscando un conductor disponible para tu misión. Serás notificado en cuanto un conductor la acepte.',
    },
    'delivery_view_my_requests': {
      'fr': 'Voir mes demandes',
      'en': 'View my requests',
      'es': 'Ver mis solicitudes',
    },

    // ---------- Customer requests (temps réel) ----------
    'requests_title': {
      'fr': 'Mes demandes',
      'en': 'My requests',
      'es': 'Mis solicitudes',
    },
    'requests_filter_all': {'fr': 'Toutes', 'en': 'All', 'es': 'Todas'},
    'requests_filter_delivery': {
      'fr': 'Livraisons',
      'en': 'Deliveries',
      'es': 'Entregas',
    },
    'requests_filter_mechanic': {
      'fr': 'Mécanique',
      'en': 'Mechanic',
      'es': 'Mecánica',
    },
    'requests_loading': {
      'fr': 'Chargement de vos demandes…',
      'en': 'Loading your requests…',
      'es': 'Cargando tus solicitudes…',
    },
    'requests_error': {
      'fr': 'Impossible de charger vos demandes.',
      'en': 'Unable to load your requests.',
      'es': 'No se pudieron cargar tus solicitudes.',
    },
    'requests_retry': {'fr': 'Réessayer', 'en': 'Retry', 'es': 'Reintentar'},
    'requests_empty': {
      'fr': 'Rien à afficher pour l\'instant',
      'en': 'Nothing to show yet',
      'es': 'Nada que mostrar todavía',
    },
    'requests_track_driver': {
      'fr': 'Suivre le chauffeur',
      'en': 'Track driver',
      'es': 'Seguir al conductor',
    },

    'overview_greeting': {'fr': 'Bonjour', 'en': 'Hello', 'es': 'Hola'},
    'overview_subtitle': {
      'fr': 'Voici un résumé de votre activité sur Movi-K.',
      'en': 'Here is a summary of your activity on Movi-K.',
      'es': 'Aquí tienes un resumen de tu actividad en Movi-K.',
    },
    'overview_stat_total': {
      'fr': 'Demandes totales',
      'en': 'Total requests',
      'es': 'Solicitudes totales',
    },
    'overview_stat_active': {'fr': 'Actives', 'en': 'Active', 'es': 'Activas'},
    'overview_new_delivery': {
      'fr': 'Nouvelle livraison',
      'en': 'New delivery',
      'es': 'Nueva entrega',
    },
    'overview_new_mechanic': {
      'fr': 'Nouveau service mécanique',
      'en': 'New mechanic service',
      'es': 'Nuevo servicio mecánico',
    },
    'overview_recent_title': {
      'fr': 'Demandes récentes',
      'en': 'Recent requests',
      'es': 'Solicitudes recientes',
    },
    'overview_see_all': {'fr': 'Tout voir', 'en': 'See all', 'es': 'Ver todo'},
    'overview_empty_title': {
      'fr': 'Aucune demande pour le moment',
      'en': 'No requests yet',
      'es': 'Aún no hay solicitudes',
    },
    'overview_empty_cta': {
      'fr': 'Créer ma première demande',
      'en': 'Create my first request',
      'es': 'Crear mi primera solicitud',
    },
    'overview_loading': {
      'fr': 'Chargement…',
      'en': 'Loading…',
      'es': 'Cargando…',
    },

    // ---------- Driver jobs / active mission (Firebase réel) ----------
    'driver_jobs_title': {
      'fr': 'Demandes disponibles',
      'en': 'Available requests',
      'es': 'Solicitudes disponibles',
    },
    'driver_jobs_loading': {
      'fr': 'Recherche de missions disponibles…',
      'en': 'Looking for available missions…',
      'es': 'Buscando misiones disponibles…',
    },
    'driver_jobs_error': {
      'fr': 'Impossible de charger les demandes disponibles.',
      'en': 'Unable to load available requests.',
      'es': 'No se pudieron cargar las solicitudes disponibles.',
    },
    'driver_jobs_empty': {
      'fr': 'Aucune demande pour le moment. Restez « En service » : les nouvelles demandes de votre zone apparaîtront ici et vous recevrez une notification.',
      'en': 'No requests right now. Stay “On duty”: new requests in your area will appear here and you’ll get a notification.',
      'es': 'No hay solicitudes por ahora. Permanezca «En servicio»: las nuevas solicitudes de su zona aparecerán aquí y recibirá una notificación.',
    },
    'driver_jobs_accept': {'fr': 'Accepter', 'en': 'Accept', 'es': 'Aceptar'},
    'driver_jobs_accepting': {
      'fr': 'Acceptation en cours…',
      'en': 'Accepting…',
      'es': 'Aceptando…',
    },
    'driver_jobs_accept_error': {
      'fr':
          'Cette mission n\'est plus disponible (déjà acceptée par un autre chauffeur).',
      'en':
          'This mission is no longer available (already accepted by another driver).',
      'es':
          'Esta misión ya no está disponible (ya fue aceptada por otro conductor).',
    },
    'driver_jobs_offer_amount': {
      'fr': 'Montant offert',
      'en': 'Offer amount',
      'es': 'Monto ofrecido',
    },
    'driver_jobs_distance': {
      'fr': 'Distance estimée',
      'en': 'Estimated distance',
      'es': 'Distancia estimada',
    },
    // Accueil chauffeur « style Uber » (2026-11-06) : bouton GO, état de
    // service et cartes d'offre avec la part du chauffeur en évidence.
    'driver_home_go': {'fr': 'GO', 'en': 'GO', 'es': 'GO'},
    'driver_home_offline_title': {
      'fr': 'Vous êtes hors service',
      'en': 'You are off duty',
      'es': 'Está fuera de servicio',
    },
    'driver_home_offline_subtitle': {
      'fr': 'Appuyez sur GO pour recevoir des demandes de livraison.',
      'en': 'Tap GO to receive delivery requests.',
      'es': 'Pulse GO para recibir solicitudes de entrega.',
    },
    'driver_home_online_title': {
      'fr': 'Vous êtes en service',
      'en': 'You are on duty',
      'es': 'Está en servicio',
    },
    'driver_home_online_subtitle': {
      // 2026-11-28 : « en service » = connecté en direct (15 min sans signal
      // = hors service, voir endInactiveDriverService côté serveur).
      'fr': 'Les demandes de votre zone apparaissent ci-dessous. Gardez Movi-K ouvert : après 15 minutes sans signal, vous repassez hors service.',
      'en': 'Requests in your area appear below. Keep Movi-K open: after 15 minutes without a signal, you go back off duty.',
      'es': 'Las solicitudes de su zona aparecen abajo. Mantenga Movi-K abierto: tras 15 minutos sin señal, vuelve a estar fuera de servicio.',
    },
    'driver_home_on_mission_title': {
      'fr': 'Mission en cours',
      'en': 'Mission in progress',
      'es': 'Misión en curso',
    },
    'driver_home_on_mission_subtitle': {
      'fr': 'Terminez votre livraison pour recevoir de nouvelles demandes.',
      'en': 'Finish your delivery to receive new requests.',
      'es': 'Termine su entrega para recibir nuevas solicitudes.',
    },
    'driver_home_not_approved_subtitle': {
      'fr': 'Votre dossier doit être approuvé avant de passer en service.',
      'en': 'Your file must be approved before you can go on duty.',
      'es': 'Su expediente debe ser aprobado antes de ponerse en servicio.',
    },
    // 2026-11-28 (Daniel) : GO seulement une fois l'inscription terminée.
    'driver_home_documents_subtitle': {
      'fr': 'Vos documents doivent être validés avant de passer en service.',
      'en': 'Your documents must be validated before you can go on duty.',
      'es': 'Sus documentos deben ser validados antes de ponerse en servicio.',
    },
    'driver_home_payouts_subtitle': {
      'fr': 'Terminez la configuration de vos versements (onglet Profil) avant de passer en service.',
      'en': 'Finish setting up your payouts (Profile tab) before you can go on duty.',
      'es': 'Termine de configurar sus pagos (pestaña Perfil) antes de ponerse en servicio.',
    },
    'driver_home_go_offline': {
      'fr': 'Passer hors service',
      'en': 'Go off duty',
      'es': 'Salir de servicio',
    },
    'driver_home_today_earnings': {
      'fr': 'Aujourd’hui',
      'en': 'Today',
      'es': 'Hoy',
    },
    'driver_offer_new': {
      'fr': 'Nouvelle demande',
      'en': 'New request',
      'es': 'Nueva solicitud',
    },
    'driver_offer_your_share': {
      'fr': 'Votre part, versée par Stripe',
      'en': 'Your share, paid out by Stripe',
      'es': 'Su parte, pagada por Stripe',
    },
    'driver_offer_share_on_accept': {
      'fr': 'Votre part exacte s’affiche avant de confirmer',
      'en': 'Your exact share is shown before you confirm',
      'es': 'Su parte exacta se muestra antes de confirmar',
    },
    // Offre « qui sonne » plein écran (2026-11-09).
    'driver_offer_alert_for_you': {
      'fr': 'pour vous',
      'en': 'for you',
      'es': 'para usted',
    },
    'driver_offer_alert_amount_pending': {
      'fr': 'Nouvelle livraison près de vous',
      'en': 'New delivery near you',
      'es': 'Nueva entrega cerca de usted',
    },
    'driver_offer_alert_accept': {
      'fr': 'Accepter',
      'en': 'Accept',
      'es': 'Aceptar',
    },
    'driver_offer_alert_decline': {
      'fr': 'Refuser',
      'en': 'Decline',
      'es': 'Rechazar',
    },
    'driver_offer_alert_details': {
      'fr': 'Voir les détails',
      'en': 'See details',
      'es': 'Ver detalles',
    },
    'driver_offer_trip': {'fr': 'Trajet', 'en': 'Trip', 'es': 'Trayecto'},
    'driver_offer_duration': {
      'fr': 'Conduite',
      'en': 'Driving',
      'es': 'Conducción',
    },
    'driver_offer_vehicle': {
      'fr': 'Véhicule',
      'en': 'Vehicle',
      'es': 'Vehículo',
    },
    'driver_offer_pickup': {
      'fr': 'Ramassage',
      'en': 'Pickup',
      'es': 'Recogida',
    },
    'driver_offer_dropoff': {
      'fr': 'Livraison',
      'en': 'Drop-off',
      'es': 'Entrega',
    },
    // Livraison en cours en 3 étapes (phase 2, 2026-11-06).
    'driver_mission_step_1': {
      'fr': 'Étape 1 de 3 · Ramassage',
      'en': 'Step 1 of 3 · Pickup',
      'es': 'Paso 1 de 3 · Recogida',
    },
    'driver_mission_step_2': {
      'fr': 'Étape 2 de 3 · En route vers le client',
      'en': 'Step 2 of 3 · On the way to the customer',
      'es': 'Paso 2 de 3 · En camino al cliente',
    },
    'driver_mission_step_3': {
      'fr': 'Étape 3 de 3 · Livraison',
      'en': 'Step 3 of 3 · Drop-off',
      'es': 'Paso 3 de 3 · Entrega',
    },
    'driver_mission_payment_secured': {
      'fr': 'Paiement du client sécurisé',
      'en': 'Customer payment secured',
      'es': 'Pago del cliente asegurado',
    },
    'driver_mission_payment_hold_scheduled': {
      'fr': 'Dépôt reçu · le solde du client est réservé sur sa carte 4 jours avant le ramassage',
      'en': 'Deposit received · the customer’s balance is held on their card 4 days before pickup',
      'es': 'Depósito recibido · el saldo del cliente se reserva en su tarjeta 4 días antes de la recogida',
    },
    'driver_mission_payment_hold_failed': {
      'fr': 'Carte du client refusée · Movi-K relance le client ; la livraison sera annulée si rien ne change la veille',
      'en': 'Customer’s card declined · Movi-K is following up; the delivery will be cancelled if nothing changes the day before',
      'es': 'Tarjeta del cliente rechazada · Movi-K insiste con el cliente; la entrega se cancelará si nada cambia la víspera',
    },
    'driver_mission_your_share': {
      'fr': 'Votre part',
      'en': 'Your share',
      'es': 'Su parte',
    },
    // Onglet Revenus (phase 2).
    'earnings_week_deliveries_one': {
      'fr': 'Cette semaine · 1 livraison payée',
      'en': 'This week · 1 delivery paid',
      'es': 'Esta semana · 1 entrega pagada',
    },
    'earnings_week_deliveries_many': {
      'fr': 'Cette semaine · {n} livraisons payées',
      'en': 'This week · {n} deliveries paid',
      'es': 'Esta semana · {n} entregas pagadas',
    },
    'earnings_week_deliveries_none': {
      'fr': 'Cette semaine · aucune livraison payée pour l’instant',
      'en': 'This week · no delivery paid yet',
      'es': 'Esta semana · ninguna entrega pagada todavía',
    },
    'driver_offer_addresses_pending': {
      'fr': 'Adresses communiquées après acceptation',
      'en': 'Addresses shared after acceptance',
      'es': 'Direcciones comunicadas tras aceptar',
    },
    'driver_active_mission_title': {
      'fr': 'Mission active',
      'en': 'Active mission',
      'es': 'Misión activa',
    },
    'driver_active_mission_none': {
      'fr': 'Aucune mission active pour le moment',
      'en': 'No active mission at the moment',
      'es': 'No hay misión activa por el momento',
    },
    'driver_active_mission_pickup': {
      'fr': 'Enlèvement',
      'en': 'Pickup',
      'es': 'Recogida',
    },
    'driver_active_mission_dropoff': {
      'fr': 'Livraison',
      'en': 'Dropoff',
      'es': 'Entrega',
    },
    'driver_active_mission_expected_pay': {
      'fr': 'Gain attendu',
      'en': 'Expected pay',
      'es': 'Ganancia esperada',
    },
    'driver_active_mission_mark_pickup': {
      'fr': 'Photographier l\'article chargé',
      'en': 'Photograph the loaded item',
      'es': 'Fotografiar el artículo cargado',
    },
    'driver_active_mission_pickup_preview_title': {
      'fr': 'Photo de l\'article chargé',
      'en': 'Photo of the loaded item',
      'es': 'Foto del artículo cargado',
    },
    'driver_active_mission_confirm_pickup_proof': {
      'fr': 'Confirmer le ramassage',
      'en': 'Confirm pickup',
      'es': 'Confirmar la recogida',
    },
    'driver_active_mission_uploading_pickup_proof': {
      'fr': 'Envoi de la photo du chargement…',
      'en': 'Uploading the loading photo…',
      'es': 'Subiendo la foto de la carga…',
    },
    'driver_active_mission_mark_delivered': {
      'fr': 'Marquer la livraison comme complétée',
      'en': 'Mark delivery as completed',
      'es': 'Marcar entrega como completada',
    },
    'driver_active_mission_action_error': {
      'fr': 'L\'action a échoué. Réessayez.',
      'en': 'The action failed. Please try again.',
      'es': 'La acción falló. Inténtalo de nuevo.',
    },
    'driver_active_mission_cf_error': {
      'fr': 'Le serveur a refusé cette action. Actualisez et réessayez.',
      'en': 'The server rejected this action. Refresh and try again.',
      'es': 'El servidor rechazó esta acción. Actualice e inténtelo de nuevo.',
    },
    'driver_active_mission_not_found': {
      'fr': 'Mission introuvable. Elle a peut-être été supprimée.',
      'en': 'Mission not found. It may have been removed.',
      'es': 'Misión no encontrada. Puede haber sido eliminada.',
    },
    'driver_active_mission_cancelled': {
      'fr': 'Cette mission a été annulée.',
      'en': 'This mission has been cancelled.',
      'es': 'Esta misión ha sido cancelada.',
    },
    'driver_active_mission_already_completed': {
      'fr': 'Cette mission est déjà terminée.',
      'en': 'This mission is already completed.',
      'es': 'Esta misión ya está completada.',
    },
    'driver_active_mission_network_error': {
      'fr': 'Erreur réseau. Vérifiez votre connexion et réessayez.',
      'en': 'Network error. Check your connection and try again.',
      'es': 'Error de red. Verifique su conexión e inténtelo de nuevo.',
    },
    'driver_active_mission_access_denied': {
      'fr': 'Accès refusé à cette mission.',
      'en': 'Access denied to this mission.',
      'es': 'Acceso denegado a esta misión.',
    },
    'driver_active_mission_instructions': {
      'fr': 'Instructions',
      'en': 'Instructions',
      'es': 'Instrucciones',
    },
    'driver_active_mission_duration': {
      'fr': 'Durée estimée',
      'en': 'Estimated duration',
      'es': 'Duración estimada',
    },
    'driver_active_mission_vehicle': {
      'fr': 'Véhicule requis',
      'en': 'Required vehicle',
      'es': 'Vehículo requerido',
    },
    'driver_active_mission_start_to_pickup': {
      'fr': 'Commencer le trajet vers l\'enlèvement',
      'en': 'Start trip to pickup',
      'es': 'Iniciar viaje hacia la recogida',
    },
    'driver_active_mission_arrived_at_pickup': {
      'fr': 'Je suis arrivé à l\'enlèvement',
      'en': 'I have arrived at pickup',
      'es': 'He llegado a la recogida',
    },
    'driver_active_mission_start_transit': {
      'fr': 'Commencer le transport',
      'en': 'Start transport',
      'es': 'Iniciar transporte',
    },
    'driver_active_mission_arrived_at_dropoff': {
      'fr': 'Je suis arrivé à la livraison',
      'en': 'I have arrived at dropoff',
      'es': 'He llegado a la entrega',
    },
    'driver_active_mission_resume_banner': {
      'fr': 'Mission en cours — reprendre',
      'en': 'Mission in progress — resume',
      'es': 'Misión en curso — reanudar',
    },

    'driver_active_mission_open_google_maps': {
      'fr': 'Ouvrir l\'itinéraire dans Google Maps',
      'en': 'Open route in Google Maps',
      'es': 'Abrir la ruta en Google Maps',
    },
    // DRV-04 (2026-10-28) : avertir que la position se met en pause dans Maps.
    'driver_active_mission_maps_pause_notice': {
      'fr': 'Pendant que Google Maps est ouvert, votre position n’est plus transmise au client. Revenez dans Movi-K de temps en temps.',
      'en': 'While Google Maps is open, your position is no longer shared with the customer. Come back to Movi-K from time to time.',
      'es': 'Mientras Google Maps esté abierto, su posición ya no se comparte con el cliente. Vuelva a Movi-K de vez en cuando.',
    },
    'driver_active_mission_maps_error': {
      'fr': 'Impossible d\'ouvrir Google Maps sur cet appareil. Réessayez.',
      'en': 'Unable to open Google Maps on this device. Try again.',
      'es':
          'No se pudo abrir Google Maps en este dispositivo. Inténtelo de nuevo.',
    },

    // ---------- Tracking GPS temps réel (Phase 5) ----------
    'driver_active_mission_gps_disabled': {
      'fr':
          'Votre GPS est désactivé. Activez-le pour que le client puisse vous suivre.',
      'en': 'Your GPS is disabled. Turn it on so the customer can track you.',
      'es':
          'Su GPS está desactivado. Actívelo para que el cliente pueda seguirlo.',
    },
    'driver_active_mission_gps_permission_denied': {
      'fr':
          'Autorisez la localisation pour que le client puisse suivre votre trajet.',
      'en': 'Allow location access so the customer can track your trip.',
      'es':
          'Permita el acceso a la ubicación para que el cliente pueda seguir su viaje.',
    },
    'driver_active_mission_gps_report_failed': {
      'fr': 'Impossible d\'envoyer votre position pour le moment.',
      'en': 'Unable to send your position right now.',
      'es': 'No se pudo enviar su posición en este momento.',
    },
    'customer_tracking_title': {
      'fr': 'Suivi',
      'en': 'Tracking',
      'es': 'Seguimiento',
    },
    'tracking_reference': {
      'fr': 'Référence',
      'en': 'Reference',
      'es': 'Referencia',
    },
    'tracking_reference_unavailable': {
      'fr': 'Référence indisponible',
      'en': 'Reference unavailable',
      'es': 'Referencia no disponible',
    },
    'tracking_searching_driver': {
      'fr': 'Nous recherchons un chauffeur pour votre livraison.',
      'en': 'We are looking for a driver for your delivery.',
      'es': 'Estamos buscando un conductor para tu entrega.',
    },
    'tracking_no_driver_assigned': {
      'fr': 'Aucun chauffeur n’est assigné à cette livraison pour le moment.',
      'en': 'No driver is assigned to this delivery at the moment.',
      'es': 'Por el momento, no hay ningún conductor asignado a esta entrega.',
    },
    'tracking_status_unavailable': {
      'fr': 'État du suivi indisponible.',
      'en': 'Tracking status unavailable.',
      'es': 'Estado del seguimiento no disponible.',
    },
    'tracking_title': {
      'fr': 'Suivi en direct',
      'en': 'Live tracking',
      'es': 'Seguimiento en vivo',
    },
    'tracking_not_available': {
      'fr':
          'Le suivi en direct sera disponible dès qu\'un chauffeur sera en route.',
      'en': 'Live tracking will be available once a driver is on the way.',
      'es':
          'El seguimiento en vivo estará disponible en cuanto un conductor esté en camino.',
    },
    'tracking_position_permission_denied': {
      'fr': 'La position du chauffeur s’affichera dès qu’il sera en route.',
      'en': 'The driver’s position will appear once they are on the way.',
      'es': 'La posición del conductor aparecerá cuando esté en camino.',
    },
    'tracking_position_unavailable': {
      'fr': 'Position GPS pas encore reçue. Elle s’affichera dès que l’appareil du chauffeur la partagera.',
      'en': 'No GPS position received yet. It will appear as soon as the driver’s device shares it.',
      'es': 'Aún no se recibe la posición GPS. Aparecerá en cuanto el dispositivo del conductor la comparta.',
    },
    'tracking_history_permission_denied': {
      'fr': 'Le trajet s’affichera dès que le chauffeur sera en route.',
      'en': 'The route will appear once the driver is on the way.',
      'es': 'El trayecto aparecerá cuando el conductor esté en camino.',
    },
    'tracking_history_unavailable': {
      'fr': 'Le trajet s’affichera dès que des positions seront reçues.',
      'en': 'The route will appear as soon as positions are received.',
      'es': 'El trayecto aparecerá en cuanto se reciban posiciones.',
    },
    // DRV-04 (2026-10-28) : expliquer la pause (le chauffeur est souvent dans
    // son GPS, l'app Movi-K en arrière-plan ne transmet plus la position).
    'tracking_position_stale': {
      'fr': 'Position non actualisée — le chauffeur utilise sans doute son GPS. Elle reprendra dès son retour dans l’app.',
      'en': 'Position not updated — the driver is probably using their GPS. It will resume when they return to the app.',
      'es': 'Posición sin actualizar — el conductor probablemente está usando su GPS. Se reanudará cuando vuelva a la app.',
    },
    'tracking_last_known_position': {
      'fr': 'Dernière position connue',
      'en': 'Last known position',
      'es': 'Última posición conocida',
    },
    'tracking_waiting_for_signal': {
      'fr': 'En attente du signal GPS du chauffeur…',
      'en': 'Waiting for the driver\'s GPS signal…',
      'es': 'Esperando la señal GPS del conductor…',
    },
    'tracking_driver_fallback': {
      'fr': 'Votre chauffeur',
      'en': 'Your driver',
      'es': 'Su conductor',
    },
    'tracking_route_legend': {
      'fr': 'Trajet parcouru',
      'en': 'Traveled route',
      'es': 'Ruta recorrida',
    },
    // 2026-11-18 : l'itinéraire prévu suit les routes (plus de ligne droite).
    'tracking_planned_route_legend': {
      'fr': 'Itinéraire par la route',
      'en': 'Route by road',
      'es': 'Itinerario por carretera',
    },
    'tracking_map_fix_link': {
      'fr': 'Signaler une erreur de carte',
      'en': 'Report a map error',
      'es': 'Informar de un error del mapa',
    },

    // ---------- Timeline client (Phase 5, partie 3) ----------
    'tracking_timeline_title': {
      'fr': 'Étapes de la livraison',
      'en': 'Delivery steps',
      'es': 'Etapas de la entrega',
    },

    // ---------- Preuve de livraison (Phase 5, partie 3) ----------
    'driver_active_mission_capture_photo': {
      'fr': 'Prendre une photo de livraison',
      'en': 'Take a delivery photo',
      'es': 'Tomar una foto de la entrega',
    },
    'driver_active_mission_photo_required_error': {
      'fr': 'Une photo de livraison est requise pour confirmer la livraison.',
      'en': 'A delivery photo is required to confirm the delivery.',
      'es': 'Se requiere una foto de la entrega para confirmar la entrega.',
    },
    'driver_active_mission_uploading_proof': {
      'fr': 'Téléversement de la preuve de livraison…',
      'en': 'Uploading delivery proof…',
      'es': 'Subiendo la prueba de entrega…',
    },
    'driver_active_mission_proof_upload_error': {
      'fr': 'Impossible de téléverser la photo. Réessayez.',
      'en': 'Unable to upload the photo. Please try again.',
      'es': 'No se pudo subir la foto. Inténtelo de nuevo.',
    },
    'driver_active_mission_retake_photo': {
      'fr': 'Reprendre la photo',
      'en': 'Retake photo',
      'es': 'Volver a tomar la foto',
    },
    'driver_active_mission_confirm_proof': {
      'fr': 'Confirmer la livraison',
      'en': 'Confirm delivery',
      'es': 'Confirmar la entrega',
    },
    'driver_active_mission_capture_error': {
      'fr': 'Impossible d\'accéder à la caméra. Réessayez.',
      'en': 'Unable to access the camera. Please try again.',
      'es': 'No se pudo acceder a la cámara. Inténtelo de nuevo.',
    },
    'driver_active_mission_proof_preview_title': {
      'fr': 'Photo de livraison',
      'en': 'Delivery photo',
      'es': 'Foto de la entrega',
    },
    'customer_tracking_completed_title': {
      'fr': 'Livraison complétée',
      'en': 'Delivery completed',
      'es': 'Entrega completada',
    },
    'customer_tracking_completed_message': {
      'fr': 'Votre objet a été livré avec succès.',
      'en': 'Your item has been successfully delivered.',
      'es': 'Su artículo ha sido entregado con éxito.',
    },
    'customer_tracking_proof_title': {
      'fr': 'Preuve de livraison',
      'en': 'Proof of delivery',
      'es': 'Prueba de entrega',
    },
    'customer_tracking_proof_unavailable': {
      'fr': 'Aucune preuve de livraison disponible pour cette mission.',
      'en': 'No proof of delivery available for this mission.',
      'es': 'No hay prueba de entrega disponible para esta misión.',
    },

    // ---------- Rating chauffeur (Phase 7, Bloc AB, AB-10) ----------
    'customer_tracking_rate_driver_title': {
      'fr': 'Évaluez votre chauffeur',
      'en': 'Rate your driver',
      'es': 'Califica a tu conductor',
    },
    'customer_tracking_rate_driver_subtitle': {
      'fr': 'Votre avis nous aide à améliorer Movi-k.',
      'en': 'Your feedback helps us improve Movi-k.',
      'es': 'Tu opinión nos ayuda a mejorar Movi-k.',
    },
    'customer_tracking_rate_driver_comment_hint': {
      'fr': 'Un commentaire ? (optionnel)',
      'en': 'Any comments? (optional)',
      'es': '¿Algún comentario? (opcional)',
    },
    'customer_tracking_rate_driver_submit': {
      'fr': 'Envoyer mon évaluation',
      'en': 'Submit rating',
      'es': 'Enviar calificación',
    },
    'customer_tracking_rate_driver_select_stars_error': {
      'fr': 'Choisissez une note de 1 à 5 étoiles avant d\'envoyer.',
      'en': 'Choose a rating from 1 to 5 stars before submitting.',
      'es': 'Elige una calificación de 1 a 5 estrellas antes de enviar.',
    },
    'customer_tracking_rate_driver_error': {
      'fr': 'Impossible d\'envoyer votre évaluation pour le moment. Réessayez.',
      'en': 'Unable to submit your rating right now. Please try again.',
      'es': 'No se pudo enviar tu calificación por ahora. Inténtalo de nuevo.',
    },
    'customer_tracking_rate_driver_thanks_title': {
      'fr': 'Merci pour votre évaluation !',
      'en': 'Thank you for your rating!',
      'es': '¡Gracias por tu calificación!',
    },
    'customer_tracking_rate_driver_thanks_message': {
      'fr': 'Votre évaluation a été enregistrée.',
      'en': 'Your rating has been recorded.',
      'es': 'Tu calificación ha sido registrada.',
    },
    'customer_tracking_rate_driver_star_semantic': {
      'fr': 'étoile',
      'en': 'star',
      'es': 'estrella',
    },

    // ---------- Notifications (Phase 5, partie 3) ----------
    'notifications_title': {
      'fr': 'Notifications',
      'en': 'Notifications',
      'es': 'Notificaciones',
    },
    'notifications_empty': {
      'fr': 'Aucune notification pour le moment.',
      'en': 'No notifications yet.',
      'es': 'No hay notificaciones por el momento.',
    },
    'notifications_loading': {
      'fr': 'Chargement des notifications…',
      'en': 'Loading notifications…',
      'es': 'Cargando notificaciones…',
    },
    'notifications_error': {
      'fr': 'Impossible de charger les notifications.',
      'en': 'Unable to load notifications.',
      'es': 'No se pudieron cargar las notificaciones.',
    },
    'notifications_open_tooltip': {
      'fr': 'Notifications',
      'en': 'Notifications',
      'es': 'Notificaciones',
    },
    'notifications_mark_all_read': {
      'fr': 'Tout marquer comme lu',
      'en': 'Mark all as read',
      'es': 'Marcar todo como leído',
    },
    'notifications_just_now': {
      'fr': 'À l\'instant',
      'en': 'Just now',
      'es': 'Justo ahora',
    },

    // ---------- Audit i18n final (Phase 5, partie 3) : messages "non connecté" des dashboards ----------
    'customer_dashboard_locked_message': {
      'fr': 'Connectez-vous pour accéder à votre tableau de bord.',
      'en': 'Sign in to access your dashboard.',
      'es': 'Inicia sesión para acceder a tu panel.',
    },
    'provider_dashboard_locked_message': {
      'fr': 'Connectez-vous à votre espace fournisseur.',
      'en': 'Sign in to access your provider workspace.',
      'es': 'Inicia sesión para acceder a tu espacio de proveedor.',
    },
    // Phase 7, Bloc B (MIS-C-07) : message dédié pour un accès non
    // authentifié à l'écran de suivi de mission — évite d'afficher à tort
    // le message générique "erreur réseau" (voir CustomerTrackingScreen).
    'tracking_locked_message': {
      'fr': 'Connectez-vous pour suivre votre livraison.',
      'en': 'Sign in to track your delivery.',
      'es': 'Inicia sesión para seguir tu entrega.',
    },
    'provider_availability_toggle_error': {
      'fr': 'Impossible de changer votre statut de disponibilité.',
      'en': 'Unable to change your availability status.',
      'es': 'No se pudo cambiar tu estado de disponibilidad.',
    },
    'provider_availability_location_fallback': {
      'fr':
          'Vous êtes en ligne. Votre adresse de service est utilisée jusqu’à ce que la position soit disponible.',
      'en':
          'You are online. Your service address is used until your location becomes available.',
      'es':
          'Estás en línea. Se usa tu dirección de servicio hasta que tu ubicación esté disponible.',
    },

    // ---------- Profil client (CustomerProfileTab, Bloc K) ----------
    'customer_profile_title': {
      'fr': 'Mon profil',
      'en': 'My profile',
      'es': 'Mi perfil',
    },
    'customer_profile_city_label': {
      'fr': 'Ville',
      'en': 'City',
      'es': 'Ciudad',
    },
    'customer_profile_update_success': {
      'fr': 'Profil mis à jour',
      'en': 'Profile updated',
      'es': 'Perfil actualizado',
    },
    'customer_profile_update_error': {
      'fr': 'Échec de la mise à jour du profil.',
      'en': 'Failed to update the profile.',
      'es': 'Error al actualizar el perfil.',
    },
    'customer_profile_dark_mode': {
      'fr': 'Mode sombre',
      'en': 'Dark mode',
      'es': 'Modo oscuro',
    },
    'customer_profile_favourite_providers': {
      'fr': 'Fournisseurs favoris',
      'en': 'Favourite providers',
      'es': 'Proveedores favoritos',
    },
    'customer_profile_notification_preferences': {
      'fr': 'Préférences de notification',
      'en': 'Notification preferences',
      'es': 'Preferencias de notificación',
    },
    'customer_profile_delete_account_request': {
      'fr': 'Demander la suppression de mon compte',
      'en': 'Request account deletion',
      'es': 'Solicitar la eliminación de mi cuenta',
    },
    'customer_profile_delete_account_confirmation': {
      'fr': 'Demande de suppression de compte enregistrée.',
      'en': 'Account deletion request recorded.',
      'es': 'Solicitud de eliminación de cuenta registrada.',
    },

    // Notification content — resolved client-side via title_key/body_key.
    'notif_driver_assigned_title': {
      'fr': 'Chauffeur assigné',
      'en': 'Driver assigned',
      'es': 'Conductor asignado',
    },
    'notif_driver_assigned_body': {
      'fr': 'Un chauffeur a été assigné à votre livraison.',
      'en': 'A driver has been assigned to your delivery.',
      'es': 'Se ha asignado un conductor a su entrega.',
    },
    'notif_driver_to_pickup_title': {
      'fr': 'En route vers le ramassage',
      'en': 'On the way to pickup',
      'es': 'En camino a la recogida',
    },
    'notif_driver_to_pickup_body': {
      'fr': 'Votre chauffeur est en route vers le ramassage.',
      'en': 'Your driver is on the way to the pickup.',
      'es': 'Su conductor está en camino a la recogida.',
    },
    'notif_arrived_at_pickup_title': {
      'fr': 'Arrivé au ramassage',
      'en': 'Arrived at pickup',
      'es': 'Llegó a la recogida',
    },
    'notif_arrived_at_pickup_body': {
      'fr': 'Votre chauffeur est arrivé au point de ramassage.',
      'en': 'Your driver has arrived at the pickup point.',
      'es': 'Su conductor ha llegado al punto de recogida.',
    },
    'notif_picked_up_title': {
      'fr': 'Objet récupéré',
      'en': 'Item picked up',
      'es': 'Artículo recogido',
    },
    'notif_picked_up_body': {
      'fr': 'Votre objet a été récupéré. La livraison est en cours.',
      'en': 'Your item has been picked up. Delivery is in progress.',
      'es': 'Su artículo ha sido recogido. La entrega está en curso.',
    },
    'notif_in_transit_title': {
      'fr': 'Livraison en cours',
      'en': 'Delivery in progress',
      'es': 'Entrega en curso',
    },
    'notif_in_transit_body': {
      'fr': 'Votre livraison est en route vers sa destination.',
      'en': 'Your delivery is on its way to its destination.',
      'es': 'Su entrega está en camino a su destino.',
    },
    'notif_arrived_at_dropoff_title': {
      'fr': 'Arrivé à destination',
      'en': 'Arrived at destination',
      'es': 'Llegó al destino',
    },
    'notif_arrived_at_dropoff_body': {
      'fr': 'Votre chauffeur est arrivé à destination.',
      'en': 'Your driver has arrived at the destination.',
      'es': 'Su conductor ha llegado al destino.',
    },
    'notif_mission_update_title': {
      'fr': 'Mise à jour de votre mission',
      'en': 'Mission update',
      'es': 'Actualización de misión',
    },
    'notif_mission_update_body': {
      'fr': 'Consultez votre espace Movi-K pour connaître son état.',
      'en': 'Check your Movi-K dashboard for its current status.',
      'es': 'Consulta tu espacio Movi-K para ver su estado.',
    },
    'notif_completed_title': {
      'fr': 'Livraison complétée',
      'en': 'Delivery completed',
      'es': 'Entrega completada',
    },
    'notif_completed_body': {
      'fr':
          'Votre livraison est complétée. Évaluez votre chauffeur sur 5 étoiles.',
      'en': 'Your delivery is completed. Rate your driver out of 5 stars.',
      'es':
          'Su entrega está completada. Evalúe a su conductor sobre 5 estrellas.',
    },
    'notif_cancelled_title': {
      'fr': 'Mission annulée',
      'en': 'Mission cancelled',
      'es': 'Misión cancelada',
    },
    'notif_cancelled_body': {
      'fr': 'Votre demande de livraison a été annulée.',
      'en': 'Your delivery request has been cancelled.',
      'es': 'Su solicitud de entrega ha sido cancelada.',
    },
    // ---- Paiement (PAY-03 / DISP-02, 2026-10-27) ----
    'notif_payment_capture_failed_title': {
      'fr': 'Paiement refusé',
      'en': 'Payment declined',
      'es': 'Pago rechazado',
    },
    'notif_payment_capture_failed_body': {
      'fr': 'Votre carte a été refusée pour votre livraison. Mettez votre carte à jour dans l\'app.',
      'en': 'Your card was declined for your delivery. Update your card in the app.',
      'es': 'Su tarjeta fue rechazada para su entrega. Actualice su tarjeta en la app.',
    },
    'notif_payment_capture_abandoned_title': {
      'fr': 'Paiement en attente',
      'en': 'Payment pending',
      'es': 'Pago pendiente',
    },
    'notif_payment_capture_abandoned_body': {
      'fr': 'Nous n\'avons pas pu encaisser votre livraison. Notre équipe vous contactera.',
      'en': 'We could not collect payment for your delivery. Our team will contact you.',
      'es': 'No pudimos cobrar su entrega. Nuestro equipo se comunicará con usted.',
    },
    'notif_payment_authorization_failed_title': {
      'fr': 'Carte refusée',
      'en': 'Card declined',
      'es': 'Tarjeta rechazada',
    },
    'notif_payment_authorization_failed_body': {
      'fr': 'Votre carte a été refusée. Mettez-la à jour, puis refaites votre demande.',
      'en': 'Your card was declined. Update it, then book again.',
      'es': 'Su tarjeta fue rechazada. Actualícela y vuelva a reservar.',
    },
    // DISP-02 (2026-10-28) : aucun chauffeur n'a accepté après les rondes de recherche.
    'notif_no_driver_available_title': {
      'fr': 'Aucun chauffeur disponible',
      'en': 'No driver available',
      'es': 'Ningún conductor disponible',
    },
    'notif_no_driver_available_body': {
      'fr': 'Aucun chauffeur n\'a accepté votre livraison pour le moment. Relancez la recherche ou changez l\'heure.',
      'en': 'No driver has accepted your delivery yet. Search again or change the time.',
      'es': 'Ningún conductor ha aceptado su entrega por ahora. Vuelva a buscar o cambie la hora.',
    },
    // Réservation lointaine (2026-11-06) : blocage du solde refusé à J-4,
    // puis annulation la veille si la carte refuse encore.
    'notif_payment_hold_failed_title': {
      'fr': 'Carte refusée',
      'en': 'Card declined',
      'es': 'Tarjeta rechazada',
    },
    'notif_payment_hold_failed_body': {
      'fr': 'Votre carte a été refusée pour le solde de votre livraison. Mettez-la à jour avant la veille, sinon la livraison sera annulée.',
      'en': 'Your card was declined for the balance of your delivery. Update it before the day before, or the delivery will be cancelled.',
      'es': 'Su tarjeta fue rechazada para el saldo de su entrega. Actualícela antes de la víspera o la entrega será cancelada.',
    },
    'notif_cancelled_payment_hold_failed_title': {
      'fr': 'Livraison annulée',
      'en': 'Delivery cancelled',
      'es': 'Entrega cancelada',
    },
    'notif_cancelled_payment_hold_failed_body': {
      'fr': 'Votre carte a été refusée malgré nos rappels : la livraison est annulée et le dépôt est conservé.',
      'en': 'Your card was declined despite our reminders: the delivery is cancelled and the deposit is kept.',
      'es': 'Su tarjeta fue rechazada pese a nuestros recordatorios: la entrega se cancela y el depósito se conserva.',
    },
    'notif_driver_mission_cancelled_payment_title': {
      'fr': 'Livraison annulée',
      'en': 'Delivery cancelled',
      'es': 'Entrega cancelada',
    },
    'notif_driver_mission_cancelled_payment_body': {
      'fr': 'La carte du client a été refusée : cette livraison est annulée. Vous recevez 20 \$ du dépôt.',
      'en': 'The customer’s card was declined: this delivery is cancelled. You receive 20 \$ from the deposit.',
      'es': 'La tarjeta del cliente fue rechazada: esta entrega se cancela. Usted recibe 20 \$ del depósito.',
    },
    // 2026-11-19 (Daniel) : document refusé → dossier en suspens.
    'notif_driver_documents_required_title': {
      'fr': 'Dossier en suspens : documents à fournir',
      'en': 'File on hold: documents needed',
      'es': 'Expediente en suspenso: documentos requeridos',
    },
    'notif_driver_documents_required_body': {
      'fr': 'Movi-K a besoin de pièces pour continuer la vérification de votre dossier. Ouvrez votre dossier pour voir lesquelles.',
      'en': 'Movi-K needs documents to continue reviewing your file. Open your file to see which ones.',
      'es': 'Movi-K necesita documentos para continuar la verificación de tu expediente. Abre tu expediente para ver cuáles.',
    },
    // 2026-11-28 : « en service » = connecté en direct. Le serveur repasse
    // hors service un chauffeur sans signal depuis 15 min (ou à qui il manque
    // une étape d'inscription) et le lui dit ici.
    'notif_driver_service_ended_title': {
      'fr': 'Vous êtes hors service',
      'en': 'You are off duty',
      'es': 'Está fuera de servicio',
    },
    'notif_driver_service_ended_body': {
      'fr': 'Movi-K ne recevait plus de signal de votre application. Ouvrez Movi-K et appuyez sur GO pour recevoir des demandes.',
      'en': 'Movi-K stopped receiving a signal from your app. Open Movi-K and press GO to receive requests.',
      'es': 'Movi-K dejó de recibir señal de su aplicación. Abra Movi-K y pulse GO para recibir solicitudes.',
    },
    'notif_driver_service_incomplete_body': {
      'fr': 'Votre inscription n’est pas terminée. Ouvrez votre tableau de bord pour voir ce qu’il reste à faire.',
      'en': 'Your registration is not complete. Open your dashboard to see what is left to do.',
      'es': 'Su inscripción no está completa. Abra su panel para ver lo que falta.',
    },
    'notif_driver_tip_received_title': {
      'fr': 'Pourboire reçu 🎉',
      'en': 'Tip received 🎉',
      'es': 'Propina recibida 🎉',
    },
    'notif_driver_tip_received_body': {
      'fr': 'Un client vous a laissé un pourboire. Il est versé à 100 % sur votre compte Stripe (Revenus › Virements Stripe).',
      'en': 'A customer left you a tip. It is paid 100% to your Stripe account (Earnings › Stripe transfers).',
      'es': 'Un cliente le dejó una propina. Se paga al 100 % en su cuenta Stripe (Ganancias › Transferencias Stripe).',
    },
    // Rappels 4 h avant le ramassage (2026-11-10).
    'notif_pickup_reminder_customer_title': {
      'fr': 'Rappel : votre livraison dans 4 h',
      'en': 'Reminder: your delivery in 4 hours',
      'es': 'Recordatorio: tu entrega en 4 h',
    },
    'notif_pickup_reminder_customer_body': {
      'fr': 'Votre chauffeur Movi-K passe dans environ 4 heures. Préparez vos objets et dégagez l’accès.',
      'en': 'Your Movi-K driver arrives in about 4 hours. Get your items ready and clear the access.',
      'es': 'Tu conductor de Movi-K llega en unas 4 horas. Prepara tus objetos y despeja el acceso.',
    },
    'notif_pickup_reminder_driver_title': {
      'fr': 'Rappel : ramassage dans 4 h',
      'en': 'Reminder: pickup in 4 hours',
      'es': 'Recordatorio: recogida en 4 h',
    },
    'notif_pickup_reminder_driver_body': {
      'fr': 'Vous avez un ramassage Movi-K dans environ 4 heures. Ouvrez la livraison pour l’adresse et l’itinéraire.',
      'en': 'You have a Movi-K pickup in about 4 hours. Open the delivery for the address and directions.',
      'es': 'Tienes una recogida de Movi-K en unas 4 horas. Abre la entrega para ver la dirección y la ruta.',
    },
    'notif_document_expiring_soon_title': {
      'fr': 'Document bientôt expiré',
      'en': 'Document expiring soon',
      'es': 'Documento por vencer',
    },
    'notif_document_expiring_soon_body': {
      'fr':
          'Un de vos documents chauffeur arrive bientôt à expiration. Pensez à le renouveler.',
      'en': 'One of your driver documents is expiring soon. Please renew it.',
      'es':
          'Uno de sus documentos de conductor está por vencer. Renuévelo pronto.',
    },
    'notif_founding_preferred_rate_title': {
      'fr': 'Tarif préférentiel activé',
      'en': 'Preferred rate activated',
      'es': 'Tarifa preferencial activada',
    },
    'notif_founding_preferred_rate_body': {
      'fr':
          'Votre tarif préférentiel de chauffeur fondateur est maintenant actif.',
      'en': 'Your founding driver preferred rate is now active.',
      'es': 'Su tarifa preferencial de conductor fundador ya está activa.',
    },

    // ---------- Driver earnings (Firebase réel — lecture seule) ----------
    'earnings_title': {'fr': 'Revenus', 'en': 'Earnings', 'es': 'Ganancias'},
    'earnings_loading': {
      'fr': 'Chargement de vos revenus…',
      'en': 'Loading your earnings…',
      'es': 'Cargando tus ganancias…',
    },
    'earnings_error': {
      'fr': 'Impossible de charger vos revenus.',
      'en': 'Unable to load your earnings.',
      'es': 'No se pudieron cargar tus ganancias.',
    },
    'earnings_empty': {
      'fr': 'Aucun gain enregistré pour l\'instant',
      'en': 'No earnings recorded yet',
      'es': 'Aún no hay ganancias registradas',
    },
    'earnings_total_label': {
      'fr': 'Total des gains confirmés',
      'en': 'Total confirmed earnings',
      'es': 'Total de ganancias confirmadas',
    },
    'earnings_pending_label': {
      'fr': 'En attente de confirmation',
      'en': 'Pending confirmation',
      'es': 'Pendiente de confirmación',
    },
    'earnings_history_title': {
      'fr': 'Historique des transactions',
      'en': 'Transaction history',
      'es': 'Historial de transacciones',
    },
    'earnings_status_pending': {
      'fr': 'En attente',
      'en': 'Pending',
      'es': 'Pendiente',
    },
    'earnings_status_confirmed': {
      'fr': 'Confirmée',
      'en': 'Confirmed',
      'es': 'Confirmada',
    },
    'earnings_status_reversed': {
      'fr': 'Annulée',
      'en': 'Reversed',
      'es': 'Anulada',
    },
    'earnings_status_compensated': {
      'fr': 'Compensée',
      'en': 'Compensated',
      'es': 'Compensada',
    },

    'ledger_type_driver_earning': {
      'fr': 'Livraison',
      'en': 'Delivery',
      'es': 'Entrega',
    },
    'ledger_type_driver_tip': {'fr': 'Pourboire', 'en': 'Tip', 'es': 'Propina'},
    'ledger_type_driver_bonus': {'fr': 'Bonus', 'en': 'Bonus', 'es': 'Bono'},
    'ledger_type_driver_payout': {
      'fr': 'Versement',
      'en': 'Payout',
      'es': 'Pago',
    },
    'ledger_type_driver_adjustment': {
      'fr': 'Ajustement',
      'en': 'Adjustment',
      'es': 'Ajuste',
    },
    'ledger_type_refund': {
      'fr': 'Remboursement',
      'en': 'Refund',
      'es': 'Reembolso',
    },
    'ledger_type_partial_refund': {
      'fr': 'Remboursement partiel',
      'en': 'Partial refund',
      'es': 'Reembolso parcial',
    },
    'ledger_type_chargeback': {
      'fr': 'Rétrofacturation',
      'en': 'Chargeback',
      'es': 'Contracargo',
    },

    // ---------- Mechanic ----------
    'mechanic_hero_headline': {
      'fr': 'Un mécanicien qui se déplace chez vous.',
      'en': 'A mechanic who comes to you.',
      'es': 'Un mecánico que viene a ti.',
    },
    'mechanic_hero_sub': {
      'fr':
          'Réservez un service automobile à domicile, au travail, sur un chantier ou en bord de route.',
      'en':
          'Book automotive service at home, at work, on a job site or on the roadside.',
      'es':
          'Reserva un servicio automotriz en casa, en el trabajo, en un sitio de trabajo o en la carretera.',
    },
    'mechanic_step1_title': {
      'fr': 'Informations sur le véhicule',
      'en': 'Vehicle information',
      'es': 'Información del vehículo',
    },
    'mechanic_step2_title': {
      'fr': 'Problème ou service',
      'en': 'Problem or service',
      'es': 'Problema o servicio',
    },
    'mechanic_step3_title': {
      'fr': 'Emplacement et horaire',
      'en': 'Location and schedule',
      'es': 'Ubicación y horario',
    },
    'mechanic_step4_title': {
      'fr': 'Mécaniciens disponibles',
      'en': 'Mechanic matching',
      'es': 'Mecánicos disponibles',
    },
    'mechanic_step5_title': {
      'fr': 'Résumé de la réservation',
      'en': 'Booking summary',
      'es': 'Resumen de la reserva',
    },

    'mechanic_vehicle_make': {
      'fr': 'Marque du véhicule',
      'en': 'Vehicle make',
      'es': 'Marca del vehículo',
    },
    'mechanic_vehicle_model': {'fr': 'Modèle', 'en': 'Model', 'es': 'Modelo'},
    'mechanic_vehicle_year': {'fr': 'Année', 'en': 'Year', 'es': 'Año'},
    'mechanic_vehicle_engine': {'fr': 'Moteur', 'en': 'Engine', 'es': 'Motor'},
    'mechanic_vehicle_vin': {
      'fr': 'NIV (optionnel)',
      'en': 'VIN (optional)',
      'es': 'VIN (opcional)',
    },
    'mechanic_vehicle_plate': {
      'fr': "Plaque d'immatriculation (optionnel)",
      'en': 'Licence plate (optional)',
      'es': 'Placa (opcional)',
    },
    'mechanic_vehicle_mileage': {
      'fr': 'Kilométrage actuel',
      'en': 'Current mileage',
      'es': 'Kilometraje actual',
    },
    'mechanic_vehicle_can_move': {
      'fr': 'Le véhicule peut-il se déplacer en sécurité?',
      'en': 'Can the vehicle move safely?',
      'es': '¿Puede el vehículo moverse con seguridad?',
    },
    'mechanic_sign_in_required': {
      'fr': 'Connectez-vous pour créer une demande de service mécanique.',
      'en': 'Sign in to create a mechanic service request.',
      'es': 'Inicia sesión para crear una solicitud de servicio mecánico.',
    },
    'mechanic_problem_description_label': {
      'fr': 'Description du problème',
      'en': 'Problem description',
      'es': 'Descripción del problema',
    },
    'mechanic_photo_video_demo_notice': {
      'fr': 'Sélection de photos/vidéo simulée en mode démo',
      'en': 'Photo/video selection simulated in demo mode',
      'es': 'Selección de fotos/video simulada en modo demo',
    },
    'mechanic_urgency_title': {
      'fr': "Niveau d'urgence",
      'en': 'Urgency level',
      'es': 'Nivel de urgencia',
    },
    'mechanic_urgency_normal': {'fr': 'Normal', 'en': 'Normal', 'es': 'Normal'},
    'mechanic_urgency_urgent': {
      'fr': 'Urgent',
      'en': 'Urgent',
      'es': 'Urgente',
    },
    'mechanic_urgency_emergency': {
      'fr': 'Urgence routière',
      'en': 'Roadside emergency',
      'es': 'Emergencia en carretera',
    },
    'mechanic_parts_already_purchased': {
      'fr': 'Pièces déjà achetées',
      'en': 'Parts already purchased',
      'es': 'Piezas ya compradas',
    },
    'mechanic_location_type_title': {
      'fr': "Type d'emplacement",
      'en': 'Location type',
      'es': 'Tipo de ubicación',
    },
    'mechanic_location_type_home': {
      'fr': 'Domicile',
      'en': 'Home',
      'es': 'Domicilio',
    },
    'mechanic_location_type_work': {
      'fr': 'Travail',
      'en': 'Work',
      'es': 'Trabajo',
    },
    'mechanic_location_type_job_site': {
      'fr': 'Chantier',
      'en': 'Job site',
      'es': 'Obra',
    },
    'mechanic_location_type_roadside': {
      'fr': 'Bord de route',
      'en': 'Roadside',
      'es': 'Borde de la carretera',
    },
    'mechanic_vehicle_address_label': {
      'fr': 'Adresse du véhicule',
      'en': 'Vehicle address',
      'es': 'Dirección del vehículo',
    },
    'mechanic_roadside_danger_warning': {
      'fr':
          'Ne restez pas dans un endroit dangereux en bord de route. Éloignez-vous de la circulation.',
      'en':
          'Do not stay in a dangerous roadside location. Move away from traffic.',
      'es':
          'No permanezca en un lugar peligroso al borde de la carretera. Aléjese del tráfico.',
    },
    'mechanic_preferred_date_label': {
      'fr': 'Date préférée',
      'en': 'Preferred date',
      'es': 'Fecha preferida',
    },
    'mechanic_preferred_time_label': {
      'fr': 'Heure préférée',
      'en': 'Preferred time',
      'es': 'Hora preferida',
    },
    'mechanic_access_instructions_label': {
      'fr': 'Instructions de stationnement/accès (optionnel)',
      'en': 'Parking/access instructions (optional)',
      'es': 'Instrucciones de estacionamiento/acceso (opcional)',
    },
    'mechanic_safe_workspace_confirmation': {
      'fr': "Confirmation d'un espace de travail sécuritaire",
      'en': 'Confirmation of a safe workspace',
      'es': 'Confirmación de un espacio de trabajo seguro',
    },
    'mechanic_available_mechanics_title': {
      'fr': 'Mécaniciens disponibles',
      'en': 'Available mechanics',
      'es': 'Mecánicos disponibles',
    },
    'mechanic_emergency_badge': {
      'fr': 'Urgences',
      'en': 'Emergency',
      'es': 'Emergencias',
    },
    'mechanic_rating_jobs_suffix': {
      'fr': 'interventions',
      'en': 'jobs',
      'es': 'trabajos',
    },
    'mechanic_vehicle_summary_label': {
      'fr': 'Véhicule',
      'en': 'Vehicle',
      'es': 'Vehículo',
    },
    'mechanic_initial_price_estimate_title': {
      'fr': 'Estimation de prix initiale (indicative)',
      'en': 'Initial price estimate (indicative)',
      'es': 'Estimación de precio inicial (indicativa)',
    },
    'mechanic_minimum_service_fee': {
      'fr': 'Frais minimum de service',
      'en': 'Minimum service fee',
      'es': 'Tarifa mínima de servicio',
    },
    'mechanic_travel_fee': {
      'fr': 'Frais de déplacement',
      'en': 'Travel fee',
      'es': 'Tarifa de desplazamiento',
    },
    'mechanic_total_estimated': {
      'fr': 'Total estimé',
      'en': 'Estimated total',
      'es': 'Total estimado',
    },
    'mechanic_payment_method_title': {
      'fr': 'Mode de paiement',
      'en': 'Payment method',
      'es': 'Método de pago',
    },
    'mechanic_not_guaranteed_booking_notice': {
      'fr':
          "Votre demande sera envoyée pour confirmation du mécanicien — ce n'est pas encore une réservation garantie.",
      'en':
          'Your request will be sent for the mechanic to confirm — this is not yet a guaranteed booking.',
      'es':
          'Su solicitud será enviada para la confirmación del mecánico; todavía no es una reserva garantizada.',
    },
    'mechanic_request_sent_to': {
      'fr': 'Demande envoyée à',
      'en': 'Request sent to',
      'es': 'Solicitud enviada a',
    },

    'mechanic_disclaimer': {
      'fr':
          "Les descriptions en ligne ne remplacent pas un diagnostic mécanique en personne. Le prix final peut changer si l'état réel diffère de la demande initiale. Tout changement de prix doit être approuvé par le client avant le début de travaux supplémentaires.",
      'en':
          'Online descriptions do not replace an in-person mechanical diagnosis. The final price may change if the actual condition differs from the original request. Any price change must be approved by the customer before additional work begins.',
      'es':
          'Las descripciones en línea no reemplazan un diagnóstico mecánico en persona. El precio final puede cambiar si el estado real difiere de la solicitud original. Cualquier cambio de precio debe ser aprobado por el cliente antes de iniciar trabajo adicional.',
    },

    'mechanic_send_request': {
      'fr': 'Envoyer la demande de réservation',
      'en': 'Send Booking Request',
      'es': 'Enviar solicitud de reserva',
    },
    'mechanic_services_label': {
      'fr': 'Services :',
      'en': 'Services:',
      'es': 'Servicios:',
    },
    'mechanic_select_services_title': {
      'fr': 'Sélectionnez le(s) service(s)',
      'en': 'Select service(s)',
      'es': 'Seleccione el/los servicio(s)',
    },

    'mechanic_status_submitted': {
      'fr': 'Demande envoyée',
      'en': 'Request submitted',
      'es': 'Solicitud enviada',
    },
    'mechanic_status_awaiting': {
      'fr': 'En attente de réponse du mécanicien',
      'en': 'Awaiting mechanic response',
      'es': 'Esperando respuesta del mecánico',
    },
    'mechanic_status_accepted': {
      'fr': 'Acceptée',
      'en': 'Accepted',
      'es': 'Aceptada',
    },
    'mechanic_status_diagnosis': {
      'fr': 'Diagnostic requis',
      'en': 'Diagnosis required',
      'es': 'Diagnóstico requerido',
    },
    'mechanic_status_parts_needed': {
      'fr': 'Pièces requises',
      'en': 'Parts required',
      'es': 'Piezas requeridas',
    },
    'mechanic_status_parts_ordered': {
      'fr': 'Pièces commandées',
      'en': 'Parts ordered',
      'es': 'Piezas pedidas',
    },
    'mechanic_status_on_the_way': {
      'fr': 'Le mécanicien est en route',
      'en': 'Mechanic on the way',
      'es': 'El mecánico está en camino',
    },
    'mechanic_status_in_progress': {
      'fr': 'Travaux en cours',
      'en': 'Work in progress',
      'es': 'Trabajo en progreso',
    },
    'mechanic_status_approval_needed': {
      'fr': 'Approbation du client requise',
      'en': 'Customer approval required',
      'es': 'Se requiere aprobación del cliente',
    },
    'mechanic_status_completed': {
      'fr': 'Terminé',
      'en': 'Completed',
      'es': 'Completado',
    },
    'mechanic_status_cancelled': {
      'fr': 'Annulée',
      'en': 'Cancelled',
      'es': 'Cancelada',
    },
    'mechanic_status_disputed': {
      'fr': 'En litige',
      'en': 'Disputed',
      'es': 'En disputa',
    },

    // ---------- Item categories (delivery) ----------
    'cat_furniture': {'fr': 'Meubles', 'en': 'Furniture', 'es': 'Muebles'},
    'cat_appliances': {
      'fr': 'Appareils électroménagers',
      'en': 'Appliances',
      'es': 'Electrodomésticos',
    },
    'cat_marketplace': {
      'fr': 'Achats Marketplace',
      'en': 'Marketplace purchases',
      'es': 'Compras de Marketplace',
    },
    'cat_costco': {
      'fr': 'Achats Costco',
      'en': 'Costco purchases',
      'es': 'Compras de Costco',
    },
    'cat_home_depot': {
      'fr': 'Achats Home Depot',
      'en': 'Home Depot purchases',
      'es': 'Compras de Home Depot',
    },
    'cat_building_materials': {
      'fr': 'Matériaux de construction',
      'en': 'Building materials',
      'es': 'Materiales de construcción',
    },
    'cat_pallets': {'fr': 'Palettes', 'en': 'Pallets', 'es': 'Palets'},
    'cat_equipment': {'fr': 'Équipement', 'en': 'Equipment', 'es': 'Equipo'},
    'cat_bbq': {'fr': 'BBQ', 'en': 'BBQ', 'es': 'Parrilla (BBQ)'},
    'cat_tv': {
      'fr': 'Grand téléviseur',
      'en': 'Large TV',
      'es': 'Televisor grande',
    },
    'cat_boxes': {'fr': 'Boîtes', 'en': 'Boxes', 'es': 'Cajas'},
    'cat_motorcycle': {'fr': 'Moto', 'en': 'Motorcycle', 'es': 'Motocicleta'},
    'cat_atv': {'fr': 'VTT', 'en': 'ATV', 'es': 'Cuatrimoto (VTT)'},
    'cat_small_move': {
      'fr': 'Petit déménagement',
      'en': 'Small move',
      'es': 'Mudanza pequeña',
    },

    // ---------- Mechanic services ----------
    'svc_battery_boost': {
      'fr': 'Survoltage de batterie',
      'en': 'Battery boost',
      'es': 'Arranque de batería',
    },
    'svc_battery_replacement': {
      'fr': 'Remplacement de batterie',
      'en': 'Battery replacement',
      'es': 'Reemplazo de batería',
    },
    'svc_oil_change': {
      'fr': "Changement d'huile",
      'en': 'Oil change',
      'es': 'Cambio de aceite',
    },
    'svc_brakes': {'fr': 'Freins', 'en': 'Brakes', 'es': 'Frenos'},
    'svc_tires': {'fr': 'Pneus', 'en': 'Tires', 'es': 'Neumáticos'},
    'svc_suspension': {
      'fr': 'Suspension',
      'en': 'Suspension',
      'es': 'Suspensión',
    },
    'svc_starter': {
      'fr': 'Démarreur',
      'en': 'Starter',
      'es': 'Motor de arranque',
    },
    'svc_alternator': {
      'fr': 'Alternateur',
      'en': 'Alternator',
      'es': 'Alternador',
    },
    'svc_obd_diagnostic': {
      'fr': 'Diagnostic OBD',
      'en': 'OBD diagnostic',
      'es': 'Diagnóstico OBD',
    },
    'svc_warning_light': {
      'fr': 'Voyant lumineux',
      'en': 'Warning light',
      'es': 'Luz testigo',
    },
    'svc_wont_start': {
      'fr': 'Ne démarre pas',
      'en': "Won't start",
      'es': 'No arranca',
    },
    'svc_noise_vibration': {
      'fr': 'Bruit ou vibration',
      'en': 'Noise or vibration',
      'es': 'Ruido o vibración',
    },
    'svc_pre_purchase_inspection': {
      'fr': 'Inspection pré-achat',
      'en': 'Pre-purchase inspection',
      'es': 'Inspección previa a la compra',
    },
    'svc_roadside_emergency': {
      'fr': 'Urgence routière',
      'en': 'Roadside emergency',
      'es': 'Emergencia en carretera',
    },
    'svc_other': {'fr': 'Autre', 'en': 'Other', 'es': 'Otro'},

    // ---------- Driver recruitment ----------
    // 2026-11-13 (propriétaire) : la page chauffeur s'ouvre sur le gain,
    // avec la fourchette annoncée aux recrues, pas sur le dossier à remplir.
    'driver_hero_headline': {
      'fr': 'Gagnez environ 80 \$ à 120 \$ par livraison avec votre pick-up ou votre fourgon.',
      'en': 'Earn about \$80 to \$120 per delivery with your pickup or van.',
      'es': 'Gana unos 80 \$ a 120 \$ por entrega con tu camioneta o tu furgón.',
    },
    'driver_hero_sub': {
      'fr':
          'Pour une livraison de 2 à 4 articles, payée à la livraison et non à l’heure. Les pourboires sont à vous à 100 %. Vous choisissez vos heures, votre zone et vos livraisons.',
      'en':
          'For a delivery of 2 to 4 items, paid per delivery, not per hour. Tips are 100% yours. You choose your hours, your area and your deliveries.',
      'es':
          'Por una entrega de 2 a 4 artículos, pagada por entrega y no por hora. Las propinas son 100 % tuyas. Tú eliges tus horas, tu zona y tus entregas.',
    },
    'driver_pending_verification': {
      'fr': 'En attente de vérification',
      'en': 'Pending verification',
      'es': 'Pendiente de verificación',
    },

    // ---------- Driver onboarding screen (Bloc K) ----------
    'driver_onboarding_title': {
      'fr': 'Inscription chauffeur',
      'en': 'Driver sign-up',
      'es': 'Registro de conductor',
    },
    'driver_onboarding_subtitle': {
      'fr': 'Complétez votre profil pour commencer à recevoir des demandes.',
      'en': 'Complete your profile to start receiving requests.',
      'es': 'Completa tu perfil para empezar a recibir solicitudes.',
    },
    'driver_onboarding_backend_not_configured': {
      'fr':
          "Backend Firebase non configuré sur cet environnement : l'inscription réelle est indisponible.",
      'en':
          'Firebase backend not configured on this environment: real sign-up is unavailable.',
      'es':
          'Backend de Firebase no configurado en este entorno: el registro real no está disponible.',
    },
    'driver_onboarding_step_profile': {
      'fr': 'Profil',
      'en': 'Profile',
      'es': 'Perfil',
    },
    'driver_onboarding_step_vehicle': {
      'fr': 'Véhicule',
      'en': 'Vehicle',
      'es': 'Vehículo',
    },
    'driver_onboarding_step_pricing': {
      'fr': 'Tarification',
      'en': 'Pricing',
      'es': 'Tarifas',
    },
    'driver_onboarding_step_documents': {
      'fr': 'Documents',
      'en': 'Documents',
      'es': 'Documentos',
    },
    'driver_onboarding_submitting': {
      'fr': 'Envoi en cours...',
      'en': 'Submitting...',
      'es': 'Enviando...',
    },
    'driver_onboarding_submit': {
      'fr': 'Soumettre mon inscription',
      'en': 'Submit my registration',
      'es': 'Enviar mi registro',
    },
    'driver_onboarding_password_label': {
      'fr': 'Mot de passe (min. 6 caractères)',
      'en': 'Password (min. 6 characters)',
      'es': 'Contraseña (mín. 6 caracteres)',
    },
    'driver_onboarding_city_label': {
      'fr': 'Ville / base de service',
      'en': 'City / service base',
      'es': 'Ciudad / base de servicio',
    },
    'driver_onboarding_service_radius_label': {
      'fr': 'Rayon de service maximal',
      'en': 'Maximum service radius',
      'es': 'Radio de servicio máximo',
    },
    'driver_onboarding_languages_spoken': {
      'fr': 'Langues parlées',
      'en': 'Languages spoken',
      'es': 'Idiomas hablados',
    },
    'driver_onboarding_vehicle_type': {
      'fr': 'Type de véhicule',
      'en': 'Vehicle type',
      'es': 'Tipo de vehículo',
    },
    'driver_onboarding_suv_note': {
      'fr':
          'VUS sans remorque : petits articles seulement (par exemple boîtes, table, chaises, commode). Vous recevrez moins d’offres qu’avec une remorque ou un camion.',
      'en':
          'SUV without a trailer: small items only (for example boxes, table, chairs, dresser). You will receive fewer offers than with a trailer or a truck.',
      'es':
          'SUV sin remolque: solo artículos pequeños (por ejemplo cajas, mesa, sillas, cómoda). Recibirás menos ofertas que con un remolque o un camión.',
    },
    'driver_onboarding_make_model': {
      'fr': 'Marque et modèle',
      'en': 'Make and model',
      'es': 'Marca y modelo',
    },
    'driver_onboarding_year': {'fr': 'Année', 'en': 'Year', 'es': 'Año'},
    'driver_onboarding_plate': {
      'fr': "Plaque d'immatriculation",
      'en': 'License plate',
      'es': 'Placa de matrícula',
    },
    'driver_onboarding_max_payload': {
      'fr': 'Charge utile maximale (kg)',
      'en': 'Maximum payload (kg)',
      'es': 'Carga útil máxima (kg)',
    },
    'driver_onboarding_vehicle_photos': {
      'fr': 'Photos du véhicule',
      'en': 'Vehicle photos',
      'es': 'Fotos del vehículo',
    },
    'driver_onboarding_accepted_item_types': {
      'fr': "Types d'objets acceptés",
      'en': 'Accepted item types',
      'es': 'Tipos de artículos aceptados',
    },
    'driver_onboarding_loading_assistance': {
      'fr': 'Je suis disponible pour aider au chargement et au déchargement',
      'en': 'I’m available to help load and unload items',
      'es': 'Estoy disponible para ayudar a cargar y descargar objetos',
    },
    'driver_onboarding_hourly_rate': {
      'fr': 'Tarif horaire (\$)',
      'en': 'Hourly rate (\$)',
      'es': 'Tarifa por hora (\$)',
    },
    'driver_onboarding_per_km_rate': {
      'fr': 'Tarif par kilomètre (\$)',
      'en': 'Rate per kilometer (\$)',
      'es': 'Tarifa por kilómetro (\$)',
    },
    'driver_onboarding_fees_info': {
      'fr':
          "Vous pourrez ajuster vos frais forfaitaires par catégorie, vos frais d'attente et vos frais d'arrêt additionnel depuis votre tableau de bord.",
      'en':
          'You will be able to adjust your flat fees per category, waiting fees and additional stop fees from your dashboard.',
      'es':
          'Podrás ajustar tus tarifas fijas por categoría, tarifas de espera y tarifas de parada adicional desde tu panel.',
    },
    'driver_onboarding_upload_license': {
      'fr': 'Téléverser le permis de conduire',
      'en': "Upload driver's license",
      'es': 'Subir la licencia de conducir',
    },
    'driver_onboarding_upload_insurance': {
      'fr': "Téléverser l'attestation d'assurance",
      'en': 'Upload insurance certificate',
      'es': 'Subir el certificado de seguro',
    },
    // ---------- BUG-U-01 (Phase 7, Bloc U) — sélection réelle de document ----------
    'driver_onboarding_document_source_camera': {
      'fr': 'Prendre une photo',
      'en': 'Take a photo',
      'es': 'Tomar una foto',
    },
    'driver_onboarding_document_source_gallery': {
      'fr': 'Choisir depuis la galerie',
      'en': 'Choose from gallery',
      'es': 'Elegir de la galería',
    },
    'driver_onboarding_document_none_selected': {
      'fr': 'Aucun fichier sélectionné',
      'en': 'No file selected',
      'es': 'Ningún archivo seleccionado',
    },
    'driver_onboarding_document_select': {
      'fr': 'Sélectionner',
      'en': 'Select',
      'es': 'Seleccionar',
    },
    'driver_onboarding_document_edit': {
      'fr': 'Modifier',
      'en': 'Edit',
      'es': 'Modificar',
    },
    'driver_onboarding_error_document_pick_failed': {
      'fr': 'Impossible de sélectionner ce fichier. Réessayez.',
      'en': 'Unable to select this file. Please try again.',
      'es': 'No se pudo seleccionar este archivo. Inténtelo de nuevo.',
    },
    'driver_onboarding_consent_verification': {
      'fr': 'Je consens à la vérification de mon identité et de mes documents.',
      'en': 'I consent to the verification of my identity and documents.',
      'es': 'Doy mi consentimiento para verificar mi identidad y documentos.',
    },
    'driver_onboarding_consent_terms': {
      'fr':
          "J'accepte les conditions de la plateforme et l'entente fournisseur.",
      'en': 'I accept the platform terms and the provider agreement.',
      'es': 'Acepto los términos de la plataforma y el acuerdo de proveedor.',
    },
    'driver_onboarding_error_backend_not_configured': {
      'fr': 'Backend Firebase non configuré sur cet environnement.',
      'en': 'Firebase backend not configured on this environment.',
      'es': 'Backend de Firebase no configurado en este entorno.',
    },
    'driver_onboarding_error_account_creation_failed': {
      'fr': 'La création du compte a échoué.',
      'en': 'Account creation failed.',
      'es': 'La creación de la cuenta falló.',
    },
    'driver_onboarding_error_invalid_session': {
      'fr': "Session invalide après inscription.",
      'en': 'Invalid session after sign-up.',
      'es': 'Sesión inválida después del registro.',
    },
    'driver_onboarding_error_generic_prefix': {
      'fr': "L'inscription a échoué :",
      'en': 'Sign-up failed:',
      'es': 'El registro falló:',
    },
    'driver_onboarding_pending_message': {
      'fr':
          'Merci pour votre inscription comme chauffeur! Notre équipe examine votre profil et vos documents. Vous recevrez une confirmation par courriel une fois votre compte approuvé.',
      'en':
          'Thank you for signing up as a driver! Our team is reviewing your profile and documents. You will receive an email confirmation once your account is approved.',
      'es':
          '¡Gracias por registrarte como conductor! Nuestro equipo está revisando tu perfil y documentos. Recibirás una confirmación por correo electrónico una vez que tu cuenta sea aprobada.',
    },

    // ---------- Mechanic onboarding screen (Bloc K) ----------
    'mechanic_onboarding_title': {
      'fr': 'Inscription mécanicien mobile',
      'en': 'Mobile mechanic sign-up',
      'es': 'Registro de mecánico móvil',
    },
    'mechanic_onboarding_subtitle': {
      'fr': 'Complétez votre profil pour commencer à recevoir des demandes.',
      'en': 'Complete your profile to start receiving requests.',
      'es': 'Completa tu perfil para empezar a recibir solicitudes.',
    },
    'mechanic_onboarding_step_profile': {
      'fr': 'Profil',
      'en': 'Profile',
      'es': 'Perfil',
    },
    'mechanic_onboarding_step_specialties': {
      'fr': 'Spécialités',
      'en': 'Specialties',
      'es': 'Especialidades',
    },
    'mechanic_onboarding_step_pricing': {
      'fr': 'Tarification',
      'en': 'Pricing',
      'es': 'Tarifas',
    },
    'mechanic_onboarding_step_documents': {
      'fr': 'Documents',
      'en': 'Documents',
      'es': 'Documentos',
    },
    'mechanic_onboarding_submit': {
      'fr': 'Soumettre mon inscription',
      'en': 'Submit my registration',
      'es': 'Enviar mi registro',
    },
    'mechanic_onboarding_business_name': {
      'fr': "Nom d'entreprise",
      'en': 'Business name',
      'es': 'Nombre de la empresa',
    },
    'mechanic_onboarding_specialties_title': {
      'fr': 'Spécialités mécaniques',
      'en': 'Mechanical specialties',
      'es': 'Especialidades mecánicas',
    },
    'mechanic_onboarding_years_experience': {
      'fr': "Années d'expérience",
      'en': 'Years of experience',
      'es': 'Años de experiencia',
    },
    'mechanic_onboarding_certifications': {
      'fr': 'Certifications professionnelles (optionnel)',
      'en': 'Professional certifications (optional)',
      'es': 'Certificaciones profesionales (opcional)',
    },
    'mechanic_onboarding_emergency_availability': {
      'fr': 'Disponibilité urgences',
      'en': 'Emergency availability',
      'es': 'Disponibilidad para emergencias',
    },
    'mechanic_onboarding_evening_availability': {
      'fr': 'Disponibilité en soirée',
      'en': 'Evening availability',
      'es': 'Disponibilidad por la noche',
    },
    'mechanic_onboarding_weekend_availability': {
      'fr': 'Disponibilité fin de semaine',
      'en': 'Weekend availability',
      'es': 'Disponibilidad de fin de semana',
    },
    'mechanic_onboarding_hourly_labor_rate': {
      'fr': "Tarif horaire de main-d'œuvre (\$)",
      'en': 'Hourly labor rate (\$)',
      'es': 'Tarifa horaria de mano de obra (\$)',
    },
    'mechanic_onboarding_travel_fee': {
      'fr': 'Frais de déplacement (\$)',
      'en': 'Travel fee (\$)',
      'es': 'Tarifa de desplazamiento (\$)',
    },
    'mechanic_onboarding_fees_info': {
      'fr':
          'Vous pourrez configurer vos forfaits à prix fixe, frais de diagnostic et majoration sur pièces depuis votre tableau de bord.',
      'en':
          'You will be able to configure your flat-rate packages, diagnostic fees and parts markup from your dashboard.',
      'es':
          'Podrás configurar tus paquetes de precio fijo, tarifas de diagnóstico y recargo en piezas desde tu panel.',
    },
    'mechanic_onboarding_upload_id': {
      'fr': "Téléverser une pièce d'identité",
      'en': 'Upload an ID document',
      'es': 'Subir un documento de identidad',
    },
    'mechanic_onboarding_upload_liability_insurance': {
      'fr': "Téléverser l'attestation d'assurance responsabilité",
      'en': 'Upload liability insurance certificate',
      'es': 'Subir el certificado de seguro de responsabilidad civil',
    },
    'mechanic_onboarding_business_number': {
      'fr': "Numéro d'entreprise (optionnel)",
      'en': 'Business number (optional)',
      'es': 'Número de empresa (opcional)',
    },
    'mechanic_onboarding_go_to_dashboard': {
      'fr': 'Voir mon tableau de bord',
      'en': 'Go to my dashboard',
      'es': 'Ir a mi panel',
    },
    'mechanic_onboarding_pending_message': {
      'fr':
          'Merci pour votre inscription comme mécanicien mobile! Notre équipe examine votre profil et vos documents. Vous recevrez une confirmation par courriel une fois votre compte approuvé.',
      'en':
          'Thank you for signing up as a mobile mechanic! Our team is reviewing your profile and documents. You will receive an email confirmation once your account is approved.',
      'es':
          '¡Gracias por registrarte como mecánico móvil! Nuestro equipo está revisando tu perfil y documentos. Recibirás una confirmación por correo electrónico una vez que tu cuenta sea aprobada.',
    },

    // ---------- Mechanic recruitment ----------
    'mech_provider_hero_headline': {
      'fr': "Plus de demandes. Moins de temps à chercher des clients.",
      'en': 'More jobs. Less time searching for customers.',
      'es': 'Más trabajos. Menos tiempo buscando clientes.',
    },
    'mech_provider_hero_sub': {
      'fr':
          'Définissez votre horaire, choisissez votre zone de service et recevez des demandes pertinentes sans gérer une infinité d\'appels.',
      'en':
          'Set your schedule, choose your service area and receive relevant requests without managing endless phone calls.',
      'es':
          'Establece tu horario, elige tu área de servicio y recibe solicitudes relevantes sin gestionar llamadas interminables.',
    },
    'mech_provider_fr_support': {
      'fr':
          'On vous connecte à nos clients. Vous vous connectez selon votre horaire et acceptez les interventions qui vous conviennent.',
      'en':
          'We connect you with our customers. You log in on your schedule and accept the jobs that suit you.',
      'es':
          'Te conectamos con nuestros clientes. Te conectas según tu horario y aceptas los trabajos que te convengan.',
    },

    // ---------- Pricing / payment ----------
    'pricing_title': {'fr': 'Tarifs', 'en': 'Pricing', 'es': 'Precios'},
    'pricing_mvp_notice': {
      'fr':
          "Au stade actuel, le paiement se fait directement entre le client et le fournisseur.",
      'en':
          'At this stage, payment takes place directly between the customer and the provider.',
      'es':
          'En esta etapa, el pago se realiza directamente entre el cliente y el proveedor.',
    },
    'payment_cash': {'fr': 'Comptant', 'en': 'Cash', 'es': 'Efectivo'},
    'payment_interac': {
      'fr': 'Virement Interac',
      'en': 'Interac e-Transfer',
      'es': 'Transferencia Interac',
    },
    'payment_arrangement': {
      'fr': 'Entente convenue avec le fournisseur',
      'en': 'Payment arrangement confirmed with provider',
      'es': 'Acuerdo de pago confirmado con el proveedor',
    },

    // ---------- Footer / legal ----------
    'footer_rights': {
      'fr': 'Tous droits réservés.',
      'en': 'All rights reserved.',
      'es': 'Todos los derechos reservados.',
    },
    'footer_privacy': {
      'fr': 'Politique de confidentialité',
      'en': 'Privacy Policy',
      'es': 'Política de privacidad',
    },
    'footer_terms': {
      'fr': "Conditions d'utilisation",
      'en': 'Terms of Service',
      'es': 'Términos de servicio',
    },
    'footer_cancellation_policy': {
      'fr': "Politique d'annulation",
      'en': 'Cancellation Policy',
      'es': 'Política de cancelación',
    },
    'footer_legal_column_title': {'fr': 'Légal', 'en': 'Legal', 'es': 'Legal'},

    // ---------- Trust ----------
    'trust_identity_verified': {
      'fr': 'Identité vérifiée',
      'en': 'Identity verified',
      'es': 'Identidad verificada',
    },
    'trust_documents_verified': {
      'fr': 'Documents vérifiés',
      'en': 'Documents verified',
      'es': 'Documentos verificados',
    },
    'trust_vehicle_verified': {
      'fr': 'Véhicule vérifié',
      'en': 'Vehicle verified',
      'es': 'Vehículo verificado',
    },
    'trust_member_since': {
      'fr': 'Membre depuis',
      'en': 'Member since',
      'es': 'Miembro desde',
    },
    'trust_completed_jobs': {
      'fr': 'Emplois complétés',
      'en': 'Completed jobs',
      'es': 'Trabajos completados',
    },

    // ---------- Testimonials ----------
    'testimonial_placeholder_label': {
      'fr': 'Témoignage exemple — à remplacer par un avis client vérifié',
      'en': 'Example testimonial — replace with verified customer review',
      'es':
          'Testimonio de ejemplo — reemplazar con reseña de cliente verificada',
    },

    // ---------- Vehicle categories (VehicleCategory enum) ----------
    'vehicle_cat_car': {'fr': 'Voiture', 'en': 'Car', 'es': 'Auto'},
    'vehicle_cat_suv': {'fr': 'VUS', 'en': 'SUV', 'es': 'Camioneta SUV'},
    'vehicle_cat_minivan': {
      'fr': 'Fourgonnette',
      'en': 'Minivan',
      'es': 'Minivan',
    },
    'vehicle_cat_cargo_van': {
      'fr': 'Fourgon cargo',
      'en': 'Cargo Van',
      'es': 'Furgoneta de carga',
    },
    'vehicle_cat_pickup_truck': {
      'fr': 'Camionnette',
      'en': 'Pickup Truck',
      'es': 'Camioneta pickup',
    },
    'vehicle_cat_cube_truck': {
      'fr': 'Camion cube',
      'en': 'Cube Truck',
      'es': 'Camión cubo',
    },
    'vehicle_cat_truck': {'fr': 'Camion', 'en': 'Truck', 'es': 'Camión'},
    'vehicle_cat_trailer': {
      'fr': 'Remorque',
      'en': 'Trailer',
      'es': 'Remolque',
    },
    'vehicle_cat_suv_with_trailer': {
      'fr': 'VUS avec remorque',
      'en': 'SUV with trailer',
      'es': 'SUV con remolque',
    },
    'vehicle_cat_small_commercial': {
      'fr': 'Véhicule commercial léger',
      'en': 'Small Commercial Vehicle',
      'es': 'Vehículo comercial ligero',
    },
    'vehicle_cat_other': {'fr': 'Autre', 'en': 'Other', 'es': 'Otro'},

    // ---------- Statuts chauffeur (DriverStatus enum) ----------
    'driver_status_registration_incomplete': {
      'fr': 'Inscription incomplète',
      'en': 'Registration incomplete',
      'es': 'Registro incompleto',
    },
    'driver_status_pending_review': {
      'fr': 'En attente de révision',
      'en': 'Pending review',
      'es': 'Pendiente de revisión',
    },
    'driver_status_documents_required': {
      'fr': 'Documents requis',
      'en': 'Documents required',
      'es': 'Documentos requeridos',
    },
    'driver_status_approved': {
      'fr': 'Approuvé',
      'en': 'Approved',
      'es': 'Aprobado',
    },
    'driver_status_rejected': {
      'fr': 'Refusé',
      'en': 'Rejected',
      'es': 'Rechazado',
    },
    'driver_status_suspended': {
      'fr': 'Suspendu',
      'en': 'Suspended',
      'es': 'Suspendido',
    },
    'driver_status_inactive': {
      'fr': 'Inactif',
      'en': 'Inactive',
      'es': 'Inactivo',
    },

    // ---------- Profil fournisseur (ProviderProfileTab, Bloc K) ----------
    'provider_profile_title': {
      'fr': 'Mon profil fournisseur',
      'en': 'My provider profile',
      'es': 'Mi perfil de proveedor',
    },
    'provider_profile_my_services': {
      'fr': 'Mes services',
      'en': 'My services',
      'es': 'Mis servicios',
    },
    'provider_profile_accepted_vehicles': {
      'fr': 'Véhicules acceptés',
      'en': 'Accepted vehicles',
      'es': 'Vehículos aceptados',
    },
    'provider_profile_pricing': {
      'fr': 'Tarification',
      'en': 'Pricing',
      'es': 'Tarifas',
    },
    'provider_profile_documents': {
      'fr': 'Documents',
      'en': 'Documents',
      'es': 'Documentos',
    },
    'provider_profile_id_document': {
      'fr': "Pièce d'identité",
      'en': 'ID document',
      'es': 'Documento de identidad',
    },
    'provider_profile_insurance': {
      'fr': 'Assurance',
      'en': 'Insurance',
      'es': 'Seguro',
    },
    'provider_profile_reviews_received': {
      'fr': 'Avis reçus',
      'en': 'Reviews received',
      'es': 'Reseñas recibidas',
    },
    'provider_profile_no_reviews_yet': {
      'fr': 'Aucun avis pour le moment.',
      'en': 'No reviews yet.',
      'es': 'Todavía no hay reseñas.',
    },
    'provider_profile_support': {
      'fr': 'Support technique',
      'en': 'Technical support',
      'es': 'Soporte técnico',
    },
    'provider_profile_support_hint': {
      'fr': 'Une question ? Écrivez-nous à info@movi-k.com',
      'en': 'A question? Write to us at info@movi-k.com',
      'es': '¿Una pregunta? Escríbanos a info@movi-k.com',
    },

    // ---------- Messagerie client (CustomerMessagesTab, Bloc K) ----------
    'customer_messages_title': {
      'fr': 'Messagerie intégrée',
      'en': 'Integrated messaging',
      'es': 'Mensajería integrada',
    },
    'customer_messages_body': {
      'fr':
          'La messagerie en temps réel entre clients et fournisseurs sera bientôt disponible.',
      'en':
          'Real-time messaging between customers and providers will be available soon.',
      'es':
          'La mensajería en tiempo real entre clientes y proveedores estará disponible pronto.',
    },

    // ---------- Statuts document (DriverDocumentStatus enum) ----------
    'doc_status_missing': {'fr': 'Manquant', 'en': 'Missing', 'es': 'Faltante'},
    'doc_status_uploaded': {
      'fr': 'Téléversé',
      'en': 'Uploaded',
      'es': 'Cargado',
    },
    'doc_status_pending_review': {
      'fr': 'En attente de révision',
      'en': 'Pending review',
      'es': 'Pendiente de revisión',
    },
    'doc_status_approved': {
      'fr': 'Approuvé',
      'en': 'Approved',
      'es': 'Aprobado',
    },
    'doc_status_rejected': {
      'fr': 'Refusé',
      'en': 'Rejected',
      'es': 'Rechazado',
    },
    'doc_status_expired': {'fr': 'Expiré', 'en': 'Expired', 'es': 'Vencido'},
    'doc_status_replacement_required': {
      'fr': 'Remplacement requis',
      'en': 'Replacement required',
      'es': 'Reemplazo requerido',
    },

    // ---------- Types de document (DriverDocumentType enum) ----------
    'doc_type_drivers_licence': {
      'fr': 'Permis de conduire',
      'en': "Driver's licence",
      'es': 'Licencia de conducir',
    },
    'doc_type_vehicle_registration': {
      'fr': 'Immatriculation',
      'en': 'Vehicle registration',
      'es': 'Matrícula del vehículo',
    },
    'doc_type_insurance': {
      'fr': 'Assurance',
      'en': 'Insurance',
      'es': 'Seguro',
    },
    'doc_type_identity': {
      'fr': "Pièce d'identité",
      'en': 'Identity document',
      'es': 'Documento de identidad',
    },
    'doc_type_vehicle_photo': {
      'fr': 'Photo du véhicule',
      'en': 'Vehicle photo',
      'es': 'Foto del vehículo',
    },
    // Documents chauffeur (Daniel, 2026-11-12) : permis recto/verso, plus de
    // pièce d'identité, documents reçus par courriel ajoutés par un agent.
    'doc_slot_licence_front': {
      'fr': 'Permis de conduire — recto',
      'en': "Driver's licence — front",
      'es': 'Licencia de conducir — anverso',
    },
    'doc_slot_licence_back': {
      'fr': 'Permis de conduire — verso',
      'en': "Driver's licence — back",
      'es': 'Licencia de conducir — reverso',
    },
    'admin_driver_doc_add': {
      'fr': 'Ajouter',
      'en': 'Add',
      'es': 'Añadir',
    },
    'admin_driver_doc_add_hint': {
      'fr':
          'Document reçu par courriel à info@movi-k.com ? Ajoutez-le à sa place, puis approuvez-le.',
      'en':
          'Document received by email at info@movi-k.com? Add it in its place, then approve it.',
      'es':
          '¿Documento recibido por correo en info@movi-k.com? Añádelo en su lugar y luego apruébalo.',
    },
    'admin_driver_doc_missing': {
      'fr': 'Manquant',
      'en': 'Missing',
      'es': 'Falta',
    },
    'admin_driver_doc_required': {
      'fr': 'Obligatoire',
      'en': 'Required',
      'es': 'Obligatorio',
    },
    'admin_driver_doc_added_by_staff': {
      'fr': 'Ajouté par l’équipe',
      'en': 'Added by the team',
      'es': 'Añadido por el equipo',
    },
    'admin_driver_doc_add_success': {
      'fr': 'Document ajouté. Vérifiez-le, puis approuvez-le.',
      'en': 'Document added. Check it, then approve it.',
      'es': 'Documento añadido. Revísalo y luego apruébalo.',
    },
    'admin_driver_doc_add_error': {
      'fr': 'Impossible d’ajouter ce document.',
      'en': 'Unable to add this document.',
      'es': 'No se pudo añadir este documento.',
    },
    'admin_driver_doc_too_large': {
      'fr': 'Fichier trop lourd : 8 Mo au maximum.',
      'en': 'File too large: 8 MB maximum.',
      'es': 'Archivo demasiado pesado: 8 MB como máximo.',
    },
    'admin_driver_doc_legacy_licence': {
      'fr': 'Couvert par l’ancien envoi du permis (une seule image).',
      'en': 'Covered by the earlier licence upload (single image).',
      'es': 'Cubierto por el envío anterior de la licencia (una sola imagen).',
    },
    'admin_driver_doc_others': {
      'fr': 'Autres documents',
      'en': 'Other documents',
      'es': 'Otros documentos',
    },
    'admin_driver_doc_vehicle_main_photo': {
      'fr': 'Photo principale du v\u00e9hicule',
      'en': 'Main vehicle photo',
      'es': 'Foto principal del veh\u00edculo',
    },
    'admin_driver_doc_vehicle_rear_photo': {
      'fr': 'Photo arri\u00e8re du v\u00e9hicule',
      'en': 'Rear vehicle photo',
      'es': 'Foto trasera del veh\u00edculo',
    },
    'admin_driver_doc_vehicle_plate_photo': {
      'fr': 'Photo de la plaque d\u2019immatriculation',
      'en': 'License plate photo',
      'es': 'Foto de la placa de matr\u00edcula',
    },

    'doc_type_other': {
      'fr': 'Autre document',
      'en': 'Other document',
      'es': 'Otro documento',
    },

    // ---------- Portail analyste /admin/chauffeurs (Phase 2) ----------
    'admin_drivers_title': {
      'fr': 'Dossiers chauffeurs',
      'en': 'Driver applications',
      'es': 'Expedientes de conductores',
    },
    'admin_drivers_filter_all': {'fr': 'Tous', 'en': 'All', 'es': 'Todos'},
    'admin_drivers_filter_ready_to_deliver': {
      'fr': 'Prêts à livrer',
      'en': 'Ready to deliver',
      'es': 'Listos para entregar',
    },
    'admin_drivers_filter_not_ready': {
      'fr': 'Pas encore prêts',
      'en': 'Not ready yet',
      'es': 'Aún no listos',
    },
    'admin_drivers_filter_ready_hint': {
      'fr': 'Prêt à livrer = approuvé, documents validés et versements Stripe terminés (compte réel, identité et banque validées). Le serveur refuse toute livraison tant que ce n’est pas le cas.',
      'en': 'Ready to deliver = approved, documents validated and Stripe payouts complete (live account, identity and bank verified). The server refuses any delivery until then.',
      'es': 'Listo para entregar = aprobado, documentos validados y pagos Stripe completos (cuenta real, identidad y banco verificados). El servidor rechaza cualquier entrega hasta entonces.',
    },
    'admin_driver_payout_ready': {
      'fr': 'Versements OK',
      'en': 'Payouts OK',
      'es': 'Pagos OK',
    },
    'admin_driver_payout_sync': {
      'fr': 'Actualiser depuis Stripe',
      'en': 'Refresh from Stripe',
      'es': 'Actualizar desde Stripe',
    },
    'admin_driver_payout_sync_error': {
      'fr': 'Impossible de lire le compte chez Stripe pour le moment. Réessayez.',
      'en': 'Could not read the account at Stripe right now. Try again.',
      'es': 'No se pudo leer la cuenta en Stripe por ahora. Inténtelo de nuevo.',
    },
    'admin_driver_payout_under_review': {
      'fr': 'En examen chez Stripe',
      'en': 'Under review by Stripe',
      'es': 'En revisión por Stripe',
    },
    'admin_driver_payout_verdict_under_review': {
      'fr': 'Le chauffeur a terminé son formulaire Stripe ; Stripe vérifie (souvent quelques minutes, parfois 1 ou 2 jours ouvrables). Rien à faire de votre côté ni du sien : la fiche passera à « Versements OK » automatiquement.',
      'en': 'The driver completed the Stripe form; Stripe is verifying (often minutes, sometimes 1 or 2 business days). Nothing to do on either side: the file will switch to “Payouts OK” automatically.',
      'es': 'El conductor completó el formulario de Stripe; Stripe verifica (a menudo minutos, a veces 1 o 2 días hábiles). Nada que hacer por ninguna de las partes: la ficha pasará a «Pagos OK» automáticamente.',
    },
    'admin_driver_payout_incomplete': {
      'fr': 'Stripe incomplet',
      'en': 'Stripe incomplete',
      'es': 'Stripe incompleto',
    },
    'admin_driver_payout_test_account': {
      'fr': 'Compte Stripe en mode test',
      'en': 'Stripe account in test mode',
      'es': 'Cuenta Stripe en modo de prueba',
    },
    'admin_driver_payout_not_started': {
      'fr': 'Stripe pas commencé',
      'en': 'Stripe not started',
      'es': 'Stripe no iniciado',
    },
    'admin_driver_section_payouts': {
      'fr': 'Versements Stripe',
      'en': 'Stripe payouts',
      'es': 'Pagos Stripe',
    },
    'admin_driver_payout_row_account': {
      'fr': 'Compte Stripe créé en mode réel',
      'en': 'Stripe account created in live mode',
      'es': 'Cuenta Stripe creada en modo real',
    },
    'admin_driver_payout_row_account_test': {
      'fr': 'Compte Stripe créé en mode test seulement : à refaire en mode réel',
      'en': 'Stripe account created in test mode only: must be redone in live mode',
      'es': 'Cuenta Stripe creada solo en modo de prueba: debe rehacerse en modo real',
    },
    'admin_driver_payout_row_identity': {
      'fr': 'Identité validée par Stripe',
      'en': 'Identity verified by Stripe',
      'es': 'Identidad verificada por Stripe',
    },
    'admin_driver_payout_row_bank': {
      'fr': 'Compte bancaire validé par Stripe',
      'en': 'Bank account verified by Stripe',
      'es': 'Cuenta bancaria verificada por Stripe',
    },
    'admin_driver_payout_verdict_ready': {
      'fr': 'Stripe peut le payer : il peut accepter des livraisons (si son dossier est approuvé).',
      'en': 'Stripe can pay this driver: deliveries can be accepted (if the file is approved).',
      'es': 'Stripe puede pagarle: puede aceptar entregas (si su expediente está aprobado).',
    },
    'admin_driver_payout_verdict_incomplete': {
      'fr': 'Stripe attend encore une pièce ou le compte bancaire. Le serveur refuse ses livraisons jusque-là. Le chauffeur termine via « Configurer les versements » dans son tableau de bord.',
      'en': 'Stripe is still waiting for a document or the bank account. The server refuses deliveries until then. The driver finishes via “Set up payouts” in their dashboard.',
      'es': 'Stripe aún espera un documento o la cuenta bancaria. El servidor rechaza sus entregas hasta entonces. El conductor termina en «Configurar pagos» de su panel.',
    },
    'admin_driver_payout_verdict_test_account': {
      'fr': 'Ce compte a été créé pendant les tests : il n’existe pas en vrai argent. Archivez-le dans Centre de commande › Paiements Stripe, puis le chauffeur refait « Configurer les versements ».',
      'en': 'This account was created during testing: it does not exist in live mode. Archive it in Command center › Stripe payments, then the driver redoes “Set up payouts”.',
      'es': 'Esta cuenta se creó durante las pruebas: no existe en modo real. Archívela en Centro de mando › Pagos Stripe y el conductor vuelve a «Configurar pagos».',
    },
    'admin_driver_payout_verdict_not_started': {
      'fr': 'Le chauffeur n’a pas encore commencé l’inscription Stripe. Il ne pourra accepter aucune livraison tant que ce n’est pas terminé.',
      'en': 'The driver has not started the Stripe setup yet. No delivery can be accepted until it is complete.',
      'es': 'El conductor aún no ha comenzado el registro en Stripe. No podrá aceptar ninguna entrega hasta completarlo.',
    },
    'admin_drivers_filter_pending_review': {
      'fr': 'En attente',
      'en': 'Pending review',
      'es': 'Pendientes',
    },
    'admin_drivers_filter_documents_required': {
      'fr': 'Documents requis',
      'en': 'Documents required',
      'es': 'Documentos requeridos',
    },
    'admin_drivers_filter_approved': {
      'fr': 'Approuvés',
      'en': 'Approved',
      'es': 'Aprobados',
    },
    'admin_drivers_filter_rejected': {
      'fr': 'Refusés',
      'en': 'Rejected',
      'es': 'Rechazados',
    },
    'admin_drivers_filter_suspended': {
      'fr': 'Suspendus',
      'en': 'Suspended',
      'es': 'Suspendidos',
    },

    'admin_drivers_col_name': {'fr': 'Nom', 'en': 'Name', 'es': 'Nombre'},
    'admin_drivers_col_email': {
      'fr': 'Courriel',
      'en': 'Email',
      'es': 'Correo electrónico',
    },
    'admin_drivers_col_submitted_at': {
      'fr': 'Date de soumission',
      'en': 'Submission date',
      'es': 'Fecha de envío',
    },
    'admin_drivers_col_vehicle': {
      'fr': 'Véhicule',
      'en': 'Vehicle',
      'es': 'Vehículo',
    },
    'admin_drivers_col_status': {
      'fr': 'Statut',
      'en': 'Status',
      'es': 'Estado',
    },
    'admin_drivers_col_missing_docs': {
      'fr': 'Documents manquants',
      'en': 'Missing documents',
      'es': 'Documentos faltantes',
    },
    'admin_drivers_col_pending_docs': {
      'fr': 'Documents en attente',
      'en': 'Pending documents',
      'es': 'Documentos pendientes',
    },
    'admin_drivers_col_updated_at': {
      'fr': 'Dernière mise à jour',
      'en': 'Last update',
      'es': 'Última actualización',
    },

    'admin_drivers_loading': {
      'fr': 'Chargement des dossiers…',
      'en': 'Loading applications…',
      'es': 'Cargando expedientes…',
    },
    'admin_drivers_empty': {
      'fr': 'Aucun dossier chauffeur pour ce filtre.',
      'en': 'No driver applications for this filter.',
      'es': 'No hay expedientes de conductores para este filtro.',
    },
    'admin_drivers_error': {
      'fr': 'Impossible de charger les dossiers chauffeurs.',
      'en': 'Unable to load driver applications.',
      'es': 'No se pudieron cargar los expedientes de conductores.',
    },

    'admin_driver_detail_title': {
      'fr': 'Dossier chauffeur',
      'en': 'Driver application',
      'es': 'Expediente del conductor',
    },
    'admin_driver_section_profile': {
      'fr': 'Profil',
      'en': 'Profile',
      'es': 'Perfil',
    },
    'admin_driver_section_vehicle': {
      'fr': 'Véhicule',
      'en': 'Vehicle',
      'es': 'Vehículo',
    },
    'admin_driver_section_documents': {
      'fr': 'Documents',
      'en': 'Documents',
      'es': 'Documentos',
    },
    'admin_driver_section_notes': {
      'fr': 'Notes internes',
      'en': 'Internal notes',
      'es': 'Notas internas',
    },

    'admin_driver_field_first_name': {
      'fr': 'Prénom',
      'en': 'First name',
      'es': 'Nombre',
    },
    'admin_driver_field_last_name': {
      'fr': 'Nom',
      'en': 'Last name',
      'es': 'Apellido',
    },
    'admin_driver_field_phone': {
      'fr': 'Téléphone',
      'en': 'Phone',
      'es': 'Teléfono',
    },
    'admin_driver_field_email': {
      'fr': 'Courriel',
      'en': 'Email',
      'es': 'Correo electrónico',
    },
    'admin_driver_field_address': {
      'fr': 'Adresse',
      'en': 'Address',
      'es': 'Dirección',
    },
    'admin_driver_field_city': {'fr': 'Ville', 'en': 'City', 'es': 'Ciudad'},
    'admin_driver_field_province': {
      'fr': 'Province',
      'en': 'Province',
      'es': 'Provincia',
    },
    'admin_driver_field_postal_code': {
      'fr': 'Code postal',
      'en': 'Postal code',
      'es': 'Código postal',
    },
    'admin_driver_field_not_available': {
      'fr': 'Non renseigné',
      'en': 'Not provided',
      'es': 'No proporcionado',
    },

    'admin_driver_field_category': {
      'fr': 'Catégorie',
      'en': 'Category',
      'es': 'Categoría',
    },
    'admin_driver_field_make': {'fr': 'Marque', 'en': 'Make', 'es': 'Marca'},
    'admin_driver_field_model': {'fr': 'Modèle', 'en': 'Model', 'es': 'Modelo'},
    'admin_driver_field_year': {'fr': 'Année', 'en': 'Year', 'es': 'Año'},
    'admin_driver_field_color': {'fr': 'Couleur', 'en': 'Color', 'es': 'Color'},
    'admin_driver_field_plate': {'fr': 'Plaque', 'en': 'Plate', 'es': 'Placa'},
    'admin_driver_field_capacity': {
      'fr': 'Capacité',
      'en': 'Capacity',
      'es': 'Capacidad',
    },
    'admin_driver_field_vehicle_verified': {
      'fr': 'Statut de vérification',
      'en': 'Verification status',
      'es': 'Estado de verificación',
    },
    'admin_driver_verified': {
      'fr': 'Vérifié',
      'en': 'Verified',
      'es': 'Verificado',
    },
    'admin_driver_not_verified': {
      'fr': 'Non vérifié',
      'en': 'Not verified',
      'es': 'No verificado',
    },

    'admin_driver_doc_uploaded_at': {
      'fr': 'Date de téléversement',
      'en': 'Upload date',
      'es': 'Fecha de carga',
    },
    'admin_driver_doc_expires_at': {
      'fr': "Date d'expiration",
      'en': 'Expiration date',
      'es': 'Fecha de vencimiento',
    },
    'admin_driver_doc_no_documents': {
      'fr': 'Aucun document téléversé.',
      'en': 'No documents uploaded.',
      'es': 'No se han cargado documentos.',
    },
    'admin_driver_doc_load_error': {
      'fr': 'Les documents n’ont pas pu être chargés. Actualisez la page ; si l’erreur persiste, contactez le soutien technique.',
      'en': 'The documents could not be loaded. Refresh the page; if the error persists, contact technical support.',
      'es': 'No se pudieron cargar los documentos. Actualice la página; si el error persiste, contacte al soporte técnico.',
    },
    // SEC-05 (2026-10-28) : validation document par document.
    'admin_driver_doc_approve': {
      'fr': 'Approuver',
      'en': 'Approve',
      'es': 'Aprobar',
    },
    'admin_driver_doc_reject': {
      'fr': 'Rejeter',
      'en': 'Reject',
      'es': 'Rechazar',
    },
    'admin_driver_doc_reject_reason': {
      'fr': 'Motif (visible par le chauffeur)',
      'en': 'Reason (visible to the driver)',
      'es': 'Motivo (visible para el conductor)',
    },
    'admin_driver_doc_validated': {
      'fr': 'Document mis à jour.',
      'en': 'Document updated.',
      'es': 'Documento actualizado.',
    },
    'admin_driver_doc_validate_failed': {
      'fr': 'Mise à jour du document refusée.',
      'en': 'Document update refused.',
      'es': 'Actualización del documento rechazada.',
    },
    'admin_driver_doc_view': {
      'fr': 'Voir le document',
      'en': 'View document',
      'es': 'Ver documento',
    },
    'admin_driver_doc_comment': {
      'fr': 'Commentaire analyste',
      'en': 'Analyst comment',
      'es': 'Comentario del analista',
    },

    'admin_action_approve': {
      'fr': 'Approuver',
      'en': 'Approve',
      'es': 'Aprobar',
    },
    'admin_action_reject': {'fr': 'Refuser', 'en': 'Reject', 'es': 'Rechazar'},
    'admin_action_request_documents': {
      'fr': 'Demander un nouveau document',
      'en': 'Request a new document',
      'es': 'Solicitar un nuevo documento',
    },
    'admin_action_suspend': {
      'fr': 'Suspendre',
      'en': 'Suspend',
      'es': 'Suspender',
    },
    'admin_suspend_ordinary': {
      'fr': 'Suspension ordinaire',
      'en': 'Ordinary suspension',
      'es': 'Suspensión ordinaria',
    },
    'admin_suspend_urgent': {
      'fr': 'Suspension urgente',
      'en': 'Urgent suspension',
      'es': 'Suspensión urgente',
    },
    'admin_suspend_escalate': {
      'fr': 'Passer en suspension urgente',
      'en': 'Escalate to urgent suspension',
      'es': 'Cambiar a suspensión urgente',
    },
    'admin_action_reactivate': {
      'fr': 'Réactiver',
      'en': 'Reactivate',
      'es': 'Reactivar',
    },
    'admin_action_add_note': {
      'fr': 'Ajouter une note',
      'en': 'Add a note',
      'es': 'Agregar una nota',
    },

    'admin_confirm_approve_title': {
      'fr': 'Confirmer l\'approbation',
      'en': 'Confirm approval',
      'es': 'Confirmar aprobación',
    },
    'admin_confirm_approve_body': {
      'fr':
          'Ce chauffeur sera notifié et pourra ensuite décider lui-même de se mettre en ligne.',
      'en':
          'The driver will be notified and can then decide themselves when to go online.',
      'es':
          'Se notificará al conductor, quien luego decidirá por sí mismo cuándo conectarse.',
    },
    'admin_reason_reject_label': {
      'fr': 'Motif du refus',
      'en': 'Rejection reason',
      'es': 'Motivo del rechazo',
    },
    'admin_reason_reject_hint': {
      'fr': 'Expliquez pourquoi ce dossier est refusé…',
      'en': 'Explain why this application is being rejected…',
      'es': 'Explique por qué se rechaza este expediente…',
    },
    'admin_reason_request_documents_label': {
      'fr': 'Document(s) concerné(s) et motif',
      'en': 'Document(s) concerned and reason',
      'es': 'Documento(s) en cuestión y motivo',
    },
    'admin_reason_request_documents_hint': {
      'fr': 'Ex : permis illisible, assurance expirée…',
      'en': 'E.g.: illegible licence, expired insurance…',
      'es': 'Ej.: licencia ilegible, seguro vencido…',
    },
    'admin_reason_suspend_label': {
      'fr': 'Motif de la suspension',
      'en': 'Suspension reason',
      'es': 'Motivo de la suspensión',
    },
    'admin_note_hint': {
      'fr': 'Note interne (jamais visible au chauffeur)…',
      'en': 'Internal note (never visible to the driver)…',
      'es': 'Nota interna (nunca visible para el conductor)…',
    },
    'admin_note_empty': {
      'fr': 'Aucune note interne pour ce dossier.',
      'en': 'No internal notes for this application.',
      'es': 'No hay notas internas para este expediente.',
    },
    'admin_reason_required_error': {
      'fr': 'Un motif est requis (minimum 3 caractères).',
      'en': 'A reason is required (minimum 3 characters).',
      'es': 'Se requiere un motivo (mínimo 3 caracteres).',
    },

    'admin_action_success_approve': {
      'fr': 'Dossier approuvé avec succès.',
      'en': 'Application approved successfully.',
      'es': 'Expediente aprobado con éxito.',
    },
    'admin_action_success_reject': {
      'fr': 'Dossier refusé.',
      'en': 'Application rejected.',
      'es': 'Expediente rechazado.',
    },
    'admin_action_success_request_documents': {
      'fr': 'Demande de document envoyée au chauffeur.',
      'en': 'Document request sent to the driver.',
      'es': 'Solicitud de documento enviada al conductor.',
    },
    'admin_action_success_suspend': {
      'fr': 'Chauffeur suspendu.',
      'en': 'Driver suspended.',
      'es': 'Conductor suspendido.',
    },
    'admin_action_success_reactivate': {
      'fr': 'Chauffeur réactivé.',
      'en': 'Driver reactivated.',
      'es': 'Conductor reactivado.',
    },
    'admin_action_success_note': {
      'fr': 'Note ajoutée.',
      'en': 'Note added.',
      'es': 'Nota agregada.',
    },
    'admin_action_error': {
      'fr': "L'action a échoué. Veuillez réessayer.",
      'en': 'The action failed. Please try again.',
      'es': 'La acción falló. Por favor, inténtelo de nuevo.',
    },

    // ---------- Admin dashboard shell (Bloc K) ----------
    'admin_dashboard_title': {
      'fr': 'Administration Movi-k',
      'en': 'Movi-k Administration',
      'es': 'Administración Movi-k',
    },
    'admin_nav_overview': {
      'fr': "Vue d'ensemble",
      'en': 'Overview',
      'es': 'Resumen',
    },
    'admin_nav_drivers': {
      'fr': 'Chauffeurs',
      'en': 'Drivers',
      'es': 'Conductores',
    },
    'admin_nav_settings': {
      'fr': 'Paramètres',
      'en': 'Settings',
      'es': 'Configuración',
    },
    'admin_overview_market_title': {
      'fr': "Vue d'ensemble du marché",
      'en': 'Market overview',
      'es': 'Resumen del mercado',
    },
    'admin_overview_market_subtitle': {
      'fr':
          'Ces chiffres sont des hypothèses de validation interne pour les 60 premiers jours (données de démonstration).',
      'en':
          'These figures are internal validation assumptions for the first 60 days (demo data).',
      'es':
          'Estas cifras son hipótesis de validación interna para los primeros 60 días (datos de demostración).',
    },
    'admin_overview_metric_customers': {
      'fr': 'Clients',
      'en': 'Customers',
      'es': 'Clientes',
    },
    'admin_overview_metric_qualified_drivers': {
      'fr': 'Chauffeurs qualifiés',
      'en': 'Qualified drivers',
      'es': 'Conductores calificados',
    },
    'admin_overview_metric_qualified_mechanics': {
      'fr': 'Mécaniciens qualifiés',
      'en': 'Qualified mechanics',
      'es': 'Mecánicos calificados',
    },
    'admin_overview_metric_active_requests': {
      'fr': 'Demandes actives',
      'en': 'Active requests',
      'es': 'Solicitudes activas',
    },
    'admin_overview_metric_completed_bookings': {
      'fr': 'Réservations complétées',
      'en': 'Completed bookings',
      'es': 'Reservas completadas',
    },
    'admin_overview_metric_disputes': {
      'fr': 'Litiges',
      'en': 'Disputes',
      'es': 'Disputas',
    },
    'admin_overview_targets_title': {
      'fr': 'Cibles de validation interne (60 jours)',
      'en': 'Internal validation targets (60 days)',
      'es': 'Objetivos de validación interna (60 días)',
    },
    'admin_overview_target_mechanics': {
      'fr': '• 50 mécaniciens mobiles qualifiés',
      'en': '• 50 qualified mobile mechanics',
      'es': '• 50 mecánicos móviles calificados',
    },
    'admin_overview_target_drivers': {
      'fr': '• 30 chauffeurs de livraison qualifiés',
      'en': '• 30 qualified delivery drivers',
      'es': '• 30 conductores de entrega calificados',
    },
    'admin_overview_target_jobs': {
      'fr': '• 20 emplois complétés',
      'en': '• 20 completed jobs',
      'es': '• 20 trabajos completados',
    },
    'admin_overview_targets_disclaimer': {
      'fr':
          'Ces cibles sont des hypothèses internes, non des indicateurs publics.',
      'en': 'These targets are internal assumptions, not public indicators.',
      'es': 'Estos objetivos son hipótesis internas, no indicadores públicos.',
    },
    'admin_settings_title': {
      'fr': 'Paramètres de la plateforme',
      'en': 'Platform settings',
      'es': 'Configuración de la plataforma',
    },
    'admin_settings_monetization_title': {
      'fr': 'Monétisation future',
      'en': 'Future monetization',
      'es': 'Monetización futura',
    },
    'admin_settings_monetization_subtitle': {
      'fr':
          'Ces paramètres sont préparés pour une activation future. La commission est désactivée par défaut durant le MVP.',
      'en':
          'These settings are prepared for future activation. The commission is disabled by default during the MVP.',
      'es':
          'Estos ajustes están preparados para una activación futura. La comisión está desactivada por defecto durante el MVP.',
    },
    'admin_settings_enable_commission': {
      'fr': 'Activer la commission',
      'en': 'Enable commission',
      'es': 'Activar comisión',
    },
    'admin_settings_commission_percentage': {
      'fr': 'Pourcentage de commission',
      'en': 'Commission percentage',
      'es': 'Porcentaje de comisión',
    },
    'admin_settings_customer_booking_fee': {
      'fr': 'Frais de réservation client',
      'en': 'Customer booking fee',
      'es': 'Tarifa de reserva del cliente',
    },
    'admin_settings_local_save_notice': {
      'fr':
          'Ces paramètres sont sauvegardés localement pour cette démonstration et ne sont pas encore connectés à un moteur de facturation réel.',
      'en':
          'These settings are saved locally for this demo and are not yet connected to a real billing engine.',
      'es':
          'Estos ajustes se guardan localmente para esta demostración y aún no están conectados a un motor de facturación real.',
    },

    // ---------- Admin login screen (Bloc K) ----------
    // ADM-07 (2026-10-28) : section réservée aux administrateurs.
    'admin_only_section': {
      'fr': 'Cette section est réservée aux administrateurs. Votre compte analyste permet de consulter les données, pas de modifier le service.',
      'en': 'This section is for administrators only. Your analyst account can view data, not change the service.',
      'es': 'Esta sección está reservada a los administradores. Su cuenta de analista permite consultar los datos, no modificar el servicio.',
    },
    'admin_login_title': {
      'fr': 'Administration Movi-K',
      'en': 'Movi-K Administration',
      'es': 'Administración Movi-K',
    },
    'admin_login_subtitle': {
      'fr':
          'Accès réservé au personnel autorisé (analyste, admin, super-admin).',
      'en':
          'Access restricted to authorized staff (analyst, admin, super admin).',
      'es':
          'Acceso restringido al personal autorizado (analista, admin, super admin).',
    },
    'admin_login_backend_not_configured': {
      'fr':
          'Backend Firebase non configuré sur cet environnement. La connexion admin est indisponible.',
      'en':
          'Firebase backend not configured on this environment. Admin sign-in is unavailable.',
      'es':
          'Backend de Firebase no configurado en este entorno. El inicio de sesión de administrador no está disponible.',
    },
    'admin_login_email_label': {
      'fr': 'Courriel',
      'en': 'Email',
      'es': 'Correo electrónico',
    },
    'admin_login_password_label': {
      'fr': 'Mot de passe',
      'en': 'Password',
      'es': 'Contraseña',
    },
    'admin_login_submit': {
      'fr': 'Se connecter',
      'en': 'Sign in',
      'es': 'Iniciar sesión',
    },
    'admin_login_back_home': {
      'fr': "Retour à l'accueil",
      'en': 'Back to home',
      'es': 'Volver al inicio',
    },
    'admin_login_claims_verify_failed': {
      'fr':
          'Connexion réussie mais impossible de vérifier vos droits pour le moment. Veuillez réessayer dans quelques secondes.',
      'en':
          'Sign-in succeeded but we could not verify your permissions right now. Please try again in a few seconds.',
      'es':
          'Inicio de sesión exitoso, pero no se pudieron verificar sus permisos por el momento. Inténtelo de nuevo en unos segundos.',
    },
    'admin_login_access_denied': {
      'fr': "Ce compte n'a pas les droits d'administration requis.",
      'en': 'This account does not have the required administration rights.',
      'es': 'Esta cuenta no tiene los permisos de administración requeridos.',
    },
    'admin_login_claims_check_failed': {
      'fr':
          "Impossible de vérifier vos droits d'accès pour le moment. Vérifiez votre connexion et réessayez.",
      'en':
          'Unable to verify your access rights right now. Check your connection and try again.',
      'es':
          'No se pudieron verificar sus permisos de acceso por el momento. Verifique su conexión e inténtelo de nuevo.',
    },
    'admin_login_sign_out': {
      'fr': 'Se déconnecter',
      'en': 'Sign out',
      'es': 'Cerrar sesión',
    },

    'admin_no_access_title': {
      'fr': 'Accès refusé',
      'en': 'Access denied',
      'es': 'Acceso denegado',
    },
    'admin_no_access_body': {
      'fr':
          'Vous n\'avez pas les droits nécessaires pour consulter cette page.',
      'en': 'You do not have the required permissions to view this page.',
      'es': 'No tiene los permisos necesarios para ver esta página.',
    },

    'admin_notes_author_you': {'fr': 'Vous', 'en': 'You', 'es': 'Usted'},

    // ---------- Statut chauffeur — vue chauffeur (point 14) ----------
    'driver_status_view_title': {
      'fr': 'Statut de mon dossier',
      'en': 'My application status',
      'es': 'Estado de mi expediente',
    },
    'driver_status_pending_message': {
      'fr':
          'Votre dossier est en cours d\'analyse. Nous vous contacterons dès qu\'une décision sera prise.',
      'en':
          'Your application is under review. We will contact you as soon as a decision is made.',
      'es':
          'Su expediente está siendo revisado. Nos pondremos en contacto tan pronto como se tome una decisión.',
    },
    'driver_status_approved_message': {
      'fr':
          'Félicitations, votre compte chauffeur est approuvé! Vous pouvez maintenant décider quand vous mettre en ligne.',
      'en':
          'Congratulations, your driver account is approved! You can now decide when to go online.',
      'es':
          '¡Felicidades, su cuenta de conductor ha sido aprobada! Ahora puede decidir cuándo conectarse.',
    },
    'driver_status_rejected_message': {
      'fr': 'Votre dossier a été refusé.',
      'en': 'Your application has been rejected.',
      'es': 'Su expediente ha sido rechazado.',
    },
    'driver_status_documents_required_message': {
      'fr':
          'Un ou plusieurs documents doivent être corrigés ou remplacés avant de continuer.',
      'en':
          'One or more documents need to be corrected or replaced before continuing.',
      'es':
          'Uno o más documentos deben ser corregidos o reemplazados antes de continuar.',
    },
    'driver_status_suspended_message': {
      'fr': 'Votre compte chauffeur est temporairement suspendu.',
      'en': 'Your driver account is temporarily suspended.',
      'es': 'Su cuenta de conductor está temporalmente suspendida.',
    },
    'driver_status_reason_label': {
      'fr': 'Motif',
      'en': 'Reason',
      'es': 'Motivo',
    },
    'driver_status_go_to_dashboard': {
      'fr': 'Voir mon tableau de bord',
      'en': 'Go to my dashboard',
      'es': 'Ir a mi panel',
    },
    'driver_status_refresh': {
      'fr': 'Actualiser',
      'en': 'Refresh',
      'es': 'Actualizar',
    },
    'driver_status_registration_incomplete_message': {
      'fr':
          'Votre inscription est incomplète. Terminez votre profil pour soumettre votre candidature.',
      'en':
          'Your registration is incomplete. Complete your profile to submit your application.',
      'es':
          'Su registro está incompleto. Complete su perfil para enviar su solicitud.',
    },
    'driver_status_inactive_message': {
      'fr': 'Votre compte chauffeur est actuellement inactif.',
      'en': 'Your driver account is currently inactive.',
      'es': 'Su cuenta de conductor está actualmente inactiva.',
    },
    'driver_status_error': {
      'fr': 'Impossible de charger le statut de votre dossier pour le moment.',
      'en': 'Unable to load your application status at the moment.',
      'es': 'No se pudo cargar el estado de su expediente en este momento.',
    },
    'driver_status_no_profile': {
      'fr': 'Aucun dossier chauffeur trouvé pour ce compte.',
      'en': 'No driver application found for this account.',
      'es': 'No se encontró ningún expediente de conductor para esta cuenta.',
    },
    'driver_status_complete_registration': {
      'fr': 'Compléter mon inscription',
      'en': 'Complete my registration',
      'es': 'Completar mi inscripción',
    },
    'driver_status_resubmit': {
      'fr': 'Soumettre à nouveau mon dossier',
      'en': 'Resubmit my application',
      'es': 'Volver a enviar mi expediente',
    },
    'driver_status_go_home': {
      'fr': 'Retour à l\'accueil',
      'en': 'Back to home',
      'es': 'Volver al inicio',
    },
    'driver_status_online_label': {
      'fr': 'Vous êtes en ligne',
      'en': 'You are online',
      'es': 'Está en línea',
    },
    'driver_status_offline_label': {
      'fr': 'Vous êtes hors ligne',
      'en': 'You are offline',
      'es': 'Está desconectado',
    },
    // Phase 7, Bloc AB (AB-4, gap AB-4-B) : versions courtes des libellés
    // ci-dessus, pour l'AppBar de ProviderDashboardShell (espace limité,
    // affichées à côté du Switch en ligne/hors ligne — voir
    // provider_dashboard_shell.dart).
    'driver_payout_setup_banner': {
      'fr':
          'Votre dossier est approuvé. Configurez vos versements pour être payé : inscrivez-vous auprès de Stripe (identité et compte bancaire). Movi-K ne voit jamais ces informations.',
      'en':
          'Your file is approved. Set up your payouts to get paid: register with Stripe (identity and bank account). Movi-K never sees this information.',
      'es':
          'Tu expediente está aprobado. Configura tus pagos para cobrar: regístrate en Stripe (identidad y cuenta bancaria). Movi-K nunca ve esta información.',
    },
    'driver_payout_setup_banner_review': {
      'fr': 'Stripe examine votre inscription. Rien à faire : vous pourrez accepter des livraisons dès qu’elle est validée.',
      'en': 'Stripe is reviewing your registration. Nothing to do: you will be able to accept deliveries as soon as it is validated.',
      'es': 'Stripe está revisando su registro. Nada que hacer: podrá aceptar entregas en cuanto se valide.',
    },
    'driver_payout_setup_banner_redo': {
      'fr': 'Votre inscription Stripe date de la période de test : elle doit être refaite en mode réel avant d’accepter une livraison.',
      'en': 'Your Stripe registration dates from the test period: it must be redone in live mode before you can accept a delivery.',
      'es': 'Su registro en Stripe es del período de prueba: debe rehacerse en modo real antes de aceptar una entrega.',
    },
    'driver_payout_setup_banner_pending': {
      'fr':
          'Terminez votre inscription Stripe pour recevoir vos gains. Vous pouvez la reprendre là où vous l’avez laissée.',
      'en':
          'Finish your Stripe registration to receive your earnings. You can resume where you left off.',
      'es':
          'Termina tu registro en Stripe para recibir tus ganancias. Puedes retomarlo donde lo dejaste.',
    },
    'driver_payout_setup_action': {
      'fr': 'Configurer mes versements',
      'en': 'Set up my payouts',
      'es': 'Configurar mis pagos',
    },
    'driver_status_online_label_short': {
      'fr': 'En service',
      'en': 'On duty',
      'es': 'En servicio',
    },
    'driver_status_offline_label_short': {
      'fr': 'Hors service',
      'en': 'Off duty',
      'es': 'Fuera de servicio',
    },

    // ---------- Bloc J — Finance client (Phase 6) ----------
    'finance_section_title': {
      'fr': 'Détails financiers',
      'en': 'Financial details',
      'es': 'Detalles financieros',
    },
    'finance_summary_title': {'fr': 'Résumé', 'en': 'Summary', 'es': 'Resumen'},
    'finance_summary_mission_price': {
      'fr': 'Prix de la mission',
      'en': 'Mission price',
      'es': 'Precio de la misión',
    },
    'finance_summary_fees': {'fr': 'Frais', 'en': 'Fees', 'es': 'Cargos'},
    'finance_summary_taxes': {'fr': 'Taxes', 'en': 'Taxes', 'es': 'Impuestos'},
    'finance_summary_tip': {'fr': 'Pourboire', 'en': 'Tip', 'es': 'Propina'},
    'finance_summary_total': {'fr': 'Total', 'en': 'Total', 'es': 'Total'},
    'finance_payment_title': {'fr': 'Paiement', 'en': 'Payment', 'es': 'Pago'},
    'finance_payment_authorized_amount': {
      'fr': 'Montant autorisé',
      'en': 'Authorized amount',
      'es': 'Monto autorizado',
    },
    'finance_payment_captured_amount': {
      'fr': 'Montant capturé',
      'en': 'Captured amount',
      'es': 'Monto capturado',
    },
    'finance_payment_date': {'fr': 'Date', 'en': 'Date', 'es': 'Fecha'},
    'finance_payment_none': {
      'fr': 'Aucun paiement enregistré pour cette mission.',
      'en': 'No payment recorded for this mission.',
      'es': 'No hay ningún pago registrado para esta misión.',
    },
    'finance_refund_title': {
      'fr': 'Remboursement',
      'en': 'Refund',
      'es': 'Reembolso',
    },
    'finance_refund_none': {
      'fr': 'Aucun remboursement',
      'en': 'No refund',
      'es': 'Sin reembolso',
    },
    'finance_refund_partial': {
      'fr': 'Remboursement partiel',
      'en': 'Partial refund',
      'es': 'Reembolso parcial',
    },
    'finance_refund_full': {
      'fr': 'Remboursé',
      'en': 'Refunded',
      'es': 'Reembolsado',
    },
    'finance_refund_amount': {
      'fr': 'Montant remboursé',
      'en': 'Refunded amount',
      'es': 'Monto reembolsado',
    },
    'finance_history_title': {
      'fr': 'Historique',
      'en': 'History',
      'es': 'Historial',
    },
    'finance_history_empty': {
      'fr': 'Aucun mouvement à afficher.',
      'en': 'No activity to display.',
      'es': 'No hay movimientos para mostrar.',
    },
    'finance_loading': {
      'fr': 'Chargement des données financières…',
      'en': 'Loading financial data…',
      'es': 'Cargando datos financieros…',
    },
    'finance_error': {
      'fr': 'Impossible de charger les données financières.',
      'en': 'Unable to load financial data.',
      'es': 'No se pudieron cargar los datos financieros.',
    },
    'finance_receipt_title': {'fr': 'Reçu', 'en': 'Receipt', 'es': 'Recibo'},
    'finance_receipt_final_balance': {
      'fr': 'Solde final',
      'en': 'Final balance',
      'es': 'Saldo final',
    },
    'finance_view_receipt': {
      'fr': 'Voir le reçu',
      'en': 'View receipt',
      'es': 'Ver recibo',
    },

    // Statuts client (Bloc J point 9) — clés i18n dédiées, indépendantes de
    // `PaymentStatus` Dart (mapping fait par `PaymentDisplayStatus`, voir
    // lib/finance/presentation/payment_display_status.dart), afin de rester
    // compatible avec le futur Bloc M (i18n) sans dépendre de la machine
    // d'état interne complète (created/authorization_pending/etc. sont
    // regroupés en un nombre réduit d'états compréhensibles pour un client).
    'finance_status_pending': {
      'fr': 'Paiement en attente',
      'en': 'Payment pending',
      'es': 'Pago pendiente',
    },
    'finance_status_authorized': {
      'fr': 'Paiement autorisé',
      'en': 'Payment authorized',
      'es': 'Pago autorizado',
    },
    'finance_status_confirmed': {
      'fr': 'Paiement confirmé',
      'en': 'Payment confirmed',
      'es': 'Pago confirmado',
    },
    'finance_status_failed': {
      'fr': 'Paiement échoué',
      'en': 'Payment failed',
      'es': 'Pago fallido',
    },
    'finance_status_partially_refunded': {
      'fr': 'Remboursement partiel',
      'en': 'Partially refunded',
      'es': 'Reembolso parcial',
    },
    'finance_status_refunded': {
      'fr': 'Remboursé',
      'en': 'Refunded',
      'es': 'Reembolsado',
    },

    // ---------- Bloc K — Finance chauffeur (Phase 6) ----------
    'payout_section_title': {
      'fr': 'Versements',
      'en': 'Payouts',
      'es': 'Pagos',
    },
    'payout_summary_title': {
      'fr': 'Versements',
      'en': 'Payouts',
      'es': 'Pagos',
    },
    'payout_summary_available': {
      'fr': 'Gains disponibles',
      'en': 'Available earnings',
      'es': 'Ganancias disponibles',
    },
    'payout_summary_pending': {
      'fr': 'Gains en attente',
      'en': 'Pending earnings',
      'es': 'Ganancias pendientes',
    },
    'payout_summary_paid': {
      'fr': 'Versements payés',
      'en': 'Paid payouts',
      'es': 'Pagos realizados',
    },
    'payout_missions_title': {
      'fr': 'Missions',
      'en': 'Missions',
      'es': 'Misiones',
    },
    'payout_missions_empty': {
      'fr': 'Aucune mission facturée pour le moment.',
      'en': 'No billed missions yet.',
      'es': 'Ninguna misión facturada por el momento.',
    },
    'payout_mission_offer_amount': {
      'fr': 'Montant offert',
      'en': 'Offer amount',
      'es': 'Monto ofrecido',
    },
    'payout_mission_bonus': {'fr': 'Bonus', 'en': 'Bonus', 'es': 'Bono'},
    'payout_mission_tip': {
      'fr': 'Pourboire (100% à vous)',
      'en': 'Tip (100% yours)',
      'es': 'Propina (100% para usted)',
    },
    'payout_mission_net': {
      'fr': 'Gain net',
      'en': 'Net earnings',
      'es': 'Ganancia neta',
    },
    'payout_list_title': {
      'fr': 'Historique des versements',
      'en': 'Payout history',
      'es': 'Historial de pagos',
    },
    'payout_list_empty': {
      'fr': 'Aucun versement pour le moment.',
      'en': 'No payouts yet.',
      'es': 'Ningún pago por el momento.',
    },
    // ---- Option A (2026-10-27) : virements Stripe Connect à l'encaissement ----
    'payout_summary_transferred': {
      'fr': 'Viré par Stripe',
      'en': 'Transferred by Stripe',
      'es': 'Transferido por Stripe',
    },
    'payout_transfers_title': {
      'fr': 'Virements Stripe',
      'en': 'Stripe transfers',
      'es': 'Transferencias Stripe',
    },
    'payout_transfers_note': {
      'fr':
          'À chaque livraison encaissée, votre part est virée sur votre compte Stripe, puis déposée sur votre compte bancaire selon le calendrier de versements de votre compte Stripe.',
      'en':
          'Each time a delivery is collected, your share is transferred to your Stripe account, then deposited to your bank according to your Stripe payout schedule.',
      'es':
          'Cada vez que se cobra una entrega, su parte se transfiere a su cuenta Stripe y luego se deposita en su banco según el calendario de pagos de su cuenta Stripe.',
    },
    'payout_transfers_empty': {
      'fr': 'Aucun virement pour le moment.',
      'en': 'No transfers yet.',
      'es': 'Ninguna transferencia por el momento.',
    },
    'payout_transfer_status_transferred': {
      'fr': 'Viré',
      'en': 'Transferred',
      'es': 'Transferido',
    },
    'payout_transfer_status_partially_reversed': {
      'fr': 'Partiellement renversé',
      'en': 'Partially reversed',
      'es': 'Parcialmente revertido',
    },
    'payout_transfer_status_reversed': {
      'fr': 'Renversé',
      'en': 'Reversed',
      'es': 'Revertido',
    },
    'payout_transfer_reversed_amount': {
      'fr': 'Renversé (remboursement client)',
      'en': 'Reversed (customer refund)',
      'es': 'Revertido (reembolso al cliente)',
    },
    'payout_transfer_fee_purpose': {
      'fr': 'Frais de mission',
      'en': 'Mission fee',
      'es': 'Cargo de misión',
    },
    'payout_transfer_tip_purpose': {
      'fr': 'Pourboire du client 🎉',
      'en': 'Customer tip 🎉',
      'es': 'Propina del cliente 🎉',
    },
    'payout_transfer_captured_at': {
      'fr': 'Encaissé le',
      'en': 'Collected on',
      'es': 'Cobrado el',
    },
    'payout_amount': {'fr': 'Montant', 'en': 'Amount', 'es': 'Monto'},
    'payout_created_at': {
      'fr': 'Créé le',
      'en': 'Created on',
      'es': 'Creado el',
    },
    'payout_hold_period': {
      'fr': 'Période de rétention',
      'en': 'Hold period',
      'es': 'Período de retención',
    },
    'payout_hours_suffix': {'fr': 'heures', 'en': 'hours', 'es': 'horas'},
    'payout_eligible_at': {
      'fr': 'Disponible à partir du',
      'en': 'Available from',
      'es': 'Disponible a partir del',
    },
    'payout_paid_at': {'fr': 'Payé le', 'en': 'Paid on', 'es': 'Pagado el'},
    'payout_held_message': {
      'fr': 'En attente de versement — disponible à partir du',
      'en': 'Awaiting payout — available from',
      'es': 'A la espera del pago — disponible a partir del',
    },
    'payout_failed_message': {
      'fr':
          'Ce versement a échoué. Notre équipe a été notifiée et le traitera sous peu.',
      'en':
          'This payout failed. Our team has been notified and will process it shortly.',
      'es':
          'Este pago falló. Nuestro equipo ha sido notificado y lo procesará en breve.',
    },
    'payout_reversed_message': {
      'fr': 'Ce versement a été renversé.',
      'en': 'This payout was reversed.',
      'es': 'Este pago fue revertido.',
    },
    'payout_reversal_reason': {'fr': 'Raison', 'en': 'Reason', 'es': 'Motivo'},
    'payout_loading': {
      'fr': 'Chargement des versements…',
      'en': 'Loading payouts…',
      'es': 'Cargando pagos…',
    },
    'payout_error': {
      'fr': 'Impossible de charger les versements.',
      'en': 'Unable to load payouts.',
      'es': 'No se pudieron cargar los pagos.',
    },

    // Statuts payout (Bloc K point 5) — clés i18n dédiées, compatibles
    // avec le futur Bloc M, indépendantes du nom d'enum interne
    // `PayoutStatus` (mapping fait par PayoutDisplayStatus, voir
    // lib/finance/presentation/payout_display_status.dart).
    'payout_status_pending': {
      'fr': 'En attente',
      'en': 'Pending',
      'es': 'Pendiente',
    },
    'payout_status_held': {
      'fr': 'En période de retenue',
      'en': 'On hold',
      'es': 'En período de retención',
    },
    'payout_status_eligible': {
      'fr': 'Prêt pour versement',
      'en': 'Ready for payout',
      'es': 'Listo para el pago',
    },
    'payout_status_scheduled': {
      'fr': 'Versement planifié',
      'en': 'Payout scheduled',
      'es': 'Pago programado',
    },
    'payout_status_processing': {
      'fr': 'Versement en traitement',
      'en': 'Payout processing',
      'es': 'Pago en proceso',
    },
    'payout_status_paid': {'fr': 'Payé', 'en': 'Paid', 'es': 'Pagado'},
    'payout_status_failed': {
      'fr': 'Échec du versement',
      'en': 'Payout failed',
      'es': 'Pago fallido',
    },
    'payout_status_reversed': {
      'fr': 'Versement renversé',
      'en': 'Payout reversed',
      'es': 'Pago revertido',
    },

    // ---------- Bloc L — UI admin finance (Phase 6) ----------
    'admin_finance_title': {
      'fr': 'Centre financier',
      'en': 'Finance center',
      'es': 'Centro financiero',
    },
    'admin_finance_tab_payments': {
      'fr': 'Paiements',
      'en': 'Payments',
      'es': 'Pagos',
    },
    'admin_finance_tab_refunds': {
      'fr': 'Remboursements',
      'en': 'Refunds',
      'es': 'Reembolsos',
    },
    'admin_finance_tab_payouts': {
      'fr': 'Versements',
      'en': 'Payouts',
      'es': 'Pagos a conductores',
    },
    'admin_finance_tab_disputes': {
      'fr': 'Litiges',
      'en': 'Disputes',
      'es': 'Disputas',
    },
    'admin_finance_tab_ledger': {
      'fr': 'Registre',
      'en': 'Ledger',
      'es': 'Libro mayor',
    },
    'admin_finance_tab_reconciliation': {
      'fr': 'Réconciliation',
      'en': 'Reconciliation',
      'es': 'Reconciliación',
    },
    'admin_finance_tab_taxes': {
      'fr': 'Taxes',
      'en': 'Taxes',
      'es': 'Impuestos',
    },
    'admin_finance_tab_payout_policy': {
      'fr': 'Politique de versement',
      'en': 'Payout policy',
      'es': 'Política de pagos',
    },
    'admin_finance_loading': {
      'fr': 'Chargement des données financières…',
      'en': 'Loading financial data…',
      'es': 'Cargando datos financieros…',
    },
    'admin_finance_empty': {
      'fr': 'Aucune donnée pour le moment.',
      'en': 'No data yet.',
      'es': 'Aún no hay datos.',
    },
    'admin_finance_error': {
      'fr': 'Impossible de charger les données. Réessayez.',
      'en': 'Unable to load data. Please retry.',
      'es': 'No se pudieron cargar los datos. Reintente.',
    },
    'admin_finance_permission_denied': {
      'fr':
          'Accès refusé. Votre rôle ne permet pas de consulter cette section.',
      'en': 'Access denied. Your role cannot view this section.',
      'es': 'Acceso denegado. Su rol no permite ver esta sección.',
    },
    'admin_finance_filter_all': {'fr': 'Tous', 'en': 'All', 'es': 'Todos'},
    'admin_finance_retry': {
      'fr': 'Réessayer',
      'en': 'Retry',
      'es': 'Reintentar',
    },
    'admin_finance_action_admin_only': {
      'fr': 'Réservé aux administrateurs',
      'en': 'Admin only',
      'es': 'Solo para administradores',
    },

    // ---- Payments ----
    'admin_payments_col_id': {
      'fr': 'ID paiement',
      'en': 'Payment ID',
      'es': 'ID de pago',
    },
    'admin_payments_col_mission': {
      'fr': 'Mission',
      'en': 'Mission',
      'es': 'Misión',
    },
    'admin_payments_col_customer': {
      'fr': 'Client',
      'en': 'Customer',
      'es': 'Cliente',
    },
    'admin_payments_col_status': {
      'fr': 'Statut',
      'en': 'Status',
      'es': 'Estado',
    },
    'admin_payments_col_authorized': {
      'fr': 'Autorisé',
      'en': 'Authorized',
      'es': 'Autorizado',
    },
    'admin_payments_col_captured': {
      'fr': 'Capturé',
      'en': 'Captured',
      'es': 'Capturado',
    },
    'admin_payments_col_refunded': {
      'fr': 'Remboursé',
      'en': 'Refunded',
      'es': 'Reembolsado',
    },
    'admin_payments_col_provider': {
      'fr': 'Fournisseur',
      'en': 'Provider',
      'es': 'Proveedor',
    },
    'admin_payments_col_date': {'fr': 'Date', 'en': 'Date', 'es': 'Fecha'},
    'admin_payments_kind_delivery': {
      'fr': 'Livraison',
      'en': 'Delivery',
      'es': 'Entrega',
    },
    'admin_payments_kind_late_cancellation': {
      'fr': 'Frais d\'annulation tardive',
      'en': 'Late cancellation fee',
      'es': 'Cargo por cancelación tardía',
    },
    'admin_payments_kind_failed_delivery': {
      'fr': 'Frais de déplacement inutile',
      'en': 'Wasted trip fee',
      'es': 'Cargo por viaje inútil',
    },
    'admin_payments_deposit_explained': {
      'fr': 'Dépôt de réservation encaissé à la confirmation et déduit du solde. Remboursé automatiquement si aucun chauffeur n’accepte ou si le client annule plus de 48 h avant ; conservé sur annulation tardive (20 \$ au chauffeur, 5 \$ Movi-K).',
      'en': 'Booking deposit charged at confirmation and deducted from the balance. Refunded automatically if no driver accepts or the customer cancels more than 48 h before; kept on a late cancellation (20 \$ to the driver, 5 \$ Movi-K).',
      'es': 'Depósito de reserva cobrado al confirmar y descontado del saldo. Reembolsado automáticamente si ningún conductor acepta o si el cliente cancela con más de 48 h; conservado en una cancelación tardía (20 \$ al conductor, 5 \$ Movi-K).',
    },
    'admin_payments_kind_deposit': {
      'fr': 'Dépôt de réservation',
      'en': 'Booking deposit',
      'es': 'Depósito de reserva',
    },
    'admin_payments_kind_tip': {
      'fr': 'Pourboire',
      'en': 'Tip',
      'es': 'Propina',
    },
    'admin_payments_tip_explained': {
      'fr': 'Pourboire laissé par le client après la livraison : débité sur sa carte et viré à 100 % au chauffeur. Les frais Stripe sont payés par Movi-K.',
      'en': 'Tip left by the customer after the delivery: charged to the card and paid 100% to the driver. Stripe fees are paid by Movi-K.',
      'es': 'Propina dejada por el cliente después de la entrega: cobrada a la tarjeta y pagada al 100 % al conductor. Movi-K paga las comisiones de Stripe.',
    },
    'admin_payments_kind_mission_fee': {
      'fr': 'Frais d\'annulation ou de déplacement',
      'en': 'Cancellation or trip fee',
      'es': 'Cargo por cancelación o viaje',
    },
    'admin_payments_kind_filter_all': {
      'fr': 'Tous les types',
      'en': 'All types',
      'es': 'Todos los tipos',
    },
    'admin_payments_kind_filter_deliveries': {
      'fr': 'Livraisons',
      'en': 'Deliveries',
      'es': 'Entregas',
    },
    'admin_payments_kind_filter_fees': {
      'fr': 'Frais',
      'en': 'Fees',
      'es': 'Cargos',
    },
    'admin_payments_filter_customer_or_email': {
      'fr': 'Client (courriel ou ID)',
      'en': 'Customer (email or ID)',
      'es': 'Cliente (correo o ID)',
    },
    'admin_payments_price': {
      'fr': 'Prix',
      'en': 'Price',
      'es': 'Precio',
    },
    'admin_payments_hold': {
      'fr': 'Blocage',
      'en': 'Hold',
      'es': 'Retención',
    },
    'admin_payments_released': {
      'fr': 'Libéré',
      'en': 'Released',
      'es': 'Liberado',
    },
    'admin_payments_share_platform': {
      'fr': 'Movi-K',
      'en': 'Movi-K',
      'es': 'Movi-K',
    },
    'admin_payments_share_driver': {
      'fr': 'Chauffeur',
      'en': 'Driver',
      'es': 'Conductor',
    },
    'admin_payments_no_connect': {
      'fr': 'Chauffeur sans Stripe Connect : l\'argent est chez Movi-K, versement au chauffeur à faire manuellement.',
      'en': 'Driver without Stripe Connect: the money is held by Movi-K and the driver must be paid manually.',
      'es': 'Conductor sin Stripe Connect: el dinero está en Movi-K y el pago al conductor debe hacerse manualmente.',
    },
    'admin_payments_hold_explained': {
      'fr': 'Le blocage de carte couvre au moins les frais d\'annulation. Seul le prix est prélevé à la livraison ; le reste est libéré sur la carte du client.',
      'en': 'The card hold always covers at least the cancellation fee. Only the price is charged at delivery; the rest is released on the customer\'s card.',
      'es': 'La retención de la tarjeta cubre siempre al menos el cargo por cancelación. Solo se cobra el precio en la entrega; el resto se libera en la tarjeta del cliente.',
    },
    'admin_payments_summary_captured': {
      'fr': 'Encaissé',
      'en': 'Collected',
      'es': 'Cobrado',
    },
    'admin_payments_summary_platform': {
      'fr': 'Revenu Movi-K',
      'en': 'Movi-K revenue',
      'es': 'Ingresos de Movi-K',
    },
    'admin_payments_summary_driver': {
      'fr': 'Versé aux chauffeurs',
      'en': 'Paid to drivers',
      'es': 'Pagado a los conductores',
    },
    'admin_payments_summary_held': {
      'fr': 'Blocages en cours',
      'en': 'Active holds',
      'es': 'Retenciones activas',
    },
    'admin_payments_summary_scope': {
      'fr': 'Calculé sur les {count} paiements affichés.',
      'en': 'Based on the {count} payments shown.',
      'es': 'Calculado sobre los {count} pagos mostrados.',
    },
    'admin_payments_summary_truncated': {
      'fr': 'Seuls les {limit} paiements les plus récents sont chargés.',
      'en': 'Only the {limit} most recent payments are loaded.',
      'es': 'Solo se cargan los {limit} pagos más recientes.',
    },
    'admin_payments_summary_without_connect': {
      'fr': '{count} paiement(s) capturé(s) sans Stripe Connect : part du chauffeur à verser manuellement.',
      'en': '{count} captured payment(s) without Stripe Connect: the driver share must be paid manually.',
      'es': '{count} pago(s) capturado(s) sin Stripe Connect: la parte del conductor debe pagarse manualmente.',
    },
    'admin_payments_export_csv': {
      'fr': 'Exporter (CSV)',
      'en': 'Export (CSV)',
      'es': 'Exportar (CSV)',
    },
    'admin_payments_export_done': {
      'fr': 'Fichier CSV téléchargé.',
      'en': 'CSV file downloaded.',
      'es': 'Archivo CSV descargado.',
    },
    'admin_payments_export_copied': {
      'fr': 'CSV copié dans le presse-papiers.',
      'en': 'CSV copied to the clipboard.',
      'es': 'CSV copiado al portapapeles.',
    },
    'admin_payments_csv_date': {
      'fr': 'Date et heure',
      'en': 'Date and time',
      'es': 'Fecha y hora',
    },
    'admin_payments_csv_type': {
      'fr': 'Type',
      'en': 'Type',
      'es': 'Tipo',
    },
    'admin_payments_csv_customer_email': {
      'fr': 'Courriel du client',
      'en': 'Customer email',
      'es': 'Correo del cliente',
    },
    'admin_payments_csv_customer_id': {
      'fr': 'ID client',
      'en': 'Customer ID',
      'es': 'ID de cliente',
    },
    'admin_payments_csv_environment': {
      'fr': 'Environnement Stripe',
      'en': 'Stripe environment',
      'es': 'Entorno de Stripe',
    },
    'admin_finance_tab_pricing': {
      'fr': 'Tarifs',
      'en': 'Pricing',
      'es': 'Tarifas',
    },
    'admin_pricing_active_version': {
      'fr': 'Version active : {version} · depuis le {date}',
      'en': 'Active version: {version} · since {date}',
      'es': 'Versión activa: {version} · desde el {date}',
    },
    'admin_pricing_no_active_hint': {
      'fr': 'Aucune grille de tarifs active n\'a été trouvée.',
      'en': 'No active pricing grid was found.',
      'es': 'No se encontró ninguna tabla de tarifas activa.',
    },
    'admin_pricing_read_only': {
      'fr': 'Lecture et simulation seulement : la publication des tarifs est réservée au super admin.',
      'en': 'View and simulate only: publishing prices is reserved for the super admin.',
      'es': 'Solo lectura y simulación: publicar tarifas está reservado al superadministrador.',
    },
    'admin_pricing_section_trip': {
      'fr': 'Prix de la course',
      'en': 'Trip price',
      'es': 'Precio del trayecto',
    },
    'admin_pricing_section_trip_note': {
      'fr': 'Appliqué aux pick-up, fourgons et camions cube. Le chauffeur juge lui-même si le chargement entre dans son véhicule.',
      'en': 'Applies to pickups, cargo vans and cube trucks. Drivers judge for themselves whether the load fits.',
      'es': 'Se aplica a camionetas pick-up, furgonetas y camiones de caja. El conductor decide si la carga cabe.',
    },
    'admin_pricing_base_fare': {
      'fr': 'Prix de base (\$)',
      'en': 'Base fare (\$)',
      'es': 'Tarifa base (\$)',
    },
    'admin_pricing_rate_per_km': {
      'fr': 'Par km (\$)',
      'en': 'Per km (\$)',
      'es': 'Por km (\$)',
    },
    'admin_pricing_rate_per_minute': {
      'fr': 'Par minute (\$)',
      'en': 'Per minute (\$)',
      'es': 'Por minuto (\$)',
    },
    'admin_pricing_minimum_charge': {
      'fr': 'Prix minimum (\$)',
      'en': 'Minimum price (\$)',
      'es': 'Precio mínimo (\$)',
    },
    'admin_pricing_section_items': {
      'fr': 'Supplément par objet',
      'en': 'Supplement by item',
      'es': 'Suplemento por objeto',
    },
    'admin_pricing_section_items_note': {
      'fr': 'Par article, multiplié par la quantité. 0 \$ = aucun supplément. Le client le voit en ligne séparée.',
      'en': 'Per item, times the quantity. \$0 = no supplement. The customer sees it as a separate line.',
      'es': 'Por artículo, multiplicado por la cantidad. 0 \$ = sin suplemento. El cliente lo ve en una línea aparte.',
    },
    'admin_pricing_class_light': {'fr': 'Léger', 'en': 'Light', 'es': 'Ligero'},
    'admin_pricing_class_medium': {'fr': 'Moyen', 'en': 'Medium', 'es': 'Mediano'},
    'admin_pricing_class_heavy': {'fr': 'Lourd', 'en': 'Heavy', 'es': 'Pesado'},
    'admin_pricing_class_very_heavy': {'fr': 'Très lourd', 'en': 'Very heavy', 'es': 'Muy pesado'},
    'admin_pricing_class_cap': {
      'fr': 'Plafond par commande (0 = aucun)',
      'en': 'Cap per order (0 = none)',
      'es': 'Tope por pedido (0 = ninguno)',
    },
    'admin_pricing_class_driver': {
      'fr': 'Le chauffeur garde tout le supplément (pas de commission dessus)',
      'en': 'The driver keeps the whole supplement (no commission on it)',
      'es': 'El conductor se queda todo el suplemento (sin comisión)',
    },
    'admin_pricing_class_map': {
      'fr': 'Classe de chaque objet',
      'en': 'Class of each item',
      'es': 'Clase de cada objeto',
    },
    'admin_pricing_section_handling': {
      'fr': 'Manutention et arrêts',
      'en': 'Handling and stops',
      'es': 'Manipulación y paradas',
    },
    'admin_pricing_loading': {
      'fr': 'Aide au ramassage (\$)',
      'en': 'Help at pickup (\$)',
      'es': 'Ayuda en la recogida (\$)',
    },
    'admin_pricing_unloading': {
      'fr': 'Aide à la livraison (\$)',
      'en': 'Help at drop-off (\$)',
      'es': 'Ayuda en la entrega (\$)',
    },
    'admin_pricing_stairs': {
      'fr': 'Escaliers (\$)',
      'en': 'Stairs (\$)',
      'es': 'Escaleras (\$)',
    },
    'admin_pricing_no_elevator': {
      'fr': 'Sans ascenseur (\$)',
      'en': 'No elevator (\$)',
      'es': 'Sin ascensor (\$)',
    },
    'admin_pricing_second_handler': {
      'fr': 'Deuxième personne (\$)',
      'en': 'Second person (\$)',
      'es': 'Segunda persona (\$)',
    },
    'admin_pricing_special_equipment': {
      'fr': 'Équipement spécial (\$)',
      'en': 'Special equipment (\$)',
      'es': 'Equipo especial (\$)',
    },
    'admin_pricing_stop': {
      'fr': 'Arrêt supplémentaire (\$)',
      'en': 'Extra stop (\$)',
      'es': 'Parada adicional (\$)',
    },
    'admin_pricing_section_movik': {
      'fr': 'Part de Movi-K',
      'en': 'Movi-K\'s share',
      'es': 'Parte de Movi-K',
    },
    'admin_pricing_section_movik_note': {
      'fr': 'Frais de service : ajoutés au prix payé par le client. Commission : retenue sur la part du chauffeur, avec un minimum en \$ et un maximum en %.',
      'en': 'Service fee: added to the price the customer pays. Commission: taken from the driver\'s share, with a \$ minimum and a % maximum.',
      'es': 'Cargo por servicio: se suma al precio que paga el cliente. Comisión: se descuenta de la parte del conductor, con un mínimo en \$ y un máximo en %.',
    },
    'admin_pricing_service_rate': {
      'fr': 'Frais de service client (%)',
      'en': 'Customer service fee (%)',
      'es': 'Cargo por servicio al cliente (%)',
    },
    'admin_pricing_service_min': {
      'fr': 'Frais de service minimum (\$)',
      'en': 'Minimum service fee (\$)',
      'es': 'Cargo por servicio mínimo (\$)',
    },
    'admin_pricing_commission_rate': {
      'fr': 'Commission sur le chauffeur (%)',
      'en': 'Commission on the driver (%)',
      'es': 'Comisión sobre el conductor (%)',
    },
    'admin_pricing_commission_min': {
      'fr': 'Commission minimum (\$)',
      'en': 'Minimum commission (\$)',
      'es': 'Comisión mínima (\$)',
    },
    'admin_pricing_commission_max': {
      'fr': 'Commission maximum (%)',
      'en': 'Maximum commission (%)',
      'es': 'Comisión máxima (%)',
    },
    'admin_pricing_section_fees': {
      'fr': 'Frais d\'annulation tardive et de déplacement inutile',
      'en': 'Late cancellation and wasted trip fee',
      'es': 'Cargo por cancelación tardía y viaje inútil',
    },
    'admin_pricing_fee_total': {
      'fr': 'Montant pour le client (\$)',
      'en': 'Amount for the customer (\$)',
      'es': 'Importe para el cliente (\$)',
    },
    'admin_pricing_fee_driver': {
      'fr': 'Part du chauffeur (\$)',
      'en': 'Driver\'s share (\$)',
      'es': 'Parte del conductor (\$)',
    },
    'admin_pricing_fee_platform': {
      'fr': 'Part Movi-K : {amount}',
      'en': 'Movi-K share: {amount}',
      'es': 'Parte de Movi-K: {amount}',
    },
    'admin_pricing_fee_note': {
      'fr': 'Le blocage de carte couvre toujours au moins ce montant. Les réservations déjà acceptées gardent leurs frais.',
      'en': 'The card hold always covers at least this amount. Bookings already accepted keep their fee.',
      'es': 'La retención de la tarjeta cubre siempre al menos este importe. Las reservas ya aceptadas conservan su cargo.',
    },
    'admin_pricing_section_quote': {
      'fr': 'Validité du prix',
      'en': 'Price validity',
      'es': 'Validez del precio',
    },
    'admin_pricing_quote_validity': {
      'fr': 'Minutes avant expiration',
      'en': 'Minutes before expiry',
      'es': 'Minutos antes de expirar',
    },
    'admin_pricing_section_locked': {
      'fr': 'Non modifiable ici',
      'en': 'Not editable here',
      'es': 'No editable aquí',
    },
    'admin_pricing_locked_taxes': {
      'fr': 'Taxes : gérées dans Centre financier > Taxes, jamais par cette grille.',
      'en': 'Taxes: managed in Finance center > Taxes, never by this grid.',
      'es': 'Impuestos: se gestionan en Centro financiero > Impuestos, nunca en esta tabla.',
    },
    'admin_pricing_locked_items': {
      'fr': 'Objet lourd (retiré) et objet encombrant (0 \$) : le parcours de réservation ne les applique pas.',
      'en': 'Heavy item (retired) and bulky item (\$0): the booking flow does not apply them.',
      'es': 'Objeto pesado (retirado) y objeto voluminoso (0 \$): el proceso de reserva no los aplica.',
    },
    'admin_pricing_locked_unused': {
      'fr': 'Attente et suppléments (soir, urgence…) : non appliqués par le parcours « prix avant chauffeur ».',
      'en': 'Waiting time and surcharges (evening, urgency…): not applied by the price-before-driver flow.',
      'es': 'Espera y recargos (noche, urgencia…): no se aplican en el proceso de precio antes del conductor.',
    },
    'admin_pricing_reset': {
      'fr': 'Annuler mes modifications',
      'en': 'Discard my changes',
      'es': 'Descartar mis cambios',
    },
    'admin_pricing_section_simulator': {
      'fr': 'Simulateur',
      'en': 'Simulator',
      'es': 'Simulador',
    },
    'admin_pricing_simulator_note': {
      'fr': 'Compare les tarifs actifs et vos nouveaux tarifs sur quelques courses types, avec le calcul officiel du serveur (taxes comprises, sans code promo). Rien n\'est publié.',
      'en': 'Compares the active prices with your new prices on a few sample trips, using the server\'s official calculation (taxes included, no promo code). Nothing is published.',
      'es': 'Compara las tarifas activas con sus nuevas tarifas en algunos trayectos tipo, con el cálculo oficial del servidor (impuestos incluidos, sin código promocional). No se publica nada.',
    },
    'admin_pricing_scenario_short': {
      'fr': 'Courte · 5 km, 15 min, 3 boîtes',
      'en': 'Short · 5 km, 15 min, 3 boxes',
      'es': 'Corto · 5 km, 15 min, 3 cajas',
    },
    'admin_pricing_scenario_medium': {
      'fr': 'Moyenne · 15 km, 30 min, escaliers, 1 divan',
      'en': 'Medium · 15 km, 30 min, stairs, 1 sofa',
      'es': 'Medio · 15 km, 30 min, escaleras, 1 sofá',
    },
    'admin_pricing_scenario_long': {
      'fr': 'Longue · 40 km, 60 min, 2 personnes, laveuse + sécheuse',
      'en': 'Long · 40 km, 60 min, 2 people, washer + dryer',
      'es': 'Largo · 40 km, 60 min, 2 personas, lavadora + secadora',
    },
    'admin_pricing_scenario_custom': {
      'fr': 'Personnalisée',
      'en': 'Custom',
      'es': 'Personalizado',
    },
    'admin_pricing_custom_km': {
      'fr': 'Course personnalisée : km',
      'en': 'Custom trip: km',
      'es': 'Trayecto personalizado: km',
    },
    'admin_pricing_custom_min': {
      'fr': 'Course personnalisée : minutes',
      'en': 'Custom trip: minutes',
      'es': 'Trayecto personalizado: minutos',
    },
    'admin_pricing_custom_stairs': {
      'fr': 'Escaliers',
      'en': 'Stairs',
      'es': 'Escaleras',
    },
    'admin_pricing_custom_two': {
      'fr': '2 personnes',
      'en': '2 people',
      'es': '2 personas',
    },
    'admin_pricing_simulate': {
      'fr': 'Simuler',
      'en': 'Simulate',
      'es': 'Simular',
    },
    'admin_pricing_simulating': {
      'fr': 'Simulation…',
      'en': 'Simulating…',
      'es': 'Simulando…',
    },
    'admin_pricing_col_trip': {
      'fr': 'Course',
      'en': 'Trip',
      'es': 'Trayecto',
    },
    'admin_pricing_col_customer': {
      'fr': 'Prix client',
      'en': 'Customer price',
      'es': 'Precio cliente',
    },
    'admin_pricing_col_movik': {
      'fr': 'Movi-K',
      'en': 'Movi-K',
      'es': 'Movi-K',
    },
    'admin_pricing_col_driver': {
      'fr': 'Chauffeur (avant taxes)',
      'en': 'Driver (before taxes)',
      'es': 'Conductor (antes de impuestos)',
    },
    'admin_pricing_col_hold': {
      'fr': 'Blocage carte',
      'en': 'Card hold',
      'es': 'Retención tarjeta',
    },
    'admin_pricing_errors_title': {
      'fr': 'À corriger avant de publier :',
      'en': 'Fix before publishing:',
      'es': 'Corregir antes de publicar:',
    },
    'admin_pricing_section_publish': {
      'fr': 'Publier',
      'en': 'Publish',
      'es': 'Publicar',
    },
    'admin_pricing_note': {
      'fr': 'Note (facultative) : pourquoi ce changement ?',
      'en': 'Note (optional): why this change?',
      'es': 'Nota (opcional): ¿por qué este cambio?',
    },
    'admin_pricing_fee_text_ack': {
      'fr': 'J\'ai mis à jour le texte d\'annulation des conditions de réservation avec ces nouveaux frais.',
      'en': 'I updated the cancellation text of the booking terms with this new fee.',
      'es': 'Actualicé el texto de cancelación de las condiciones de reserva con este nuevo cargo.',
    },
    'admin_pricing_publish': {
      'fr': 'Publier les nouveaux tarifs',
      'en': 'Publish the new prices',
      'es': 'Publicar las nuevas tarifas',
    },
    'admin_pricing_publishing': {
      'fr': 'Publication…',
      'en': 'Publishing…',
      'es': 'Publicando…',
    },
    'admin_pricing_why_no_changes': {
      'fr': 'Aucun changement par rapport aux tarifs actifs.',
      'en': 'No change from the active prices.',
      'es': 'Ningún cambio respecto a las tarifas activas.',
    },
    'admin_pricing_why_simulate': {
      'fr': 'Simulez d\'abord ces valeurs.',
      'en': 'Simulate these values first.',
      'es': 'Simule primero estos valores.',
    },
    'admin_pricing_why_errors': {
      'fr': 'Corrigez les erreurs du simulateur.',
      'en': 'Fix the simulator errors.',
      'es': 'Corrija los errores del simulador.',
    },
    'admin_pricing_why_fee_text': {
      'fr': 'Confirmez la mise à jour du texte d\'annulation.',
      'en': 'Confirm the cancellation text was updated.',
      'es': 'Confirme que se actualizó el texto de cancelación.',
    },
    'admin_pricing_why_super_admin': {
      'fr': 'Réservé au super admin.',
      'en': 'Super admin only.',
      'es': 'Solo para el superadministrador.',
    },
    'admin_pricing_confirm_title': {
      'fr': 'Publier les nouveaux tarifs ?',
      'en': 'Publish the new prices?',
      'es': '¿Publicar las nuevas tarifas?',
    },
    'admin_pricing_confirm_body': {
      'fr': 'Ils s\'appliquent aux prix calculés à partir de maintenant. Les réservations existantes gardent leur prix et leurs frais.',
      'en': 'They apply to prices calculated from now on. Existing bookings keep their price and fees.',
      'es': 'Se aplican a los precios calculados a partir de ahora. Las reservas existentes conservan su precio y sus cargos.',
    },
    'admin_pricing_cancel': {
      'fr': 'Annuler',
      'en': 'Cancel',
      'es': 'Cancelar',
    },
    'admin_pricing_confirm': {
      'fr': 'Publier',
      'en': 'Publish',
      'es': 'Publicar',
    },
    'admin_pricing_published': {
      'fr': 'Tarifs publiés : {version}',
      'en': 'Prices published: {version}',
      'es': 'Tarifas publicadas: {version}',
    },
    'admin_pricing_error_stale': {
      'fr': 'Les tarifs ont changé depuis l\'ouverture de la page. Rechargez avant de publier.',
      'en': 'Prices changed since this page was opened. Reload before publishing.',
      'es': 'Las tarifas cambiaron desde que se abrió la página. Recargue antes de publicar.',
    },
    'admin_pricing_error_generic': {
      'fr': 'Publication refusée : {message}',
      'en': 'Publishing refused: {message}',
      'es': 'Publicación rechazada: {message}',
    },
    'admin_pricing_section_history': {
      'fr': 'Historique',
      'en': 'History',
      'es': 'Historial',
    },
    'admin_pricing_history_active': {
      'fr': 'Active',
      'en': 'Active',
      'es': 'Activa',
    },
    'admin_pricing_history_resume': {
      'fr': 'Reprendre ces valeurs',
      'en': 'Use these values',
      'es': 'Usar estos valores',
    },
    'admin_pricing_history_note': {
      'fr': 'Note : {note}',
      'en': 'Note: {note}',
      'es': 'Nota: {note}',
    },
    'admin_pricing_history_loaded': {
      'fr': 'Valeurs de {version} chargées dans la grille. Simulez puis publiez pour les remettre en place.',
      'en': 'Values of {version} loaded into the grid. Simulate, then publish to restore them.',
      'es': 'Valores de {version} cargados en la tabla. Simule y publique para restaurarlos.',
    },
    'admin_pricing_invalid_number': {
      'fr': 'Nombre invalide',
      'en': 'Invalid number',
      'es': 'Número no válido',
    },
    'earnings_week_label': {
      'fr': 'Cette semaine',
      'en': 'This week',
      'es': 'Esta semana',
    },
    'earnings_month_label': {
      'fr': 'Ce mois-ci',
      'en': 'This month',
      'es': 'Este mes',
    },
    'earnings_line_late_cancellation': {
      'fr': 'Frais d\'annulation tardive (votre part)',
      'en': 'Late cancellation fee (your share)',
      'es': 'Cargo por cancelación tardía (su parte)',
    },
    'earnings_line_failed_delivery': {
      'fr': 'Déplacement inutile (votre part)',
      'en': 'Wasted trip fee (your share)',
      'es': 'Viaje inútil (su parte)',
    },
    'admin_payment_detail_title': {
      'fr': 'Détail du paiement',
      'en': 'Payment detail',
      'es': 'Detalle del pago',
    },
    'admin_payment_detail_mission': {
      'fr': 'Mission liée',
      'en': 'Linked mission',
      'es': 'Misión vinculada',
    },
    'admin_payment_detail_snapshot': {
      'fr': 'Solde financier',
      'en': 'Financial balance',
      'es': 'Balance financiero',
    },
    'admin_payment_detail_refunds': {
      'fr': 'Remboursements liés',
      'en': 'Linked refunds',
      'es': 'Reembolsos vinculados',
    },
    'admin_payment_detail_ledger': {
      'fr': 'Écritures liées',
      'en': 'Related ledger entries',
      'es': 'Entradas relacionadas',
    },
    'admin_payment_detail_disputes': {
      'fr': 'Litiges liés',
      'en': 'Linked disputes',
      'es': 'Disputas vinculadas',
    },
    'admin_payment_action_refund': {
      'fr': 'Rembourser',
      'en': 'Refund',
      'es': 'Reembolsar',
    },

    // ---- Refunds ----
    'admin_refunds_col_id': {
      'fr': 'ID remboursement',
      'en': 'Refund ID',
      'es': 'ID de reembolso',
    },
    'admin_refunds_col_payment': {
      'fr': 'Paiement',
      'en': 'Payment',
      'es': 'Pago',
    },
    'admin_refunds_col_amount': {
      'fr': 'Montant',
      'en': 'Amount',
      'es': 'Monto',
    },
    'admin_refunds_col_status': {
      'fr': 'Statut',
      'en': 'Status',
      'es': 'Estado',
    },
    'admin_refunds_col_reason': {'fr': 'Motif', 'en': 'Reason', 'es': 'Motivo'},
    'admin_refunds_col_requested_at': {
      'fr': 'Demandé le',
      'en': 'Requested on',
      'es': 'Solicitado el',
    },
    'admin_refunds_col_processed_at': {
      'fr': 'Traité le',
      'en': 'Processed on',
      'es': 'Procesado el',
    },

    // ---- Payouts ----
    'admin_payouts_col_driver': {
      'fr': 'Chauffeur',
      'en': 'Driver',
      'es': 'Conductor',
    },
    'admin_payouts_col_id': {
      'fr': 'ID versement',
      'en': 'Payout ID',
      'es': 'ID de pago',
    },
    'admin_payouts_col_amount': {
      'fr': 'Montant',
      'en': 'Amount',
      'es': 'Monto',
    },
    'admin_payouts_col_status': {
      'fr': 'Statut',
      'en': 'Status',
      'es': 'Estado',
    },
    'admin_payouts_col_hold': {
      'fr': 'Période de rétention',
      'en': 'Hold period',
      'es': 'Período de retención',
    },
    'admin_payouts_col_eligible_at': {
      'fr': 'Éligible le',
      'en': 'Eligible at',
      'es': 'Elegible el',
    },
    'admin_payouts_col_provider_id': {
      'fr': 'ID fournisseur',
      'en': 'Provider ID',
      'es': 'ID del proveedor',
    },
    'admin_payouts_col_paid_at': {
      'fr': 'Payé le',
      'en': 'Paid at',
      'es': 'Pagado el',
    },
    'admin_payouts_col_failed_at': {
      'fr': 'Échoué le',
      'en': 'Failed at',
      'es': 'Fallido el',
    },
    'admin_payouts_col_reversed_at': {
      'fr': 'Renversé le',
      'en': 'Reversed at',
      'es': 'Revertido el',
    },
    'admin_payout_action_reverse': {
      'fr': 'Renverser',
      'en': 'Reverse',
      'es': 'Revertir',
    },
    'admin_payout_reverse_reason_label': {
      'fr': 'Motif du renversement (obligatoire)',
      'en': 'Reversal reason (required)',
      'es': 'Motivo de reversión (obligatorio)',
    },
    'admin_payout_reverse_confirm': {
      'fr': 'Confirmer le renversement',
      'en': 'Confirm reversal',
      'es': 'Confirmar reversión',
    },
    'admin_payout_reverse_success': {
      'fr': 'Versement renversé avec succès.',
      'en': 'Payout reversed successfully.',
      'es': 'Pago revertido correctamente.',
    },

    // ---- Disputes ----
    'admin_disputes_col_id': {
      'fr': 'ID litige',
      'en': 'Dispute ID',
      'es': 'ID de disputa',
    },
    'admin_disputes_col_payment': {
      'fr': 'Paiement',
      'en': 'Payment',
      'es': 'Pago',
    },
    'admin_disputes_col_mission': {
      'fr': 'Mission',
      'en': 'Mission',
      'es': 'Misión',
    },
    'admin_disputes_col_amount': {
      'fr': 'Montant',
      'en': 'Amount',
      'es': 'Monto',
    },
    'admin_disputes_col_reason': {
      'fr': 'Motif',
      'en': 'Reason',
      'es': 'Motivo',
    },
    'admin_disputes_col_status': {
      'fr': 'Statut',
      'en': 'Status',
      'es': 'Estado',
    },
    'admin_disputes_col_opened_at': {
      'fr': 'Ouvert le',
      'en': 'Opened at',
      'es': 'Abierto el',
    },
    'admin_disputes_col_evidence_due': {
      'fr': 'Preuves dues le',
      'en': 'Evidence due',
      'es': 'Evidencia requerida',
    },
    'admin_disputes_col_updated_at': {
      'fr': 'Mis à jour le',
      'en': 'Updated at',
      'es': 'Actualizado el',
    },
    'dispute_status_opened': {'fr': 'Ouvert', 'en': 'Opened', 'es': 'Abierto'},
    'dispute_status_under_review': {
      'fr': 'En révision',
      'en': 'Under review',
      'es': 'En revisión',
    },
    'dispute_status_won': {'fr': 'Gagné', 'en': 'Won', 'es': 'Ganado'},
    'dispute_status_lost': {'fr': 'Perdu', 'en': 'Lost', 'es': 'Perdido'},
    'dispute_status_reversed': {
      'fr': 'Renversé',
      'en': 'Reversed',
      'es': 'Revertido',
    },
    'dispute_status_closed': {'fr': 'Clôturé', 'en': 'Closed', 'es': 'Cerrado'},

    // ---- Ledger ----
    'admin_ledger_col_date': {'fr': 'Date', 'en': 'Date', 'es': 'Fecha'},
    'admin_ledger_col_type': {'fr': 'Type', 'en': 'Type', 'es': 'Tipo'},
    'admin_ledger_col_mission': {
      'fr': 'Mission',
      'en': 'Mission',
      'es': 'Misión',
    },
    'admin_ledger_col_party': {'fr': 'Partie', 'en': 'Party', 'es': 'Parte'},
    'admin_ledger_col_amount': {'fr': 'Montant', 'en': 'Amount', 'es': 'Monto'},
    'admin_ledger_col_currency': {
      'fr': 'Devise',
      'en': 'Currency',
      'es': 'Moneda',
    },
    'admin_ledger_col_reference': {
      'fr': 'Référence',
      'en': 'Reference',
      'es': 'Referencia',
    },
    'admin_ledger_col_source': {'fr': 'Source', 'en': 'Source', 'es': 'Origen'},
    'admin_ledger_adjustment_title': {
      'fr': 'Nouvel ajustement financier',
      'en': 'New financial adjustment',
      'es': 'Nuevo ajuste financiero',
    },
    'admin_ledger_adjustment_notice': {
      'fr':
          'Ceci créera une NOUVELLE entrée compensatoire. L\'historique existant n\'est jamais modifié.',
      'en':
          'This will create a NEW compensating entry. Existing history is never modified.',
      'es':
          'Esto creará una NUEVA entrada compensatoria. El historial existente nunca se modifica.',
    },
    'admin_ledger_adjustment_amount': {
      'fr': 'Montant',
      'en': 'Amount',
      'es': 'Monto',
    },
    'admin_ledger_adjustment_type': {
      'fr': 'Type d\'entrée',
      'en': 'Entry type',
      'es': 'Tipo de entrada',
    },
    'admin_ledger_adjustment_reason': {
      'fr': 'Motif (recommandé)',
      'en': 'Reason (recommended)',
      'es': 'Motivo (recomendado)',
    },
    'admin_ledger_adjustment_create': {
      'fr': 'Créer l\'ajustement',
      'en': 'Create adjustment',
      'es': 'Crear ajuste',
    },
    'admin_ledger_adjustment_success': {
      'fr': 'Ajustement créé avec succès.',
      'en': 'Adjustment created successfully.',
      'es': 'Ajuste creado correctamente.',
    },

    // ---- Reconciliation ----
    'admin_reconciliation_open': {
      'fr': 'Ouvertes',
      'en': 'Open',
      'es': 'Abiertas',
    },
    'admin_reconciliation_critical': {
      'fr': 'Critiques',
      'en': 'Critical',
      'es': 'Críticas',
    },
    'admin_reconciliation_warning': {
      'fr': 'Avertissements',
      'en': 'Warnings',
      'es': 'Advertencias',
    },
    'admin_reconciliation_resolved': {
      'fr': 'Résolues',
      'en': 'Resolved',
      'es': 'Resueltas',
    },
    'admin_reconciliation_col_severity': {
      'fr': 'Sévérité',
      'en': 'Severity',
      'es': 'Severidad',
    },
    'admin_reconciliation_col_type': {'fr': 'Type', 'en': 'Type', 'es': 'Tipo'},
    'admin_reconciliation_col_mission': {
      'fr': 'Mission',
      'en': 'Mission',
      'es': 'Misión',
    },
    'admin_reconciliation_col_payment': {
      'fr': 'Paiement',
      'en': 'Payment',
      'es': 'Pago',
    },
    'admin_reconciliation_col_expected': {
      'fr': 'Attendu',
      'en': 'Expected',
      'es': 'Esperado',
    },
    'admin_reconciliation_col_actual': {
      'fr': 'Réel',
      'en': 'Actual',
      'es': 'Real',
    },
    'admin_reconciliation_col_detected_at': {
      'fr': 'Détecté le',
      'en': 'Detected at',
      'es': 'Detectado el',
    },
    'admin_reconciliation_col_status': {
      'fr': 'Statut',
      'en': 'Status',
      'es': 'Estado',
    },
    'admin_reconciliation_run_now': {
      'fr': 'Lancer une réconciliation',
      'en': 'Run reconciliation now',
      'es': 'Ejecutar reconciliación',
    },
    'admin_reconciliation_run_success': {
      'fr': 'Réconciliation lancée avec succès.',
      'en': 'Reconciliation run successfully.',
      'es': 'Reconciliación ejecutada correctamente.',
    },
    'admin_reconciliation_resolve': {
      'fr': 'Résoudre',
      'en': 'Resolve',
      'es': 'Resolver',
    },
    'admin_reconciliation_acknowledge': {
      'fr': 'Accuser réception',
      'en': 'Acknowledge',
      'es': 'Reconocer',
    },
    'admin_reconciliation_resolution_notes': {
      'fr': 'Notes de résolution (obligatoire)',
      'en': 'Resolution notes (required)',
      'es': 'Notas de resolución (obligatorio)',
    },
    'anomaly_status_open': {'fr': 'Ouverte', 'en': 'Open', 'es': 'Abierta'},
    'anomaly_status_acknowledged': {
      'fr': 'Accusée réception',
      'en': 'Acknowledged',
      'es': 'Reconocida',
    },
    'anomaly_status_resolved': {
      'fr': 'Résolue',
      'en': 'Resolved',
      'es': 'Resuelta',
    },
    'anomaly_severity_info': {'fr': 'Info', 'en': 'Info', 'es': 'Info'},
    'anomaly_severity_warning': {
      'fr': 'Avertissement',
      'en': 'Warning',
      'es': 'Advertencia',
    },
    'anomaly_severity_critical': {
      'fr': 'Critique',
      'en': 'Critical',
      'es': 'Crítica',
    },

    // ---- Taxes ----
    'admin_taxes_col_jurisdiction': {
      'fr': 'Juridiction',
      'en': 'Jurisdiction',
      'es': 'Jurisdicción',
    },
    'admin_taxes_col_tax_code': {
      'fr': 'Code taxe',
      'en': 'Tax code',
      'es': 'Código de impuesto',
    },
    'admin_taxes_col_rate': {'fr': 'Taux', 'en': 'Rate', 'es': 'Tasa'},
    'admin_taxes_col_components': {
      'fr': 'Composants taxables',
      'en': 'Taxable components',
      'es': 'Componentes gravables',
    },
    'admin_taxes_col_effective_from': {
      'fr': 'Effectif à partir de',
      'en': 'Effective from',
      'es': 'Vigente desde',
    },
    'admin_taxes_col_effective_until': {
      'fr': 'Effectif jusqu\'à',
      'en': 'Effective until',
      'es': 'Vigente hasta',
    },
    'admin_taxes_col_enabled': {
      'fr': 'Activé',
      'en': 'Enabled',
      'es': 'Habilitado',
    },
    'admin_taxes_col_version': {
      'fr': 'Version',
      'en': 'Version',
      'es': 'Versión',
    },
    'admin_taxes_new_config': {
      'fr': 'Nouvelle configuration fiscale',
      'en': 'New tax configuration',
      'es': 'Nueva configuración fiscal',
    },
    'admin_taxes_new_config_notice': {
      'fr':
          'Ceci créera une NOUVELLE version. Les valeurs fiscales réelles doivent être validées séparément — cette interface ne présume aucun taux.',
      'en':
          'This will create a NEW version. Real tax values must be validated separately — this UI does not assume any rate.',
      'es':
          'Esto creará una NUEVA versión. Los valores fiscales reales deben validarse por separado — esta interfaz no asume ninguna tasa.',
    },
    'admin_taxes_save': {
      'fr': 'Enregistrer la nouvelle version',
      'en': 'Save new version',
      'es': 'Guardar nueva versión',
    },
    'admin_taxes_save_success': {
      'fr': 'Configuration fiscale créée avec succès.',
      'en': 'Tax configuration created successfully.',
      'es': 'Configuración fiscal creada correctamente.',
    },

    // ---- Payout Policy ----
    'admin_payout_policy_default': {
      'fr': 'Rétention standard (heures)',
      'en': 'Default hold (hours)',
      'es': 'Retención estándar (horas)',
    },
    'admin_payout_policy_new_driver': {
      'fr': 'Rétention nouveau chauffeur (heures)',
      'en': 'New driver hold (hours)',
      'es': 'Retención nuevo conductor (horas)',
    },
    'admin_payout_policy_risky_driver': {
      'fr': 'Rétention chauffeur à risque/suspendu (heures)',
      'en': 'Risky/suspended driver hold (hours)',
      'es': 'Retención conductor riesgoso/suspendido (horas)',
    },
    'admin_payout_policy_updated_at': {
      'fr': 'Dernière mise à jour',
      'en': 'Last updated',
      'es': 'Última actualización',
    },
    'admin_payout_policy_save': {
      'fr': 'Enregistrer la politique',
      'en': 'Save policy',
      'es': 'Guardar política',
    },
    'admin_payout_policy_save_success': {
      'fr': 'Politique de versement mise à jour.',
      'en': 'Payout policy updated.',
      'es': 'Política de pagos actualizada.',
    },
    // ---- Option A (2026-10-27) : mode de versement ----
    'admin_payout_mode_label': {
      'fr': 'Mode de versement',
      'en': 'Payout mode',
      'es': 'Modo de pago',
    },
    'admin_payout_mode_stripe_direct': {
      'fr': 'Stripe direct (Connect)',
      'en': 'Stripe direct (Connect)',
      'es': 'Stripe directo (Connect)',
    },
    'admin_payout_mode_movik_batch': {
      'fr': 'Versements groupés Movi-K',
      'en': 'Movi-K batch payouts',
      'es': 'Pagos agrupados Movi-K',
    },
    'admin_payout_mode_stripe_direct_help': {
      'fr':
          'La part du chauffeur est virée sur son compte Stripe au moment de l\'encaissement, puis déposée sur son compte bancaire par Stripe. Les rétentions ci-dessous ne s\'appliquent pas.',
      'en':
          'The driver\'s share is transferred to their Stripe account when the payment is collected, then deposited to their bank by Stripe. The hold periods below do not apply.',
      'es':
          'La parte del conductor se transfiere a su cuenta Stripe al cobrar el pago y luego Stripe la deposita en su banco. Las retenciones de abajo no se aplican.',
    },
    'admin_payout_mode_movik_batch_help': {
      'fr':
          'Movi-K regroupe les gains et les verse après la rétention, uniquement pour les paiements encaissés sans compte Stripe connecté.',
      'en':
          'Movi-K groups earnings and pays them out after the hold period, only for payments collected without a connected Stripe account.',
      'es':
          'Movi-K agrupa las ganancias y las paga tras la retención, solo para pagos cobrados sin cuenta Stripe conectada.',
    },

    // ---- Bloc L (étape 2/N) — statuts détaillés admin, non résumés ----
    // (contrairement à `finance_status_*`, ces clés couvrent la machine
    // d'état SERVEUR complète, réservée à l'affichage admin.)
    'admin_payment_status_pending': {
      'fr': 'En attente',
      'en': 'Pending',
      'es': 'Pendiente',
    },
    'admin_payment_status_created': {
      'fr': 'Créé',
      'en': 'Created',
      'es': 'Creado',
    },
    'admin_payment_status_requires_payment_method': {
      'fr': 'Moyen de paiement requis',
      'en': 'Requires payment method',
      'es': 'Requiere método de pago',
    },
    'admin_payment_status_authorization_pending': {
      'fr': 'Autorisation en cours',
      'en': 'Authorization pending',
      'es': 'Autorización pendiente',
    },
    'admin_payment_status_authorized': {
      'fr': 'Autorisé',
      'en': 'Authorized',
      'es': 'Autorizado',
    },
    'admin_payment_status_capture_pending': {
      'fr': 'Capture en cours',
      'en': 'Capture pending',
      'es': 'Captura pendiente',
    },
    'admin_payment_status_capture_failed': {
      'fr': 'Débit refusé (relance en cours)',
      'en': 'Charge declined (retry pending)',
      'es': 'Cobro rechazado (reintento pendiente)',
    },
    'admin_payment_status_captured': {
      'fr': 'Capturé',
      'en': 'Captured',
      'es': 'Capturado',
    },
    'admin_payment_status_failed': {
      'fr': 'Échoué',
      'en': 'Failed',
      'es': 'Fallido',
    },
    'admin_payment_status_cancelled': {
      'fr': 'Annulé',
      'en': 'Cancelled',
      'es': 'Cancelado',
    },
    'admin_payment_status_refunded': {
      'fr': 'Remboursé',
      'en': 'Refunded',
      'es': 'Reembolsado',
    },
    'admin_payment_status_partially_refunded': {
      'fr': 'Partiellement remboursé',
      'en': 'Partially refunded',
      'es': 'Parcialmente reembolsado',
    },
    'admin_payment_status_disputed': {
      'fr': 'En litige',
      'en': 'Disputed',
      'es': 'En disputa',
    },
    'admin_payment_status_chargeback': {
      'fr': 'Rétrofacturation',
      'en': 'Chargeback',
      'es': 'Contracargo',
    },

    'admin_refund_status_requested': {
      'fr': 'Demandé',
      'en': 'Requested',
      'es': 'Solicitado',
    },
    'admin_refund_status_processing': {
      'fr': 'En traitement',
      'en': 'Processing',
      'es': 'En proceso',
    },
    'admin_refund_status_succeeded': {
      'fr': 'Réussi',
      'en': 'Succeeded',
      'es': 'Exitoso',
    },
    'admin_refund_status_failed': {
      'fr': 'Échoué',
      'en': 'Failed',
      'es': 'Fallido',
    },

    'admin_refund_reason_customer_request': {
      'fr': 'Demande du client',
      'en': 'Customer request',
      'es': 'Solicitud del cliente',
    },
    'admin_refund_reason_cancelled_before_pickup': {
      'fr': 'Annulé avant la collecte',
      'en': 'Cancelled before pickup',
      'es': 'Cancelado antes de la recogida',
    },
    'admin_refund_reason_cancelled_after_pickup': {
      'fr': 'Annulé après la collecte',
      'en': 'Cancelled after pickup',
      'es': 'Cancelado después de la recogida',
    },
    'admin_refund_reason_payment_error': {
      'fr': 'Erreur de paiement',
      'en': 'Payment error',
      'es': 'Error de pago',
    },
    'admin_refund_reason_goodwill': {
      'fr': 'Geste commercial',
      'en': 'Goodwill',
      'es': 'Gesto comercial',
    },
    'admin_refund_reason_administrative': {
      'fr': 'Administratif',
      'en': 'Administrative',
      'es': 'Administrativo',
    },
    'admin_refund_reason_mission_impossible': {
      'fr': 'Mission impossible',
      'en': 'Mission impossible',
      'es': 'Misión imposible',
    },
    'admin_refund_reason_partial_delivery': {
      'fr': 'Livraison partielle',
      'en': 'Partial delivery',
      'es': 'Entrega parcial',
    },
    'admin_refund_reason_no_show': {
      'fr': 'Absence au rendez-vous',
      'en': 'No-show',
      'es': 'No presentado',
    },

    // ---- Ledger : types manquants (complète ledger_type_* du Bloc K) ----
    'ledger_type_customer_charge': {
      'fr': 'Charge client',
      'en': 'Customer charge',
      'es': 'Cargo al cliente',
    },
    'ledger_type_customer_service_fee': {
      'fr': 'Frais de service client',
      'en': 'Customer service fee',
      'es': 'Tarifa de servicio al cliente',
    },
    'ledger_type_platform_commission': {
      'fr': 'Commission plateforme',
      'en': 'Platform commission',
      'es': 'Comisión de la plataforma',
    },
    'ledger_type_tax': {'fr': 'Taxe', 'en': 'Tax', 'es': 'Impuesto'},
    'ledger_type_payment_processing_fee': {
      'fr': 'Frais de traitement du paiement',
      'en': 'Payment processing fee',
      'es': 'Tarifa de procesamiento de pago',
    },
    'ledger_type_payout_processing_fee': {
      'fr': 'Frais de traitement du versement',
      'en': 'Payout processing fee',
      'es': 'Tarifa de procesamiento de pago a conductor',
    },
    'ledger_type_insurance_cost': {
      'fr': 'Coût d\'assurance',
      'en': 'Insurance cost',
      'es': 'Costo de seguro',
    },
    'ledger_type_customer_adjustment': {
      'fr': 'Ajustement client',
      'en': 'Customer adjustment',
      'es': 'Ajuste del cliente',
    },
    // ---- Ledger : types ajoutés le 2026-10-27 (TECH-04, alignement serveur) ----
    'ledger_type_customer_authorization': {
      'fr': 'Autorisation de la carte',
      'en': 'Card authorization',
      'es': 'Autorización de la tarjeta',
    },
    'ledger_type_chargeback_reversal': {
      'fr': 'Annulation de rétrofacturation',
      'en': 'Chargeback reversal',
      'es': 'Reversión de contracargo',
    },
    'ledger_type_chargeback_fee': {
      'fr': 'Frais de rétrofacturation',
      'en': 'Chargeback fee',
      'es': 'Tarifa de contracargo',
    },
    'ledger_type_chargeback_won': {
      'fr': 'Rétrofacturation gagnée',
      'en': 'Chargeback won',
      'es': 'Contracargo ganado',
    },
    'ledger_type_chargeback_lost': {
      'fr': 'Rétrofacturation perdue',
      'en': 'Chargeback lost',
      'es': 'Contracargo perdido',
    },
    'ledger_type_driver_payout_reversal': {
      'fr': 'Annulation de versement',
      'en': 'Payout reversal',
      'es': 'Reversión de pago',
    },
    'ledger_type_promotion_cost': {
      'fr': 'Coût de promotion',
      'en': 'Promotion cost',
      'es': 'Costo de promoción',
    },
    'ledger_type_unknown': {
      'fr': 'Type inconnu',
      'en': 'Unknown type',
      'es': 'Tipo desconocido',
    },

    'admin_ledger_party_customer': {
      'fr': 'Client',
      'en': 'Customer',
      'es': 'Cliente',
    },
    'admin_ledger_party_driver': {
      'fr': 'Chauffeur',
      'en': 'Driver',
      'es': 'Conductor',
    },
    'admin_ledger_party_platform': {
      'fr': 'Plateforme',
      'en': 'Platform',
      'es': 'Plataforma',
    },
    'admin_ledger_direction_credit': {
      'fr': 'Crédit',
      'en': 'Credit',
      'es': 'Crédito',
    },
    'admin_ledger_direction_debit': {
      'fr': 'Débit',
      'en': 'Debit',
      'es': 'Débito',
    },

    'admin_tax_type_gst': {'fr': 'TPS', 'en': 'GST', 'es': 'GST'},
    'admin_tax_type_qst': {'fr': 'TVQ', 'en': 'QST', 'es': 'QST'},
    'admin_tax_type_hst': {'fr': 'TVH', 'en': 'HST', 'es': 'HST'},
    'admin_tax_type_other_tax': {
      'fr': 'Autre taxe',
      'en': 'Other tax',
      'es': 'Otro impuesto',
    },
    'admin_tax_type_tax_exempt': {
      'fr': 'Exonéré de taxe',
      'en': 'Tax exempt',
      'es': 'Exento de impuestos',
    },
    'admin_tax_owner_platform': {
      'fr': 'Plateforme',
      'en': 'Platform',
      'es': 'Plataforma',
    },
    'admin_tax_owner_driver': {
      'fr': 'Chauffeur',
      'en': 'Driver',
      'es': 'Conductor',
    },
    'admin_tax_owner_not_applicable': {
      'fr': 'Non applicable',
      'en': 'Not applicable',
      'es': 'No aplicable',
    },

    // ---- Nav Finance (shell 8 sections) ----
    'admin_nav_finance': {'fr': 'Finance', 'en': 'Finance', 'es': 'Finanzas'},
    'admin_finance_filter_mission': {
      'fr': 'Filtrer par ID mission',
      'en': 'Filter by mission ID',
      'es': 'Filtrar por ID de misión',
    },
    'admin_finance_filter_customer': {
      'fr': 'Filtrer par ID client',
      'en': 'Filter by customer ID',
      'es': 'Filtrar por ID de cliente',
    },
    'admin_finance_filter_date_from': {
      'fr': 'Depuis le',
      'en': 'From',
      'es': 'Desde el',
    },
    'admin_finance_filter_date_to': {
      'fr': 'Jusqu\'au',
      'en': 'To',
      'es': 'Hasta el',
    },
    'admin_finance_filter_clear': {
      'fr': 'Réinitialiser les filtres',
      'en': 'Clear filters',
      'es': 'Restablecer filtros',
    },
    'admin_finance_no_sensitive_data': {
      'fr':
          'Aucune donnée sensible du fournisseur de paiement (clés secrètes, données de carte) n\'est jamais affichée ici.',
      'en':
          'No sensitive payment provider data (secret keys, card data) is ever displayed here.',
      'es':
          'Ningún dato sensible del proveedor de pago (claves secretas, datos de tarjeta) se muestra aquí.',
    },

    // -----------------------------------------------------------------
    // BLOC M — I18N GLOBAL PHASE 6 : clés manquantes détectées lors de
    // l'audit complet des écrans Finance (admin + chauffeur + client).
    // Réutilise `common_cancel`/`common_confirm` partout où c'était déjà
    // possible ; les clés ci-dessous couvrent uniquement les libellés qui
    // n'avaient pas encore d'entrée i18n dédiée.
    // -----------------------------------------------------------------
    'admin_ledger_new_adjustment': {
      'fr': 'Ajustement',
      'en': 'Adjustment',
      'es': 'Ajuste',
    },
    'admin_ledger_adjustment_dialog_title': {
      'fr': 'Ajustement financier',
      'en': 'Financial adjustment',
      'es': 'Ajuste financiero',
    },
    'admin_ledger_col_amount_cad': {
      'fr': 'Montant (\$)',
      'en': 'Amount (\$)',
      'es': 'Monto (\$)',
    },
    'admin_ledger_col_direction': {
      'fr': 'Direction',
      'en': 'Direction',
      'es': 'Dirección',
    },
    'admin_ledger_col_reason': {'fr': 'Raison', 'en': 'Reason', 'es': 'Razón'},
    'admin_ledger_create': {'fr': 'Créer', 'en': 'Create', 'es': 'Crear'},
    'admin_ledger_validation_required': {
      'fr': 'Montant et raison requis.',
      'en': 'Amount and reason are required.',
      'es': 'Monto y razón son obligatorios.',
    },
    'admin_ledger_adjustment_created': {
      'fr': 'Ajustement créé.',
      'en': 'Adjustment created.',
      'es': 'Ajuste creado.',
    },
    'admin_reconciliation_summary_open': {
      'fr': 'Ouvertes',
      'en': 'Open',
      'es': 'Abiertas',
    },
    'admin_reconciliation_summary_critical': {
      'fr': 'Critiques',
      'en': 'Critical',
      'es': 'Críticas',
    },
    'admin_reconciliation_summary_warning': {
      'fr': 'Avertissements',
      'en': 'Warnings',
      'es': 'Advertencias',
    },
    'admin_reconciliation_summary_resolved': {
      'fr': 'Résolues',
      'en': 'Resolved',
      'es': 'Resueltas',
    },
    'admin_reconciliation_resolve_dialog_title': {
      'fr': 'Résoudre l\'anomalie',
      'en': 'Resolve anomaly',
      'es': 'Resolver anomalía',
    },
    'admin_reconciliation_anomaly_resolved': {
      'fr': 'Anomalie résolue.',
      'en': 'Anomaly resolved.',
      'es': 'Anomalía resuelta.',
    },
    'admin_taxes_col_display_name': {
      'fr': 'Nom affiché',
      'en': 'Display name',
      'es': 'Nombre visible',
    },
    'admin_taxes_col_type': {'fr': 'Type', 'en': 'Type', 'es': 'Tipo'},
    'admin_taxes_col_owner': {
      'fr': 'Responsable de la taxe',
      'en': 'Tax owner',
      'es': 'Responsable del impuesto',
    },
    'admin_taxes_validation_required': {
      'fr': 'Juridiction, code et taux requis.',
      'en': 'Jurisdiction, code and rate are required.',
      'es': 'Jurisdicción, código y tasa son obligatorios.',
    },
    'admin_payout_policy_edit': {
      'fr': 'Modifier',
      'en': 'Edit',
      'es': 'Modificar',
    },
    'admin_payout_policy_validation_invalid': {
      'fr': 'Valeurs invalides.',
      'en': 'Invalid values.',
      'es': 'Valores inválidos.',
    },
    'admin_payouts_reverse_dialog_title': {
      'fr': 'Annuler le versement',
      'en': 'Reverse payout',
      'es': 'Revertir el pago',
    },
    'admin_payouts_reverse_action': {
      'fr': 'Reverse',
      'en': 'Reverse',
      'es': 'Revertir',
    },
    'admin_payouts_reversed_success': {
      'fr': 'Versement annulé.',
      'en': 'Payout reversed.',
      'es': 'Pago revertido.',
    },

    // ---------- ADM-01 (2026-10-28) — Remboursement et litiges depuis l'admin ----------
    'admin_refund_button': {
      'fr': 'Rembourser',
      'en': 'Refund',
      'es': 'Reembolsar',
    },
    'admin_refund_title': {
      'fr': 'Rembourser le client',
      'en': 'Refund the customer',
      'es': 'Reembolsar al cliente',
    },
    'admin_refund_refundable': {
      'fr': 'Montant remboursable',
      'en': 'Refundable amount',
      'es': 'Importe reembolsable',
    },
    'admin_refund_reason': {
      'fr': 'Motif',
      'en': 'Reason',
      'es': 'Motivo',
    },
    'admin_refund_full': {
      'fr': 'Remboursement total du solde',
      'en': 'Full refund of the remaining balance',
      'es': 'Reembolso total del saldo',
    },
    'admin_refund_partial': {
      'fr': 'Remboursement partiel',
      'en': 'Partial refund',
      'es': 'Reembolso parcial',
    },
    'admin_refund_amount': {
      'fr': 'Montant à rembourser',
      'en': 'Amount to refund',
      'es': 'Importe a reembolsar',
    },
    'admin_refund_amount_invalid': {
      'fr': 'Entrez un montant valide, en dollars (ex. 12,50).',
      'en': 'Enter a valid amount in dollars (e.g. 12.50).',
      'es': 'Ingrese un importe válido en dólares (p. ej. 12,50).',
    },
    'admin_refund_amount_too_high': {
      'fr': 'Le montant dépasse le solde remboursable.',
      'en': 'The amount exceeds the refundable balance.',
      'es': 'El importe supera el saldo reembolsable.',
    },
    'admin_refund_notice': {
      'fr': 'Le remboursement est envoyé à Stripe immédiatement et journalisé à votre nom. Avec Stripe Connect, la part du chauffeur est reprise sur son compte.',
      'en': 'The refund is sent to Stripe immediately and logged under your name. With Stripe Connect, the driver share is reversed from their account.',
      'es': 'El reembolso se envía a Stripe de inmediato y queda registrado a su nombre. Con Stripe Connect, la parte del conductor se revierte de su cuenta.',
    },
    'admin_refund_confirm': {
      'fr': 'Rembourser',
      'en': 'Refund',
      'es': 'Reembolsar',
    },
    'admin_refund_failed': {
      'fr': 'Remboursement refusé. Réessayez ou vérifiez le paiement dans Stripe.',
      'en': 'Refund refused. Try again or check the payment in Stripe.',
      'es': 'Reembolso rechazado. Inténtelo de nuevo o verifique el pago en Stripe.',
    },
    'admin_refund_success': {
      'fr': 'Remboursement envoyé.',
      'en': 'Refund sent.',
      'es': 'Reembolso enviado.',
    },
    'admin_finance_cancel': {
      'fr': 'Annuler',
      'en': 'Cancel',
      'es': 'Cancelar',
    },
    'admin_dispute_update_status': {
      'fr': 'Changer le statut',
      'en': 'Change status',
      'es': 'Cambiar estado',
    },
    'admin_dispute_update_title': {
      'fr': 'Mettre à jour le litige',
      'en': 'Update the dispute',
      'es': 'Actualizar la disputa',
    },
    'admin_dispute_update_body': {
      'fr': 'Le statut est mis à jour dans Movi-K et journalisé. La réponse au litige elle-même (preuves) se fait dans le tableau de bord Stripe.',
      'en': 'The status is updated in Movi-K and logged. The dispute response itself (evidence) is handled in the Stripe dashboard.',
      'es': 'El estado se actualiza en Movi-K y queda registrado. La respuesta a la disputa (pruebas) se gestiona en el panel de Stripe.',
    },
    'admin_dispute_updated_success': {
      'fr': 'Litige mis à jour.',
      'en': 'Dispute updated.',
      'es': 'Disputa actualizada.',
    },
    'admin_dispute_update_failed': {
      'fr': 'Mise à jour refusée.',
      'en': 'Update refused.',
      'es': 'Actualización rechazada.',
    },

    // ---------- Bloc 8B — Connect Onboarding Flutter (Stripe Connect) ----------
    'provider_stripe_connect_title': {
      'fr': 'Configuration des versements (Stripe Connect)',
      'en': 'Payout setup (Stripe Connect)',
      'es': 'Configuración de pagos (Stripe Connect)',
    },
    'provider_stripe_connect_status_none': {
      'fr': 'Non configuré',
      'en': 'Not set up',
      'es': 'No configurado',
    },
    'provider_stripe_connect_status_pending': {
      'fr': 'Onboarding incomplet',
      'en': 'Onboarding incomplete',
      'es': 'Incorporación incompleta',
    },
    'provider_stripe_connect_status_active': {
      'fr': 'Actif',
      'en': 'Active',
      'es': 'Activo',
    },
    'provider_stripe_connect_check_status': {
      'fr': 'Vérifier l’état chez Stripe',
      'en': 'Check status with Stripe',
      'es': 'Verificar el estado en Stripe',
    },
    'provider_stripe_connect_status_review': {
      'fr': 'En examen chez Stripe',
      'en': 'Under review by Stripe',
      'es': 'En revisión por Stripe',
    },
    'provider_stripe_connect_description_review': {
      'fr': 'Votre dossier est complet et Stripe vérifie vos informations (souvent quelques minutes, parfois 1 ou 2 jours ouvrables). Vous n’avez rien à faire : les deux coches passeront au vert automatiquement et vous pourrez alors accepter des livraisons. Si Stripe a besoin d’un document de plus, un bouton « Reprendre » apparaîtra ici.',
      'en': 'Your file is complete and Stripe is verifying your information (often a few minutes, sometimes 1 or 2 business days). There is nothing to do: both checks will turn green automatically and you will then be able to accept deliveries. If Stripe needs one more document, a “Resume” button will appear here.',
      'es': 'Su expediente está completo y Stripe verifica su información (a menudo unos minutos, a veces 1 o 2 días hábiles). No tiene nada que hacer: ambas marcas se pondrán verdes automáticamente y entonces podrá aceptar entregas. Si Stripe necesita un documento más, aparecerá aquí un botón «Reanudar».',
    },
    'provider_stripe_connect_status_redo': {
      'fr': 'À refaire',
      'en': 'To redo',
      'es': 'Por rehacer',
    },
    'provider_stripe_connect_description_redo': {
      'fr': 'Votre compte Stripe a été créé pendant la période de test : il n’existe pas en vrai argent. Refaites la configuration (5 à 10 minutes, pièce d’identité et compte bancaire) pour pouvoir accepter des livraisons et recevoir vos versements.',
      'en': 'Your Stripe account was created during the test period: it does not exist in live mode. Redo the setup (5 to 10 minutes, ID and bank account) to accept deliveries and receive your payouts.',
      'es': 'Su cuenta Stripe se creó durante el período de prueba: no existe en modo real. Vuelva a hacer la configuración (5 a 10 minutos, identificación y cuenta bancaria) para aceptar entregas y recibir sus pagos.',
    },
    'provider_stripe_connect_redo': {
      'fr': 'Refaire la configuration des versements',
      'en': 'Redo payout setup',
      'es': 'Rehacer la configuración de pagos',
    },
    'provider_stripe_connect_description_none': {
      'fr':
          'Configurez votre compte de versement Stripe pour pouvoir être payé après vos missions.',
      'en':
          'Set up your Stripe payout account to get paid after your missions.',
      'es':
          'Configure su cuenta de pagos de Stripe para recibir pagos después de sus misiones.',
    },
    'provider_stripe_connect_description_pending': {
      'fr':
          'Votre compte a été créé, mais l\'onboarding Stripe n\'est pas encore terminé. Complétez-le pour recevoir vos versements.',
      'en':
          'Your account was created, but Stripe onboarding is not complete yet. Finish it to receive your payouts.',
      'es':
          'Su cuenta fue creada, pero la incorporación de Stripe aún no está completa. Finalícela para recibir sus pagos.',
    },
    'provider_stripe_connect_description_active': {
      'fr':
          'Votre compte Stripe est actif : vous pouvez recevoir des paiements et des versements.',
      'en':
          'Your Stripe account is active: you can receive charges and payouts.',
      'es': 'Su cuenta de Stripe está activa: puede recibir cobros y pagos.',
    },
    'provider_stripe_connect_charges_enabled': {
      'fr': 'Paiements activés (charges_enabled)',
      'en': 'Charges enabled',
      'es': 'Cobros habilitados',
    },
    'provider_stripe_connect_payouts_enabled': {
      'fr': 'Versements activés (payouts_enabled)',
      'en': 'Payouts enabled',
      'es': 'Pagos habilitados',
    },
    'provider_stripe_connect_start': {
      'fr': 'Configurer les versements',
      'en': 'Set up payouts',
      'es': 'Configurar pagos',
    },
    'provider_stripe_connect_resume': {
      'fr': 'Continuer l\'onboarding Stripe',
      'en': 'Continue Stripe onboarding',
      'es': 'Continuar la incorporación de Stripe',
    },
    'provider_stripe_connect_reopen_link': {
      'fr': 'Rouvrir le lien Stripe',
      'en': 'Reopen Stripe link',
      'es': 'Reabrir el enlace de Stripe',
    },
    'provider_stripe_connect_loading': {
      'fr': 'Connexion à Stripe…',
      'en': 'Connecting to Stripe…',
      'es': 'Conectando con Stripe…',
    },
    'provider_stripe_connect_error_generic': {
      'fr':
          'Impossible de configurer les versements pour le moment. Réessayez plus tard.',
      'en': 'Unable to set up payouts right now. Please try again later.',
      'es':
          'No se pudo configurar los pagos en este momento. Inténtelo más tarde.',
    },
    'provider_stripe_connect_error_not_configured': {
      'fr': 'Le service de versement n\'est pas disponible actuellement.',
      'en': 'The payout service is currently unavailable.',
      'es': 'El servicio de pagos no está disponible actualmente.',
    },
    'provider_stripe_connect_error_open_link': {
      'fr': 'Impossible d\'ouvrir le lien Stripe. Réessayez.',
      'en': 'Unable to open the Stripe link. Please try again.',
      'es': 'No se pudo abrir el enlace de Stripe. Vuelva a intentarlo.',
    },

    // ---------- Missions de test interne ----------
    'internal_test_mission_title': {
      'fr': 'TEST INTERNE — SANS PAIEMENT',
      'en': 'INTERNAL TEST — NO PAYMENT',
      'es': 'PRUEBA INTERNA — SIN PAGO',
    },
    'internal_test_mission_message': {
      'fr':
          'Cette mission sert aux vérifications internes. Aucun paiement, revenu ni versement réel ne sera effectué.',
      'en':
          'This job is for internal verification. No real payment, revenue, or driver payout will occur.',
      'es':
          'Este trabajo es para verificaciones internas. No se realizará ningún cobro, ingreso ni pago real.',
    },

    // ---------- Bloc 8B LIVE — Retour Stripe Connect (gap fermé) ----------
    // Écran affiché quand Stripe redirige le navigateur du chauffeur vers
    // `return_url` (onboarding complété) ou `refresh_url` (lien expiré /
    // abandonné) — voir `driver_stripe_onboarding_return_screen.dart`.
    'driver_onboarding_return_title': {
      'fr': 'Retour depuis Stripe',
      'en': 'Back from Stripe',
      'es': 'De vuelta desde Stripe',
    },
    'driver_onboarding_return_complete_message': {
      'fr':
          'Merci ! Votre demande a été envoyée à Stripe.',
      'en': 'Thank you! Your request has been sent to Stripe.',
      'es':
          '¡Gracias! Su solicitud se ha enviado a Stripe.',
    },
    'driver_onboarding_return_refresh_message': {
      'fr':
          "Le lien d'onboarding Stripe a expiré ou a été abandonné. Vous pouvez le reprendre depuis votre profil.",
      'en':
          'The Stripe onboarding link expired or was left incomplete. You can resume it from your profile.',
      'es':
          'El enlace de incorporación de Stripe caducó o quedó incompleto. Puede reanudarlo desde su perfil.',
    },
    'driver_onboarding_return_status_active': {
      'fr':
          'Votre compte Stripe est actif : vous pouvez recevoir des paiements et des versements.',
      'en':
          'Your Stripe account is active: you can receive charges and payouts.',
      'es': 'Su cuenta de Stripe está activa: puede recibir cobros y pagos.',
    },
    'driver_onboarding_return_status_pending': {
      'fr':
          'L’indicateur Stripe de votre tableau de bord passera au vert dès que Stripe aura accepté votre demande (souvent en quelques minutes, parfois en 1 ou 2 jours ouvrables). Vous n’avez rien d’autre à faire ; vous pourrez ensuite accepter des livraisons. Si Stripe a besoin d’un document de plus, un bouton « Reprendre » apparaîtra dans votre profil.',
      'en':
          'The Stripe indicator on your dashboard will turn green as soon as Stripe accepts your request (often within minutes, sometimes 1 or 2 business days). There is nothing else to do; you will then be able to accept deliveries. If Stripe needs one more document, a “Resume” button will appear in your profile.',
      'es':
          'El indicador de Stripe en su panel se pondrá verde en cuanto Stripe acepte su solicitud (a menudo en minutos, a veces en 1 o 2 días hábiles). No tiene nada más que hacer; después podrá aceptar entregas. Si Stripe necesita un documento más, aparecerá un botón «Reanudar» en su perfil.',
    },
    'driver_onboarding_return_auto_redirect': {
      'fr': 'Vous allez être redirigé vers votre tableau de bord dans quelques secondes.',
      'en': 'You will be redirected to your dashboard in a few seconds.',
      'es': 'Será redirigido a su panel en unos segundos.',
    },
    'driver_onboarding_return_go_to_profile': {
      'fr': 'Aller à mon tableau de bord maintenant',
      'en': 'Go to my dashboard now',
      'es': 'Ir a mi panel ahora',
    },
    'driver_onboarding_return_refresh_state': {
      'fr': "Actualiser l'état",
      'en': 'Refresh status',
      'es': 'Actualizar estado',
    },
    // ---------- Web page title and description (search engines) ----------
    // The French values must stay identical to web/index.html
    // (checked by test/seo/seo_web_files_test.dart).
    'seo_default_title': {
      'fr': 'Movi-K | Livraison de meubles et électroménagers, prix en ligne',
      'en': 'Movi-K | Furniture and appliance delivery, price online',
      'es': 'Movi-K | Entrega de muebles y electrodomésticos, precio en línea',
    },
    'seo_default_description': {
      'fr':
          'Livraison de meubles, électroménagers et gros objets, sans limite de distance. Une photo suffit : prix exact en ligne, chauffeur vérifié, suivi en direct.',
      'en':
          'Delivery of furniture, appliances and large items, with no distance limit. One photo is enough: exact price online, verified driver, live tracking.',
      'es':
          'Entrega de muebles, electrodomésticos y objetos voluminosos, sin límite de distancia. Basta una foto: precio exacto en línea, conductor verificado, seguimiento en vivo.',
    },
    // Mise à jour dans l'app (2026-11-06).
    'app_update_required_title': {
      'fr': 'Mise à jour requise',
      'en': 'Update required',
      'es': 'Actualización necesaria',
    },
    'app_update_required_body': {
      'fr': 'Cette version de Movi-K n’est plus prise en charge. Mettez l’app à jour pour continuer.',
      'en': 'This version of Movi-K is no longer supported. Update the app to continue.',
      'es': 'Esta versión de Movi-K ya no es compatible. Actualiza la app para continuar.',
    },
    'app_update_required_button': {
      'fr': 'Mettre à jour',
      'en': 'Update',
      'es': 'Actualizar',
    },
    'app_update_ready_banner': {
      'fr': 'Une nouvelle version de Movi-K est prête.',
      'en': 'A new version of Movi-K is ready.',
      'es': 'Una nueva versión de Movi-K está lista.',
    },
    'app_update_restart_button': {
      'fr': 'Redémarrer',
      'en': 'Restart',
      'es': 'Reiniciar',
    },
    'driver_online_notification_title': {
      'fr': 'Movi-K — En service',
      'en': 'Movi-K — On duty',
      'es': 'Movi-K — En servicio',
    },
    'driver_online_notification_text': {
      'fr': 'Votre position est partagée pour recevoir les demandes de votre zone.',
      'en': 'Your location is shared to receive requests in your area.',
      'es': 'Se comparte su ubicación para recibir solicitudes de su zona.',
    },
    'driver_home_you_are_here': {
      'fr': 'Vous êtes ici',
      'en': 'You are here',
      'es': 'Usted está aquí',
    },
    'app_update_later_button': {
      'fr': 'Plus tard',
      'en': 'Later',
      'es': 'Más tarde',
    },
  };

  static String t(String key, String locale) {
    final entry = _t[key];
    if (entry == null) return key;
    return entry[locale] ?? entry['fr'] ?? entry['en'] ?? key;
  }

  /// Vue en lecture seule du dictionnaire complet (clé -> {locale: valeur}).
  ///
  /// Exposée UNIQUEMENT pour permettre des tests structurels automatisés
  /// (Bloc K, K-9 : cohérence FR/EN/ES, absence de doublons, absence de
  /// valeurs critiques vides) sans avoir à dupliquer manuellement la liste
  /// des ~900 clés dans chaque fichier de test — ce qui serait fragile et
  /// non maintenable (cf. test/finance/finance_i18n_test.dart qui utilise
  /// une liste statique dupliquée, approche volontairement NON reproduite
  /// ici pour l'ensemble du dictionnaire).
  static Map<String, Map<String, String>> get allEntries =>
      Map.unmodifiable(_t);
}
