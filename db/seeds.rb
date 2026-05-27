MaintenanceRecord.destroy_all
Equipment.destroy_all
Category.destroy_all

# Categories
computing   = Category.create!(name: "Computing")
optics      = Category.create!(name: "Optics")
networking  = Category.create!(name: "Networking")
electronics = Category.create!(name: "Electronics")

# Equipment (8 total)
eq1 = Equipment.create!(
  name: "Laptop",
  serial_number: "LAP-001",
  status: "available",
  category: computing
)

eq2 = Equipment.create!(
  name: "Desktop PC",
  serial_number: "DES-002",
  status: "maintenance",
  category: computing
)

eq3 = Equipment.create!(
  name: "Microscope",
  serial_number: "MIC-202",
  status: "maintenance",
  category: optics
)

eq4 = Equipment.create!(
  name: "Projector",
  serial_number: "PRO-003",
  status: "available",
  category: electronics
)

eq5 = Equipment.create!(
  name: "Router",
  serial_number: "ROU-004",
  status: "in_use",
  category: networking
)

eq6 = Equipment.create!(
  name: "Switch",
  serial_number: "SWI-005",
  status: "available",
  category: networking
)

eq7 = Equipment.create!(
  name: "Oscilloscope",
  serial_number: "OSC-006",
  status: "maintenance",
  category: electronics
)

eq8 = Equipment.create!(
  name: "Printer",
  serial_number: "PRI-007",
  status: "available",
  category: computing
)

# Maintenance Records (5 total)
MaintenanceRecord.create!(
  description: "Lens cleaned",
  performed_at: 3.days.ago,
  equipment: eq3
)

MaintenanceRecord.create!(
  description: "Battery replaced",
  performed_at: 5.days.ago,
  equipment: eq1
)

MaintenanceRecord.create!(
  description: "Screen repaired",
  performed_at: 7.days.ago,
  equipment: eq2
)

MaintenanceRecord.create!(
  description: "Calibration completed",
  performed_at: 2.days.ago,
  equipment: eq7
)

MaintenanceRecord.create!(
  description: "Port repaired",
  performed_at: 1.day.ago,
  equipment: eq5
)

puts "Seed data created successfully!"