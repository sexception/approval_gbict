package egovframework.com.pohangTp.TbSdrs.web;

import java.math.BigDecimal;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBudgetService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBudgetVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstVO;
import egovframework.com.pohangTp.TbSdrs.service.impl.TbSdrsTaskReqstDAO;
import egovframework.rte.fdl.property.EgovPropertyService;

/**
 * @FileName : PohangTPBudgetController.java
 * @Project : gbict
 * @Date : 2016. 8. 9.
 * @작성자 : "JeonHanSeok"
 * @변경이력 :
 * @프로그램 설명 :
 */
@Controller
public class BudgetController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Resource(name = "tbSdrsBudgetService")
	protected TbSdrsBudgetService tbSdrsBudgetService;

	@Resource(name = "tbSdrsTaskReqstDAO")
	TbSdrsTaskReqstDAO tbSdrsTaskReqstDAO;

	@Autowired
	private DefaultBeanValidator beanValidator;
	
	/** taskReqstService */
	@Resource(name = "tbSdrsTaskReqstService")
	protected TbSdrsTaskReqstService tbSdrsTaskReqstService;

	/**
	 * @Method Name : pohangTpTaskReqstBudget
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 9.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 진행과제 - 예산정보 페이지
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do")
	public String pohangTpTaskReqstBudget( @ModelAttribute("searchVO") TbSdrsComListVO searchVO
										 , HttpServletRequest req
										 , ModelMap model) throws Exception {

		TbSdrsBudgetVO vo = new TbSdrsBudgetVO();

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		BigDecimal seq = new BigDecimal(req.getParameter("taskReqstSeq"));
		if (seq != null) {
			vo.setTaskReqstSeq(seq);
		}
		
		BigDecimal taskReqstSeq = searchVO.getTaskReqstSeq();
		
		if(taskReqstSeq != null)
		{
			TbSdrsTaskReqstVO tbSdrsTaskReqstInfo = tbSdrsTaskReqstService.selectTbSdrsTaskReqstInfo(taskReqstSeq);
			model.addAttribute("tbSdrsTaskReqstInfo", tbSdrsTaskReqstInfo);
			
			List<?> tbSdrsRelgOagList = tbSdrsTaskReqstService.selectTbSdrsRelgOagPlnList(taskReqstSeq);
			model.addAttribute("tbSdrsRelgOagList", tbSdrsRelgOagList);
		}

		List<?> budgetList = tbSdrsBudgetService.selectTbSdrsBudget_S(vo);

		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(vo.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);

		model.addAttribute("budgetList", budgetList);
		model.addAttribute("budgetVO", vo);

		return "egovframework/pohangTP/TbSdrs/taskReqst/taskReqstBudget";
	}

	/**
	 * @Method Name : pohangTpTaskReqstBudget_insert
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 9.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 진행과제 - 예산정보 등록
	 * @param vo
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstBudget_insert.do")
	public String pohangTpTaskReqstBudget_insert(@ModelAttribute("searchVO") TbSdrsComListVO searchVO, HttpServletRequest req, TbSdrsBudgetVO vo, ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		tbSdrsBudgetService.insertTbSdrsBudget_S(vo);
		model.addAttribute("taskReqstSeq", vo.getTaskReqstSeq());
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(vo.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		
		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do";
	}

	/**
	 * @Method Name : pohangTpTaskReqstBudget_modify
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 9.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 진행과제 - 예산정보 수정
	 * @param vo
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstBudget_modify.do")
	public String pohangTpTaskReqstBudget_modify(@ModelAttribute("searchVO") TbSdrsComListVO searchVO
												, HttpServletRequest req
												, TbSdrsBudgetVO vo
												, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		tbSdrsBudgetService.modifyTbSdrsBudget_S(vo);
		model.addAttribute("taskReqstSeq", vo.getTaskReqstSeq());
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(vo.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);
		
		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());

		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do";
	}

	/**
	 * @Method Name : pohangTpTaskReqstBudget_delete
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 9.
	 * @변경이력 :
	 * @Method 설명 : 연구성과 진행과제 - 예산정보 삭제
	 * @param vo
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTP/TbSdrs/taskReqst/taskReqstBudget_delete.do")
	public String pohangTpTaskReqstBudget_delete(@ModelAttribute("searchVO") TbSdrsComListVO searchVO
												, HttpServletRequest req
												, TbSdrsBudgetVO vo
												, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "forward:/pohangTp/login.do";
		}

		tbSdrsBudgetService.deleteTbSdrsBudget_S(vo);
		model.addAttribute("taskReqstSeq", vo.getTaskReqstSeq());
		TbSdrsComListVO tbSdrsComListVO = tbSdrsTaskReqstDAO.selectTbSdrsComList(vo.getTaskReqstSeq());
		model.addAttribute("tbSdrsComListVO", tbSdrsComListVO);

		model.addAttribute("taskReqstSeq", searchVO.getTaskReqstSeq());
		model.addAttribute("pageTp", searchVO.getPageTp());
		model.addAttribute("pageUnit", searchVO.getPageUnit());
		model.addAttribute("pageIndex", searchVO.getPageIndex());
		model.addAttribute("searchCondition2", searchVO.getSearchCondition2());
		model.addAttribute("searchCondition", searchVO.getSearchCondition());
		model.addAttribute("searchKeyword", searchVO.getSearchKeyword());
		
		return "redirect:/pohangTP/TbSdrs/taskReqst/taskReqstBudget.do";
	}

}
