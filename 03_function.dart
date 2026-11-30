
//03

// String greet(String name, int age){
//   return 'Hi $name, age $age ';
// }


String greet({
  required name,
  int age = 18
})=> 'Hi $name, age $age';

void main(){
  // print(greet('Chanon', 21));
  // print(greet('Kritsakorn', 25));
  greet(name: 'Chanom', age: 21);
}