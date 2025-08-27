package egovframework.com.sppartners.adb.web;

import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.MessageSource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.adb.service.AdbNcrdService;
import egovframework.com.sppartners.adb.vo.AdbNcrd;

@Controller
public class AdbNcrdController {
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "adbNcrdService")
	private AdbNcrdService adbNcrdService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	@Resource(name = "messageSource")
	private MessageSource messageSource;

	/**
	 * 명함 사용자 등록
	 * 
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/insertAdbNcrd.do")
	public ModelAndView insertAdbNcrd(
			@ModelAttribute("adbNcrd") AdbNcrd adbNcrd,
			BindingResult bindingResult) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		beanValidator.validate(adbNcrd, bindingResult);
		if (bindingResult.hasErrors()) {
			FieldError error = bindingResult.getFieldError();
			mav.addObject(
					"fail",
					messageSource.getMessage(error.getCode(),
							error.getArguments(), "", Locale.getDefault()));
			return mav;
		}
		adbNcrdService.insertAdbNcrd(adbNcrd);
		mav.addObject("result", new Gson().toJson(adbNcrd));
		return mav;
	}

	/**
	 * 개인(명함) 사용자 수정
	 * 
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/updateAdbNcrd.do")
	public ModelAndView updateAdbNcrd(
			@ModelAttribute("adbNcrd") AdbNcrd adbNcrd,
			BindingResult bindingResult) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		beanValidator.validate(adbNcrd, bindingResult);
		if (bindingResult.hasErrors()) {
			FieldError error = bindingResult.getFieldError();
			mav.addObject(
					"fail",
					messageSource.getMessage(error.getCode(),
							error.getArguments(), "", Locale.getDefault()));
			return mav;
		}
		adbNcrdService.updateAdbNcrd(adbNcrd);
		return mav;
	}

	/**
	 * 명함 공유
	 * 
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/cnrsAdbNcrd.do", produces = "application/json; charset=utf8")
	public String cnrsAdbNcrd(@ModelAttribute("adbNcrd") AdbNcrd adbNcrd)
			throws Exception {
		return new Gson().toJson(adbNcrdService.cnrsAdbNcrd(adbNcrd));
	}

	/**
	 * 명함 공유 화면
	 * 
	 * @param adbNcrd
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectNcrdListPopup.do")
	public String selectNcrdListPopup(
			@ModelAttribute("adbNcrd") AdbNcrd adbNcrd, ModelMap model)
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
		model.addAttribute("ncrdId", adbNcrd.getNcrdId());
		return "egovframework/sppartners/adb/addressBookNcrdListPopup";
	}

	/**
	 * 개인(명함) 엑셀 파일.
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/ncrd/excel.do")
	public ModelAndView adbNcrdExcel() throws Exception {
		AdbNcrd adbNcrd = new AdbNcrd();
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("adbNcrd", adbNcrdService.selectAdbNcrdListExcel(adbNcrd));
		return new ModelAndView("adbNcrdExcelView", "adbNcrdMap", map);
	}
}
