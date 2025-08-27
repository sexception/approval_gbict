package egovframework.com.sppartners.org.efd.web;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import com.google.gson.Gson;

import egovframework.com.sppartners.org.efd.service.OrgEfdService;
import egovframework.com.sppartners.org.user.service.UserService;
import egovframework.com.sppartners.org.user.vo.UserVO;

@Controller
@RequestMapping("/sppartners/org/efd")
public class OrgEfdController {

	@Resource(name = "orgEfdService")
	private OrgEfdService orgEfdService;

	//현재 사용자 정보 가져오기
	@Resource(name = "userService")
	private UserService userService;
	/**	
	 * 완료되지 않은 전자결재 문서 개 수 조회.
	 */
	@ResponseBody
	@RequestMapping(value = "/selectNotComplete.do", produces = "application/json; charset=utf8")
	public String selectNotComplete(String esntlId) throws Exception {
		return new Gson().toJson(orgEfdService.selectNotComplete(esntlId));
	}
	
	/**  
	 * 사용자 팝업창 뛰우기
	 * 
	 * @param esntlId
	 * @throws Exception
	 */
	@RequestMapping(value="/selectViewUser.do")
	public ModelAndView selectViewUser(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView();
		UserVO userVO = userService.selectUser(esntlId);
		mav.addObject("transferList", userVO.getTransferId());
		mav.setViewName("egovframework/sppartners/org/user/popoupManageUserRegist");
		return mav;
	}
}
