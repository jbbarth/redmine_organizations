require "spec_helper"

describe "FilesChecksums" do
  def assert_checksum(expected, filename)
    filepath = Rails.root.join(filename)
    checksum = Digest::MD5.hexdigest(File.read(filepath))
    assert checksum.in?(Array(expected)), "Bad checksum for file: #{filename}, local version should be reviewed: checksum=#{checksum}, expected=#{Array(expected).join(" or ")}"
  end

  it "ensures the project patch file is up to date" do
    # 6.1.7, 7.0.4 and trunk checksums (the self.allowed_to_condition method is completely overridden and should be reviewed if this test breaks)
    assert_checksum %w(89b362fd5368c72a00a94998866de6bf c86d38b5a5a3325524bcab707e6f2379), "app/models/project.rb"
  end

end
