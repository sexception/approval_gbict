package egovframework.com.sppartners.efd.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.CompleteService;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.HwpFileMngUtil;
import egovframework.com.sppartners.efd.service.ReceiveService;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.impl.DraftingDao;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 전자결재 완료함에 대한 controller 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 9. 5.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 5.  임종호         최초 생성
 *
 * </pre>
 */
@Controller
public class CompleteController {
	
	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Resource(name="completeService")
	private CompleteService completeService;
	
	@Resource(name="receiveService")
	private ReceiveService receiveService;
	
	@Resource(name="draftingService")
	private DraftingService draftingService;
	
	@Resource(name="configService")
	private ConfigService configService;
	
	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;
	
	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;
	
    /** 참조자가 로그인 시 업데이트 */
    @Resource(name = "DraftingDao")
	private DraftingDao dao;
    
	@Autowired
	private DefaultBeanValidator beanValidator;
	
	/**
	 * 완료함 - 대결/후열문서
	 * 완료된 대결/후열문서 목록을 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/complete/AgentList.do")
	public String selectAgentList(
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
		
		int totCnt = completeService.selectAgentTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("cnsulList", completeService.selectAgentList(cnsulVO));
		
		return "egovframework/sppartners/efd/complete/efdAgentList";
	}
	
	/**
	 * 완료함 - 공유문서
	 * 완료된 공유문서 목록을 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/complete/ShareList.do")
	public String selectShareList(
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
		
		int totCnt = completeService.selectShareTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("cnsulList", completeService.selectShareList(cnsulVO));
		
		return "egovframework/sppartners/efd/complete/efdShareList";
	}
	
	/**
	 * 완료함 - 기안문서
	 * 완료된 기안문서 상세 정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/complete/DraftingView.do")
	public String selectDraftingView(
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
		
		// 접수문서정보
		List<CnsulVO> rcResultList = receiveService.selectReceiveCnsul(cnsulVO);
		
		// 결재이력 중 최신 하나의 정보와 결재이력 상세(휴가품의이력 등등) 정보
		Map<String, Object> hisResult = draftingService.selectSanctnHist(cnResult);
		
		// 문서양식변수정보 결재이력상세와 매칭시키기 위해
		DocFormVO docFormVO = new DocFormVO();
		docFormVO.setDocFormId(cnResult.getDocFormId());
		List<?> docFormParamVO = configService.selectDocFormParamList(docFormVO);
		
		model.addAttribute("result", cnResult);
		model.addAttribute("sanctnHist", hisResult);
		model.addAttribute("docFormParamVO", docFormParamVO);
		model.addAttribute("receiveList", rcResultList);
		
		if( cnsulVO.getCnsulSttus().equals("04") ) {
			return "egovframework/sppartners/efd/complete/efdDraftingView";	//결재완료
		} else {
			return "egovframework/sppartners/efd/complete/efdRejectView";	//반려
		}
	}
	
	/**
	 * 완료함 - 결재문서
	 * 완료함 - 대결/후열문서
	 * 완료함 - 공유문서
	 * 완료된 결재문서 상세 정보를 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/complete/ApprovalView.do")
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
		
		// 품의정보에서 참조자가 읽을 경우 없데이트 실행
		CnsulVO historyList = new CnsulVO();
		historyList.setApplcntId(user.getUniqId());
		historyList.setCnsulId(cnsulVO.getCnsulId());
		
		Map<String, Object> selectSanctnMeHist = draftingService.selectSanctnMeHist(historyList);
		
		if (!"".equals(selectSanctnMeHist) && selectSanctnMeHist != null) {
			SanctnHist hist = cnsulVO.getSanctnHist();
			String sanctnHistId = (String) selectSanctnMeHist.get("SANCTN_HIST_ID"); //결재선 아이디
			String confmTy = (String) selectSanctnMeHist.get("CONFM_TY"); //상태값
			
			if ("".equals(confmTy) || confmTy == null) { //참조자가 읽었을 경우 상태값이 C로 안들어가있는경우만 업데이트
				hist.setSanctnHistId(sanctnHistId);
				hist.setConfmTy("C");
				
				dao.updateSantcnPrevHist(hist);
			}
		}
		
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
		
		return "egovframework/sppartners/efd/complete/efdApprovalView";
	}
	
	/**
	 * 완료함 - 참조문서
	 * 완료된 참조문서 목록을 조회한다.
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/efd/complete/CCList.do")
	public String selecCCList(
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
		
		int totCnt = completeService.selectCCTotCnt(cnsulVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		model.addAttribute("cnsulList", completeService.selectCCList(cnsulVO));
		
		return "egovframework/sppartners/efd/complete/efdCCList";
	}
}
