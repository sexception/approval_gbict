package egovframework.com.cop.smt.djm.web;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.annotation.IncludedInfo;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cop.smt.djm.service.ChargerVO;
import egovframework.com.cop.smt.djm.service.DeptJob;
import egovframework.com.cop.smt.djm.service.DeptJobBkmk;
import egovframework.com.cop.smt.djm.service.DeptJobBx;
import egovframework.com.cop.smt.djm.service.DeptJobBxVO;
import egovframework.com.cop.smt.djm.service.DeptJobVO;
import egovframework.com.cop.smt.djm.service.DeptVO;
import egovframework.com.cop.smt.djm.service.EgovDeptJobService;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 개요
 * - 부서업무에 대한 controller 클래스를 정의한다.
 *
 * 상세내용
 * - 부서업무에 대한 등록, 수정, 삭제, 조회기능을 제공한다.
 * - 부서업무의 조회기능은 목록조회, 상세조회로 구분된다.
 * @author 장철호
 * @version 1.0
 * @created 28-6-2010 오전 10:59:05
 *  <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2010.6.28	장철호          최초 생성
 *   2011.8.26	정진오			IncludedInfo annotation 추가
 *
 * </pre>
 *
 */


@Controller
public class EgovDeptJobController {

	@Resource(name="EgovDeptJobService")
    protected EgovDeptJobService deptJobService;

	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	@Resource(name="propertiesService")
    protected EgovPropertyService propertyService;

    @Resource(name="egovMessageSource")
    EgovMessageSource egovMessageSource;

    @Autowired
    private DefaultBeanValidator beanValidator;

    // 첨부파일 관련
	@Resource(name="EgovFileMngService")
	private EgovFileMngService fileMngService;

