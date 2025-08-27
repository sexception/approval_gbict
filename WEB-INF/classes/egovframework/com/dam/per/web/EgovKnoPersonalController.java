package egovframework.com.dam.per.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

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
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.annotation.IncludedInfo;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cop.bbs.service.EgovBBSCommentService;
import egovframework.com.cop.bbs.service.EgovBBSManageService;
import egovframework.com.cop.bbs.service.MileageVO;
import egovframework.com.dam.map.mat.service.EgovMapMaterialService;
import egovframework.com.dam.map.mat.service.MapMaterial;
import egovframework.com.dam.map.mat.service.MapMaterialVO;
import egovframework.com.dam.map.tea.service.EgovMapTeamService;
import egovframework.com.dam.map.tea.service.MapTeamVO;
import egovframework.com.dam.per.service.EgovKnoPersonalService;
import egovframework.com.dam.per.service.KnoPersonal;
import egovframework.com.dam.per.service.KnoPersonalVO;
import egovframework.com.dam.per.service.KnoRepleVO;
import egovframework.com.dam.per.service.KnoSttemntVO;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.org.dept.service.DeptService;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 개요
 * - 개인지식정보에 대한 controller 클래스를 정의한다.
 *
 * 상세내용
 * - 개인지식정보에 대한 등록, 수정, 삭제, 조회 기능을 제공한다.
 * - 개인지식정보의 조회기능은 목록조회, 상세조회로 구분된다.
 * @author 박종선
 * @version 1.0
 * @created 12-8-2010 오후 3:44:40
 *  <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------        --------    ---------------------------
 *   2010.8.12  박종선          최초 생성
 *   2011.8.26	정진오			IncludedInfo annotation 추가
 *
 * </pre>
 */

@Controller
public class EgovKnoPersonalController {

	private static final Logger LOGGER = LoggerFactory.getLogger(EgovKnoPersonalController.class);

	@Resource(name = "KnoPersonalService")
	public EgovKnoPersonalService knoPersonalService;

	@Resource(name = "MapTeamService")
	private EgovMapTeamService mapTeamService;

	@Resource(name = "MapMaterialService")
	public EgovMapMaterialService mapMaterialService;

	@Resource(name = "deptService")
	private DeptService deptService;

	// 첨부파일 관련
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;
	
	@Resource(name = "EgovBBSManageService")
	private EgovBBSManageService bbsMngService;

    /** EgovPropertyService */
    @Resource(name = "propertiesService")
    protected EgovPropertyService propertiesService;

	@Autowired
	private DefaultBeanValidator beanValidator;
	
	@Autowired(required=false)
    protected EgovBBSCommentService bbsCommentService;

	/** EgovMessageSource */
    @Resource(name="egovMessageSource")
    EgovMessageSource egovMessageSource;

	/**
	 * 등록된 개인지식 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 리턴 Url
	 *
	 * @param KnoPersonalVO
	 */
    @IncludedInfo(name="개인지식관리", listUrl="/dam/per/EgovComDamPersonalList.do", order = 1250,gid = 80)
	@RequestMapping(value="/dam/per/EgovComDamPersonalList.do")
	public String selectKnoPersonalList(
			@ModelAttribute("searchVO") KnoPersonalVO searchVO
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

        
        //코드 리스트 select
        MapMaterialVO searchMatVO = new MapMaterialVO();
        searchMatVO.setFirstIndex(0);
        List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
        model.addAttribute("codeResultList", MapMaterialList);
        
        
		// EgovPropertyService.mapMaterial
        searchVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		searchVO.setFrstRegisterId(user.getUniqId());
		
		int totCnt = knoPersonalService.selectKnoPersonalTotCnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
        List<?> KnoPersonalList = knoPersonalService.selectKnoPersonalList(searchVO);
        model.addAttribute("resultList", KnoPersonalList);

		return "egovframework/com/dam/per/EgovComDamPersonalList";
	}

	/**
	 * 등록된 개인지식 정보를 조회 한다. (json)
	 * @param KnoPersonalVO - 개인지식 VO
	 * @return String - 리턴 Url
	 *
	 * @param KnoPersonalVO
	 */
    @ResponseBody
    @IncludedInfo(name="개인지식관리", listUrl="/dam/per/EgovComDamPersonalListJson.do", order = 1250,gid = 80)
    @RequestMapping(value="/dam/per/EgovComDamPersonalListJson.do", produces = "application/json; charset=utf8")
    public String selectKnoPersonalListJson(
    		@ModelAttribute("searchVO") KnoPersonalVO searchVO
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
    	
    	
    	//코드 리스트 select
    	MapMaterialVO searchMatVO = new MapMaterialVO();
    	searchMatVO.setFirstIndex(0);
    	List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
    	model.addAttribute("codeResultList", MapMaterialList);
    	
    	
    	// EgovPropertyService.mapMaterial
    	searchVO.setPageSize(propertiesService.getInt("pageSize"));
    	
    	/** paging */
    	PaginationInfo paginationInfo = new PaginationInfo();
    	paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
    	paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
    	paginationInfo.setPageSize(searchVO.getPageSize());
    	
    	searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
    	searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
    	searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
    	
    	searchVO.setFrstRegisterId(user.getUniqId());
    	
    	int totCnt = knoPersonalService.selectKnoPersonalTotCnt(searchVO);
    	paginationInfo.setTotalRecordCount(totCnt);
    	model.addAttribute("paginationInfo", paginationInfo);
    	
    	List<?> KnoPersonalList = knoPersonalService.selectKnoPersonalList(searchVO);
    	model.addAttribute("resultList", KnoPersonalList);
    	
    	return new Gson().toJson(KnoPersonalList);
    }

