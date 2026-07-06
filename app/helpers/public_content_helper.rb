module PublicContentHelper
  PUBLIC_CONTACT_EMAIL = "eqmunozh@gmail.com"
  PUBLIC_CONTACT_PHONE = "+56 9 9327 2166"

  NAV_ITEMS = [
    { label: "Inicio", short_label: "Inicio", path: :root_path },
    { label: "Quiénes somos", short_label: "Quiénes somos", path: :about_path },
    { label: "Tratamientos y acompañamiento", short_label: "Tratamientos", path: :treatments_path },
    { label: "Tipos de intervención específica", short_label: "Intervenciones", path: :interventions_path },
    { label: "Cursos", short_label: "Cursos", path: :courses_path },
    { label: "Noticias", short_label: "Noticias", path: :news_path },
    { label: "Recursos de ayuda", short_label: "Recursos", path: :help_resources_path },
    { label: "Contacto", short_label: "Contacto", path: :contact_path }
  ].freeze

  def public_nav_link(nav, variant:, first: false)
    path = send(nav[:path])
    active = public_nav_active?(path)
    label = variant == :desktop ? nav[:short_label] : nav[:label]

    base_class =
      if variant == :desktop
        active ? "sarah-nav-pill sarah-nav-pill-active" : "sarah-nav-pill"
      else
        active ? "sarah-nav-drawer-link sarah-nav-drawer-link-active" : "sarah-nav-drawer-link"
      end

    opts = {
      class: base_class,
      title: nav[:label],
      "aria-label": nav[:label]
    }
    opts[:"aria-current"] = "page" if active
    opts[:"data-public-nav-target"] = "firstLink" if first && variant == :drawer

    link_to label, path, **opts
  end

  def public_nav_active?(path)
    return request.path == "/" if path == "/"

    request.path == path
  end

  def external_link_to(label, url, **options)
    link_to label, url, target: "_blank", rel: "noopener noreferrer", **options
  end

  def external_link_badge
    content_tag(:span, "Sitio externo", class: "ml-2 inline-flex rounded-full bg-sarah-surface px-2 py-0.5 text-xs font-medium text-sarah-muted")
  end

  def help_resource_category_chip_class(category)
    "sarah-category-chip sarah-category-chip--#{category}"
  end

  def help_resource_category_label(category)
    {
      "institucional" => "Institucional",
      "juridica" => "Jurídico",
      "apoyo_comunitario" => "Apoyo comunitario",
      "salud" => "Salud",
      "denuncia" => "Denuncia y orientación"
    }.fetch(category, category.humanize)
  end

  def render_editorial_sections(page)
    return if page.blank?

    safe_join(page.sections.map { |section| render_editorial_section(section) })
  end

  def render_editorial_section(section)
    title = section["title"]
    body = section["body"]
    alert = section["alert"]
    note = section["note"]

    content_tag(:div, class: section_wrapper_classes(note, alert)) do
      parts = []
      parts << content_tag(:h2, title, class: "font-serif text-xl font-semibold text-sarah-ink") if title.present?
      parts << content_tag(:p, body, class: "mt-3 text-sarah-muted leading-relaxed") if body.present?
      if alert.present?
        parts << content_tag(:p, alert, class: "mt-4 rounded-xl border border-red-200/80 bg-red-50/80 px-4 py-3 text-sm text-red-900")
      end
      safe_join(parts)
    end
  end

  def page_meta_description(default)
    content_for?(:meta_description) ? yield(:meta_description) : default
  end

  private

  def section_wrapper_classes(note, alert)
    base = "border-b border-sarah-border/50 pb-8 last:border-b-0 last:pb-0"
    if note
      "#{base} rounded-xl border border-sarah-border bg-sarah-surface/70 p-5 !pb-5"
    elsif alert
      "#{base} rounded-xl border border-sarah-border/70 bg-white p-5 !pb-5"
    else
      base
    end
  end
end
