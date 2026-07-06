require "test_helper"

class PublicSiteNavTest < ActionDispatch::IntegrationTest
  test "sitio público incluye drawer accesible y nav desktop" do
    get root_url
    assert_response :success

    assert_select ".sarah-public-nav-shell[data-controller='public-nav']"
    assert_select "header.sarah-public-header"
    assert_select "button[aria-controls='public-nav-drawer']"
    assert_select "button[aria-label='Abrir menú de navegación']"
    assert_select "#public-nav-drawer[hidden]"
    assert_select "#public-nav-drawer .sarah-nav-panel[role='dialog'][aria-modal='true']"
    assert_select "nav[aria-label='Principal (móvil)']"
    assert_select "nav[aria-label='Principal']"
  end

  test "menú incluye los ocho ítems principales" do
    get root_url
    assert_response :success

    PublicContentHelper::NAV_ITEMS.each do |item|
      assert_match item[:label], response.body
    end
  end
end
