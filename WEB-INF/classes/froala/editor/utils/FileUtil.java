package froala.editor.utils;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.awt.image.RenderedImage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.imageio.ImageIO;
import javax.media.jai.PlanarImage;

import org.apache.commons.codec.binary.Base64;
import org.apache.pdfbox.rendering.ImageType;
import org.apache.pdfbox.rendering.PDFRenderer;
import org.apache.tika.Tika;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.multipart.MultipartFile;

import com.mortennobel.imagescaling.AdvancedResizeOp;
import com.mortennobel.imagescaling.MultiStepRescaleOp;
import com.sun.media.jai.codec.ImageDecoder;

import net.coobird.thumbnailator.Thumbnails;

public class FileUtil {
	private static final Logger LOGGER = LoggerFactory.getLogger(FileUtil.class);

	/**
	 * 첨부파일을 서버에 저장한다.
	 *
	 * @param files
	 * @param uploadDir
	 * @return
	 */
	public static List<Map<String, Object>> writeUploadFile(List<MultipartFile> files, String uploadDir) {

		File saveFolder = new File(uploadDir);
		saveFolder.setExecutable(true);
		saveFolder.setReadable(true);
		saveFolder.setWritable(true);
		if (!saveFolder.exists() || saveFolder.isFile()) {
			saveFolder.mkdirs();
		}

		List<Map<String, Object>> resultfiles = new ArrayList<Map<String, Object>>();
		for (MultipartFile file : files) {
			if (file.isEmpty())
				continue;
			String origin_file_nm = file.getOriginalFilename();

			String mime = "";
			Tika tika = new Tika();
			try {
				mime = tika.detect(file.getInputStream());
			} catch (IOException e) {
				LOGGER.error("fail to process FileUtil writeUploadFile : {}", e);
			}

			int index = origin_file_nm.lastIndexOf(".");
			String file_extsn = file.getOriginalFilename().substring(index + 1);
			Long file_size = file.getSize();
			String sys_file_nm = System.currentTimeMillis() + "." + file_extsn;
			// try {
			// origin_file_nm = URLEncoder.encode(origin_file_nm, "UTF-8").replaceAll("\\+",
			// "%20");
			// } catch (UnsupportedEncodingException e1) {
			// e1.printStackTrace();
			// };
			FileOutputStream fos = null;
			try {
				fos = new FileOutputStream(uploadDir + sys_file_nm);
				FileCopyUtils.copy(file.getInputStream(), fos);
			} catch (IOException e) {
				LOGGER.error("fail to process FileUtil writeUploadFile : {}", e);
			} finally {
				try {
					if(fos != null) fos.close();
				} catch (IOException e) {
					LOGGER.error("fail to process FileUtil writeUploadFile : {}", e);
				}
			}

			// 이미지 파일일 경우 썸네일 저장
			String thumb_nm = null;
			if (ImageCheck(mime)) {
				thumb_nm = "thumb_" + sys_file_nm;
				try {
					Thumbnails.of(file.getInputStream()).size(147, 108).toFile(uploadDir + thumb_nm);
				} catch (IOException e) {
					LOGGER.error("fail to process FileUtil writeUploadFile : {}", e);
					thumb_nm = sys_file_nm;
				}
			}

			Map<String, Object> map = new HashMap<String, Object>();
			map.put("file_extsn", file_extsn);
			map.put("origin_file_nm", origin_file_nm);
			map.put("sys_file_nm", sys_file_nm);
			map.put("uploadDir", uploadDir);
			map.put("file_size", file_size);
			map.put("mime", mime);
			if (thumb_nm != null) {
				map.put("thumb_nm", thumb_nm);
			}
			resultfiles.add(map);
		}
		return resultfiles;
	};

	public File convert(MultipartFile file) throws Exception {
		File convFile = null;
		FileOutputStream fos = null;

		try {
			convFile = new File(file.getOriginalFilename());
			fos = new FileOutputStream(convFile);
			convFile.createNewFile();
			fos.write(file.getBytes());
	    }
	    catch(IOException e){
	    	LOGGER.error("fail to process FileUtil convert : {}", e);
	    } finally {
	    	if(fos != null) fos.close();
		}

		return convFile;
	}

	public File multipartToFile(MultipartFile multipart) throws IllegalStateException, IOException {
		File convFile = new File(multipart.getOriginalFilename());
		multipart.transferTo(convFile);
		return convFile;
	}

	public static String deleteFile(String filePath) {
		File file = new File(filePath);

		// 이미지 파일일 경우 썸네일 삭제
		String mime = "";
		Tika tika = new Tika();
		try {
			mime = tika.detect(file);
		} catch (IOException e) {
			LOGGER.error("fail to process FileUtil multipartToFile : {}", e);
		}
		String thumb_nm = null;
		if (ImageCheck(mime)) {
			String[] arr = filePath.split("/");
			arr[arr.length - 1] = "thumb_" + arr[arr.length - 1];
			thumb_nm = CommonUtil.arrayJoin("/", arr);
			File thumb_file = new File(thumb_nm);
			thumb_file.delete();
		}

		file.delete();

		return filePath;
	}

	public static boolean ImageCheck(String mime) {
		if (mime.equals("image/jpeg") || mime.equals("image/x-ms-bmp") || mime.equals("image/png")
				|| mime.equals("image/gif")) {
			return true;
		} else {
			return false;
		}
	}

