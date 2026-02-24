class HealthUtils {
  static String friendlyTitle(String type) {
    switch (type) {
      case "STEPS":
        return "Steps";
      case "DISTANCE_WALKING_RUNNING":
        return "Walking/Running Distance";
      case "DISTANCE_CYCLING":
        return "Cycling Distance";
      case "ACTIVE_ENERGY_BURNED":
        return "Active Calories";
      case "BASAL_ENERGY_BURNED":
        return "Resting Calories";
      case "EXERCISE_TIME":
        return "Exercise Minutes";
      case "HEART_RATE":
        return "Heart Rate";
      case "RESTING_HEART_RATE":
        return "Resting Heart Rate";
      case "HEART_RATE_VARIABILITY_SDNN":
        return "HRV";
      case "BLOOD_PRESSURE_SYSTOLIC":
        return "Systolic BP";
      case "BLOOD_PRESSURE_DIASTOLIC":
        return "Diastolic BP";
      case "OXYGEN_SATURATION":
        return "Oxygen Saturation";
      case "RESPIRATORY_RATE":
        return "Respiratory Rate";
      case "BODY_MASS":
        return "Weight";
      case "HEIGHT":
        return "Height";
      case "BODY_FAT_PERCENTAGE":
        return "Body Fat";
      case "BMI":
        return "BMI";
      case "LEAN_BODY_MASS":
        return "Lean Mass";
      case "SLEEP_ASLEEP":
        return "Sleep Asleep";
      case "SLEEP_IN_BED":
        return "Sleep in Bed";
      case "SLEEP_AWAKE":
        return "Sleep Awake";
      case "DIETARY_ENERGY_CONSUMED":
        return "Calories Consumed";
      case "DIETARY_PROTEIN":
        return "Protein";
      case "DIETARY_CARBOHYDRATES":
        return "Carbs";
      case "DIETARY_FAT_TOTAL":
        return "Fat";
      case "DIETARY_SUGAR":
        return "Sugar";
      case "DIETARY_SODIUM":
        return "Sodium";
      case "DIETARY_FIBER":
        return "Fiber";
      case "BLOOD_GLUCOSE":
        return "Blood Glucose";
      case "MINDFULNESS":
        return "Mindfulness Minutes";
      case "MENSTRUATION_FLOW":
        return "Menstrual Flow";
      default:
        return type.replaceAll("_", " ").toLowerCase();
    }
  }

  static String friendlyUnit(String type) {
    switch (type) {
      case "STEPS":
        return "steps";
      case "DISTANCE_WALKING_RUNNING":
      case "DISTANCE_CYCLING":
        return "meters";
      case "ACTIVE_ENERGY_BURNED":
      case "BASAL_ENERGY_BURNED":
      case "DIETARY_ENERGY_CONSUMED":
        return "kcal";
      case "EXERCISE_TIME":
      case "MINDFULNESS":
        return "min";
      case "HEART_RATE":
      case "RESTING_HEART_RATE":
        return "bpm";
      case "BLOOD_PRESSURE_SYSTOLIC":
      case "BLOOD_PRESSURE_DIASTOLIC":
        return "mmHg";
      case "OXYGEN_SATURATION":
        return "%";
      case "RESPIRATORY_RATE":
        return "breaths/min";
      case "BODY_MASS":
        return "kg";
      case "HEIGHT":
        return "cm";
      case "BODY_FAT_PERCENTAGE":
        return "%";
      case "BMI":
        return "";
      case "LEAN_BODY_MASS":
        return "kg";
      case "SLEEP_ASLEEP":
      case "SLEEP_IN_BED":
      case "SLEEP_AWAKE":
        return "hrs";
      default:
        return "";
    }
  }
}
