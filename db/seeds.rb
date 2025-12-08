# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rake db:seed (or created alongside the db with db:setup).
#
# Ordenes - Order tracking system for SBC (Screen printing, embroidery, and custom apparel)
# Sample data representing typical customers and orders for a Mexican/US border region business

# =============================================================================
# ORDER TYPES - Screen printing and embroidery services
# =============================================================================
order_types = [
  'Serigrafía',      # Screen printing
  'Bordado',         # Embroidery
  'Transfer',        # Heat transfer
  'Vinil',           # Vinyl lettering/cutting
  'Sublimación',     # Sublimation printing
  'DTG'              # Direct to garment
]

order_types.each do |type_name|
  Type.find_or_create_by(name: type_name)
end
puts "Created #{Type.count} order types"

# =============================================================================
# BUSINESSES - Local companies, schools, sports teams, restaurants
# =============================================================================
businesses_data = [
  # Schools
  { name: 'Escuela Primaria Benito Juárez', address: 'Av. Revolución 450, Col. Centro' },
  { name: 'Preparatoria Regional del Norte', address: 'Blvd. Universidad 1200' },
  { name: 'Instituto Tecnológico de Mexicali', address: 'Av. Tecnológico s/n' },

  # Restaurants
  { name: 'Tacos El Güero', address: 'Calle 5ta #234' },
  { name: 'Restaurant La Misión', address: 'Av. Madero 567' },
  { name: 'Mariscos El Puerto', address: 'Blvd. Lázaro Cárdenas 890' },
  { name: 'Carnitas Don Pepe', address: 'Calle Reforma 123' },

  # Sports Teams & Gyms
  { name: 'Club Deportivo Águilas', address: 'Complejo Deportivo Norte' },
  { name: 'Liga Infantil de Béisbol', address: 'Parque Central s/n' },
  { name: 'Gimnasio Fuerza Total', address: 'Plaza Comercial del Sol, Local 15' },
  { name: 'Academia de Futbol Santos', address: 'Campo Deportivo Las Palmas' },

  # Local Businesses
  { name: 'Ferretería Hernández', address: 'Av. Juárez 789' },
  { name: 'AutoPartes del Valle', address: 'Blvd. Industrial 456' },
  { name: 'Constructora Ramírez e Hijos', address: 'Calle Industria 321' },
  { name: 'Mueblería La Colonial', address: 'Av. Reforma 654' },
  { name: 'Panadería La Espiga de Oro', address: 'Calle Hidalgo 987' },

  # Churches & Organizations
  { name: 'Iglesia Bautista El Buen Pastor', address: 'Calle Morelos 111' },
  { name: 'Club Rotario Mexicali', address: 'Hotel Lucerna, Salón B' },
  { name: 'Asociación de Charros', address: 'Lienzo Charro Municipal' },

  # Medical & Professional
  { name: 'Clínica Dental Sonrisas', address: 'Plaza Médica, Consultorio 204' },
  { name: 'Laboratorio Clínico del Norte', address: 'Av. Reforma 432' },
  { name: 'Veterinaria San Francisco', address: 'Calle 4ta #567' },

  # Events & Entertainment
  { name: 'Quinceañeras y Eventos Mary', address: 'Blvd. Justo Sierra 234' },
  { name: 'Banda Los Rebeldes del Norte', address: 'Calle Música 100' },

  # Retail
  { name: 'Boutique Elegancia', address: 'Plaza Las Américas, Local 45' },
  { name: 'Uniformes Escolares García', address: 'Av. Obregón 876' }
]

businesses_data.each do |data|
  Business.find_or_create_by(name: data[:name]) do |b|
    b.address = data[:address]
  end
end
puts "Created #{Business.count} businesses"

