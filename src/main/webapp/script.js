const products = [
  {id:1,name:"The Everyday Leather Tote",category:"Fashion",price:89,old:119,rating:4.9,reviews:128,tag:"BESTSELLER",image:"https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=760&q=85"},
  {id:2,name:"Studio Wireless Headphones",category:"Tech",price:149,old:189,rating:4.8,reviews:96,tag:"POPULAR",image:"https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=760&q=85"},
  {id:3,name:"Minimal Ceramic Table Set",category:"Home",price:54,old:69,rating:4.7,reviews:74,tag:"NEW IN",image:"https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?auto=format&fit=crop&w=760&q=85"},
  {id:4,name:"Classic Everyday Sneakers",category:"Fashion",price:78,old:99,rating:4.9,reviews:211,tag:"",image:"https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=760&q=85"},
  {id:5,name:"Sculpted Desk Lamp",category:"Home",price:64,old:82,rating:4.6,reviews:58,tag:"SALE",image:"https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=760&q=85"},
  {id:6,name:"Modern Timepiece",category:"Accessories",price:125,old:159,rating:4.8,reviews:87,tag:"LIMITED",image:"https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=760&q=85"},
  {id:7,name:"Compact Instant Camera",category:"Tech",price:99,old:129,rating:4.7,reviews:103,tag:"TRENDING",image:"https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=760&q=85"},
  {id:8,name:"Soft Knit Weekend Throw",category:"Home",price:48,old:65,rating:4.9,reviews:142,tag:"",image:"https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=760&q=85"}
];
const categories = [
  {name:"Fashion",icon:"fa-shirt",note:"Style essentials"},
  {name:"Tech",icon:"fa-headphones",note:"Smart everyday"},
  {name:"Accessories",icon:"fa-gem",note:"Finishing touches"},
  {name:"Home",icon:"fa-house",note:"Make it yours"},
  {name:"Beauty",icon:"fa-spa",note:"Feel-good finds"},
  {name:"Gifts",icon:"fa-gift",note:"Made to delight"}
];
let activeFilter="All";
let wishlist=new Set();
let cart=new Map();
let toastTimer;
const $ = (selector) => document.querySelector(selector);
const productGrid=$("#productGrid");
const searchInput=$("#searchInput");
const money=(amount)=>"$"+amount.toFixed(2);
function showToast(message){const toast=$("#toast");toast.textContent=message;toast.classList.add("show");clearTimeout(toastTimer);toastTimer=setTimeout(()=>toast.classList.remove("show"),2300);}
function renderCategories(){
  $("#categoryGrid").innerHTML=categories.map((category)=>'<button class="category-card" data-category="'+category.name+'"><span class="category-icon"><i class="fa-solid '+category.icon+'"></i></span><span><strong>'+category.name+'</strong><small>'+category.note+'</small></span><i class="fa-solid fa-arrow-up-right category-arrow"></i></button>').join("");
}
function renderProducts(){
  let list=products.filter((product)=>(activeFilter==="All"||product.category===activeFilter)&&(product.name+" "+product.category).toLowerCase().includes(searchInput.value.trim().toLowerCase()));
  const sort=$("#sortSelect").value;
  if(sort==="low")list.sort((a,b)=>a.price-b.price);
  if(sort==="high")list.sort((a,b)=>b.price-a.price);
  $("#resultCount").textContent="Showing "+list.length+" of "+products.length+" finds";
  if(!list.length){productGrid.innerHTML='<div class="empty-state"><i class="fa-solid fa-magnifying-glass"></i><h3>No finds this time.</h3><p>Try another search or choose a different category.</p></div>';return;}
  productGrid.innerHTML=list.map((product)=>'<article class="product-card"><div class="product-image"><img src="'+product.image+'" alt="'+product.name+'" loading="lazy">'+(product.tag?'<span class="product-badge '+(product.tag==="SALE"?"":"neutral")+'">'+product.tag+'</span>':"")+'<button class="wish-button '+(wishlist.has(product.id)?"active":"")+'" data-wish="'+product.id+'" aria-label="'+(wishlist.has(product.id)?"Remove from":"Add to")+' wishlist"><i class="'+(wishlist.has(product.id)?"fa-solid":"fa-regular")+' fa-heart"></i></button></div><div class="product-info"><div class="product-category">'+product.category+'</div><div class="product-name">'+product.name+'</div><div class="product-rating">★★★★★ <span>'+product.rating+' · '+product.reviews+' reviews</span></div><div class="product-bottom"><div class="product-price">'+money(product.price)+' <del>'+money(product.old)+'</del></div><button class="add-button" data-add="'+product.id+'"><i class="fa-solid fa-plus"></i> Add to bag</button></div></div></article>').join("");
}
function setFilter(filter){
  activeFilter=filter;
  document.querySelectorAll("[data-filter]").forEach((button)=>button.classList.toggle("active",button.dataset.filter===filter));
  document.querySelectorAll("[data-category]").forEach((button)=>button.classList.toggle("active",button.dataset.category===filter));
  renderProducts();
}
function updateCart(){
  let count=0,total=0;
  cart.forEach((quantity,id)=>{const product=products.find((item)=>item.id===id);if(product){count+=quantity;total+=product.price*quantity;}});
  $("#cartCount").textContent=count;
  $("#drawerCount").textContent="("+count+")";
  $("#cartTotal").textContent=money(total);
  $("#cartItems").innerHTML=count?Array.from(cart.entries()).map(([id,quantity])=>{const product=products.find((item)=>item.id===id);return '<div class="cart-line"><img src="'+product.image+'" alt=""><div><h4>'+product.name+'</h4><small>'+product.category+'</small><div class="quantity-controls"><button data-qty="-1" data-id="'+id+'" aria-label="Decrease quantity">−</button><span>'+quantity+'</span><button data-qty="1" data-id="'+id+'" aria-label="Increase quantity">+</button><button class="remove-item" data-remove="'+id+'">Remove</button></div></div><strong>'+money(product.price*quantity)+'</strong></div>';}).join(""):'<div class="drawer-empty"><i class="fa-solid fa-bag-shopping"></i><h3>Your bag is taking a breather.</h3><p>Find something that feels like you.</p><button class="button button-dark" id="continueShopping">Explore the collection</button></div>';
}
function addToCart(id){cart.set(id,(cart.get(id)||0)+1);updateCart();showToast(products.find((item)=>item.id===id).name+" added to your bag.");}
function openDrawer(){$("#cartDrawer").classList.add("open");$("#drawerBackdrop").classList.add("open");$("#cartDrawer").setAttribute("aria-hidden","false");document.body.classList.add("drawer-open");}
function closeDrawer(){$("#cartDrawer").classList.remove("open");$("#drawerBackdrop").classList.remove("open");$("#cartDrawer").setAttribute("aria-hidden","true");document.body.classList.remove("drawer-open");}
$("#categoryGrid").addEventListener("click",(event)=>{const button=event.target.closest("[data-category]");if(button){setFilter(button.dataset.category);$("#products").scrollIntoView({behavior:"smooth"});}});
$("#filters").addEventListener("click",(event)=>{const button=event.target.closest("[data-filter]");if(button)setFilter(button.dataset.filter);});
productGrid.addEventListener("click",(event)=>{const add=event.target.closest("[data-add]");const wish=event.target.closest("[data-wish]");if(add)addToCart(Number(add.dataset.add));if(wish){const id=Number(wish.dataset.wish);wishlist.has(id)?wishlist.delete(id):wishlist.add(id);$("#wishlistCount").textContent=wishlist.size;renderProducts();showToast(wishlist.has(id)?"Saved to your wishlist.":"Removed from your wishlist.");}});
searchInput.addEventListener("input",renderProducts);
$("#sortSelect").addEventListener("change",renderProducts);
$("#clearFilters").addEventListener("click",()=>{searchInput.value="";$("#sortSelect").value="featured";setFilter("All");});
$("#wishlistTop").addEventListener("click",()=>{const saved=products.filter((product)=>wishlist.has(product.id));activeFilter="All";searchInput.value="";$("#filters").querySelectorAll("button").forEach((button)=>button.classList.toggle("active",button.dataset.filter==="All"));productGrid.innerHTML=saved.length?saved.map((product)=>'<article class="product-card"><div class="product-image"><img src="'+product.image+'" alt="'+product.name+'"></div><div class="product-info"><div class="product-category">'+product.category+'</div><div class="product-name">'+product.name+'</div><div class="product-bottom"><div class="product-price">'+money(product.price)+'</div><button class="add-button" data-add="'+product.id+'"><i class="fa-solid fa-plus"></i> Add to bag</button></div></div></article>').join(""):'<div class="empty-state"><i class="fa-regular fa-heart"></i><h3>Your wishlist starts here.</h3><p>Tap the heart on anything that catches your eye.</p></div>';$("#resultCount").textContent=saved.length+" saved finds";$("#products").scrollIntoView({behavior:"smooth"});});
$("#cartButton").addEventListener("click",openDrawer);
$("#closeDrawer").addEventListener("click",closeDrawer);
$("#drawerBackdrop").addEventListener("click",closeDrawer);
$("#cartItems").addEventListener("click",(event)=>{const qty=event.target.closest("[data-qty]");const remove=event.target.closest("[data-remove]");if(qty){const id=Number(qty.dataset.id);const next=(cart.get(id)||0)+Number(qty.dataset.qty);if(next<=0)cart.delete(id);else cart.set(id,next);updateCart();}if(remove){cart.delete(Number(remove.dataset.remove));updateCart();}if(event.target.closest("#continueShopping"))closeDrawer();});
$("#dealButton").addEventListener("click",()=>{addToCart(2);openDrawer();});
$("#checkoutButton").addEventListener("click",()=>showToast("Checkout is a demo feature and is not connected yet."));
$("#newsletterForm").addEventListener("submit",(event)=>{event.preventDefault();const email=$("#newsletterEmail");if(!email.checkValidity()){email.reportValidity();return;}$("#newsletterMessage").textContent="You're on the list. Keep an eye on your inbox!";email.value="";});
const mobileNav=$("#mobileNav");
$("#menuToggle").addEventListener("click",()=>{const open=mobileNav.classList.toggle("open");$("#menuToggle").innerHTML='<i class="fa-solid '+(open?"fa-xmark":"fa-bars")+'"></i>';$("#menuToggle").setAttribute("aria-label",open?"Close navigation":"Open navigation");});
mobileNav.querySelectorAll("a").forEach((link)=>link.addEventListener("click",()=>{mobileNav.classList.remove("open");$("#menuToggle").innerHTML='<i class="fa-solid fa-bars"></i>';$("#menuToggle").setAttribute("aria-label","Open navigation");}));
document.addEventListener("keydown",(event)=>{if((event.metaKey||event.ctrlKey)&&event.key.toLowerCase()==="k"){event.preventDefault();searchInput.focus();}if(event.key==="Escape")closeDrawer();});
const themeToggle=$("#themeToggle");
function applyTheme(theme){document.documentElement.dataset.theme=theme;themeToggle.innerHTML='<i class="fa-regular '+(theme==="dark"?"fa-sun":"fa-moon")+'"></i>';themeToggle.setAttribute("aria-label",theme==="dark"?"Switch to light theme":"Switch to dark theme");document.querySelector('meta[name="theme-color"]').content=theme==="dark"?"#101811":"#f5f5ef";}
let savedTheme=null;try{savedTheme=localStorage.getItem("nexusshop-theme");}catch(error){}
applyTheme(savedTheme||(window.matchMedia("(prefers-color-scheme: dark)").matches?"dark":"light"));
themeToggle.addEventListener("click",()=>{const next=document.documentElement.dataset.theme==="dark"?"light":"dark";applyTheme(next);try{localStorage.setItem("nexusshop-theme",next);}catch(error){}});
document.addEventListener("click",(event)=>{if(event.target.closest("#wishlistTop"))return;});
$("#year").textContent=new Date().getFullYear();
renderCategories();renderProducts();updateCart();
