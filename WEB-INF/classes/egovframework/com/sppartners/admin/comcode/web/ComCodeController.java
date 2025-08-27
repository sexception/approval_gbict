package egovframework.com.sppartners.admin.comcode.web;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springmodules.validation.commons.DefaultBeanValidator;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.admin.comcode.service.ComCodeService;
import egovframework.com.sppartners.admin.comcode.vo.ComCode;
import egovframework.com.sppartners.admin.comcode.vo.ComCodeVO;
import egovframework.rte.fdl.property.EgovPropertyService;

/**
 * 관리자 공통코드에 대한 controller 클래스를 정의한다.
 * 
 * @author 한성징
 * @since 2016. 10. 25.
 * @version 1.0
 * @see <pre>
 * << 개정이력(Modification Information) >>
 * 
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 25.  한성진         최초 생성
 *
 * </pre>
 */
@Controller
public class ComCodeController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	@Resource(name = "comCodeService")
	private ComCodeService comCodeService;

	@RequestMapping(value = "/admin/loginaccess/loginAccessList.do")
	public String selectLoginAccessList(
			@ModelAttribute("comCodeVO") ComCodeVO comCodeVO, Model model)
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
		// 사용자 로그인 정보
		// LoginVO user = (LoginVO)
		// EgovUserDetailsHelper.getAuthenticatedUser();

		model.addAttribute("loginAccess", comCodeService.selectLoginAccessList(comCodeVO));

		return "egovframework/sppartners/admin/loginaccess/loginAccessList";
	}
	
	@RequestMapping(value = "/admin/loginaccess/loginAccessUpdt.do")
	public String updateLoginAccessUpdt(
		@ModelAttribute("comCodeVO") ComCodeVO comCodeVO, Model model) throws Exception {

		/*beanValidator.validate(comCode, bindingResult);
		if (bindingResult.hasErrors()) {
			model.addAttribute("comCode", comCode);
			return "egovframework/sppartners/admin/comcode/comCodeUpdt";
		}*/

		comCodeService.updateLoginAccess(comCodeVO);
		return "redirect:/admin/loginaccess/loginAccessList.do";
	}
	
	/**
	 * 공통코드상세 목록 조회
	 * 
	 * @param cnsulVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/admin/comcode/ComCodeDetailList.do")
	public String selectComCodeDetailList(
			@ModelAttribute("comCodeVO") ComCodeVO comCodeVO, Model model)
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
		// 사용자 로그인 정보
		// LoginVO user = (LoginVO)
		// EgovUserDetailsHelper.getAuthenticatedUser();

		model.addAttribute("codeDetailList", comCodeService.selectComCodeDetailList(comCodeVO));

		return "egovframework/sppartners/admin/comcode/comCodeList";
	}

	/**
	 * 공통코드상세 조회
	 * 
	 * @param comCode
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/admin/comcode/selectComCodeDetail.do")
	public String selectComCodeDetail(
			@ModelAttribute("comCodeVO") ComCodeVO comCodeVO, Model model)
			throws Exception {
		model.addAttribute("comCodeVO",
				comCodeService.selectComCodeDetail(comCodeVO));
		return "egovframework/sppartners/admin/comcode/comCodeDetail";
	}

	/**
	 * 공통코드상세 등록 화면으로 이동
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/admin/comcode/insertViewComCodeDetail.do")
	public String insertViewComCodeDetail(
			@ModelAttribute("comCode") ComCode comCode, Model model)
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

		model.addAttribute("comClCodeList",
				comCodeService.selectComClCodeList());
		model.addAttribute("comCodeList",
				comCodeService.selectComCodeList());
		return "egovframework/sppartners/admin/comcode/comCodeRegist";
	}

	/**
	 * 공통코드상세 등록
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/admin/comcode/insertComCodeDetail.do")
	public String insertComCodeDetail(
			@ModelAttribute("comCode") ComCode comCode,
			BindingResult bindingResult, Model model) throws Exception {

		beanValidator.validate(comCode, bindingResult);
		if (bindingResult.hasErrors()) {
			model.addAttribute("comCode", comCode);
			return "egovframework/sppartners/admin/comcode/comCodeRegist";
		}

		comCodeService.insertComCodeDetail(comCode);
		return "redirect:/admin/comcode/ComCodeDetailList.do";
	}

	/**
	 * 공통코드상세 수정 화면으로 이동
	 * 
	 * @param comCodeVO
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/admin/comcode/updateViewComCodeDetail.do")
	public String updateViewComCodeDetail(
			@ModelAttribute("comCode") ComCode comCode, Model model)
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

		model.addAttribute("comCode",
				comCodeService.selectComCodeDetail(comCode));
		return "egovframework/sppartners/admin/comcode/comCodeUpdt";
	}

	/**
	 * 공통코드상세 수정
	 * 
	 * @param comCode
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/admin/comcode/updateComCodeDetail.do")
	public String updateComCodeDetail(
			@ModelAttribute("comCode") ComCode comCode,
			BindingResult bindingResult, Model model) throws Exception {

		beanValidator.validate(comCode, bindingResult);
		if (bindingResult.hasErrors()) {
			model.addAttribute("comCode", comCode);
			return "egovframework/sppartners/admin/comcode/comCodeUpdt";
		}

		comCodeService.updateComCodeDetail(comCode);
		return "redirect:/admin/comcode/ComCodeDetailList.do";
	}

	/**
	 * 공통코드상세 삭제
	 * 
	 * @param comCode
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/admin/comcode/deleteComCodeDetail.do")
	public String deleteComCodeDetail(@ModelAttribute("comCode") ComCode comCode)
			throws Exception {
		comCodeService.deleteComCodeDetail(comCode);
		return "redirect:/admin/comcode/ComCodeDetailList.do";
	}
}
