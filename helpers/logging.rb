module Logging
    def log_invalid_user_update(field_name, value, error)
        logger.info "Could not update field `#{field_name}` for user with id #{current_user_id} with value `#{value}`, due to error `#{error}`"
    end

    def log_valid_user_update(field_name, value)
        logger.info "Successfully updated field `#{field_name}` for user with id #{current_user_id} with value `#{value}`"
    end
end