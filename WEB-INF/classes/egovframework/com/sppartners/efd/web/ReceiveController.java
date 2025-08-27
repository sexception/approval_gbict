package egovframework.com.sppartners.efd.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cop.smt.sim.service.IndvdlSchdulManageVO;
import egovframework.com.cop.smt.sim.service.impl.IndvdlSchdulManageDao;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.adb.service.AdbUserService;
import egovframework.com.sppartners.adb.vo.AdbUser;
import egovframework.com.sppartners.efd.service.CertificateVO;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.OdRequestVO;
import egovframework.com.sppartners.efd.service.ReceiveService;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 전자결재 접수함에 대한 controller 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 9. 22.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 22.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class ReceiveController {
	
	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Resource(name="draftingService")
	private DraftingService draftingService;
	
	@Resource(name="receiveService")
	private ReceiveService receiveService;
	
	@Resource(name="configService")
	private ConfigService configService;
	
	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;
	
	@Resource(name="adbUserService")
	private AdbUserService adbUserService;
	
	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;
    
    // 첨부파일 관련
 	@Resource(name = "EgovFileMngPortalService")
 	private EgovFileMngPortalService fileService;

 	@Resource(name = "EgovFileMngUtil")
 	private EgovFileMngUtil fileUtil;
	
	@Autowired
	private DefaultBeanValidator beanValidator;
	
	/** 일정정보DAO */
	@Resource(name="indvdlSchdulManageDao")
	private IndvdlSchdulManageDao indvdlSchdulManageDao;
	
	/**
	 * 접수함 - 접수대기문서
	 * 접수대기문서 목록을 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/WaitingList.do")
	public String selectWaitingList(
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
		
		String tmpAuthor = "";
		if( user.getAuthor() != null ) {
			if( user.getAuthor().indexOf("A") > -1 ) {
				tmpAuthor = "A";
			}
		}
		cnsulVO.setAuthor(tmpAuthor);
		
		cnsulVO.setLoginVO(user);
		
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
		
		int totCnt = receiveService.selectWaitingTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("waitingList", receiveService.selectWaitingList(cnsulVO));

		return "egovframework/sppartners/efd/receive/efdWaitingList";
	}
	
	/**
	 * 접수함 - 접수대기문서
	 * 접수를 위한 기안문을 불러온다.
	 * @param cnsulVO 품의정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/receive/WaitingView.do")
	public String waitingView(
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
		
		model.addAttribute("result", cnResult);
		model.addAttribute("sanctnHist", hisResult);
		
		return "egovframework/sppartners/efd/receive/efdWaitingView";
	}
	
	/**
	 * 접수함 - 접수대기문서
	 * 접수를 등록 진행한다.
	 * @param cnsulVO 품의정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/receive/ReceiveView.do")
	public String receiveView(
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
		
		//공통코드  문서양식분류 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM101");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("formTy", listComCode);
		
		// 문서양식 목록
		DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);
		
		// 수신문서양식
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setFormTyNm("수신문서양식");
				
		model.addAttribute("docFormVO", configService.selectDocFormOne(docFormVO));
		
		CnsulVO tmpCnsul = new CnsulVO();
		tmpCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
		switch (cnsulVO.getDocFormVO().getFormSj()) {
		case "국내출장품의서":
			model.addAttribute("dtCnsul", draftingService.selectDtCnsul(tmpCnsul));
			model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/dtcnsul/efdDtCnsulModify");
			break;
		case "해외출장품의서":
			model.addAttribute("btCnsul", draftingService.selectBtCnsul(tmpCnsul));
			model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/btcnsul/efdBtCnsulModify");
			break;
		case "출장복명서":
			model.addAttribute("btResult", draftingService.selectBtResult(tmpCnsul));
			model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/btresult/efdBtResultModify");
			break;
		case "초과근무명령서":
			model.addAttribute("otoCnsul", draftingService.selectOtoCnsul(tmpCnsul));
			model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/otocnsul/efdOtoCnsulModify");
			break;
		case "초과근무내역서":
			model.addAttribute("otsCnsul", draftingService.selectOtsCnsul(tmpCnsul));
			model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/otscnsul/efdOtsCnsulModify");
			break;
		case "검사조서":
			model.addAttribute("erCnsul", draftingService.selectErCnsul(tmpCnsul));
			model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/ercnsul/efdErCnsulModify");
			break;
		case "교육신청서":
			model.addAttribute("eduCnsul", draftingService.selectEduCnsul(tmpCnsul));
			model.addAttribute("importFormPage", "egovframework/sppartners/efd/form/educnsul/efdEduCnsulModify");
			break;
		default:
			break;
		}
		
		return "egovframework/sppartners/efd/receive/efdReceiveRegist";
	}
	
	/**
	 * 접수함 - 공문접수신청
	 * 공문접수신청 목록을 조회한다.
	 * @param cnsulVO 품의정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/receive/OdRequestList.do")
	public String selectOdRequestList(
			@ModelAttribute OdRequestVO odRequestVO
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
		
		model.addAttribute("user", user);
		
		odRequestVO.setRegId(user.getUniqId());
		
		// EgovPropertyService.mapMaterial
		odRequestVO.setPageSize(propertiesService.getInt("pageSize"));

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(odRequestVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(odRequestVO.getPageUnit());
		paginationInfo.setPageSize(odRequestVO.getPageSize());

		odRequestVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		odRequestVO.setLastIndex(paginationInfo.getLastRecordIndex());
		odRequestVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		int totCnt = receiveService.selectOdRequestTotCnt(odRequestVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("resultList", receiveService.selectOdRequestList(odRequestVO));
		return "egovframework/sppartners/efd/receive/efdOdRequestList";
	}
	
	/**
	 * 접수함 - 공문접수신청
	 * 공문접수신청을 등록 진행한다.
	 * @param odRequestVO 공문접수신청 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/receive/OdRequestRegistView.do")
	public String selectOdRequestRegist(
			@ModelAttribute OdRequestVO odRequestVO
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
		
		model.addAttribute("user", user);
		
		if( odRequestVO.getOdrId() != null && !odRequestVO.getOdrId().equals("") ) {
			model.addAttribute("odRequestVO", receiveService.selectOdRequest(odRequestVO));
		}
		
		return "egovframework/sppartners/efd/receive/efdOdRequestRegist";
	}
	
	/**
	 * 접수함 - 공문접수신청
	 * 공문접수신청을 등록.
	 * @param odRequestVO 공문접수신청 VO
	 * @param model
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value="/efd/receive/OdRequestRegist.do")
	public String insertOdRequest(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute OdRequestVO odRequestVO
			, ModelMap model
			, HttpServletRequest request
			, BindingResult bindingResult
			, @RequestParam Map<?, ?> commandMap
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
		
		beanValidator.validate(odRequestVO, bindingResult);
		if(bindingResult.hasErrors()){
			model.addAttribute("user", user);
			
			model.addAttribute("odRequestVO", odRequestVO);
			return "egovframework/sppartners/efd/receive/efdOdRequestRegist";
		}
		
		
		/* *****************************************************************
    	// 첨부파일 관련 ID 생성 start....
		****************************************************************** */
		String _atchFileId = odRequestVO.getAtchFileId();

		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		
		if(!files.isEmpty()){
			String atchFileAt = commandMap.get("atchFileAt") == null ? "" : (String)commandMap.get("atchFileAt");
			if("N".equals(atchFileAt)){
				List<FileVO> _result = fileUtil.parseFileInf(files, "ODR_", 0, _atchFileId, "", "approval");
				_atchFileId = fileService.insertFileInfs(_result);

				// 첨부파일 ID 셋팅
				odRequestVO.setAtchFileId(_atchFileId);    	// 첨부파일 ID

			}else{
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(_atchFileId);
				int _cnt = fileService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "ODR_", _cnt, _atchFileId, "", "approval");
				fileService.updateFileInfs(_result);
			}
		}
		
		odRequestVO.setRegId(user.getUniqId());
		
		receiveService.insertOdRequest(odRequestVO);
		return "redirect:/efd/receive/OdRequestList.do";
	}
	
	/**
	 * 접수함 - 공문접수신청
	 * 공문접수신청을 조회 진행한다.
	 * @param odRequestVO 공문접수신청 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/receive/OdRequestView.do")
	public String selectOdRequest(
			@ModelAttribute OdRequestVO odRequestVO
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
		
		model.addAttribute("user", user);
		
		model.addAttribute("result", receiveService.selectOdRequest(odRequestVO));
		return "egovframework/sppartners/efd/receive/efdOdRequestView";
	}
	
	/**
	 * 접수함 - 공문접수신청
	 * 공문시행신청을 진행한다.
	 * @param cnsulVO 품의정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/receive/EnforceView.do")
	public String enforceView(
			@ModelAttribute CnsulVO cnsulVO
			, @RequestParam String odrId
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
		
		//공통코드  문서양식분류 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM101");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("formTy", listComCode);
		
		// 문서양식 목록
		DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);
		
		// 공문시행양식
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setFormTyNm("공문시행양식");
		docFormVO = configService.selectDocFormOne(docFormVO);
		model.addAttribute("docFormVO", docFormVO);
		
		// 품의정보
		CnsulVO cnResult = draftingService.selectDrafting(cnsulVO);
		model.addAttribute("cnResult", cnResult);
		// 결재이력 중 최신 하나의 정보와 결재이력 상세(휴가품의이력 등등) 정보
		Map<String, Object> hisResult = draftingService.selectSanctnHist(cnsulVO);
		model.addAttribute("hisResult", hisResult);
		
		// 공문접수신청ID
		model.addAttribute("odrId", odrId);
		
		// 자동결재선
		cnsulVO.setApplcntId(user.getUniqId());
		cnsulVO.setDocFormId(docFormVO.getDocFormId());
		model.addAttribute("autoSanctnId", draftingService.selectAutoSanctn(cnsulVO));
		return "egovframework/sppartners/efd/receive/efdEnforceRegist";
	}
	
	/**
	 * 접수함 - 외부강의신고서
	 * 외부강의신고서 목록을 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/OutsideClassList.do")
	public String selectOutsideClassList(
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
		cnsulVO.setCnsulSttus("04");
		
		// 외부강의신고서
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setFormSj("외부강의신고서");;
		docFormVO = configService.selectDocFormOne(docFormVO);
		cnsulVO.setDocFormId(docFormVO.getDocFormId());
		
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
		
		int totCnt = receiveService.selectCnsulDocFormTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("waitingList", receiveService.selectCnsulDocFormList(cnsulVO));

		return "egovframework/sppartners/efd/receive/efdOutsideClassList";
	}
	
	/**
	 * 수신함 - 외부강의신고서
	 * 외부강의신고서 상세 정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/OutsideClassView.do")
	public String selectOutsideClassView(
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
		
		return "egovframework/sppartners/efd/receive/efdOutsideClassView";
	}
	
	/**
	 * 접수함 - 공문접수신청
	 * 공문접수 신청 정보를 삭제한다.
	 * @param odRequestVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/deleteOdRequest.do")
	public String deleteOdRequest(
			@ModelAttribute OdRequestVO odRequestVO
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
		
		receiveService.deleteOdRequest(odRequestVO);
		return "redirect:/efd/receive/OdRequestList.do";
	}
	
	/**
	 * 접수함 - 수신대기문서
	 * 접수를 취소한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/ReceiveCancelToJson.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String ReceiveCancelToJson(
			@ModelAttribute(value="cnsulVO") CnsulVO cnsulVO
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
		
		//전자결제 프로세스 진행 후 등록된 일정 삭제
		if(cnsulVO.getCnsulId() !=null){
			IndvdlSchdulManageVO schdulVO = new IndvdlSchdulManageVO();
			schdulVO.setCnsulId(cnsulVO.getCnsulId());
			indvdlSchdulManageDao.deleteCnsulIndvdlSchdulManage(schdulVO);
		}
		
		cnsulVO.setCnsulSttus("03");	// 반려
		draftingService.updateCnsul(cnsulVO);
		
		SanctnHist sanctnHist = new SanctnHist();
		sanctnHist.setCnsulId(cnsulVO.getCnsulId());
		sanctnHist.setConfmTy("R");
		
		draftingService.updateSantcnHamPrevHist(sanctnHist);
		
		return "success";
	}
	
	/**
	 * 접수함 - 증명서발급신청
	 * 증명서발급신청 목록 정보를 조회한다.
	 * @param certificateVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/CertificateList.do")
	public String certificateList(
			@ModelAttribute CertificateVO certificateVO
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
		
		model.addAttribute("user", user);
		
		certificateVO.setRegId(user.getUniqId());
		
		// EgovPropertyService.mapMaterial
		certificateVO.setPageSize(propertiesService.getInt("pageSize"));

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(certificateVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(certificateVO.getPageUnit());
		paginationInfo.setPageSize(certificateVO.getPageSize());

		certificateVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		certificateVO.setLastIndex(paginationInfo.getLastRecordIndex());
		certificateVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		int totCnt = receiveService.selectCertificateTotCnt(certificateVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("resultList", receiveService.selectCertificateList(certificateVO));
		return "egovframework/sppartners/efd/receive/efdCertificateList";
	}
	
	/**
 	 * 증명서 발급 리스트 개 수 조회
 	 * 
 	 * @param WorkoutVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/efd/receive/CertificateCount.do")
 	public ModelAndView workoutManageListCount(@ModelAttribute CertificateVO certificateVO) throws Exception {
 		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		certificateVO.setRegId(user.getUniqId());
 		
        ModelAndView mav = new ModelAndView(JSonView.NAME);
 		int totCnt = receiveService.selectCertificateTotCnt(certificateVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
	
	/**
	 * 접수함 - 공문접수신청
	 * 증명서발급신청 등록 진행한다.
	 * @param certificateVO 증명서발급신청 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/receive/CertificateRegistView.do")
	public String selectCertificateRegist(
			@ModelAttribute CertificateVO certificateVO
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
		
		model.addAttribute("user", user);
		certificateVO.setAdres (user.getHouseAdres ());
		AdbUser adbUser = new AdbUser();
		adbUser.setEsntlId(user.getUniqId());
		adbUser = adbUserService.selectProfile(adbUser);
		model.addAttribute("adbUser", adbUser);
		
		if( certificateVO.getCfcId() != null && !certificateVO.getCfcId().equals("") ) {
			model.addAttribute("certificateVO", receiveService.selectCertificate(certificateVO));
		}
		
		return "egovframework/sppartners/efd/receive/efdCertificateRegist";
	}
	
	/**
	 * 접수함 - 증명서발급신청
	 * 증명서발급신청을 등록.
	 * @param certificateVO 증명서발급신청 VO
	 * @param model
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value="/efd/receive/CertificateRegist.do")
	public String insertCertificate(
			@ModelAttribute CertificateVO certificateVO
			, ModelMap model
			, HttpServletRequest request
			, BindingResult bindingResult
			, @RequestParam Map<?, ?> commandMap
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
		
		// 구분값이 위임장일 경우 제출처 입력 유무 검증
		if (certificateVO.getGubun ().equals ("C")) {
			if (StringUtils.isEmpty (certificateVO.getSubmissionPlace ())) {
				model.addAttribute("user", user);
				model.addAttribute("certificateVO", certificateVO);
				model.addAttribute("msg", "제출처를 입력하세요.");
				return "egovframework/sppartners/efd/receive/efdOdRequestRegist";
			}
		}
		
		beanValidator.validate(certificateVO, bindingResult);
		if(bindingResult.hasErrors()){
			model.addAttribute("user", user);
			model.addAttribute("certificateVO", certificateVO);
			return "egovframework/sppartners/efd/receive/efdOdRequestRegist";
		}
		
		certificateVO.setRegId(user.getUniqId());
		
		receiveService.insertCertificate(certificateVO);
		return "redirect:/efd/receive/CertificateList.do";
	}
	
	/**
	 * 접수함 - 증명서발급신청
	 * 증명서발급신청을 조회 진행한다.
	 * @param certificateVO 증명서발급신청 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/efd/receive/CertificateView.do")
	public String selectCertificate(
			@ModelAttribute CertificateVO certificateVO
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
		
		model.addAttribute("user", user);
		
		model.addAttribute("result", receiveService.selectCertificate(certificateVO));
		return "egovframework/sppartners/efd/receive/efdCertificateView";
	}
	
	/**
	 * 접수함 - 증명서발급신청
	 * 증명서발급 신청 정보를 삭제한다.
	 * @param odRequestVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/deleteCertificate.do")
	public String deleteCertificate(
			@ModelAttribute CertificateVO certificateVO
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
		
		receiveService.deleteCertificate(certificateVO);
		return "redirect:/efd/receive/CertificateList.do";
	}
	
	/**
	 * 접수함 - 증명서발급신청
	 * 증명서를 인쇄한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/CertificatePrintToJson.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String CertificatePrintToJson(
			@ModelAttribute CertificateVO certificateVO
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
		
		receiveService.insertCertificate(certificateVO);
		
		return "success";
	}
	
	/**
	 * 접수함 - 출장복명서
	 * 완료된 출장복명서 목록을 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/BtresultList.do")
	public String selectBtresultList(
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
		cnsulVO.setCnsulSttus("04");
		
		// 외부강의신고서
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setFormSj("출장복명서");
		docFormVO = configService.selectDocFormOne(docFormVO);
		cnsulVO.setDocFormId(docFormVO.getDocFormId());
		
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
		
		int totCnt = receiveService.selectCnsulDocFormTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("waitingList", receiveService.selectCnsulDocFormList(cnsulVO));

		return "egovframework/sppartners/efd/receive/efdBtresultList";
	}
	
	/**
	 * 수신함 - 출장복명서
	 * 출장복명서 상세정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/receive/BtresultView.do")
	public String selectBtresultView(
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
		
		return "egovframework/sppartners/efd/receive/efdBtresultView";
	}
}
