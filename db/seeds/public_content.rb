# frozen_string_literal: true

published_at = Time.zone.parse("2026-07-05 12:00")

editorial_pages = [
  {
    slug: "quienes-somos",
    title: "Quiénes somos",
    lead: nil,
    seo_title: "Quiénes somos | SarahMind",
    seo_description: "Conoce el enfoque humano, profesional y centrado en derechos de SarahMind.",
    emergency_banner: false,
    sections: [
      {
        "body" => "Somos un equipo profesional especializado en violencia de género, abuso y maltrato, comprometido con los derechos humanos y con la construcción de una sociedad más justa y segura."
      },
      {
        "body" => "Nuestra misión es brindar acompañamiento integral a personas que han vivido vulneraciones de derechos, ofreciendo un espacio de escucha, apoyo emocional y herramientas terapéuticas que permitan recuperar confianza, restituir la sensación de seguridad y reconectar con la propia dignidad."
      },
      {
        "body" => "Creemos que cada persona merece una atención respetuosa, empática y profesional. Trabajamos desde una perspectiva que reconoce la complejidad de la violencia de género, busca romper los círculos de silencio y fortalecer la autonomía de quienes deciden iniciar un proceso de acompañamiento."
      },
      {
        "body" => "Este proyecto es más que un servicio: es un compromiso ético y profundamente humano con la transformación social. Estamos aquí para acompañar, orientar y caminar junto a quienes buscan reconstruir sus vidas libres de violencia."
      },
      {
        "title" => "Enfoque de trabajo",
        "body" => "Derechos humanos, respeto, confidencialidad, cuidado, autonomía y no revictimización."
      },
      {
        "title" => "Profesional responsable",
        "body" => "Ethel Muñoz Herrera, Psicóloga Clínica, Terapia Relacional Breve, Cédula n.º 6825 del Colegio de Psicólogos de Chile."
      },
      {
        "title" => "Límites del servicio",
        "body" => "SarahMind no reemplaza atención de urgencia ni servicios públicos de emergencia."
      }
    ]
  },
  {
    slug: "tratamientos-acompanamiento",
    title: "Tratamientos y acompañamiento",
    lead: "Las experiencias de violencia pueden dejar huellas emocionales, relacionales y cotidianas que requieren una atención cuidadosa. Cada proceso es distinto; por ello, la orientación terapéutica se define de manera personalizada luego de una evaluación profesional.",
    seo_title: "Tratamientos y acompañamiento | SarahMind",
    seo_description: "Conoce los enfoques de acompañamiento terapéutico y sus límites de atención.",
    emergency_banner: true,
    sections: [
      {
        "body" => "En SarahMind se trabajan enfoques que pueden contribuir al procesamiento de experiencias de maltrato, al fortalecimiento de recursos personales y a la construcción de vínculos más seguros. La información de esta sección es orientativa y no reemplaza una evaluación clínica."
      },
      {
        "title" => "Terapia Cognitivo-Conductual",
        "body" => "Enfoque orientado a identificar y trabajar pensamientos, emociones y conductas que pueden mantenerse después de experiencias de violencia. Puede utilizarse para abordar síntomas de ansiedad, ánimo bajo, estrés y dificultades de regulación emocional, de acuerdo con la evaluación profesional."
      },
      {
        "title" => "Psicoanálisis relacional e intersubjetivo",
        "body" => "Enfoque que explora la influencia de los vínculos pasados y presentes en la identidad, la percepción de sí misma y la manera de relacionarse. Puede ser útil para comprender cómo las experiencias de abuso o maltrato impactan la confianza y la posibilidad de construir relaciones más seguras."
      },
      {
        "title" => "Terapia narrativa",
        "body" => "Enfoque que ayuda a revisar y reconstruir la historia personal, diferenciando a la persona de las experiencias traumáticas. Puede favorecer la resignificación de vivencias de maltrato, el fortalecimiento de la autoestima y la recuperación de sentido de agencia."
      },
      {
        "title" => "Nota importante",
        "body" => "El tratamiento apropiado, su frecuencia y modalidad se determinan tras una evaluación profesional. Si existe riesgo inmediato o una crisis, no esperes una respuesta por este sitio: utiliza canales de emergencia o atención urgente disponibles en tu territorio.",
        "note" => true
      }
    ]
  },
  {
    slug: "intervenciones-especificas",
    title: "Tipos de intervención específica",
    lead: "Algunas experiencias requieren apoyos especializados y una evaluación cuidadosa del riesgo, las redes disponibles y las necesidades de cada persona. Estas áreas describen posibles focos de trabajo terapéutico; no constituyen un diagnóstico ni sustituyen una consulta clínica.",
    seo_title: "Tipos de intervención específica | SarahMind",
    seo_description: "Información orientativa sobre áreas de apoyo terapéutico especializado.",
    emergency_banner: true,
    sections: [
      {
        "title" => "Dificultades relacionadas con personalidad, autoimagen y patrones relacionales",
        "body" => "La violencia prolongada o naturalizada puede afectar la forma en que una persona se percibe y se vincula. El proceso terapéutico puede orientarse a comprender y flexibilizar patrones que generan sufrimiento, fortaleciendo el autocuidado, los límites y la capacidad de tomar decisiones."
      },
      {
        "title" => "Conducta e ideación suicida",
        "body" => "La desesperanza y el dolor emocional intenso requieren una evaluación prioritaria y un plan de seguridad individual. La intervención puede incluir regulación emocional, identificación de señales de alerta, activación de redes de apoyo y derivación urgente cuando sea necesario.",
        "alert" => "Si estás pensando en hacerte daño o existe peligro inmediato, contacta un servicio de emergencia o acude al centro de urgencia más cercano."
      },
      {
        "title" => "Consumo de sustancias",
        "body" => "Algunas personas recurren al alcohol u otras sustancias como forma de afrontar el dolor emocional. El abordaje debe considerar factores psicológicos, sociales y de salud, coordinando apoyos especializados cuando corresponda."
      },
      {
        "title" => "Dificultades de vínculo y apego",
        "body" => "El maltrato puede afectar la confianza y la capacidad de establecer relaciones seguras. El acompañamiento puede enfocarse en comprender estos patrones, reparar experiencias relacionales y construir vínculos más saludables."
      }
    ]
  },
  {
    slug: "privacidad",
    title: "Política de privacidad",
    lead: "SarahMind protege la confidencialidad de quienes utilizan este sitio y sus canales de contacto.",
    seo_title: "Política de privacidad | SarahMind",
    seo_description: "Información sobre el tratamiento de datos personales en SarahMind.",
    emergency_banner: false,
    sections: [
      {
        "body" => "Recopilamos únicamente los datos que nos entregas voluntariamente a través del formulario de contacto: nombre o seudónimo, correo electrónico, teléfono opcional, motivo de contacto y mensaje breve."
      },
      {
        "body" => "Estos datos se utilizan exclusivamente para responder tu consulta y gestionar la comunicación solicitada. No compartimos tu información con terceros con fines publicitarios ni de remarketing."
      },
      {
        "body" => "Conservamos los mensajes el tiempo necesario para dar respuesta y cumplir obligaciones legales. Puedes solicitar información sobre tus datos escribiendo a eqmunozh@gmail.com."
      },
      {
        "body" => "Este sitio no utiliza píxeles publicitarios ni trackers invasivos en páginas de ayuda, contacto o recursos sensibles."
      }
    ]
  },
  {
    slug: "terminos",
    title: "Términos de uso",
    lead: "Al utilizar el sitio público de SarahMind aceptas las condiciones descritas a continuación.",
    seo_title: "Términos de uso | SarahMind",
    seo_description: "Condiciones de uso del sitio público de SarahMind.",
    emergency_banner: false,
    sections: [
      {
        "body" => "La información publicada en este sitio es orientativa y educativa. No reemplaza diagnóstico, tratamiento, evaluación de riesgo ni atención de emergencia."
      },
      {
        "body" => "SarahMind no garantiza respuesta inmediata a través del formulario de contacto ni por correo electrónico. En situaciones de riesgo inmediato, utiliza los servicios de emergencia de tu país."
      },
      {
        "body" => "Los enlaces a sitios externos son referencias informativas. SarahMind no administra ni controla el contenido ni las políticas de privacidad de terceros."
      },
      {
        "body" => "El portal de usuario es un espacio privado destinado a personas atendidas y al equipo profesional. El acceso está restringido y su uso debe respetar la confidencialidad clínica."
      }
    ]
  }
]

