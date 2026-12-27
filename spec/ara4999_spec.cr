require "./spec_helper"

describe Ara4999 do
  it "catalogues 99 agents and calculates the deterministic demo" do
    Ara4999::AGENTS.should eq(99)
    r = Ara4999.demo
    r[0].should be_close(0.0, 0.01)
    r[1].should be_close(0.0, 0.01)
    r[2].should be_close(99.0, 0.01)
    r[3].should be_close(100.0, 0.01)
  end

  it "matches a hand-checked case" do
    r = Ara4999.calculate(20.0, 5.0, 2.0, 5.0, 1)
    r[0].should be_close(15.0, 0.01)
    r[1].should be_close(3.0, 0.01)
    r[2].should be_close(15.0, 0.01)
    r[3].should be_close(25.0, 0.01)
  end

  it "embeds the whole family with search and theme/role filters" do
    page = Ara4999::PAGE
    page.should contain(%("n": 4900))
    page.should contain(%("n": 4949))
    page.should contain(%("n": 4950))
    page.should contain(%("n": 4998))
    page.should contain(%(id="q"))
    page.should contain(%(id="theme"))
    page.should contain(%(id="role"))
  end

  it "is educational: floor plans and home photos on this device only" do
    page = Ara4999::PAGE
    page.should contain("floor plans and home photos stay on this device")
    page.should contain("plantas e fotos da casa ficam só neste aparelho")
    page.should contain("los planos y fotos de la casa quedan solo en este dispositivo")
    File.read("README.md").should contain("floor plans and home photos stay on this device")
    File.read("README.pt-BR.md").should contain("plantas e fotos da casa ficam só neste aparelho")
    File.read("README.es.md").should contain("los planos y fotos de la casa quedan solo en este dispositivo")
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara4999.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara4999.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara4999::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain(%(data-lang="pt"))
    page.should contain(%(data-lang="es"))
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "is an accessibility example: skip link, visible focus, aria-live, reduced motion, alt text" do
    page = Ara4999::PAGE
    page.should contain(%(class="skip"))
    page.should contain(":focus-visible")
    page.should contain(%(aria-live="polite"))
    page.should contain("prefers-reduced-motion")
    page.should contain(%(role="img"))
    File.read("README.md").should contain("![demo](assets/demo.gif)")
    File.read("README.md").should contain(%(alt="))
  end

  it "renders a deterministic chart" do
    Ara4999.grafico_svg.should eq(Ara4999.grafico_svg)
    Ara4999.grafico_svg.should contain("<svg")
  end
end
