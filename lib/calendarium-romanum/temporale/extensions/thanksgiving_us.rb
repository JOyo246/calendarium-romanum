module CalendariumRomanum
  class Temporale
    module Extensions
      # {Temporale} extension adding Thanksgiving Day, which has its own
      # Mass in the Roman Missal for the dioceses of the United States,
      # on the fourth Thursday of November.
      #
      # It is an optional memorial, offered alongside the Thursday
      # and the optional memorials of the day.
      #
      # @example
      #   temporale = Temporale.new(2026, extensions: [
      #     Temporale::Extensions::ThanksgivingUS
      #   ])
      module ThanksgivingUS
        # @yield [Symbol, Celebration]
        # @return [void]
        def self.each_celebration
          yield(
            # symbol refers to the date-computing method
            :thanksgiving_us,
            Celebration.new(
              proc { I18n.t('temporale.extension.thanksgiving_us') },
              Ranks::MEMORIAL_OPTIONAL,
              Colours::WHITE,
              :thanksgiving_us
            )
          )
        end

        # Computes the date: the fourth Thursday of November
        #
        # @param year [Integer] liturgical year
        # @return [Date]
        def self.thanksgiving_us(year)
          DateHelper.thursday_after(Date.new(year + 1, 11, 21))
        end
      end
    end
  end
end
