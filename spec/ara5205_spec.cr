require "spec"
require "../src/ara5205"

describe Ara5205 do
  it "identifies itself in three languages" do
    Ara5205.summary("en").should contain("ARA 5205")
    Ara5205.summary("pt").should contain("ARA 5205")
    Ara5205.summary("es").should contain("ARA 5205")
  end

  it "has ideas in EN, PT and ES" do
    Ara5205::IDEAS.size.should eq(4)
    Ara5205::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5205.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5205::Task.new("a", true), Ara5205::Task.new("b")]
    Ara5205.tasks_done(tasks).should eq(1)
    guests = [Ara5205::Guest.new("Ana", 1, true), Ara5205::Guest.new("Bob", 2)]
    Ara5205.confirmed_count(guests).should eq(1)
    Ara5205.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5205.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5205::Moment.new("20:00", "toast"), Ara5205::Moment.new("19:00", "arrival")]
    Ara5205.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5205.search_ideas("", "en").size.should eq(4)
    Ara5205.privacy_note("en").should contain("device")
    Ara5205.privacy_note("pt").should contain("aparelho")
    Ara5205.privacy_note("es").should contain("dispositivo")
  end
end
