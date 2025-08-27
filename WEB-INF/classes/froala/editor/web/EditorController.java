package froala.editor.web;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.servlet.view.RedirectView;

import com.google.gson.Gson;
import com.sun.media.jai.codec.FileSeekableStream;
import com.sun.media.jai.codec.ImageCodec;
import com.sun.media.jai.codec.ImageDecoder;

import egovframework.com.cmm.service.EgovProperties;
import egovframework.rte.fdl.property.EgovPropertyService;
import froala.editor.EditorFileVO;
import froala.editor.EditorVO;
import froala.editor.File;
import froala.editor.Image;
import froala.editor.Utils;
import froala.editor.Video;
import froala.editor.file.FileOptions;
import froala.editor.image.ImageOptions;
import froala.editor.service.EditorService;
import froala.editor.utils.CommonUtil;
import froala.editor.video.VideoOptions;


/**
 * froala editor Controller
 */
@Controller
@RequestMapping("/editor")
public class EditorController {
	private static final Logger logger = LoggerFactory.getLogger(EditorController.class);

	private static final String fileRoute = EgovProperties.getProperty("editor.fileRoute");
	private static final String tempFileRoute = EgovProperties.getProperty("editor.fileTempRoute");

	/** EgovSampleService */
	@Resource(name = "editorService")
	private EditorService editorService;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	/**
	 * 초기 에디터 샘플
	 * @return
	 */
	@RequestMapping(value="/sample.do", method=RequestMethod.GET)
	public String getEditor(
			@RequestParam(required=false) String id
			, Model model
			) {
		if( id != null ) {
//			model.addAttribute("result", editorService.selectEditor(id));
		}
		return "editor/main";
	}

	/**
	 * 에디터 저장 샘플용
	 * @param request
	 * @return
	 */
	@RequestMapping(value="/save.do")
	public RedirectView regEditor(
			HttpServletRequest request
			, @ModelAttribute EditorVO editorVO
			, RedirectAttributes rediectAttributes
			) {
		CommonUtil.viewRequestParams(request);
		RedirectView rv = new RedirectView();

		if( editorVO.getId() == null ) {
//			Long newId = (Long) editorService.insertEditor(editorVO);
//			editorVO.setId(newId);
		} else {
//			editorService.updateEditor(editorVO);
		}

		rv.setAttributesMap(editorVO.convertMap());
		rv.setUrl("/editor/sample.do");
		return rv;
	}