	/**
	 * 개인지식정보 상세 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식정보 VO
	 * @return String - 리턴 Url
	 *
	 * @param KnoPersonalVO
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonal.do")
	public String selectKnoPersonal(@ModelAttribute("loginVO") LoginVO loginVO
			, KnoPersonal knoPersonal
			, ModelMap model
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
		
        model.addAttribute("loginId", user.getId());
        model.addAttribute("userLoginId", user.getUniqId());
        
		KnoPersonal vo = knoPersonalService.selectKnoPersonal(knoPersonal);
		vo.setKnoListKind(knoPersonal.getKnoListKind());
		//코드 리스트 select
        MapMaterialVO searchMatVO = new MapMaterialVO();
        searchMatVO.setFirstIndex(0);
        List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
        model.addAttribute("codeResultList", MapMaterialList);
		model.addAttribute("result", vo);
		
		//리플 리스트 select
		List<?> selectKnoPersonalReple = knoPersonalService.selectKnoPersonalReple(knoPersonal);
		model.addAttribute("repleResult", selectKnoPersonalReple);
		
		//즐겨찾기 상태 체크
		knoPersonal.setFrstRegisterId(user.getUniqId());
		KnoPersonal knoPersonalBkmk = knoPersonalService.knoPersonalBkmk(knoPersonal);
		model.addAttribute("knoPersonalBkmk", knoPersonalBkmk);
//		model.addAttribute("knoPersonalBkmk", knoPersonalService.knoPersonalBkmk());
		return "egovframework/com/dam/per/EgovComDamPersonalDetail";
	}

	/**
	 * 개인지식 정보를 등록폼.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Url
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonalRegistView.do")
	public String insertKnoPersonalView(@ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, @ModelAttribute("mapMaterial") MapMaterial mapMaterial
			, BindingResult bindingResult
			, @RequestParam Map<?, ?> commandMap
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
		
		String sCmd = commandMap.get("cmd") == null ? "" : (String)commandMap.get("cmd");

		if (knoPersonal.getKnoId() == null
			||knoPersonal.getKnoId().equals("")
			||sCmd.equals("")) {

			MapTeamVO searchVO;
			searchVO = new MapTeamVO();
			searchVO.setRecordCountPerPage(999999);
			searchVO.setFirstIndex(0);
			searchVO.setSearchCondition("MaterialList");
            List<?> MapTeamList = mapTeamService.selectMapTeamList(searchVO);
            model.addAttribute("mapTeamList", MapTeamList);

            MapMaterialVO searchMatVO;
            searchMatVO = new MapMaterialVO();
            searchMatVO.setRecordCountPerPage(999999);
            searchMatVO.setFirstIndex(0);
            searchMatVO.setSearchCondition("orgnztId");
            searchMatVO.setSearchKeyword(mapMaterial.getOrgnztId());

            //if (mapMaterial.getOrgnztId().equals("")) {
            //	EgovMap emp = (EgovMap)MapTeamList.get(0);
            //	mapMaterial.setOrgnztId(emp.get("orgnztId").toString());
            //}
            
            if(knoPersonal.getKnoListKind()==4){
            	KnoPersonal vo = knoPersonalService.selectKnoPersonal(knoPersonal);
            	vo.setKnoListKind(4);
            	model.addAttribute("result", vo);
            }
            else{
            	model.addAttribute("result", knoPersonal);
            }
            
            List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
            model.addAttribute("mapMaterialList", MapMaterialList);

            model.addAttribute("deptList", deptService.selectListAll());

			return "egovframework/com/dam/per/EgovComDamPersonalRegist";

		} else if (sCmd.equals("Regist")) {

			beanValidator.validate(knoPersonal, bindingResult);
			if (bindingResult.hasErrors()){

				MapTeamVO searchVO;
				searchVO = new MapTeamVO();
				searchVO.setRecordCountPerPage(999999);
				searchVO.setFirstIndex(0);
	            List<?> MapTeamList = mapTeamService.selectMapTeamList(searchVO);
	            model.addAttribute("mapTeamList", MapTeamList);

	            MapMaterialVO searchMatVO;
	            searchMatVO = new MapMaterialVO();
	            searchMatVO.setRecordCountPerPage(999999);
	            searchMatVO.setFirstIndex(0);
	            searchMatVO.setSearchCondition("orgnztId");

	            if (mapMaterial.getOrgnztId().equals("")) {
	            	EgovMap emp = (EgovMap)MapTeamList.get(0);
	            	mapMaterial.setOrgnztId(emp.get("orgnztId").toString());
	            }
	            searchMatVO.setSearchKeyword(mapMaterial.getOrgnztId());

	            List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
	            model.addAttribute("mapMaterialList", MapMaterialList);

	            model.addAttribute("deptList", deptService.selectListAll());

				return "egovframework/com/dam/per/EgovComDamPersonalRegist";
			}

			knoPersonalService.insertKnoPersonal(knoPersonal);
			return "forward:/dam/per/EgovComDamPersonalList.do";
		} else {
			return "forward:/dam/per/EgovComDamPersonalList.do";
		}

	}

	/**
	 * 개인지식 정보를 신규로 등록한다.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Url
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonalRegist.do")
	public String insertKnoPersonal(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, @RequestParam Map<?, ?> commandMap
			, BindingResult bindingResult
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
		
		
		String sLocationUrl = "egovframework/com/dam/per/EgovComDamPersonalRegist";

		String sCmd = commandMap.get("cmd") == null ? "" : (String)commandMap.get("cmd");
		LOGGER.info("cmd => {}", sCmd);
		System.out.println(sCmd+"ffffffffff");
		if(sCmd.equals("Regist")){
//		//서버  validate 체크
//		beanValidator.validate(knoPersonal, bindingResult);
//		if (bindingResult.hasErrors()){
//			return sLocationUrl;
//		}
		
    	// 첨부파일 관련 첨부파일ID 생성
		List<FileVO> _result = null;
		String _atchFileId = "";

		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if(!files.isEmpty()){
		 _result = fileUtil.parseFileInf(files, "DSCH_", 0, "", "", "kno");
		 _atchFileId = fileService.insertFileInfs(_result);  //파일이 생성되고나면 생성된 첨부파일 ID를 리턴한다.
		}
		//로그인 아이디 입력
		knoPersonal.setEmplyrId(user.getId());
    	// 리턴받은 첨부파일ID를 셋팅한다..
		knoPersonal.setAtchFileId(_atchFileId);					// 첨부파일 ID
		//지식신고유무확인
		knoPersonal.setKnoSttemntAt("N");
		//지식삭제유무확인
		knoPersonal.setKnoDeleteAt("N");
		//아이디 설정
		knoPersonal.setFrstRegisterId(user.getUniqId());
		knoPersonal.setLastUpdusrId(user.getUniqId());
		//임시저장유무확인
		String tmprRegistAt = (String)commandMap.get("tmprRegistAt");
		knoPersonal.setTmprRegistAt(tmprRegistAt);
		
		knoPersonalService.insertKnoPersonal(knoPersonal);
		
		//글 등록시 마일리지 저장
		MileageVO tempVO = new MileageVO();
		tempVO.setBbsCode("4"); //지식정보관리
		MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());
		if (mileageVO != null) {
			mileageVO.setEsntlId(user.getUniqId());
			int userMileage = bbsMngService.selectUserMileage(mileageVO);	
			mileageVO.setMileage(userMileage+mileageVO.getMgBbsWrite().intValue());	
			bbsMngService.updateUserMileage(mileageVO);
		}
		
		return "redirect:/dam/per/EgovComDamPersonalList.do";
        }
        return sLocationUrl;
	}

	/**
	 * 기 등록 된 개인지식 정보를 수정폼.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Ur
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonalModifyView.do")
	public String updateKnoPersonalView(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, BindingResult bindingResult
			, @RequestParam Map<?, ?> commandMap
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

//		String sCmd = commandMap.get("cmd") == null ? "": (String)commandMap.get("cmd");
//		if (sCmd.equals("")) {
			
			//코드 리스트 select
	        MapMaterialVO searchMatVO = new MapMaterialVO();
	        searchMatVO.setFirstIndex(0);
	        List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
	        model.addAttribute("codeResultList", MapMaterialList);

	        model.addAttribute("deptList", deptService.selectListAll());

			KnoPersonal vo = knoPersonalService.selectKnoPersonal(knoPersonal);
			model.addAttribute("result", vo);
//		}
		return "egovframework/com/dam/per/EgovComDamPersonalModify";
	}

	/**
	 * 기 등록 된 개인지식 정보를 수정 한다.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Ur
	 *
	 * @param KnoNm
	 */
	@SuppressWarnings("unused")
	@RequestMapping(value="/dam/per/EgovComDamPersonalModify.do")
	public String updateKnoPersonal(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute("searchVO") KnoPersonal searchVO
			, @RequestParam Map<?, ?> commandMap
			, @ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, BindingResult bindingResult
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


		String sLocationUrl = "egovframework/com/dam/per/EgovComDamPersonalModify";

		String sCmd = commandMap.get("cmd") == null ? "" : (String)commandMap.get("cmd");
		LOGGER.info("cmd => {}", sCmd);

		if (sCmd.equals("Modify")) {
//			beanValidator.validate(knoPersonal, bindingResult);
//			if (bindingResult.hasErrors()){
//				KnoPersonal vo = knoPersonalService.selectKnoPersonal(knoPersonal);
//				//model.addAttribute("knoPersonal", vo);
//				return sLocationUrl;
//			}

    		/* *****************************************************************
        	// 아이디 설정
			****************************************************************** */
			knoPersonal.setFrstRegisterId(user.getUniqId());
			knoPersonal.setLastUpdusrId(user.getUniqId());

    		/* *****************************************************************
        	// 첨부파일 관련 ID 생성 start....
			****************************************************************** */
    		String _atchFileId = knoPersonal.getAtchFileId();

    		final Map<String, MultipartFile> files = multiRequest.getFileMap();

    		if(!files.isEmpty()){
    			String atchFileAt = commandMap.get("atchFileAt") == null ? "" : (String)commandMap.get("atchFileAt");
    			if("N".equals(atchFileAt)){
    				List<FileVO> _result = fileUtil.parseFileInf(files, "DSCH_", 0, _atchFileId, "", "kno");
    				_atchFileId = fileService.insertFileInfs(_result);

    				// 첨부파일 ID 셋팅
    				knoPersonal.setAtchFileId(_atchFileId);    	// 첨부파일 ID

    			}else{
    				FileVO fvo = new FileVO();
    				fvo.setAtchFileId(_atchFileId);
    				int _cnt = fileService.getMaxFileSN(fvo);
    				List<FileVO> _result = fileUtil.parseFileInf(files, "DSCH_", _cnt, _atchFileId, "", "kno");
    				fileService.updateFileInfs(_result);
    			}
    		}
    		//임시저장유무확인
    		String tmprRegistAt = (String)commandMap.get("tmprRegistAt");
    		knoPersonal.setTmprRegistAt(tmprRegistAt);
    		//저장
			knoPersonalService.updateKnoPersonal(knoPersonal);
            sLocationUrl = "redirect:/dam/per/EgovComDamPersonal.do?knoId="+knoPersonal.getKnoId()+"&knoListKind="+knoPersonal.getKnoListKind();
		} else {
            //수정정보 불러오기
			knoPersonalService.selectKnoPersonal(knoPersonal);
            model.addAttribute("knoPersonal", knoPersonal);
		}
		return sLocationUrl;
	}

