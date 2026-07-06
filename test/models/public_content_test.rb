require "test_helper"

class EditorialPageTest < ActiveSupport::TestCase
  test "published scope returns published pages" do
    assert_includes EditorialPage.published, editorial_pages(:about_page)
  end

  test "requires title and slug" do
    page = EditorialPage.new
    assert_not page.valid?
  end
end

class ExternalPublicationTest < ActiveSupport::TestCase
  test "published scope" do
    assert_includes ExternalPublication.published, external_publications(:published_news)
  end

  test "validates summary length" do
    pub = external_publications(:published_news).dup
    pub.summary = "x" * 281
    assert_not pub.valid?
  end
end

class HelpResourceTest < ActiveSupport::TestCase
  test "active scope" do
    assert_includes HelpResource.active, help_resources(:active_resource)
  end
end

class ExternalCourseTest < ActiveSupport::TestCase
  test "active scope" do
    assert_includes ExternalCourse.active, external_courses(:active_course)
  end
end

class ContactMessageTest < ActiveSupport::TestCase
  test "requires consent" do
    message = ContactMessage.new(email: "test@example.com", reason: "otro", body: "Hola")
    assert_not message.valid?
  end

  test "valid with consent" do
    message = ContactMessage.new(
      email: "test@example.com",
      reason: "orientacion",
      body: "Consulta breve",
      privacy_consent: true
    )
    assert message.valid?
  end
end
