module OpenApiGenerator
  module CodeDOM
    enum NamespaceDifferentialTrackerState
      Upwards
      Downwards
      Same
      UpwardsAndThenDownwards
    end

    struct NamespaceDifferentialTracker
      property upwards_moves_count : Int32 = 0
      property downwards_segments : Array(String) = [] of String

      def state : NamespaceDifferentialTrackerState
        up = upwards_moves_count > 0
        down = !downwards_segments.empty?
        case {up, down}
        when {true, true}  then NamespaceDifferentialTrackerState::UpwardsAndThenDownwards
        when {true, false} then NamespaceDifferentialTrackerState::Upwards
        when {false, true} then NamespaceDifferentialTrackerState::Downwards
        else                    NamespaceDifferentialTrackerState::Same
        end
      end
    end
  end
end
