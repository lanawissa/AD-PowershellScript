<#
Author: Lana Issa
Project: Active Directory Lab
Purpose: Import user names from a text file and automatically create Active Directory user accounts with generated usernames and email addresses
#>

# Import user names from the text file
# Update the file path if names.txt is stored in a different location (Ex: C:\Users\a-lanaissa\Desktop\names.txt)
$users = Get-Content "names.txt"    

# Create a secure password object used for all user accounts
$password = ConvertTo-SecureString "Password123!" -AsPlainText -Force

# Loop through each user in the text file
foreach ($user in $users) {

  # Split the full name into first and last name
  $parts = $user.Split(" ")

  $first = $parts[0]
  $last = $parts[1]

  # Generate a lowercase username in first.last format
  $username = "$first.$last".ToLower()
  
  # Generate the user's email address
  $email = "$username@mydomain.com"

  # Create a new Active Directory user account
  New-ADUser `
      -Name "$first $last" `
      -DisplayName "$first $last" `
      -GivenName $first `
      -Surname $last `
      -SamAccountName $username `
      -UserPrincipalName $email `
      -EmailAddress $email `
      -AccountPassword $password `
      -PasswordNeverExpires $true `
      -Enabled $true `
      -Path "OU=_USERS,DC=mydomain,DC=com" 
}


    




