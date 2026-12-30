<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <meta name="theme-color" content="#f5f5ef">
  <meta name="description" content="NexusShop — thoughtfully chosen essentials for everyday living.">
  <title>NexusShop — Good things, thoughtfully found</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Manrope:wght@500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
  <link rel="stylesheet" href="styles.css">
</head>
<body>
  <div class="topline"><span>THE EVERYDAY EDIT</span><span>Complimentary delivery on orders over $50</span><a href="#products">Explore the collection <i class="fa-solid fa-arrow-right"></i></a></div>
  <header class="site-header">
    <div class="container header-inner">
      <button class="mobile-menu icon-button" id="menuToggle" aria-label="Open navigation"><i class="fa-solid fa-bars"></i></button>
      <a class="brand" href="#home" aria-label="NexusShop home"><span class="brand-mark">n.</span><span>NEXUS<span class="brand-light">SHOP</span></span></a>
      <nav class="desktop-nav" aria-label="Main navigation">
        <a href="#home" class="nav-active">Home</a><a href="#categories">Discover</a><a href="#products">Shop all</a><a href="#story">The journal</a>
      </nav>
      <div class="header-actions">
        <label class="search-box"><i class="fa-solid fa-magnifying-glass"></i><input id="searchInput" type="search" placeholder="Search the good stuff…" aria-label="Search products"><kbd>⌘ K</kbd></label>
        <button class="icon-button theme-button" id="themeToggle" aria-label="Toggle colour theme" title="Toggle theme"><i class="fa-regular fa-moon"></i></button>
        <button class="icon-button" id="wishlistTop" aria-label="View wishlist"><i class="fa-regular fa-heart"></i><span class="action-dot" id="wishlistCount">0</span></button>
        <button class="bag-button" id="cartButton" aria-label="Open shopping bag"><i class="fa-solid fa-bag-shopping"></i><span>Bag</span><b id="cartCount">0</b></button>
      </div>
    </div>
    <nav class="mobile-nav" id="mobileNav" aria-label="Mobile navigation"><a href="#home">Home</a><a href="#categories">Discover</a><a href="#products">Shop all</a><a href="#story">The journal</a></nav>
  </header>

  <div class="welcome-offer" role="note"><span class="offer-tag">WELCOME OFFER</span><span>Get <strong>70% OFF</strong> on your first order</span><a href="#products">Shop now <i class="fa-solid fa-arrow-right"></i></a></div>

