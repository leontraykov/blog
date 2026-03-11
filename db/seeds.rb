admin_creds = Rails.application.credentials.admin

User.find_or_create_by(email_address: admin_creds[:email]) do |user|
  user.password = admin_creds[:password]
  user.password_confirmation = admin_creds[:password]
end

# Create tours, ensuring no duplicates by using find_or_create_by
tours = [
  {
    title: "Saona Island V.I.P. Canto de la Playa",
    description: "Experience EXCLUSIVE VIP paradise on legendary Saona Island with just 35 privileged guests aboard our high-speed luxury vessels. Race across crystal-clear Caribbean waters toward pristine white sand beaches where your footprints join only those of hermit crabs and seabirds. Dive into turquoise lagoons so clear you can see tropical fish dancing 20 feet below. Sip ice-cold drinks under swaying palm trees while our photographer captures your perfect moments against backdrops that look almost too beautiful to be real. This isn't just a tour - it's your personal tropical escape where luxury meets Robinson Crusoe adventure, creating memories so vivid you'll taste the coconut water for weeks!",
    duration: "9 hours",
    adult_price: 85.00,
    category: "Island Tour",
    max_participants: 35,
    active: true,
    included_items: [
      "Premium drinks unlimited",
      "Egyptian cotton towels",
      "Professional photo session",
      "Travel insurance coverage",
      "VIP speed boat",
      "Priority beach access"
    ]
  },
  {
    title: "Saona Island Comfort Catamaran",
    description: "Sail into pure magic aboard our spacious luxury catamaran! Watch gentle sea turtles emerge from coral gardens to swim gracefully beside you in hidden lagoons that few tourists discover. Feel the warm deck beneath your feet as you dance to live Caribbean rhythms while sunset paints the sky in brilliant shades of orange and pink. Our spacious vessel means no crowding - just you, your loved ones, and 360-degree ocean views. Snorkel in underwater gardens where parrotfish graze and angelfish pose for your photos. As day melts into evening, toast your adventure with tropical cocktails while stars begin their nightly show above. This transforms ordinary vacation days into extraordinary lifetime treasures!",
    duration: "9-11 hours",
    adult_price: 70.00,
    category: "Island Tour",
    max_participants: 100,
    active: true,
    included_items: [
      "Tropical juice selection",
      "Sunscreen samples included",
      "Onboard Wi-Fi",
      "Hotel round-trip",
      "Swimming equipment provided",
      "Live music entertainment"
    ]
  },
  {
    title: "Catalina Island Comfort Catamaran",
    description: "Dive into an underwater fairy tale at Catalina Island! Slip into warm, crystal-clear waters and find yourself swimming through an aquarium designed by Mother Nature herself. Watch schools of electric-blue tangs swirl around you while curious angelfish pose for your underwater selfies. Discover coral caves where moray eels peek out and sea fans wave in the current like underwater palm trees. Between snorkel sessions, lounge on our catamaran's nets suspended over the ocean, feeling like you're floating on air above liquid sapphire. Every moment reveals nature's incredible artistry with colors and creatures so magnificent you'll question if you're still on the same planet!",
    duration: "8-11 hours",
    adult_price: 75.00,
    category: "Island Tour",
    max_participants: 100,
    active: true,
    included_items: [
      "Premium drinks unlimited",
      "Personal beach chairs",
      "Digital tour map",
      "Marine park fees",
      "Snorkeling gear included",
      "Welcome tropical cocktail"
    ]
  },
  {
    title: "Dominican Life and Flavors",
    description: "Become part of a real Dominican family! Start your morning learning to grind fresh coffee beans with Doña Maria, whose family has perfected their blend for four generations. Roll up your sleeves to make fresh tortillas from scratch while children teach you Spanish words for ingredients. Discover how cocoa transforms from bitter beans into heavenly chocolate using ancient techniques. Visit a local colmado where the owner knows everyone's name and will teach you to play dominoes like a true Dominican. Share a home-cooked lunch where every dish tells a family story and ingredients come from their own garden. Learn traditional dances and hear folklore that's never been written down. By day's end, you'll carry part of their family spirit home with you!",
    duration: "5.5 hours",
    adult_price: 55.00,
    category: "Culture",
    max_participants: 50,
    active: true,
    included_items: [
      "Mountain spring water",
      "Local delicacies pack",
      "Handcrafted souvenir gift",
      "Air-conditioned transport",
      "Cooking master class",
      "Recipe guidebook included"
    ]
  },
  {
    title: "Buggies & Quads",
    description: "Unleash your inner adventurer on the wildest ride of your life! Feel raw horsepower surge beneath you as you command powerful buggies and quads through untamed Dominican wilderness. Tear through dense jungle canopies where exotic birds explode into flight at your approach. Splash through rushing mountain streams that will soak you to the bone and leave you laughing. Navigate cliff-edge turns where one side reveals endless green valleys. Feel your heart pound racing up steep mountain trails where the view from the top reveals the Caribbean stretching to the horizon. Get gloriously muddy crossing marshlands where wild horses run free. This adventure will redefine what you think 'active vacation' means!",
    duration: "3.5 hours",
    adult_price: 60.00,
    category: "Adventure",
    max_participants: 20,
    active: true,
    included_items: [
      "Energy sports drinks",
      "Protective bandana gift",
      "Digital photo package",
      "Extreme sports insurance",
      "Professional safety gear",
      "Jungle conservation fee"
    ]
  },
  {
    title: "Santo Domingo",
    description: "Step through a time portal into the birthplace of the New World! Walk the same cobblestone streets where Christopher Columbus planned his conquests 500 years ago. Stand inside the oldest cathedral in the Americas where Spanish conquistadors once prayed, its Gothic arches still echoing with centuries of history. Explore underground chambers where pirates once hid their treasures and Spanish governors conducted secret meetings. Touch the actual walls of Alcázar de Colón, where Columbus's son Diego ruled an empire. Visit mysterious caves where Taíno Indians left petroglyphs that archaeologists are still decoding. Walk through the first university, first hospital, and first monastery of the New World. As evening falls, watch the city transform as colonial streetlights illuminate centuries-old architecture. History comes alive and makes you a witness to moments that shaped our modern world!",
    duration: "10 hours",
    adult_price: 85.00,
    category: "City Tour",
    max_participants: 50,
    active: true,
    included_items: [
      "Refreshments all day",
      "Historical map guide",
      "All entrance fees",
      "Luxury panoramic bus",
      "Expert historian guide",
      "Explorer certificate gift"
    ]
  },
  {
    title: "El Limón Waterfall and Cayo Levantado Island",
    description: "Witness nature's double miracle in one incredible day! Begin your adventure on horseback, riding through emerald rainforests to the thunderous El Limón waterfall - a mighty 50-meter cascade that pounds ancient rocks with raw natural power. Feel the mist on your face as you approach this liquid temple, where rainbow mists dance in tropical sunbeams and the pool below beckons for a refreshing swim. Then journey to Cayo Levantado Island, where pristine beaches meet waters so warm and clear you can see your toes in sand 15 feet below. Lunch under palm trees while gentle waves provide your soundtrack. From wild jungle power to idyllic beach serenity - this contrast will give you stories worth telling for years!",
    duration: "13.5 hours",
    adult_price: 135.00,
    category: "Nature Tour",
    max_participants: 50,
    active: true,
    included_items: [
      "Energy bars included",
      "Eco-friendly souvenir gift",
      "National park entries",
      "Premium panoramic transport",
      "Horseback waterfall ride",
      "Private beach access"
    ]
  },
  {
    title: "Los Haitises National Park and Montaña Redonda",
    description: "Enter a pristine wilderness that remains exactly as Mother Nature designed it! Los Haitises National Park showcases untouched mangrove forests, hidden lagoons, and mysterious limestone caves decorated with ancient Taíno petroglyphs carved 1,000 years ago. Navigate through mangrove tunnels where roots create living cathedrals and watch prehistoric-looking birds fish in crystal-clear waters. Then ascend Montaña Redonda for breathtaking 360-degree panoramas where the Caribbean Sea sparkles on one side and the Atlantic Ocean glimmers on the other, with endless green mountains rolling between them. This isn't just a nature tour - it's a journey to Earth's original blueprint!",
    duration: "13.5 hours",
    adult_price: 135.00,
    category: "Nature Tour",
    max_participants: 50,
    active: true,
    included_items: [
      "Mountain spring water",
      "Organic local snacks",
      "Eco-guidebook exclusive",
      "All park fees",
      "Off-road vehicles",
      "Birdwatching binoculars included"
    ]
  },
  {
    title: "Snorkeling at Catalina Island, Full Day",
    description: "Dive into a living underwater paradise at Catalina Island! Slip into warm Caribbean waters and find yourself floating through coral gardens more colorful than any aquarium. Watch massive schools of silver fish move in perfect synchronization while curious angelfish pose for your underwater photos. Meet green moray eels in their coral caves and watch spotted eagle rays glide overhead with impressive wingspans. Follow rainbow parrotfish as they create the very sand you'll walk on later. Between dives, relax on the surface watching frigate birds while your guide shares stories of legendary pirate treasures hidden in these reefs. Every breath underwater unveils new marine magic!",
    duration: "7.5-11 hours",
    adult_price: 70.00,
    category: "Island Tour",
    max_participants: 50,
    active: true,
    included_items: [
      "Unlimited refreshing drinks",
      "Microfiber beach towels",
      "Digital marine guide",
      "Marine park fees",
      "Professional snorkel gear",
      "Underwater camera rental"
    ]
  },
  {
    title: "Buggy Safari",
    description: "Transform into a jungle explorer on this hardcore off-road adventure! Command powerful buggies through challenging terrain that tests your nerve - from crossing mountain rivers to navigating dense bamboo forests. Race through coffee plantations where workers cheer your muddy convoy, splash through unmarked marshlands where wild horses run free, and tackle cliff-edge paths with spectacular valley views. Get gloriously dirty while discovering hidden corners of the Dominican Republic that few tourists ever see. This is raw, wild adventure that creates unforgettable stories!",
    duration: "3 hours",
    adult_price: 70.00,
    category: "Adventure",
    max_participants: 20,
    active: true,
    included_items: [
      "Isotonic sports drinks",
      "Military-grade protective goggles",
      "Digital photo album",
      "Extreme tourism insurance",
      "Jungle Explorer cap",
      "Mountain river swim"
    ]
  },
  {
    title: "Frikelandia Caribbean Resort Experience",
    description: "Step into Caribbean luxury at exclusive Frikelandia resort on pristine Atlantic islands! Enjoy crystal infinity pools that seem to spill directly into the ocean, gourmet buffets crafted by internationally trained chefs, and handcrafted cocktails made with premium spirits. Test your skills on high-speed jet skis across sparkling waves, or simply float in heated pools while professional staff anticipate your every need. Watch Caribbean sunsets paint the sky in brilliant colors while live bands provide the perfect soundtrack. This is luxury perfected in paradise!",
    duration: "7-8 hours",
    adult_price: 90.00,
    category: "Resort Tour",
    max_participants: 40,
    active: true,
    included_items: [
      "Welcome cocktail included",
      "VIP resort wristband",
      "Designer beach bag",
      "Luxury personal transfer",
      "Gourmet buffet access",
      "Complimentary mini spa"
    ]
  },
  {
    title: "Puerto Plata City Historical Tour",
    description: "Walk in the footsteps of Christopher Columbus through historic Puerto Plata where New World history began! Ascend Isabel de Torres mountain via cable car for the same breathtaking views that convinced Columbus he'd found paradise. Journey into the legendary Brugal rum distillery, where master blenders have perfected liquid gold for over 130 years - taste spirits so smooth they've graced royal tables while learning secrets passed down through generations. Discover Dominican amber in specialized museums where 40-million-year-old insects trapped in golden resin tell prehistoric Caribbean stories. Touch the stones of Fortaleza San Felipe, where Spanish cannons once defended against pirates. History comes alive and makes you part of the epic tale that shaped our world!",
    duration: "4-5 hours",
    adult_price: 60.00,
    category: "City Tour",
    max_participants: 50,
    active: true,
    included_items: [
      "Refreshments all day",
      "Exclusive historical guidebook",
      "All museum entries",
      "Panoramic window transport",
      "Premium rum tasting",
      "Amber expert certificate"
    ]
  },
  {
    title: "5 Pearls of the Atlantic",
    description: "Discover the Dominican Republic's most spectacular coastal treasures! Journey to five legendary Atlantic shores, each a perfect jewel waiting to be explored. Begin at magical Laguna Dudú, where fresh spring water glows electric blue and underground caves hide natural swimming pools. Watch local daredevils launch themselves from 30-foot cliffs into crystal-clear waters, then work up your courage for your own plunge! Explore ancient Taíno caves with mysterious petroglyphs still visible on the walls. Discover hidden coves where wild horses gallop along pristine shorelines. Visit beaches so pristine that sand white as sugar meets water blue beyond description. Each pearl offers different magic - from adrenaline-pumping cliff diving to soul-soothing thermal springs to breathtaking natural beauty!",
    duration: "7 hours",
    adult_price: 70.00,
    category: "Beach Tour",
    max_participants: 35,
    active: true,
    included_items: [
      "Tropical juice selection",
      "Quick-dry beach towels",
      "Cave exploration entries",
      "Air-conditioned comfortable transport",
      "Cave exploration gear",
      "Five Pearls certificate"
    ]
  },
  {
    title: "Amber Cove Shore Excursion",
    description: "Experience the perfect cruise shore day designed by locals who know exactly how to maximize your precious port time! While other passengers figure out transportation, you'll be immersed in authentic Dominican culture with zero stress. Our expertly planned itinerary combines cultural experiences, natural wonders, and beach relaxation in seamless flow. Taste genuine Dominican flavors at family restaurants, shop for unique treasures at local markets, and swim in perfect Caribbean waters. Our guides share insider stories and show you hidden gems that most tourists miss. Every minute becomes meaningful, every stop reveals Dominican magic, and perfect timing ensures you return refreshed and inspired!",
    duration: "6 hours",
    adult_price: 75.00,
    category: "Shore Excursion",
    max_participants: 45,
    active: true,
    included_items: [
      "Local drinks unlimited",
      "Unique handcrafted souvenir",
      "All tickets included",
      "Port-to-port guaranteed timing",
      "Offline map app",
      "24/7 cruise support"
    ]
  },
  {
    title: "Larimar Mine and Factory Tour",
    description: "Discover Earth's rarest blue treasure found only in the Dominican Republic! Journey to the exclusive source of larimar - a mystical blue stone so rare that geologists still debate its formation. Descend into active mines where experienced miners extract pieces of compressed Caribbean sky from volcanic rock, each stone containing unique cloud-like patterns. Watch master craftsmen transform raw chunks into stunning jewelry, their expertise developed over decades of working with this precious material. Hold specimens of incredible value while learning why this particular blue exists nowhere else on Earth. Visit workshops where artisan families create beautiful pieces using traditional techniques, turning rare stones into wearable art that captures the essence of the Caribbean!",
    duration: "4 hours",
    adult_price: 55.00,
    category: "Culture",
    max_participants: 30,
    active: true,
    included_items: [
      "Bottled water included",
      "Larimar information booklet",
      "Mine factory entry",
      "Round-trip comfortable transport",
      "Artisan workshop demonstration",
      "Larimar expert certificate"
    ]
  },
  {
    title: "Chocolate and Coffee Plantation Experience",
    description: "Journey from bean to bliss in mountain paradise where world-class cacao and coffee reach perfection! Walk through organic cacao groves where rare Trinitario trees produce exceptional beans, their colorful pods hanging like natural ornaments. Learn traditional Taíno fermentation techniques that create complex flavor profiles, then grind your own chocolate paste using centuries-old methods. Climb mountain slopes where coffee bushes grow in rich volcanic soil that develops premium flavors. Watch master roasters who determine perfect doneness by sound alone, their expertise passed down through generations. Taste chocolate still warm from processing and coffee so pure it redefines your expectations. Meet passionate farming families who treat every plant with care, creating agricultural treasures through patience and inherited wisdom!",
    duration: "5 hours",
    adult_price: 65.00,
    category: "Culture",
    max_participants: 25,
    active: true,
    included_items: [
      "Mountain water included",
      "Cacao coffee samples",
      "Plantation tour guidebook",
      "Round-trip mountain transport",
      "Farmer meet greet",
      "Organic products tasting"
    ]
  },
  {
    title: "Brugal Rum Distillery Premium Tour",
    description: "Enter the legendary temple of Caribbean rum-making where tradition meets perfection! Brugal Distillery showcases five generations of master craftsmanship, transforming simple sugar cane into spirits of extraordinary smoothness. Breathe deeply in aging rooms where hundreds of oak barrels hold rums developing complexity over decades. Watch master blenders whose refined palates can detect subtle flavor notes, their expertise representing years of dedicated training. Learn Brugal's unique double-distillation process that creates exceptionally pure rum, and discover secret blending techniques that elevate good rum to greatness. Participate in hands-on cocktail classes where you'll master drink-making techniques using professional methods. Taste rare reserves that never reach stores, understanding why Caribbean rum rivals the world's finest spirits for sophistication!",
    duration: "3 hours",
    adult_price: 45.00,
    category: "Culture",
    max_participants: 20,
    active: true,
    included_items: [
      "Bottled water included",
      "Cocktail recipe cards",
      "Distillery entry fee",
      "Round-trip transport",
      "Master distiller session",
      "Rum expert certificate"
    ]
  }
]

tours.each do |tour|
  Tour.find_or_create_by(title: tour[:title]) do |t|
    t.description = tour[:description]
    t.duration = tour[:duration]
    t.adult_price = tour[:adult_price]
    t.category = tour[:category]
    t.max_participants = tour[:max_participants]
    t.active = tour[:active]
    t.included_items = tour[:included_items]
  end
end
