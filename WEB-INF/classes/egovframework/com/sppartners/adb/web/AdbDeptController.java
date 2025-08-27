package egovframework.com.sppartners.adb.web;

import java.util.Locale;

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

import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.adb.service.AdbDeptService;
import egovframework.com.sppartners.adb.vo.AdbDept;
import egovframework.com.sppartners.adb.vo.AdbDeptMvmn;

@Controller
public class AdbDeptController {

	@Resource(name = "adbDeptService")
	private AdbDeptService adbDeptService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	@Resource(name = "messageSource")
	private MessageSource messageSource;

	/**
	 * 상위 부서 조회
	 * 
	 * @param adbDept
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectAdbDeptParentList.do")
	public ModelAndView selectAdbDeptParentList(@ModelAttribute("adbDept") AdbDept adbDept) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("parentDeptList", adbDeptService.selectAdbDeptParentList(adbDept));
		return mav;
	}

	/**
	 * 부서 등록
	 * 
	 * @param adbDept
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/insertAdbDept.do")
	public ModelAndView insertAdbDept(
			@ModelAttribute("adbDept") AdbDept adbDept,
			BindingResult bindingResult) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		beanValidator.validate(adbDept, bindingResult);
		if (bindingResult.hasErrors()) {
			FieldError error = bindingResult.getFieldError();
			mav.addObject(
					"fail",
					messageSource.getMessage(error.getCode(),
							error.getArguments(), "", Locale.getDefault()));
			return mav;
		}
		adbDeptService.insertAdbDept(adbDept);
		mav.addObject("result", new Gson().toJson(adbDept));
		return mav;
	}

	/**
	 * 부서 수정
	 * 
	 * @param adbDept
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/updateAdbDept.do")
	public ModelAndView updateAdbDept(
			@ModelAttribute("adbDept") AdbDept adbDept,
			BindingResult bindingResult) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		beanValidator.validate(adbDept, bindingResult);
		if (bindingResult.hasErrors()) {
			FieldError error = bindingResult.getFieldError();
			mav.addObject(
					"fail",
					messageSource.getMessage(error.getCode(),
							error.getArguments(), "", Locale.getDefault()));
			return mav;
		}
		adbDeptService.updateAdbDept(adbDept);
		return mav;
	}

	/**
	 * 부서이동 내역 화면
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectDeptMvmnPopup.do")
	public String selectDeptMvmnPopup(
			@ModelAttribute("adbDeptMvmn") AdbDeptMvmn adbDeptMvmn)
			throws Exception {
		return "egovframework/sppartners/adb/addressBookDeptMvmnPopup";
	}

	/**
	 * 부서이동 내역 조회
	 * 
	 * @param adbDeptMvmn
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectAdbDeptMvmn.do")
	public ModelAndView selectAdbDeptMvmn(
			@ModelAttribute("adbDeptMvmn") AdbDeptMvmn adbDeptMvmn,
			ModelMap model) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("adbDeptMvmnList",
				adbDeptService.selectAdbDeptMvmnList(adbDeptMvmn));
		return mav;
	}
}
