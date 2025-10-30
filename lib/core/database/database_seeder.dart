import '../../features/hike_management/domain/entities/hike.dart';

class DatabaseSeeder {
  static List<Hike> getSampleHikes() {
    final now = DateTime.now();

    return [
      
      Hike(
        name: 'Mount Victoria',
        location: 'Chin State, Myanmar',
        date: DateTime(2025, 11, 15),
        parkingAvailable: true,
        length: 8.5,
        difficulty: 'Hard',
        description:
            'The highest peak in Chin State with stunning views of the surrounding mountains. Best visited during winter months.',
        estimatedDuration: '6-7 hours',
        elevationGain: 1200,
        createdAt: now,
      ),

      Hike(
        name: 'Inle Lake Trek',
        location: 'Shan State, Myanmar',
        date: DateTime(2025, 12, 5),
        parkingAvailable: true,
        length: 12.0,
        difficulty: 'Moderate',
        description:
            'Beautiful trek around Inle Lake passing through local villages and pagodas. Experience the floating gardens and local culture.',
        estimatedDuration: '8 hours',
        elevationGain: 400,
        createdAt: now,
      ),

      Hike(
        name: 'Pyin Oo Lwin Nature Trail',
        location: 'Mandalay, Myanmar',
        date: DateTime(2025, 11, 20),
        parkingAvailable: true,
        length: 5.5,
        difficulty: 'Easy',
        description:
            'Gentle walk through pine forests and botanical gardens. Perfect for families and beginners.',
        estimatedDuration: '3 hours',
        elevationGain: 150,
        createdAt: now,
      ),

      
      Hike(
        name: 'Doi Inthanon Summit',
        location: 'Chiang Mai, Thailand',
        date: DateTime(2025, 12, 10),
        parkingAvailable: true,
        length: 15.0,
        difficulty: 'Hard',
        description:
            'Highest mountain in Thailand at 2,565 meters. Features stunning waterfalls, rhododendron forests, and hill tribe villages.',
        estimatedDuration: '9-10 hours',
        elevationGain: 1800,
        createdAt: now,
      ),

      Hike(
        name: 'Khao Yai Nature Trail',
        location: 'Nakhon Ratchasima, Thailand',
        date: DateTime(2025, 11, 25),
        parkingAvailable: true,
        length: 7.5,
        difficulty: 'Moderate',
        description:
            'Explore Thailand\'s oldest national park with diverse wildlife including elephants, gibbons, and hornbills.',
        estimatedDuration: '5 hours',
        elevationGain: 500,
        createdAt: now,
      ),

      
      Hike(
        name: 'Everest Base Camp Trek',
        location: 'Khumbu, Nepal',
        date: DateTime(2026, 3, 15),
        parkingAvailable: false,
        length: 130.0,
        difficulty: 'Expert',
        description:
            'Iconic trek to the base of the world\'s highest mountain. Multiple days journey through Sherpa villages and Buddhist monasteries.',
        estimatedDuration: '12-14 days',
        elevationGain: 2800,
        createdAt: now,
      ),

      Hike(
        name: 'Annapurna Circuit',
        location: 'Annapurna, Nepal',
        date: DateTime(2026, 4, 1),
        parkingAvailable: false,
        length: 160.0,
        difficulty: 'Expert',
        description:
            'One of the world\'s best treks circling the Annapurna massif. Experience diverse landscapes from subtropical to alpine.',
        estimatedDuration: '15-20 days',
        elevationGain: 3500,
        createdAt: now,
      ),

      Hike(
        name: 'Poon Hill Trek',
        location: 'Pokhara, Nepal',
        date: DateTime(2025, 12, 20),
        parkingAvailable: true,
        length: 32.0,
        difficulty: 'Moderate',
        description:
            'Short trek with spectacular sunrise views over Annapurna and Dhaulagiri ranges. Perfect for beginners to Himalayan trekking.',
        estimatedDuration: '4-5 days',
        elevationGain: 1400,
        createdAt: now,
      ),

      
      Hike(
        name: 'Fansipan Summit',
        location: 'Sapa, Vietnam',
        date: DateTime(2025, 11, 28),
        parkingAvailable: true,
        length: 19.0,
        difficulty: 'Hard',
        description:
            'Roof of Indochina at 3,143 meters. Trek through bamboo forests and terraced rice fields with stunning mountain views.',
        estimatedDuration: '2 days',
        elevationGain: 1600,
        createdAt: now,
      ),

      Hike(
        name: 'Cat Ba Island Trail',
        location: 'Hai Phong, Vietnam',
        date: DateTime(2025, 12, 3),
        parkingAvailable: true,
        length: 10.0,
        difficulty: 'Moderate',
        description:
            'Coastal hike through Cat Ba National Park with lush forests and panoramic views of Ha Long Bay.',
        estimatedDuration: '6 hours',
        elevationGain: 450,
        createdAt: now,
      ),

      
      Hike(
        name: 'Mount Rinjani',
        location: 'Lombok, Indonesia',
        date: DateTime(2026, 1, 10),
        parkingAvailable: true,
        length: 42.0,
        difficulty: 'Hard',
        description:
            'Active volcano with a stunning crater lake. One of Indonesia\'s most challenging and rewarding treks.',
        estimatedDuration: '3-4 days',
        elevationGain: 2700,
        createdAt: now,
      ),

      Hike(
        name: 'Mount Bromo Sunrise Trek',
        location: 'East Java, Indonesia',
        date: DateTime(2025, 12, 8),
        parkingAvailable: true,
        length: 6.0,
        difficulty: 'Easy',
        description:
            'Famous sunrise viewpoint overlooking the smoking crater of Mount Bromo. Relatively easy hike with spectacular views.',
        estimatedDuration: '3 hours',
        elevationGain: 300,
        createdAt: now,
      ),

      
      Hike(
        name: 'Mount Kinabalu',
        location: 'Sabah, Malaysia',
        date: DateTime(2026, 2, 5),
        parkingAvailable: true,
        length: 18.0,
        difficulty: 'Hard',
        description:
            'Highest peak in Southeast Asia at 4,095 meters. UNESCO World Heritage Site with unique flora and fauna.',
        estimatedDuration: '2 days',
        elevationGain: 2300,
        createdAt: now,
      ),

      Hike(
        name: 'Cameron Highlands Tea Trail',
        location: 'Pahang, Malaysia',
        date: DateTime(2025, 11, 18),
        parkingAvailable: true,
        length: 8.0,
        difficulty: 'Easy',
        description:
            'Scenic walk through tea plantations and mossy forests. Cool highland climate perfect for hiking.',
        estimatedDuration: '4 hours',
        elevationGain: 250,
        createdAt: now,
      ),

      
      Hike(
        name: 'Mount Fuji Climb',
        location: 'Yamanashi, Japan',
        date: DateTime(2026, 7, 20),
        parkingAvailable: true,
        length: 14.0,
        difficulty: 'Hard',
        description:
            'Iconic climb to Japan\'s highest peak. Best done during official climbing season (July-August) for safety.',
        estimatedDuration: '12-15 hours',
        elevationGain: 1400,
        createdAt: now,
      ),

      Hike(
        name: 'Kumano Kodo Pilgrimage',
        location: 'Wakayama, Japan',
        date: DateTime(2025, 10, 15),
        parkingAvailable: true,
        length: 65.0,
        difficulty: 'Moderate',
        description:
            'Ancient pilgrimage routes through sacred mountains. UNESCO World Heritage Site with traditional shrines.',
        estimatedDuration: '5-7 days',
        elevationGain: 2100,
        createdAt: now,
      ),

      
      Hike(
        name: 'Milford Track',
        location: 'Fiordland, New Zealand',
        date: DateTime(2026, 1, 20),
        parkingAvailable: false,
        length: 53.5,
        difficulty: 'Moderate',
        description:
            'One of the world\'s finest walks through rainforests, alpine passes, and waterfalls. Book well in advance!',
        estimatedDuration: '4 days',
        elevationGain: 1200,
        createdAt: now,
      ),

      Hike(
        name: 'Tongariro Alpine Crossing',
        location: 'North Island, New Zealand',
        date: DateTime(2025, 12, 15),
        parkingAvailable: true,
        length: 19.4,
        difficulty: 'Hard',
        description:
            'New Zealand\'s best day hike featuring volcanic landscapes, emerald lakes, and stunning views.',
        estimatedDuration: '7-8 hours',
        elevationGain: 800,
        createdAt: now,
      ),

      
      Hike(
        name: 'Eiger Trail',
        location: 'Grindelwald, Switzerland',
        date: DateTime(2026, 6, 10),
        parkingAvailable: true,
        length: 6.0,
        difficulty: 'Moderate',
        description:
            'Walk at the foot of the famous Eiger North Face with spectacular views of the Jungfrau region.',
        estimatedDuration: '3 hours',
        elevationGain: 300,
        createdAt: now,
      ),

      Hike(
        name: 'Matterhorn Base Camp',
        location: 'Zermatt, Switzerland',
        date: DateTime(2026, 7, 5),
        parkingAvailable: false,
        length: 10.0,
        difficulty: 'Hard',
        description:
            'Trek to the base of the iconic Matterhorn peak. Challenging but incredibly rewarding with stunning alpine scenery.',
        estimatedDuration: '6-7 hours',
        elevationGain: 900,
        createdAt: now,
      ),

      
      Hike(
        name: 'Half Dome',
        location: 'Yosemite, California, USA',
        date: DateTime(2026, 5, 15),
        parkingAvailable: true,
        length: 22.5,
        difficulty: 'Expert',
        description:
            'Iconic granite dome requiring cables for the final ascent. Permit required. One of Yosemite\'s most famous hikes.',
        estimatedDuration: '10-14 hours',
        elevationGain: 1463,
        createdAt: now,
      ),

      Hike(
        name: 'Bright Angel Trail',
        location: 'Grand Canyon, Arizona, USA',
        date: DateTime(2025, 11, 5),
        parkingAvailable: true,
        length: 24.0,
        difficulty: 'Hard',
        description:
            'Descend into the Grand Canyon on this well-maintained trail with stunning views at every turn.',
        estimatedDuration: '2 days',
        elevationGain: 1340,
        createdAt: now,
      ),

      Hike(
        name: 'Angels Landing',
        location: 'Zion, Utah, USA',
        date: DateTime(2026, 4, 20),
        parkingAvailable: true,
        length: 8.7,
        difficulty: 'Expert',
        description:
            'Thrilling hike with chain-assisted climb and sheer drop-offs. Not for those afraid of heights!',
        estimatedDuration: '4-5 hours',
        elevationGain: 453,
        createdAt: now,
      ),

      
      Hike(
        name: 'Inca Trail to Machu Picchu',
        location: 'Cusco, Peru',
        date: DateTime(2026, 5, 1),
        parkingAvailable: false,
        length: 43.0,
        difficulty: 'Hard',
        description:
            'Ancient Inca pathway to the legendary Machu Picchu. Book months in advance as permits are limited.',
        estimatedDuration: '4 days',
        elevationGain: 1200,
        createdAt: now,
      ),

      Hike(
        name: 'Rainbow Mountain',
        location: 'Cusco, Peru',
        date: DateTime(2026, 4, 25),
        parkingAvailable: true,
        length: 11.0,
        difficulty: 'Hard',
        description:
            'Trek to the colorful striped mountain at 5,200 meters altitude. Stunning natural geological formation.',
        estimatedDuration: '6-7 hours',
        elevationGain: 600,
        createdAt: now,
      ),

      
      Hike(
        name: 'Ben Nevis',
        location: 'Fort William, Scotland',
        date: DateTime(2026, 6, 15),
        parkingAvailable: true,
        length: 17.0,
        difficulty: 'Hard',
        description:
            'Highest mountain in the British Isles. Mountain track starts from sea level to 1,345 meters.',
        estimatedDuration: '7-9 hours',
        elevationGain: 1345,
        createdAt: now,
      ),

      Hike(
        name: 'West Highland Way',
        location: 'Scottish Highlands, Scotland',
        date: DateTime(2026, 7, 1),
        parkingAvailable: true,
        length: 154.0,
        difficulty: 'Moderate',
        description:
            'Scotland\'s most popular long-distance trail from Milngavie to Fort William. Beautiful lochs and mountains.',
        estimatedDuration: '7-8 days',
        elevationGain: 4400,
        createdAt: now,
      ),
    ];
  }
}
