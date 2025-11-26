// lib/data/crop_guidance_data.dart

final List<Map<String, String>> cropList = [
  {'name': 'Tomato', 'soil': 'Loamy', 'season': 'Summer', 'type': 'Short-Term'},
  {'name': 'Potato', 'soil': 'Clay', 'season': 'Winter', 'type': 'Short-Term'},
  {'name': 'Wheat', 'soil': 'Sandy', 'season': 'Winter', 'type': 'Long-Term'},
  {'name': 'Rice', 'soil': 'Clay', 'season': 'Rainy', 'type': 'Long-Term'},
  {'name': 'Maize', 'soil': 'Loamy', 'season': 'Summer', 'type': 'Short-Term'},
  {'name': 'Sugarcane', 'soil': 'Clay', 'season': 'Rainy', 'type': 'Long-Term'},
  {'name': 'Cotton', 'soil': 'Black Soil', 'season': 'Summer', 'type': 'Long-Term'},
  {'name': 'Brinjal', 'soil': 'Loamy', 'season': 'Rainy', 'type': 'Short-Term'},
  {'name': 'Carrot', 'soil': 'Sandy', 'season': 'Winter', 'type': 'Short-Term'},
  {'name': 'Groundnut', 'soil': 'Red Soil', 'season': 'Summer', 'type': 'Short-Term'},
  {'name': 'Chilli', 'soil': 'Loamy', 'season': 'Summer', 'type': 'Short-Term'},
  {'name': 'Onion', 'soil': 'Sandy', 'season': 'Winter', 'type': 'Short-Term'},
  {'name': 'Sunflower', 'soil': 'Loamy', 'season': 'Summer', 'type': 'Short-Term'},
  {'name': 'Turmeric', 'soil': 'Clay', 'season': 'Rainy', 'type': 'Long-Term'},
  {'name': 'Garlic', 'soil': 'Sandy', 'season': 'Winter', 'type': 'Short-Term'},
  {'name': 'Bajra', 'soil': 'Sandy', 'season': 'Summer', 'type': 'Short-Term'},
  {'name': 'Mustard', 'soil': 'Clay', 'season': 'Winter', 'type': 'Short-Term'},
  {'name': 'Soybean', 'soil': 'Black Soil', 'season': 'Rainy', 'type': 'Short-Term'},
  {'name': 'Cabbage', 'soil': 'Loamy', 'season': 'Winter', 'type': 'Short-Term'},
  {'name': 'Peas', 'soil': 'Clay', 'season': 'Winter', 'type': 'Short-Term'},
];

