package egovframework.com.sppartners.bndt.web;

import java.util.HashMap;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.bndt.service.BndtService;
import egovframework.com.sppartners.bndt.vo.Bndt;
import egovframework.com.sppartners.bndt.vo.BndtVO;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 당직 관리 컨트롤러.
 */
@Controller
@RequestMapping("/sppartners/bndt")
public class BndtController {

	@Resource(name = "bndtService")
	private BndtService bndtService;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	/**
	 * 목록 조회.
	 */
	@RequestMapping("/list.do")
	public ModelAndView selectList(@ModelAttribute BndtVO bndtVO)
			throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/bndt/list");

		/* 페이징 */
		bndtVO.setPageSize(propertiesService.getInt("pageSize"));
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(bndtVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(bndtVO.getPageUnit());
		paginationInfo.setPageSize(bndtVO.getPageSize());

		bndtVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		bndtVO.setLastIndex(paginationInfo.getLastRecordIndex());
		bndtVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = bndtService.selectTotCnt(bndtVO);
		paginationInfo.setTotalRecordCount(totCnt);

		mav.addObject("paginationInfo", paginationInfo);
		mav.addObject("bndtList", bndtService.selectList(bndtVO));
		return mav;
	}

	/**
	 * 당직 명령 등록 폼.
	 */
	@RequestMapping("/insertBndtForm.do")
	public ModelAndView insertBndtForm() throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/bndt/insert");
		mav.addObject("bndt", new Bndt());
		return mav;
	}

	/**
	 * 당직 명령 등록.
	 */
	@RequestMapping("/insertBndt.do")
	public ModelAndView insertBndt(@ModelAttribute Bndt bndt) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		bndtService.insertBndt(bndt);
		mav.addObject("success", true);
		return mav;
	}

	/**
	 * 당직 명령 수정 폼.
	 */
	@RequestMapping("/updateForm.do")
	public ModelAndView updateForm(String bndtId) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/bndt/update");
		mav.addObject("bndt", bndtService.selectBndt(bndtId));
		return mav;
	}

	/**
	 * 당직 명령 수정.
	 */
	@RequestMapping("/updateBndt.do")
	public ModelAndView updateBndt(@ModelAttribute Bndt bndt) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", bndtService.updateBndt(bndt));
		return mav;
	}

	/**
	 * 당직 명령 수정 (관리자).
	 */
	@RequestMapping("/updateAdminBndt.do")
	public ModelAndView updateAdminBndt(@ModelAttribute Bndt bndt) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", bndtService.updateAdminBndt(bndt));
		return mav;
	}

	/**
	 * 당직 수행 등록 폼.
	 */
	@RequestMapping("/requstForm.do")
	public ModelAndView requstForm(String bndtId) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/bndt/requst");
		mav.addObject("bndt", bndtService.selectBndt(bndtId));
		return mav;
	}

	/**
	 * 당직 수행 등록.
	 */
	@RequestMapping("/requst.do")
	public ModelAndView requst(@ModelAttribute Bndt bndt) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", bndtService.requstBndt(bndt));
		return mav;
	}

	/**
	 * 당직 결재 등록.
	 */
	@RequestMapping("/confmBndt.do")
	public ModelAndView confmBndt(@ModelAttribute Bndt bndt) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", bndtService.confmBndt(bndt));
		return mav;
	}

	/**
	 * 당직 반려.
	 */
	@RequestMapping("/returnBndt.do")
	public ModelAndView returnBndt(String bndtId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", bndtService.returnBndt(bndtId));
		return mav;
	}

	/**
	 * 당직 명령 삭제.
	 */
	@RequestMapping("/deleteBndt.do")
	public ModelAndView deleteBndt(String bndtId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", bndtService.deleteBndt(bndtId));
		return mav;
	}

	/**
	 * 팀장조회.
	 */
	@RequestMapping("/selectTimhder.do")
	public ModelAndView selectTimhder(String charger) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("esntlId", bndtService.selectTimhder(charger));
		return mav;
	}

	/**
	 * 상세 조회.
	 */
	@RequestMapping("/select.do")
	public ModelAndView select(String bndtId) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/bndt/detail");
		mav.addObject("bndt", bndtService.selectBndt(bndtId));
		return mav;
	}

	/**
	 * 조직도 팝업.
	 */
	@RequestMapping("/org.do")
	public ModelAndView org() throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/bndt/org");
		return mav;
	}

	/**
	 * 조직도 팝업 (수행자).
	 */
	@RequestMapping("/orgExcUser.do")
	public ModelAndView orgExcUser() throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/bndt/orgExcUser");
		return mav;
	}

	/**
	 * 엑셀 다운로드.
	 */
	@RequestMapping("/excel.do")
	public ModelAndView excel(@ModelAttribute BndtVO bndtVO) throws Exception {
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("bndtList", bndtService.selectListExcel(bndtVO));
		return new ModelAndView("bndtExcelView", "bndtMap", map);
	}

	/**
	 * 담당자 조회 / 담당자 대리결재자 체크
	 * @param VcatnCreatVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/selectApprovalChargerCheck.do")
	public ModelAndView selectApprovalChargerCheck(String bndtId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		BndtVO bndtVO = new BndtVO();
		bndtVO.setBndtId(bndtId);

		mav.addObject("selectChargerCheckList", bndtService.selectChargerCheckList(bndtVO));
		return mav;
	}
	
	/**
	 * 팀장 및 부서장 조회 / 팀장 및 부서장 대리결재자 체크
	 * @param VcatnCreatVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/selectApprovalCheck.do")
	public ModelAndView selectApprovalCheck(String bndtId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		
		BndtVO bndtVO = new BndtVO();
		bndtVO.setBndtId(bndtId);
		
		mav.addObject("selectCheckList", bndtService.selectCheckList(bndtVO));
		return mav;
	}
}
