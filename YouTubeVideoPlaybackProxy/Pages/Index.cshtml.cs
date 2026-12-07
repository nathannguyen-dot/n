using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.AspNetCore.OutputCaching;

namespace YouTubeVideoPlaybackProxy.Pages
{
    public class IndexModel : PageModel
    {
        [OutputCache(VaryByQueryKeys = ["v"], Duration = 100)]
        public void OnGet()
        {
            var videoId = Request.Query["v"].FirstOrDefault() ?? "";
            var isValidVideoId = videoId.Length == 11 &&
                videoId.All(character => char.IsAsciiLetterOrDigit(character) || character is '-' or '_');

            ViewData["VideoId"] = isValidVideoId ? videoId : "";
        }
    }
}
