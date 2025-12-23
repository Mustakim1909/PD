using CommunityToolkit.Maui.Alerts;
using CommunityToolkit.Maui.Core;
using HtmlAgilityPack;
using ImageDownloader.Models;
using System.Net;
using System.Text;
using System.Text.Json;
using System.Text.RegularExpressions;

namespace ImageDownloader
{
    public partial class MainPage : ContentPage
    {
        int count = 0;
        private HttpClient _httpClient = new HttpClient();
        private List<(string Name, string Url)> store;
        private List<(string Name, string Url)> _categories;
        Dictionary<string, List<SizeOption>> categorySizes;
        string baseurl;

        public MainPage()
        {
            InitializeComponent();
            store = new List<(string, string)>
        {
            ("Branded Store", "https://brandedstoreofficial.cartpe.in/")
        };
            CategoryPicker.ItemsSource = store.Select(s => s.Name).ToList();
            CategoryPicker.SelectedIndex = 0;
            InitializeCategorySizes();
            var handler = new HttpClientHandler
            {
                UseCookies = true,
                CookieContainer = new CookieContainer(),
                AutomaticDecompression = DecompressionMethods.All
            };

            _httpClient = new HttpClient(handler);
            _categories = new List<(string, string)>
            {
                ("All Products","allproduct.html"),
                ("T-Shirt","t-shirts-cloths-top-wear-men.html"),
                ("Shirt","shirts-clothes-top-wear-men.html"),
                ("SweatShirt","premium-sweatshirts-men.html"),
                ("Hoodies","hoodies.html"),
                ("Jackets","jackets.html"),
                ("TrackSuit","premium-track-suits-men.html"),
                ("Jeans","jeans.html"),
                ("Trouser","trousers.html"),
                ("Cargos","cargos.html"),
                ("TrackPant","track-pants.html"),
                ("Shorts","shorts-amp-3-4ths.html"),
                ("Mens Watch","mens-watch.html"),
                ("Ladies Watch","ladies-watch-watches.html"),
                ("Sunglass","sunglasses-eye-wear-men.html"),
                ("Premium Sunglass","premium-sunglass-.html"),
                ("LadiesSunglass","sunglasses-eye-wear-women.html"),
                ("Frames","frames-eye-wear-men.html"),
                ("Caps","cap.html"),
                ("Ladies HandBags","hand-bags.html"),
                ("Belts","belts.html"),
                ("Wallets","wallet.html"),
                ("Loafers","loafers-footwear-men-footwear.html"),
                ("Loafers-Formals","loafers.html"),
                ("Men's Shoes","men-rsquo-s-shoe-footwear.html"),
                ("Women's Shoes","ladies-shoes-footwear-women.html"),
                ("Premium Shoes","premium-shoes-footwear.html"),
                ("Flipflops/Crocs","flipflops-footwear.html"),
            };


            // Category picker
            CategoryTypePicker.ItemsSource = _categories.Select(c => c.Name).ToList();

            // Store picker (default: all stores)

        }
        private void OnCategoryChanged(object sender, EventArgs e)
        {
            if (CategoryTypePicker.SelectedItem == null)
            {
                SizeFrame.IsVisible = false;
                SizeCollection.ItemsSource = null;
                CategoryPicker.ItemsSource = store.Select(s => s.Name).ToList();
                return;
            }

            string selected = CategoryTypePicker.SelectedItem.ToString().ToLower();

            var key = categorySizes.Keys.FirstOrDefault(k => selected==k);

            if (key != null)
            {
                SizeFrame.IsVisible = true;
                SizeCollection.ItemsSource = categorySizes[key];

                CategoryPicker.ItemsSource = new[] { "Branded Store" };
                CategoryPicker.SelectedIndex = 0;
            }
            else
            {
                SizeFrame.IsVisible = false;
                SizeCollection.ItemsSource = null;
                CategoryPicker.ItemsSource = store.Select(s => s.Name).ToList();
            }
        }
        private async void OnDownloadClicked(object sender, EventArgs e)
        {
            var selectedstoreIndex = CategoryPicker.SelectedIndex;
            baseurl = store[selectedstoreIndex].Url;
            var selectedcategoryIndex = CategoryTypePicker.SelectedIndex;
            if (selectedstoreIndex < 0)
            {
                var snackbar = Snackbar.Make(
                 message: $"Please Select a Store",
                 duration: TimeSpan.FromSeconds(3),
                 actionButtonText: "",
                 visualOptions: new SnackbarOptions
                 {
                     BackgroundColor = Colors.DarkRed,
                     TextColor = Colors.White,
                     CornerRadius = new CornerRadius(8),
                     Font = Microsoft.Maui.Font.SystemFontOfSize(14),
                 });
                snackbar.Show();
                return;
            }
            else if (selectedcategoryIndex < 0)
            {
                var snackbar = Snackbar.Make(
                 message: $"Please Select a Category",
                 duration: TimeSpan.FromSeconds(3),
                 actionButtonText: "",
                 visualOptions: new SnackbarOptions
                 {
                     BackgroundColor = Colors.DarkRed,
                     TextColor = Colors.White,
                     CornerRadius = new CornerRadius(8),
                     Font = Microsoft.Maui.Font.SystemFontOfSize(14),
                 });
                snackbar.Show();
                return;
            }
            var categoryUrl = baseurl+_categories[selectedcategoryIndex].Url;
            var searchTerm = SearchEntry.Text?.Trim();
            var sizeid = string.Empty;
            
            if (CategoryTypePicker.SelectedItem.ToString() == "All Products")
            {
                categoryUrl = GetSelectedStoreUrl();
                Overlay.IsVisible = true;
                CircularProgress.IsRunning = true;
                await DownloadAllImagesAsync(categoryUrl, searchTerm);
                CircularProgress.IsRunning = false;
                Overlay.IsVisible = false;
            }
            else if(SizeFrame.IsVisible) 
            {
                sizeid = GetSelectedSizes();
                Overlay.IsVisible = true;
                CircularProgress.IsRunning = true;
                await DownloadClothingImagesAsync(categoryUrl, sizeid, searchTerm);
                CircularProgress.IsRunning = false;
                Overlay.IsVisible = false;
            }
            else
            {
                Overlay.IsVisible = true;
                CircularProgress.IsRunning = true;
                await DownloadImagesAsync(categoryUrl, searchTerm);
                CircularProgress.IsRunning = false;
                Overlay.IsVisible = false;
            }
        }
        private async Task DownloadAllImagesAsync(string categoryUrl, string searchKeyword)
        {
            try
            {
                int count = 0;
                var downloadedImages = new HashSet<string>();

                // 🔹 Keyword clean
                searchKeyword = searchKeyword?.Trim().Replace(" ", "+") ?? "";

                // 🔹 Load page
                StoreWebView.Source =
                    $"{categoryUrl}/allproduct.html?searchkeyword={searchKeyword}";

                await Task.Delay(5000); // initial page load wait

                bool hasMore = true;
                int previousImageCount = 0;

                while (hasMore)
                {
                    // ==========================================
                    // 1️⃣ WAIT UNTIL NEW IMAGES ARE ADDED TO DOM
                    // ==========================================
                    for (int i = 0; i < 20; i++)
                    {
                        var countResult = await StoreWebView.EvaluateJavaScriptAsync(
                            "document.querySelectorAll('img').length");

                        if (int.TryParse(countResult, out int currentCount) &&
                            currentCount > previousImageCount)
                        {
                            previousImageCount = currentCount;
                            break;
                        }

                        await Task.Delay(500);
                    }

                    // ==========================================
                    // 2️⃣ GET ALL CURRENT IMAGES (LAZY LOAD SAFE)
                    // ==========================================
                    var jsResult = await StoreWebView.EvaluateJavaScriptAsync(@"
(function(){
  try {
    var imgs = Array.from(document.querySelectorAll('img'));
    var results = [];

    imgs.forEach(i => {
      var url =
        i.getAttribute('data-src') ||
        i.getAttribute('data-original') ||
        i.getAttribute('data-lazy') ||
        i.src;

      if (!url) return;

      if (url.startsWith('//'))
        url = location.protocol + url;

      if (url.startsWith('/'))
        url = location.origin + url;

      results.push(url);
    });

    return JSON.stringify(results);
  } catch(e) {
    return '[]';
  }
})();
");

                    if (string.IsNullOrWhiteSpace(jsResult) || jsResult == "null")
                        continue;

                    // ==========================================
                    // 3️⃣ CLEAN JSON STRING
                    // ==========================================
                    string cleanJson = jsResult.Trim();

                    if (cleanJson.StartsWith("\"") && cleanJson.EndsWith("\""))
                        cleanJson = cleanJson.Substring(1, cleanJson.Length - 2);

                    cleanJson = cleanJson.Replace("\\\"", "\"");

                    List<string> images;
                    try
                    {
                        images = JsonSerializer.Deserialize<List<string>>(cleanJson)
                                 ?? new List<string>();
                    }
                    catch
                    {
                        images = new List<string>();
                    }

                    // ==========================================
                    // 4️⃣ DOWNLOAD ONLY NEW IMAGES
                    // ==========================================
                    foreach (var img in images)
                    {
                        if (string.IsNullOrWhiteSpace(img))
                            continue;

                        if (downloadedImages.Contains(img))
                            continue;

                        downloadedImages.Add(img);
                        string imgurl = img.Replace("gallery_sm", "gallery_lg");
                        await DownloadImageToGallery(imgurl, $"product_{count++}.jpg");
                        await Task.Delay(200);
                    }

                    // ==========================================
                    // 5️⃣ CLICK VIEW MORE (IF EXISTS)
                    // ==========================================
                    var loadMoreResult = await StoreWebView.EvaluateJavaScriptAsync(@"
(function(){
  var btn = document.getElementById('loadmore_btn_all_product');
  if(btn && btn.offsetParent !== null){
    btn.click();
    return 'true';
  }
  return 'false';
})();
");

                    if (loadMoreResult != "true")
                        hasMore = false;

                    await Task.Delay(4000); // wait after click
                }

                // ==========================================
                // ✅ SUCCESS MESSAGE
                // ==========================================
                if (count == 1)
                {
                    var snackbar = Snackbar.Make(
     message: $"No Images Found",
     duration: TimeSpan.FromSeconds(3),
     actionButtonText: "",
     visualOptions: new SnackbarOptions
     {
         BackgroundColor = Colors.MidnightBlue,
         TextColor = Colors.White,
         CornerRadius = new CornerRadius(8),
         Font = Microsoft.Maui.Font.SystemFontOfSize(14)
     });
                    await snackbar.Show();
                }
                else
                {
                    var snackbar = Snackbar.Make(
          message: $"{count - 1} Images Downloaded Successfully",
          duration: TimeSpan.FromSeconds(3),
          actionButtonText: "",
          visualOptions: new SnackbarOptions
          {
              BackgroundColor = Colors.DarkGreen,
              TextColor = Colors.White,
              CornerRadius = new CornerRadius(8),
              Font = Microsoft.Maui.Font.SystemFontOfSize(14)
          });
                    await snackbar.Show();
                }
            }
            catch (Exception ex)
            {
                await DisplayAlert("Error", ex.Message, "OK");
            }
        }

        private async Task DownloadClothingImagesAsync(string categoryUrl,string sizeid,string searchKeyword)
        {
            try
            {
                int count = 1;
                var downloaded = new HashSet<string>();

                string keyword = searchKeyword?.Trim().ToLower() ?? "";

                // 🔹 Load page with size filter
                StoreWebView.Source = $"{categoryUrl}?size_id={sizeid}";
                await Task.Delay(5000); // initial load

                bool hasMore = true;
                int previousImgCount = 0;

                while (hasMore)
                {
                    // =========================================
                    // 1️⃣ WAIT FOR NEW IMAGES (DOM COUNT BASED)
                    // =========================================
                    for (int i = 0; i < 20; i++)
                    {
                        var cnt = await StoreWebView.EvaluateJavaScriptAsync(
                            "document.querySelectorAll('img').length");

                        if (int.TryParse(cnt, out int current) &&
                            current > previousImgCount)
                        {
                            previousImgCount = current;
                            break;
                        }

                        await Task.Delay(500);
                    }

                    // =========================================
                    // 2️⃣ COLLECT IMAGE + TITLE (LAZY LOAD SAFE)
                    // =========================================
                    var jsResult = await StoreWebView.EvaluateJavaScriptAsync(@"
(function () {

  function getTitle(img) {
    var a = img.closest('a');
    if (a && a.innerText.trim())
      return a.innerText.trim();

    var card = img.closest('.product-card,.product-item,.item');
    if (card) {
      var t = card.querySelector('h2,h3,.product-name,.product-title');
      if (t && t.innerText.trim())
        return t.innerText.trim();
    }

    return (img.alt || img.title || '').trim();
  }

  var results = [];

  document.querySelectorAll('img').forEach(img => {
    var url =
      img.getAttribute('data-src') ||
      img.getAttribute('data-original') ||
      img.getAttribute('data-lazy') ||
      img.src;

    if (!url || !url.includes('cartpe')) return;

    if (url.startsWith('//'))
      url = location.protocol + url;

    if (url.startsWith('/'))
      url = location.origin + url;

    results.push({
      url: url,
      title: getTitle(img)
    });
  });

  return JSON.stringify(results);
})();
");

                    if (string.IsNullOrWhiteSpace(jsResult) || jsResult == "null")
                        continue;

                    // =========================================
                    // 3️⃣ CLEAN JSON
                    // =========================================
                    string cleanJson = jsResult.Trim();

                    if (cleanJson.StartsWith("\"") && cleanJson.EndsWith("\""))
                        cleanJson = cleanJson.Substring(1, cleanJson.Length - 2);

                    cleanJson = cleanJson.Replace("\\\"", "\"");

                    List<ProductImage> images;
                    try
                    {
                        images = JsonSerializer.Deserialize<List<ProductImage>>(cleanJson)
                                 ?? new List<ProductImage>();
                    }
                    catch
                    {
                        images = new List<ProductImage>();
                    }

                    // =========================================
                    // 4️⃣ FILTER + DOWNLOAD (KEYWORD SAFE)
                    // =========================================
                    foreach (var img in images)
                    {
                        if (string.IsNullOrWhiteSpace(img?.url))
                            continue;

                        if (!string.IsNullOrEmpty(keyword) &&
                            (string.IsNullOrEmpty(img.title) ||
                             !img.title.ToLower().Contains(keyword)))
                            continue;
                        if (img.title.ToLower()=="logo")
                            continue;
                        if (downloaded.Contains(img.url))
                            continue;

                        downloaded.Add(img.url);
                        string imgurl = img.url.Replace("gallery_sm", "gallery_lg");
                        await DownloadImageToGallery(
                            imgurl,
                            $"{img.title}.jpg");

                        await Task.Delay(200);
                    }

                    // =========================================
                    // 5️⃣ CLICK LOAD MORE IF EXISTS
                    // =========================================
                    var loadMore = await StoreWebView.EvaluateJavaScriptAsync(@"
(function(){
  var btn = document.getElementById('loadmore_btn_all_product');
  if(btn && btn.offsetParent !== null){
    btn.click();
    return 'true';
  }
  return 'false';
})();
");

                    if (loadMore != "true")
                        hasMore = false;

                    await Task.Delay(4000);
                }

                // =========================================
                // ✅ DONE MESSAGE
                // =========================================
                if (count == 1)
                {
                    var snackbar = Snackbar.Make(
     message: $"No Images Found",
     duration: TimeSpan.FromSeconds(3),
     actionButtonText: "",
     visualOptions: new SnackbarOptions
     {
         BackgroundColor = Colors.MidnightBlue,
         TextColor = Colors.White,
         CornerRadius = new CornerRadius(8),
         Font = Microsoft.Maui.Font.SystemFontOfSize(14)
     });
                    await snackbar.Show();
                }
                else
                {
                    var snackbar = Snackbar.Make(
          message: $"{count - 1} Images Downloaded Successfully",
          duration: TimeSpan.FromSeconds(3),
          actionButtonText: "",
          visualOptions: new SnackbarOptions
          {
              BackgroundColor = Colors.DarkGreen,
              TextColor = Colors.White,
              CornerRadius = new CornerRadius(8),
              Font = Microsoft.Maui.Font.SystemFontOfSize(14)
          });
                    await snackbar.Show();
                }
            }
            catch (Exception ex)
            {
                await DisplayAlert("Error", ex.Message, "OK");
            }
        }
        private async Task DownloadImagesAsync(string categoryUrl,string searchKeyword)
        {
            try
            {
                int count = 1;
                var downloaded = new HashSet<string>();

                string keyword = searchKeyword?.Trim().ToLower() ?? "";

                // 🔹 Load page with size filter
                StoreWebView.Source = categoryUrl;
                await Task.Delay(5000); // initial load

                bool hasMore = true;
                int previousImgCount = 0;

                while (hasMore)
                {
                    // =========================================
                    // 1️⃣ WAIT FOR NEW IMAGES (DOM COUNT BASED)
                    // =========================================
                    for (int i = 0; i < 20; i++)
                    {
                        var cnt = await StoreWebView.EvaluateJavaScriptAsync(
                            "document.querySelectorAll('img').length");

                        if (int.TryParse(cnt, out int current) &&
                            current > previousImgCount)
                        {
                            previousImgCount = current;
                            break;
                        }

                        await Task.Delay(500);
                    }

                    // =========================================
                    // 2️⃣ COLLECT IMAGE + TITLE (LAZY LOAD SAFE)
                    // =========================================
                    var jsResult = await StoreWebView.EvaluateJavaScriptAsync(@"
(function () {

  function getTitle(img) {
    var a = img.closest('a');
    if (a && a.innerText.trim())
      return a.innerText.trim();

    var card = img.closest('.product-card,.product-item,.item');
    if (card) {
      var t = card.querySelector('h2,h3,.product-name,.product-title');
      if (t && t.innerText.trim())
        return t.innerText.trim();
    }

    return (img.alt || img.title || '').trim();
  }

  var results = [];

  document.querySelectorAll('img').forEach(img => {
    var url =
      img.getAttribute('data-src') ||
      img.getAttribute('data-original') ||
      img.getAttribute('data-lazy') ||
      img.src;

    if (!url || !url.includes('cartpe')) return;

    if (url.startsWith('//'))
      url = location.protocol + url;

    if (url.startsWith('/'))
      url = location.origin + url;

    results.push({
      url: url,
      title: getTitle(img)
    });
  });

  return JSON.stringify(results);
})();
");

                    if (string.IsNullOrWhiteSpace(jsResult) || jsResult == "null")
                        continue;

                    // =========================================
                    // 3️⃣ CLEAN JSON
                    // =========================================
                    string cleanJson = jsResult.Trim();

                    if (cleanJson.StartsWith("\"") && cleanJson.EndsWith("\""))
                        cleanJson = cleanJson.Substring(1, cleanJson.Length - 2);

                    cleanJson = cleanJson.Replace("\\\"", "\"");

                    List<ProductImage> images;
                    try
                    {
                        images = JsonSerializer.Deserialize<List<ProductImage>>(cleanJson)
                                 ?? new List<ProductImage>();
                    }
                    catch
                    {
                        images = new List<ProductImage>();
                    }

                    // =========================================
                    // 4️⃣ FILTER + DOWNLOAD (KEYWORD SAFE)
                    // =========================================
                    foreach (var img in images)
                    {
                        if (string.IsNullOrWhiteSpace(img?.url))
                            continue;

                        if (!string.IsNullOrEmpty(keyword) &&
                            (string.IsNullOrEmpty(img.title) ||
                             !img.title.ToLower().Contains(keyword)))
                            continue;
                        if (img.title.ToLower()=="logo")
                            continue;
                        if (downloaded.Contains(img.url))
                            continue;

                        downloaded.Add(img.url);
                        string imgurl = img.url.Replace("gallery_sm", "gallery_lg");
                        await DownloadImageToGallery(
                            imgurl,
                            $"{img.title}.jpg");

                        await Task.Delay(200);
                    }

                    // =========================================
                    // 5️⃣ CLICK LOAD MORE IF EXISTS
                    // =========================================
                    var loadMore = await StoreWebView.EvaluateJavaScriptAsync(@"
(function(){
  var btn = document.getElementById('loadmore_btn_all_product');
  if(btn && btn.offsetParent !== null){
    btn.click();
    return 'true';
  }
  return 'false';
})();
");

                    if (loadMore != "true")
                        hasMore = false;

                    await Task.Delay(4000);
                }

                // =========================================
                // ✅ DONE MESSAGE
                // =========================================
                if (count == 1)
                {
                    var snackbar = Snackbar.Make(
     message: $"No Images Found",
     duration: TimeSpan.FromSeconds(3),
     actionButtonText: "",
     visualOptions: new SnackbarOptions
     {
         BackgroundColor = Colors.MidnightBlue,
         TextColor = Colors.White,
         CornerRadius = new CornerRadius(8),
         Font = Microsoft.Maui.Font.SystemFontOfSize(14)
     });
                    await snackbar.Show();
                }
                else
                {
                    var snackbar = Snackbar.Make(
          message: $"{count - 1} Images Downloaded Successfully",
          duration: TimeSpan.FromSeconds(3),
          actionButtonText: "",
          visualOptions: new SnackbarOptions
          {
              BackgroundColor = Colors.DarkGreen,
              TextColor = Colors.White,
              CornerRadius = new CornerRadius(8),
              Font = Microsoft.Maui.Font.SystemFontOfSize(14)
          });
                    await snackbar.Show();
                }

                
            }
            catch (Exception ex)
            {
                await DisplayAlert("Error", ex.Message, "OK");
            }
        }
      

        private async Task DownloadImageToGallery(string imageUrl, string fileName)
        {
            try
            {
                var bytes = await _httpClient.GetByteArrayAsync(imageUrl);

#if ANDROID
                var picturesPath = Android.OS.Environment.GetExternalStoragePublicDirectory(
                    Android.OS.Environment.DirectoryDownloads).AbsolutePath;
                var filePath = Path.Combine(picturesPath, fileName);
                File.WriteAllBytes(filePath, bytes);

                // Refresh gallery
                var mediaScanIntent = new Android.Content.Intent(Android.Content.Intent.ActionMediaScannerScanFile);
                var contentUri = Android.Net.Uri.FromFile(new Java.IO.File(filePath));
                mediaScanIntent.SetData(contentUri);
                Android.App.Application.Context.SendBroadcast(mediaScanIntent);
#endif

                // iOS: Use Photos framework differently
            }
            catch(Exception ex) {
                Console.WriteLine(ex.Message);
            }
        }
        private string GetSelectedStoreUrl()
        {
            if (CategoryPicker.SelectedItem == null)
                return null;

            string storeName = CategoryPicker.SelectedItem.ToString();

            return store
                .FirstOrDefault(s => s.Name == storeName)
                .Url;
        }
        private void InitializeCategorySizes()
        {
            categorySizes = new();

            categorySizes["t-shirt"] = new()
            {
                new() { Label="S", Value="%2767%27%2C" },
                new() { Label="M", Value="%2768%27%2C" },
                new() { Label="L", Value="%2769%27%2C" },
                new() { Label="XL", Value="%2770%27%2C" },
                new() { Label="XXL", Value="%2771%27%2C" }
            };
            categorySizes["shirt"] = new()
            {
                new() { Label="S", Value="%27126%27%2C" },
                new() { Label="M", Value="%27127%27%2C" },
                new() { Label="L", Value="%27128%27%2C" },
                new() { Label="XL", Value="%27129%27%2C" },
                new() { Label="XXL", Value="%27130%27%2C" }
            };
            categorySizes["sweatshirt"] = new()
            {
                new() { Label="S", Value="%27123%27%2C" },
                new() { Label="M", Value="%271147%27%2C" },
                new() { Label="L", Value="%271148%27%2C" },
                new() { Label="XL", Value="%271149%27%2C" },
                new() { Label="XXL", Value="%271150%27%2C" }
            };
            categorySizes["hoodies"] = new()
            {
                new() { Label = "S",   Value = "%27201%27%2C" },
                new() { Label = "M",   Value = "%27202%27%2C" },
                new() { Label = "L",   Value = "%27203%27%2C" },
                new() { Label = "XL",  Value = "%27204%27%2C" },
                new() { Label = "XXL", Value = "%27205%27%2C" }
            };
            categorySizes["jackets"] = new()
            {
                new() { Label = "S",   Value = "%2781%27%2C" },
                new() { Label = "M",   Value = "%2782%27%2C" },
                new() { Label = "L",   Value = "%2783%27%2C" },
                new() { Label = "XL",  Value = "%2784%27%2C" },
                new() { Label = "XXL", Value = "%27273%27%2C" }
            };
            categorySizes["tracksuit"] = new()
            {
                new() { Label = "S",   Value = "%271238%27%2C" },
                new() { Label = "M",   Value = "%271142%27%2C" },
                new() { Label = "L",   Value = "%271143%27%2C" },
                new() { Label = "XL",  Value = "%271144%27%2C" },
                new() { Label = "XXL", Value = "%271145%27%2C" }
            };


            categorySizes["jeans"] = new()
            {
                new() { Label="30", Value="%2790%27%2C" },
                new() { Label="32", Value="%2791%27%2C" },
                new() { Label="34", Value="%2792%27%2C" },
                new() { Label="36", Value="%2793%27%2C" },
                new() { Label="38", Value="%2794%27%2C" }
            };

            categorySizes["trouser"] = new()
            {
                new() { Label = "30",   Value = "%2797%27%2C" },
                new() { Label = "32",   Value = "%2798%27%2C" },
                new() { Label = "34",   Value = "%2799%27%2C" },
                new() { Label = "36",  Value = "%27100%27%2C" },
                new() { Label = "38", Value = "%27101%27%2C" }
            };

            categorySizes["cargos"] = new()
            {
                new() { Label = "30",   Value = "%27133%27%2C" },
                new() { Label = "32",   Value = "%27134%27%2C" },
                new() { Label = "34",   Value = "%27135%27%2C" },
                new() { Label = "36",  Value = "%27136%27%2C" },
                new() { Label = "38", Value = "%27137%27%2C" }
            };

            categorySizes["trackpant"] = new()
            {
                new() { Label = "S",   Value = "%2772%27%2C" },
                new() { Label = "M",   Value = "%2773%27%2C" },
                new() { Label = "L",   Value = "%2774%27%2C" },
                new() { Label = "XL",  Value = "%2775%27%2C" },
                new() { Label = "XXL", Value = "%2776%27%2C" }
            };

            categorySizes["shorts"] = new()
            {
                new() { Label = "28",   Value = "%27111%27%2C" },
                new() { Label = "30",   Value = "%27112%27%2C" },
                new() { Label = "32",   Value = "%27113%27%2C" },
                new() { Label = "34",  Value = "%27114%27%2C" },
                new() { Label = "36", Value = "%27115%27%2C" }
            };

            categorySizes["loafers"] = new()
            {
                new() { Label="6", Value="%271567%27%2C" },
                new() { Label="7", Value="%271550%27%2C" },
                new() { Label="8", Value="%271551%27%2C" },
                new() { Label="9", Value="%271552%27%2C" },
                new() { Label="10", Value="%271553%27%2C" },
                new() { Label="11", Value="%271554%27%2C" }
            };
            categorySizes["loafers-formals"] = new()
            {
                new() { Label = "UK-6/EURO 40",   Value = "%27190%27%2C" },
                new() { Label = "UK-7/EURO 41",   Value = "%27191%27%2C" },
                new() { Label = "UK-8/EURO 42",   Value = "%27192%27%2C" },
                new() { Label = "UK-9/EURO 43",  Value = "%27193%27%2C" },
                new() { Label = "UK-10/EURO 44", Value = "%27194%27%2C" },
                new() { Label = "UK-11/EURO 45", Value = "%27195%27%2C" }
            };

            categorySizes["men's shoes"] = new()
            {
                new() { Label="40", Value="%271188%27%2C" },
                new() { Label="41", Value="%271189%27%2C" },
                new() { Label="42", Value="%271190%27%2C" },
                new() { Label="43", Value="%271191%27%2C" },
                new() { Label="44", Value="%271192%27%2C" },
                new() { Label="45", Value="%271193%27%2C" },
                new() { Label="46", Value="%271194%27%2C" },
                new() { Label = "UK-6/EURO 40",     Value = "%271007%27%2C" },
                new() { Label = "UK-7/EURO 41",     Value = "%271008%27%2C" },
                new() { Label = "UK-7.5/EURO 42",   Value = "%271009%27%2C" },
                new() { Label = "UK-8.5/EURO 43",   Value = "%271010%27%2C" },
                new() { Label = "UK-9/EURO 44",     Value = "%271011%27%2C" },
                new() { Label = "UK-10/EURO 45",    Value = "%271012%27%2C" }
            };
            categorySizes["women's shoes"] = new()
            {
                new() { Label = "36",   Value = "%27454%27%2C" },
                new() { Label = "37",   Value = "%27455%27%2C" },
                new() { Label = "38",   Value = "%27456%27%2C" },
                new() { Label = "39",  Value = "%27457%27%2C" },
                new() { Label = "40", Value = "%27458%27%2C" },
                new() { Label = "41", Value = "%271508%27%2C" }
            };

            categorySizes["premium shoes"] = new()
            {
                new() { Label="36", Value="%271515%27%2C" },
                new() { Label="37", Value="%271516%27%2C" },
                new() { Label="38", Value="%271517%27%2C" },
                new() { Label="39", Value="%271518%27%2C" },
                new() { Label="40", Value="%271181%27%2C" },
                new() { Label="41", Value="%271584%27%2C" },
                new() { Label="42", Value="%271585%27%2C" },
                new() { Label="43", Value="%271586%27%2C" },
                new() { Label="44", Value="%271587%27%2C" },
                new() { Label="45", Value="%271588%27%2C" },
                new() { Label="46", Value="%271187%27%2C" },
                new() { Label="47", Value="%271519%27%2C" },
                new() { Label = "UK-7/EURO 41",     Value = "%271182%27%2C" },
                new() { Label = "UK-8/EURO 42",   Value = "%271183%27%2C" },
                new() { Label = "UK-9/EURO 43",   Value = "%271184%27%2C" },
                new() { Label = "UK-9.5/EURO 44",     Value = "%271185%27%2C" },
                new() { Label = "UK-10.5/EURO 45",    Value = "%271186%27%2C" }
            };

            categorySizes["flipflops/crocs"] = new()
            {
                new() { Label = "M-3",   Value = "%271408%27%2C" },
                new() { Label = "M-4",   Value = "%271409%27%2C" },
                new() { Label = "M-5",   Value = "%271410%27%2C" },
                new() { Label = "M-6",   Value = "%271411%27%2C" },
                new() { Label = "M-7",   Value = "%271412%27%2C" },
                new() { Label = "M-8",   Value = "%271413%27%2C" },
                new() { Label = "M-9",   Value = "%271415%27%2C" },
                new() { Label = "M-10",   Value = "%271416%27%2C" },
                new() { Label = "M-11",   Value = "%271417%27%2C" },
                new() { Label = "UK-3.5/EURO 36",   Value = "%271577%27%2C" },
                new() { Label = "UK-4/EURO 37",   Value = "%271578%27%2C" },
                new() { Label = "UK-5/EURO 38",   Value = "%271579%27%2C" },
                new() { Label = "UK-6/EURO 39",  Value = "%271575%27%2C" },
                new() { Label = "UK-6/EURO 40", Value = "%27827%27%2C" },
                new() { Label = "UK-6.5/EURO 40", Value = "%27836%27%2C" },
                new() { Label = "UK-7/EURO 41", Value = "%27828%27%2C" },
                new() { Label = "UK-7.5/EURO 41", Value = "%27837%27%2C" },
                new() { Label = "UK-7.5/EURO 42", Value = "%27829%27%2C" },
                new() { Label = "UK-8/EURO 42", Value = "%27838%27%2C" },
                new() { Label = "UK-8.5/EURO 43", Value = "%27830%27%2C" },
                new() { Label = "UK-9/EURO 43", Value = "%27845%27%2C" },
                new() { Label = "UK-9/EURO 44", Value = "%27831%27%2C" },
                new() { Label = "UK-9.5/EURO 44", Value = "%27841%27%2C" },
                new() { Label = "UK-10/EURO 44", Value = "%27846%27%2C" },
                new() { Label = "UK-10/EURO 45", Value = "%27832%27%2C" },
                new() { Label = "UK-10.5/EURO 45", Value = "%27842%27%2C" },
                new() { Label = "UK-11/EURO 45", Value = "%27847%27%2C" },
                new() { Label = "UK-11/EURO 46", Value = "%27834%27%2C" },
                new() { Label = "UK-12/EURO 47", Value = "%27835%27%2C" },
            };

        }
        private string GetSelectedSizes()
        {
            var sb = new StringBuilder();

            if (SizeCollection.ItemsSource is IEnumerable<SizeOption> sizes)
            {
                foreach (var s in sizes.Where(x => x.IsSelected))
                    sb.Append(s.Value);
            }

            return sb.ToString();
        }

    }
}