	/**
	 * 기 등록된 개인지식 정보를 삭제한다.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Url
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonalRemove.do")
	public String deleteKnoPersonal(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoRepleVO") KnoRepleVO knoRepleVO
			, @RequestParam(value="writerId",required=false) String writerId
			, KnoPersonal knoPersonal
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
		
		knoPersonal.setKnoDeleteAt("Y");
		knoPersonal.setLastUpdusrId(user.getUniqId());
		knoPersonalService.deleteKnoPersonal(knoPersonal);
		
		//지식정보관리 글 삭제시 마일리지 삭제
		MileageVO tempVO = new MileageVO();
		tempVO.setBbsCode("4");
		MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());
		if (mileageVO != null) {
			mileageVO.setEsntlId(writerId);
			int userMileage = bbsMngService.selectUserMileage(mileageVO);
			if(userMileage-mileageVO.getMgBbsWrite().intValue()<=0){
				mileageVO.setMileage(0);
			}else{
				mileageVO.setMileage(userMileage-mileageVO.getMgBbsWrite().intValue());
			}		
			bbsMngService.updateUserMileage(mileageVO);
			
			List<?> selectKnoPersonalReple = knoPersonalService.selectKnoPersonalReple(knoPersonal);
			for(int i=0;i<selectKnoPersonalReple.size();i++){
				KnoRepleVO tmp = (KnoRepleVO) selectKnoPersonalReple.get(i);
				mileageVO.setEsntlId(tmp.getFrstRegisterId());
				int userMileage2 = bbsMngService.selectUserMileage(mileageVO);
				if(userMileage2-mileageVO.getMgComment().intValue()<=0){
					mileageVO.setMileage(0);
				}else{
					mileageVO.setMileage(userMileage2-mileageVO.getMgComment().intValue());
				}
				bbsMngService.updateUserMileage(mileageVO);
			}
			List<?> selectKnoBkmkList = knoPersonalService.selectKnoBkmkList(knoPersonal);
			for(int i=0;i<selectKnoBkmkList.size();i++){
				EgovMap tmp2 = (EgovMap) selectKnoBkmkList.get(i);
				mileageVO.setEsntlId(tmp2.get("bkmkRegisterId").toString());
				int userMileage3 = bbsMngService.selectUserMileage(mileageVO);
				if(userMileage3-mileageVO.getMgFavorites().intValue()<=0){
					mileageVO.setMileage(0);
				}else{
					mileageVO.setMileage(userMileage3-mileageVO.getMgFavorites().intValue());
				}
				bbsMngService.updateUserMileage(mileageVO);
			}
		}
		//마일리자 삭제 끝
		
		knoRepleVO.setDeleteAt("Y");
		knoRepleVO.setLastUpdusrId(user.getUniqId());
		knoPersonalService.deleteKnoPersonalReple(knoRepleVO);
			if(knoPersonal.getKnoListKind() == 13 || knoPersonal.getKnoListKind() == 12 || knoPersonal.getKnoListKind() == 11){
				return "redirect:/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind="+knoPersonal.getKnoListKind();
			}
		return "redirect:/dam/per/EgovComDamPersonalList.do?knoListKind="+knoPersonal.getKnoListKind();
	}
	/**
	 * 기 등록된 개인지식 정보를 일괄 삭제/복구 한다.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Url
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonalListRemove.do")
	public String deleteKnoPersonalList(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoRepleVO") KnoRepleVO knoRepleVO
			, KnoPersonal knoPersonal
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

		if(knoPersonal.getKnoListKind()==13){
			knoPersonal.setKnoDeleteAt("Y");
		}
		else if(knoPersonal.getKnoListKind()==12){
			knoPersonal.setKnoDeleteAt("N");
		}
		knoPersonal.setLastUpdusrId(user.getUniqId());
		knoPersonalService.deleteKnoPersonalList(knoPersonal);
		
		return "redirect:/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind="+knoPersonal.getKnoListKind();
	}
	/**
	 * 기 등록된 개인지식 정보를 폐기한다.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Url
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonalListDsuse.do")
	public String DsuseKnoPersonal(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoRepleVO") KnoRepleVO knoRepleVO
			, KnoPersonal knoPersonal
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
		
		knoPersonal.setKnoDeleteAt("Y");
		knoPersonal.setLastUpdusrId(user.getUniqId());
		knoPersonalService.DsuseKnoPersonal(knoPersonal);
		
		return "redirect:/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind="+knoPersonal.getKnoListKind();
	}
	
	/**
	 * 개인지식 리플 등록
	 *
	 * @param knoRepleVO
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonalRepleRegist.do")
	public String registKnoPersonalReple(@ModelAttribute("loginVO") LoginVO loginVO
			, KnoRepleVO knoRepleVO
			, KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		knoRepleVO.setFrstRegisterId(user.getUniqId());
		knoRepleVO.setLastUpdusrId(user.getUniqId());
		
		//삭제유무
		knoRepleVO.setDeleteAt("N");
		knoPersonalService.registKnoPersonalReple(knoRepleVO);
		
		//댓글 등록시 마일리지 저장
		MileageVO tempVO = new MileageVO();
		tempVO.setBbsCode("4");
		MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
		mileageVO.setEsntlId(user.getUniqId());
		int userMileage = bbsMngService.selectUserMileage(mileageVO);
		mileageVO.setMileage(userMileage+mileageVO.getMgComment().intValue());
		bbsMngService.updateUserMileage(mileageVO);
		
		String sLocationUrl = "redirect:/dam/per/EgovComDamPersonal.do?knoId="+knoRepleVO.getKnoId()+"&knoListKind="+knoPersonal.getKnoListKind();
		return sLocationUrl;
	}
	/**
	 * 개인지식 리플 삭제
	 *
	 * @param knoRepleVO
	 */
	@RequestMapping(value="/dam/per/EgovComDamPersonalRepleDelete.do")
	public String deleteKnoPersonalReple(@ModelAttribute("loginVO") LoginVO loginVO
			, KnoRepleVO knoRepleVO
			, KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		knoRepleVO.setLastUpdusrId(user.getUniqId());
		
		//삭제유무
		knoRepleVO.setDeleteAt("Y");
		knoPersonalService.deleteKnoPersonalReple(knoRepleVO);
		//댓글 삭제시 마일리지 저장
		MileageVO tempVO = new MileageVO();
		tempVO.setBbsCode("4");
		MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
		mileageVO.setEsntlId(knoRepleVO.getFrstRegisterId());
		int userMileage = bbsMngService.selectUserMileage(mileageVO);
		if(userMileage-mileageVO.getMgComment().intValue()<=0){
			mileageVO.setMileage(0);
		}else{
			mileageVO.setMileage(userMileage-mileageVO.getMgComment().intValue());
		}
		bbsMngService.updateUserMileage(mileageVO);
		
		String sLocationUrl = "redirect:/dam/per/EgovComDamPersonal.do?knoId="+knoRepleVO.getKnoId()+"&knoListKind="+knoPersonal.getKnoListKind();
		return sLocationUrl;
	}
	/**
	 * 지식 즐겨찾기 추가
	 *
	 * @param KnoPersonal
	 */
	@RequestMapping(value="/dam/per/EgovComDamAddbmBkmk.do")
	public String registKnoAddBkmk(@ModelAttribute("loginVO") LoginVO loginVO
			, KnoRepleVO knoRepleVO
			, KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		knoPersonal.setUniqId(user.getUniqId());
		knoPersonalService.registKnoAddBkmk(knoPersonal);
		
		//즐겨찾기 마일리지 추가
		MileageVO tempVO = new MileageVO();
		tempVO.setBbsCode("4");
		MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
		mileageVO.setEsntlId(user.getUniqId());
		int userMileage = bbsMngService.selectUserMileage(mileageVO);
		mileageVO.setMileage(userMileage+mileageVO.getMgFavorites().intValue());
		bbsMngService.updateUserMileage(mileageVO);
		String sLocationUrl = "redirect:/dam/per/EgovComDamPersonal.do?knoId="+knoPersonal.getKnoId()+"&knoListKind="+knoPersonal.getKnoListKind();
		return sLocationUrl;
	}
	/**
	 * 지식 즐겨찾기 삭제
	 *
	 * @param KnoPersonal
	 */
	@RequestMapping(value="/dam/per/EgovComDamRemoveBkmk.do")
	public String deleteKnoBkmk(@ModelAttribute("loginVO") LoginVO loginVO
			, KnoRepleVO knoRepleVO
			, KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		knoPersonal.setUniqId(user.getUniqId());
		knoPersonalService.deleteKnoBkmk(knoPersonal);
		//즐겨찾기 마일리지 삭제
		MileageVO tempVO = new MileageVO();
		tempVO.setBbsCode("4");
		MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
		mileageVO.setEsntlId(user.getUniqId());
		int userMileage = bbsMngService.selectUserMileage(mileageVO);
		if(userMileage-mileageVO.getMgFavorites().intValue()<=0){
			mileageVO.setMileage(0);
		}else{
			mileageVO.setMileage(userMileage-mileageVO.getMgFavorites().intValue());
		}
		
		bbsMngService.updateUserMileage(mileageVO);
		String sLocationUrl = "redirect:/dam/per/EgovComDamPersonal.do?knoId="+knoPersonal.getKnoId()+"&knoListKind="+knoPersonal.getKnoListKind();
		return sLocationUrl;
	}
	/**
	 * 지식 추천 업데이트
	 *
	 * @param KnoPersonal
	 */
	@RequestMapping(value="/dam/per/EgovComDamRecommendBkmk.do")
	public String recommendBkmk(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoPersonal")KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		//추천수
		knoPersonalService.updateKnoPersonalRecommend(knoPersonal);
		
		//추천 마일리지 등록
		MileageVO tempVO = new MileageVO();
		tempVO.setBbsCode("4");
		MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
		mileageVO.setEsntlId(user.getUniqId());
		int userMileage = bbsMngService.selectUserMileage(mileageVO);		
		mileageVO.setMileage(userMileage+mileageVO.getMgRecommend().intValue());
		bbsMngService.updateUserMileage(mileageVO);
		String sLocationUrl = "redirect:/dam/per/EgovComDamPersonal.do?knoId="+knoPersonal.getKnoId()+"&knoListKind="+knoPersonal.getKnoListKind();
		return sLocationUrl;
	}
	/**
	 * 지식 신고 화면 팝업
	 *
	 * @param KnoPersonal
	 */
	@RequestMapping(value="/dam/per/EgovComDamSttemntRegistView.do")
	public String knoSttemntRegistView(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoPersonal")KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		model.addAttribute("knoId", knoPersonal.getKnoId());
		return "egovframework/com/dam/per/EgovComDamSttemntRegist";
	}
	/**
	 * 지식 신고 신규등록
	 *
	 * @param KnoPersonal
	 */
	@RequestMapping(value="/dam/per/EgovComDamSttemntRegist.do")
	public String knoSttemntRegist(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoPersonal")KnoPersonal knoPersonal
			, KnoSttemntVO knoSttemntVO
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
			
			knoSttemntVO.setFrstRegisterId(user.getUniqId());
			//지식 신고 등록
			knoPersonalService.knoSttemntRegist(knoSttemntVO);
			//지식 신고 유무 업데이트
			knoPersonal.setKnoSttemntAt("Y");
			knoPersonalService.knoSttemntAtUpdate(knoPersonal);
		String sLocationUrl = "redirect:/dam/per/EgovComDamPersonal.do?knoId="+knoPersonal.getKnoId();
		return sLocationUrl;
	}
	/**
	 *
	 * 지식 Q&A  정보 조회
	 * @param 
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoQnAList.do")
	public String selectKnoQnAList(			
			@ModelAttribute("searchVO") KnoPersonalVO searchVO
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		searchVO.setUniqId(user.getUniqId());
		
		
		// EgovPropertyService.mapMaterial
        searchVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		searchVO.setFrstRegisterId(user.getUniqId());
		
		int totCnt = knoPersonalService.selectKnoQnATotCnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		List<?> selectKnoQnAList = knoPersonalService.selectKnoQnAList(searchVO);
		model.addAttribute("resultList", selectKnoQnAList);
		
		//코드 리스트 select
        MapMaterialVO searchMatVO = new MapMaterialVO();
        searchMatVO.setFirstIndex(0);
        List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
        model.addAttribute("codeResultList", MapMaterialList);
		
		return "egovframework/com/dam/per/EgovComDamKnoQnAList";
	}
	/**
	 *
	 * 지식 요청 등록폼
	 * @param 
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoQnARegistView.do")
	public String insertKnoQnAView(			
			@ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, @ModelAttribute("mapMaterial") MapMaterial mapMaterial
			, BindingResult bindingResult
			, @RequestParam Map<?, ?> commandMap
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
			
		MapMaterialVO searchMatVO;
		searchMatVO = new MapMaterialVO();
		searchMatVO.setRecordCountPerPage(999999);
		searchMatVO.setFirstIndex(0);
		searchMatVO.setSearchCondition("orgnztId");
		searchMatVO.setSearchKeyword(mapMaterial.getOrgnztId());

		List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
		model.addAttribute("mapMaterialList", MapMaterialList);

		return "egovframework/com/dam/per/EgovComDamKnoQnARegist";
	}
	/**
	 * 지식 QnA 정보를 신규로 등록한다.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Url
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoQnARegist.do")
	public String insertKnoQnA(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, @RequestParam Map<?, ?> commandMap
			, BindingResult bindingResult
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
		
		String sLocationUrl = "egovframework/com/dam/per/EgovComDamKnoQnARegist";

		String sCmd = commandMap.get("cmd") == null ? "" : (String)commandMap.get("cmd");
		LOGGER.info("cmd => {}", sCmd);

		if(sCmd.equals("Regist")){
			//서버  validate 체크
			//서버  validate 체크
	//		beanValidator.validate(knoPersonal, bindingResult);
	//		if (bindingResult.hasErrors()){
	//			return sLocationUrl;
	//		}
			// 첨부파일 관련 첨부파일ID 생성
			List<FileVO> _result = null;
			String _atchFileId = "";
			
			final Map<String, MultipartFile> files = multiRequest.getFileMap();
			
			if(!files.isEmpty()){
				_result = fileUtil.parseFileInf(files, "DSCH_", 0, "", "", "kno");
				_atchFileId = fileService.insertFileInfs(_result);  //파일이 생성되고나면 생성된 첨부파일 ID를 리턴한다.
			}
			//로그인 아이디 입력
			knoPersonal.setEmplyrId(user.getId());
			// 리턴받은 첨부파일ID를 셋팅한다..
			knoPersonal.setAtchFileId(_atchFileId);					// 첨부파일 ID
			//지식삭제유무확인
			knoPersonal.setKnoDeleteAt("N");
			//아이디 설정
			knoPersonal.setFrstRegisterId(user.getUniqId());
			knoPersonal.setLastUpdusrId(user.getUniqId());
			
			//질문등록
			if (knoPersonal.getKnoListKind() == 5){
				
				knoPersonalService.insertKnoQnA(knoPersonal);
				sLocationUrl = "redirect:/dam/per/EgovComDamKnoQnAList.do?knoListKind=7";
				//마일리지 등록
				MileageVO tempVO = new MileageVO();
				tempVO.setBbsCode("5");
				MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
				mileageVO.setEsntlId(user.getUniqId());
				int userMileage = bbsMngService.selectUserMileage(mileageVO);
				mileageVO.setMileage(userMileage+mileageVO.getMgBbsWrite().intValue());
				bbsMngService.updateUserMileage(mileageVO);
			}
			//답변등록
			if (knoPersonal.getKnoListKind() == 6){
				knoPersonal.setKnoAnswerDp(1);
				knoPersonal.setKnoParntsId(knoPersonal.getKnoId());
				knoPersonalService.insertKnoQnA(knoPersonal);
				//마일리지 등록
				MileageVO tempVO = new MileageVO();
				tempVO.setBbsCode("5");
				MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());	
				mileageVO.setEsntlId(user.getUniqId());
				int userMileage = bbsMngService.selectUserMileage(mileageVO);
				mileageVO.setMileage(userMileage+mileageVO.getMgComment().intValue());
				bbsMngService.updateUserMileage(mileageVO);
				sLocationUrl = "redirect:/dam/per/EgovComDamKnoAnswerRegistView.do?knoId="+knoPersonal.getKnoId()+"&closeYn=Y";
			}
		}
		return sLocationUrl;
	}
	/**
	 * 지식 QnA  상세 정보를 조회 한다.
	 * @param KnoPersonalVO - 개인지식정보 VO
	 * @return String - 리턴 Url
	 *
	 * @param KnoPersonalVO
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoQnA.do")
	public String selectKnoQnA(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("searchVO") KnoPersonalVO searchVO
			, KnoPersonal knoPersonal
			, ModelMap model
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
        model.addAttribute("loginId", user.getId());
		searchVO.setUniqId(user.getUniqId());
		searchVO.setKnoListKind(8);
		searchVO.setPagingAt("N");
		List<?> selectKnoQnAList = knoPersonalService.selectKnoQnAList(searchVO);
		model.addAttribute("resultList", selectKnoQnAList);
		
        model.addAttribute("userLoginId", user.getUniqId());
		KnoPersonal vo = knoPersonalService.selectKnoQnA(knoPersonal);
		//코드 리스트 select
        MapMaterialVO searchMatVO = new MapMaterialVO();
        searchMatVO.setFirstIndex(0);
        List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
        model.addAttribute("codeResultList", MapMaterialList);
		model.addAttribute("result", vo);
		return "egovframework/com/dam/per/EgovComDamKnoQnADetail";
	}
	/**
	 * 지식Q&A 답변 등록 화면 팝업
	 *
	 * @param KnoPersonal
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoAnswerRegistView.do")
	public String knoAnswerRegistView(@ModelAttribute("knoPersonal")KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		model.addAttribute("knoId", knoPersonal.getKnoId());
		return "egovframework/com/dam/per/EgovComDamKnoAnswerRegist";
	}
	/**
	 * 지식Q&A 답변 수정 화면 팝업
	 *
	 * @param KnoPersonal
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoAnswerModifyView.do")
	public String knoAnswerModifyView(@ModelAttribute("knoPersonal")KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		KnoPersonal vo = knoPersonalService.selectKnoQnA(knoPersonal);
		model.addAttribute("result", vo);
		return "egovframework/com/dam/per/EgovComDamKnoAnswerModify";
	}
	/**
	 * 기 등록 된 지식Q&A 정보를 수정폼.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Ur
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoQnAModifyView.do")
	public String updateKnoQnAView(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, BindingResult bindingResult
			, @RequestParam Map<?, ?> commandMap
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
			
		model.addAttribute("knoListKind", knoPersonal.getKnoListKind());
        model.addAttribute("userLoginId", user.getUniqId());
		//코드 리스트 select
        MapMaterialVO searchMatVO = new MapMaterialVO();
        searchMatVO.setFirstIndex(0);
        List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
        model.addAttribute("codeResultList", MapMaterialList);
        
        KnoPersonal vo = knoPersonalService.selectKnoQnA(knoPersonal);
		model.addAttribute("result", vo);
		return "egovframework/com/dam/per/EgovComDamKnoQnAModify";
	}
	/**
	 * 기 등록 된 지식Q&A 정보를 수정 한다.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Ur
	 *
	 * @param KnoNm
	 */
	@SuppressWarnings("unused")
	@RequestMapping(value="/dam/per/EgovComDamKnoQnAModify.do")
	public String updateKnoQnA(
			final MultipartHttpServletRequest multiRequest
			, @ModelAttribute("searchVO") KnoPersonal searchVO
			, @RequestParam Map<?, ?> commandMap
			, @ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, BindingResult bindingResult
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


		String sLocationUrl = "/dam/per/EgovComDamKnoQnA.do?knoId="+knoPersonal.getKnoId();

		String sCmd = commandMap.get("cmd") == null ? "" : (String)commandMap.get("cmd");
		LOGGER.info("cmd => {}", sCmd);

		if (sCmd.equals("Modify")) {
//			beanValidator.validate(knoPersonal, bindingResult);
//			if (bindingResult.hasErrors()){
//				KnoPersonal vo = knoPersonalService.selectKnoPersonal(knoPersonal);
//				//model.addAttribute("knoPersonal", vo);
//				return sLocationUrl;
//			}

    		/* *****************************************************************
        	// 아이디 설정
			****************************************************************** */
			knoPersonal.setFrstRegisterId(user.getUniqId());
			knoPersonal.setLastUpdusrId(user.getUniqId());

    		/* *****************************************************************
        	// 첨부파일 관련 ID 생성 start....
			****************************************************************** */
    		String _atchFileId = knoPersonal.getAtchFileId();

    		final Map<String, MultipartFile> files = multiRequest.getFileMap();

    		if(!files.isEmpty()){
    			String atchFileAt = commandMap.get("atchFileAt") == null ? "" : (String)commandMap.get("atchFileAt");
    			if("N".equals(atchFileAt)){
    				List<FileVO> _result = fileUtil.parseFileInf(files, "DSCH_", 0, _atchFileId, "", "kno");
    				_atchFileId = fileService.insertFileInfs(_result);

    				// 첨부파일 ID 셋팅
    				knoPersonal.setAtchFileId(_atchFileId);    	// 첨부파일 ID

    			}else{
    				FileVO fvo = new FileVO();
    				fvo.setAtchFileId(_atchFileId);
    				int _cnt = fileService.getMaxFileSN(fvo);
    				List<FileVO> _result = fileUtil.parseFileInf(files, "DSCH_", _cnt, _atchFileId, "", "kno");
    				fileService.updateFileInfs(_result);
    			}
    		}
    		knoPersonalService.updateKnoQnA(knoPersonal);
    		//답변수정
    		if (knoPersonal.getKnoAnswerOrdr() == 1){
    			sLocationUrl = "redirect:/dam/per/EgovComDamKnoAnswerModifyView.do?knoId="+knoPersonal.getKnoId()+"&knoListKind="+knoPersonal.getKnoListKind()+"&closeYn=Y";
    		}
    		//요청수정
    		else{
    			sLocationUrl = "redirect:/dam/per/EgovComDamKnoQnA.do?knoId="+knoPersonal.getKnoId()+"&knoListKind="+knoPersonal.getKnoListKind();
    		}
		} else {
            //수정정보 불러오기
			knoPersonalService.selectKnoPersonal(knoPersonal);
            model.addAttribute("knoPersonal", knoPersonal);
		}
		return sLocationUrl;
	}
	/**
	 * 기 등록된 지식요청 정보를 삭제한다.
	 * @param KnoNm - 개인지식정보 model
	 * @return String - 리턴 Url0
	 *
	 * @param KnoNm
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoQnARemove.do")
	public String deleteKnoQnA(@ModelAttribute("loginVO") LoginVO loginVO
			, @ModelAttribute("knoPersonal") KnoPersonal knoPersonal
			, @RequestParam Map<?, ?> commandMap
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
		knoPersonal.setKnoDeleteAt("Y");
		knoPersonal.setLastUpdusrId(user.getUniqId());
		//답변 지식Id
		String knoAnswerId = (String)commandMap.get("knoAnswerId");
		
		if(knoAnswerId == null){
			//마일리지 삭제
			MileageVO tempVO = new MileageVO();
			tempVO.setBbsCode("5");
			MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());
			if (mileageVO != null) {
				mileageVO.setEsntlId(knoPersonal.getFrstRegisterId());
				int userMileage = bbsMngService.selectUserMileage(mileageVO);
				if(userMileage-mileageVO.getMgBbsWrite().intValue()<=0){
					mileageVO.setMileage(0);
				}else{
					mileageVO.setMileage(userMileage-mileageVO.getMgBbsWrite().intValue());
				}
				bbsMngService.updateUserMileage(mileageVO);
			}
			KnoPersonalVO knoPersonalVO =  new KnoPersonalVO();
			knoPersonalVO.setUniqId(user.getUniqId());
			knoPersonalVO.setKnoListKind(8);
			knoPersonalVO.setPagingAt("N");
			knoPersonalVO.setKnoId(knoPersonal.getKnoId());
			List<?> selectKnoQnAList = knoPersonalService.selectKnoQnAList(knoPersonalVO);
			for(int i=0;i<selectKnoQnAList.size();i++){
				EgovMap map =  (EgovMap) selectKnoQnAList.get(i);
				if (mileageVO != null) {
					mileageVO.setEsntlId((String)map.get("frstRegisterId"));
					int userMileage2 = bbsMngService.selectUserMileage(mileageVO);
					if(userMileage2-mileageVO.getMgComment().intValue()<=0){
						mileageVO.setMileage(0);
					}else{
						mileageVO.setMileage(userMileage2-mileageVO.getMgComment().intValue());
					}
					bbsMngService.updateUserMileage(mileageVO);
				}
			}
			//삭제끝
			knoPersonalService.deleteKnoQnA(knoPersonal);
		}
		else{
			String knoParentId = knoPersonal.getKnoId();
			knoPersonal.setKnoId(knoAnswerId); 
			knoPersonalService.deleteKnoQnA(knoPersonal);
			//마일리지 삭제
			MileageVO tempVO = new MileageVO();
			tempVO.setBbsCode("5");
			MileageVO mileageVO=bbsMngService.selectMileage(tempVO.getBbsCode());
			if (mileageVO != null) {
				String ansFrstRegisterId = (String)commandMap.get("ansFrstRegisterId");
				mileageVO.setEsntlId(ansFrstRegisterId);
				int userMileage2 = bbsMngService.selectUserMileage(mileageVO);
				if(userMileage2-mileageVO.getMgComment().intValue()<=0){
					mileageVO.setMileage(0);
				}else{
					mileageVO.setMileage(userMileage2-mileageVO.getMgComment().intValue());
				}
				bbsMngService.updateUserMileage(mileageVO);
			}
			return "redirect:/dam/per/EgovComDamKnoQnA.do?knoId="+knoParentId+"&knoListKind="+knoPersonal.getKnoListKind();
		}
		
		
		if(knoPersonal.getKnoListKind() == 11){
			return "redirect:/dam/per/EgovComDamKnoMasterMngrList.do?knoListKind="+knoPersonal.getKnoListKind();
		}
		return "redirect:/dam/per/EgovComDamKnoQnAList.do?knoListKind="+knoPersonal.getKnoListKind();
	}
	/**
	 *
	 * 지식마스터 관리자모드로 지식리스트 조회 한다.
	 * @param 
	 */
	@RequestMapping(value="/dam/per/EgovComDamKnoMasterMngrList.do")
	public String selectKnoMasterMngrList(			
			@ModelAttribute("searchVO") KnoPersonalVO searchVO
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		searchVO.setUniqId(user.getUniqId());
		
		// EgovPropertyService.mapMaterial
        searchVO.setPageSize(propertiesService.getInt("pageSize"));

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		

		
		
		//전체보기 리스트
		if(searchVO.getKnoListKind() == 11){
			int totCnt = knoPersonalService.selectKnoMasterMngrTotCnt(searchVO);
			paginationInfo.setTotalRecordCount(totCnt);
			model.addAttribute("paginationInfo", paginationInfo);
			List<?> selectKnoMasterMngrList = knoPersonalService.selectKnoMasterMngrList(searchVO);
			model.addAttribute("resultList", selectKnoMasterMngrList);
		}
		//삭제목록 리스트 , 신고목록 리스트
		if(searchVO.getKnoListKind() == 12 || searchVO.getKnoListKind() == 13){
			int totCnt = knoPersonalService.selectKnoPersonalTotCnt(searchVO);
			paginationInfo.setTotalRecordCount(totCnt);
			model.addAttribute("paginationInfo", paginationInfo);
			
			List<?> KnoPersonalList = knoPersonalService.selectKnoPersonalList(searchVO);
			model.addAttribute("resultList", KnoPersonalList);
		}
		//코드 리스트 select
		MapMaterialVO searchMatVO = new MapMaterialVO();
		searchMatVO.setFirstIndex(0);
		List<?> MapMaterialList = mapMaterialService.selectMapMaterialList(searchMatVO);
		model.addAttribute("codeResultList", MapMaterialList);
		
		return "egovframework/com/dam/per/EgovComDamKnoMasterMngrList";
	}
	/**
	 * 지식 신고사유 화면 팝업
	 *
	 * @param KnoPersonal
	 */
	@RequestMapping(value="/dam/per/EgovComDamSttemntPrvonsh.do")
	public String sttemntPrvonshView(@ModelAttribute("knoPersonal")KnoPersonal knoPersonal
			, ModelMap model
			)throws Exception{
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		List<?> selectSttemntPrvonshList = knoPersonalService.selectSttemntPrvonshList(knoPersonal);
		model.addAttribute("resultList", selectSttemntPrvonshList);
		return "egovframework/com/dam/per/EgovComDamSttemntPrvonsh";
	}
	
