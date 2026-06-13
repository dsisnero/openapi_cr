module OpenapiGenerator
  module CodeDOM
    module IDeprecableElement
      abstract def deprecation : DeprecationInformation?
      abstract def deprecation=(value : DeprecationInformation?)
    end
  end
end