final Map<String, List<Map<String, dynamic>>> cropGuidanceSteps = {
  'Tomato': [
    {
      'step': 'Land Preparation: Plough soil 2–3 times to fine tilth. Add 20 tons/ha of well-rotted farmyard manure.',
      'duration': 6,
    },
    {
      'step': 'Nursery Management: Sow seeds in raised beds and cover with mulch. Water regularly.',
      'duration': 48,
    },
    {
      'step': 'Transplantation: After 25–30 days, transplant healthy seedlings with 45x60 cm spacing.',
      'duration': 4,
    },
    {
      'step': 'Irrigation: Irrigate every 6–8 days. Use drip irrigation for efficiency.',
      'duration': 1,
    },
    {
      'step': 'Fertilization: Apply NPK at 100:60:40 kg/ha in split doses. Add micronutrients if required.',
      'duration': 3,
    },
    {
      'step': 'Pest & Disease Control: Use neem oil or pesticides for fruit borer, whiteflies.',
      'duration': 2,
    },
    {
      'step': 'Harvesting: Harvest when fruits turn red and firm. First harvest begins 60–75 days after transplanting.',
      'duration': 8,
    },
  ],
  'Potato': [
    {
      'step': 'Soil Preparation: Plough deeply and add FYM (15–20 tons/ha).',
      'duration': 6,
    },
    {
      'step': 'Planting: Use disease-free tubers and plant at 60x20 cm spacing.',
      'duration': 12,
    },
    {
      'step': 'Irrigation: First watering after 3–5 days, then every 10–12 days.',
      'duration': 2,
    },
    {
      'step': 'Fertilization: Apply NPK (120:100:100 kg/ha), add potassium in sandy soil.',
      'duration': 3,
    },
    {
      'step': 'Earthing Up: Done at 30 and 45 days after planting.',
      'duration': 4,
    },
    {
      'step': 'Pest Control: Spray for aphids, cutworms.',
      'duration': 2,
    },
    {
      'step': 'Harvesting: Done at 90–100 days when leaves yellow and dry.',
      'duration': 8,
    },
  ],

  'Wheat': [
    {
      'step': 'Field Preparation: Plough 2–3 times, level the land and apply 10–12 tons/ha FYM.',
      'duration': 5
    },
    {
      'step': 'Seed Selection & Sowing: Use certified seeds. Sow using seed drill with spacing of 20–22 cm.',
      'duration': 4
    },
    {
      'step': 'Irrigation: First watering 21 days after sowing, then at critical stages (crown root, booting, flowering).',
      'duration': 1
    },
    {
      'step': 'Fertilizer Application: Apply NPK 120:60:40 kg/ha – split between sowing and tillering.',
      'duration': 3
    },
    {
      'step': 'Weed Management: Apply pre-emergent herbicide within 3 days and hand weeding at 25–30 days.',
      'duration': 2
    },
    {
      'step': 'Pest/Disease Management: Monitor for rust, smut. Spray fungicides or neem-based solution.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Harvest when grains are hard and moisture <20%, around 110–120 days after sowing.',
      'duration': 6
    },
  ],

  'Rice': [
    {
      'step': 'Land Preparation: Plough and puddle the field 2–3 times. Level the field and apply FYM (5–10 tons/ha).',
      'duration': 5
    },
    {
      'step': 'Nursery Preparation: Sow pre-soaked seeds in raised beds or trays. Maintain moisture regularly.',
      'duration': 3
    },
    {
      'step': 'Transplanting: After 20–25 days, transplant healthy seedlings with 2–3 seedlings per hill at 20x15 cm spacing.',
      'duration': 4
    },
    {
      'step': 'Fertilizer Management: Apply basal dose of NPK (100:50:50 kg/ha). Split top dressing of nitrogen.',
      'duration': 3
    },
    {
      'step': 'Irrigation: Maintain 2–5 cm water level in field till flowering. Drain before harvest.',
      'duration': 1
    },
    {
      'step': 'Weed Control: Manual weeding 2 times or use herbicide after 20 days of transplanting.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Management: Monitor for leaf folder, stem borer, blast. Spray pesticides/fungicides as needed.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Harvest when grains turn golden yellow and moisture is ~20%.',
      'duration': 6
    },
  ],

  'Maize': [
    {
      'step': 'Land Preparation: Plough the land 2–3 times. Level and remove weeds before sowing.',
      'duration': 3
    },
    {
      'step': 'Seed Selection & Sowing: Use certified seeds. Sow at 60x20 cm spacing, 2–3 cm depth.',
      'duration': 2
    },
    {
      'step': 'Fertilizer Application: Apply 120:60:40 kg/ha (NPK). Split nitrogen in 2–3 doses.',
      'duration': 3
    },
    {
      'step': 'Irrigation: Provide irrigation at knee height, tasseling, and grain filling stages.',
      'duration': 1
    },
    {
      'step': 'Weeding: First weeding after 15–20 days, second weeding after 35–40 days.',
      'duration': 2
    },
    {
      'step': 'Pest Control: Watch for stem borer, aphids. Apply recommended insecticides.',
      'duration': 2
    },
    {
      'step': 'Disease Control: Look for leaf blight, rust. Apply fungicides if needed.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Harvest when husks turn brown and grains are hard.',
      'duration': 5
    },
  ],

  'Sugarcane': [
    {
      'step': 'Land Preparation: Deep ploughing and leveling. Add 25–30 tons of FYM/ha.',
      'duration': 4
    },
    {
      'step': 'Setts Planting: Use 3-budded setts. Plant at 90–120 cm spacing in furrows.',
      'duration': 3
    },
    {
      'step': 'Irrigation: First irrigation after planting. Then every 10–15 days as required.',
      'duration': 1
    },
    {
      'step': 'Earthing Up: First earthing up at 45 days, second at 90 days after planting.',
      'duration': 2
    },
    {
      'step': 'Fertilizer Management: Apply 150:60:60 kg/ha (NPK) in split doses.',
      'duration': 3
    },
    {
      'step': 'Weed Control: Regular weeding or pre/post-emergent herbicides.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Control early shoot borer, red rot, and smut using appropriate pesticides/fungicides.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Harvest after 10–12 months when cane matures (brix value high).',
      'duration': 6
    },
  ],

  'Cotton': [
    {
      'step': 'Land Preparation: Deep ploughing and fine tilth using harrow and cultivator.',
      'duration': 3
    },
    {
      'step': 'Seed Treatment: Use fungicide and insecticide treated seeds to prevent early disease.',
      'duration': 1
    },
    {
      'step': 'Sowing: Use row spacing of 75 cm and plant spacing of 30 cm. Use BT hybrid seeds.',
      'duration': 2
    },
    {
      'step': 'Irrigation: Initial light irrigation. Irrigate every 15–20 days depending on moisture.',
      'duration': 2
    },
    {
      'step': 'Fertilizer Application: Apply 100:50:50 kg/ha NPK in 2–3 splits.',
      'duration': 2
    },
    {
      'step': 'Weed Management: Intercultivation at 20, 40, and 60 days after sowing.',
      'duration': 3
    },
    {
      'step': 'Pest & Disease Control: Control bollworms and sucking pests regularly.',
      'duration': 4
    },
    {
      'step': 'Harvesting: Pick opened bolls in multiple rounds starting 5 months after sowing.',
      'duration': 10
    },
  ],
  'Brinjal': [
    {
      'step': 'Nursery Preparation: Raise nursery for 30–35 days before transplanting.',
      'duration': 30
    },
    {
      'step': 'Land Preparation: Plough 2–3 times, apply FYM 20 tons/ha and level field.',
      'duration': 3
    },
    {
      'step': 'Transplanting: Transplant healthy seedlings at 60x60 cm spacing.',
      'duration': 1
    },
    {
      'step': 'Irrigation: Water immediately after transplanting, then every 7–10 days.',
      'duration': 2
    },
    {
      'step': 'Fertilizer Management: Apply 100:50:50 kg/ha NPK in 3 split doses.',
      'duration': 2
    },
    {
      'step': 'Weed Management: Manual weeding or herbicide application every 20 days.',
      'duration': 3
    },
    {
      'step': 'Pest & Disease Control: Spray neem-based pesticide for fruit borer, aphids.',
      'duration': 3
    },
    {
      'step': 'Harvesting: Start harvesting after 60–70 days. Pick fruits when shiny and firm.',
      'duration': 5
    },
  ],
  'Carrot': [
    {
      'step': 'Land Preparation: Fine tilth with 3–4 ploughings and FYM 15–20 tons/ha.',
      'duration': 3
    },
    {
      'step': 'Sowing: Direct sowing at 30x5 cm spacing using quality seeds.',
      'duration': 1
    },
    {
      'step': 'Thinning: Remove excess seedlings 15 days after germination.',
      'duration': 1
    },
    {
      'step': 'Irrigation: Light irrigation every 7–10 days depending on soil type.',
      'duration': 2
    },
    {
      'step': 'Fertilizer Application: Apply 80:40:40 kg/ha NPK in split doses.',
      'duration': 2
    },
    {
      'step': 'Weed Control: Hand weeding or shallow hoeing every 2–3 weeks.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Control aphids, leaf spot, and root rot.',
      'duration': 3
    },
    {
      'step': 'Harvesting: Ready in 90–110 days. Uproot when roots are uniform and smooth.',
      'duration': 4
    },
  ],
  'Chilli': [
    {
      'step': 'Land Preparation: Plough soil 2–3 times and apply well-rotted FYM (20–25 tons/ha).',
      'duration': 3
    },
    {
      'step': 'Seed Sowing: Sow seeds in nursery beds. Transplant after 30–35 days.',
      'duration': 5
    },
    {
      'step': 'Transplanting: Transplant seedlings at 60 x 45 cm spacing in the field.',
      'duration': 2
    },
    {
      'step': 'Irrigation: Light irrigation after transplanting; then every 7–10 days.',
      'duration': 1
    },
    {
      'step': 'Fertilizer Application: Apply 75:40:40 kg/ha NPK in 3 splits.',
      'duration': 3
    },
    {
      'step': 'Weed Control: Manual weeding or mulching to control weeds.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Monitor for fruit borer, thrips, and damping off; spray recommended insecticides.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Start harvesting 60–70 days after transplanting, pick mature red chilies.',
      'duration': 5
    },
  ],

  'Onion': [
    {
      'step': 'Land Preparation: Fine tilth with FYM (20 tons/ha); level soil.',
      'duration': 3
    },
    {
      'step': 'Nursery Preparation: Sow seeds in raised nursery beds.',
      'duration': 4
    },
    {
      'step': 'Transplanting: After 6 weeks, transplant seedlings to main field at 15 x 10 cm spacing.',
      'duration': 2
    },
    {
      'step': 'Irrigation: Light irrigation after transplanting, then every 7–10 days.',
      'duration': 1
    },
    {
      'step': 'Fertilization: Apply 60:40:40 NPK kg/ha; split dose.',
      'duration': 3
    },
    {
      'step': 'Weeding: Manual weeding at 20 and 40 days after transplanting.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Protect from thrips and purple blotch with proper sprays.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Harvest when neck falls over and bulbs mature (approx. 100–120 days).',
      'duration': 6
    },
  ],

  'Sunflower': [
    {
      'step': 'Land Preparation: Fine tilth with 2–3 ploughings and FYM (10–15 tons/ha).',
      'duration': 2
    },
    {
      'step': 'Sowing: Sow seeds at 60 x 30 cm spacing.',
      'duration': 1
    },
    {
      'step': 'Irrigation: Maintain moisture during critical stages – branching, flowering, seed filling.',
      'duration': 1
    },
    {
      'step': 'Fertilizer Application: Apply 60:60:40 NPK kg/ha in 2 splits.',
      'duration': 2
    },
    {
      'step': 'Weed Control: Manual weeding at 20 and 40 days or herbicide use.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Management: Spray for leafhoppers, capitulum borer, and leaf spots.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Harvest when back of head turns yellow and seeds are black/white striped.',
      'duration': 3
    },
  ],

  'Turmeric': [
    {
      'step': 'Land Preparation: Plough 2–3 times, apply FYM (20–25 tons/ha). Create ridges and furrows.',
      'duration': 4
    },
    {
      'step': 'Planting Rhizomes: Place seed rhizomes in furrows at 20–25 cm spacing.',
      'duration': 3
    },
    {
      'step': 'Irrigation: Water immediately after planting, then once in 7–10 days.',
      'duration': 1
    },
    {
      'step': 'Fertilizer Application: Apply 100:50:50 NPK kg/ha in 3 splits.',
      'duration': 3
    },
    {
      'step': 'Weed Management: Regular hand weeding or pre-emergent herbicide spray.',
      'duration': 2
    },
    {
      'step': 'Mulching: Apply green leaves or straw after planting and weeding.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Protect from rhizome rot, shoot borer with fungicides/pesticides.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Uproot plants 7–9 months after planting when leaves turn yellow.',
      'duration': 6
    },
  ],

  'Garlic': [
    {
      'step': 'Land Preparation: Fine tilth. Apply 20-25 tons of FYM/ha.',
      'duration': 3
    },
    {
      'step': 'Clove Selection & Planting: Use healthy, medium-sized cloves. Plant 15 cm apart.',
      'duration': 2
    },
    {
      'step': 'Irrigation: First irrigation after sowing. Then at 10-15 day intervals.',
      'duration': 1
    },
    {
      'step': 'Fertilizer Application: Apply 60:50:50 kg NPK/ha. Split nitrogen dose.',
      'duration': 2
    },
    {
      'step': 'Weed Management: Manual weeding or pre-emergent herbicide use.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Control thrips and fungal rot with suitable sprays.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Harvest after 4-5 months when tops dry and bulbs mature.',
      'duration': 5
    },
  ],

  'Bajra': [
    {
      'step': 'Land Preparation: Deep ploughing and leveling. Apply FYM 10-15 tons/ha.',
      'duration': 3
    },
    {
      'step': 'Sowing: Use 4-5 kg seed/ha. Spacing 45x15 cm.',
      'duration': 1
    },
    {
      'step': 'Irrigation: Requires less water. Provide 2-3 irrigations during dry spells.',
      'duration': 1
    },
    {
      'step': 'Fertilizer Application: Apply 60:40:20 kg NPK/ha. 50% N as basal, rest later.',
      'duration': 2
    },
    {
      'step': 'Weed Control: 1-2 hoeings or herbicide at 20-25 DAS.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Shoot fly, rust, smut — treat with seed treatment & sprays.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Harvest in 85-90 days when grains harden and turn golden.',
      'duration': 3
    },
  ],

  'Mustard': [
    {
      'step': 'Land Preparation: Fine tilth with 2-3 ploughings. Apply 15-20 tons FYM/ha.',
      'duration': 3
    },
    {
      'step': 'Seed Sowing: Use 4-6 kg seed/ha. Line sowing at 30 cm row spacing.',
      'duration': 1
    },
    {
      'step': 'Irrigation: First irrigation at 20-25 DAS, then as needed (usually 3 irrigations).',
      'duration': 1
    },
    {
      'step': 'Fertilizer Application: Apply 80:40:30 kg NPK/ha. Half N as basal, half later.',
      'duration': 2
    },
    {
      'step': 'Weed Management: One hand weeding or herbicide after 20 DAS.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Aphids, white rust — control with systemic insecticides.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Ready in 110–130 days. Harvest when pods turn yellow.',
      'duration': 4
    },
  ],

  'Soybean': [
    {
      'step': 'Land Preparation: 2-3 ploughings followed by planking to get fine tilth.',
      'duration': 3
    },
    {
      'step': 'Seed Selection and Treatment: Use certified seeds and treat with fungicide + rhizobium culture.',
      'duration': 2
    },
    {
      'step': 'Sowing: Done with seed drill maintaining 30-45 cm row spacing.',
      'duration': 2
    },
    {
      'step': 'Irrigation: Requires light irrigation at flowering and pod development stages.',
      'duration': 1
    },
    {
      'step': 'Weed Control: Two weedings at 20 and 40 days after sowing.',
      'duration': 2
    },
    {
      'step': 'Fertilizer Application: Apply 20:60:40 NPK kg/ha at sowing.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Spray appropriate pesticides for stem fly and girdle beetle.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Done when 85-90% pods turn brown and leaves fall.',
      'duration': 3
    },
  ],

  'Cabbage': [
    {
      'step': 'Land Preparation: Plough and prepare the field with organic manure.',
      'duration': 3
    },
    {
      'step': 'Seedling Preparation: Sow seeds in nursery beds and transplant at 4-5 leaf stage.',
      'duration': 20
    },
    {
      'step': 'Transplanting: Done at 45 cm × 45 cm spacing.',
      'duration': 1
    },
    {
      'step': 'Irrigation: Irrigate immediately after transplanting and then at weekly intervals.',
      'duration': 1
    },
    {
      'step': 'Fertilizer Application: Apply 100:80:60 NPK kg/ha in 2-3 split doses.',
      'duration': 3
    },
    {
      'step': 'Weed Control: Regular weeding needed every 15 days.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Spray suitable pesticides for aphids and caterpillars.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Done when the head becomes firm and reaches market size.',
      'duration': 4
    },
  ],

  'Beans': [
    {
      'step': 'Land Preparation: Well-tilled soil with good drainage.',
      'duration': 2
    },
    {
      'step': 'Seed Sowing: Sow seeds directly in rows with 30–45 cm spacing.',
      'duration': 2
    },
    {
      'step': 'Support: Provide stakes or trellis for climbing varieties.',
      'duration': 2
    },
    {
      'step': 'Irrigation: Provide regular irrigation, especially during flowering and pod formation.',
      'duration': 1
    },
    {
      'step': 'Fertilizer Management: Use 20:50:30 NPK kg/ha with organic compost.',
      'duration': 2
    },
    {
      'step': 'Weed Control: Manual weeding at 2–3 week intervals.',
      'duration': 2
    },
    {
      'step': 'Pest & Disease Control: Control aphids, bean beetles using suitable insecticides.',
      'duration': 2
    },
    {
      'step': 'Harvesting: Pick pods when tender and before seeds harden.',
      'duration': 3
    },
  ],

};


