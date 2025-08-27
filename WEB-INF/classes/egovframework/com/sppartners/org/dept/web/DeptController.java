package egovframework.com.sppartners.org.dept.web;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.org.dept.service.DeptService;
import egovframework.com.sppartners.org.dept.vo.Dept;

@Controller
@RequestMapping("/sppartners/org/dept")
public class DeptController {

	@Resource(name = "deptService")
	private DeptService deptService;

	/**
	 * 부서 트리 목록 조회.
	 */
	@RequestMapping("/selectTreeList.do")
	public ModelAndView selectTreeList(String isDeleteDept) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("treeList", deptService.selectTreeList(isDeleteDept));
		return mav;
	}

	/**
	 * 부서 목록 조회.
	 */
	/*
	 * @RequestMapping("/selectListAll.do") public ModelAndView selectListAll()
	 * throws Exception { ModelAndView mav = new ModelAndView(JSonView.NAME);
	 * mav.addObject("deptList", deptService.selectListAll()); return mav; }
	 */

	/**
	 * 부서 수정폼 이동.
	 */
	@RequestMapping("/updateForm.do")
	public ModelAndView updateForm(String id) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/org/dept/updateForm");
		mav.addObject("dept", deptService.selectDept(id));
		mav.addObject("deptList", deptService.selectListAll());
		return mav;
	}

	/**
	 * 부서 등록폼 이동.
	 */
	@RequestMapping("/insertForm.do")
	public ModelAndView insertForm() throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/org/dept/insertForm");
		mav.addObject("dept", new Dept());
		mav.addObject("deptList", deptService.selectListAll());
		return mav;
	}

	/**
	 * 부서 수정.
	 */
	@RequestMapping("/update.do")
	public ModelAndView update(@ModelAttribute Dept dept) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", deptService.updateDept(dept));
		return mav;
	}

	/**
	 * 부서 등록.
	 */
	@RequestMapping("/insert.do")
	public ModelAndView insert(@ModelAttribute Dept dept) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		deptService.insertDept(dept);
		return mav;
	}

	/**
	 * 부서 삭제.
	 */
	@RequestMapping("/delete.do")
	public ModelAndView delete(String id) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", deptService.deleteDept(id));
		return mav;
	}

	/**
	 * 부서 복원.
	 */
	@RequestMapping("/restore.do")
	public ModelAndView restore(String id) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", deptService.restoreDept(id));
		return mav;
	}
}
