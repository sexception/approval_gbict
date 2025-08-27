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
import egovframework.com.sppartners.vcatn.service.VcatnCreatService;
import egovframework.com.sppartners.vcatn.vo.VcatnCancel;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
public class VcatnCreatController {
	//현재 날짜 사용하기 위한 객체 생성
	java.util.Calendar cal = java.util.Calendar.getInstance();
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;
	
	@Resource(name = "vcatnCreatService")
	private VcatnCreatService vcatnCreatService;
	
	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;
	
    /** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;

	/**
	 * 휴가 생성 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/selectVcatnCreatList.do")
	public String selectVcatnCreatList(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO, Model model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		/*페이징*/ 
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(vcatnCreatVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(vcatnCreatVO.getPageUnit());
		paginationInfo.setPageSize(vcatnCreatVO.getPageSize());
		vcatnCreatVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		vcatnCreatVO.setLastIndex(paginationInfo.getLastRecordIndex());
		vcatnCreatVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
     	//생성휴가 구분 조회
    	ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM106");
    	List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("vcatnCreatSe", listComCode);
    	
		paginationInfo.setTotalRecordCount(vcatnCreatService.selectVcatnCreatTotCnt(vcatnCreatVO));

		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("vcatnCreatList", vcatnCreatService.selectVcatnCreatList(vcatnCreatVO));
		return "egovframework/sppartners/vcatn/vcatnCreatList";
	}