	/**
	 * 이미지 파일에 대해 썸네일 base64 encoding
	 *
	 * @param file
	 *            multipartFile
	 * @param width
	 *            썸네일 가로
	 * @param height
	 *            썸네일 세로
	 * @return String base64Encoding
	 * @throws Exception
	 */
	public static String thumbnailBase64Encoding(MultipartFile file, int width, int height) throws Exception {
		String mime = "";
		Tika tika = new Tika();

		String changeString = "false";

		FileInputStream fis = null;
		try {
			fis = (FileInputStream) file.getInputStream();
			mime = tika.detect(fis);
		} catch (IOException e) {
			LOGGER.error("fail to process FileUtil thumbnailBase64Encoding : {}", e);
		} finally {
			if(fis != null) fis.close();
		}

		if (ImageCheck(mime)) {
			// 이미지 파일
			ByteArrayOutputStream outputStream = null;
			try {
				outputStream = new ByteArrayOutputStream();
				Thumbnails.of(file.getInputStream()).size(width, height).outputFormat("png").toOutputStream(outputStream);
				byte[] fileArry = outputStream.toByteArray();
				changeString = "data:image/png;base64, " + new String(Base64.encodeBase64(fileArry));
			} catch (IOException e) {
				LOGGER.error("fail to process FileUtil transRotate : {}", e);
			} finally {
				if(outputStream != null) outputStream.close();
			}
		}
		return changeString;
	}

	/**
	 * 이미지 변환(회전)
	 *
	 * @Author : 임종호
	 * @Date : 2020. 6. 15.
	 * @Method Name : transRotate
	 * @return : String
	 */
	public static String transRotate(Integer rotate, BufferedImage oldImage, String path) throws Exception {
		BufferedImage newImage = null;

		int oldType = oldImage.getType() == 0 ? BufferedImage.TYPE_INT_ARGB : oldImage.getType();

		if (180 == rotate) {
			newImage = new BufferedImage(oldImage.getWidth(), oldImage.getHeight(), oldType);
		} else {
			try {
				newImage = new BufferedImage(oldImage.getHeight(), oldImage.getWidth(), oldType);
			} catch (Exception e) {
				LOGGER.error("fail to process FileUtil transRotate : {}", e);
			}
		}

		Graphics2D graphics = (Graphics2D) newImage.getGraphics();

		graphics.rotate(Math.toRadians(rotate), newImage.getWidth() / 2, newImage.getHeight() / 2);

		if (180 != rotate) {
			graphics.translate((newImage.getWidth() - oldImage.getWidth()) / 2,
					(newImage.getHeight() - oldImage.getHeight()) / 2); // 90, 270도일때만 사용
		}

		graphics.drawImage(oldImage, 0, 0, oldImage.getWidth(), oldImage.getHeight(), null);

		FileOutputStream fos = null;

		try {
			fos = new FileOutputStream(new java.io.File(path + "_" + rotate));
			ImageIO.write(newImage, "png", fos);
		} catch (IOException e) {
			LOGGER.error("fail to process FileUtil transRotate : {}", e);
		} finally {
			if(fos != null) fos.close();
		}

		return path + "_" + rotate;
	}

	/**
	 * 이미지 리사이즈
	 *
	 * @Author : 임종호
	 * @Date : 2020. 9. 17.
	 * @Method Name : ImageResize
	 * @return : BufferedImage
	 */
	public static BufferedImage ImageResize(BufferedImage image, float stdrSize) {
		int width = image.getWidth();
		int height = image.getHeight();
		float rate = (float) (Math.round(width / stdrSize * 1000) / 1000.0);
		// 최소, 최대 비율 지정
		if (rate < 1) {
			rate = 1.0f;
		} else if (rate > 4) {
			rate = 4.0f;
		}
		// 이미지 리사이즈
		MultiStepRescaleOp rescale = new MultiStepRescaleOp(Math.round(width / rate), Math.round(height / rate));
		rescale.setUnsharpenMask(AdvancedResizeOp.UnsharpenMask.Soft);
		return rescale.filter(image, null);
	}

	/**
	 * PDF 파일을 읽어 이미지를 생성한다.
	 *
	 * @Author : 임종호
	 * @Date : 2020. 9. 18.
	 * @Method Name : imageWrite
	 * @return : void
	 */
	public static void pdfImageWrite(PDFRenderer pdfRenderer, int i, String imgFileName) {
		try {
			BufferedImage image = pdfRenderer.renderImageWithDPI(i, 300, ImageType.RGB);
			ImageIO.write(FileUtil.ImageResize(image, 5000.0f), "png", new java.io.File(imgFileName));
		} catch (Exception e) {
			LOGGER.error("fail to process FileUtil pdfImageWrite : {}", e);
			java.io.File file = new java.io.File(imgFileName);
			if (file.exists()) {
				file.delete();
			}
		}
	}

	/**
	 * TIFF 파일을 읽어 이미지를 생성한다.
	 * @Author : 임종호
	 * @Date   : 2020. 9. 18.
	 * @Method Name : tiffImageWrite
	 * @return : void
	 */
	public static void tiffImageWrite(ImageDecoder imageDecoder, int i, String imgFileName) {
		try {
			// 첫페이지 생성, 이미지 리사이즈 이후 저장
			RenderedImage page = imageDecoder.decodeAsRenderedImage(i);
			BufferedImage image = PlanarImage.wrapRenderedImage(page).getAsBufferedImage();
			// 이미지 리사이즈 이후 저장
			ImageIO.write(FileUtil.ImageResize(image, 5000.0f), "png", new java.io.File(imgFileName));
		} catch (Exception e) {
			LOGGER.error("fail to process FileUtil tiffImageWrite : {}", e);
			java.io.File file = new java.io.File(imgFileName);
			if (file.exists()) {
				file.delete();
			}
		}
	}

}
