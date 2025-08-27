package egovframework.com.sppartners.issue.web;

import java.util.ArrayList;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.efd.service.CertificateVO;
import egovframework.com.sppartners.efd.service.DocForm;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.issue.service.IssueService;
import egovframework.com.sppartners.issue.vo.IssueRequest;
import egovframework.com.sppartners.issue.vo.IssueRequestVO;
import egovframework.com.sppartners.issue.vo.IssueVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 증명서발급 에 대한 controller 클래스를 정의한다.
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
public class IssueController {
	
	private static Logger LOGGER = LoggerFactory.getLogger(DocForm.class);
	
	@Resource(name="issueService")
	private IssueService issueService;
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	/** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;
	
	@Autowired
	private DefaultBeanValidator beanValidator;
	
	/**
	 * 증명서발급정보 목록 조회
	 * 증명서발급 정보를 조회한다.
	 * @param issueVO 증명서발급정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/issue/IssueList.do")
	public String selectIssueList(
			@ModelAttribute("issueVO") IssueVO issueVO 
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
		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(issueVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(issueVO.getPageUnit());
		paginationInfo.setPageSize(issueVO.getPageSize());

		issueVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		issueVO.setLastIndex(paginationInfo.getLastRecordIndex());
		issueVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = issueService.selectIssueTotCnt(issueVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		issueVO.setPagingAt("N");
		List<IssueVO> issueList = issueService.selectIssueList(issueVO);
		model.addAttribute("resultList", issueList);

		return "egovframework/sppartners/issue/issueList";
	}
	
	/**
	 * 발급정보를 저장한다.
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value="/issue/IssueRegist.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String IssueRegist(
			@ModelAttribute IssueVO issueVO
			, Model model
			) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		issueVO.setFrstRegisterId(user.getUniqId());
		issueVO.setLastUpdusrId(user.getUniqId());
		issueService.updateIssue(issueVO);
		
		return "success";
	}
	
	/**
	 * 증명서발급신청정보 목록 조회
	 * 증명서발급신청 정보를 조회한다.
	 * @param issueRequestVO 증명서발급신청정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/issue/IssueRequestList.do")
	public String selectReqList(
			@ModelAttribute("issueRequestVO") IssueRequestVO issueRequestVO 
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
		
		/** 발급정보 */
		IssueVO issueVO = new IssueVO();
		issueVO.setCodeGb(issueRequestVO.getCodeGb());
		issueVO.setPagingAt("N");
		List<IssueVO> issueList = issueService.selectIssueList(issueVO);
		model.addAttribute("issueList", issueList);

		// paging
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(issueRequestVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(issueRequestVO.getPageUnit());
		paginationInfo.setPageSize(issueRequestVO.getPageSize());

		issueRequestVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		issueRequestVO.setLastIndex(paginationInfo.getLastRecordIndex());
		issueRequestVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = issueService.selectIssueRequestTotCnt(issueRequestVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		List<IssueRequestVO> issueRequestList = issueService.selectIssueRequestList(issueRequestVO);
		model.addAttribute("resultList", issueRequestList);

		return "egovframework/sppartners/issue/issueRequestList";
	}
	
	/**
 	 * 증명서 발급 리스트 개 수 조회
 	 * 
 	 * @param WorkoutVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/issue/IssueRequestCount.do")
 	public ModelAndView workoutManageListCount(@ModelAttribute("issueRequestVO") IssueRequestVO issueRequestVO) throws Exception {
        ModelAndView mav = new ModelAndView(JSonView.NAME);
 		int totCnt = issueService.selectIssueRequestTotCnt(issueRequestVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
	
	/**
	 * 증명서발급신청정보 등록 화면
	 * 증명서발급신청 정보를 등록 화면
	 * @param issueRequestVO 증명서발급신청정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/issue/IssueRequestRegistView.do")
	public String IssueRequestRegistView(
			@ModelAttribute(value="issueRequestVO") IssueRequestVO issueRequestVO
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
		
		/** 발급정보 */
		IssueVO issueVO = new IssueVO();
		issueVO.setPagingAt("N");
		issueVO.setCodeGb(issueRequestVO.getCodeGb());
		List<IssueVO> issueList = issueService.selectIssueList(issueVO);
		model.addAttribute("issueList", issueList);
		
		if( issueRequestVO.getReqId() != null && !issueRequestVO.getReqId().equals("") ) {
			model.addAttribute("issueRequestVO", issueService.selectIssueRequest(issueRequestVO));
		}
		
		return "egovframework/sppartners/issue/issueRequestRegist";
	}
	
	/**
	 * 증명서발급신청정보 등록
	 * 증명서발급신청 정보를 등록
	 * @param issueRequestVO 증명서발급신청정보 VO
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/issue/IssueRequestRegist.do")
	public String IssueRequestRegist(
			@ModelAttribute IssueRequestVO issueRequestVO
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
		issueRequestVO.setRequester(user.getUniqId());
		
		issueService.updateIssueRequest(issueRequestVO);
		
		return "redirect:/issue/IssueRequestList.do?pageIndex=" + issueRequestVO.getPageIndex() 
				+ "&searchCondition=" + issueRequestVO.getSearchCondition()
				+ "&searchKeyword=" + issueRequestVO.getSearchKeyword()
				+ "&codeGb=" + issueRequestVO.getCodeGb();
	}
	
	/**
	 * 발급신청을 승인/반려한다.
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value="/issue/IssueRequestConfirm.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String IssueRequestConfirm(
			@ModelAttribute IssueRequestVO issueRequestVO
			, Model model
			) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		issueRequestVO.setConfmer(user.getUniqId());
		
		issueService.updateIssueRequest(issueRequestVO);
		
		if( issueRequestVO.getReqSttus().equals("04") ) {
			issueService.updateIssueCnt(issueRequestVO);
		}
		
		return "success";
	}
	
	/**
	 * 발급신청을 삭제한다.
	 * @return
	 * @throws Exception 
	 */
	@RequestMapping(value="/issue/DeleteIssueRequest.do", produces = "text/plain; charset=utf8")
	@ResponseBody
	public String DeleteIssueRequest(
			@ModelAttribute IssueRequestVO issueRequestVO
			, Model model
			) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		issueService.deleteIssueRequest(issueRequestVO);
		
		return "success";
	}
}
