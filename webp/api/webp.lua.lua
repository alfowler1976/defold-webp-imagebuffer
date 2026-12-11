---@meta

---A WebP image library for Defold.
---@class webp
webp = {}

---Defold image-style table with raw RGBA pixel bytes.
---@class WebPImageBufferRGBA
---@field width integer Image width in pixels.
---@field height integer Image height in pixels.
---@field type integer Pixel format (expected `image.TYPE_RGBA`).
---@field buffer string Raw RGBA byte string.

---Metadata returned by `webp.get_info`.
---@class WebPInfo
---@field width integer Image width in pixels.
---@field height integer Image height in pixels.
---@field has_alpha boolean True if the image has an alpha channel.
---@field has_animation boolean True if the image is animated.
---@field lossy boolean True if the image uses lossy compression.

---Optional decoder settings (libwebp `WebPDecoderOptions`).
---@class WebPDecoderOptions
---@field bypass_filtering? boolean|integer If true/1, skip in-loop filtering.
---@field no_fancy_upsampling? boolean|integer If true/1, use faster pointwise upsampler.
---@field use_cropping? boolean|integer If true/1, apply cropping first.
---@field crop_left? integer Left coordinate of crop area.
---@field crop_top? integer Top coordinate of crop area.
---@field crop_width? integer Width of crop area.
---@field crop_height? integer Height of crop area.
---@field use_scaling? boolean|integer If true/1, apply scaling after cropping.
---@field scaled_width? integer Final scaled width.
---@field scaled_height? integer Final scaled height.
---@field use_threads? boolean|integer If true/1, use multi-threaded decoding.
---@field dithering_strength? integer Dithering strength (0 = off, 100 = full).
---@field flip? boolean|integer If true/1, flip the output vertically.
---@field alpha_dithering_strength? integer Alpha dithering strength (0..100).

---Optional encoder settings (libwebp `WebPConfig`).
---@class WebPConfig
---@field lossless? boolean|integer Lossless encoding (0 = lossy, 1 = lossless).
---@field quality? number Compression quality between 0 (smallest) and 100 (best).
---@field method? integer Quality/speed trade-off (0 = fast, 6 = slowest-best).
---@field image_hint? integer Hint for image type (lossless only).
---@field target_size? integer Desired target file size in bytes (takes precedence over quality).
---@field target_PSNR? number Desired minimal distortion (takes precedence over target_size).
---@field segments? integer Maximum number of segments (1..4).
---@field sns_strength? integer Spatial Noise Shaping strength (0..100).
---@field filter_strength? integer Filter strength (0 = off, 100 = strongest).
---@field filter_sharpness? integer Filter sharpness (0 = off, 7 = least sharp).
---@field filter_type? integer Filtering type (0 = simple, 1 = strong).
---@field autofilter? boolean|integer Auto-adjust filter strength (0 = off, 1 = on).
---@field alpha_compression? integer Alpha compression algorithm (0 = none, 1 = WebP lossless).
---@field alpha_filtering? integer Predictive filtering for alpha (0 = none, 1 = fast, 2 = best).
---@field alpha_quality? integer Alpha compression quality (0..100).
---@field pass? integer Number of entropy-analysis passes (1..10).
---@field show_compressed? boolean|integer Export compressed picture back.
---@field preprocessing? integer Preprocessing filter (0 = none, 1 = segment-smooth, 2 = pseudo-random dithering).
---@field partitions? integer Log2(number of token partitions) in 0..3.
---@field partition_limit? integer Quality degradation allowed to fit the 512k limit on prediction modes (0..100).
---@field emulate_jpeg_size? boolean|integer Match JPEG size for a given quality parameter.
---@field thread_level? integer If non-zero, try and use multi-threaded encoding.
---@field low_memory? boolean|integer Reduce memory usage at the cost of CPU speed.
---@field near_lossless? integer Near-lossless encoding (0 = max loss, 100 = off/pure lossless).
---@field exact? boolean|integer Preserve exact RGB values under transparent area.
---@field use_delta_palette? boolean|integer Reserved for future lossless feature.
---@field use_sharp_yuv? boolean|integer Use sharper (and slower) RGB->YUV conversion.
---@field qmin? integer Minimum permissible quality factor (0..100).
---@field qmax? integer Maximum permissible quality factor (0..100).

---Decodes a WebP image into a Defold buffer.
---@param image string File data or file path of a WebP image.
---@param options? WebPDecoderOptions Optional table of WebPDecoderOptions.
---@return userdata buffer Defold buffer with RGBA stream.
---@return integer width Width of the decoded image in pixels.
---@return integer height Height of the decoded image in pixels.
function webp.decode(image, options) end

---Decodes raw WebP image data to a Defold image-style table containing width, height, type and raw RGBA buffer data.
---@param image string Raw WebP image data.
---@return WebPImageBufferRGBA image_data Table containing `width`, `height`, `type = image.TYPE_RGBA`, and `buffer` containing the raw RGBA byte string.
function webp.decode_imgbufferRGBA(image) end

---Encodes a Defold buffer to a WebP image.
---@param buffer userdata Defold buffer with RGBA stream.
---@param width integer Width of buffer image.
---@param height integer Height of buffer image.
---@param options? WebPConfig Optional table of WebPConfig options.
---@return string webp_data Raw encoded WebP image data.
function webp.encode(buffer, width, height, options) end

---Encodes a Defold image-style table containing width, height, type and raw RGBA buffer data to WebP.
---@param image_data WebPImageBufferRGBA Table containing `width`, `height`, `type = image.TYPE_RGBA`, and `buffer` containing the raw RGBA byte string.
---@param options? WebPConfig Optional WebPConfig settings such as `lossless`, `quality`, `method`, `alpha_quality`, `near_lossless`, and `exact`.
---@return string webp_data Raw encoded WebP image data.
function webp.encode_imgbufferRGBA(image_data, options) end

---Returns information about a WebP image.
---@param image string File data or file path of a WebP image.
---@return WebPInfo info Table containing `width`, `height`, `has_alpha`, `has_animation`, and `lossy` fields.
function webp.get_info(image) end

return webp