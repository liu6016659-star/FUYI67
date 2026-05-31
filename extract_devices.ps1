# 提取所有设备数据并生成价格表格所需的JSON数据

$htmlPath = "C:\Users\93963\.qclaw\canvas\documents\fuyi_mindmap\index.html"
$outputPath = "C:\Users\93963\.qclaw\canvas\documents\fuyi_mindmap/devices_data.json"

$content = Get-Content $htmlPath -Raw -Encoding UTF8

# 找到 mindmapData 的开始位置
$startMarker = 'const mindmapData = '
$startIdx = $content.IndexOf($startMarker)
if ($startIdx -eq -1) {
    Write-Error "mindmapData not found"
    exit 1
}

$startIdx += $startMarker.Length

# 通过括号计数找到 mindmapData 对象的结束位置
$braceCount = 0
$inString = $false
$escapeNext = $false
$endIdx = -1

for ($i = $startIdx; $i -lt $content.Length; $i++) {
    $c = $content[$i]
    
    if ($escapeNext) {
        $escapeNext = $false
        
    elseif ($inString) {
        if ($c -eq '"' -and (-not [char]::IsEscape($c))) {
            # Check if it's escaped
            
        }
        # Simplified: just find end of mindmapData by looking for "};" pattern
        
pyEOF