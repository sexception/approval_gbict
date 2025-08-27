package egovframework.com.sppartners.rep.week.service;

import java.io.Serializable;

/**
 * 주간업무보고에 대한 model 클래스를 정의한다.
 *
 * @author 임종호
 * @since 2018. 4. 4.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2018. 4. 4.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class WeeklyReport implements Serializable {
	/** 주간업무보고ID */
	private String wrId;

	/** 년도 */
	private String wrYear;

	/** 월 */
	private String wrMonth;

	/** 주차 */
	private String wrWeek;

	/** 등록일시 */
	private String wrRegDate;

	/** 보고자ID */
	private String wrWriterId;

	public String getWrId() {
		return wrId;
	}

	public void setWrId(String wrId) {
		this.wrId = wrId;
	}

	public String getWrYear() {
		return wrYear;
	}

	public void setWrYear(String wrYear) {
		this.wrYear = wrYear;
	}

	public String getWrMonth() {
		return wrMonth;
	}

	public void setWrMonth(String wrMonth) {
		this.wrMonth = wrMonth;
	}

	public String getWrWeek() {
		return wrWeek;
	}

	public void setWrWeek(String wrWeek) {
		this.wrWeek = wrWeek;
	}

	public String getWrRegDate() {
		return wrRegDate;
	}

	public void setWrRegDate(String wrRegDate) {
		this.wrRegDate = wrRegDate;
	}

	public String getWrWriterId() {
		return wrWriterId;
	}

	public void setWrWriterId(String wrWriterId) {
		this.wrWriterId = wrWriterId;
	}
}
