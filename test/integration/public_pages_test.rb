require "test_helper"

class PublicPagesTest < ActionDispatch::IntegrationTest
  test "quienes somos responde OK" do
    get about_url
    assert_response :success
    assert_select "h1", text: "Quiénes somos"
  end

  test "tratamientos responde OK" do
    get treatments_url
    assert_response :success
    assert_select "h1", text: "Tratamientos y acompañamiento"
  end

  test "intervenciones responde OK" do
    get interventions_url
    assert_response :success
    assert_select "h1", text: "Tipos de intervención específica"
  end

  test "cursos responde OK" do
    get courses_url
    assert_response :success
    assert_select "h1", text: "Cursos"
    assert_match external_courses(:active_course).title, response.body
  end

  test "noticias responde OK" do
    get news_url
    assert_response :success
    assert_select "h1", text: "Noticias"
    assert_match external_publications(:published_news).title, response.body
  end

  test "recursos de ayuda responde OK" do
    get help_resources_url
    assert_response :success
    assert_select "h1", text: "Recursos de ayuda"
    assert_match help_resources(:active_resource).name, response.body
  end

  test "contacto responde OK" do
    get contact_url
    assert_response :success
    assert_select "h1", text: "Contacto"
    assert_match PublicContentHelper::PUBLIC_CONTACT_EMAIL, response.body
    assert_match PublicContentHelper::PUBLIC_CONTACT_PHONE, response.body
  end

  test "privacidad y terminos responden OK" do
    get privacy_url
    assert_response :success

    get terms_url
    assert_response :success
  end

  test "redirecciones legacy" do
    get "/tips-ejercicios"
    assert_redirected_to help_resources_url

    get "/noticias-recursos/cualquier-slug"
    assert_redirected_to news_url
  end

  test "sitemap responde OK" do
    get sitemap_url
    assert_response :success
    assert_match "<urlset", response.body
  end
end

class ContactMessagesIntegrationTest < ActionDispatch::IntegrationTest
  test "envío válido crea mensaje" do
    assert_difference "ContactMessage.count", 1 do
      post contact_url, params: {
        contact_message: {
          name: "Ana",
          email: "ana@example.com",
          reason: "orientacion",
          body: "Quisiera orientación",
          privacy_consent: "1"
        }
      }
    end
    assert_redirected_to contact_url
  end

  test "envío sin consentimiento no crea mensaje" do
    assert_no_difference "ContactMessage.count" do
      post contact_url, params: {
        contact_message: {
          email: "ana@example.com",
          reason: "orientacion",
          body: "Consulta",
          privacy_consent: "0"
        }
      }
    end
    assert_response :unprocessable_content
  end
end
