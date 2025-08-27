package egovframework.com.sppartners.efd.web;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovBasicLogger;
import egovframework.com.cmm.util.EgovResourceCloseHelper;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.ext.jfile.GlobalVariables;
import egovframework.com.ext.jfile.JProperties;
import egovframework.com.ext.jfile.service.JFile;
import egovframework.com.ext.jfile.service.JFileDetails;
import egovframework.com.ext.jfile.service.impl.JFileVO;
import egovframework.com.ext.jfile.view.JfileDownloadView;
import egovframework.com.sppartners.efd.service.CnsulCnrs;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.HwpFileMngUtil;
import egovframework.com.sppartners.efd.service.PreApprovalService;
import egovframework.com.sppartners.efd.service.PreApprovalVO;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 이전데이터에 대한 controller 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 11.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 11.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class PreApprovalController {
	
	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Resource(name="preApprovalService")
	private PreApprovalService preApprovalService;
	
	@Resource(name="configService")
	private ConfigService configService;
	
	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;
	
	// 첨부파일 관련
	/*@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileService;

	@Resource(name="EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;
	
	@Resource(name="HwpFileMngUtil")
	private HwpFileMngUtil hwpFileUtil;*/
	
	
	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;
	
	@Autowired
	private DefaultBeanValidator beanValidator;
	
	/**
	 * 문서함 - 이전데이터
	 * 이전데이터 목록 정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/pre/PreApprovalList.do")
	public String preApprovalList(
			@ModelAttribute PreApprovalVO preApprovalVO
			, Model model
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		preApprovalVO.setLoginVO(user);
		
		// EgovPropertyService.mapMaterial
		preApprovalVO.setPageSize(propertiesService.getInt("pageSize"));

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(preApprovalVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(preApprovalVO.getPageUnit());
		paginationInfo.setPageSize(preApprovalVO.getPageSize());

		preApprovalVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		preApprovalVO.setLastIndex(paginationInfo.getLastRecordIndex());
		preApprovalVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		int totCnt = preApprovalService.selectPreApprovalTotCnt(preApprovalVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("resultList", preApprovalService.selectPreApprovalList(preApprovalVO));
		
		Map<String, Object> param = new HashMap<String, Object>();
		param.put("companyID", "1");
		model.addAttribute("formList", preApprovalService.selectPreApprovalFormList(param));
		
		return "egovframework/sppartners/efd/pre/efdPreApprovalList";
		
	}
	
	/**
	 * 문서함 - 이전데이터
	 * 이전데이터 상세정보를 조회한다.
	 * @param preApprovalVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/pre/PreApprovalView.do")
	public String preApprovalView(
			@ModelAttribute PreApprovalVO preApprovalVO
			, HttpServletRequest request
			, Model model
			) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		PreApprovalVO vo = preApprovalService.selectPreApproval(preApprovalVO);
		
		// 문서html 데이터 변경
		String html = vo.getContentHTML();
		String path = request.getContextPath();
		String css = html.replace("http://ekp.pohangtp.org:8080/DeskPlusEIP/Design/SiteBase/ko/base/css/DeskPlusApprovalView.css", path+"/css/pohangTp/sp_css/DeskPlusApprovalView.css");
		String logo = css.replace("http://ekp.pohangtp.org:8080/DeskPlusEIP/Design/PohangLogo.jpg", path+"/images/pohangTp/approval/PohangLogo.JPG");
		String sign = logo.replace("http://ekp.pohangtp.org:8080/DeskplusEIP/FileData/1/approval", path+"/efd/pre/Imageview.do?path=/home/gbict/upload/approval/preData/FileData/1/Approval");		// 본서버용
		//String sign = logo.replace("http://ekp.pohangtp.org:8080/DeskplusEIP/FileData/1/approval", path+"/efd/pre/Imageview.do?path=C:/DeskplusEIP/FileData/1/Approval");		// 추후 수정필요
		
		vo.setContentHTML(sign);
		
		model.addAttribute("result", vo);
		
		return "egovframework/sppartners/efd/pre/efdPreApprovalView";
	}
	
	
	
	/**
	 * 브라우저 구분 얻기.
	 *
	 * @param request
	 * @return
	 */
	private String getBrowser(HttpServletRequest request) {
		String header = request.getHeader("User-Agent");
		if (header.indexOf("MSIE") > -1) {
			return "MSIE";
		} else if (header.indexOf("Trident") > -1) { // IE11 문자열 깨짐 방지
			return "Trident";
		} else if (header.indexOf("Chrome") > -1) {
			return "Chrome";
		} else if (header.indexOf("Opera") > -1) {
			return "Opera";
		}
		return "Firefox";
	}

	/**
	 * Disposition 지정하기.
	 *
	 * @param filename
	 * @param request
	 * @param response
	 * @throws Exception
	 */
	private void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) throws Exception {
		String browser = getBrowser(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("MSIE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Trident")) { // IE11 문자열 깨짐 방지
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");
		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";
		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();
			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);
				if (c > '~') {
					sb.append(URLEncoder.encode("" + c, "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();
		} else {
			throw new IOException("Not supported browser");
		}

		response.setHeader("Content-Disposition", dispositionPrefix + encodedFilename);

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}

	/**
	 * 첨부파일로 등록된 파일에 대하여 다운로드를 제공한다.
	 *
	 * @param commandMap
	 * @param response
	 * @throws Exception
	 */
	@RequestMapping(value = "/efd/pre/PreApprovalFileDown.do")
	public void cvplFileDownload(@RequestParam Map<String, Object> commandMap, HttpServletRequest request, HttpServletResponse response) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();

		if (isAuthenticated) {

			FileVO fvo = new FileVO();
			fvo.setFileStreCours((String) commandMap.get("fileStreCours"));
			fvo.setStreFileNm((String) commandMap.get("streFileNm"));
			fvo.setOrignlFileNm((String) commandMap.get("orignlFileNm"));

			File uFile = new File(fvo.getFileStreCours(), fvo.getStreFileNm());
			long fSize = uFile.length();

			if (fSize > 0) {
				String mimetype = "application/x-msdownload";

				//response.setBufferSize(fSize);	// OutOfMemeory 발생
				response.setContentType(mimetype);
				//response.setHeader("Content-Disposition", "attachment; filename=\"" + URLEncoder.encode(fvo.getOrignlFileNm(), "utf-8") + "\"");
				setDisposition(fvo.getOrignlFileNm(), request, response);
				//response.setContentLength(fSize);

				/*
				 * FileCopyUtils.copy(in, response.getOutputStream());
				 * in.close();
				 * response.getOutputStream().flush();
				 * response.getOutputStream().close();
				 */
				BufferedInputStream in = null;
				BufferedOutputStream out = null;

				try {
					in = new BufferedInputStream(new FileInputStream(uFile));
					out = new BufferedOutputStream(response.getOutputStream());

					FileCopyUtils.copy(in, out);
					out.flush();
				} catch (IOException ex) {
					// 다음 Exception 무시 처리
					// Connection reset by peer: socket write error
					EgovBasicLogger.ignore("IO Exception", ex);
				} finally {
					EgovResourceCloseHelper.close(in, out);
				}

			} else {
				response.setContentType("application/x-msdownload");

				PrintWriter printwriter = response.getWriter();
				
				printwriter.println("<html>");
				printwriter.println("<br><br><br><h2>Could not get file name:<br>" + fvo.getOrignlFileNm() + "</h2>");
				printwriter.println("<br><br><br><center><h3><a href='javascript: history.go(-1)'>Back</a></h3></center>");
				printwriter.println("<br><br><br>&copy; webAccess");
				printwriter.println("</html>");
				
				printwriter.flush();
				printwriter.close();
			}
		}
	}
	
	
	/**
	 * 이미지 파일일 경우 미리보기를 한다.
	 * @param fileVO
	 * @return
	 */
	@RequestMapping("/efd/pre/Imageview.do")
	public ModelAndView preview(String path) {
		JFile previewFile = new JFile(path);
		return new ModelAndView(JfileDownloadView.NAME, JfileDownloadView.MODELNAME, previewFile);
	}
}
