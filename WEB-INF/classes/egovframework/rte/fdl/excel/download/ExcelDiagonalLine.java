package egovframework.rte.fdl.excel.download;

import java.awt.Color;

import org.apache.poi.hssf.usermodel.EscherGraphics;
import org.apache.poi.hssf.usermodel.EscherGraphics2d;
import org.apache.poi.hssf.usermodel.HSSFClientAnchor;
import org.apache.poi.hssf.usermodel.HSSFPatriarch;
import org.apache.poi.hssf.usermodel.HSSFShapeGroup;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;

/*
 * 특정셀에 사선 긋기
 * 예)
 * ExcelDiagonalLine dig = new ExcelDiagonalLine(wb, sheet);
 * dig.setDiagonalLine(
 *		0, //start column
 *		4, //start row 
 *		1, //end column   
 *		6  //end row   
 * );
 */
public class ExcelDiagonalLine {
	
	private HSSFWorkbook wb;
	private HSSFSheet sheet;
	
	public ExcelDiagonalLine(HSSFWorkbook wb, HSSFSheet sheet)
	{
		this.wb    = wb;
		this.sheet = sheet;
	}
	
	public void setDiagonalLine(int strLocX, int strLocY, int endLocX, int endLocY)
	{
		HSSFPatriarch patriarch = this.sheet.createDrawingPatriarch();
	    HSSFClientAnchor a = new HSSFClientAnchor(0, 0, 0, 0, (short) strLocX, strLocY, (short) endLocX, endLocY);
	    HSSFShapeGroup group = patriarch.createGroup(a);
	    group.setCoordinates(0, 0, 320, 276);
	    float verticalPointsPerPixel = a.getAnchorHeightInPoints(this.sheet) / Math.abs(group.getY2() - group.getY1());
	    EscherGraphics g = new EscherGraphics(group, this.wb, Color.black, verticalPointsPerPixel);
	    EscherGraphics2d g2d = new EscherGraphics2d(g);
	    g2d.drawLine(0, 0, 320, 276);
	}
}
