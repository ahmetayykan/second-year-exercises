import java.util.ArrayList;
import java.util.Iterator;

public class Student {
    private String name;
    private int stdnum;
    private ArrayList<Course> courseList= new ArrayList<>();
    
    public void addCourse(Course c) {
      if(!courseList.contains(c)) {
           courseList.add(c);
           c.getStudentList().add(this);
         }
      else
    	  System.out.println("Error! " + this.name +"(" + this.stdnum + ")" + " is already Selected " + c.getName());
    }
    
    public void displaySelectedCourses() {
    	System.out.println("     Name:" + this.name + " Stunum:" + this.stdnum);
    	System.out.println("# of selected Courses:"+ courseList.size() );
    	Iterator<Course> it=courseList.iterator();
    	while(it.hasNext()) {
    	    Course c=it.next();
    		System.out.println(c.getName()+" Instructor:"+ c.getInstructor().getName());
       	}
    	System.out.println("------------------------------------------------------------");
    }
    
    Student(String name,int stdnum) {
    	this.name=name;
    	this.stdnum=stdnum;
    }

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public int getStdnum() {
		return stdnum;
	}

	public void setStdnum(int stdnum) {
		this.stdnum = stdnum;
	}

	public ArrayList<Course> getCourseList() {
		return courseList;
	}
}