	/**
	 * 에디터용 파일 업로드
	 * @param request
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/uploadFile.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String upload_file(
			HttpServletRequest request
			) throws Exception {

		FileOptions options = new FileOptions();
		options.setValidation(null);

		EditorFileVO fileVO = new EditorFileVO();
		try {
			fileVO = File.upload(request, Utils.getAddDateRoute(fileRoute), options);

			// DB부분
			String fileId = editorService.insertEditorFile(fileVO);
			fileVO.setFileId(fileId);
//			responseData.put("link", FileOptions.downloadDefault + fileId);
		} catch (Exception e) {
			logger.error("fail to process EditorController upload_file {}", e);
			Map<String, Object> responseData = new HashMap<>();
			responseData.put("error", "fail to process Editor 파일업로드");
		}
		String returnObj = new Gson().toJson(fileVO);
		return returnObj;
	}

	/**
	 * 에디터용 이미지 업로드
	 * @param request
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/uploadImage.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String upload_image(
			HttpServletRequest request
			) throws Exception {
		ImageOptions options = new ImageOptions();
		options.setValidation(null);

		EditorFileVO fileVO = new EditorFileVO();
		try {
			fileVO = Image.upload(request, Utils.getAddDateRoute(fileRoute), options); // Use default
															// image
															// validation.

			// DB부분
			String fileId = editorService.insertEditorFile(fileVO);
			fileVO.setFileId(fileId);
//			responseData.put("link", ImageOptions.downloadDefault + fileId);
		} catch (Exception e) {
			logger.error("fail to process EditorController upload_image {}", e);
			Map<Object, Object> responseData = new HashMap<>();
			responseData.put("error", "fail to process Editor 이미지 업로드");
		}
		String returnObj = new Gson().toJson(fileVO);
		return returnObj;
	}

	/**
	 * 에디터 파일 삭제
	 * @param request
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/deleteFile.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String delete_file(
			HttpServletRequest request
			, HttpServletResponse response
			) throws Exception {
		FileOptions options = new FileOptions();

		String src = request.getParameter("src");
		String fileId = src.replace(options.getDownloadUrl(), "");

		EditorFileVO fileVO = new EditorFileVO();
		try {
			// DB부분
			fileVO = editorService.selectEditorFile(fileId);
//			editorService.deleteEditorFile(fileId);

			// 파일 삭제하지 않음
//			File.delete(request, fileVO.getFullPath());
		} catch (Exception e) {
			logger.error("fail to process EditorController delete_file {}", e);
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
		}

		String returnObj = new Gson().toJson(fileVO);
		return returnObj;
	}

	/**
	 * 에디터 이미지 삭제
	 * @param request
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/deleteImage.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String delete_image(
			HttpServletRequest request
			, HttpServletResponse response
			) throws Exception {
		ImageOptions options = new ImageOptions();

		String src = request.getParameter("src");
		String fileId = src.replace(options.getDownloadUrl(), "");

		EditorFileVO fileVO = new EditorFileVO();
		try {
			// DB부분
			fileVO = editorService.selectEditorFile(fileId);
//			editorService.deleteEditorFile(fileId);

			// 파일 삭제하지 않음
//			File.delete(request, fileVO.getFullPath());
		} catch (Exception e) {
			logger.error("fail to process EditorController deleteImage {}", e);
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
		}
		String returnObj = new Gson().toJson(fileVO);
		return returnObj;
	}

	/**
	 * 첨부파일 목록 정보
	 * @param fileVO fileId형식 : EFI_0000~~,EFI_0000~~
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/fileList.do", produces="application/json; charset=utf8")
	@ResponseBody
	public String fileList(@ModelAttribute EditorFileVO fileVO) throws Exception {
		String fileId = fileVO.getFileId();
		List<EditorFileVO> list = new ArrayList<>();
		if( fileId != null && fileId != "" ) {
			for( String tmp : fileId.split(",") ) {
				list.add(editorService.selectEditorFile(tmp));
			};
		}
		String returnObj = new Gson().toJson(list);
		return returnObj;
	}

	/**
	 * pdf, tiff, tif 해당 파일에 대한 전체 페이지 수를 가져온다
	 * @param fileVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/fileMaxSizeInfo.do", produces="application/json; charset=utf8")
	@ResponseBody
	public String fileMaxSizeInfo(@ModelAttribute EditorFileVO fileVO) throws Exception {
		fileVO = editorService.selectEditorFile(fileVO.getFileId());
		String fileExtSn = fileVO.getFileExtsn();
		int pageCount = 1;
		if( "pdf,tif,tiff".indexOf(fileExtSn) > -1 ) {
			if (fileExtSn.equals("pdf")) {
				try {
					java.io.File file = new java.io.File(fileVO.getFullPath());
					PDDocument pdfDoc = PDDocument.load(file); //Document 생성
					pageCount = pdfDoc.getPages().getCount();
				} catch  (Exception e) {
					logger.error("fail to process EditorController fileMaxSizeInfo {}", e);
				}
			} else {
				try {
					FileSeekableStream fss = new FileSeekableStream(fileVO.getFullPath());
					ImageDecoder imgdec = ImageCodec.createImageDecoder("tiff", fss, null);
					pageCount = imgdec.getNumPages();
				} catch  (Exception e) {
					logger.error("fail to process EditorController fileMaxSizeInfo {}", e);
				}
			}
		}

		String returnObj = new Gson().toJson(pageCount);
		return returnObj;
	}

	/**
	 * 에디터용 동영상 업로드
	 *
	 * @param request
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/uploadVideo.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String upload_video (HttpServletRequest request) throws Exception {

		VideoOptions options = new VideoOptions ();
		//		options.setValidation(new VideoValidation ());

		EditorFileVO fileVO = new EditorFileVO ();
		try {
			fileVO = Video.upload (request, fileRoute, options);

			// DB넣지 말고 저장시에 한번에 넣을수 있는 방법
			// DB부분
			String fileId = editorService.insertEditorFile (fileVO);
			fileVO.setFileId (fileId);
			// responseData.put("link", FileOptions.downloadDefault + fileId);
		} catch (Exception e) {
			logger.error("fail to process EditorController upload_video {}", e);
			Map<String, Object> responseData = new HashMap<> ();
			responseData.put ("error", "fail to process Edtior 동영상 업로드");
		}
		EditorFileVO resultVO = new EditorFileVO ();
		resultVO.setLink (fileVO.getLink ());
		String returnObj = new Gson ().toJson (resultVO);
		return returnObj;
	}

	/**
	 * 첨부파일 목록 import용
	 * @param fileVO
	 * @param displayType simple: 간단히, detail: 상세
	 * @param title
	 * @param divId
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/fileListView.do")
	public String fileListView(
			@ModelAttribute EditorFileVO fileVO
			, @RequestParam(required=false) String viewType
			, Model model) throws Exception {
		String fileId = fileVO.getFileId();
		List<EditorFileVO> list = new ArrayList<>();
		if( fileId != null && fileId != "" ) {
			for( String tmp : fileId.split(",") ) {
				list.add(editorService.selectEditorFile(tmp));
			};
		}
		model.addAttribute("resultList", list);
		if( viewType != null && viewType.equals("image") ) {
			return "egovframework/com/cmm/fms/ImageFileList";
		} else {
			return "egovframework/com/cmm/fms/EditorFileList";
		}
	}
}