final List<String> commonReasons = [
  'Lack of irrigation water',
  'Insect or pest infestation',
  'Fertilizer not available',
  'Heavy rainfall',
  'Weed overgrowth',
  'Lack of labor for farm work',
  'Electricity cut (for pump)',
  'Required tool/machine unavailable',
  'Seed not available or expired',
  'Soil too dry for work',
  'Excess water in the field',
  'Pesticide not available',
  'Sprayer damaged or leaking',
  'Delay in tractor service',
  'Wrong seed variety received',
  'Agri input shop closed',
  'Nutrient deficiency signs observed',
  'Unexpected crop disease symptoms',
  'Poor soil condition after plough',
  'Time conflict with other crop',
  'Bird or animal attack (like wild boars)',
  'Field not fully prepared',
  'Water pump malfunctioning',
  'Crop already stressed due to previous delay',
  'Lack of organic compost',
  'Soil test report not yet received',
  'Drip irrigation not functioning',
  'Mulch material not available',
  'Support structures (stakes) unavailable',
  'Local transport unavailable for agri input',
];

final Map<String, String> reasonSolutions = {
  'Lack of irrigation water': 'Check alternate sources like borewell or nearby tanks. Use drip/sprinkler if available.',
  'Insect or pest infestation': 'Apply recommended pesticide or neem-based solution. Refer to pest chart.',
  'Fertilizer not available': 'Use compost or bio-fertilizer temporarily. Visit nearby agri center.',
  'Heavy rainfall': 'Drain excess water from field using channels or bunds.',
  'Weed overgrowth': 'Apply weedicides or do manual weeding early morning.',
  'Lack of labor for farm work': 'Hire shared labor from village pool or SHG groups.',
  'Electricity cut (for pump)': 'Reschedule irrigation early morning or evening. Use diesel pump if urgent.',
  'Required tool/machine unavailable': 'Borrow from neighbor or contact equipment hiring center.',
  'Seed not available or expired': 'Purchase certified seeds from agri store or cooperative.',
  'Soil too dry for work': 'Pre-irrigate lightly and allow moisture before operation.',
  'Excess water in the field': 'Allow natural drying and avoid further irrigation.',
  'Pesticide not available': 'Use herbal alternative temporarily and restock recommended spray.',
  'Sprayer damaged or leaking': 'Fix nozzle or borrow sprayer to avoid delay.',
  'Delay in tractor service': 'Book in advance and use bullock plough temporarily if possible.',
  'Wrong seed variety received': 'Exchange immediately or check if alternate use possible.',
  'Agri input shop closed': 'Visit early morning next day or try nearby town’s outlet.',
  'Nutrient deficiency signs observed': 'Apply foliar micronutrients after identifying specific deficiency.',
  'Unexpected crop disease symptoms': 'Isolate affected plants and consult agri expert immediately.',
  'Poor soil condition after plough': 'Add compost or sand to adjust texture before next step.',
  'Time conflict with other crop': 'Prioritize short-duration task or involve additional help.',
  'Bird or animal attack (like wild boars)': 'Use fencing or sound/visual deterrents immediately.',
  'Field not fully prepared': 'Complete bunding/leveling before continuing sowing.',
  'Water pump malfunctioning': 'Check fuse, motor connections, or call mechanic.',
  'Crop already stressed due to previous delay': 'Apply growth promoter or schedule light irrigation.',
  'Lack of organic compost': 'Use green manure or prepare vermicompost urgently.',
  'Soil test report not yet received': 'Proceed with recommended general dose for now.',
  'Drip irrigation not functioning': 'Clean filters, check pressure, or call technician.',
  'Mulch material not available': 'Use dried weeds, banana leaves, or polythene sheets.',
  'Support structures (stakes) unavailable': 'Use bamboo sticks or rope-based trellis temporarily.',
  'Local transport unavailable for agri input': 'Coordinate with neighbor or SHG vehicle for urgent needs.',
};
