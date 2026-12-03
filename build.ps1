$ErrorActionPreference = 'Stop'

$projectRoot = $PSScriptRoot
$sectionFiles = @(
  '01-hero.html',
  '02-about.html',
  '03-services.html',
  '04-reviews.html',
  '05-gallery.html',
  '05-contact.html'
)

$sections = foreach ($sectionFile in $sectionFiles) {
  $sectionPath = Join-Path $projectRoot $sectionFile
  $content = [System.IO.File]::ReadAllText($sectionPath)
  [regex]::Replace(
    $content,
    '(?s)^\s*<!-- Google Fonts -->\s*<link\s+.*?rel="stylesheet"\s*/?>\s*',
    ''
  )
}

$serviceMenu = [System.IO.File]::ReadAllText(
  (Join-Path $projectRoot 'service-menu.html')
)

$footerSection = [System.IO.File]::ReadAllText(
  (Join-Path $projectRoot '06-footer.html')
)

$pageStart = @'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#F8F0E5">
  <meta name="apple-mobile-web-app-capable" content="yes">
  <meta name="apple-mobile-web-app-status-bar-style" content="default">
  <meta name="apple-mobile-web-app-title" content="Solar Nails">
  <meta name="description" content="__PAGE_DESCRIPTION__">
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1">
  <meta name="format-detection" content="telephone=yes">
  <title>__PAGE_TITLE__</title>
  <meta property="og:locale" content="en_US">
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="Solar Nails &amp; Lounge">
  <meta property="og:title" content="__PAGE_TITLE__">
  <meta property="og:description" content="__PAGE_DESCRIPTION__">
  <meta property="og:image" content="https://raw.githubusercontent.com/Hieng55/solar/main/images/Solar%20Nails%20%26%20Lounge.jpg">
  <meta property="og:image:type" content="image/jpeg">
  <meta property="og:image:width" content="686">
  <meta property="og:image:height" content="687">
  <meta property="og:image:alt" content="Solar Nails &amp; Lounge in Camarillo, California">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="__PAGE_TITLE__">
  <meta name="twitter:description" content="__PAGE_DESCRIPTION__">
  <meta name="twitter:image" content="https://raw.githubusercontent.com/Hieng55/solar/main/images/Solar%20Nails%20%26%20Lounge.jpg">
  <meta name="twitter:image:alt" content="Solar Nails &amp; Lounge in Camarillo, California">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Forum&amp;family=Jost:wght@300;400;500;600;700&amp;display=swap" rel="stylesheet">
  <link rel="icon" href="images/solar remove background.png" type="image/png">
  <link rel="manifest" href="manifest.webmanifest">
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "NailSalon",
    "name": "Solar Nails & Lounge",
    "image": "https://raw.githubusercontent.com/Hieng55/solar/main/images/Solar%20Nails%20%26%20Lounge.jpg",
    "telephone": "+1-805-384-1122",
    "address": {
      "@type": "PostalAddress",
      "streetAddress": "2125 Pickwick Dr",
      "addressLocality": "Camarillo",
      "addressRegion": "CA",
      "postalCode": "93010",
      "addressCountry": "US"
    },
    "openingHoursSpecification": [
      {
        "@type": "OpeningHoursSpecification",
        "dayOfWeek": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"],
        "opens": "09:00",
        "closes": "19:00"
      }
    ],
    "sameAs": [
      "https://www.facebook.com/solarnailsandlounge2125/",
      "https://www.instagram.com/solarnailsandlounge/"
    ]
  }
  </script>
  <style>
    html {
      scroll-behavior: smooth;
      scroll-padding-top: 84px;
    }

    body {
      margin: 0;
      background: #ddcbb0;
    }

    .site-header {
      position: sticky;
      top: 0;
      z-index: 1000;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 28px;
      min-height: 72px;
      padding: 6px clamp(18px, 5vw, 76px);
      border-bottom: 1px solid rgba(96, 75, 52, 0.12);
      background: rgba(255, 253, 249, 0.94);
      box-shadow: 0 8px 28px rgba(68, 32, 36, 0.08);
      backdrop-filter: blur(16px);
    }

    .site-brand {
      display: inline-flex;
      align-items: center;
      flex: 0 0 auto;
    }

    .site-brand img {
      display: block;
      width: 154px;
      height: 56px;
      object-fit: contain;
    }

    .site-nav {
      display: flex;
      align-items: center;
      justify-content: flex-end;
      gap: clamp(15px, 2.2vw, 34px);
      font: 500 0.82rem/1 'Jost', sans-serif;
      letter-spacing: 0.09em;
      text-transform: uppercase;
    }

    .site-nav a {
      color: #604b34;
      text-decoration: none;
      transition: opacity 180ms ease;
    }

    .site-nav a:hover,
    .site-nav a:focus-visible {
      opacity: 0.62;
    }

    .site-nav .site-call {
      padding: 12px 18px;
      border-radius: 999px;
      color: #ffffff;
      background: #604b34;
    }

    .site-footer {
      padding: 24px;
      color: #f8f0e5;
      background: #604b34;
      text-align: center;
      font: 400 0.9rem/1.6 'Jost', sans-serif;
    }

    .site-footer a {
      color: inherit;
    }

    .mobile-page-menu,
    .app-nav {
      display: none;
    }

    @media (max-width: 820px) {
      html {
        scroll-padding-top: 72px;
      }

      body {
        min-height: 100svh;
        padding-bottom: calc(78px + env(safe-area-inset-bottom));
        background: #f8f0e5;
        -webkit-tap-highlight-color: transparent;
      }

      .site-header {
        position: sticky;
        min-height: 64px;
        flex-direction: row;
        gap: 12px;
        padding: calc(7px + env(safe-area-inset-top)) 16px 7px;
        border-bottom-color: rgba(96, 75, 52, 0.1);
        background: rgba(248, 240, 229, 0.94);
        box-shadow: 0 8px 30px rgba(96, 75, 52, 0.1);
      }

      .site-brand img {
        width: 124px;
        height: 48px;
      }

      .site-nav {
        display: none;
      }

      .mobile-page-menu {
        position: fixed;
        top: calc(10px + env(safe-area-inset-top));
        right: 16px;
        z-index: 4000;
        display: block;
      }

      .mobile-page-menu summary {
        position: relative;
        z-index: 2;
        width: 44px;
        height: 44px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 0;
        border-radius: 50%;
        color: #ffffff;
        background: #604b34;
        box-shadow: 0 9px 22px rgba(96, 75, 52, 0.2);
        cursor: pointer;
        list-style: none;
      }

      .mobile-page-menu summary::-webkit-details-marker {
        display: none;
      }

      .hamburger-icon,
      .hamburger-icon::before,
      .hamburger-icon::after {
        width: 19px;
        height: 2px;
        display: block;
        border-radius: 999px;
        background: currentColor;
        transition: transform 0.22s ease, opacity 0.22s ease;
      }

      .hamburger-icon {
        position: relative;
      }

      .hamburger-icon::before,
      .hamburger-icon::after {
        content: "";
        position: absolute;
        left: 0;
      }

      .hamburger-icon::before { top: -6px; }
      .hamburger-icon::after { top: 6px; }

      .mobile-page-menu[open] .hamburger-icon {
        background: transparent;
      }

      .mobile-page-menu[open] .hamburger-icon::before {
        top: 0;
        transform: rotate(45deg);
      }

      .mobile-page-menu[open] .hamburger-icon::after {
        top: 0;
        transform: rotate(-45deg);
      }

      .mobile-menu-panel {
        position: fixed;
        inset: 0;
        z-index: 1;
        width: 100%;
        min-height: 100dvh;
        display: flex;
        flex-direction: column;
        padding: calc(74px + env(safe-area-inset-top)) 20px calc(22px + env(safe-area-inset-bottom));
        border: 0;
        border-radius: 0;
        background:
          radial-gradient(circle at 92% 8%, rgba(197, 166, 126, 0.42), transparent 28%),
          radial-gradient(circle at 5% 88%, rgba(209, 185, 150, 0.34), transparent 30%),
          linear-gradient(155deg, #f8f0e5, #eadeca 68%, #ddcbb0);
        box-shadow: none;
        backdrop-filter: blur(18px);
        overflow-y: auto;
        animation: mobileMenuIn 0.24s ease both;
      }

      @keyframes mobileMenuIn {
        from { opacity: 0; transform: translateY(-12px); }
        to { opacity: 1; transform: translateY(0); }
      }

      .mobile-menu-glow {
        position: fixed;
        z-index: -1;
        display: block;
        border: 1px solid rgba(96, 75, 52, 0.08);
        border-radius: 50%;
        pointer-events: none;
      }

      .mobile-menu-glow.glow-one { width: 240px; height: 240px; top: -105px; left: -75px; }
      .mobile-menu-glow.glow-two { width: 190px; height: 190px; right: -85px; bottom: 90px; }

      .mobile-menu-brand {
        display: flex;
        align-items: center;
        gap: 14px;
        margin-bottom: 18px;
        padding-right: 52px;
      }

      .mobile-menu-brand img { width: 90px; height: 54px; object-fit: contain; }
      .mobile-menu-brand small { display: block; margin-bottom: 4px; color: #785a36; font: 700 9px/1 "Jost", sans-serif; letter-spacing: 0.16em; text-transform: uppercase; }
      .mobile-menu-brand strong { color: #3e3225; font: 400 18px/1.1 "Forum", serif; }

      .mobile-menu-intro { margin-bottom: 14px; }
      .mobile-menu-intro > span { display: inline-flex; align-items: center; gap: 9px; color: #785a36; font: 700 9px/1 "Jost", sans-serif; letter-spacing: 0.18em; text-transform: uppercase; }
      .mobile-menu-intro > span::before { content: ""; width: 25px; height: 1px; background: currentColor; }
      .mobile-menu-intro h2 { margin: 8px 0 0; color: #3e3225; font: 400 29px/1 "Forum", serif; letter-spacing: -0.02em; }

      .mobile-menu-links { display: grid; gap: 7px; }

      .mobile-menu-links a {
        position: relative;
        min-height: 61px;
        display: grid;
        grid-template-columns: 34px 1fr auto;
        align-items: center;
        gap: 10px;
        padding: 8px 15px 8px 11px;
        border: 1px solid rgba(96, 75, 52, 0.1);
        border-radius: 20px;
        color: #3e3225;
        background: rgba(248, 240, 229, 0.56);
        box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.42);
        text-decoration: none;
        opacity: 0;
        transform: translateY(10px);
        animation: mobileLinkIn 0.35s ease forwards;
      }

      .mobile-menu-links a:nth-child(1) { animation-delay: 0.05s; }
      .mobile-menu-links a:nth-child(2) { animation-delay: 0.09s; }
      .mobile-menu-links a:nth-child(3) { animation-delay: 0.13s; }
      .mobile-menu-links a:nth-child(4) { animation-delay: 0.17s; }
      .mobile-menu-links a:nth-child(5) { animation-delay: 0.21s; }

      @keyframes mobileLinkIn { to { opacity: 1; transform: translateY(0); } }

      .mobile-menu-links a > small { width: 34px; height: 34px; display: inline-flex; align-items: center; justify-content: center; border-radius: 50%; color: #604b34; background: #ddcbb0; font: 700 9px/1 "Jost", sans-serif; }
      .mobile-menu-links a > span { min-width: 0; }
      .mobile-menu-links a strong { display: block; margin-bottom: 4px; font: 400 21px/0.95 "Forum", serif; }
      .mobile-menu-links a em { display: block; color: #786e62; font: 500 9px/1 "Jost", sans-serif; letter-spacing: 0.05em; text-transform: uppercase; }

      .mobile-menu-links a::after { content: ""; width: 8px; height: 8px; border-top: 1.5px solid currentColor; border-right: 1.5px solid currentColor; color: #c5a67e; transform: rotate(45deg); }
      .mobile-menu-links a:hover, .mobile-menu-links a:focus-visible { color: #ffffff; background: #604b34; }
      .mobile-menu-links a:hover small, .mobile-menu-links a:focus-visible small { color: #604b34; background: #f8f0e5; }
      .mobile-menu-links a:hover em, .mobile-menu-links a:focus-visible em { color: #eadeca; }

      .mobile-menu-actions { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-top: auto; padding-top: 16px; }
      .mobile-menu-actions a { min-height: 54px; display: flex; align-items: center; justify-content: center; border-radius: 18px; font: 700 12px/1 "Jost", sans-serif; letter-spacing: 0.1em; text-decoration: none; text-transform: uppercase; }
      .mobile-menu-call { color: #ffffff; background: #604b34; }
      .mobile-menu-direction { border: 1px solid rgba(96, 75, 52, 0.2); color: #604b34; background: rgba(248, 240, 229, 0.58); }

      .mobile-page-menu[open] + .app-nav {
        opacity: 0;
        pointer-events: none;
      }

      body:has(.mobile-page-menu[open]) {
        overflow: hidden;
      }

      .app-nav {
        position: fixed;
        left: 10px;
        right: 10px;
        bottom: calc(8px + env(safe-area-inset-bottom));
        z-index: 2000;
        display: grid;
        grid-template-columns: repeat(6, 1fr);
        min-height: 66px;
        padding: 6px;
        border: 1px solid rgba(96, 75, 52, 0.12);
        border-radius: 24px;
        background: rgba(248, 240, 229, 0.95);
        box-shadow: 0 14px 40px rgba(62, 50, 37, 0.2);
        backdrop-filter: blur(18px);
      }

      .app-nav a {
        min-width: 0;
        min-height: 54px;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-direction: column;
        gap: 4px;
        border-radius: 18px;
        color: #786e62;
        font: 600 9px/1 "Jost", sans-serif;
        letter-spacing: 0.02em;
        text-decoration: none;
      }

      .app-nav svg {
        width: 21px;
        height: 21px;
        fill: none;
        stroke: currentColor;
        stroke-linecap: round;
        stroke-linejoin: round;
        stroke-width: 1.8;
      }

      body[data-page="home"] .app-nav a[data-page="home"],
      body[data-page="about"] .app-nav a[data-page="about"],
      body[data-page="services"] .app-nav a[data-page="services"],
      body[data-page="reviews"] .app-nav a[data-page="reviews"],
      body[data-page="gallery"] .app-nav a[data-page="gallery"],
      body[data-page="contact"] .app-nav a[data-page="contact"] {
        color: #ffffff;
        background: #604b34;
      }

      .site-footer {
        padding: 24px 20px calc(28px + env(safe-area-inset-bottom));
        font-size: 0.82rem;
      }
    }
  </style>
</head>
<body data-page="home">
  <header class="site-header">
    <a class="site-brand" href="#home" aria-label="Solar Nails &amp; Lounge home">
      <img src="images/solar remove background.png" alt="Solar Nails &amp; Lounge" width="717" height="482" decoding="async">
    </a>
    <nav class="site-nav" aria-label="Primary navigation">
      <a href="#home">Home</a>
      <a href="#about">About</a>
      <a href="#service-categories">Services</a>
      <a href="#reviews">Reviews</a>
      <a href="#gallery">Gallery</a>
      <a href="#contact">Contact</a>
      <a class="site-call" href="tel:+18053841122">Call Now</a>
    </nav>
  </header>
  <details class="mobile-page-menu">
      <summary aria-label="Open page menu"><span class="hamburger-icon" aria-hidden="true"></span></summary>
      <div class="mobile-menu-panel">
        <span class="mobile-menu-glow glow-one" aria-hidden="true"></span>
        <span class="mobile-menu-glow glow-two" aria-hidden="true"></span>
        <div class="mobile-menu-brand">
          <img src="images/solar remove background.png" alt="" width="717" height="482" decoding="async">
          <div><small>Solar Nails &amp; Lounge</small><strong>Beauty, softly elevated.</strong></div>
        </div>
        <div class="mobile-menu-intro">
          <span>Explore</span>
          <h2>Where would you like to go?</h2>
        </div>
        <nav class="mobile-menu-links" aria-label="Mobile page menu">
          <a href="index.html#home"><small>01</small><span><strong>Home</strong><em>Welcome &amp; highlights</em></span></a>
          <a href="about.html"><small>02</small><span><strong>About</strong><em>Our salon story</em></span></a>
          <a href="services.html"><small>03</small><span><strong>Services</strong><em>Menu &amp; pricing</em></span></a>
          <a href="reviews.html"><small>04</small><span><strong>Reviews</strong><em>Guest experiences</em></span></a>
          <a href="gallery.html"><small>05</small><span><strong>Gallery</strong><em>Fresh nail inspiration</em></span></a>
          <a href="contact.html"><small>06</small><span><strong>Contact</strong><em>Visit &amp; connect</em></span></a>
        </nav>
        <div class="mobile-menu-actions">
          <a class="mobile-menu-call" href="tel:+18053841122">Call Now</a>
          <a class="mobile-menu-direction" href="https://maps.google.com/?cid=12135291861864488612" target="_blank" rel="noopener">Direction</a>
        </div>
      </div>
  </details>
  <nav class="app-nav" aria-label="Mobile app navigation">
    <a href="index.html#home" data-page="home"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="m3 11 9-8 9 8v9a1 1 0 0 1-1 1h-5v-6H9v6H4a1 1 0 0 1-1-1z"/></svg><span>Home</span></a>
    <a href="about.html" data-page="about"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7h.01"/></svg><span>About</span></a>
    <a href="services.html" data-page="services"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 5h16M4 12h16M4 19h16"/><circle cx="7" cy="5" r="1"/><circle cx="16" cy="12" r="1"/><circle cx="10" cy="19" r="1"/></svg><span>Services</span></a>
    <a href="reviews.html" data-page="reviews"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="m12 3 2.7 5.5 6.1.9-4.4 4.3 1 6.1-5.4-2.9-5.4 2.9 1-6.1-4.4-4.3 6.1-.9z"/></svg><span>Reviews</span></a>
    <a href="gallery.html" data-page="gallery"><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="4" width="18" height="16" rx="2"/><circle cx="9" cy="9" r="2"/><path d="m5 18 5-5 3 3 2-2 4 4"/></svg><span>Gallery</span></a>
    <a href="contact.html" data-page="contact"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M21 15a4 4 0 0 1-4 4H8l-5 3V7a4 4 0 0 1 4-4h10a4 4 0 0 1 4 4z"/></svg><span>Contact</span></a>
  </nav>
  <main>
'@

$pageEnd = @'
  </main>
</body>
</html>
'@

function Get-PageStart {
  param(
    [Parameter(Mandatory)]
    [string]$Title,
    [Parameter(Mandatory)]
    [string]$PageKey,
    [Parameter(Mandatory)]
    [string]$Description
  )

  $result = $pageStart.Replace('__PAGE_TITLE__', $Title)
  $result = $result.Replace('__PAGE_DESCRIPTION__', $Description)
  $result = $result.Replace('href="#home"', 'href="index.html#home"')
  $result = $result.Replace('href="#about"', 'href="about.html"')
  $result = $result.Replace('href="#service-categories"', 'href="services.html"')
  $result = $result.Replace('href="#reviews"', 'href="reviews.html"')
  $result = $result.Replace('href="#gallery"', 'href="gallery.html"')
  $result = $result.Replace('href="#contact"', 'href="contact.html"')
  $result = $result.Replace('<body data-page="home">', ('<body data-page="' + $PageKey + '">'))
  return $result
}

$indexDescription = 'Solar Nails &amp; Lounge is a nail salon in Camarillo, CA offering manicures, pedicures, nail enhancements, waxing and custom nail art. Call (805) 384-1122.'
$indexStart = Get-PageStart -Title 'Solar Nails &amp; Lounge | Nail Salon in Camarillo, CA' -PageKey 'home' -Description $indexDescription
$document = $indexStart + "`r`n" + ($sections -join "`r`n`r`n") + "`r`n" + $footerSection + "`r`n" + $pageEnd
[System.IO.File]::WriteAllText(
  (Join-Path $projectRoot 'index.html'),
  $document,
  [System.Text.UTF8Encoding]::new($false)
)

$standalonePages = @(
  @{ File = 'about.html'; Key = 'about'; Title = 'About Our Camarillo Nail Salon | Solar Nails &amp; Lounge'; Description = 'Meet Solar Nails &amp; Lounge, a welcoming nail salon in Camarillo focused on thoughtful care, modern nail artistry and a relaxing guest experience.'; Section = $sections[1] },
  @{ File = 'services.html'; Key = 'services'; Title = 'Nail Services &amp; Prices in Camarillo | Solar Nails &amp; Lounge'; Description = 'Explore manicure, pedicure, acrylic, Gel-X, dip powder, waxing and beauty service prices at Solar Nails &amp; Lounge in Camarillo, California.'; Section = $serviceMenu },
  @{ File = 'reviews.html'; Key = 'reviews'; Title = 'Client Reviews | Solar Nails &amp; Lounge Camarillo'; Description = 'Read guest reviews for Solar Nails &amp; Lounge in Camarillo and discover why clients choose us for manicures, pedicures and custom nail designs.'; Section = $sections[3] },
  @{ File = 'gallery.html'; Key = 'gallery'; Title = 'Nail Art Gallery | Solar Nails &amp; Lounge Camarillo'; Description = 'Browse recent manicures and custom nail art from Solar Nails &amp; Lounge in Camarillo, including gold details, gems, florals and elegant finishes.'; Section = $sections[4] },
  @{ File = 'contact.html'; Key = 'contact'; Title = 'Contact Solar Nails &amp; Lounge | Camarillo, CA'; Description = 'Visit Solar Nails &amp; Lounge at 2125 Pickwick Dr in Camarillo, CA. View salon hours, get directions or call (805) 384-1122 to book.'; Section = $sections[5] }
)

foreach ($page in $standalonePages) {
  $standaloneStart = Get-PageStart -Title $page.Title -PageKey $page.Key -Description $page.Description
  $standaloneSection = $page.Section
  if ($standaloneSection -notmatch '<h1(?:\s|>)') {
    $primaryHeading = [regex]::new('(?s)<h2(?<attrs>[^>]*)>(?<content>.*?)</h2>')
    $standaloneSection = $primaryHeading.Replace($standaloneSection, '<h1${attrs}>${content}</h1>', 1)
    $standaloneSection = $standaloneSection.Replace('.vip-about-heading h2', '.vip-about-heading :is(h1, h2)')
    $standaloneSection = $standaloneSection.Replace('.vip-review-heading h2', '.vip-review-heading :is(h1, h2)')
    $standaloneSection = $standaloneSection.Replace('.solar-gallery__heading h2', '.solar-gallery__heading :is(h1, h2)')
    $standaloneSection = $standaloneSection.Replace('.vip-contact-heading h2', '.vip-contact-heading :is(h1, h2)')
  }
  $standaloneDocument = $standaloneStart + "`r`n" + $standaloneSection + "`r`n" + $footerSection + "`r`n" + $pageEnd
  [System.IO.File]::WriteAllText(
    (Join-Path $projectRoot $page.File),
    $standaloneDocument,
    [System.Text.UTF8Encoding]::new($false)
  )
}

Write-Output 'Built the full homepage and five standalone section pages.'
