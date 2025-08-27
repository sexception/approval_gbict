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
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.view.json.MappingJacksonJsonView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.pohangTp.TbSdrs.service.TbPartcptnService;
import egovframework.com.pohangTp.TbSdrs.service.TbPartcptnVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancDefaultVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancVO;
import egovframework.com.pohangTp.TbSdrs.service.impl.TbSdrsTaskReqstDAO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.com.uss.olp.qmc.service.EgovQustnrManageService;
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
public class PartcptnController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Resource(name = "tbPartcptnService")
	protected TbPartcptnService tbPartcptnService;

	@Resource(name = "tbSdrsTaskReqstDAO")
	TbSdrsTaskReqstDAO tbSdrsTaskReqstDAO;

	@Resource(name = "ajaxMainView")
	private MappingJacksonJsonView ajaxMainView;
	
	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * @Method Name : pohangTpTaskReqstPartcptn
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 1.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 진행과제 - 참여율
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do")
	public String pohangTpTaskReqstPartcptn(@ModelAttribute("searchVO1") TbSdrsComListVO searchVO, TbPartcptnVO tbPartcptnVO, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		if(tbPartcptnVO.getIsLast() == 0){
			List<?> partcptnList = tbPartcptnService.selectTbSdrsPartcptn_S(tbPartcptnVO);
			model.addAttribute("partcptnList", partcptnList);
		}else if(tbPartcptnVO.getIsLast() == 1){
			List<?> partcptnList = tbPartcptnService.selectTbSdrsPartcptnLast(tbPartcptnVO);
			model.addAttribute("partcptnList", partcptnList);
		}
		
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(tbPartcptnVO.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		List<TbPartcptnVO> total = tbPartcptnService.selectTbPartcptn_Group(tbPartcptnVO);
		model.addAttribute("total", total);
		model.addAttribute("searchVO", tbPartcptnVO);

		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn";
	}

	/**
	 * @Method Name : pohangTpTaskReqstPartcptn_insert
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 5.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 진행과제 - 참여율 등록
	 * @param vo
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn_insert.do")
	public String pohangTpTaskReqstPartcptn_insert(@ModelAttribute("searchVO1") TbSdrsComListVO searchVO, TbPartcptnVO tbPartcptnVO, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}
		tbPartcptnService.insertTbPartcptn_S(tbPartcptnVO);
		model.addAttribute("searchVO", tbPartcptnVO);

		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(tbPartcptnVO.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		
		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do";
	}

	/**
	 * @Method Name : pohangTpTaskReqstPartcptn_modify
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 5.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 진행과제 - 참여률 수정
	 * @param vo
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn_modify.do")
	public String pohangTpTaskReqstPartcptn_modify(@ModelAttribute("searchVO1") TbSdrsComListVO searchVO, TbPartcptnVO tbPartcptnVO, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		tbPartcptnService.modifyTbPartcptn_S(tbPartcptnVO);
		model.addAttribute("searchVO", tbPartcptnVO);

		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(tbPartcptnVO.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);

		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());
		
		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do";
	}

	/**
	 * @Method Name : pohangTpTaskReqstPartcptn_delete
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 5.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 진행과제 - 참여률 삭제
	 * @param vo
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn_delete.do")
	public String pohangTpTaskReqstPartcptn_delete(@ModelAttribute("searchVO1") TbSdrsComListVO searchVO, TbPartcptnVO tbPartcptnVO, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		tbPartcptnService.deleteTbPartcptn_S(tbPartcptnVO);
		model.addAttribute("searchVO", tbPartcptnVO);

		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(tbPartcptnVO.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		
		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstPartcptn.do";
	}

	/**
	 * 조직도 팝업
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstUserPopup.do")
	public String pohangTpTaskReqstUserPopup(TbPartcptnVO searchVO, ModelMap model) throws Exception {
	
		/** 페이징 처리 */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		int totCnt = tbPartcptnService.selectPopupTbPartcptn_cnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		
		List<TbPartcptnVO> partcptnList = tbPartcptnService.selectPopupTbPartcptn_S(searchVO);
		model.addAttribute("partcptnList", partcptnList);
		model.addAttribute("searchVO", searchVO);
		
		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstUserPopup";
	}

	
	/**
	  * @Method Name : bsnsplancViewCheckAuth
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 11. 2.
	  * @변경이력 : 
	  * @Method 설명 : 조직도 팝업 - ajax
	  * @param bsnspblancVO
	  * @param model
	  * @return
	  * @throws Exception
	  */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/selectPopupTbPartcptn.do")
	public String SelectPopupTbPartcptn_S(TbPartcptnVO tbPartcptnVO, ModelMap model) throws Exception {
		
		
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(tbPartcptnVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(tbPartcptnVO.getPageUnit());
		paginationInfo.setPageSize(tbPartcptnVO.getPageSize());

		tbPartcptnVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		tbPartcptnVO.setLastIndex(paginationInfo.getLastRecordIndex());
		tbPartcptnVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		int totCnt = tbPartcptnService.selectPopupTbPartcptn_lastList_cnt(tbPartcptnVO);
		paginationInfo.setTotalRecordCount(totCnt);
		List<?> partcptnList = tbPartcptnService.selectPopupTbPartcptn_lastList(tbPartcptnVO);
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("partcptnList", partcptnList);
		model.addAttribute("searchVO", tbPartcptnVO);
		
		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstUserPopup";

	}
	
}