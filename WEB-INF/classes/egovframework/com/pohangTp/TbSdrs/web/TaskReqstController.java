package egovframework.com.pohangTp.TbSdrs.web;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.servlet.view.json.MappingJacksonJsonView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBsnsActPlnFileVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBsnsActPlnVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRelgOagVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstVO;
import egovframework.com.utl.fcc.service.EgovStringUtil;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * @FileName : TaskReqstController.java
 * @Project : gbict
 * @Date : 2016. 8. 8.
 * @작성자 : "이정우"
 * @변경이력 :
 * @Method 설명 : 과제신청(과제정보, 사업계획서)
 * @프로그램 설명 :
 */
@Controller
public class TaskReqstController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	/** taskReqstService */
	@Resource(name = "tbSdrsTaskReqstService")
	protected TbSdrsTaskReqstService tbSdrsTaskReqstService;

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileService;

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;

	@Resource(name="EgovCmmUseService")
    private EgovCmmUseService cmmUseService;

	@Resource(name = "ajaxMainView")
	private MappingJacksonJsonView ajaxMainView;

	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * @Method Name : taskReqstList
	 * @작성자 : "이정우"
	 * @작성일 : 2016. 8. 8.
	 * @변경이력 :
	 * @Method 설명 : 과제신청 리스트
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstList{tp}.do")
	public String taskReqstList(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, @PathVariable("tp") String tp, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		searchVO.setUniqId(loginVO.getUniqId());
		/** EgovPropertyService.sample */
	//	searchVO.setPageUnit(propertiesService.getInt("pageUnit"));
		searchVO.setPageSize(propertiesService.getInt("pageSize"));

		/** pageing */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		searchVO.setPageTp(tp);

		List<?> tbSdrsTaskReqstList = tbSdrsTaskReqstService.selectTbSdrsTaskReqstList(searchVO);
		model.addAttribute("resultList", tbSdrsTaskReqstList);

		int totCnt = tbSdrsTaskReqstService.selectTbSdrsTaskReqstListCnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);

		model.addAttribute("paginationInfo", paginationInfo);

		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstList";
	}

	/**
	 * @Method Name : taskReqstWrite
	 * @작성자 : "이정우"
	 * @작성일 : 2016. 8. 8.
	 * @변경이력 :
	 * @Method 설명 : 과제정보 등록 화면
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstWrite.do")
	public String taskReqstWrite(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, ModelMap model) throws Exception {
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		BigDecimal taskReqstSeq = searchVO.getTaskReqstSeq();

		if(taskReqstSeq != null)
		{
			TbSdrsTaskReqstVO tbSdrsTaskReqstInfo = tbSdrsTaskReqstService.selectTbSdrsTaskReqstInfo(taskReqstSeq);
			if(tbSdrsTaskReqstInfo.getMemo() != null)
			{
				tbSdrsTaskReqstInfo.setMemo(tbSdrsTaskReqstInfo.getMemo().replaceAll("<br>", "\r\n"));
			}
			model.addAttribute("tbSdrsTaskReqstInfo", tbSdrsTaskReqstInfo);

			List<?> tbSdrsRelgOagList = tbSdrsTaskReqstService.selectTbSdrsRelgOagPlnList(taskReqstSeq);
			model.addAttribute("tbSdrsRelgOagList", tbSdrsRelgOagList);
		}

		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM200");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode200", listComCode);

		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstWrite";
	}

	/**
	 * @Method Name : taskReqstInsert
	 * @작성자 : "이정우"
	 * @작성일 : 2016. 8. 8.
	 * @변경이력 :
	 * @Method 설명 : 과제정보 Insert (참여기관 포함)
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstInsert.do")
	public String taskReqstInsert( @ModelAttribute("tbSdrsTaskReqstVO") TbSdrsTaskReqstVO tbSdrsTaskReqstVO
								 , @ModelAttribute("tbSdrsRelgOagVO") TbSdrsRelgOagVO tbSdrsRelgOagVO
								 , final MultipartHttpServletRequest multiRequest
	                             , ModelMap model) throws Exception {


		List<FileVO> result = null;
		String atchFileId = "";

		//첨부파일 저장
		final Map<String, MultipartFile> files = multiRequest.getFileMap();

		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "BAP_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		tbSdrsTaskReqstVO.setAtchFileId(atchFileId);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		tbSdrsTaskReqstVO.setCname(user.getUniqId());
		tbSdrsTaskReqstVO.setCorgnztId(user.getOrgnztId());
		if(tbSdrsTaskReqstVO.getProgrsSttus().isEmpty()){
			tbSdrsTaskReqstVO.setProgrsSttus("PS001");//등록시 상태값이 없으면 작성중으로 자동변경
		}

		Map<String, Object> paramMap = new HashMap<String, Object>();
		paramMap.put("tbSdrsTaskReqstVO", tbSdrsTaskReqstVO);//과제정보
		paramMap.put("tbSdrsRelgOagVO", tbSdrsRelgOagVO);//참여기관

		BigDecimal taskReqstSeq = tbSdrsTaskReqstService.insertTbSdrsTaskReqst(paramMap);
		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstWriteBsns.do?taskReqstSeq="+taskReqstSeq;
	}

	/**
	 * @Method Name : taskReqstModify
	 * @작성자 : "이정우"
	 * @작성일 : 2016. 8. 8.
	 * @변경이력 :
	 * @Method 설명 : 과제정보 Modify (참여기관 포함)
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstModify.do")
	public String taskReqstModify( @ModelAttribute("tbSdrsTaskReqstVO") TbSdrsTaskReqstVO tbSdrsTaskReqstVO
								 , @ModelAttribute("tbSdrsRelgOagVO") TbSdrsRelgOagVO tbSdrsRelgOagVO
								 , @ModelAttribute("searchVO") TbSdrsComListVO searchVO
								 , final MultipartHttpServletRequest multiRequest
								 , ModelMap model) throws Exception {

		String atchFileId = tbSdrsTaskReqstVO.getAtchFileId();

		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			if ("".equals(atchFileId)) {
				List<FileVO> result = fileUtil.parseFileInf(files, "BAP_", 0, atchFileId, "", "portal");
				atchFileId = fileMngService.insertFileInfs(result);
				tbSdrsTaskReqstVO.setAtchFileId(atchFileId);
			} else {
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(atchFileId);
				int cnt = fileMngService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "BAP_", cnt, atchFileId, "", "portal");
				fileMngService.updateFileInfs(_result);
			}
		}

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		tbSdrsTaskReqstVO.setCname(user.getUniqId());
		tbSdrsTaskReqstVO.setCorgnztId(user.getOrgnztId());

		Map<String, Object> paramMap = new HashMap<String, Object>();
		paramMap.put("tbSdrsTaskReqstVO", tbSdrsTaskReqstVO);//과제정보
		paramMap.put("tbSdrsRelgOagVO", tbSdrsRelgOagVO);//참여기관


		tbSdrsTaskReqstService.modifyTbSdrsTaskReqst(paramMap);

		model.addAttribute("taskReqstSeq", tbSdrsTaskReqstVO.getTaskReqstSeq());
		model.addAttribute("pageTp", tbSdrsTaskReqstVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		//return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstWrite.do";
		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstView.do?isModify=Save";
	}

	/**
	 * @Method Name : RelgOagDelete
	 * @작성자 : "이정우"
	 * @작성일 : 2016. 8. 8.
	 * @변경이력 :
	 * @Method 설명 : 과제정보 참여기관 삭제
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/RelgOagDelete.do")
	public String RelgOagDelete( @RequestParam(value="relgoagSeq") BigDecimal relgoagSeq
							   , @ModelAttribute("searchVO") TbSdrsComListVO searchVO
							   , ModelMap model) throws Exception {

		tbSdrsTaskReqstService.deleteTbSdrsRelgOagPln(relgoagSeq);

		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstWrite.do";
	}


	/**
	  * @Method Name : taskReqstWriteBsns
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 8.
	  * @변경이력 :
	  * @Method 설명 : 사업계획서 등록 화면
	  * @param model
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstWriteBsns.do")
	public String taskReqstWriteBsns(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, ModelMap model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		BigDecimal taskReqstSeq = searchVO.getTaskReqstSeq();

		if(taskReqstSeq != null)
		{
			TbSdrsComListVO tbSdrsComListInfo = tbSdrsTaskReqstService.selectTbSdrsComList(taskReqstSeq);
			model.addAttribute("tbSdrsComListInfo", tbSdrsComListInfo);

			//사업계획서 info 조회
			TbSdrsBsnsActPlnVO tbSdrsBsnsActPln = tbSdrsTaskReqstService.selectTbSdrsBsnsActPln(taskReqstSeq);
			model.addAttribute("tbSdrsBsnsActPln", tbSdrsBsnsActPln);

			//사업계획서 info 조회
			List<?> tbSdrsBsnsActPlnFileList = tbSdrsTaskReqstService.selectTbSdrsBsnsActPlnFileList(taskReqstSeq);
			model.addAttribute("tbSdrsBsnsActPlnFileList", tbSdrsBsnsActPlnFileList);
		}

		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstWriteBsns";
	}

	/**
	 * @Method Name : taskReqstInsertBsns
	 * @작성자 : "이정우"
	 * @작성일 : 2016. 8. 8.
	 * @변경이력 :
	 * @Method 설명 : 사업계획서 Insert (사업계획서관리 첨부파일 포함)
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstInsertBsns.do")
	public String taskReqstInsertBsns(@ModelAttribute("tbSdrsBsnsActPlnVO") TbSdrsBsnsActPlnVO tbSdrsBsnsActPlnVO
									 , @ModelAttribute("tbSdrsBsnsActPlnFileVO") TbSdrsBsnsActPlnFileVO tbSdrsBsnsActPlnFileVO
									 , @ModelAttribute("searchVO") TbSdrsComListVO searchVO
									 , final MultipartHttpServletRequest multiRequest
	                                 , ModelMap model) throws Exception {
		List<FileVO> result = null;
		String atchFileId = "";
		int idx = 0;
		Map<String, MultipartFile> splitFile = new HashMap<String, MultipartFile>();

		//첨부파일 저장
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		for(TbSdrsBsnsActPlnFileVO vo: tbSdrsBsnsActPlnFileVO.getTbSdrsBsnsActPlnFileList())
		{
				splitFile.put("file_0", files.get("file_"+idx));
				if (!splitFile.isEmpty()) {
					result = fileUtil.parseFileInf(splitFile, "BAP_", 0, "", "", "portal");
					atchFileId = fileMngService.insertFileInfs(result);
				}
				vo.setAtchFileId(atchFileId);

				splitFile.clear();
			idx++;
		}

		Map<String, Object> paramMap = new HashMap<String, Object>();
		paramMap.put("tbSdrsBsnsActPlnVO", tbSdrsBsnsActPlnVO);//사업계획서
		paramMap.put("tbSdrsBsnsActPlnFileVO", tbSdrsBsnsActPlnFileVO);//사업계획서 첨부

		//사업계획서, 첨부파일 저장
		tbSdrsTaskReqstService.insertTbSdrsBsnsActPln(paramMap);

		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstView.do";
	}

	/**
	 * @Method Name : taskReqstModifyBsns
	 * @작성자 : "이정우"
	 * @작성일 : 2016. 8. 8.
	 * @변경이력 :
	 * @Method 설명 : 사업계획서 Insert (사업계획서관리 첨부파일 포함)
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstModifyBsns.do")
	public String taskReqstModifyBsns(@ModelAttribute("tbSdrsBsnsActPlnVO") TbSdrsBsnsActPlnVO tbSdrsBsnsActPlnVO
			, @ModelAttribute("tbSdrsBsnsActPlnFileVO") TbSdrsBsnsActPlnFileVO tbSdrsBsnsActPlnFileVO
			, @ModelAttribute("searchVO") TbSdrsComListVO searchVO
			, final MultipartHttpServletRequest multiRequest
			, ModelMap model) throws Exception {

		List<FileVO> result = null;
		String atchFileId = "";
		int idx = 0;
		Map<String, MultipartFile> splitFile = new HashMap<String, MultipartFile>();

		//첨부파일 저장
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		for(TbSdrsBsnsActPlnFileVO vo: tbSdrsBsnsActPlnFileVO.getTbSdrsBsnsActPlnFileList())
		{
			splitFile.put("file_0", files.get("file_"+idx));
			if (!splitFile.isEmpty()) {
				result = fileUtil.parseFileInf(splitFile, "BAP_", 0, "", "", "portal");
				atchFileId = fileMngService.insertFileInfs(result);
			}
			vo.setAtchFileId(atchFileId);

			splitFile.clear();
			idx++;
		}

		Map<String, Object> paramMap = new HashMap<String, Object>();
		paramMap.put("tbSdrsBsnsActPlnVO", tbSdrsBsnsActPlnVO);//사업계획서
		paramMap.put("tbSdrsBsnsActPlnFileVO", tbSdrsBsnsActPlnFileVO);//사업계획서 첨부

		//사업계획서, 첨부파일 저장
		tbSdrsTaskReqstService.modifyTbSdrsBsnsActPln(paramMap);

		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstWriteBsns.do";
	}
	@RequestMapping(value = "pohangTP/TbSdrs/taskReqst/taskReqstDelete.do")
	public String bsnsActPlnFileDelete(@ModelAttribute("searchVO") TbSdrsComListVO searchVO,ModelMap model) throws Exception {

		//데이터삭제
		tbSdrsTaskReqstService.deleteTbSdrsTaskReqst(searchVO);

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstList.do";
	}

	/**
	 * @Method Name : bsnsActPlnFileDelete
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 사업계획서관리 삭제(첨부파일)
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/bsnsActPlnFileDelete.do")
	public String bsnsActPlnFileDelete( @RequestParam(value="bsnsActplnFileSeq") BigDecimal bsnsActplnFileSeq
									  , @RequestParam(value="atchFileId") String atchFileId
									  , @ModelAttribute("searchVO") TbSdrsComListVO searchVO
									  , ModelMap model) throws Exception {

		//파일삭제
		FileVO fileVO = new FileVO();
		fileVO.setAtchFileId(atchFileId);
		fileVO.setFileSn("0");
		fileService.deleteFileInf(fileVO);

		//데이터삭제
		tbSdrsTaskReqstService.deleteTbSdrsBsnsActPlnFile(bsnsActplnFileSeq);

		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstWriteBsns.do";
	}

	/**
	 * @Method Name : pohangTpTaskReqstList
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 과제정보 상세보기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstView.do")
	public String taskReqstView(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, ModelMap model, HttpServletRequest request) throws Exception {
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		BigDecimal taskReqstSeq = searchVO.getTaskReqstSeq();

		if(taskReqstSeq != null)
		{
			TbSdrsTaskReqstVO tbSdrsTaskReqstInfo = tbSdrsTaskReqstService.selectTbSdrsTaskReqstInfo(taskReqstSeq);
			model.addAttribute("tbSdrsTaskReqstInfo", tbSdrsTaskReqstInfo);

			List<?> tbSdrsRelgOagList = tbSdrsTaskReqstService.selectTbSdrsRelgOagPlnList(taskReqstSeq);
			model.addAttribute("tbSdrsRelgOagList", tbSdrsRelgOagList);
		}
		String modify = request.getParameter("isModify");
		if(modify != null && modify.equals("Save"))
			model.addAttribute("isModify", "Save");
		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstView";
	}

	/**
	  * @Method Name : taskReqstView
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 14.
	  * @변경이력 :
	  * @Method 설명 :
	  * @param searchVO
	  * @param model
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstInfo.do")
	public ModelAndView taskReqstInfo(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, ModelMap model) throws Exception {

		BigDecimal taskReqstSeq = searchVO.getTaskReqstSeq();

		TbSdrsTaskReqstVO tbSdrsTaskReqstInfo = tbSdrsTaskReqstService.selectTbSdrsTaskReqstInfo(taskReqstSeq);
		String taskName = tbSdrsTaskReqstInfo.getTaskNameKo();
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("taskName", taskName);

		return new ModelAndView(ajaxMainView, map);
	}

	/**
	 * @Method Name : pohangTpTaskReqstList
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 사업계획서 상세보기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstViewBsns.do")
	public String pohangTpTaskReqstViewBsns(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, ModelMap model) throws Exception {

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		BigDecimal taskReqstSeq = searchVO.getTaskReqstSeq();

		TbSdrsComListVO tbSdrsComListInfo = tbSdrsTaskReqstService.selectTbSdrsComList(taskReqstSeq);
		model.addAttribute("tbSdrsComListInfo", tbSdrsComListInfo);

		//사업계획서 info 조회
		TbSdrsBsnsActPlnVO tbSdrsBsnsActPln = tbSdrsTaskReqstService.selectTbSdrsBsnsActPln(taskReqstSeq);
		model.addAttribute("tbSdrsBsnsActPln", tbSdrsBsnsActPln);

		//사업계획서 info 조회
		List<?> tbSdrsBsnsActPlnFileList = tbSdrsTaskReqstService.selectTbSdrsBsnsActPlnFileList(taskReqstSeq);
		model.addAttribute("tbSdrsBsnsActPlnFileList", tbSdrsBsnsActPlnFileList);


		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstViewBsns";
	}

	/**
	 * @Method Name : pohangTpTaskReqstList
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 리스트(진행,완료,중단)
	 * @param model
	 * @return
	 * @throws Exception
	 */
