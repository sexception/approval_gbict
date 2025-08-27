package egovframework.com.sppartners.efd.web;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovBasicLogger;
import egovframework.com.cmm.util.EgovResourceCloseHelper;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.DocumentService;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.HwpFileMngUtil;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 전자결재 문서함에 대한 controller 클래스를 정의한다.
 *
 * @author 임종호
 * @since 2016. 9. 2.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 2.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class DocumentController {

	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name="documentService")
	private DocumentService documentService;

	@Resource(name="draftingService")
	private DraftingService draftingService;

	@Resource(name="configService")
	private ConfigService configService;

	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;

    @Resource(name="HwpFileMngUtil")
	private HwpFileMngUtil hwpFileUtil;

 // 첨부파일 관련
 	@Resource(name = "EgovFileMngPortalService")
 	private EgovFileMngPortalService fileService;

	/**
	 * 문서함 - 문서관리
	 * 문서관리 정보 리스트를 조회한다
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/document/DocumentList.do")
	public String selectDocumentList(
			@ModelAttribute CnsulVO cnsulVO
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
		model.addAttribute("userVO", user);

//		if( cnsulVO.getLoginVO() != null && cnsulVO.getLoginVO().getOrgnztId() != null ) {
//			user.setOrgnztId(cnsulVO.getLoginVO().getOrgnztId());
//			cnsulVO.setLoginVO(user);
//		}

		String tmpAuthor = "";
		if( user.getAuthor() != null ) {
			if( user.getAuthor().indexOf("G") > -1 ) {
				tmpAuthor = "G";
			}
		}
		cnsulVO.setAuthor(tmpAuthor);

		cnsulVO.setApplcntId(user.getUniqId());

		if( cnsulVO.getCnsulSttus() == null )
			cnsulVO.setCnsulSttus("04");

		// 검색시 필요한 문서양식 목록
		DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);

		// EgovPropertyService.mapMaterial
		cnsulVO.setPageSize(propertiesService.getInt("pageSize"));

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(cnsulVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(cnsulVO.getPageUnit());
		paginationInfo.setPageSize(cnsulVO.getPageSize());

		cnsulVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		cnsulVO.setLastIndex(paginationInfo.getLastRecordIndex());
		cnsulVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = documentService.selectDocumentTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);

		model.addAttribute("cnsulList", documentService.selectDocumentList(cnsulVO));
		
		// 출장대장 시 모든 부서목록 조회(검색 조건)
		String tUniqId = user.getUniqId();
		String tAuthor = user.getAuthor();
		if ("FORM02".equals(cnsulVO.getFormTy())) {
			user.setUniqId("USRCNFRM_00000000000");
			user.setAuthor("A");
		}
		model.addAttribute("ctsChildList", draftingService.selectAuthorCheckHiddenForOrgnzt(user.getUniqId(), user.getAuthor()));
		user.setUniqId(tUniqId);
		user.setAuthor(tAuthor);
		return "egovframework/sppartners/efd/document/efdDocumentList";
	}

	/**
	 * 문서함 - 문서관리
	 * 문서관리 상세 정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/document/DocumentView.do")
	public String selectApprovalView(
			@ModelAttribute CnsulVO cnsulVO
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

		model.addAttribute("userVO", user);

		// 품의정보
		CnsulVO cnResult = draftingService.selectDrafting(cnsulVO);

		// 결재이력 중 최신 하나의 정보와 결재이력 상세(휴가품의이력 등등) 정보
		Map<String, Object> hisResult = draftingService.selectSanctnHist(cnResult);

		// 문서양식변수정보 결재이력상세와 매칭시키기 위해
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setDocFormId(cnResult.getDocFormId());
		List<?> docFormParamVO = configService.selectDocFormParamList(docFormVO);

		model.addAttribute("result", cnResult);
		model.addAttribute("sanctnHist", hisResult);
		model.addAttribute("docFormParamVO", docFormParamVO);

		return "egovframework/sppartners/efd/document/efdDocumentView";
	}

	/**
	 * 문서함 - 문서관리
	 * 문서관리 정보 리스트를 조회한다
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/document/DocumentMasterList.do")
	public String selectDocumentMasterList(
			@ModelAttribute CnsulVO cnsulVO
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
		cnsulVO.setLoginVO(user);
		cnsulVO.setApplcntId(user.getUniqId());

		if( cnsulVO.getCnsulSttus() == null )
			cnsulVO.setCnsulSttus("04");

		// 검색시 필요한 문서양식 목록
		DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);

		// EgovPropertyService.mapMaterial
		cnsulVO.setPageSize(propertiesService.getInt("pageSize"));

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(cnsulVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(cnsulVO.getPageUnit());
		paginationInfo.setPageSize(cnsulVO.getPageSize());

		cnsulVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		cnsulVO.setLastIndex(paginationInfo.getLastRecordIndex());
		cnsulVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = documentService.selectDocumentMasterTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);

		model.addAttribute("cnsulList", documentService.selectDocumentMasterList(cnsulVO));

		return "egovframework/sppartners/efd/document/efdDocumentMasterList";
	}

	/**
	 * 문서함 - 문서관리
	 * 문서관리 상세 정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/document/DocumentMasterView.do")
	public String selectDocumentMastrView(
			@ModelAttribute CnsulVO cnsulVO
			, Model model
			) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;

		String tmpAuthor = "";
		if( user.getAuthor() != null ) {
			if( user.getAuthor().indexOf("A") > -1 ) {
				tmpAuthor = "A";
			}
		}
		user.setTmpAuthor(tmpAuthor);

		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false || !user.getTmpAuthor().equals("A")){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		model.addAttribute("userVO", user);

		// 품의정보
		CnsulVO cnResult = draftingService.selectDrafting(cnsulVO);

		// 결재이력 중 최신 하나의 정보와 결재이력 상세(휴가품의이력 등등) 정보
		Map<String, Object> hisResult = draftingService.selectSanctnHist(cnResult);

		// 문서양식변수정보 결재이력상세와 매칭시키기 위해
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setDocFormId(cnResult.getDocFormId());
		List<?> docFormParamVO = configService.selectDocFormParamList(docFormVO);

		model.addAttribute("result", cnResult);
		model.addAttribute("sanctnHist", hisResult);
		model.addAttribute("docFormParamVO", docFormParamVO);

		return "egovframework/sppartners/efd/document/efdDocumentMasterView";
	}

	/**
	 * 한글문서를 수정한다.
	 * @param param
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/ModiHwp.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String ModiHwp(
			@RequestParam Map<String, Object> param
			) throws Exception {
		FileVO hwpFvo = null;
		String atchFileId = (String) param.get("fileId");
		String fileName = (String) param.get("orignlFileNm");

		String hwpData = (String) param.get("modiData");
		int hwpCnt = new Integer((String) param.get("fileSn"));
		hwpFvo = hwpFileUtil.parseHwpFileInf(hwpData, "HWP_", hwpCnt, atchFileId, "", fileName);

		List<FileVO> hwpFvoList = new ArrayList<FileVO>();
		hwpFvoList.add(hwpFvo);
		fileService.updateFileInfs(hwpFvoList);

		return "true";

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
	@RequestMapping(value = "/efd/ApprovalFileDown.do")
	public void cvplFileDownload(@RequestParam Map<String, Object> commandMap, @RequestParam String[] arrCnsulId, HttpServletRequest request, HttpServletResponse response) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();

		if (isAuthenticated) {
			String storePathString = "";
			storePathString = EgovProperties.getProperty("Globals.fileStorePathApproval");

			String tmpFileName = Long.toString(new Date().getTime()) + ".zip";
			String zipFileName = storePathString + tmpFileName;
			String downFileName = "";

			byte[] buf = new byte[2048];
			ZipOutputStream zout = new ZipOutputStream(new FileOutputStream(zipFileName));

			for( int i=0; i < arrCnsulId.length; i++ ) {
				// 한글문서 정보
				FileVO fvo = new FileVO();
				CnsulVO cnsulVO = new CnsulVO();
				cnsulVO.setCnsulId(arrCnsulId[i]);
				fvo = draftingService.selectFileInfWithCnsul(cnsulVO);
				
				// 폴더 추가
				String folderName = fvo.getOrignlFileNm().replaceAll(".hwp", "") + "/";
				zout.putNextEntry(new ZipEntry(folderName));
				zout.closeEntry();
				
				File cFile = new File(fvo.getFileStreCours(), fvo.getStreFileNm());
				FileInputStream tin = new FileInputStream(cFile);

				Path p = Paths.get(fvo.getOrignlFileNm());
				String fileName = p.getFileName().toString();

				if( i == 0 ) {
					downFileName = fileName.replaceAll(".hwp", "");
				}
				ZipEntry ze = new ZipEntry(folderName + fileName);
				zout.putNextEntry(ze);

				int len;
				while ((len = tin.read(buf)) > 0) {
					zout.write(buf, 0, len);
				}

				zout.closeEntry();
				tin.close();

				// 첨부파일
				List<FileVO> listFvo = draftingService.selectAtchFileInfWithCnsul(cnsulVO);
				for( FileVO vo : listFvo ) {
					cFile = new File(vo.getFileStreCours(), vo.getStreFileNm());
					tin = new FileInputStream(cFile);

					p = Paths.get(vo.getOrignlFileNm());
					fileName = p.getFileName().toString();

					ze = new ZipEntry(folderName + fileName);
					zout.putNextEntry(ze);

					while ((len = tin.read(buf)) > 0) {
						zout.write(buf, 0, len);
					}

					zout.closeEntry();
					tin.close();
				}
			}
			if( arrCnsulId.length > 1 ) {
				downFileName += "외 " + Integer.toString(arrCnsulId.length -1) + "종";
			}

			zout.close();

			File uFile = new File(storePathString, tmpFileName);
			long fSize = uFile.length();

			if( fSize > 0 ) {
				String mimetype = "application/x-msdownload";
				response.setContentType(mimetype);
				setDisposition(downFileName + ".zip", request, response);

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
					uFile.delete();
				}
			} else {
				response.setContentType("application/x-msdownload");

				PrintWriter printwriter = response.getWriter();

				printwriter.println("<html>");
				printwriter.println("<br><br><br><h2>Could not get file name:<br>" + downFileName + "</h2>");
				printwriter.println("<br><br><br><center><h3><a href='javascript: history.go(-1)'>Back</a></h3></center>");
				printwriter.println("<br><br><br>&copy; webAccess");
				printwriter.println("</html>");

				printwriter.flush();
				printwriter.close();
			}

		}
	}
}
