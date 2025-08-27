package egovframework.com.sppartners.efd.service;

import java.util.List;

/**
 * 결재정보에 대한 VO 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 11.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 11.  임종호         최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class SanctnVO extends Sanctn {
	
	/** 결재자 라인 리스트 */
	private List<SanctnerLnVO> sanctnerLnList;

	public List<SanctnerLnVO> getSanctnerLnList() {
		return sanctnerLnList;
	}

	public void setSanctnerLnList(List<SanctnerLnVO> sanctnerLnList) {
		this.sanctnerLnList = sanctnerLnList;
	}
}
