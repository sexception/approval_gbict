package egovframework.com.sppartners.mail.web;

import java.nio.charset.Charset;

import javax.annotation.Resource;

import org.springframework.http.converter.StringHttpMessageConverter;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.client.RestTemplate;

import com.google.gson.Gson;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.mail.vo.Webmail;

@Controller
public class WebmailController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	/**
	 * 웹메일 이동.
	 * 
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/webmail/webmail.do")
	public String main(ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		return "egovframework/pohangTP/webmail/webmail";
	}

	/**
	 * 메일 보내기
	 * 
	 * @param webmail
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/webmail/sendMail.do")
	public String sendMail(@ModelAttribute("webmail") Webmail webmail,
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
		return "egovframework/pohangTP/webmail/sendmail";
	}

	/**
	 * 새메일 개 수 가져오기
	 * 
	 * @return
	 */
	@ResponseBody
	@RequestMapping(value = "/pohangTp/webmail/newMailCount.do", produces = "application/json; charset=utf8")
	public String newMailCount() {
		try {
//			RestTemplate rt = new RestTemplate();
//			LoginVO loginUser = (LoginVO) EgovUserDetailsHelper
//					.getAuthenticatedUser();
//			StringBuffer url = new StringBuffer();
//			url.append(EgovProperties.getProperty("webmail.count"));
//			url.append("?user_account=").append(loginUser.getSystemMail());
//			String newMailCount = rt.getForObject(url.toString(), String.class);
//			return new Gson().toJson(newMailCount);
			return new Gson().toJson("0");
		} catch (Exception e) {
			return new Gson().toJson("error");
		}
	}

	/**
	 * 새메일 목록 조회
	 * 
	 * @return
	 */
	@ResponseBody
	@RequestMapping(value = "/pohangTp/webmail/newMailList.do", produces = "application/json; charset=utf8")
	public String newMailList() {
		try {
//			RestTemplate rt = new RestTemplate();
//			rt.getMessageConverters().add(0,
//					new StringHttpMessageConverter(Charset.forName("UTF-8")));
//
//			LoginVO loginUser = (LoginVO) EgovUserDetailsHelper
//					.getAuthenticatedUser();
//			StringBuffer url = new StringBuffer();
//			url.append(EgovProperties.getProperty("webmail.new"));
//			url.append("?userUid=").append(loginUser.getSystemMail());
//			url.append("&mode=notread");
//			url.append("&output=json");
//			return rt.getForObject(url.toString(), String.class);
			return null;
		} catch (Exception e) {
			return new Gson().toJson("error");
		}
	}
}
