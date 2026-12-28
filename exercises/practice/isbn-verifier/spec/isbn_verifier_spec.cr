require "spec"
require "../src/*"

describe "IsbnVerifier" do
  it "valid ISBN" do
    IsbnVerifier.valid?("3-598-21508-8").should eq(true)
  end

  pending "invalid ISBN check digit" do
    IsbnVerifier.valid?("3-598-21508-9").should eq(false)
  end

  pending "valid ISBN with a check digit of 10" do
    IsbnVerifier.valid?("3-598-21507-X").should eq(true)
  end

  pending "check digit is a character other than X" do
    IsbnVerifier.valid?("3-598-21507-A").should eq(false)
  end

  pending "invalid check digit in ISBN is not treated as zero" do
    IsbnVerifier.valid?("4-598-21507-B").should eq(false)
  end

  pending "invalid character in ISBN is not treated as zero" do
    IsbnVerifier.valid?("3-598-P1581-X").should eq(false)
  end

  pending "X is only valid as a check digit" do
    IsbnVerifier.valid?("3-598-2X507-9").should eq(false)
  end

  pending "only one check digit is allowed" do
    IsbnVerifier.valid?("3-598-21508-96").should eq(false)
  end

  pending "X is not substituted by the value 10" do
    IsbnVerifier.valid?("3-598-2X507-5").should eq(false)
  end

  pending "valid ISBN without separating dashes" do
    IsbnVerifier.valid?("3598215088").should eq(true)
  end

  pending "ISBN without separating dashes and X as check digit" do
    IsbnVerifier.valid?("359821507X").should eq(true)
  end

  pending "ISBN without check digit and dashes" do
    IsbnVerifier.valid?("359821507").should eq(false)
  end

  pending "too long ISBN and no dashes" do
    IsbnVerifier.valid?("3598215078X").should eq(false)
  end

  pending "too short ISBN" do
    IsbnVerifier.valid?("00").should eq(false)
  end

  pending "ISBN without check digit" do
    IsbnVerifier.valid?("3-598-21507").should eq(false)
  end

  pending "check digit of X should not be used for 0" do
    IsbnVerifier.valid?("3-598-21515-X").should eq(false)
  end

  pending "empty ISBN" do
    IsbnVerifier.valid?("").should eq(false)
  end

  pending "input is 9 characters" do
    IsbnVerifier.valid?("134456729").should eq(false)
  end

  pending "invalid characters are not ignored after checking length" do
    IsbnVerifier.valid?("3132P34035").should eq(false)
  end

  pending "invalid characters are not ignored before checking length" do
    IsbnVerifier.valid?("3598P215088").should eq(false)
  end

  pending "input is too long but contains a valid ISBN" do
    IsbnVerifier.valid?("98245726788").should eq(false)
  end
end
