package egovframework.com.eplatform.gscc.web;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;

import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoService;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoDefaultVO;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoVO;

/**
 * @Class Name : TbCompanyinfoController.java
 * @Description : TbCompanyinfo Controller class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160615
 * @version 1.0
 * @see Copyright (C) All right reserved.
 */

@Controller
@SessionAttributes(types = TbCompanyinfoVO.class)
public class TbCompanyinfoController {

	@Resource(name = "tbCompanyinfoService")
	private TbCompanyinfoService tbCompanyinfoService;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Resource(name = "SubWidthReplace")
	SubWidthReplace subWidthReplace;

	/**
	 * tb_companyinfo 목록을 조회한다. (pageing)
	 * 
	 * @param searchVO
	 *            - 조회할 정보가 담긴 TbCompanyinfoDefaultVO
	 * @return "/tbCompanyinfo/TbCompanyinfoList"
	 * @exception Exception
	 */
	@RequestMapping(value = "/eplatform/gscc/context/companylist.do")
	public String selectTbCompanyinfoList(@ModelAttribute("searchVO") TbCompanyinfoDefaultVO searchVO, ModelMap model) throws Exception {

		/** EgovPropertyService.sample */
		searchVO.setPageUnit(propertiesService.getInt("pageUnit"));
		searchVO.setPageSize(propertiesService.getInt("pageSize"));

		/** pageing */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		List<TbCompanyinfoVO> tbCompanyinfoList = tbCompanyinfoService.selectTbCompanyinfoList(searchVO);

		model.addAttribute("resultList", tbCompanyinfoList);

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();

		int totCnt = tbCompanyinfoService.selectTbCompanyinfoListTotCnt(searchVO);
		paginationInfo.setTotalRecordCount(totCnt);
		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("isAuth", isAuthenticated);
		model.addAttribute("tbCompanyinfoVO", new TbCompanyinfoVO());
		
		return "egovframework/eplatform/gscc/context/companylist";
		
	}

	@RequestMapping("/eplatform/gscc/context/addTbCompanyinfoView.do")
	public String addTbCompanyinfoView(@ModelAttribute("searchVO") TbCompanyinfoDefaultVO searchVO, Model model) throws Exception {
		TbCompanyinfoVO tbCompanyinfoVO = new TbCompanyinfoVO();
		tbCompanyinfoVO.setModify("N");
		
		model.addAttribute("tbCompanyinfoVO", tbCompanyinfoVO);
		return "/egovframework/eplatform/gscc/context/companyWrite";
	}

	@RequestMapping("/eplatform/gscc/context/startModify.do")
	public String startModify(@ModelAttribute("tbCompanyinfoVO") TbCompanyinfoVO tbCompanyinfoVO, Model model) throws Exception {

		tbCompanyinfoVO = tbCompanyinfoService.selectTbCompanyinfo(tbCompanyinfoVO);
		tbCompanyinfoVO.setModify("Y");
		model.addAttribute("tbCompanyinfoVO", tbCompanyinfoVO);
		return "/egovframework/eplatform/gscc/context/companyWrite";
	}

	@RequestMapping("/eplatform/gscc/context/selectCompanyinfoView.do")
	public String selectCompanyinfoView(@ModelAttribute("tbCompanyinfoVO") TbCompanyinfoVO tbCompanyinfoVO, Model model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		model.addAttribute("isAuth", isAuthenticated);
		model.addAttribute("tbCompanyinfoVO", tbCompanyinfoService.selectTbCompanyinfo(tbCompanyinfoVO));
		return "/egovframework/eplatform/gscc/context/companylistView";
	}

	@RequestMapping("/eplatform/gscc/context/addTbCompanyinfo.do")
	public String addTbCompanyinfo(TbCompanyinfoVO tbCompanyinfoVO, @ModelAttribute("searchVO") TbCompanyinfoDefaultVO searchVO, SessionStatus status) throws Exception {

		long cid = tbCompanyinfoService.selectTbCompanyinfoID();

		tbCompanyinfoVO.setCid(BigDecimal.valueOf(cid));
		tbCompanyinfoService.insertTbCompanyinfo(tbCompanyinfoVO);
		status.setComplete();
		return "forward:/eplatform/gscc/context/companylist.do";
	}

	@RequestMapping("/tbCompanyinfo/updateTbCompanyinfoView.do")
	public String updateTbCompanyinfoView(@RequestParam("companynm") java.lang.String companynm, @ModelAttribute("searchVO") TbCompanyinfoDefaultVO searchVO, Model model) throws Exception {
		TbCompanyinfoVO tbCompanyinfoVO = new TbCompanyinfoVO();
		tbCompanyinfoVO.setCompanynm(companynm);
		// 변수명은 CoC 에 따라 tbCompanyinfoVO
		model.addAttribute(selectTbCompanyinfo(tbCompanyinfoVO, searchVO));
		return "/tbCompanyinfo/TbCompanyinfoRegister";
	}

	@RequestMapping("/tbCompanyinfo/selectTbCompanyinfo.do")
	public @ModelAttribute("tbCompanyinfoVO") TbCompanyinfoVO selectTbCompanyinfo(TbCompanyinfoVO tbCompanyinfoVO, @ModelAttribute("searchVO") TbCompanyinfoDefaultVO searchVO) throws Exception {
		return tbCompanyinfoService.selectTbCompanyinfo(tbCompanyinfoVO);
	}

	@RequestMapping("/eplatform/gscc/context/modifyCompanyinfo.do")
	public String updateTbCompanyinfo(TbCompanyinfoVO tbCompanyinfoVO, @ModelAttribute("searchVO") TbCompanyinfoDefaultVO searchVO, SessionStatus status) throws Exception {
		tbCompanyinfoService.updateTbCompanyinfo(tbCompanyinfoVO);
		status.setComplete();
		return "forward:/eplatform/gscc/context/companylist.do";
	}

	@RequestMapping("/eplatform/gscc/context/deleteCompany.do")
	public String deleteTbCompanyinfo(TbCompanyinfoVO tbCompanyinfoVO, @ModelAttribute("searchVO") TbCompanyinfoDefaultVO searchVO, SessionStatus status) throws Exception {
		tbCompanyinfoService.deleteTbCompanyinfo(tbCompanyinfoVO);
		status.setComplete();
		return "forward:/eplatform/gscc/context/companylist.do";
	}

}
