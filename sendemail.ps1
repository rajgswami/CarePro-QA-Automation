
param (
  [string]$to,
  [string]$from,
  [string]$subject,
  [string]$body,
  [string]$smtpServer,
  [int]$smtpPort,
  [string]$smtpUsername,
  [string]$smtpPassword
)

$message = New-Object System.Net.Mail.MailMessage
$message.To.Add($to)
$message.From = $from
$message.Subject = $subject
$message.Body = $body
$message.IsBodyHtml = $true

$smtpClient = New-Object System.Net.Mail.SmtpClient
$smtpClient.Host = $smtpServer
$smtpClient.Port = $smtpPort
$smtpClient.EnableSsl = $true
$smtpClient.Credentials = New-Object System.Net.NetworkCredential($smtpUsername, $smtpPassword)

$smtpClient.Send($message)