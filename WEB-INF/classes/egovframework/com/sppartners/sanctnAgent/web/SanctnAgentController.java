package egovframework.com.sppartners.sanctnAgent.web;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.adb.service.AdbTreeService;
import egovframework.com.sppartners.adb.vo.AdbTree;
import egovframework.com.sppartners.adb.vo.AdbUserVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.sanctnAgent.service.SanctnAgentService;
import egovframework.com.sppartners.sanctnAgent.vo.SanctnAgentVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 대결자 관리 컨트롤러.
 */
@Controller
@RequestMapping("/sppartners/sanctnAgent")
public class SanctnAgentController {

	@Resource(name = "configService")
	private ConfigService configService;

	@Resource(name = "sanctnAgentService")
	private SanctnAgentService sanctnAgentService;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	// 주소록
	@Resource(name = "adbTreeService")
	private AdbTreeService adbTreeService;

	/**
	 * 목록 조회.
	 */
	@RequestMapping("/list.do")
	public ModelAndView selectList(@ModelAttribute SanctnAgentVO sanctnAgentVO,
			@ModelAttribute("adbUser") AdbUserVO adbUserVO,
			@ModelAttribute("adbTree") AdbTree adbTree,
			@ModelAttribute SanctnAgent sanctnAgent)
			throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/sanctnAgent/list");

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}

		/* 페이징 */
		sanctnAgentVO.setPageSize(propertiesService.getInt("pageSize"));
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(sanctnAgentVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(sanctnAgentVO.getPageUnit());
		paginationInfo.setPageSize(sanctnAgentVO.getPageSize());

		sanctnAgentVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		sanctnAgentVO.setLastIndex(paginationInfo.getLastRecordIndex());
		sanctnAgentVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		//대결자 종료일자가 오늘날짜 보다 작으면 N으로 업데이트.
		sanctnAgentService.updateAgent(sanctnAgentVO);

		int totCnt = sanctnAgentService.selectTotCnt(sanctnAgentVO);
		paginationInfo.setTotalRecordCount(totCnt);

		mav.addObject("paginationInfo", paginationInfo);
		mav.addObject("agentList", sanctnAgentService.selectList(sanctnAgentVO));

		sanctnAgent.setSelfId(user.getUniqId());

		mav.addObject("loginVO", user);
		mav.addObject("result", configService.selectSanctnAgent(sanctnAgent));
		mav.addObject("treeList", adbTreeService.selectAdbTreeList(adbTree));

		return mav;
	}

	/**
	 * 대결자 승인 프로세스 등록.
	 */
	@RequestMapping("/insertAgent.do")
	public ModelAndView insertAgent(@ModelAttribute SanctnAgentVO sanctnAgentVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		sanctnAgentService.insertAgent(sanctnAgentVO);
		mav.addObject("success", true);
		return mav;
	}

	/**
	 * 대결자 진행 유무 확인.
	 */
	@RequestMapping("/agentOneCount.do")
	public ModelAndView agentOneCount(String selfId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		int agentOneCount = sanctnAgentService.agentOneCount(selfId);

		mav.addObject("agentOneCount", agentOneCount);
		mav.addObject("agentOneSelect", sanctnAgentService.agentOneSelect(selfId));
		return mav;
	}

	/**
	 * 대결자 승인 프로세스.
	 */
	@RequestMapping("/confmAgent.do")
	public ModelAndView confmAgent(@ModelAttribute SanctnAgentVO sanctnAgentVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", sanctnAgentService.confmAgent(sanctnAgentVO));
		return mav;
	}

	/**
	 * 대결자를 등록한다.
	 */
	@RequestMapping("/insertAgentRegist.do")
	public ModelAndView InsertAgentRegist(@ModelAttribute SanctnAgentVO sanctnAgentVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		sanctnAgentService.insertAgentRegist(sanctnAgentVO);
		mav.addObject("success", true);
		return mav;
	}

	/**
	 * 대결자 승인 삭제.
	 */
	@RequestMapping("/deleteAgent.do")
	public ModelAndView deleteAgent(String sanctnAgentId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", sanctnAgentService.deleteAgent(sanctnAgentId));
		return mav;
	}
}