	/**
	 * 휴가 생성 조회
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/selectVcatnCreat.do")
	public String selectVcatnCreat(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO
			, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		model.addAttribute("result", vcatnCreatService.selectVcatnCreat(vcatnCreatVO));
		return "egovframework/sppartners/vcatn/vcatnCreatDetail";
	}

	/**
	 * 휴가 생성 등록 화면
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/insertViewVcatnCreat.do")
	public String insertViewVcatnCreat(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat,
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
		
     	//생성휴가 구분 조회
    	ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM106");
    	List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("vcatnCreatSe", listComCode);
		
		return "egovframework/sppartners/vcatn/vcatnCreatRegist";
	}

	/**
	 * 휴가 생성 등록
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/insertVcatnCreat.do")
	public String insertVcatnCreat(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		vcatnCreatService.insertVcatnCreat(vcatnCreat);
		return "redirect:/sppartners/vcatnCreat/selectVcatnCreatList.do";
	}

	/**
	 * 휴가 생성 수정 화면
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/updateViewVcatnCreat.do")
	public String updateViewVcatnCreat(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO
			, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
     	//생성휴가 구분 조회
    	ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM106");
    	List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("vcatnCreatSe", listComCode);
		
		model.addAttribute("result", vcatnCreatService.selectVcatnCreat(vcatnCreatVO));
		return "/egovframework/sppartners/vcatn/vcatnCreatUpdt";
	}

	/**
	 * 휴가 생성 수정
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/updateVcatnCreat.do")
	public String updateVcatnCreat(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat,Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		vcatnCreatService.updateVcatnCreat(vcatnCreat);
		return "redirect:/sppartners/vcatnCreat/selectVcatnCreatList.do";
	}

	/**
	 * 휴가 생성 삭제
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/deleteVcatnCreat.do")
	public String deleteVcatnCreat(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		vcatnCreatService.deleteVcatnCreat(vcatnCreat);
		return "redirect:/sppartners/vcatnCreat/selectVcatnCreatList.do";
	}
	/**
	 * 휴가 사용 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/selectVcatnUseManageList.do")
	public String selectVcatnUseManageList(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO, Model model) throws Exception {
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
			} else if( user.getAuthor().indexOf("F") > -1 ) {
				tmpAuthor = "F";
			}
		}
		vcatnCreatVO.setAuthor(tmpAuthor);
		
		vcatnCreatVO.setEsntlId(user.getUniqId());
		
		int nowYear = cal.get(java.util.Calendar.YEAR);
		model.addAttribute("nowYear", nowYear);
		
		// EgovPropertyService.mapMaterial
		vcatnCreatVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(vcatnCreatVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(vcatnCreatVO.getPageUnit());
		paginationInfo.setPageSize(vcatnCreatVO.getPageSize());

		vcatnCreatVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		vcatnCreatVO.setLastIndex(paginationInfo.getLastRecordIndex());
		vcatnCreatVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		int totCnt = vcatnCreatService.selectVcatnUseTotCnt(vcatnCreatVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 공통코드 생성휴가 구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM106");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnCreatSeCode", listComCode);
		// 공통코드 휴가 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnSeCode", listComCode);
		// 공통코드 결재 상태 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM102");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("sanctnSttusCode", listComCode);

		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("vcatnUseList", vcatnCreatService.selectVcatnUseList(vcatnCreatVO));
		return "egovframework/sppartners/vcatn/vcatnUseManageList";
	}
	
	/**
	 * 외근통계 엑셀 파일.
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatn/excel.do")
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
		map.put("vacationStatsList", vcatnCreatService.selectVcatnUseList(vcatnCreatVO));
		return new ModelAndView("vacationStatsListPOIExcelView", "vacationStatsListMap", map);
	}
	
	/**
	 * 휴가 사용 등록 폼
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/vcatnUseRegistView.do")
	public String vcatnUseRegistView(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat,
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
		
		vcatnCreat.setEsntlId(user.getUniqId());
//		//사용가능한 휴가일수 count
		String useableVcatnDayCnt = vcatnCreatService.selectUseableVcatnDayCnt(vcatnCreat);
		model.addAttribute("useableVcatnDayCnt", useableVcatnDayCnt);
		
		// 공통코드 생성휴가 구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM106");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnCreatSeCode", listComCode);
		// 공통코드 휴가 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnSeCode", listComCode);
		
		return "egovframework/sppartners/vcatn/vcatnUseRegist";
	}
	
	/**
	 * 휴가 사용 등록
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/insertVcatnUse.do")
	public String insertVcatnUse(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat,Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		vcatnCreat.setOrgnztId(user.getOrgnztId());
		vcatnCreat.setEsntlId(user.getUniqId());
		vcatnCreatService.insertVcatnUse(vcatnCreat);
		return "redirect:/sppartners/vcatnCreat/selectVcatnUseManageList.do";
	}

	
	/**
	 * 휴가 사용 수정 폼
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/updateVcatnUseView.do")
	public String updateVcatnUseView(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat
			, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		vcatnCreat.setEsntlId(user.getUniqId());

//		//사용가능한 휴가일수 count
		String useableVcatnDayCnt = vcatnCreatService.selectUseableVcatnDayCnt(vcatnCreat);
		model.addAttribute("useableVcatnDayCnt", useableVcatnDayCnt);
		
		// 공통코드 생성휴가 구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM106");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnCreatSeCode", listComCode);
		// 공통코드 휴가 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnSeCode", listComCode);
		
		VcatnCreat selectVcatnUse = vcatnCreatService.selectVcatnUse(vcatnCreat);
		model.addAttribute("vcatnUse", selectVcatnUse);

		return "/egovframework/sppartners/vcatn/vcatnUseUpdate";
	}
	
	/**
	 * 휴가 사용 수정
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/updateVcatnUse.do")
	public String updateVcatnUse(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat,Model model) throws Exception {
//		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
//		//로그인 객체 선언
//		LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
//		vcatnCreat.setOrgnztId(loginVO.getOrgnztId());
//		vcatnCreat.setEsntlId(loginVO.getUniqId());
		vcatnCreatService.updateVcatnUse(vcatnCreat);
		return "redirect:/sppartners/vcatnCreat/selectVcatnUseManageList.do";
	}
	/**
	 * 휴가 사용 삭제
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/deleteVcatnUse.do")
	public String deleteVcatnUse(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		vcatnCreatService.deleteVcatnUse(vcatnCreat);
		return "redirect:/sppartners/vcatnCreat/selectVcatnUseManageList.do";
	}

	/**
	 * 휴가 승인 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/selectVcatnConfmManageList.do")
	public String selectVcatnConfmManageList(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO, Model model) throws Exception {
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
		vcatnCreatVO.setAuthor(tmpAuthor);
		
		vcatnCreatVO.setEsntlId(user.getUniqId());
		
		int nowYear = cal.get(java.util.Calendar.YEAR);
		model.addAttribute("nowYear", nowYear);
		
		// EgovPropertyService.mapMaterial
		vcatnCreatVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(vcatnCreatVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(vcatnCreatVO.getPageUnit());
		paginationInfo.setPageSize(vcatnCreatVO.getPageSize());

		vcatnCreatVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		vcatnCreatVO.setLastIndex(paginationInfo.getLastRecordIndex());
		vcatnCreatVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		int totCnt = vcatnCreatService.selectVcatnConfmTotCnt(vcatnCreatVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 공통코드 생성휴가 구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM106");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnCreatSeCode", listComCode);
		// 공통코드 휴가 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnSeCode", listComCode);
		// 공통코드 결재 상태 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM102");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("sanctnSttusCode", listComCode);

		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("vcatnUseList", vcatnCreatService.selectVcatnConfmList(vcatnCreatVO));
		return "egovframework/sppartners/vcatn/vcatnConfmManageList";
	}
	
	/**
	 * 휴가 사용 상세보기
	 * 
	 * @param vcatnCreat
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/selectVcatnConfm.do")
	public String selectVcatnConfm(@ModelAttribute("vcatnCreat") VcatnCreat vcatnCreat
			, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		//로그인 객체 선언
		//LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		//vcatnCreat.setEsntlId(loginVO.getUniqId());
		
//		//사용가능한 휴가일수 count
		String useableVcatnDayCnt = vcatnCreatService.selectUseableVcatnDayCnt(vcatnCreat);
		model.addAttribute("useableVcatnDayCnt", useableVcatnDayCnt);
		
		// 공통코드 생성휴가 구분 조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM106");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnCreatSeCode", listComCode);
		// 공통코드 휴가 구분
		voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnSeCode", listComCode);
		
		VcatnCreat selectVcatnUse = vcatnCreatService.selectVcatnUse(vcatnCreat);
		model.addAttribute("vcatnUse", selectVcatnUse);

		return "/egovframework/sppartners/vcatn/vcatnConfmDetail";
	}
	
	
	/**
	 * 등록 휴가 승인
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/updateVcatnConfm.do")
	public String updateVcatnConfm(@ModelAttribute("vcatnCreat") VcatnCreatVO vcatnCreatVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		VcatnCreat vcatnCreat = vcatnCreatVO;
		vcatnCreat.setSanctnSttus("04");
		vcatnCreatService.updateVcatnConfm(vcatnCreat);
		return "redirect:/sppartners/vcatnCreat/selectVcatnConfmManageList.do?pageUnit="+vcatnCreatVO.getPageUnit()+"&pageIndex="+vcatnCreatVO.getPageIndex();
	}
	
	/**
	 * 등록 휴가 반려
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/vcatnCreat/updateVcatnReturn.do")
	public String updateVcatnReturn(@ModelAttribute("vcatnCreat") VcatnCreatVO vcatnCreatVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		VcatnCreat vcatnCreat = vcatnCreatVO;
		vcatnCreat.setSanctnSttus("03");
		vcatnCreatService.updateVcatnConfm(vcatnCreat);
		return "redirect:/sppartners/vcatnCreat/selectVcatnConfmManageList.do?pageUnit="+vcatnCreatVO.getPageUnit()+"&pageIndex="+vcatnCreatVO.getPageIndex();
	}
 	/**
 	 * 휴가 생성 리스트 개 수 조회
 	 * 
 	 * @param vcatnCreatVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/sppartners/vcatnCreat/vcatnCreatListCount.do")
 	public ModelAndView vcatnCreatListCount(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO) throws Exception {

//         // 로그인 객체 선언
//         LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
 		
         ModelAndView mav = new ModelAndView(JSonView.NAME);
 		int totCnt = vcatnCreatService.selectVcatnCreatTotCnt(vcatnCreatVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
 	/**
 	 * 휴가 등록 리스트 개 수 조회
 	 * 
 	 * @param vcatnCreatVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/sppartners/vcatnCreat/vcatnUseListCount.do")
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
 		int totCnt = vcatnCreatService.selectVcatnUseTotCnt(vcatnCreatVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
 	/**
 	 * 휴가 승인 리스트 개 수 조회
 	 * 
 	 * @param vcatnCreatVO
 	 * @return
 	 * @throws Exception
 	 */			
 	@RequestMapping(value = "/sppartners/vcatnCreat/vcatnConfmListCount.do")
 	public ModelAndView vcatnConfmListCount(@ModelAttribute("vcatnCreatVO") VcatnCreatVO vcatnCreatVO) throws Exception {

        // 로그인 객체 선언
        LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
        
        String tmpAuthor = "";
        if( loginVO.getAuthor() != null ) {
        	if( loginVO.getAuthor().indexOf("A") > -1 ) {
        		tmpAuthor = "A";
        	}
        }
		
		vcatnCreatVO.setAuthor(tmpAuthor);
        vcatnCreatVO.setEsntlId(loginVO.getUniqId());
 		
         ModelAndView mav = new ModelAndView(JSonView.NAME);
 		int totCnt = vcatnCreatService.selectVcatnConfmTotCnt(vcatnCreatVO);
 		mav.addObject("totCnt", totCnt);
 		return mav;
 	}
	
