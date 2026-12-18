public class test {
    public static void main(String[] args) {
        System.out.println("hello");
        A a = new A();
        a.fA();
        B b = new B();
        b.fB();
        C c = new C();
        c.fC();
    }
}

class A {
    void fA() {
        System.out.println("111");
    }
}

class B {
    void fB() {
        System.out.println("222");
    }
}

class C {
    void fC() {
        System.out.println("333");
    }
}