package egovframework.com.cmm;

import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.io.Serializable;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.cop.bbs.service.EgovBBSCommentService;
import egovframework.com.utl.fcc.service.EgovFileUploadUtil;
import egovframework.com.utl.fcc.service.EgovFormBasedFileVo;


/**
  * @FileName : FileUpload.java
  * @Project : gbict
  * @Date : 2016. 6. 29. 
  * @작성자 : 전한석
  * @변경이력 :
  * @프로그램 설명 : ckeditor 의 이미지 업로드를 하기 위한 기능구현
  * 		   
  */
@SuppressWarnings("serial")
@Controller
public class FileUploadController implements Serializable {


	/**
	  * @Method Name : ckeditorImageUpload
	  * @작성자 : 전한석
	  * @작성일 : 2016. 6. 29.
	  * @변경이력 : 
	  * @Method 설명 :ckeditor 의 이미지 업로드를 하기 위한 기능구현
	  * @param request
	  * @param response
	  * @param upload
	  * @throws Exception
	  */
	@RequestMapping(value = "/ckeditor/ckeditorImageUpload.do", method = RequestMethod.POST)
	public void ckeditorImageUpload(HttpServletRequest request, HttpServletResponse response, @RequestParam MultipartFile upload) throws Exception {

		OutputStream out = null;
		PrintWriter printWriter = null;
		response.setCharacterEncoding("utf-8");
		response.setContentType("text/html;charset=utf-8");
		String url = null;

		try {
			//프로퍼티의 이미지 경로 지정
			final String uploadDir = EgovProperties.getProperty("Globals.fileStorePath");
			//CommonsMultipartResolver 에서 자동으로 잡아줌
			final long maxFileSize = 1024 * 1024 * 600;
			//전자정부 프레임워크에서 제공되는 메서드에서 maxFileSize 파라메터만 받고, 사용되지는 않음
			List<EgovFormBasedFileVo> list = EgovFileUploadUtil.uploadFiles(request, uploadDir, maxFileSize);

			if (list.size() > 0) {
				EgovFormBasedFileVo vo = list.get(0); // 첫번째 이미지

				url = request.getContextPath() + "/utl/web/imageSrc.do?" + "path=" + vo.getServerSubPath() + "&physical=" + vo.getPhysicalName() + "&contentType=" + vo.getContentType();

			}

			//저장된 이미지는 'CKEditorFuncNum'의 이름으로 콜백된다
			String callback = request.getParameter("CKEditorFuncNum");

			printWriter = response.getWriter();
			String fileUrl = url; // url경로

			printWriter.println("<script type='text/javascript'>window.parent.CKEDITOR.tools.callFunction(" + callback + ",'" + fileUrl + "','이미지를 업로드 하였습니다.'" + ")</script>");
			printWriter.flush();

		} catch (IOException e) {
			e.printStackTrace();
		} finally {
			try {
				if (out != null) {
					out.close();
				}
				if (printWriter != null) {
					printWriter.close();
				}
			} catch (IOException e) {
				e.printStackTrace();
			}
		}

		return;
	}
}
