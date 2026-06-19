import java.util.ArrayList;
import java.util.Iterator;

public class Faculty {
	   private final String name;
	   //Course[] assignedCourses=new Course[3];
	   ArrayList<Course> assignedCourses= new ArrayList<>(3);
	   
	   public void assignCourse(Course c) {
		   if(!assignedCourses.contains(c)) {
		      assignedCourses.add(c);
		      c.setInstructor(this);
		   }
		   else
			   System.out.println("Error! "+ c.getName()+" is already Assigned to "+ this.name);
	   }
	   
	   public void displayAssignedCourses() {
		   System.out.println("++++++ Instructor:"+this.name+" ++++++");
		   System.out.println("# of Assigned Courses:"+ assignedCourses.size());
		  // Iterator <Course> it = assignedCourses.iterator();
		  // while(it.hasNext())
		  //	   System.out.println(it.next().getName());
		   for(int i=0;i<assignedCourses.size();i++)
			   System.out.println(assignedCourses.get(i).getName());
		   
		   System.out.println("------------------------------------------------------------");
	   }
	   
	   Faculty(String name){
		   this.name=name;
	   }

	public String getName() {
		return name;
	}

 	public ArrayList<Course> getAssignedCourses() {
		return assignedCourses;
	}
	}
