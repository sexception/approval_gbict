package egovframework.com.sppartners.workout.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.servlet.ModelAndView;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.workout.service.WorkoutService;
import egovframework.com.sppartners.workout.vo.Workout;
import egovframework.com.sppartners.workout.vo.WorkoutVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
public class WorkoutController {
	
	//현재 날짜 사용하기 위한 객체 생성
	java.util.Calendar cal = java.util.Calendar.getInstance();
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Resource(name = "workoutService")
	private WorkoutService workoutService;

	@Resource(name = "EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;
	
	
	/**
	 * 외근 등록 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/selectWorkoutManageList.do")
	public String selectWorkoutManageList(@ModelAttribute("workoutVO") WorkoutVO workoutVO,
											Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		
		// EgovPropertyService.mapMaterial
		workoutVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(workoutVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(workoutVO.getPageUnit());
		paginationInfo.setPageSize(workoutVO.getPageSize());

		workoutVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		workoutVO.setLastIndex(paginationInfo.getLastRecordIndex());
		workoutVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		int totCnt = workoutService.selectWorkoutManageTotCnt(workoutVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		List<WorkoutVO> selectWorkoutManageList = workoutService.selectWorkoutManageList(workoutVO);
		model.addAttribute("resultList", selectWorkoutManageList);
		
		return "egovframework/sppartners/workout/workoutManageList";
	}
	
	/**
	 * 외근 등록 폼
	 * 
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/insertViewWorkoutManage.do")
	public String insertViewWorkoutManage(@ModelAttribute("workout") Workout workout, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		return "egovframework/sppartners/workout/workoutManageRegist";
	}
	
	/**
	 * 외근 상세보기 뷰
	 * 
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/selectViewWorkoutManage.do")
	public String selectViewWorkoutManage(@ModelAttribute("workout") Workout workout, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		// 로그인 객체 선언
		model.addAttribute("loginId", user.getUniqId());
		List<Workout> selectWorkoutManage = workoutService.selectWorkoutManage(workout);
		model.addAttribute("resultList", selectWorkoutManage);
		return "egovframework/sppartners/workout/workoutManageDetail";
	}
	/**
	 * 외근 승인 상세보기 뷰
	 * 
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/selectViewWorkoutManageConfm.do")
	public String selectViewWorkoutManageConfm(@ModelAttribute("workout") Workout workout, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		//결재자 유무 확인 카운트
		int totCnt = workoutService.selectWorkoutTotCnt(workout);
		model.addAttribute("totCnt", totCnt);

		model.addAttribute("loginId", user.getUniqId());
		List<Workout> selectWorkoutManage = workoutService.selectWorkoutManage(workout);
		model.addAttribute("workoutUserId", workout.getWorkoutUserId());
		model.addAttribute("beforePage", workout.getBeforePage());
		model.addAttribute("resultList", selectWorkoutManage);
		model.addAttribute("user", user);
		return "egovframework/sppartners/workout/workoutManageConfmDetail";
	}
	/**  
	 * 외근 등록 대상자 팝업 뷰
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/insertViewWorkoutUser.do")
	public String insertViewWorkoutUser(@ModelAttribute("workout") Workout workout, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		if(workout.getWorkoutJoinUsers() != null){
		String[] workoutJoinUsers = workout.getWorkoutJoinUsers().split(",");
			model.addAttribute("workoutJoinUsers", workoutJoinUsers);
		}
		
		return "egovframework/sppartners/workout/workoutManageUserRegist";
	}
	
	/**
	 * 외근 등록
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/insertWorkoutManage.do")
	public String insertWorkoutManage(@ModelAttribute("workout") Workout workout,
									Model model,
		                            SessionStatus status) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
    	status.setComplete();
		workout.setEsntlId(user.getUniqId());
		workoutService.insertWorkoutManage(workout);
		return "redirect:/sppartners/workout/selectWorkoutConfmList.do";
	}

	/**
	 * 외근 수정 폼
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/updateViewWorkoutManage.do")
	public String updateViewWorkoutManage(@ModelAttribute("workout") Workout workout, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		List<Workout> selectWorkoutManage = workoutService.selectWorkoutManage(workout);
		model.addAttribute("resultList", selectWorkoutManage);
		return "egovframework/sppartners/workout/workoutManageUpdate";
	}
	/**
	 * 외근 수정
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/updateWorkoutManage.do")
	public String updateWorkoutManage(@ModelAttribute("workout") Workout workout, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		workout.setEsntlId(user.getUniqId());
		workoutService.updateWorkoutManage(workout);
		return "redirect:/sppartners/workout/selectWorkoutConfmList.do";
	}
	
	/**
	 * 외근 삭제
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/deleteWorkoutManage.do")
	public String deleteWorkoutManage(@ModelAttribute("workout") Workout workout, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		workoutService.deleteWorkoutManage(workout);
		return "redirect:/sppartners/workout/selectWorkoutConfmList.do";
	}
	
	/**
	 * 외근 승인 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/selectWorkoutConfmList.do")
	public String selectWorkoutConfmList(@ModelAttribute("workoutVO") WorkoutVO workoutVO, Model model) throws Exception {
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
		int nowYear = cal.get(java.util.Calendar.YEAR);
		model.addAttribute("nowYear", nowYear);
		
		workoutVO.setAuthor(tmpAuthor);
		
		workoutVO.setEsntlId(user.getUniqId());
		
		// EgovPropertyService.mapMaterial
		workoutVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(workoutVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(workoutVO.getPageUnit());
		paginationInfo.setPageSize(workoutVO.getPageSize());

		workoutVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		workoutVO.setLastIndex(paginationInfo.getLastRecordIndex());
		workoutVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = workoutService.selectWorkoutConfmTotCnt(workoutVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		List<WorkoutVO> selectWorkoutConfmList = workoutService.selectWorkoutConfmList(workoutVO);
		model.addAttribute("resultList", selectWorkoutConfmList);
		model.addAttribute("user", user);
		return "egovframework/sppartners/workout/workoutManageConfmList";
	}
	/**
	 * 외근 통계 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/selectWorkoutStatsList.do")
	public String selectWorkoutStatsList(@ModelAttribute("workoutVO") WorkoutVO workoutVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		int nowYear = cal.get(java.util.Calendar.YEAR);
		model.addAttribute("nowYear", nowYear);
		
		// EgovPropertyService.mapMaterial
		workoutVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(workoutVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(workoutVO.getPageUnit());
		paginationInfo.setPageSize(workoutVO.getPageSize());
//
		workoutVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		workoutVO.setLastIndex(paginationInfo.getLastRecordIndex());
		workoutVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
//		
		int totCnt = workoutService.selectWorkoutStatsTotCnt(workoutVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		List<WorkoutVO> selectWorkoutStatsList = workoutService.selectWorkoutStatsList(workoutVO);
		model.addAttribute("resultList", selectWorkoutStatsList);
		return "egovframework/sppartners/workout/workoutManageStatsList";
	}
	/**
	 * 외근 승인
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/updateWorkoutConfm.do")
	public String updateWorkoutConfm(@ModelAttribute("workout") WorkoutVO workoutVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		Workout workout = workoutVO;
		workoutService.updateWorkoutConfm(workout);
		return "redirect:/sppartners/workout/selectWorkoutConfmList.do?pageUnit="+workoutVO.getPageUnit()+"&pageIndex="+workoutVO.getPageIndex();
	}
	
	/**
	 * 외근 반려
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/updateWorkoutReturn.do")
	public String updateWorkoutReturn(@ModelAttribute("workout") WorkoutVO workoutVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		Workout workout = workoutVO;
		workoutService.updateWorkoutReturn(workout);
		return "redirect:/sppartners/workout/selectWorkoutConfmList.do?pageUnit="+workoutVO.getPageUnit()+"&pageIndex="+workoutVO.getPageIndex();
	}
	/**
	 * 외근통계 엑셀 파일.
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/workout/excel.do")
	public ModelAndView workoutStatsListExcel(@ModelAttribute("workoutVO") WorkoutVO workoutVO) throws Exception {
		
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(workoutVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(workoutVO.getPageUnit());
		paginationInfo.setPageSize(workoutVO.getPageSize());

		workoutVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		workoutVO.setLastIndex(paginationInfo.getLastRecordIndex());
		workoutVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		workoutVO.setPagingAt("N");
		
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("workoutStatsList", workoutService.selectWorkoutConfmList(workoutVO));
		return new ModelAndView("workoutStatsListPOIExcelView", "workoutStatsListMap", map);
	}
 	/**
 	 * 외근 등록 리스트 개 수 조회
 	 * 
 	 * @param WorkoutVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/sppartners/workout/workoutManageCount.do")
 	public ModelAndView workoutManageListCount(@ModelAttribute("workoutVO") WorkoutVO workoutVO) throws Exception {

 		
         ModelAndView mav = new ModelAndView(JSonView.NAME);
 		int totCnt = workoutService.selectWorkoutManageTotCnt(workoutVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
 	/**
 	 * 외근 승인 리스트 개 수 조회
 	 * 
 	 * @param WorkoutVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/sppartners/workout/workoutConfmCount.do")
 	public ModelAndView workoutConfmListCount(@ModelAttribute("workoutVO") WorkoutVO workoutVO) throws Exception {

        // 로그인 객체 선언
        LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
        
        String tmpAuthor = "";
        if( loginVO.getAuthor() != null ) {
        	if( loginVO.getAuthor().indexOf("A") > -1 ) {
        		tmpAuthor = "A";
        	}
        }
		workoutVO.setAuthor(tmpAuthor);
		
        workoutVO.setEsntlId(loginVO.getUniqId());
        ModelAndView mav = new ModelAndView(JSonView.NAME);
 		int totCnt = workoutService.selectWorkoutConfmTotCnt(workoutVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
 	/**
 	 * 외근 통계 리스트 개 수 조회
 	 * 
 	 * @param WorkoutVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/sppartners/workout/workoutStatsCount.do")
 	public ModelAndView workoutStatsListCount(@ModelAttribute("workoutVO") WorkoutVO workoutVO) throws Exception {

 		
         ModelAndView mav = new ModelAndView(JSonView.NAME);
 		int totCnt = workoutService.selectWorkoutStatsTotCnt(workoutVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
 	
	/**
	 * 팀장 및 부서장 조회 && 팀장 및 부서장 대리결재자 체크
	 * @param WorkoutVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/workout/selectApprovalCheck.do")
	public ModelAndView selectApprovalCheck(String workoutUserId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		Workout workout = new Workout();
		workout.setWorkoutUserId(workoutUserId);

/*		mav.addObject("sanctnerId", workoutService.selectSanctnerIdCheck(workoutVO));
		mav.addObject("sanctnerNm", workoutService.selectSanctnerNmCheck(workoutVO));
		mav.addObject("challengerId", workoutService.selectChallengerIdCheck(workoutVO));
		mav.addObject("challengerNm", workoutService.selectChallengerNmCheck(workoutVO));*/
		
		mav.addObject("selectCheckList", workoutService.selectCheckList(workout));

		return mav;
	}
 	/**
 	 * 외근 승인 리스트 개 수 조회
 	 * 
 	 * @param WorkoutVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/sppartners/workout/workoutConfmTotCntMain.do")
 	public ModelAndView selectWorkoutConfmTotCntMain(@ModelAttribute("workoutVO") WorkoutVO workoutVO) throws Exception {

        // 로그인 객체 선언
        LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
        
        String tmpAuthor = "";
        if( loginVO.getAuthor() != null ) {
        	if( loginVO.getAuthor().indexOf("A") > -1 ) {
        		tmpAuthor = "A";
        	}
        }
		workoutVO.setAuthor(tmpAuthor);
		
        workoutVO.setEsntlId(loginVO.getUniqId());
        ModelAndView mav = new ModelAndView(JSonView.NAME);
 		int totCnt = workoutService.selectWorkoutMyConfmTotCnt(workoutVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
 	
 	
 	//-----------------------------------------------------
	/**
	 * 외근 승인 목록 조회(메인화면에서 클릭시 이동화면.)
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/selectWorkoutMyConfmList.do")
	public String selectWorkoutMyConfmList(@ModelAttribute("workoutVO") WorkoutVO workoutVO, Model model) throws Exception {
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
		workoutVO.setAuthor(tmpAuthor);
		
		workoutVO.setEsntlId(user.getUniqId());
		
		// EgovPropertyService.mapMaterial
		workoutVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(workoutVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(workoutVO.getPageUnit());
		paginationInfo.setPageSize(workoutVO.getPageSize());
//
		workoutVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		workoutVO.setLastIndex(paginationInfo.getLastRecordIndex());
		workoutVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
//		
		int totCnt = workoutService.selectWorkoutMyConfmTotCnt(workoutVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		List<WorkoutVO> selectWorkoutMyConfmList = workoutService.selectWorkoutMyConfmList(workoutVO);
		model.addAttribute("resultList", selectWorkoutMyConfmList);
		return "egovframework/sppartners/workout/workoutManageMyConfmList";
	}
	
	/**
	 * 외근 승인
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/updateWorkoutMyConfm.do")
	public String updateWorkoutMyConfm(@ModelAttribute("workout") WorkoutVO workoutVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		Workout workout = workoutVO;
		workoutService.updateWorkoutConfm(workout);
		return "redirect:/sppartners/workout/selectWorkoutMyConfmList.do?pageUnit="+workoutVO.getPageUnit()+"&pageIndex="+workoutVO.getPageIndex();
	}
	
	/**
	 * 외근 반려
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/workout/updateWorkoutMyReturn.do")
	public String updateWorkoutMyReturn(@ModelAttribute("workout") WorkoutVO workoutVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		Workout workout = workoutVO;
		workoutService.updateWorkoutReturn(workout);
		return "redirect:/sppartners/workout/selectWorkoutMyConfmList.do?pageUnit="+workoutVO.getPageUnit()+"&pageIndex="+workoutVO.getPageIndex();
	}

}