 	/***
 	 * 휴가 취소 등록 폼
 	 * @param vcatnCancel
 	 * @return
 	 * @throws Exception
 	 */
 	@RequestMapping(value="/sppartners/vcatnCreat/CancelVcatnUseRegistView.do")
 	public String CancelVcatnUseRegistView(
 			@ModelAttribute VcatnCancel vcatnCancel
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
		
		if( vcatnCancel.getVcatnUseId() != null ) {
			model.addAttribute("result", vcatnCreatService.selectVcatnCancel(vcatnCancel));
		}
		
		// 공통코드 휴가 구분
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnSeCode", listComCode);
		
 		return "/egovframework/sppartners/vcatn/vcatnCancelRegist";
 	}
 	
 	/**
	 * 휴가 취소 등록에 필요한 휴가 승인 목록 정보를 가져온다.(JSON)
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/sppartners/vcatnCreat/SelectVcatnCancelListToJson.do", produces = "application/json; charset=utf8")
	@ResponseBody
	public String SelectVcatnCancelListToJson(
			Model model
			) throws Exception {
		
		// 사용자 로그인 정보
		LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		
		VcatnCreatVO vcatnCreatVO = new VcatnCreatVO();
	    vcatnCreatVO.setEsntlId(user.getUniqId());
	    List<VcatnCreatVO> result = vcatnCreatService.selectVcatnCancelList(vcatnCreatVO);
		
		Gson gson = new Gson();
		
		return gson.toJson(result);
	}
	
	/***
 	 * 휴가 취소 등록
 	 * @param vcatnCancel
 	 * @return
 	 * @throws Exception
 	 */
 	@RequestMapping(value="/sppartners/vcatnCreat/insertCancelVcatnUse.do")
 	public String insertCancelVcatnUse(
 			@ModelAttribute VcatnCancel vcatnCancel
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
		
		vcatnCreatService.insertVcatnCancel(vcatnCancel);
 		return "redirect:/sppartners/vcatnCreat/selectVcatnUseManageList.do";
 	}
 	
