module SteepExamples
  class InlinePrivateStaticDefinitions
    # Ideally we should be able to freely rewrite the private methods of a class without having to also update their
    # type signatures in the corresponding .rbs file. In the very least, inline type comments should be able to define
    # our private methods so we're not slowed down too much when rewriting the private methods.
    #
    # Here, all three private method calls are raising `Ruby::NoMethod`. Ideally all three would be recognised as
    # defined by the type comments, but Steep isn't satisfied by their inline definitions.
    #
    # Interestingly however, the definitions of only the first two are raising `Ruby::UndeclaredMethodDefinition`; the
    # third definition, :my_private_static_method_type_comment, is not raising `Ruby::UndeclaredMethodDefinition`, and
    # yet calling that method *does* raise `Ruby::NoMethod`.
    #
    # See the bottom of the file for Steep's output with the raised issues mentioned above.
    #
    # We define the @type comment here at the top, just in case there's an ordering issue: I don't believe there is, so
    # we're just being thorough here.

    # @type method my_private_static_method_type_comment: (String) -> String

    def self.my_public_static_entrypoint(string)
      [
        my_private_static_method_inline_colon_comment("#{string} plus more"),
        my_private_static_method_inline_rbs_comment("#{string} plus more"),
        my_private_static_method_type_comment("#{string} plus more"),
      ]
    end

    #: (String) -> String
    def self.my_private_static_method_inline_colon_comment(string)
      "#{string}: this is private with an inline #: comment"
    end
    private_class_method :my_private_static_method_inline_colon_comment

    # @rbs (String) -> String
    def self.my_private_static_method_inline_rbs_comment(string)
      "#{string}: this is private with an inline # @rbs comment"
    end
    private_class_method :my_private_static_method_inline_rbs_comment

    def self.my_private_static_method_type_comment(string)
      "#{string}: this is private with a # @type comment"
    end
    private_class_method :my_private_static_method_type_comment
  end
end

# Here is the output I get locally with `bundle exec steep check`:
=begin
lib/steep_examples/inline_private_static_definitions.rb:23:8: [error] Type `singleton(::SteepExamples::InlinePrivateStaticDefinitions)` does not have method `my_private_static_method_inline_colon_comment`
│ Diagnostic ID: Ruby::NoMethod
│
└         my_private_static_method_inline_colon_comment("#{string} plus more"),
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

lib/steep_examples/inline_private_static_definitions.rb:24:8: [error] Type `singleton(::SteepExamples::InlinePrivateStaticDefinitions)` does not have method `my_private_static_method_inline_rbs_comment`
│ Diagnostic ID: Ruby::NoMethod
│
└         my_private_static_method_inline_rbs_comment("#{string} plus more"),
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

lib/steep_examples/inline_private_static_definitions.rb:25:8: [error] Type `singleton(::SteepExamples::InlinePrivateStaticDefinitions)` does not have method `my_private_static_method_type_comment`
│ Diagnostic ID: Ruby::NoMethod
│
└         my_private_static_method_type_comment("#{string} plus more"),
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

lib/steep_examples/inline_private_static_definitions.rb:30:13: [warning] Method `::SteepExamples::InlinePrivateStaticDefinitions.my_private_static_method_inline_colon_comment` is not declared in RBS
│ Diagnostic ID: Ruby::UndeclaredMethodDefinition
│
└     def self.my_private_static_method_inline_colon_comment(string)
               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

lib/steep_examples/inline_private_static_definitions.rb:36:13: [warning] Method `::SteepExamples::InlinePrivateStaticDefinitions.my_private_static_method_inline_rbs_comment` is not declared in RBS
│ Diagnostic ID: Ruby::UndeclaredMethodDefinition
│
└     def self.my_private_static_method_inline_rbs_comment(string)
               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
=end
