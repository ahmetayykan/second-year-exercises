public class Main {

	public static void main(String[] args) {
		Course oop=new Course("CS201-OOP");
		Course sys=new Course("CS363 SysProg");
		Course python=new Course("Cs101-Python");
		Course dip=new Course("ECE548-DIP");
		Course graphic=new Course("CS451-graphic");
		Course crypt=new Course("CS472-Cryptography");
		Course algorithm=new Course("CS311-Algorithm");
		
		
		Faculty shahram=new Faculty("Shahram Taheri");
		Faculty cesim=new Faculty("Cesim Erten");
		Faculty hilal= new Faculty("Hilal Kazan");
		
		Student s1=new Student("Ali", 22100103);
		Student s2=new Student("Mehmet", 21100132);
		Student s3=new Student("Kemer", 22100199);
		
		shahram.assignCourse(oop);
		shahram.assignCourse(sys);
		shahram.assignCourse(dip);
		
		cesim.assignCourse(python);
		cesim.assignCourse(algorithm);
		
		hilal.assignCourse(crypt);
		hilal.assignCourse(graphic);
		shahram.assignCourse(dip);
		cesim.assignCourse(python);
		
    
    
		s1.addCourse(oop);
		s1.addCourse(sys);
		s1.addCourse(python);
		s1.addCourse(crypt);
		s1.addCourse(graphic);
		s2.addCourse(oop);
		s2.addCourse(sys);
		s2.addCourse(algorithm);
		s3.addCourse(python);
		s3.addCourse(algorithm);
		s3.addCourse(crypt);
		s1.addCourse(graphic);
		s2.addCourse(oop);
		s3.addCourse(crypt);
		
		shahram.displayAssignedCourses();
		cesim.displayAssignedCourses();
		hilal.displayAssignedCourses();
		
		s1.displaySelectedCourses();
		s2.displaySelectedCourses();
		s3.displaySelectedCourses();

		oop.displayList();
		sys.displayList();
		python.displayList();
    	algorithm.displayList();
    	graphic.displayList();
    	crypt.displayList();
	}
}