editorial_pages.each do |attrs|
  page = EditorialPage.find_or_initialize_by(slug: attrs[:slug])
  page.assign_attributes(
    attrs.merge(status: :published, published_at: published_at)
  )
  page.save!
end

external_publications = [
  {
    title: "Desigualdad territorial y violencia contra las mujeres en Chile",
    source_name: "CIPER Chile",
    source_url: "https://www.ciperchile.cl/2025/10/06/desigualdad-territorial-y-violencia-contra-las-mujeres-en-chile-una-mirada-critica/",
    publication_date: Date.new(2025, 10, 6),
    summary: "Análisis crítico sobre desigualdad territorial y violencia contra las mujeres en Chile, con datos y contexto de políticas públicas.",
    category: "Estudios"
  },
  {
    title: "Guía de atención de usuarias víctimas de violencia de género",
    source_name: "Poder Judicial de Chile",
    source_url: "https://secretariadegenero.pjud.cl/index.php/secretaria-tecnica-de-igualdad-de-genero-y-no-discriminacion/blog-noticias/901-lanzamiento-y-difusion-de-la-guia-de-atencion-de-usuarias-victimas-de-violencia-de-genero-en-el-ambito-de-pareja-o-intrafamiliar",
    publication_date: Date.new(2025, 6, 1),
    summary: "Material institucional del Poder Judicial para la atención de usuarias víctimas de violencia de género en el ámbito de pareja o intrafamiliar.",
    category: "Institucional"
  },
  {
    title: "TEDH condena a Italia por negligencia y lenguaje sexista",
    source_name: "Diario Constitucional",
    source_url: "https://www.diarioconstitucional.cl/2026/07/05/tedh-condena-a-italia-por-negligencia-y-lenguaje-sexista-en-caso-de-violencia-de-genero/",
    publication_date: Date.new(2026, 7, 5),
    summary: "Noticia sobre la condena del Tribunal Europeo de Derechos Humanos a Italia en un caso de violencia de género.",
    category: "Derechos"
  },
  {
    title: "Violencia de género en política: declaración pública de Michelle Bachelet",
    source_name: "Radio Universidad de Chile",
    source_url: "https://radio.uchile.cl/2026/07/03/michelle-bachelet-cuestiona-violencia-de-genero-en-politica-sabemos-lo-que-le-paso-a-evelyn-matthei-durante-la-campana/",
    publication_date: Date.new(2026, 7, 3),
    summary: "Cobertura sobre la declaración de Michelle Bachelet respecto a la violencia de género en el ámbito político.",
    category: "Actualidad"
  }
]