<main id="home">
    <section class="hero">
      <div class="container hero-shell">
        <div class="hero-copy">
          <div class="eyebrow"><span class="eyebrow-line"></span> GOOD DESIGN. GOOD ENERGY.</div>
          <h1>Make space<br>for <em>better</em><br>everyday.</h1>
          <p>Thoughtful essentials, considered details and little things that make a big difference. Find your next favourite right here.</p>
          <div class="hero-actions"><a class="button button-dark" href="#products">Shop the collection <i class="fa-solid fa-arrow-up-right"></i></a><a class="text-link" href="#story">Our point of view <i class="fa-solid fa-arrow-right"></i></a></div>
          <div class="hero-proof"><div class="avatar-stack"><span>J</span><span>M</span><span>A</span><span>+</span></div><div><strong>Loved by curious people</strong><small>Good finds. Happier everyday.</small></div></div>
        </div>
        <div class="hero-visual">
          <img src="https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1200&q=88" alt="A curated selection of contemporary fashion" fetchpriority="high">
          <div class="visual-stamp"><span>THE</span><strong>GOOD<br>THINGS<br>CLUB</strong><i class="fa-solid fa-sparkles"></i></div>
          <div class="floating-note"><span class="note-icon"><i class="fa-solid fa-leaf"></i></span><span><b>Less ordinary.</b><small>More you, every day.</small></span></div>
        </div>
        <div class="hero-index"><span>01</span><span class="index-rule"></span><span>CURATED FOR LIVING</span></div>
      </div>
    </section>

    <section class="trust-strip"><div class="container trust-grid">
      <div><i class="fa-solid fa-box-open"></i><span><b>Thoughtfully packed</b><small>A little joy at your door</small></span></div>
      <div><i class="fa-solid fa-arrow-rotate-left"></i><span><b>Easy-going returns</b><small>30 days to decide</small></span></div>
      <div><i class="fa-solid fa-lock"></i><span><b>Secure by design</b><small>Your details stay yours</small></span></div>
      <div><i class="fa-solid fa-message"></i><span><b>Real human help</b><small>Here when you need us</small></span></div>
    </div></section>

    <section class="section categories-section" id="categories"><div class="container">
      <div class="section-heading"><div><span class="section-kicker">A GOOD PLACE TO START</span><h2>Find your kind of <em>good.</em></h2><p>Little corners of the collection, made easy to explore.</p></div><a class="underlined-link" href="#products">View everything <i class="fa-solid fa-arrow-right"></i></a></div>
      <div class="category-grid" id="categoryGrid"></div>
    </div></section>

    <section class="section products-section" id="products"><div class="container">
      <div class="section-heading product-heading"><div><span class="section-kicker">THE CURRENT FAVOURITES</span><h2>Good things, <em>right now.</em></h2><p>Our most-loved pieces and new discoveries, all in one place.</p></div><div class="product-heading-aside"><span class="live-dot"></span><span>THE LATEST EDIT</span></div></div>
      <div class="shop-toolbar"><div class="filter-list" id="filters" aria-label="Filter products">
        <button class="filter-chip active" data-filter="All">Everything <span>08</span></button><button class="filter-chip" data-filter="Fashion">Style</button><button class="filter-chip" data-filter="Tech">Tech</button><button class="filter-chip" data-filter="Accessories">Accessories</button><button class="filter-chip" data-filter="Home">Home</button>
      </div><label class="sort-control"><span>Sort by</span><select id="sortSelect" aria-label="Sort products"><option value="featured">Featured</option><option value="low">Price: low to high</option><option value="high">Price: high to low</option></select></label></div>
      <div class="products-grid" id="productGrid" aria-live="polite"></div>
      <div class="products-foot"><span id="resultCount">Showing all finds</span><button class="underlined-link" id="clearFilters">Clear filters <i class="fa-solid fa-arrow-rotate-left"></i></button></div>
    </div></section>

    <section class="editorial-section" id="story"><div class="container editorial-layout">
      <div class="editorial-image editorial-image-one"><img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=1100&q=85" alt="Modern everyday fashion" loading="lazy"><span class="image-label">01 / PERSONAL STYLE</span></div>
      <div class="editorial-copy"><span class="section-kicker">A LITTLE LESS, A LOT BETTER</span><h2>Keep what<br>makes you <em>feel good.</em></h2><p>We believe the best things aren't about having more. They're about finding the pieces that fit your life, bring a little joy and stay with you for the long run.</p><a class="button button-outline" href="#products">Explore our edit <i class="fa-solid fa-arrow-up-right"></i></a><span class="editorial-aside">GOOD TASTE IS PERSONAL. THAT'S THE POINT.</span></div>
      <div class="editorial-image editorial-image-two"><img src="https://images.unsplash.com/photo-1494438639946-1ebd1d20bf85?auto=format&fit=crop&w=1000&q=85" alt="Warm, considered home interior" loading="lazy"><span class="image-label">02 / SLOWER LIVING</span></div>
    </div></section>

    <section class="feature-section"><div class="container feature-card">
      <div class="feature-copy"><span class="section-kicker">THE ONE TO KNOW</span><span class="feature-label">THIS WEEK'S PICK</span><h2>A little tech.<br>A lot of <em>possibility.</em></h2><p>Meet the everyday upgrade that makes work, play and everything in between feel effortless.</p><div class="feature-price"><strong>$999</strong><del>$1,199</del><span>Save 17%</span></div><button class="button button-dark" id="dealButton">Add this pick to bag <i class="fa-solid fa-arrow-right"></i></button><small class="feature-footnote">A featured item from the NexusShop edit.</small></div>
      <div class="feature-image"><img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1100&q=88" alt="Premium laptop on a desk" loading="lazy"><span class="feature-image-tag">THE EVERYDAY UPGRADE <i class="fa-solid fa-arrow-up-right"></i></span></div>
    </div></section>

    <section class="section voices-section" id="reviews"><div class="container">
      <div class="section-heading"><div><span class="section-kicker">KIND WORDS, REAL PEOPLE</span><h2>Good finds. <em>Good feelings.</em></h2><p>A few notes from people who found something they love.</p></div><div class="review-score"><strong>4.9</strong><span>★★★★★</span><small>Community rating</small></div></div>
      <div class="review-grid">
        <article class="review-card"><div class="review-stars">★★★★★</div><blockquote>“A genuinely lovely shopping experience. The pieces feel considered, the site is easy to use and my order arrived beautifully packed.”</blockquote><div class="review-person"><span>OB</span><div><b>Olivia B.</b><small>Verified customer</small></div></div></article>
        <article class="review-card review-featured"><div class="review-stars">★★★★★</div><blockquote>“Finally, a store where I can browse without feeling overwhelmed. Found exactly what I didn't know I was looking for.”</blockquote><div class="review-person"><span>JW</span><div><b>James W.</b><small>Verified customer</small></div></div></article>
        <article class="review-card"><div class="review-stars">★★★★★</div><blockquote>“Beautiful details, great quality and a refreshingly simple experience. I've already sent the link to my friends.”</blockquote><div class="review-person"><span>SC</span><div><b>Sophia C.</b><small>Verified customer</small></div></div></article>
      </div>
    </div></section>

    <section class="newsletter-section"><div class="container newsletter-card"><div class="newsletter-mark">n.</div><div class="newsletter-copy"><span class="section-kicker">A NOTE FROM US TO YOU</span><h2>A little good in<br>your <em>inbox.</em></h2><p>New finds, fresh ideas and 10% off your first order. No noise, promise.</p></div><form id="newsletterForm" class="newsletter-form"><label for="newsletterEmail">YOUR EMAIL ADDRESS</label><div class="newsletter-input"><input id="newsletterEmail" type="email" placeholder="you@example.com" required><button type="submit" aria-label="Subscribe"><i class="fa-solid fa-arrow-right"></i></button></div><small id="newsletterMessage" role="status">By subscribing, you agree to receive occasional updates.</small></form></div></section>
  </main>

  <footer class="site-footer"><div class="container">
    <div class="footer-main"><div class="footer-brand-block"><a class="brand footer-brand" href="#home"><span class="brand-mark">n.</span><span>NEXUS<span class="brand-light">SHOP</span></span></a><p>Good things for the everyday.<br>Thoughtfully found, ready to be yours.</p><div class="social-links"><a href="#home" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a><a href="#home" aria-label="Pinterest"><i class="fa-brands fa-pinterest-p"></i></a><a href="#home" aria-label="TikTok"><i class="fa-brands fa-tiktok"></i></a></div></div>
      <div class="footer-column"><b>EXPLORE</b><a href="#products">New & noteworthy</a><a href="#categories">Shop categories</a><a href="#story">Our philosophy</a><a href="#deals">The weekly pick</a></div>
      <div class="footer-column"><b>HERE TO HELP</b><a href="#reviews">Customer notes</a><a href="mailto:hello@nexusshop.example">Get in touch</a><a href="#home">Delivery & returns</a><a href="#home">FAQs</a></div>
      <div class="footer-column footer-note"><b>STAY IN THE KNOW</b><p>Good things are better when shared. Follow along for fresh finds and everyday inspiration.</p><a href="#newsletterForm">Join the good things club <i class="fa-solid fa-arrow-up-right"></i></a></div>
    </div>
    <div class="footer-bottom"><span>© <span id="year"></span> NexusShop. Made for the everyday.</span><span>Thoughtfully found <i class="fa-solid fa-heart"></i></span></div>
  </div></footer>

  <div class="drawer-backdrop" id="drawerBackdrop"></div>
  <aside class="cart-drawer" id="cartDrawer" aria-label="Shopping bag" aria-hidden="true"><div class="drawer-header"><div><span class="section-kicker">YOUR GOOD FINDS</span><h2>Your bag <span id="drawerCount">(0)</span></h2></div><button class="icon-button" id="closeDrawer" aria-label="Close bag"><i class="fa-solid fa-xmark"></i></button></div><div class="drawer-content" id="cartItems"><div class="drawer-empty"><i class="fa-solid fa-bag-shopping"></i><h3>Your bag is taking a breather.</h3><p>Find something that feels like you.</p><button class="button button-dark" id="continueShopping">Explore the collection</button></div></div><div class="drawer-footer"><div class="drawer-total"><span>Subtotal</span><strong id="cartTotal">$0.00</strong></div><p>Shipping and taxes calculated at checkout.</p><button class="button button-dark checkout-button" id="checkoutButton">Continue to checkout <i class="fa-solid fa-arrow-right"></i></button><small>Demo storefront — checkout is not connected.</small></div></aside>
  <div class="toast" id="toast" role="status" aria-live="polite"></div>
  <script src="script.js" defer></script>
</body>
</html>