	/**
	 * 지식리스트 개 수 조회
	 * 
	 * @param searchVO
	 * @return
	 * @throws Exception
	 */			
	@RequestMapping(value = "/dam/per/EgovComDamKnoListCount.do")
	public ModelAndView selectKnoListCount(@ModelAttribute("searchVO") KnoPersonalVO searchVO) throws Exception {
		
        // 로그인 객체 선언
        LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
        searchVO.setFrstRegisterId(loginVO.getUniqId()); 
        
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		int totCnt = knoPersonalService.selectKnoPersonalTotCnt(searchVO);
		mav.addObject("totCnt", totCnt);
		return mav;
	}
	
	/**
	 * 지식QnA리스트 개 수 조회
	 * 
	 * @param searchVO
	 * @return
	 * @throws Exception
	 */			
	@RequestMapping(value = "/dam/per/EgovComDamKnoQnAListCount.do")
	public ModelAndView selectKnoQnAListCount(@ModelAttribute("searchVO") KnoPersonalVO searchVO) throws Exception {
		
        // 로그인 객체 선언
        LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
        searchVO.setUniqId(loginVO.getUniqId()); 
		
        ModelAndView mav = new ModelAndView(JSonView.NAME);
		int totCnt = knoPersonalService.selectKnoQnATotCnt(searchVO);
		mav.addObject("totCnt", totCnt);
		return mav;
	}
	//지식정보관리 댓글 수정
	@ResponseBody
	@RequestMapping(value = "/dam/per/EgovComDamPersonalRepleUpdate.do", produces = "application/json; charset=utf8")
	public String updateKnoPersonalReple(
			@ModelAttribute("knoRepleVO") KnoRepleVO knoRepleVO) throws Exception {
		
        LoginVO loginVO = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
        knoRepleVO.setLastUpdusrId(loginVO.getUniqId());
		knoPersonalService.updateKnoPersonalReple(knoRepleVO);
		KnoRepleVO knoPersonalReple =knoPersonalService.knoPersonalReple(knoRepleVO);
		return new Gson().toJson(knoPersonalReple);
	}
	
}