external_publications.each do |attrs|
  pub = ExternalPublication.find_or_initialize_by(source_url: attrs[:source_url])
  pub.assign_attributes(attrs.merge(status: :published, published_at: published_at))
  pub.save!
end

help_resources = [
  {
    name: "Programa Apoyo a Víctimas",
    provider: "Ministerio de Justicia",
    category: "institucional",
    description: "Orientación y apoyo para víctimas de delitos, según cobertura y condiciones del servicio.",
    external_url: "https://www.apoyovictimas.cl/",
    emergency_level: "orientacion"
  },
  {
    name: "Red de apoyo a mujeres víctimas de violencia",
    provider: "Ministerio de la Mujer y la Equidad de Género",
    category: "institucional",
    description: "Información y acceso a apoyos del Ministerio de la Mujer y la Equidad de Género.",
    external_url: "https://minmujeryeg.gob.cl/?page_id=3911",
    emergency_level: "orientacion"
  },
  {
    name: "Fiscalía de Chile: víctimas y testigos",
    provider: "Fiscalía Nacional",
    category: "denuncia",
    description: "Información para personas adultas víctimas o testigos, incluyendo vías de contacto institucional.",
    external_url: "https://www.fiscaliadechile.cl/victimas-y-testigos/adultos/inicio",
    emergency_level: "denuncia"
  },
  {
    name: "Con Amigas y en la Casa",
    provider: "Comunidad",
    category: "apoyo_comunitario",
    description: "Recurso externo de información y acompañamiento en derechos sexuales y reproductivos.",
    external_url: "https://www.instagram.com/conlasamigasyenlacasa?igsh=aDFha2t3Z2xjODlk",
    emergency_level: "informativo"
  },
  {
    name: "ABOFEM",
    provider: "Asociación de Abogadas Feministas",
    category: "juridica",
    description: "Asociación de Abogadas Feministas; revisar servicios y formas de contacto directamente en su sitio.",
    external_url: "https://abofem.cl/",
    emergency_level: "orientacion"
  }
]

help_resources.each do |attrs|
  resource = HelpResource.find_or_initialize_by(external_url: attrs[:external_url])
  resource.assign_attributes(attrs.merge(is_active: true, verified_at: published_at))
  resource.save!
end

ExternalCourse.find_or_initialize_by(
  external_url: "https://coachingneurobiologico.com/contacto/"
).tap do |course|
  course.assign_attributes(
    title: "Curso online de Coaching Neurobiológico",
    provider: "Coaching Neurobiológico",
    description: "Oportunidad de formación online sobre bienestar y herramientas de acompañamiento, gestionada por un proveedor externo.",
    cost_label: "Gratuito, según información del proveedor",
    format: "Online",
    audience: "Público general interesado en bienestar y autocuidado",
    disclaimer: "Se abre en un sitio externo. Revisa condiciones y privacidad del proveedor. SarahMind no imparte ni certifica este curso.",
    is_active: true,
    reviewed_at: published_at
  )
  course.save!
end

Rails.logger.info { "Semillas de contenido público listas." }
