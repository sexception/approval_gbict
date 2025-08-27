package egovframework.com.pohangTp.TbSdrs.web;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.ComDefaultVO;
import egovframework.com.cmm.EgovComponentChecker;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.annotation.IncludedInfo;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRecsVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsResultService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsResultVO;
import egovframework.com.pohangTp.TbSdrs.service.impl.TbSdrsTaskReqstDAO;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.com.uss.olp.qmc.service.EgovQustnrManageService;
import egovframework.com.uss.olp.qmc.service.QustnrManageVO;
import egovframework.com.uss.olp.qri.service.QustnrRespondInfoVO;
import egovframework.com.utl.fcc.service.EgovStringUtil;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * @FileName : PohangTPPblancController.java
 * @Project : gbict
 * @Date : 2016. 8. 10.
 * @작성자 : "JeonHanSeok"
 * @변경이력 :
 * @프로그램 설명 :
 */
@Controller
public class TaskReqstResultController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "SubWidthReplace")
	SubWidthReplace subWidthReplace;

	@Resource(name = "egovQustnrManageService")
	private EgovQustnrManageService egovQustnrManageService;

	@Resource(name = "tbSdrsResultService")
	TbSdrsResultService tbSdrsResultService;
	
	@Resource(name = "tbSdrsTaskReqstDAO")
	TbSdrsTaskReqstDAO tbSdrsTaskReqstDAO;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;
	
	@Resource(name="EgovCmmUseService")
    private EgovCmmUseService cmmUseService;
	
	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * @Method Name : pohangTpTaskReqstList
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 10.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 성과 목록보기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/result/resultList.do")
	public String ResultList(HttpServletRequest req
							, TbSdrsResultVO searchVO
							, @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							, ModelMap model) throws Exception {

//		BigDecimal seq = new BigDecimal(req.getParameter("taskReqstSeq"));
//		if (seq != null) {
//			searchVO.setTaskReqstSeq(seq);
//		}

//		String[] arrIDX = {"선택","인증","시제품제작","시제품제작","제품고급화","네트워킹","전시회","마케팅","기타"};
		
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		searchVO.setPageSizeR(propertiesService.getInt("pageSize"));
		
		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndexR());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnitR());
		paginationInfo.setPageSize(searchVO.getPageSizeR());

		searchVO.setFirstIndexR(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndexR(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPageR(paginationInfo.getRecordCountPerPage());

		List<?> tbSdrsResult = tbSdrsResultService.selectTbSdrsResult_S(searchVO);
		model.addAttribute("resultList", tbSdrsResult);
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(searchVO.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);

		int totCnt = tbSdrsResultService.selectTbSdrsResult_CNT(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("pSearchVO", searchVO);
//		model.addAttribute("arrIDX", arrIDX);

		return "egovframework/pohangTP/TbSdrs/taskReqst/result/resultList";
	}

	/**
	 * @Method Name : ResultInsert
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 10.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 성과 게시물 Insert
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/result/resultInsert.do")
	public String ResultInsert(HttpServletRequest req
							  , TbSdrsResultVO vo
							  , @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							  , final MultipartHttpServletRequest multiRequest
							  , ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		List<FileVO> result = null;
		String atchFileId = "";
		
		//첨부파일 저장
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		
		if (!files.isEmpty()) {
			result = fileUtil.parseFileInf(files, "PTR_", 0, "", "", "portal");
			atchFileId = fileMngService.insertFileInfs(result);
		}
		vo.setatchFileId(atchFileId);
		
		vo.setCname(user.getName());
		tbSdrsResultService.insertTbSdrsResult(vo);
		model.addAttribute("taskReqstSeq", vo.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO1.getPageTp());
		
		model.addAttribute("pageUnitR", vo.getPageUnitR());
		model.addAttribute("pageIndexR", vo.getPageIndexR());
		
		model.addAttribute("pageUnit", searchVO1.getPageUnit());
		model.addAttribute("pageIndex", searchVO1.getPageIndex());
		model.addAttribute("searchCondition2", searchVO1.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO1.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO1.getSearchKeyword());
		
		return "redirect:/pohangTP/TbSdrs/taskReqst/result/resultList.do";
	}

	/**
	 * @Method Name : ResultWrite
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 10.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 성과 게시물 작성화면
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/result/resultWrite.do")
	public String ResultWrite(HttpServletRequest req
							 , TbSdrsResultVO vo
							 , @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							 , ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(vo.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		model.addAttribute("tbSdrsResultVO", vo);
		
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM201");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode201", listComCode);

		return "egovframework/pohangTP/TbSdrs/taskReqst/result/resultWrite";
	}

	/**
	 * @Method Name : ResultView
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 10.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 성과 게시물 상세보기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/result/resultView.do")
	public String ResultView(HttpServletRequest req
							, TbSdrsResultVO pSearchVO
							, @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(pSearchVO.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		model.addAttribute("pSearchVO", pSearchVO);
		TbSdrsResultVO tbSdrsResultVO = tbSdrsResultService.selectTbSdrsResult_Detail(pSearchVO);
		model.addAttribute("tbSdrsResultVO", tbSdrsResultVO);

		return "egovframework/pohangTP/TbSdrs/taskReqst/result/resultView";
	}

	/**
	 * @Method Name : ResultModify
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 10.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 성과 게시물 수정화면
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/result/resultModify.do")
	public String ResultModify(HttpServletRequest req
							  , TbSdrsResultVO pSearchVO
							  , @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							  , ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(pSearchVO.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		TbSdrsResultVO tbSdrsResultVO = tbSdrsResultService.selectTbSdrsResult_Detail(pSearchVO);
		model.addAttribute("tbSdrsResultVO", tbSdrsResultVO);
		model.addAttribute("pSearchVO", pSearchVO);
		
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM201");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode201", listComCode);
		
		return "egovframework/pohangTP/TbSdrs/taskReqst/result/resultModify";
	}

	/**
	 * @Method Name : ResultUpdate
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 10.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 성과 게시물 수정
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/result/resultUpdate.do")
	public String ResultUpdate(HttpServletRequest req
							  , TbSdrsResultVO vo
							  , @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							  , final MultipartHttpServletRequest multiRequest
							  , ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		String atchFileId = EgovStringUtil.isNullToString(vo.getatchFileId());
		
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			if ("".equals(atchFileId)) {
				List<FileVO> result = fileUtil.parseFileInf(files, "PTR_", 0, atchFileId, "", "portal");
				atchFileId = fileMngService.insertFileInfs(result);
				vo.setatchFileId(atchFileId);
			} else {
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(atchFileId);
				int cnt = fileMngService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "PTR_", cnt, atchFileId, "", "portal");
				fileMngService.updateFileInfs(_result);
			}
		}
		
		tbSdrsResultService.updateTbSdrsResult(vo);
		model.addAttribute("taskReqstSeq", vo.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO1.getPageTp());
		
		model.addAttribute("pageUnitR", vo.getPageUnitR());
		model.addAttribute("pageIndexR", vo.getPageIndexR());
		model.addAttribute("searchConditionR", vo.getSearchConditionR());
		model.addAttribute("searchKeywordR", vo.getSearchKeywordR());
		
		model.addAttribute("pageUnit", searchVO1.getPageUnit());
		model.addAttribute("pageIndex", searchVO1.getPageIndex());
		model.addAttribute("searchCondition2", searchVO1.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO1.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO1.getSearchKeyword());
		
		return "redirect:/pohangTP/TbSdrs/taskReqst/result/resultList.do";
	}

	/**
	 * @Method Name : ResultUpdate
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 11.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 성과 게시물 삭제
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/result/resultDelete.do")
	public String ResultDelete(HttpServletRequest req
							  , TbSdrsResultVO vo
							  , @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							  , ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		tbSdrsResultService.deleteTbSdrsResult(vo);
		model.addAttribute("taskReqstSeq", vo.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO1.getPageTp());
		
		model.addAttribute("pageUnitR", vo.getPageUnitR());
		model.addAttribute("pageIndexR", vo.getPageIndexR());
		model.addAttribute("searchConditionR", vo.getSearchConditionR());
		model.addAttribute("searchKeywordR", vo.getSearchKeywordR());
		
		model.addAttribute("pageUnit", searchVO1.getPageUnit());
		model.addAttribute("pageIndex", searchVO1.getPageIndex());
		model.addAttribute("searchCondition2", searchVO1.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO1.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO1.getSearchKeyword());
		return "redirect:/pohangTP/TbSdrs/taskReqst/result/resultList.do";
	}
	
	
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/result/taskReqstComplate.do")
	public String ResultView(TbSdrsComListVO searchVO1, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		tbSdrsTaskReqstDAO.updateTbSdrsTaskReqstComplate(searchVO1);

		return "forward:/pohangTP/TbSdrs/taskReqst/taskReqstList02.do";
	}
}