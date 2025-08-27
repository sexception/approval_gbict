package egovframework.com.pohangTp.TbSdrs.web;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRecsService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRecsVO;
import egovframework.com.pohangTp.TbSdrs.service.impl.TbSdrsTaskReqstDAO;
import egovframework.com.utl.fcc.service.EgovStringUtil;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * @FileName : PohangTPPblancController.java
 * @Project : gbict
 * @Date : 2016. 8. 1.
 * @작성자 : "JeonHanSeok"
 * @변경이력 :
 * @프로그램 설명 :
 */
@Controller
public class TaskReqstRecsController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "pblancIdGnrService")
	private EgovIdGnrService pblancIdGnrService;

	@Resource(name = "tbSdrsRecsService")
	private TbSdrsRecsService tbSdrsRecsService;

	@Resource(name = "tbSdrsTaskReqstDAO")
	TbSdrsTaskReqstDAO tbSdrsTaskReqstDAO;
	
	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;
	
	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * @Method Name : pohangTpTaskReqstList
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 자료실 목록보기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/recs/recsList.do")
	public String RecsList(HttpServletRequest req
						  , TbSdrsRecsVO searchVO
						  , @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
						  , ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		BigDecimal seq = new BigDecimal(req.getParameter("taskReqstSeq"));
		if (seq != null) {
			searchVO.setTaskReqstSeq(seq);
		}
		
		searchVO.setPageSizeC(propertiesService.getInt("pageSize"));
		
		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndexC());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnitC());
		paginationInfo.setPageSize(searchVO.getPageSizeC());

		searchVO.setFirstIndexC(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndexC(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPageC(paginationInfo.getRecordCountPerPage());

		List<?> tbRSdrsRecs = tbSdrsRecsService.selectTbSdrsRecs_S(searchVO);
		model.addAttribute("resultList", tbRSdrsRecs);

		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(searchVO.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);

		int totCnt = tbSdrsRecsService.selectTbSdrsRecs_CNT(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("pSearchVO", searchVO);

		return "egovframework/pohangTP/TbSdrs/taskReqst/recs/recsList";
	}

	/**
	 * @Method Name : RecsInsert
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 자료실 게시물 Insert
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/recs/recsInsert.do")
	public String RecsInsert( HttpServletRequest req
							, TbSdrsRecsVO vo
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
		vo.setAtchFileId(atchFileId);
		
		vo.setCname(user.getName());
		tbSdrsRecsService.insertTbSdrsRecs(vo);

		model.addAttribute("taskReqstSeq", searchVO1.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO1.getPageTp());
		
		model.addAttribute("pageUnitR", vo.getPageUnitC());
		model.addAttribute("pageIndexR", vo.getPageIndexC());
		model.addAttribute("searchConditionR", vo.getSearchConditionC());
		model.addAttribute("searchKeywordR", vo.getSearchKeywordC());
		
		model.addAttribute("pageUnit", searchVO1.getPageUnit());
		model.addAttribute("pageIndex", searchVO1.getPageIndex());
		model.addAttribute("searchCondition2", searchVO1.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO1.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO1.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/recs/recsList.do";

	}

	/**
	 * @Method Name : RecsWrite
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 자료실 게시물 작성화면
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/recs/recsWrite.do")
	public String RecsWrite(  HttpServletRequest req
							, TbSdrsRecsVO vo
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
		model.addAttribute("tbSdrsRecsVO", vo);

		return "egovframework/pohangTP/TbSdrs/taskReqst/recs/recsWrite";
	}

	/**
	 * @Method Name : RecsView
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 자료실 게시물 상세보기
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/recs/recsView.do")
	public String RecsView(HttpServletRequest req
						  , TbSdrsRecsVO pSearchVO
						  , @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
						  , ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		// 조회수 증가 여부
		pSearchVO.setPlusCount(true);
		TbSdrsRecsVO tbSdrsRecsVO = (TbSdrsRecsVO) tbSdrsRecsService.selectTbSdrsRecs_Detail(pSearchVO);
		tbSdrsRecsVO.setCn(tbSdrsRecsVO.getCn().replaceAll("\r\n", "<br>"));
		model.addAttribute("tbSdrsRecsVO", tbSdrsRecsVO);
		model.addAttribute("pSearchVO", pSearchVO);

		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(tbSdrsRecsVO.getTaskReqstSeq());

		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		
		return "egovframework/pohangTP/TbSdrs/taskReqst/recs/recsView";
	}

	/**
	 * @Method Name : RecsModify
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 자료실 게시물 수정화면
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/recs/recsModify.do")
	public String RecsModify(HttpServletRequest req
							, TbSdrsRecsVO pSearchVO
							, @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		
		pSearchVO.setPlusCount(false);
		TbSdrsRecsVO tbSdrsRecsVO = (TbSdrsRecsVO) tbSdrsRecsService.selectTbSdrsRecs_Detail(pSearchVO);
		model.addAttribute("tbSdrsRecsVO", tbSdrsRecsVO);
		model.addAttribute("pSearchVO", pSearchVO);
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(tbSdrsRecsVO.getTaskReqstSeq());

		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);

		return "egovframework/pohangTP/TbSdrs/taskReqst/recs/recsModify";
	}

	/**
	 * @Method Name : RecsUpdate
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 자료실 게시물 수정
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/recs/recsUpdate.do")
	public String RecsUpdate(HttpServletRequest req
							, TbSdrsRecsVO vo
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
		
		String atchFileId = EgovStringUtil.isNullToString(vo.getAtchFileId());
		
		final Map<String, MultipartFile> files = multiRequest.getFileMap();
		if (!files.isEmpty()) {
			if ("".equals(atchFileId)) {
				List<FileVO> result = fileUtil.parseFileInf(files, "PTR_", 0, atchFileId, "", "portal");
				atchFileId = fileMngService.insertFileInfs(result);
				vo.setAtchFileId(atchFileId);
			} else {
				FileVO fvo = new FileVO();
				fvo.setAtchFileId(atchFileId);
				int cnt = fileMngService.getMaxFileSN(fvo);
				List<FileVO> _result = fileUtil.parseFileInf(files, "PTR_", cnt, atchFileId, "", "portal");
				fileMngService.updateFileInfs(_result);
			}
		}
		
		tbSdrsRecsService.updateTbSdrsRecs(vo);

		model.addAttribute("taskReqstSeq", vo.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO1.getPageTp());
		
		model.addAttribute("pageUnitR", vo.getPageUnitC());
		model.addAttribute("pageIndexR", vo.getPageIndexC());
		model.addAttribute("searchConditionR", vo.getSearchConditionC());
		model.addAttribute("searchKeywordR", vo.getSearchKeywordC());
		
		model.addAttribute("pageUnit", searchVO1.getPageUnit());
		model.addAttribute("pageIndex", searchVO1.getPageIndex());
		model.addAttribute("searchCondition2", searchVO1.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO1.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO1.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/recs/recsList.do";
	}

	/**
	 * @Method Name : RecsDelete
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 8.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 과제신청관리 자료실 게시물 삭제
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/recs/recsdelete.do")
	public String RecsDelete(HttpServletRequest req
							, TbSdrsRecsVO vo
							, @ModelAttribute("searchVO1") TbSdrsComListVO searchVO1
							, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		tbSdrsRecsService.deleteTbSdrsRecs(vo);

		model.addAttribute("taskReqstSeq", vo.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO1.getPageTp());
		
		model.addAttribute("pageUnitR", vo.getPageUnitC());
		model.addAttribute("pageIndexR", vo.getPageIndexC());
		model.addAttribute("searchConditionR", vo.getSearchConditionC());
		model.addAttribute("searchKeywordR", vo.getSearchKeywordC());
		
		model.addAttribute("pageUnit", searchVO1.getPageUnit());
		model.addAttribute("pageIndex", searchVO1.getPageIndex());
		model.addAttribute("searchCondition2", searchVO1.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO1.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO1.getSearchKeyword());


		return "redirect:/pohangTP/TbSdrs/taskReqst/recs/recsList.do";
	}

}