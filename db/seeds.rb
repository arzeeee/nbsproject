# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

projects = [
  {
    name: "Restorasi Mangrove Pesisir Kalimantan",
    country: "Indonesia",
    organization: "Yayasan Konservasi Alam Nusantara",
    status: "Active",
    description: "Program restorasi mangrove di pesisir Kalimantan Timur untuk mengurangi emisi karbon dan melindungi keanekaragaman hayati pesisir.",
    project_type: "Mangrove Restoration",
    methodology: "VCS REDD+",
    project_lead: "Dr. Siti Rahayu",
    stage: "Implementation",
    area_of_interest: "Kutai Kartanegara, Kalimantan Timur",
    area_size: 12500.0,
    partners: "KLHK; WWF Indonesia; UNDP",
    climate_impact: "450.000 tCO2e selama 30 tahun periode kredit",
    community_impact: "12.000 rumah tangga pesisir dengan keterlibatan masyarakat adat",
    biodiversity_impact: "Pesut Mahakam; Bekantan; Buaya Muara; Elang Bondol",
    lonlat: "POINT(116.8312 -0.5022)"
  },
  {
    name: "Agroforestri Berbasis Masyarakat Sumatra",
    country: "Indonesia",
    organization: "Burung Indonesia",
    status: "Active",
    description: "Pengembangan sistem agroforestri multistrata di lahan masyarakat Sumatra Selatan sebagai alternatif konversi lahan gambut.",
    project_type: "Agroforestry",
    methodology: "Gold Standard IFM",
    project_lead: "Bambang Supriyadi",
    stage: "Monitoring",
    area_of_interest: "Ogan Ilir, Sumatra Selatan",
    area_size: 5800.0,
    partners: "CIFOR; Pemkab Ogan Ilir",
    climate_impact: "180.000 tCO2e selama 20 tahun periode kredit",
    community_impact: "3.500 keluarga petani dengan program peningkatan pendapatan",
    biodiversity_impact: "Harimau Sumatra; Orangutan Sumatra; Tapir Malaya",
    lonlat: "POINT(104.7458 -3.3194)"
  },
  {
    name: "Peninsular Lowland Forest Conservation",
    country: "Malaysia",
    organization: "Malaysian Nature Society",
    status: "Active",
    description: "Conservation and sustainable management of lowland dipterocarp forest corridors in Peninsular Malaysia to maintain wildlife connectivity.",
    project_type: "REDD+",
    methodology: "VCS VM0015",
    project_lead: "Dr. Ahmad Fairus",
    stage: "Implementation",
    area_of_interest: "Pahang, Peninsular Malaysia",
    area_size: 21000.0,
    partners: "Jabatan Perhutanan Semenanjung; WWF Malaysia; HSBC",
    climate_impact: "870.000 tCO2e over 30-year crediting period",
    community_impact: "8.200 households in Orang Asli communities",
    biodiversity_impact: "Malayan Tiger; Asian Elephant; Malayan Tapir; Sunda Pangolin",
    lonlat: "POINT(102.9337 3.8126)"
  },
  {
    name: "Sarawak Peatland Rewetting Initiative",
    country: "Malaysia",
    organization: "Sarawak Forestry Corporation",
    status: "Active",
    description: "Rewetting and rehabilitation of degraded peatlands in Sarawak to prevent fire risk and restore carbon sink function.",
    project_type: "Peatland Rewetting",
    methodology: "VM0036 REDD+",
    project_lead: "James Masing Jr.",
    stage: "Design",
    area_of_interest: "Sibu Division, Sarawak",
    area_size: 38000.0,
    partners: "Wetlands International; Global Green Growth Institute",
    climate_impact: "1.200.000 tCO2e over 30-year crediting period",
    community_impact: "5.600 households dependent on peatland ecosystem services",
    biodiversity_impact: "Proboscis Monkey; Flat-headed Cat; Storm's Stork",
    lonlat: "POINT(111.8294 2.1896)"
  },
  {
    name: "Sabah Mangrove Blue Carbon Project",
    country: "Malaysia",
    organization: "Sabah Forestry Department",
    status: "Completed",
    description: "Blue carbon crediting project through protection and restoration of mangrove ecosystems along the eastern coast of Sabah.",
    project_type: "Blue Carbon",
    methodology: "VCS VM0033",
    project_lead: "Rosnah Abdullah",
    stage: "Verification",
    area_of_interest: "Semporna, Sabah",
    area_size: 9400.0,
    partners: "The Nature Conservancy; Sutera Harbour; GEF",
    climate_impact: "320.000 tCO2e over 20-year crediting period",
    community_impact: "2.100 fishing households with livelihood co-benefits",
    biodiversity_impact: "Dugong; Green Sea Turtle; Irrawaddy Dolphin; Saltwater Crocodile",
    lonlat: "POINT(118.6119 4.4732)"
  },
  {
    name: "Doi Inthanon Reforestation Corridor",
    country: "Thailand",
    organization: "Royal Forest Department Thailand",
    status: "Active",
    description: "Reforestation and natural regeneration project in northern Thailand linking fragmented montane forest patches to restore biodiversity corridors.",
    project_type: "Reforestation",
    methodology: "Gold Standard ARR",
    project_lead: "Nattaporn Charoenwong",
    stage: "Implementation",
    area_of_interest: "Chiang Mai Province, Northern Thailand",
    area_size: 7200.0,
    partners: "IUCN; Chiang Mai University; USAID",
    climate_impact: "215.000 tCO2e over 25-year crediting period",
    community_impact: "4.800 highland community households with watershed service benefits",
    biodiversity_impact: "Indochinese Leopard; Asiatic Black Bear; Red Junglefowl; Eld's Deer",
    lonlat: "POINT(98.4869 18.5883)"
  }
]

projects.each do |attrs|
  Project.find_or_create_by!(name: attrs[:name]) do |p|
    p.assign_attributes(attrs)
  end
end

puts "Seeded #{Project.count} projects."
