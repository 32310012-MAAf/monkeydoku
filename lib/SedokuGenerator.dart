class SedokuGenerator {
  Set<int> numbers = {1,2,3,4,5,6,7,8,9};
  List<List<int>> genMasterGrid() {
    List<List<int>> mGrid = List.generate(3, (_) => List.filled(3, 0), growable: false,);
    List<int> shuffledNumber = numbers.toList()..shuffle();

    for(int i = 0; i < 3; i++)
      for(int j = 0; j < 3; j++)
        mGrid[i][j] = shuffledNumber.removeLast();

    return mGrid;
  }


  List<List<int>> genNormalGrid({List<List<int>> pGx1 = const [],List<List<int>> pGx2 = const [],List<List<int>> pGy1 =const [],List<List<int>> pGy2 = const []}) {
    List<int> allowed = numbers.toList()..shuffle();
    List<int> forbidden = [0];
    List<int> difference = [0];
    int selectedNum = 0;
    List<List<int>> normalGrid = List.generate(3, (_) => List.filled(3, 0), growable: false,);
    for(int i = 0; i < 3; i++){
      for(int j = 0; j < 3; j++){
        for(int k = 0; k <3; k++){ //forbidden list
        if(pGx1.isNotEmpty)
          forbidden.add(pGx1[i][k]);
        if(pGx2.isNotEmpty)
          forbidden.add(pGx2[i][k]);
        if(pGy1.isNotEmpty)
          forbidden.add(pGy1[k][j]);
        if(pGy2.isNotEmpty)
          forbidden.add(pGy2[k][j]);
        }
      difference = allowed.where((n) => !forbidden.contains(n)).toList();
      if (difference.isEmpty) return []; //suggested by LLM gemini
      selectedNum = difference.removeLast();
      allowed.remove(selectedNum);
      normalGrid[i][j] = selectedNum;
      forbidden.clear();
      }
    }
    return normalGrid;
  }

List<List<int>> gridder(List<List<int>> one,List<List<int>> two,List<List<int>> three, List<List<int>> four,
 List<List<int>> five, List<List<int>> six, List<List<int>> seven, List<List<int>> eight, List<List<int>> nine){
List<List<int>> gigaGrid = List.generate(9, (_) => List.filled(9, 0), growable: false,);

    for(int i = 0; i < 3; i++)
      for(int j = 0; j < 3; j++){
    gigaGrid[i][j] = one[i][j];
    gigaGrid[i][j+3] = two[i][j];
    gigaGrid[i][j+6] = three[i][j];
    gigaGrid[i+3][j] = four[i][j];
    gigaGrid[i+3][j+3] = five[i][j];
    gigaGrid[i+3][j+6] = six[i][j];
    gigaGrid[i+6][j] = seven[i][j];
    gigaGrid[i+6][j+3] = eight[i][j];
    gigaGrid[i+6][j+6] = nine[i][j];
      }
    return gigaGrid;

}

  List<List<int>> genSedokuGrid() {
    List<List<int>> fullGrid = List.generate(9, (_) => List.filled(9, 0), growable: false,);
    List<List<int>> one,two,three,four,five,six,seven,eight,nine;
    //1,2,3
    //4,5,6
    //7,8,9
    do {
    one = genMasterGrid();
    five = genMasterGrid();
    nine = genMasterGrid();
    two = genNormalGrid(pGx1 : one,pGy1 : five);
    three = genNormalGrid(pGx1 : one,pGx2 : two,pGy1 : nine);
    four = genNormalGrid(pGx1 : five,pGy1 : one);
    six = genNormalGrid(pGx1 : four,pGx2 : five,pGy1 : three,pGy2 : nine);
    seven = genNormalGrid(pGx1 : nine,pGy1 : one,pGy2 : four);
    eight = genNormalGrid(pGx1 : seven,pGx2 : nine,pGy1 : five,pGy2 : two);
    } while (two.isEmpty ||three.isEmpty ||four.isEmpty ||
    six.isEmpty ||seven.isEmpty ||eight.isEmpty); //do while loop suggested by LLM gemini

    fullGrid = gridder(one,two,three,four,five,six,seven,eight,nine);
    return fullGrid;
  }
}