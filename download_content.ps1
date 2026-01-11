$urls = @(
"https://www.algotradify.com/",
"https://www.algotradify.com/About%20us.html",
"https://www.algotradify.com/Contact%20us.html",
"https://www.algotradify.com/API%20Services.html",
"https://www.algotradify.com/apipricing.html",
"https://www.algotradify.com/Blog.html",
"https://www.algotradify.com/Payment.html",
"https://www.algotradify.com/Terms%20and%20condition.html",
"https://www.algotradify.com/Helpcenter.html",
"https://www.algotradify.com/refund%20and%20cancellation%20policy.html",
"https://www.algotradify.com/Disclaimer.html",
"https://www.algotradify.com/Privacy%20policies.html",
"https://www.algotradify.com/Grievance%20addressal.html"
)

foreach ($url in $urls) {
    $pathParts = $url -split '/'
    $lastPart = $pathParts[-1]
    if ($lastPart -eq "") { $filename = "home.html" }
    else {
        $filename = [System.Net.WebUtility]::UrlDecode($lastPart)
        if (-not $filename.EndsWith('.html')) { $filename += ".html" }
    }
    try {
        Invoke-WebRequest -Uri $url -OutFile $filename
    } catch {
        Write-Host "Failed to download $url"
    }
}