# frozen_string_literal: true

require 'steep_examples/inline_private_static_definitions'

RSpec.describe SteepExamples::InlinePrivateStaticDefinitions do
  describe '.my_public_static_entrypoint' do
    it 'returns results from all the private methods' do
      expect(described_class.my_public_static_entrypoint('test')).to eq [
        'test plus more: this is private with an inline #: comment',
        'test plus more: this is private with an inline # @rbs comment',
        'test plus more: this is private with a # @type comment',
      ]
    end
  end

  it 'ensure the private methods are in fact private, just in case we are defining them in an odd way to help Steep' do
    expect(described_class.private_methods - Object.private_methods).to eq [
      :my_private_static_method_inline_colon_comment,
      :my_private_static_method_inline_rbs_comment,
      :my_private_static_method_type_comment,
    ]
  end
end
