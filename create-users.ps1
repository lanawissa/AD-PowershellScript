<#
Author: Lana Issa
Project: Active Directory Lab
Purpose: Read user names from a text file and generate usernames and create users in Active Directory
#>

# Import names from text file
$users = Get-Content "names.txt"

$password = ConvertTo-SecureString "Password123!" -AsPlainText -Force

# Process each user
foreach ($user in $users) {
  $parts = $user.Split(" ")

  $first = $parts[0]
  $last = $parts[1]

  $username = "$first.$last".ToLower()
  $email = "$username@mydomain.com"
  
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

"$first $last | $username | $email"



    




