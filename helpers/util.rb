# Generic helpers for common patterns
module Util
  # If the value is nil, use the default, otherwise apply operation to the value and return
  # Performs an operation on a potentially nil value, returning the default if the value is nil
  def unwrap_with(maybe_nil, default, &operation)
    if maybe_nil.nil?
      default
    else
      operation.call(maybe_nil)
    end
  end

  # Perform operation if `maybe_nil` has a value, otherwise just return nil again
  def map_nil(maybe_nil, &operation)
    if maybe_nil.nil?
      nil
    else
      operation.call(maybe_nil)
    end
  end

  # If nil, use default instead, otherwise keep the value
  # Replaces nil values with a default, so other methods can operate under the assumption it has a value
  def unwrap(maybe_nil, default)
    unwrap_with(maybe_nil, default, &:itself)
  end

  def session_from_param(symbol, param, default, &)
    # - If the param is NOT nil, perform operation
    # - If the param is nil, unwrap sessions current value with a default
    # - Finally, set the session to this value
    session[symbol] = unwrap_with(param, unwrap(session[symbol], default), &)
  end

  def record_exists(model, query_params)
    !model.where(query_params).empty?
  end
end
