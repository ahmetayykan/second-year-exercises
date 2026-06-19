import java.util.ArrayList;
import java.util.Iterator;

public class Course {
    private String name;
    private ArrayList<Student> studentList=new ArrayList<>(25);
    private Faculty instructor;
    
    Course(String name){
    	this.name=name;
    }

  public void displayList()
  {
   System.out.println("***************   "+this.name+" Enrolled List ***************");
   System.out.println("# of enrolled Students:"+studentList.size() );
   Iterator<Student> it=studentList.iterator();
   while(it.hasNext()) {
       Student s=it.next();
	   System.out.println(s.getName()+" "+s.getStdnum());
    }
    System.out.println("------------------------------------------------------------");
  }
  
	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public ArrayList<Student> getStudentList() {
		return studentList;
	}


	public Faculty getInstructor() {
		return instructor;
	}

	public void setInstructor(Faculty instructor) {
		this.instructor = instructor;
	}
    
}
