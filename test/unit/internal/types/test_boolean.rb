# frozen_string_literal: true

require "test_helper"

describe Nexmail::Internal::Types::Boolean do
  describe ".coerce" do
    it "coerces true/false" do
      assert Nexmail::Internal::Types::Boolean.coerce(true)
      refute Nexmail::Internal::Types::Boolean.coerce(false)
    end

    it "coerces an Integer" do
      assert Nexmail::Internal::Types::Boolean.coerce(1)
      refute Nexmail::Internal::Types::Boolean.coerce(0)
    end

    it "coerces a String" do
      assert Nexmail::Internal::Types::Boolean.coerce("1")
      assert Nexmail::Internal::Types::Boolean.coerce("true")
      refute Nexmail::Internal::Types::Boolean.coerce("0")
    end

    it "passes through other values with strictness off" do
      obj = Object.new

      assert_equal obj, Nexmail::Internal::Types::Boolean.coerce(obj)
    end

    it "raises an error with other values with strictness on" do
      assert_raises Nexmail::Internal::Errors::TypeError do
        Nexmail::Internal::Types::Boolean.coerce(Object.new, strict: true)
      end
    end
  end
end