 	/***
 	 * 휴가 취소 등록
 	 * @param vcatnCancel
 	 * @return
 	 * @throws Exception
 	 */
 	@RequestMapping(value="/sppartners/vcatnCreat/deleteCancelVcatnUse.do")
 	public String deleteCancelVcatnUse(
 			@ModelAttribute VcatnCancel vcatnCancel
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
		
		vcatnCreatService.deleteVcatnCancel(vcatnCancel);
 		return "redirect:/sppartners/vcatnCreat/selectVcatnUseManageList.do";
 	}
 	
 	/**
 	 * 휴가 취소 승인
 	 * @param vcatnCreatVO
 	 * @param model
 	 * @return
 	 * @throws Exception
 	 */
 	@RequestMapping(value="/sppartners/vcatnCreat/updateVcatnCancelConfm.do")
 	public String updateVcatnCancelConfm(
 			@ModelAttribute("vcatnCreat") VcatnCreatVO vcatnCreatVO
 			, Model model
 			) throws Exception {
 		VcatnCancel vcatnCancel = new VcatnCancel();
 		vcatnCancel.setVcatnUseId(vcatnCreatVO.getVcatnUseId());
 		vcatnCancel.setCancelSttus("04");
 		
 		vcatnCreatService.insertVcatnCancel(vcatnCancel);
 		return "redirect:/sppartners/vcatnCreat/selectVcatnConfmManageList.do?pageUnit="+vcatnCreatVO.getPageUnit()+"&pageIndex="+vcatnCreatVO.getPageIndex();
 	}
 	
 	/**
 	 * 휴가 취소 반려
 	 * @param vcatnCreatVO
 	 * @param model
 	 * @return
 	 * @throws Exception
 	 */
 	@RequestMapping(value="/sppartners/vcatnCreat/updateVcatnCancelReject.do")
 	public String updateVcatnCancelReject(
 			@ModelAttribute("vcatnCreat") VcatnCreatVO vcatnCreatVO
 			, Model model
 			) throws Exception {
 		VcatnCancel vcatnCancel = new VcatnCancel();
 		vcatnCancel.setVcatnUseId(vcatnCreatVO.getVcatnUseId());
 		vcatnCancel.setCancelSttus("03");
 		
 		vcatnCreatService.insertVcatnCancel(vcatnCancel);
 		return "redirect:/sppartners/vcatnCreat/selectVcatnConfmManageList.do?pageUnit="+vcatnCreatVO.getPageUnit()+"&pageIndex="+vcatnCreatVO.getPageIndex();
 	}
 	
 	/***
 	 * 휴가 취소 등록 폼
 	 * @param vcatnCancel
 	 * @return
 	 * @throws Exception
 	 */
 	@RequestMapping(value="/sppartners/vcatnCreat/CancelVcatnConfmView.do")
 	public String CancelVcatnConfmView(
 			@ModelAttribute VcatnCancel vcatnCancel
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
		
		model.addAttribute("result", vcatnCreatService.selectVcatnCancel(vcatnCancel));
		
		// 공통코드 휴가 구분
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM056");
		List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("vcatnSeCode", listComCode);
		
 		return "/egovframework/sppartners/vcatn/vcatnCancelConfmDetail";
 	}
}