# =============================================================================
# CONTACTS - People at each business who place orders
# =============================================================================
contacts_data = {
  'Escuela Primaria Benito Juárez' => [
    { name: 'María Elena Rodríguez', tel: '686-555-0101' },
    { name: 'Prof. Carlos Mendoza', tel: '686-555-0102' }
  ],
  'Preparatoria Regional del Norte' => [
    { name: 'Lic. Patricia Vega', tel: '686-555-0201' },
    { name: 'Coordinación Deportiva', tel: '686-555-0202' }
  ],
  'Instituto Tecnológico de Mexicali' => [
    { name: 'Ing. Roberto Sánchez', tel: '686-555-0301' }
  ],
  'Tacos El Güero' => [
    { name: 'Guadalupe Torres', tel: '686-555-0401' }
  ],
  'Restaurant La Misión' => [
    { name: 'Don Manuel García', tel: '686-555-0501' },
    { name: 'Sra. Carmen García', tel: '686-555-0502' }
  ],
  'Mariscos El Puerto' => [
    { name: 'Francisco Ríos', tel: '686-555-0601' }
  ],
  'Carnitas Don Pepe' => [
    { name: 'José Pérez Luna', tel: '686-555-0701' }
  ],
  'Club Deportivo Águilas' => [
    { name: 'Coach Miguel Ángel Torres', tel: '686-555-0801' },
    { name: 'Tesorero Juan López', tel: '686-555-0802' }
  ],
  'Liga Infantil de Béisbol' => [
    { name: 'Sr. Arturo Navarro', tel: '686-555-0901' }
  ],
  'Gimnasio Fuerza Total' => [
    { name: 'Lic. Diana Morales', tel: '686-555-1001' }
  ],
  'Academia de Futbol Santos' => [
    { name: 'Prof. Eduardo Castillo', tel: '686-555-1101' }
  ],
  'Ferretería Hernández' => [
    { name: 'Raúl Hernández Jr.', tel: '686-555-1201' }
  ],
  'AutoPartes del Valle' => [
    { name: 'Ing. Martín Ochoa', tel: '686-555-1301' }
  ],
  'Constructora Ramírez e Hijos' => [
    { name: 'Arq. Luis Ramírez', tel: '686-555-1401' },
    { name: 'Ing. Pedro Ramírez', tel: '686-555-1402' }
  ],
  'Mueblería La Colonial' => [
    { name: 'Sra. Rosa Delgado', tel: '686-555-1501' }
  ],
  'Panadería La Espiga de Oro' => [
    { name: 'Don Jesús Moreno', tel: '686-555-1601' }
  ],
  'Iglesia Bautista El Buen Pastor' => [
    { name: 'Pastor David Ruiz', tel: '686-555-1701' }
  ],
  'Club Rotario Mexicali' => [
    { name: 'Lic. Fernando Acosta', tel: '686-555-1801' }
  ],
  'Asociación de Charros' => [
    { name: 'Don Aurelio Vázquez', tel: '686-555-1901' }
  ],
  'Clínica Dental Sonrisas' => [
    { name: 'Dra. Ana Lucía Paredes', tel: '686-555-2001' }
  ],
  'Laboratorio Clínico del Norte' => [
    { name: 'Q.B.P. Mónica Reyes', tel: '686-555-2101' }
  ],
  'Veterinaria San Francisco' => [
    { name: 'Dr. Alejandro Muñoz', tel: '686-555-2201' }
  ],
  'Quinceañeras y Eventos Mary' => [
    { name: 'Mary Sandoval', tel: '686-555-2301' }
  ],
  'Banda Los Rebeldes del Norte' => [
    { name: 'Rubén "El Güero" Domínguez', tel: '686-555-2401' }
  ],
  'Boutique Elegancia' => [
    { name: 'Claudia Esparza', tel: '686-555-2501' }
  ],
  'Uniformes Escolares García' => [
    { name: 'Teresa García Viuda de López', tel: '686-555-2601' }
  ]
}

contacts_data.each do |business_name, contacts|
  business = Business.find_by(name: business_name)
  next unless business

  contacts.each do |contact_data|
    business.contacts.find_or_create_by(name: contact_data[:name]) do |c|
      c.tel = contact_data[:tel]
    end
  end
end
puts "Created #{Contact.count} contacts"

# =============================================================================
# ORDERS - Realistic orders for a screen printing business
# =============================================================================
order_notes = [
  # School orders
  'Playeras para graduación - Logo escuela al frente, nombres atrás',
  'Uniformes deportivos equipo de voleibol - 15 playeras',
  'Sudaderas para generación 2011 - Diseño especial',
  'Playeras para evento de día del niño',
  'Camisetas staff escolar - 25 piezas azul marino',

  # Restaurant orders
  'Mandiles bordados con logo - 10 piezas',
  'Playeras polo para meseros - Logo al pecho',
  'Gorras para cocina - Bordado "El Güero"',
  'Camisas manga corta personal - Vinil en espalda',
  'Delantales con nombre bordado',

  # Sports orders
  'Uniformes completos temporada 2011 - 20 jugadores',
  'Playeras entrenamiento - Serigrafía 2 tintas',
  'Sudaderas equipo - Bordado escudo al pecho',
  'Shorts con número - Transfer',
  'Gorras para equipo - Bordado 3D',
  'Chamarra staff técnico - Bordado nombre y logo',

  # Business orders
  'Camisas de trabajo con logo - 50 piezas',
  'Chalecos de seguridad personalizados',
  'Playeras promocionales evento aniversario',
  'Uniformes recepción - Bordado elegante',
  'Overoles con nombre y empresa',

  # Event orders
  'Playeras para XV años de Fernanda - 80 piezas',
  'Camisetas boda Ana y Carlos - Diseño especial',
  'Playeras reunión familiar López 2011',
  'Recuerdos bautizo - Bodies para bebé bordados',

  # Church/Organization orders
  'Playeras campamento juvenil 2011',
  'Camisetas coro de la iglesia - 30 piezas',
  'Playeras evento de caridad - Logo grande espalda',
  'Chalecos para voluntarios'
]

types = Type.all.to_a

# Create orders spread across different dates (simulating 2011 timeframe when app was built)
Business.all.each do |business|
  business.contacts.each do |contact|
    # Each contact gets 1-4 orders
    rand(1..4).times do
      # Random date within 2011
      order_date = Date.new(2011, rand(1..12), rand(1..28))
      due_date = order_date + rand(3..21).days

      contact.orders.create!(
        type: types.sample,
        urgent: rand < 0.2,  # 20% chance of being urgent
        due: due_date,
        notes: order_notes.sample,
        created_at: order_date,
        updated_at: order_date
      )
    end
  end
end
puts "Created #{Order.count} orders"

puts ""
puts "=" * 60
puts "Sample data creation complete!"
puts "=" * 60
puts "  Businesses: #{Business.count}"
puts "  Contacts:   #{Contact.count}"
puts "  Orders:     #{Order.count}"
puts "  Types:      #{Type.count}"
puts "=" * 60
