# `helpers` directory

This directory is for files of library functions used by your app. These are
placed in modules.

Initially this directory provides the `Validation` module for you, with various
helper methods for validating user inputs, e.g. email addresses and numbers.

You can add more helper modules by adding their files to this directory. You'll
then need to create a file called `my_helpers.rb` in this directory, and use
`include` statements to ensure they are included (loaded) by the application.

## Validation

Provides validation methods for strings and potential field updates such as bio, display name, telephone numbers etc...

## Auth

Provides methods pertaining to authorising users, such as password hashing, getting the current authenticated user, and redirecting unauthorised users to pages to they are permitted to view.

## Admin Controller

Splits out large methods into their own functions, to make the admin controller easier to read.

## Util

Common utility methods such as records existing, setting session values with a maybe nil parameter, and working with nil values
