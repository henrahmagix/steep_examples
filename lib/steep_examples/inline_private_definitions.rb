module SteepExamples
  class InlinePrivateDefinitions
    # Ideally we should be able to freely rewrite the private methods of a class without having to also update their
    # type signatures in the corresponding .rbs file. In the very least, inline type comments should be able to define
    # our private methods so we're not slowed down too much when rewriting the private methods.
    #
    # Here, all three private method calls are raising `Ruby::NoMethod`. Ideally all three would be recognised as
    # defined by the type comments, but Steep isn't satisfied by their inline definitions.
    #
    # Interestingly however, the definitions of only the first two are raising `Ruby::UndeclaredMethodDefinition`; the
    # third definition, :my_private_method_type_comment, is not raising `Ruby::UndeclaredMethodDefinition`, and yet
    # calling that method *does* raise `Ruby::NoMethod`.
    #
    # See the bottom of the file for Steep's output with the raised issues mentioned above.
    #
    # We define the @type comment here at the top, just in case there's an ordering issue: I don't believe there is, so
    # we're just being thorough here.

    # @type method my_private_method_type_comment: (String) -> String

    def my_public_entrypoint(string)
      [
        my_private_method_inline_colon_comment("#{string} plus more"),
        my_private_method_inline_rbs_comment("#{string} plus more"),
        my_private_method_type_comment("#{string} plus more"),
      ]
    end

    private

    #: (String) -> String
    def my_private_method_inline_colon_comment(string)
      "#{string}: this is private with an inline #: comment"
    end

    # @rbs (String) -> String
    def my_private_method_inline_rbs_comment(string)
      "#{string}: this is private with an inline # @rbs comment"
    end

    def my_private_method_type_comment(string)
      "#{string}: this is private with a # @type comment"
    end
  end
end

# Here is the output I get locally with `bundle exec steep check`:
=begin
lib/steep_examples/inline_private_definitions.rb:20:8: [error] Type `::SteepExamples::InlinePrivateDefinitions` does not have method `my_private_method_inline_colon_comment`
│ Diagnostic ID: Ruby::NoMethod
│
└         my_private_method_inline_colon_comment("#{string} plus more"),
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

lib/steep_examples/inline_private_definitions.rb:21:8: [error] Type `::SteepExamples::InlinePrivateDefinitions` does not have method `my_private_method_inline_rbs_comment`
│ Diagnostic ID: Ruby::NoMethod
│
└         my_private_method_inline_rbs_comment("#{string} plus more"),
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

lib/steep_examples/inline_private_definitions.rb:22:8: [error] Type `::SteepExamples::InlinePrivateDefinitions` does not have method `my_private_method_type_comment`
│ Diagnostic ID: Ruby::NoMethod
│
└         my_private_method_type_comment("#{string} plus more"),
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

lib/steep_examples/inline_private_definitions.rb:29:8: [warning] Method `::SteepExamples::InlinePrivateDefinitions#my_private_method_inline_colon_comment` is not declared in RBS
│ Diagnostic ID: Ruby::UndeclaredMethodDefinition
│
└     def my_private_method_inline_colon_comment(string)
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

lib/steep_examples/inline_private_definitions.rb:34:8: [warning] Method `::SteepExamples::InlinePrivateDefinitions#my_private_method_inline_rbs_comment` is not declared in RBS
│ Diagnostic ID: Ruby::UndeclaredMethodDefinition
│
└     def my_private_method_inline_rbs_comment(string)
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
=end
