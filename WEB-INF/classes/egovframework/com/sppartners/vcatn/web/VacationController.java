package egovframework.com.sppartners.vcatn.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import com.google.gson.Gson;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.vcatn.service.VacationService;
import egovframework.com.sppartners.vcatn.vo.VcatnCancel;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 휴가 관리 컨트롤러.
 */
@Controller
@RequestMapping("/sppartners/vacation")
public class VacationController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "vacationService")
	private VacationService vacationService;

	@Resource(name = "EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	/**
	 * 휴가 사용 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping("/list.do")
	public ModelAndView selectList(@ModelAttribute VcatnCreatVO vcatnCreatVO)
			throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/vacation/vcatnUseManageList");

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}

		String tmpAuthor = "";
		if (user.getAuthor() != null) {
			if (user.getAuthor().indexOf("A") > -1) {
				tmpAuthor = "A";
			} else if (user.getAuthor().indexOf("F") > -1) {
				tmpAuthor = "F";
			}
		}

		vcatnCreatVO.setAuthor(tmpAuthor);

		vcatnCreatVO.setEsntlId(user.getUniqId());
		
		// 현재 날짜 사용하기 위한 객체 생성
		java.util.Calendar cal = java.util.Calendar.getInstance();
		int nowYear = cal.get(java.util.Calendar.YEAR);
		mav.addObject("nowYear", nowYear);

		// EgovPropertyService.mapMaterial
		vcatnCreatVO.setPageSize(propertiesService.getInt("pageSize"));

		/* 페이징 */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(vcatnCreatVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(vcatnCreatVO.getPageUnit());
		paginationInfo.setPageSize(vcatnCreatVO.getPageSize());

		vcatnCreatVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		vcatnCreatVO.setLastIndex(paginationInfo.getLastRecordIndex());
		vcatnCreatVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = vacationService.selectVacationUseTotCnt(vcatnCreatVO);
		paginationInfo.setTotalRecordCount(totCnt);
		mav.addObject("paginationInfo", paginationInfo);

		// 공통코드 생성휴가 구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM106");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("vcatnCreatSeCode", listComCode);
		// 공통코드 휴가 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("vcatnSeCode", listComCode);
		// 공통코드 결재 상태 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM102");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("sanctnSttusCode", listComCode);

		mav.addObject("paginationInfo", paginationInfo);
		mav.addObject("vcatnUseList", vacationService.selectVacationUseList(vcatnCreatVO));

		return mav;
	}
	
	/**
	 * 휴가 사용 등록 폼
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/regist.do")
	public ModelAndView registView(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/vacation/vcatnUseRegist");
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}
		
		vcatnCreat.setEsntlId(user.getUniqId());
//		//사용가능한 휴가일수 count
		String useableVcatnDayCnt = vacationService.selectUseableVacationDayCnt(vcatnCreat);
		mav.addObject("useableVcatnDayCnt", useableVcatnDayCnt);
		
		// 공통코드 생성휴가 구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM106");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("vcatnCreatSeCode", listComCode);
		// 공통코드 휴가 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("vcatnSeCode", listComCode);
		
		return mav;
	}

	/***
	 * 휴가 취소 등록 폼
	 * @param vcatnCancel
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/cancel.do")
	public ModelAndView cancelView(@ModelAttribute VcatnCancel vcatnCancel) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/vacation/vcatnCancelRegist");
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}
		
		if( vcatnCancel.getVcatnUseId() != null ) {
			mav.addObject("result", vacationService.selectVacationCancel(vcatnCancel));
		}
		
		// 공통코드 휴가 구분
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("vcatnSeCode", listComCode);
		
		return mav;
	}

	/**
	 * 휴가 사용 수정 폼
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/updateUseView.do")
	public ModelAndView updateUseView(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/vacation/vcatnUseUpdate");
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}
		vcatnCreat.setEsntlId(user.getUniqId());

//		//사용가능한 휴가일수 count
		String useableVcatnDayCnt = vacationService.selectUseableVacationDayCnt(vcatnCreat);
		mav.addObject("useableVcatnDayCnt", useableVcatnDayCnt);
		
		// 공통코드 생성휴가 구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM106");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("vcatnCreatSeCode", listComCode);
		// 공통코드 휴가 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("vcatnSeCode", listComCode);
		
		VcatnCreat selectVcatnUse = vacationService.selectVacationUse(vcatnCreat);
		mav.addObject("vcatnUse", selectVcatnUse);

		return mav;
	}

	/***
	 * 휴가 취소 등록 폼
	 * @param vcatnCancel
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/CancelUseRegistView.do")
	public ModelAndView CancelUseRegistView(@ModelAttribute VcatnCancel vcatnCancel) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/vacation/vcatnCancelRegist");
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}
		
		if( vcatnCancel.getVcatnUseId() != null ) {
			mav.addObject("result", vacationService.selectVacationCancel(vcatnCancel));
		}
		
		// 공통코드 휴가 구분
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		mav.addObject("vcatnSeCode", listComCode);
		
		return mav;
	}

	/**
	 * 외근통계 엑셀 파일.
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/excel.do")
	public ModelAndView workoutStatsListExcel(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

		String tmpAuthor = "";
		if( user.getAuthor() != null ) {
			if( user.getAuthor().indexOf("A") > -1 ) {
				tmpAuthor = "A";
			} else if( user.getAuthor().indexOf("F") > -1 ) {
				tmpAuthor = "F";
			}
		}
		vcatnCreatVO.setAuthor(tmpAuthor);
		vcatnCreatVO.setEsntlId(user.getUniqId());
		vcatnCreatVO.setPagingAt("N");
		
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("vcatnStatsList", vacationService.selectVacationUseList(vcatnCreatVO));
		return new ModelAndView("vcatnStatsListPOIExcelView", "vcatnStatsListMap", map);
	}

	/***
	 * 휴가 취소 등록
	 * @param vcatnCancel
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/deleteCancelVcatnUse.do")
	public ModelAndView deleteCancelVcatnUse(@ModelAttribute VcatnCancel vcatnCancel) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}
		
		vacationService.deleteVacationCancel(vcatnCancel);
		return mav;
	}
	
	/**
	 * 휴가 취소 승인
	 * @param vcatnCreatVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/updateVcatnCancelConfm.do")
	public ModelAndView updateVcatnCancelConfm(@ModelAttribute("vcatnCreat") VcatnCreatVO vcatnCreatVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		VcatnCancel vcatnCancel = new VcatnCancel();
		vcatnCancel.setVcatnUseId(vcatnCreatVO.getVcatnUseId());
		vcatnCancel.setCancelSttus("04");
		
		vacationService.insertVacationCancel(vcatnCancel);
		mav.addObject("success",true);
		return mav;
	}

	/**
	 * 휴가 취소 반려
	 * @param vcatnCreatVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/updateVcatnCancelReject.do")
	public ModelAndView updateVcatnCancelReject(@ModelAttribute("vcatnCreat") VcatnCreatVO vcatnCreatVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		VcatnCancel vcatnCancel = new VcatnCancel();
		vcatnCancel.setVcatnUseId(vcatnCreatVO.getVcatnUseId());
		vcatnCancel.setCancelSttus("03");
		
		vacationService.insertVacationCancel(vcatnCancel);
		mav.addObject("success",true);
		return mav;
	}

	/**
	 * 등록 휴가 승인
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/updateVcatnConfm.do")
	public ModelAndView updateVcatnConfm(@ModelAttribute("vcatnCreat") VcatnCreatVO vcatnCreatVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}
		VcatnCreat vcatnCreat = vcatnCreatVO;
		vcatnCreat.setSanctnSttus("04");
		vacationService.updateVacationConfm(vcatnCreat);
		mav.addObject("success",true);
		return mav;
	}

	/**
	 * 등록 휴가 반려
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/updateVcatnReturn.do")
	public ModelAndView updateVcatnReturn(@ModelAttribute("vcatnCreat") VcatnCreatVO vcatnCreatVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}
		VcatnCreat vcatnCreat = vcatnCreatVO;
		vcatnCreat.setSanctnSttus("03");
		vacationService.updateVacationConfm(vcatnCreat);
		mav.addObject("success",true);
		return mav;
	}

	/**
	 * 휴가 등록 리스트 개 수 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */			
	@RequestMapping(value = "/vcatnUseListCount.do")
	public ModelAndView vcatnUseListCount(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO) throws Exception {

		// 로그인 객체 선언
		LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();

		String tmpAuthor = "";
		if( loginVO.getAuthor() != null ) {
			if( loginVO.getAuthor().indexOf("A") > -1 ) {
				tmpAuthor = "A";
			} else if( loginVO.getAuthor().indexOf("F") > -1 ) {
				tmpAuthor = "F";
			}
		}
		vcatnCreatVO.setAuthor(tmpAuthor);

		vcatnCreatVO.setEsntlId(loginVO.getUniqId());

		ModelAndView mav = new ModelAndView(JSonView.NAME);
		int totCnt = vacationService.selectVacationUseTotCnt(vcatnCreatVO);
		mav.addObject("totCnt", totCnt);
		return mav;
	}

	/***
	 * 휴가 취소 등록
	 * @param vcatnCancel
	 * @return
	 * @throws Exception
	 */
	@RequestMapping("/insertCancelVcatnUse.do")
	public ModelAndView insertCancelVcatnUse(@ModelAttribute VcatnCancel vcatnCancel) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}

		vacationService.insertVacationCancel(vcatnCancel);
		return mav;
	}

	/**
	 * 휴가 사용 등록
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/insertVcatnUse.do")
	public ModelAndView insertVcatnUse(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.setViewName("egovframework/sppartners/vacation/vcatnUseRegist");

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			mav.addObject("message", egovMessageSource.getMessage("fail.common.login"));
			mav.setViewName("egovframework/pohangTP/login");
		}

		vcatnCreat.setOrgnztId(user.getOrgnztId());
		vcatnCreat.setEsntlId(user.getUniqId());
		vacationService.insertVacationUse(vcatnCreat);

		return mav;
	}

	/**
	 * 휴가 취소 등록에 필요한 휴가 승인 목록 정보를 가져온다.(JSON)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/SelectVcatnCancelListToJson.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String SelectVcatnCancelListToJson(Model model) throws Exception {
		
		// 사용자 로그인 정보
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		
		VcatnCreatVO vcatnCreatVO = new VcatnCreatVO();
		vcatnCreatVO.setEsntlId(user.getUniqId());
		List<VcatnCreatVO> result = vacationService.selectVacationCancelList(vcatnCreatVO);
		
		Gson gson = new Gson();
		
		return gson.toJson(result);
	}
	
	/**
	 * 팀장 및 부서장 조회 / 팀장 및 부서장 대리결재자 체크
	 * @param VcatnCreatVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/selectApprovalCheck.do")
	public ModelAndView selectApprovalCheck(String vcatnUseId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		VcatnCreatVO vcatnCreatVO = new VcatnCreatVO();
		vcatnCreatVO.setVcatnUseId(vcatnUseId);

		mav.addObject("selectCheckList", vacationService.selectCheckList(vcatnCreatVO));
		return mav;
	}
	
	/**
	 * 등록된 일정 체크
	 * @param VcatnCreatVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping("/vacationCheck.do")
	public ModelAndView vacationCheck(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		int vacationCount = vacationService.vacationCheck(vcatnCreat);

		mav.addObject("vacationCount", vacationCount);
		return mav;
	}	
}
