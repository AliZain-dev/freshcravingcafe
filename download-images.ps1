$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$dir = Join-Path $PSScriptRoot 'images'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$images = @(
  @{ file = 'anda-shami-burger.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtc-AdtGocGUbt0JAh_mJoK-DmPJQwrneJDX6TEWaWG1APvPMTrpPyee04&s=10' },
  @{ file = 'double-anda-shami-burger.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrheflqpBSDRqS9G8hPYz3x-NPBlURqL7NRaFBMqY0JA&s=10' },
  @{ file = 'chicken-burger.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjPnwaFCoKSflSWEXqL140MzCoky6GZcTxLUSqtDl4zA&s=10' },
  @{ file = 'chicken-shami-burger.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrh9wp5CWzc0g30hvPIIRTSUlsbfdruFu2NAHkWTZBbg&s=10' },
  @{ file = 'chicken-patty-burger.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXNki3YEeDhLCyXFs_A4OOxPzaZfAugh57RktnsMKzoQ&s=10' },
  @{ file = 'regular-shawarma.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSVo5ARCcdjOCkHLNmfgsn5NxLjfcBcXTjUo8qfspHM2A&s=10' },
  @{ file = 'large-shawarma.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSW23W7XTRARSyIydK5GTiGU4JJQNZUAmMKBSXo-mpqQ&s=10' },
  @{ file = 'chicken-platter-with-2-pita-bread.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLArgWqjVa3Czj2CC1ZaymPv7rGs3qjpocINE451IL-g&s=10' },
  @{ file = 'chicken-sandwich.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUxEXor3il3NSW_sjM0GsZCSJaT1bYfNk7TRpZplksYaYWIqclfwfr6yjI&s=10' },
  @{ file = 'club-sandwich.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTcKLtBIHy8j4CL8CvjqdqkQPlxeFpD-wi3yy2Wke9sXA&s=10' },
  @{ file = 'chicken-cheese-sandwich.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRKJLhRJ2D-mWjHrfMmRG9gV0FCUesjgDBu4Yr5lL0AQ&s=10' },
  @{ file = 'pizza-samosa.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwkQf5VyV2KTaq3MR2fC0yfZlL5-af3buE4fdzhCAp1A&s=10' },
  @{ file = 'malai-boti-samosa.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQDo6gTYMKGXK_BZhqvl1TUd38FZ0Iw-LHSWB5FJuOmYQ&s=10' },
  @{ file = 'chicken-sabzi-samosa.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWht4wf6JzOBMCM5YA84NDCEDD6qNh61gNGjJzZlhuuQ&s=10' },
  @{ file = 'aloo-samosa.jpg'; url = 'https://mymaxhub.com/cdn/shop/files/1_47a0bc7e-c99e-420f-bae0-b65fe7fa6399.jpg?v=1740607589' },
  @{ file = 'chicken-sabzi-roll.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZS6Xv6KQvkwbvSo5PMT7hJ-WtClY6sgjrpeMi366oxg&s=10' },
  @{ file = 'kabab-roll.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYKYWvYJSy1ijKuOaZY_o8Mghzo_BTn7KctbPfpcF1P6SV8t1t0omENLk&s=10' },
  @{ file = 'masala-fries.jpg'; url = 'https://images.unsplash.com/photo-1576107232684-1279f390859f?auto=format&fit=crop&w=600&q=80' },
  @{ file = 'three-milk-cake.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQY5bvnHs6GMutKMhgkllWdyGNvGAipdXhMa6Z0ZKiXuA&s=10' },
  @{ file = 'next-cola-300ml.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrM1Zhe-ViJ9Q4LGuu3sQoL83oRq_w0SVY4PVfJbaQfQ&s=10' },
  @{ file = 'fizzup-300ml.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAPXeg1tCaFReYoZwYp01KbCYWYFdblkMxWJfHk3fjzg&s=10' },
  @{ file = 'next-water-bottle.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAbn7eh_jmzS-g1r6AxCKpLrP41jtSBHkPeFkRYKzqYg&s=10' },
  @{ file = 'hero-burger.jpg'; url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJXjPzsaDeLggK8KMe6M9efjF0PM9JAoYg1wJk8E13Gg&s=10' },
  @{ file = 'about-shawarma.jpg'; url = 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?auto=format&fit=crop&w=600&q=80' },
  @{ file = 'about-samosas.jpg'; url = 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=600&q=80' },
  @{ file = 'fallback.jpg'; url = 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=600&q=80' }
)
$failed = @()
foreach ($i in $images) {
  $out = Join-Path $dir $i.file
  try {
    Invoke-WebRequest -Uri $i.url -OutFile $out -UseBasicParsing -UserAgent 'Mozilla/5.0'
    Write-Host "OK     $($i.file)"
  } catch {
    $failed += $i.file
    Write-Host "FAILED $($i.file)" -ForegroundColor Red
  }
}
Write-Host ""
Write-Host "Done: $($images.Count - $failed.Count) of $($images.Count) images saved in $dir"
