# Clear the screen and get user input
cls
$inputValue = Read-Host "Enter the username OR email to unlock"

# Get all domains in the forest
$forest = (Get-ADForest).Domains
$result = ""

# Search through each domain
foreach ($domain in $forest) {
    try {
        # Determine if input is email or username
        if ($inputValue -like "*@*") {
            $user = Get-ADUser -Filter { mail -eq $inputValue } -Server $domain -Properties LockedOut
        } else {
            $user = Get-ADUser -Filter { SamAccountName -eq $inputValue } -Server $domain -Properties LockedOut
        }

        if ($user) {
            if ($user.LockedOut) {
                Unlock-ADAccount -Identity $user -Server $domain
                $result = "SUCCESS: User '$($user.SamAccountName)' was locked and has been UNLOCKED.`nDomain: $domain"
            } else {
                $result = "INFO: User '$($user.SamAccountName)' is NOT locked.`nDomain: $domain"
            }
            break
        }
    } catch {
        $result = "ERROR: Failed while checking '$inputValue'.`nDomain: $domain`nReason: $($_.Exception.Message)"
    }
}

# If no result found, show not found message
if (-not $result) {
    $result = "FAILED: User '$inputValue' not found in any domain."
}

# Show result in notepad
$outputFile = "C:\Users\Public\Downloads\Unlock_Result.txt"
$result | Out-File $outputFile
Start-Process -FilePath $outputFile 
