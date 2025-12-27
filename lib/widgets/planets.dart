import 'package:space/utilities/image_path.dart';
import 'package:space/utilities/model_path.dart';

class Planets {
  final String name;
  final String model;
  final String title;
  final String about;
  final String distance_from_sun;

  final String lenth_of_day;
  final String orbita_period;
  final String radius;
  final String mass;
  final String gravity;
  final String surface_area;
  final String image;

  Planets({
      required this.model,
      required this.title,
      required this.about,
    required this.distance_from_sun,
    required this.lenth_of_day,
    required this.orbita_period,
    required this.radius,
    required this.mass,
    required this.gravity,
    required this.surface_area,
    required this.image,
    required this.name,
  });
}

List<Planets> planets = [

  Planets(
    name: "Sun",
    image: ImagePath.sun,
    model: AppModels.sun,
    title: "The Sun: Our Solar System's Star",
    about:
    "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy.",
    distance_from_sun: "0",
    lenth_of_day: "0",
    orbita_period: "0",
    radius: "695700",
    mass: "1.989 × 10³⁰",
    gravity: "274",
    surface_area: "6.09 × 10¹²",
  ),

  Planets(
    name: "Mercury",
    image: ImagePath.mercury,
    model: AppModels.mercury,
    title: "Mercury: The Closest Planet",
    about:
    "Mercury is the closest planet to the Sun and experiences extreme temperature changes due to its thin atmosphere.",
    distance_from_sun: "57909227",
    lenth_of_day: "1407.6",
    orbita_period: "0.24",
    radius: "2439.7",
    mass: "3.301 × 10²³",
    gravity: "3.7",
    surface_area: "7.48 × 10⁷",
  ),

  Planets(
    name: "Venus",
    image: ImagePath.venus,
    model: AppModels.venus,
    title: "Venus: Earth's Toxic Twin",
    about:
    "Venus has a thick carbon dioxide atmosphere causing a runaway greenhouse effect, making it the hottest planet.",
    distance_from_sun: "108209072",
    lenth_of_day: "5832.2",
    orbita_period: "0.62",
    radius: "6051.8",
    mass: "4.867 × 10²⁴",
    gravity: "8.87",
    surface_area: "4.60 × 10⁸",
  ),

  Planets(
    name: "Earth",
    image: ImagePath.earth,
    model: AppModels.earth,
    title: "Earth: Our Blue Marble",
    about:
    "Earth is the only known planet to support life, thanks to liquid water, a breathable atmosphere, and a magnetic field.",
    distance_from_sun: "149598026",
    lenth_of_day: "23.93",
    orbita_period:" 1",
    radius: "6371",
    mass: "5.972 × 10²⁴",
    gravity: "9.81",
    surface_area: "5.10 × 10⁸",
  ),

  Planets(
    name: "Mars",
    image: ImagePath.mars,
    model: AppModels.mars,
    title: "Mars: The Red Planet",
    about:
    "Mars is a cold, rocky planet with signs of ancient water flows and is a major exploration target.",
    distance_from_sun: "227943824",
    lenth_of_day: "24.62",
    orbita_period: "1.88",
    radius: "3389.5",
    mass: "6.39 × 10²³",
    gravity: "3.71",
    surface_area: "1.45 × 10⁸",
  ),

  Planets(
    name: "Jupiter",
    image: ImagePath.jupiter,
    model: AppModels.jupiter,
    title: "Jupiter: The Gas Giant",
    about:
    "Jupiter is the largest planet in our solar system and is famous for its Great Red Spot.",
    distance_from_sun: "778547669",
    lenth_of_day:" 9.92",
    orbita_period: "11.86",
    radius:" 69911",
    mass: "1.898 × 10²⁷",
    gravity: "24.79",
    surface_area: "6.21 × 10¹⁵",
  ),

  Planets(
    name: "Saturn",
    image: ImagePath.saturn,
    model: AppModels.saturn,
    title: "Saturn: The Ringed Planet",
    about:
    "Saturn is known for its beautiful rings and moon Titan, which has liquid lakes.",
    distance_from_sun: "1426666422",
    lenth_of_day: "10.66",
    orbita_period: "29.46",
    radius: "58232",
    mass: "5.683 × 10²⁶",
    gravity: "10.44",
    surface_area: "4.27 × 10¹⁵",
  ),

  Planets(
    name: "Uranus",
    image: ImagePath.uranus,
    model: AppModels.uranus,
    title: "Uranus: The Tilted Planet",
    about:
    "Uranus rotates on its side, leading to extreme seasons and a pale blue color.",
    distance_from_sun: "2870990000",
    lenth_of_day: "17.24",
    orbita_period: "84.01",
    radius: "25362",
    mass: "8.681 × 10²⁵",
    gravity: "8.69",
    surface_area: "8.1 × 10¹⁵",
  ),

  Planets(
    name: "Neptune",
    image: ImagePath.neptune,
    model: AppModels.neptune,
    title: "Neptune: The Distant World",
    about:
    "Neptune is the farthest planet from the Sun and is known for its deep blue color and strong winds.",
    distance_from_sun: "4498252900",
    lenth_of_day: "16.11",
    orbita_period: "164.8",
    radius: "24622",
    mass: "1.024 × 10²⁶",
    gravity: "11.15",
    surface_area: "7.65 × 10¹⁵",
  ),
];
  // Planets(image: ImagePath.jupiter, name: "Jupiter"),
  // Planets(image: ImagePath.mercury, name: "Mercury"),
  // Planets(image: ImagePath.neptune, name: "neptune"),
  // Planets(image: ImagePath.saturn, name: "Saturn"),
  // Planets(image: ImagePath.sun, name: "Sun"),
  // Planets(image: ImagePath.uranus, name: "Uranus"),
  // Planets(image: ImagePath.venus, name: "Venus"),

