import 'package:flutter/material.dart';

import 'SedokuGenerator.dart';
class SedokuGame{
  List<List<int>> _masterlist = [] , _slavelist = [];
  int _difficulty = 0, _hit = 0, _score = 0, _remainingcells = 0;

  SedokuGame(int difficulty){
    newGame(difficulty);
  }
  bool get complete => _remainingcells == 0;
  int get score => _score;
  List<List<int>> get slavelist => _slavelist;

  void hit(){
    _hit++;
    }
  void miss(){
    _hit = 0;
  }

  int multiplierFunc(int hit){
    int multiplier = 1;
    for(int i = 0; i < hit; i++)
    multiplier *= 2;
    return multiplier;
  }

  int scoreSum(int score, int multiplier){
    score += 2 * multiplier;
    return score;
  }

    // score system
    // score converts to currency currency will be used in project 2 for database keep it empty for now
  List<int> getCoordinates(){
    List<int> cords = [0,0];
    List<int> numbers = [0,1,2,3,4,5,6,7,8];
    List<int> rand = numbers..shuffle();
    int number = rand.removeLast();

    cords[0] = number;
    rand = numbers..shuffle();
    number = rand.removeLast();
    cords[1] = number;
    return cords;
  } 
  
  bool checker(int x,int y,int guess){
    if(_slavelist[x][y] != 0) return false;
    if(guess == _masterlist[x][y]){
      _slavelist[x][y] = guess;
      _score = scoreSum(_score, multiplierFunc(_hit));
      hit();
      _remainingcells--;
      if(_remainingcells == 0)
        _score+= 100;
      return true;
      }
    miss();
    return false;
  }

  List<List<int>> popper(List<List<int>> topop,int popcount){ 
    while(popcount > 0){
      List<int> xy = getCoordinates();

      if(topop[xy[0]][xy[1]] != 0){
        topop[xy[0]][xy[1]] = 0;
        popcount-- ;}
      else{
        List<int> xy = getCoordinates();
      }

    }
    return topop;
    // function is used to set the difficulty by popping more
  }
  void newGame(int difficulty){
    _difficulty = difficulty;
    _remainingcells = difficulty;
    _score = 0;
    _hit = 0;
    _masterlist = SedokuGenerator().genSedokuGrid();
    //_slavelist = popper(_masterlist,difficulty);
    _slavelist = popper(_masterlist.map((row) => List<int>.from(row)).toList(),_difficulty); // suggested debug by LLM gemini

    // should put a function in here that receives input though this might need a constructor to function better
    // that should compare to the slave to the masters and increase the score  so using scoreSum(score,multiplier(hit))
    // should either make a hit or miss function but i think it would fit better here
  }
    // get a master sedoku and clone it into a slave one and then pop random variables 
    // that should get us to have a functional set that has the game running
    // means flutter would be the next step after this




}