//	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstList{idx}.do")
//	public String pohangTpTaskReqstList(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, @PathVariable("idx") String idx,ModelMap model) throws Exception {
//		//idx 값에 따라 각각 다른 상태의 과제가 보여진다. 01 : 진행, 02 : 완료, 03: 중단
//
//			// 미인증 사용자에 대한 보안처리
//			Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
//			if (!isAuthenticated) {
//				model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
//				return "forward:/pohangTp/login.do";
//			}
//
//			/** EgovPropertyService.sample */
//			searchVO.setPageUnit(propertiesService.getInt("pageUnit"));
//			searchVO.setPageSize(propertiesService.getInt("pageSize"));
//
//			/** pageing */
//			PaginationInfo paginationInfo = new PaginationInfo();
//			paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
//			paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
//			paginationInfo.setPageSize(searchVO.getPageSize());
//
//			searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
//			searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
//			searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
//
//			List<?> tbSdrsTaskReqstList = tbSdrsTaskReqstService.selectTbSdrsTaskReqstList(searchVO);
//			model.addAttribute("resultList", tbSdrsTaskReqstList);
//
//			int totCnt = tbSdrsTaskReqstService.selectTbSdrsTaskReqstListCnt(searchVO);
//			paginationInfo.setTotalRecordCount(totCnt);
//
//			model.addAttribute("paginationInfo", paginationInfo);
//			model.addAttribute("idx", idx);
//
//		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstComList";
//	}
}
