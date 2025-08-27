package egovframework.com.sppartners.efd.web;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.util.Calendar;
import java.util.Enumeration;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.codec.binary.Base64;
import org.codehaus.jettison.json.JSONObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.annotation.IncludedInfo;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.dam.per.service.KnoPersonal;
import egovframework.com.dam.per.web.EgovKnoPersonalController;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormParamVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.DocumentService;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.HistoryService;
import egovframework.com.sppartners.efd.service.HwpFileMngUtil;
import egovframework.com.sppartners.efd.service.SanctnHistVO;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sym.cal.service.EgovCalRestdeManageService;
import egovframework.com.sym.cal.service.Restde;
import egovframework.com.sym.ccm.cca.service.CmmnCode;
import egovframework.com.sym.ccm.cca.service.EgovCcmCmmnCodeManageService;
import egovframework.com.utl.fcc.service.EgovDateUtil;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 팝업에 대한 controller 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 18.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 18.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class PopupController {
	
	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Resource(name="draftingService")
	private DraftingService draftingService;

	@Resource(name="configService")
	private ConfigService configService;
	
	@Resource(name="documentService")
	private DocumentService documentService;
	
	// 공통상세코드
	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;
	// 공통코드
	@Resource(name="CmmnCodeManageService")
	private EgovCcmCmmnCodeManageService cmmnCodeManageService;
	
	// 달력
	@Resource(name = "RestdeManageService")
    private EgovCalRestdeManageService restdeManageService;
	
	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;
	
	@Autowired
	private DefaultBeanValidator beanValidator;
	
	public BindingResult checkRestdeWithValidator(Restde restde, BindingResult bindingResult){

		restde.setRestdeDe("dummy");
		restde.setRestdeNm("dummy");
		restde.setRestdeDc("dummy");
		restde.setRestdeSeCode("dummy");

		beanValidator.validate(restde, bindingResult);

		return bindingResult;
	}
	
	/**
	 * 공통코드 팝업창
	 * type : one, multi (단일개의 선택인지, 복수개의 선택인지 유무)
	 * codeId : 공통코드 코드ID
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value="/popup/popCmmnCode.do")
	public String selectPopCmmnCode(
			@RequestParam(defaultValue="one") String type
			, @RequestParam(required=false) String v
			, @ModelAttribute CmmnCode cmmnCode
			, ModelMap model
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
		
		//공통코드  휴가구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode = new ComDefaultCodeVO();
		String codeId = cmmnCode.getCodeId();
    	voComCode.setCodeId(codeId);
    	List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("resultList", listComCode);
    	
		CmmnCode resultCode = cmmnCodeManageService.selectCmmnCodeDetail(cmmnCode);
		model.addAttribute("resultCode", resultCode);
		
		if( type.equals("one") ) {
			return "egovframework/sppartners/efd/popup/popOneCmmnCode";
		} else {
			return "egovframework/sppartners/efd/popup/popMultiCmmnCode";
		}
	}
	
	/**
	 * 일반달력 팝업 정보를 조회한다.
	 * /sym/cal/EgovselectNormalCalendar.do 참조
	 * @param restde
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popCallEogvCal.do")
	public String selectNormalRestdePopup(
			Restde restde, BindingResult bindingResult
 			, ModelMap model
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
		
		//2011.10.18 달력 출력을 위해 필요한 숫자 이외의 값을 사용하는 경우 체크
		bindingResult = checkRestdeWithValidator(restde, bindingResult);

		if(bindingResult.hasErrors()){

			return "egovframework/com/cmm/error/dataAccessFailure";

		}

		Calendar cal = Calendar.getInstance();

		if(restde.getYear()==null || restde.getYear().equals("")){
			restde.setYear(Integer.toString(cal.get(Calendar.YEAR)));
		}
		if(restde.getMonth()==null || restde.getMonth().equals("")){
			restde.setMonth(Integer.toString(cal.get(Calendar.MONTH)+1));
		}
		int iYear  = Integer.parseInt(restde.getYear());
		int iMonth = Integer.parseInt(restde.getMonth());

		if (iMonth<1){
			iYear--;
			iMonth = 12;
		}
		if (iMonth>12){
			iYear++;
			iMonth = 1;
		}
		if (iYear<1){
			iYear = 1;
			iMonth = 1;
		}
		if (iYear>9999){
			iYear = 9999;
			iMonth = 12;
		}
		restde.setYear(Integer.toString(iYear));
		restde.setMonth(Integer.toString(iMonth));

		cal.set(iYear,iMonth-1,1);

		restde.setStartWeekMonth(cal.get(Calendar.DAY_OF_WEEK));
		restde.setLastDayMonth(cal.getActualMaximum(Calendar.DATE));

        List<?> CalInfoList = restdeManageService.selectNormalRestdePopup(restde);

        model.addAttribute("resultList", CalInfoList);
        model.addAttribute("today", EgovDateUtil.getToday());
		return "egovframework/sppartners/efd/popup/popEgovCal";
	}
	
	/**
	 * 결재요청 팝업창
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popApprovalRegistView.do")
	public String insertApproval(
			ModelMap model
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
		
		return "egovframework/sppartners/efd/popup/popApprovalRegistView";
	}
	
	/**
	 * 결재승인 팝업창
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popApprovalProcessView.do")
	public String approvalProcess(
			ModelMap model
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
		return "egovframework/sppartners/efd/popup/popApprovalProcessView";
	}
	
	/**
	 * 결재반려 팝업창
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popRejectProcessView.do")
	public String rejectProcess(
			ModelMap model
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
		return "egovframework/sppartners/efd/popup/popRejectProcessView";
	}
	
	/**
	 * 결재선지정 팝업창
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popChooseSanctnLine.do")
	public String popChooseSanctnLine(
			@ModelAttribute SanctnVO sanctnVO
			, ModelMap model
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
		
		// 기존 결재선이 존재하는 경우
		if( sanctnVO.getSanctnId() != null ) {
			model.addAttribute("sanctnVO", draftingService.selectSanctn(sanctnVO));
		}
		
		// 즐겨찾기 정보
		SanctnVO vo = new SanctnVO();
		vo.setBkmkAt("Y");
		vo.setRegisterId(user.getUniqId());
		model.addAttribute("bkmkList", draftingService.selectSanctnList(vo));
		model.addAttribute("userVO", user);
		return "egovframework/sppartners/efd/popup/popChooseSanctnLine";
	}
	
	/**
	 * 결재이력 팝업창
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popApprovalHistory.do")
	public String popApprovalHistory(
			@ModelAttribute CnsulVO cnsulVO
			, ModelMap model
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
		model.addAttribute("resultList", draftingService.selectApprovalHistory(cnsulVO));
		return "egovframework/sppartners/efd/popup/popApprovalHistory";
	}
	
	/**
	 * 근거문서 팝업창
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popBasisDocList.do")
	public String popBasisDoc(
			@ModelAttribute CnsulVO cnsulVO
			, ModelMap model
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
		
		cnsulVO.setApplcntId(user.getUniqId());
		
		//cnsulVO.setPageUnit(3);
		
		if( cnsulVO.getCnsulSttus() == null )
			cnsulVO.setCnsulSttus("04");
		
		// 검색시 필요한 문서양식 목록
		/*DocFormVO docFormListVO = new DocFormVO();
		docFormListVO.setUseAt("Y");
		docFormListVO.setPagingAt("N");
		List<?> docFormList = configService.selectDocFormList(docFormListVO);
		model.addAttribute("docFormList", docFormList);*/
		
		String tmpAuthor = "";
		if( user.getAuthor() != null ) {
			if( user.getAuthor().indexOf("A") > -1 ) {
				tmpAuthor = "A";
			} else if( user.getAuthor().indexOf("G") > -1 ) {
				tmpAuthor = "G";
			}
		}
		cnsulVO.setAuthor(tmpAuthor);
		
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
		
		int totCnt = documentService.selectDocumentAndPreTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("cnsulList", documentService.selectDocumentAndPreList(cnsulVO));
		return "egovframework/sppartners/efd/popup/popBasisDocList";
	}
	
	/**
	 * 완료 문서 공유 팝업창
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popApprovalShare.do")
	public String popApprovalShare(
			@ModelAttribute CnsulVO cnsulVO
			, ModelMap model
			) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		return "egovframework/sppartners/efd/popup/popApprovalShare";
	}
	
	/**
	 * 완료 문서 이관 팝업창
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popApprovalTransUser.do")
	public String popApprovalTransUser(
			@ModelAttribute CnsulVO cnsulVO
			, ModelMap model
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
		return "egovframework/sppartners/efd/popup/popApprovalTransUser";
	}
	
	/**
	 * 사용자 단일 선택 팝업창
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popUserOne.do")
	public String popUserOne(
			@RequestParam(required=false) String esntlId
			, ModelMap model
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
		return "egovframework/sppartners/efd/popup/popUserOne";
	}
	
	/**
	 * 사용자 단일 선택 팝업창
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popUserMulti.do")
	public String popUserMulti(
			@RequestParam(required=false) String esntlId
			, ModelMap model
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
		return "egovframework/sppartners/efd/popup/popUserMulti";
	}
	
	/**
	 * 한글문서 뷰 팝업창
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popDocumentView.do")
	public String popDocumentView(
			@ModelAttribute CnsulVO cnsulVO
			, ModelMap model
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
		CnsulVO cnResult = draftingService.selectDrafting(cnsulVO);
		
		// 결재이력 중 최신 하나의 정보와 결재이력 상세(휴가품의이력 등등) 정보
		Map<String, Object> hisResult = draftingService.selectSanctnHist(cnResult);
		
		model.addAttribute("result", cnResult);
		model.addAttribute("sanctnHist", hisResult);
		
		return "egovframework/sppartners/efd/popup/popDocumentView";
	}
	
	/**
	 * 한글문서 뷰 팝업창2(기안작성 시 미리보기)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/popup/popDraftingPreView.do")
	public String popDratringPreView(
			ModelMap model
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
		
		return "egovframework/sppartners/efd/popup/popDraftingPreView";
	}
}
