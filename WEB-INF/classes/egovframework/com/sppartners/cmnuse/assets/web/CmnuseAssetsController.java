package egovframework.com.sppartners.cmnuse.assets.web;

import java.util.HashMap;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.cmnuse.assets.service.AssetsHist;
import egovframework.com.sppartners.cmnuse.assets.service.AssetsHistVO;
import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssets;
import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssetsService;
import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssetsVO;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 개요 - 공용자산에 대한 controller 클래스를 정의한다.
 * 
 * 상세내용 - 공용자산에 대한 등록, 수정, 삭제, 조회 기능을 제공한다.
 * 
 * @author hmson
 * @version 1.0
 *
 */

@Controller
public class CmnuseAssetsController {
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "cmnuseAssetsService")
	private CmnuseAssetsService cmnuseAssetsService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	/**
	 * 공용자산 목록을 조회한다.
	 * 
	 * @param cmnuseAssetsVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/cmnuse/assets/selectCmnuseAssetsList.do")
	public String selectCmnuseAssetsList(
			@ModelAttribute("cmnuseAssetsVO") CmnuseAssetsVO cmnuseAssetsVO, 
			ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		/** paging */
		PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(cmnuseAssetsVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(cmnuseAssetsVO.getPageUnit());
		paginationInfo.setPageSize(cmnuseAssetsVO.getPageSize());

		cmnuseAssetsVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		cmnuseAssetsVO.setLastIndex(paginationInfo.getLastRecordIndex());
		cmnuseAssetsVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());

		int totCnt = cmnuseAssetsService.selectCmnuseAssetsListTotCnt(cmnuseAssetsVO);
		paginationInfo.setTotalRecordCount(totCnt);

		model.addAttribute("paginationInfo", paginationInfo);
		model.addAttribute("cmnuseAssetsList", cmnuseAssetsService.selectCmnuseAssetsList(cmnuseAssetsVO));
		return "egovframework/sppartners/cmnuse/assets/cmnuseAssetsList";
	}

	/**
	 * 공용자산 상세정보를 조회한다.
	 * 
	 * @param cmnuseAssetsVO
	 * @param cmnuseAssets
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/cmnuse/assets/selectCmnuseAssets.do")
	public String selectCmnuseAssets(
			@ModelAttribute("cmnuseAssetsVO") CmnuseAssetsVO cmnuseAssetsVO,
			@ModelAttribute("assetsHist") AssetsHist assetsHist, ModelMap model)
			throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		model.addAttribute("cmnuseAssets", cmnuseAssetsService.selectCmnuseAssets(cmnuseAssetsVO));
		return "egovframework/sppartners/cmnuse/assets/cmnuseAssetsDetail";
	}

	/**
	 * 공용자산 등록 화면으로 이동한다.
	 * 
	 * @param cmnuseAssetsVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/cmnuse/assets/insertViewCmnuseAssets.do")
	public String insertViewCmnuseAssets(@ModelAttribute("cmnuseAssets") CmnuseAssetsVO cmnuseAssetsVO, Model model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		return "egovframework/sppartners/cmnuse/assets/cmnuseAssetsRegist";
	}

	/**
	 * 공용자산 정보를 신규로 등록한다.
	 * 
	 * @param cmnuseAssets
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/cmnuse/assets/insertCmnuseAssets.do")
	public String insertCmnuseAssets(
			@ModelAttribute("cmnuseAssets") CmnuseAssets cmnuseAssets,
			BindingResult bindingResult, ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		beanValidator.validate(cmnuseAssets, bindingResult);
		if (bindingResult.hasErrors()) {
			model.addAttribute("cmnuseAssets", cmnuseAssets);
			return "egovframework/sppartners/cmnuse/assets/cmnuseAssetsRegist";
		}

		cmnuseAssetsService.insertCmnuseAssets(cmnuseAssets);
		return "redirect:/sppartners/cmnuse/assets/selectCmnuseAssetsList.do";
	}

	/**
	 * 공용자산 수정 화면으로 이동한다.
	 * 
	 * @param cmnuseAssets
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/cmnuse/assets/updateViewCmnuseAssets.do")
	public String updateViewCmnuseAssets(
			@ModelAttribute("cmnuseAssets") CmnuseAssets cmnuseAssets,
			ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		model.addAttribute("cmnuseAssets", cmnuseAssetsService.selectCmnuseAssets(cmnuseAssets));
		return "egovframework/sppartners/cmnuse/assets/cmnuseAssetsUpdt";
	}

	/**
	 * 공용자산 정보를 수정한다.
	 * 
	 * @param cmnuseAssets
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/cmnuse/assets/updateCmnuseassets.do")
	public String updateCmnuseassets(
			@ModelAttribute("cmnuseAssets") CmnuseAssets cmnuseAssets,
			BindingResult bindingResult, ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		beanValidator.validate(cmnuseAssets, bindingResult);
		if (bindingResult.hasErrors()) {
			model.addAttribute("cmnuseAssets", cmnuseAssets);
			return "egovframework/sppartners/cmnuse/assets/cmnuseAssetsUpdt";
		}

		cmnuseAssetsService.updatecmnuseAssets(cmnuseAssets);
		return "redirect:/sppartners/cmnuse/assets/selectCmnuseAssetsList.do";
	}

	/**
	 * 공용자산 정보를 삭제한다.
	 * 
	 * @param cmnuseAssets
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/cmnuse/assets/deleteCmnuseAssets.do")
	public String deleteCmnuseAssets(@ModelAttribute("cmnuseAssets") CmnuseAssets cmnuseAssets,Model model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		cmnuseAssetsService.deleteCmnuseAssets(cmnuseAssets);
		return "redirect:/sppartners/cmnuse/assets/selectCmnuseAssetsList.do";
	}

	@RequestMapping(value = "/sppartners/cmnuse/assets/insertViewAssetsHist.do")
	public String insertViewAssetsHist(@ModelAttribute("assetsHist") AssetsHistVO assetsHistVO,Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		return "egovframework/sppartners/cmnuse/assets/assetsHistRegist";
	}

	@ResponseBody
	@RequestMapping(value = "/sppartners/cmnuse/assets/selectAssetsHistList.do", produces = "application/json; charset=utf8")
	public String selectAssetsHistList(@ModelAttribute("assetsHist") AssetsHistVO assetsHistVO) throws Exception {
		Gson gson = new Gson();
		String result = gson.toJson(cmnuseAssetsService.selectAssetsHistList(assetsHistVO));
		return result;
	}

	@ResponseBody
	@RequestMapping(value = "/sppartners/cmnuse/assets/insertAssetsHist.do")
	public String insertAssetsHist(
			@ModelAttribute("assetsHist") AssetsHist assetsHist,
			BindingResult bindingResult) throws Exception {

		beanValidator.validate(assetsHist, bindingResult);
		if (bindingResult.hasErrors()) {
			return new Gson().toJson("fail");
		}

		cmnuseAssetsService.insertAssetsHist(assetsHist);
		return new Gson().toJson("success");
	}

	@ResponseBody
	@RequestMapping(value = "/sppartners/cmnuse/assets/updateAssetsHist.do")
	public String updateAssetsHist(
			@ModelAttribute("assetsHist") AssetsHist assetsHist,
			BindingResult bindingResult) throws Exception {

		beanValidator.validate(assetsHist, bindingResult);
		if (bindingResult.hasErrors()) {
			return new Gson().toJson("fail");
		}

		cmnuseAssetsService.updateAssetsHist(assetsHist);
		return new Gson().toJson("success");
	}

	@ResponseBody
	@RequestMapping(value = "/sppartners/cmnuse/assets/deleteAssetsHist.do")
	public String deleteAssetsHist(@ModelAttribute("assetsHist") AssetsHist assetsHist) throws Exception {
		cmnuseAssetsService.deleteAssetsHist(assetsHist);
		return new Gson().toJson("success");
	}

	/**
	 * 엑셀 다운로드
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/cmnuse/assets/cmnuAssetsExcel.do")
	public ModelAndView cmnuAssetsExcel() throws Exception {
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("cmnuseAssets", cmnuseAssetsService.cmnuAssetsExcel());
		return new ModelAndView("cmnuseAssetsExcelView", "cmnuseAssetsMap", map);
	}
}