	@Resource(name="EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

    //Logger log = Logger.getLogger(this.getClass());

    /**
	 * 담당자 정보에 대한 팝업 목록을 조회한다.
	 * @param ChargerVO
	 * @return  String
	 *
	 * @param chargerVO
	 */
	@RequestMapping("/cop/smt/djm/selectChargerListPopup.do")
	public String selectChargerListPopup(@ModelAttribute("searchVO") ChargerVO chargerVO, ModelMap model) throws Exception{
		return "egovframework/com/cop/smt/djm/EgovChargerListPopup";
	}

	/**
	 * 담당자 정보에 대한 목록을 조회한다.
	 * @param ChargerVO
	 * @return  String
	 *
	 * @param chargerVO
	 */
	@RequestMapping("/cop/smt/djm/selectChargerList.do")
	public String selectChargerList(@ModelAttribute("searchVO") ChargerVO chargerVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		//LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();

		//chargerVO.setUniqId(user.getUniqId());

		chargerVO.setPageUnit(propertyService.getInt("pageUnit"));
		chargerVO.setPageSize(propertyService.getInt("pageSize"));

		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(chargerVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(chargerVO.getPageUnit());
		paginationInfo.setPageSize(chargerVO.getPageSize());

		chargerVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		chargerVO.setLastIndex(paginationInfo.getLastRecordIndex());
		chargerVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		Map<String, Object> map = deptJobService.selectChargerList(chargerVO);
		int totCnt = Integer.parseInt((String)map.get("resultCnt"));
		paginationInfo.setTotalRecordCount(totCnt);

		model.addAttribute("resultList", map.get("resultList"));
		model.addAttribute("resultCnt", map.get("resultCnt"));
		model.addAttribute("paginationInfo", paginationInfo);

		return "egovframework/com/cop/smt/djm/EgovChargerList";
	}

	/**
	 * 부서 정보에 대한 팝업 목록을 조회한다.
	 * @param DeptVO
	 * @return  String
	 *
	 * @param deptVO
	 */
	@RequestMapping("/cop/smt/djm/selectDeptListPopup.do")
	public String selectDeptListPopup(@ModelAttribute("searchVO") DeptVO deptVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		return "egovframework/com/cop/smt/djm/EgovDeptListPopup";
	}

	/**
	 * 부서 정보에 대한 목록을 조회한다.
	 * @param DeptVO
	 * @return  String
	 *
	 * @param deptVO
	 */
	@RequestMapping("/cop/smt/djm/selectDeptList.do")
	public String selectDeptList(@ModelAttribute("searchVO") DeptVO deptVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		//LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();

		deptVO.setPageUnit(propertyService.getInt("pageUnit"));
		deptVO.setPageSize(propertyService.getInt("pageSize"));

		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(deptVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(deptVO.getPageUnit());
		paginationInfo.setPageSize(deptVO.getPageSize());

		deptVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		deptVO.setLastIndex(paginationInfo.getLastRecordIndex());
		deptVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		Map<String, Object> map = deptJobService.selectDeptList(deptVO);
		int totCnt = Integer.parseInt((String)map.get("resultCnt"));
		paginationInfo.setTotalRecordCount(totCnt);

		model.addAttribute("resultList", map.get("resultList"));
		model.addAttribute("resultCnt", map.get("resultCnt"));
		model.addAttribute("paginationInfo", paginationInfo);

		return "egovframework/com/cop/smt/djm/EgovDeptList";
	}


	/**
	 * 부서업무함 정보에 대한 팝업 목록을 조회한다.
	 * @param DeptVO
	 * @return  String
	 *
	 * @param deptVO
	 */
	@RequestMapping("/cop/smt/djm/selectDeptJobBxListPopup.do")
	public String selectDeptJobBxListPopup(@ModelAttribute("searchVO") DeptJobBxVO deptJobBxVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		return "egovframework/com/cop/smt/djm/EgovDeptJobBxListPopup";
	}


	/**
	 * 부서업무함 정보에 대한 목록을 조회한다.
	 * @param DeptJobBxVO
	 * @return  String
	 *
	 * @param deptJobBxVO
	 */
	@SuppressWarnings("unchecked")
	@IncludedInfo(name="부서업무함관리", order = 400 ,gid = 40)
	@RequestMapping("/cop/smt/djm/selectDeptJobBxList.do")
	public String selectDeptJobBxList(@ModelAttribute("searchVO") DeptJobBxVO deptJobBxVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		//LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		String sLocationUrl = "egovframework/com/cop/smt/djm/EgovDeptJobBxList";

		if(deptJobBxVO.getPopupCnd() != null && !deptJobBxVO.getPopupCnd().equals("")) sLocationUrl = "egovframework/com/cop/smt/djm/EgovDeptJobBxListS";

		deptJobBxVO.setPageUnit(propertyService.getInt("pageUnit"));
		deptJobBxVO.setPageSize(propertyService.getInt("pageSize"));

		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(deptJobBxVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(deptJobBxVO.getPageUnit());
		paginationInfo.setPageSize(deptJobBxVO.getPageSize());

		deptJobBxVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		deptJobBxVO.setLastIndex(paginationInfo.getLastRecordIndex());
		deptJobBxVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		Map<String, Object> map = deptJobService.selectDeptJobBxList(deptJobBxVO);
		int totCnt = Integer.parseInt((String)map.get("resultCnt"));
		paginationInfo.setTotalRecordCount(totCnt);

		List<DeptJobBxVO> list = (List<DeptJobBxVO>)map.get("resultList");

		model.addAttribute("resultList", map.get("resultList"));
		model.addAttribute("resultCnt", map.get("resultCnt"));
		model.addAttribute("resultNum", list.size());
		model.addAttribute("paginationInfo", paginationInfo);

		return sLocationUrl;
	}

	/**
	 * 부서업무함 정보를 조회한다.
	 * @param DeptJobBxVO
	 * @return  String
	 *
	 * @param deptJobBxVO
	 */
//	@RequestMapping("/cop/smt/djm/selectDeptJobBx.do")
//	public String selectDeptJobBx(@ModelAttribute("searchVO") DeptJobBxVO deptJobBxVO, ModelMap model) throws Exception{
//
//		DeptJobBx deptJobBx = deptJobService.selectDeptJobBx(deptJobBxVO);
//        model.addAttribute("deptJobBx", deptJobBx);
//
//		return "egovframework/com/cop/smt/djm/EgovDeptJobBxDetail";
//	}

	/**
	 * 부서업무함 정보의 등록화면으로 이동한다.
	 * @param DeptJobBx
	 * @return  String
	 *
	 * @param DeptJobBx
	 */
	@RequestMapping("/cop/smt/djm/addDeptJobBx.do")
	public String addDeptJobBx(
			@ModelAttribute("deptJobBxVO") DeptJobBxVO deptJobBxVO,
			ModelMap model) throws Exception{
		
		String sLocationUrl = "egovframework/com/cop/smt/djm/EgovDeptJobBxRegist";

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

    	return sLocationUrl;
	}

	/**
	 * 부서업무함 등록시 표시순서를 조회한다.
	 * @param DeptJobBx
	 * @return  String
	 *
	 * @param DeptJobBx
	 */
	@RequestMapping("/cop/smt/djm/getDeptJobBxOrdr.do")
	public String getDeptJobBxOrdr(
			final HttpServletRequest request,
			@ModelAttribute("deptJobBxVO") DeptJobBxVO deptJobBxVO,
			ModelMap model) throws Exception{

		String sLocationUrl = "egovframework/com/cop/smt/djm/EgovDeptJobBxRegist";

		if(request.getHeader("Referer").indexOf("addDeptJobBx.do") < 0){
			sLocationUrl = "egovframework/com/cop/smt/djm/EgovDeptJobBxUpdt";
		}

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}


    	//System.out.println(deptJobService.selectDeptJobBxOrdr(deptJobBxVO.getDeptId()));
    	//deptJobBxVO.setIndictOrdr(deptJobService.selectDeptJobBxOrdr(deptJobBxVO.getDeptId()) + 1);

    	model.addAttribute("indictOrdrValue", deptJobService.selectDeptJobBxOrdr(deptJobBxVO.getDeptId()) + 1);
    	return sLocationUrl;
	}

	/**
	 * 부서업무함 정보의 수정화면으로 이동한다.
	 * @param DeptJobBx
	 * @return  String
	 *
	 * @param DeptJobBx
	 */
	@RequestMapping("/cop/smt/djm/modifyDeptJobBx.do")
	public String modifyDeptJobBx(@ModelAttribute("deptJobBxVO") DeptJobBxVO deptJobBxVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

    	DeptJobBxVO resultVO = deptJobService.selectDeptJobBx(deptJobBxVO);
		resultVO.setSearchCnd(deptJobBxVO.getSearchCnd());
		resultVO.setSearchWrd(deptJobBxVO.getSearchWrd());
		resultVO.setPageIndex(deptJobBxVO.getPageIndex());

		model.addAttribute("indictOrdrValue", resultVO.getIndictOrdr());
        model.addAttribute("deptJobBxVO", resultVO);

		return "egovframework/com/cop/smt/djm/EgovDeptJobBxUpdt";
	}

	/**
	 * 부서업무함 정보를 수정한다.
	 * @param DeptJobBxVO
	 * @return  String
	 *
	 * @param deptJobBxVO
	 */
	@RequestMapping("/cop/smt/djm/updateDeptJobBx.do")
	public String updateDeptJobBx(@ModelAttribute("deptJobBxVO") DeptJobBxVO deptJobBxVO, BindingResult bindingResult, ModelMap model) throws Exception{
		
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		
		beanValidator.validate(deptJobBxVO, bindingResult);
		if (bindingResult.hasErrors()) {
			//DeptJobBx result = deptJobService.selectDeptJobBx(deptJobBxVO);
		    //model.addAttribute("deptJobBx", result);
		    return "egovframework/com/cop/smt/djm/EgovDeptJobBxUpdt";
		}

		if (isAuthenticated) {
			deptJobBxVO.setLastUpdusrId(user.getUniqId());
			deptJobService.updateDeptJobBx(deptJobBxVO);
		}

		return "forward:/cop/smt/djm/selectDeptJobBxList.do";
	}

	/**
	 * 부서업무함 정보의 표시순서를 수정한다.
	 * @param DeptJobBx
	 * @return  String
	 *
	 * @param deptJobBx
	 */
	@RequestMapping("/cop/smt/djm/updateDeptJobBxOrdr.do")
	public String updateDeptJobBxOrdr(@ModelAttribute("searchVO") DeptJobBxVO deptJobBxVO, ModelMap model) throws Exception{
		
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		boolean changed = false;

		if (isAuthenticated) {
			deptJobBxVO.setLastUpdusrId(user.getUniqId());
			changed = deptJobService.updateDeptJobBxOrdr(deptJobBxVO);
		}

		if(!changed){
			model.addAttribute("indictOrdrChanged", "false");
		}

		return "forward:/cop/smt/djm/selectDeptJobBxList.do";
	}

	/**
	 * 부서업무함 정보를 등록한다.
	 * @param DeptJobBxVO
	 * @return  String
	 *
	 * @param deptJobBxVO
	 */
	@RequestMapping("/cop/smt/djm/insertDeptJobBx.do")
	public String insertDeptJobBx(@ModelAttribute("deptJobBxVO") DeptJobBxVO deptJobBxVO, BindingResult bindingResult, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		String sLocationUrl = "egovframework/com/cop/smt/djm/EgovDeptJobBxRegist";

		//서버  validate 체크
        beanValidator.validate(deptJobBxVO, bindingResult);
		if(bindingResult.hasErrors()){
			return sLocationUrl;
		}

		//아이디 설정
		deptJobBxVO.setFrstRegisterId((String)user.getUniqId());
		deptJobBxVO.setLastUpdusrId((String)user.getUniqId());

		//부서내 부서업무함명 중복체크
		if(deptJobService.selectDeptJobBxCheck(deptJobBxVO) > 0){
			model.addAttribute("deptJobBxNmDuplicated", "true");
			sLocationUrl = "forward:/cop/smt/djm/addDeptJobBx.do";
		}else{
			deptJobService.insertDeptJobBx(deptJobBxVO);
	    	sLocationUrl = "forward:/cop/smt/djm/selectDeptJobBxList.do";
		}
		return sLocationUrl;
	}

	/**
	 * 부서업무함 정보를 삭제한다.
	 * @param DeptJobBx
	 * @return  String
	 *
	 * @param DeptJobBx
	 */
	@RequestMapping("/cop/smt/djm/deleteDeptJobBx.do")
	public String deleteDeptJobBx(@ModelAttribute("deptJobBxVO") DeptJobBx deptJobBx, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
    	deptJobService.deleteDeptJobBx(deptJobBx);
		return "forward:/cop/smt/djm/selectDeptJobBxList.do";
	}

	/**
	 * 부서업무 정보에 대한 목록을 조회한다.
	 * @param DeptJobVO
	 * @return  String
	 *
	 * @param deptJobVO
	 */
	@IncludedInfo(name="부서업무정보", order = 401 ,gid = 40)
	@RequestMapping("/cop/smt/djm/selectDeptJobList.do")
	public String selectDeptJobList(@ModelAttribute("searchVO") DeptJobVO deptJobVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		//LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();


		//deptJobVO.setPageUnit(propertyService.getInt("pageUnit"));
		//deptJobVO.setPageSize(propertyService.getInt("pageSize"));

		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(deptJobVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(deptJobVO.getPageUnit());
		paginationInfo.setPageSize(deptJobVO.getPageSize());

		deptJobVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		deptJobVO.setLastIndex(paginationInfo.getLastRecordIndex());
		deptJobVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		if(deptJobVO.getSearchDeptId() == null || deptJobVO.getSearchDeptId().equals("")){
			deptJobVO.setSearchDeptId(user.getOrgnztId());
		}

		Map<String, Object> map = deptJobService.selectDeptJobList(deptJobVO);
		int totCnt = Integer.parseInt((String)map.get("resultCnt"));
		paginationInfo.setTotalRecordCount(totCnt);

		model.addAttribute("resultBxList", deptJobService.selectDeptJobBxListAll());
		//model.addAttribute("deptId", loginVO.getOrgnztId());
		model.addAttribute("resultList", map.get("resultList"));
		model.addAttribute("resultCnt", map.get("resultCnt"));
		model.addAttribute("paginationInfo", paginationInfo);

		return "egovframework/com/cop/smt/djm/EgovDeptJobList";
	}

	/**
	 * 부서업무 정보에 대한 목록을 조회한다.
	 * @param DeptJobVO
	 * @return  String
	 *
	 * @param deptJobVO
	 */
	@ResponseBody
	@IncludedInfo(name="부서업무정보", order = 401 ,gid = 40)
	@RequestMapping(value = "/cop/smt/djm/selectDeptJobListJson.do", produces = "application/json; charset=utf8")
	public String selectDeptJobListJson(@ModelAttribute("searchVO") DeptJobVO deptJobVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		//LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
		
		//로그인 객체 선언
		
		//deptJobVO.setPageUnit(propertyService.getInt("pageUnit"));
		//deptJobVO.setPageSize(propertyService.getInt("pageSize"));
		
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(deptJobVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(deptJobVO.getPageUnit());
		paginationInfo.setPageSize(deptJobVO.getPageSize());
		
		deptJobVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		deptJobVO.setLastIndex(paginationInfo.getLastRecordIndex());
		deptJobVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		if(deptJobVO.getSearchDeptId() == null || deptJobVO.getSearchDeptId().equals("")){
			deptJobVO.setSearchDeptId(user.getOrgnztId());
		}
		
		Map<String, Object> map = deptJobService.selectDeptJobList(deptJobVO);
		int totCnt = Integer.parseInt((String)map.get("resultCnt"));
		paginationInfo.setTotalRecordCount(totCnt);
		
		model.addAttribute("resultBxList", deptJobService.selectDeptJobBxListAll());
		//model.addAttribute("deptId", loginVO.getOrgnztId());
		model.addAttribute("resultList", map.get("resultList"));
		model.addAttribute("resultCnt", map.get("resultCnt"));
		model.addAttribute("paginationInfo", paginationInfo);
		
		return new Gson().toJson(map.get("resultList"));
	}

	/**
	 * 부서업무 정보의 등록화면으로 이동한다.
	 * @param DeptJob
	 * @return  String
	 *
	 * @param deptJob
	 */
	@RequestMapping("/cop/smt/djm/addDeptJob.do")
	public String addDeptJob(@ModelAttribute("deptJobVO") DeptJobVO deptJobVO, ModelMap model) throws Exception{
		
		String sLocationUrl = "egovframework/com/cop/smt/djm/EgovDeptJobRegist";

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

    	deptJobVO.setDeptId(deptJobVO.getSearchDeptId());
    	deptJobVO.setDeptNm(deptJobService.selectDept(deptJobVO.getSearchDeptId()));
    	deptJobVO.setDeptJobBxId(deptJobVO.getSearchDeptJobBxId());

    	return sLocationUrl;
	}

	/**
	 * 부서업무 정보의 수정화면으로 이동한다.
	 * @param DeptJob
	 * @return  String
	 *
	 * @param deptJob
	 */
	@RequestMapping("/cop/smt/djm/modifyDeptJob.do")
	public String modifyDeptJob(@ModelAttribute("deptJobVO") DeptJobVO deptJobVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		DeptJobVO resultVO = deptJobService.selectDeptJob(deptJobVO);
		resultVO.setSearchCnd(deptJobVO.getSearchCnd());
		resultVO.setSearchWrd(deptJobVO.getSearchWrd());
		resultVO.setSearchDeptId(deptJobVO.getSearchDeptId());
		resultVO.setSearchDeptJobBxId(deptJobVO.getSearchDeptJobBxId());
		resultVO.setPageIndex(deptJobVO.getPageIndex());
        model.addAttribute("deptJobVO", resultVO);
        model.addAttribute("deptJobChargerList", deptJobService.selectDeptJobChargerList(deptJobVO));

		return "egovframework/com/cop/smt/djm/EgovDeptJobUpdt";
	}

	/**
	 * 부서업무 정보를 조회한다.
	 * @param DeptJobVO
	 * @return  String
	 *
	 * @param deptJobVO
	 */
	@RequestMapping("/cop/smt/djm/selectDeptJob.do")
	public String selectDeptJob(@ModelAttribute("deptJobVO") DeptJobVO deptJobVO, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		DeptJob deptJob = deptJobService.selectDeptJob(deptJobVO);
		model.addAttribute("deptJob", deptJob);
		model.addAttribute("deptJobChargerList", deptJobService.selectDeptJobChargerList(deptJobVO));
		DeptJobBkmk deptJobBkmk = new DeptJobBkmk();
		deptJobBkmk.setDeptJobId(deptJobVO.getDeptJobId());
		model.addAttribute("deptJobBkmK", deptJobService.selectDeptJobBkmk(deptJobBkmk));

		/*
    	 * 공통코드
    	 * 우선순위 조회
    	 */
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
    	voComCode.setCodeId("COM059");
    	List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
    	model.addAttribute("priort", listComCode);

		return "egovframework/com/cop/smt/djm/EgovDeptJobDetail";
	}


	/**
	 * 부서업무 정보를 수정한다.
	 * @param DeptJob
	 * @return  String
	 *
	 * @param deptJob
	 */
	@RequestMapping("/cop/smt/djm/updateDeptJob.do")
	public String updateDeptJob(final MultipartHttpServletRequest multiRequest, @RequestParam Map<String, Object> commandMap, @ModelAttribute("deptJobVO") DeptJobVO deptJobVO, BindingResult bindingResult, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		beanValidator.validate(deptJobVO, bindingResult);
		if (bindingResult.hasErrors()) {
			DeptJob deptJob = deptJobService.selectDeptJob(deptJobVO);
		    model.addAttribute("deptJob", deptJob);
		    return "egovframework/com/cop/smt/djm/EgovDeptJobUpdt";
		}

		if (isAuthenticated) {
			/* *****************************************************************
        	// 첨부파일 관련 ID 생성 start....
			****************************************************************** */
    		String _atchFileId = deptJobVO.getAtchFileId();


    		final Map<String, MultipartFile> files = multiRequest.getFileMap();

    		if(!files.isEmpty()){
    			String atchFileAt = commandMap.get("atchFileAt") == null ? "" : (String)commandMap.get("atchFileAt");
    			if("N".equals(atchFileAt)){
    				List<FileVO> _result = fileUtil.parseFileInf(files, "DSCH_", 0, _atchFileId, "", "bsupport");
    				_atchFileId = fileMngService.insertFileInfs(_result);

    				// 첨부파일 ID 셋팅
    				deptJobVO.setAtchFileId(_atchFileId);    	// 첨부파일 ID

    			}else{
    				FileVO fvo = new FileVO();
    				fvo.setAtchFileId(_atchFileId);
    				int _cnt = fileMngService.getMaxFileSN(fvo);
    				List<FileVO> _result = fileUtil.parseFileInf(files, "DSCH_", _cnt, _atchFileId, "", "bsupport");
    				fileMngService.updateFileInfs(_result);
    			}
    		}

			deptJobVO.setLastUpdusrId(user.getUniqId());
			deptJobService.updateDeptJob(deptJobVO);
		}

		return "forward:/cop/smt/djm/selectDeptJobList.do";
	}

	/**
	 * 부서업무 정보를 등록한다.
	 * @param DeptJob
	 * @return  String
	 *
	 * @param deptJob
	 */
	@RequestMapping("/cop/smt/djm/insertDeptJob.do")
	public String insertDeptJob(final MultipartHttpServletRequest multiRequest, @ModelAttribute("deptJobVO") DeptJobVO deptJobVO, BindingResult bindingResult, ModelMap model) throws Exception{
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
		LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();

		String sLocationUrl = "egovframework/com/cop/smt/djm/EgovDeptJobRegist";

		//서버  validate 체크
        beanValidator.validate(deptJobVO, bindingResult);
		if(bindingResult.hasErrors()){
			return sLocationUrl;
		}

		// 첨부파일 관련 첨부파일ID 생성
		List<FileVO> _result = null;
		String _atchFileId = "";

		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if(!files.isEmpty()){
		 _result = fileUtil.parseFileInf(files, "DSCH_", 0, "", "", "bsupport");
		 _atchFileId = fileMngService.insertFileInfs(_result);  //파일이 생성되고나면 생성된 첨부파일 ID를 리턴한다.
		}

    	// 리턴받은 첨부파일ID를 셋팅한다..
		deptJobVO.setAtchFileId(_atchFileId);			// 첨부파일 ID

		//아이디 설정
		deptJobVO.setFrstRegisterId((String)loginVO.getUniqId());
		deptJobVO.setLastUpdusrId((String)loginVO.getUniqId());

		deptJobService.insertDeptJob(deptJobVO);
    	sLocationUrl = "redirect:/cop/smt/djm/selectDeptJobList.do?searchDeptId=" + deptJobVO.getSearchDeptId();

        return sLocationUrl;
	}

	/**
	 * 부서업무 정보를 삭제한다.
	 * @param DeptJob
	 * @return  String
	 *
	 * @param deptJob
	 */
	@RequestMapping("/cop/smt/djm/deleteDeptJob.do")
	public String deleteDeptJob(@ModelAttribute("deptJobVO") DeptJob deptJob, ModelMap model) throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
    	// 첨부파일 삭제를 위한 ID 생성 start....
		String _atchFileId = deptJob.getAtchFileId();

		// 첨부파일을 삭제하기 위한  Vo
    	FileVO fvo = new FileVO();
    	fvo.setAtchFileId(_atchFileId);

    	fileMngService.deleteAllFileInf(fvo);
    	// 첨부파일 삭제 End.............

    	deptJobService.deleteDeptJob(deptJob);
		return "forward:/cop/smt/djm/selectDeptJobList.do";
	}

	/**
	 * 담당자 선택 팝업 화면
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/cop/smt/djm/selectChargerPopup.do")
	public String selectChargerPopup(Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		return "egovframework/com/cop/smt/djm/EgovChargerPopup";
	}
	
	/**
	 * 비밀번호 입력 팝업 화면
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/cop/smt/djm/selectScrtPwPopup.do")
	public String selectScrtPwPopup(@ModelAttribute("deptJobVO") DeptJobVO deptJobVO, Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		return "egovframework/com/cop/smt/djm/EgovScrtPwPopup";
	}

	/**
	 * 비밀번호 조회
	 * 
	 * @param deptJob
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/cop/smt/djm/selectScrtPw.do")
	public ModelAndView selectScrtPw(@ModelAttribute("deptJobVO") DeptJobVO deptJobVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("result", deptJobService.selectScrtPw(deptJobVO));
		return mav;
	}

	/**
	 * 즐겨찾기 등록
	 * 
	 * @param deptJobBkmk
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/cop/smt/djm/insertDeptJobBkmk.do")
	public ModelAndView insertDeptJobBkmk(@ModelAttribute("deptJobBkmk") DeptJobBkmk deptJobBkmk) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		deptJobService.insertDeptJobBkmk(deptJobBkmk);
		return mav;
	}

	/**
	 * 즐겨찾기 삭제
	 * 
	 * @param deptJobBkmk
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/cop/smt/djm/deleteDeptJobBkmk.do")
	public ModelAndView deleteDeptJobBkmk(@ModelAttribute("deptJobBkmk") DeptJobBkmk deptJobBkmk) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		deptJobService.deleteDeptJobBkmk(deptJobBkmk);
		return mav;
	}

	/**
	 * 요청업무 개 수 조회
	 * 
	 * @param deptVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/cop/smt/djm/selectDeptJobCount.do")
	public ModelAndView selectDeptJobCount(@ModelAttribute("deptJobVO") DeptJobVO deptJobVO) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		Map<String, Object> map = deptJobService.selectDeptJobList(deptJobVO);
		int totCnt = Integer.parseInt((String) map.get("resultCnt"));
		mav.addObject("totCnt", totCnt);
		return mav;
	}
}