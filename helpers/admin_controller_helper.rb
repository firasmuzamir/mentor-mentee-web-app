# Helper methods for creating and modifying admin accounts
module AdminControllerHelper
  # Creates a new admin, raising errors if the data provided is invalid
  def handle_admin_creation(params)
    email_entered = params['email'].strip
    password_entered = params['password']
    confirm_password = params['confirm_password']

    admin_email_request = AdminEmailRequest.where(email: email_entered).first

    if password_entered == confirm_password && admin_email_request
      user = User.new(email: email_entered, display_name: params['username'], password: hash_password(password_entered))
      user.user_type = 2
      user.save_changes
      admin = Admin.new
      admin.id = user.id
      admin.login_first_time = 1
      admin.save_changes
      admin_email_request.delete
      flash[:success] = "Admin account successfully created for #{email_entered} with password of #{password_entered}"
    else
      error_message =
        if password_entered != confirm_password
          "Passwords do not match."
        elsif !admin_email_request
          "Email is not on the admin request list."
        else
          "Unknown error."
        end

      flash[:error] = error_message
      logger.info "Error: `#{error_message}` occurred while attempting to register '#{email_entered}' as new admin"
    end
    redirect '/admincreation'
  end

  # Handles the updating of an admins password, indicating errors if the updated password is invalid
  def handle_admin_password_change(params)
    new_password = params.fetch("new_password", "")
    confirm_new_password = params.fetch("confirm_new_password", "")

    if new_password != confirm_new_password
      flash[:error] = "Passwords do not match."
      redirect '/adminchangepassword'
    end

    admin = session[:admin]

    if admin.nil?
      flash[:error] = "Admin not found."
      redirect '/adminchangepassword'
    end

    user = User[admin.id] # Fetch user by ID (shared with admin)
    if user.password_same?(new_password)
      flash[:error] = "New password must be different from the current password."
      redirect '/adminchangepassword'
    end

    unless User.valid_password?(new_password)
      flash[:error] =
        "Passwords need 8+ characters, an uppercase and lowercase letter, a number, and one of these '!@#$%^&*' special characters"
      redirect '/adminchangepassword'
    end

    user.password = hash_password(new_password)
    user.save_changes

    # Update login_first_time flag here, so that subsequent logins don't require password changes
    if admin.login_first_time == 1
      admin.login_first_time = 0
      admin.save_changes
    end

    flash[:success] = "Password updated successfully!"
    logger.info "Password changed for admin ID #{admin.id}"

    redirect '/admin-dashboard'
  rescue StandardError => e
    logger.error "Password change error: #{e.message}"
    flash[:error] = "An error occurred. Please try again."
    redirect '/adminchangepassword'
  end
end
