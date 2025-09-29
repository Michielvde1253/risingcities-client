package com.greensock.plugins
{
   import com.greensock.*;
   
   public class BezierPlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         API = 1;
         if(_loc1_)
         {
         }
         §§goto(addr27);
      }
      
      protected static const _RAD2DEG:Number = 180 / Math.PI;
      
      addr27:
      
      protected var _future:Object;
      
      protected var _orient:Boolean;
      
      protected var _orientData:Array;
      
      protected var _target:Object;
      
      protected var _beziers:Object;
      
      public function BezierPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            _future = {};
            if(_loc1_ || Boolean(this))
            {
               super();
               if(_loc2_ && _loc1_)
               {
               }
               addr63:
               this.overwriteProps = [];
            }
            §§goto(addr66);
         }
         this.propName = "bezier";
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr63);
         }
         addr66:
      }
      
      public static function parseBeziers(param1:Object, param2:Boolean = false) : Object
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc3_:* = 0;
         var _loc4_:Array = null;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         var _loc7_:Object = {};
         if(_loc11_)
         {
            if(!param2)
            {
               var _loc8_:int = 0;
               if(_loc11_)
               {
                  addr215:
                  var _loc9_:* = param1;
                  if(_loc11_)
                  {
                     loop0:
                     while(true)
                     {
                        §§push(§§hasnext(_loc9_,_loc8_));
                        addr462:
                        while(true)
                        {
                           if(!§§pop())
                           {
                              break loop0;
                           }
                           _loc6_ = §§nextname(_loc8_,_loc9_);
                        }
                     }
                     addr461:
                  }
                  while(true)
                  {
                     _loc4_ = param1[_loc6_];
                     _loc7_[_loc6_] = _loc5_ = [];
                     if(!_loc12_)
                     {
                        if(_loc4_.length > 3)
                        {
                           if(_loc11_ || BezierPlugin)
                           {
                              _loc5_[_loc5_.length] = [_loc4_[0],_loc4_[1],(_loc4_[1] + _loc4_[2]) / 2];
                              if(_loc11_)
                              {
                                 §§push(2);
                                 if(_loc11_)
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc12_ && param2)
                                    {
                                    }
                                    loop2:
                                    while(true)
                                    {
                                       §§push(_loc3_);
                                       addr357:
                                       loop3:
                                       while(true)
                                       {
                                          if(§§pop() < _loc4_.length - 2)
                                          {
                                             _loc5_[_loc5_.length] = [_loc5_[_loc3_ - 2][2],_loc4_[_loc3_],(_loc4_[_loc3_] + _loc4_[_loc3_ + 1]) / 2];
                                             if(!(_loc12_ && param2))
                                             {
                                                §§push(_loc3_);
                                                if(_loc11_ || BezierPlugin)
                                                {
                                                }
                                                while(true)
                                                {
                                                   _loc3_ = §§pop();
                                                   if(_loc12_ && Boolean(param1))
                                                   {
                                                      break loop3;
                                                   }
                                                   continue loop2;
                                                }
                                                addr348:
                                             }
                                             break;
                                          }
                                          if(_loc11_)
                                          {
                                             _loc5_[_loc5_.length] = [_loc5_[_loc5_.length - 1][2],_loc4_[_loc4_.length - 2],_loc4_[_loc4_.length - 1]];
                                             if(_loc11_ || BezierPlugin)
                                             {
                                                break;
                                             }
                                             addr406:
                                             _loc5_[_loc5_.length] = [_loc4_[0],_loc4_[1],_loc4_[2]];
                                             if(_loc11_)
                                             {
                                             }
                                          }
                                       }
                                    }
                                 }
                                 while(true)
                                 {
                                    §§push(int(§§pop() + 1));
                                    if(_loc11_ || Boolean(param1))
                                    {
                                       §§goto(addr348);
                                    }
                                    §§goto(addr357);
                                 }
                              }
                           }
                        }
                        else if(_loc4_.length == 3)
                        {
                           if(_loc11_ || param2)
                           {
                              §§goto(addr406);
                           }
                        }
                        else if(_loc4_.length == 2)
                        {
                           if(_loc11_ || Boolean(param1))
                           {
                              _loc5_[_loc5_.length] = [_loc4_[0],(_loc4_[0] + _loc4_[1]) / 2,_loc4_[1]];
                           }
                        }
                     }
                     §§goto(addr461);
                  }
               }
            }
            §§goto(addr465);
         }
         _loc8_ = 0;
         _loc9_ = param1;
         while(true)
         {
            §§push(§§hasnext(_loc9_,_loc8_));
            if(!_loc12_)
            {
               if(§§pop())
               {
                  _loc6_ = §§nextname(_loc8_,_loc9_);
                  _loc4_ = param1[_loc6_];
                  _loc7_[_loc6_] = _loc5_ = [];
                  if(_loc11_)
                  {
                     if(_loc4_.length > 2)
                     {
                        if(!(_loc12_ && Boolean(_loc3_)))
                        {
                           _loc5_[_loc5_.length] = [_loc4_[0],_loc4_[1] - (_loc4_[2] - _loc4_[0]) / 4,_loc4_[1]];
                           if(_loc11_)
                           {
                              §§push(1);
                              if(_loc11_)
                              {
                                 _loc3_ = §§pop();
                                 addr160:
                                 if(_loc12_)
                                 {
                                 }
                                 while(true)
                                 {
                                    §§push(_loc3_);
                                 }
                                 addr160:
                              }
                              while(§§pop() < _loc4_.length - 1)
                              {
                                 _loc5_[_loc5_.length] = [_loc4_[_loc3_],_loc4_[_loc3_] + (_loc4_[_loc3_] - _loc5_[_loc3_ - 1][1]),_loc4_[_loc3_ + 1]];
                                 if(_loc11_ || BezierPlugin)
                                 {
                                 }
                                 §§goto(addr160);
                              }
                              if(_loc12_ && param2)
                              {
                                 continue;
                              }
                              addr161:
                           }
                        }
                        while(true)
                        {
                           §§push(_loc3_);
                           if(!(_loc12_ && Boolean(_loc3_)))
                           {
                              §§push(int(§§pop() + 1));
                              if(!_loc12_)
                              {
                                 _loc3_ = §§pop();
                                 if(!(_loc11_ || Boolean(_loc3_)))
                                 {
                                    break;
                                 }
                                 §§goto(addr160);
                              }
                           }
                           §§goto(addr161);
                        }
                     }
                     else
                     {
                        _loc5_[_loc5_.length] = [_loc4_[0],(_loc4_[0] + _loc4_[1]) / 2,_loc4_[1]];
                     }
                  }
                  continue;
               }
               if(!_loc12_)
               {
                  if(_loc11_)
                  {
                     if(_loc11_ || Boolean(_loc3_))
                     {
                     }
                  }
                  else
                  {
                     §§goto(addr215);
                  }
                  addr465:
                  return _loc7_;
               }
               §§goto(addr461);
            }
            break;
         }
         §§goto(addr462);
      }
      
      override public function killProps(param1:Object) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:* = null;
         var _loc3_:* = 0;
         var _loc4_:* = _beziers;
         for(_loc3_ in _loc4_)
         {
            §§push(_loc3_);
            if(_loc5_)
            {
               _loc2_ = §§pop();
               addr59:
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§push(_loc2_);
               }
               delete _beziers[_loc2_];
               continue;
            }
            §§push(§§pop() in param1);
            if(!_loc6_)
            {
               if(!§§pop())
               {
                  continue;
               }
               if(_loc6_)
               {
                  continue;
               }
            }
            §§goto(addr59);
         }
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            super.killProps(param1);
         }
      }
      
      protected function init(param1:TweenLite, param2:Array, param3:Boolean) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc6_:* = 0;
         var _loc7_:String = null;
         var _loc8_:Object = null;
         if(_loc12_)
         {
            _target = param1.target;
            if(!_loc11_)
            {
               addr43:
               if(param1.vars.isTV != true)
               {
                  §§push(param1.vars);
               }
               var _loc4_:Object = §§pop();
               if(_loc4_.orientToBezier == true)
               {
                  if(!_loc11_)
                  {
                     §§push(§§findproperty(_orientData));
                     §§push(["x","y","rotation",0,0.01]);
                     if(!_loc11_)
                     {
                        §§push(null);
                     }
                     §§pop()._orientData = §§pop();
                     if(_loc12_ || Boolean(param1))
                     {
                        _orient = true;
                        if(_loc11_)
                        {
                        }
                     }
                     addr88:
                     _orient = true;
                  }
               }
               else if(_loc4_.orientToBezier is Array)
               {
                  if(_loc12_)
                  {
                     _orientData = _loc4_.orientToBezier;
                     if(!_loc11_)
                     {
                        §§goto(addr88);
                     }
                  }
               }
               var _loc5_:Object = {};
               if(_loc12_)
               {
                  _loc6_ = 0;
               }
               loop0:
               while(true)
               {
                  §§push(_loc6_);
                  if(!_loc11_)
                  {
                     if(§§pop() < param2.length)
                     {
                        §§push(0);
                        if(_loc12_)
                        {
                           var _loc9_:* = §§pop();
                           if(!_loc11_)
                           {
                              var _loc10_:* = param2[_loc6_];
                              if(!(_loc11_ && Boolean(param1)))
                              {
                                 loop1:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc10_,_loc9_));
                                    if(!_loc11_)
                                    {
                                       if(!§§pop())
                                       {
                                          if(_loc12_ || Boolean(param2))
                                          {
                                             if(_loc12_ || Boolean(param2))
                                             {
                                                if(!(_loc11_ && Boolean(param2)))
                                                {
                                                   §§push(_loc6_);
                                                   if(!_loc11_)
                                                   {
                                                      §§push(int(§§pop() + 1));
                                                      if(_loc11_)
                                                      {
                                                         break loop0;
                                                      }
                                                      _loc6_ = §§pop();
                                                      if(!(_loc11_ && Boolean(param2)))
                                                      {
                                                         continue loop0;
                                                      }
                                                      §§goto(addr373);
                                                   }
                                                   break loop0;
                                                }
                                                continue loop0;
                                             }
                                          }
                                          addr364:
                                       }
                                       else
                                       {
                                          _loc7_ = §§nextname(_loc9_,_loc10_);
                                          if(!_loc11_)
                                          {
                                             if(_loc5_[_loc7_] == undefined)
                                             {
                                                if(!_loc11_)
                                                {
                                                   _loc5_[_loc7_] = [param1.target[_loc7_]];
                                                   if(_loc11_ && param3)
                                                   {
                                                   }
                                                }
                                             }
                                          }
                                          while(true)
                                          {
                                             continue loop1;
                                          }
                                          addr175:
                                       }
                                    }
                                    break;
                                 }
                                 addr363:
                                 if(§§pop())
                                 {
                                    _loc7_ = §§nextname(_loc9_,_loc10_);
                                    if(!_loc11_)
                                    {
                                       this.overwriteProps[this.overwriteProps.length] = _loc7_;
                                       if(_loc12_)
                                       {
                                          addr362:
                                          if(_loc4_[_loc7_] != undefined)
                                          {
                                             if(!(_loc11_ && Boolean(param1)))
                                             {
                                                if(typeof _loc4_[_loc7_] == "number")
                                                {
                                                   if(_loc12_)
                                                   {
                                                      _loc5_[_loc7_].push(_loc4_[_loc7_]);
                                                      if(_loc11_ && Boolean(param2))
                                                      {
                                                      }
                                                   }
                                                   while(true)
                                                   {
                                                   }
                                                   addr316:
                                                }
                                                _loc5_[_loc7_].push(param1.target[_loc7_] + Number(_loc4_[_loc7_]));
                                             }
                                          }
                                          while(true)
                                          {
                                             §§goto(addr363);
                                          }
                                          addr362:
                                       }
                                    }
                                    while(true)
                                    {
                                       _loc8_ = {};
                                       _loc8_[_loc7_] = true;
                                       if(!(_loc11_ && Boolean(param1)))
                                       {
                                          param1.killVars(_loc8_,false);
                                          if(_loc12_)
                                          {
                                          }
                                          §§goto(addr362);
                                       }
                                       delete _loc4_[_loc7_];
                                       §§goto(addr362);
                                    }
                                 }
                                 §§goto(addr364);
                                 addr199:
                              }
                              while(true)
                              {
                                 if(typeof param2[_loc6_][_loc7_] == "number")
                                 {
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       _loc5_[_loc7_].push(param2[_loc6_][_loc7_]);
                                       if(_loc12_)
                                       {
                                          §§goto(addr175);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    _loc5_[_loc7_].push(param1.target[_loc7_] + Number(param2[_loc6_][_loc7_]));
                                 }
                                 §§goto(addr199);
                              }
                           }
                           addr365:
                           if(_loc12_ || Boolean(this))
                           {
                              §§goto(addr373);
                           }
                        }
                        break;
                     }
                     addr373:
                     if(!(_loc11_ && Boolean(param2)))
                     {
                        break;
                     }
                     _beziers = parseBeziers(_loc5_,param3);
                     return;
                  }
                  break;
               }
               _loc9_ = §§pop();
               if(!_loc11_)
               {
                  _loc10_ = _loc5_;
                  if(_loc12_)
                  {
                     §§goto(addr362);
                  }
                  §§goto(addr316);
               }
               §§goto(addr365);
            }
         }
         §§goto(addr43);
         §§push(param1.vars.exposedVars);
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || param2)
         {
            §§goto(addr49);
         }
         §§push(false);
         if(_loc4_)
         {
            return §§pop();
         }
         addr49:
         §§push(param2 is Array);
         if(_loc4_)
         {
            if(!§§pop())
            {
               if(_loc4_)
               {
               }
            }
            init(param3,param2 as Array,false);
            §§push(true);
         }
         return §§pop();
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc5_:* = NaN;
         var _loc6_:* = 0;
         var _loc7_:* = NaN;
         var _loc8_:Object = null;
         var _loc9_:* = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Array = null;
         var _loc12_:* = NaN;
         var _loc13_:Object = null;
         var _loc14_:Boolean = false;
         if(!(_loc17_ && Boolean(_loc3_)))
         {
            _changeFactor = param1;
            if(_loc18_)
            {
            }
            addr60:
            var _loc15_:* = 0;
            var _loc16_:* = _beziers;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc16_,_loc15_));
               if(!_loc17_)
               {
                  if(§§pop())
                  {
                     _loc3_ = §§nextname(_loc15_,_loc16_);
                     if(_loc18_)
                     {
                        _loc2_ = _beziers[_loc3_].length - 1;
                        if(!(_loc17_ && Boolean(_loc2_)))
                        {
                           _target[_loc3_] = _beziers[_loc3_][_loc2_][2];
                        }
                     }
                     continue;
                  }
                  if(!_loc18_)
                  {
                     break;
                  }
                  if(!(_loc17_ && Boolean(param1)))
                  {
                     if(_loc18_ || Boolean(param1))
                     {
                     }
                     §§goto(addr411);
                  }
                  else
                  {
                     addr408:
                  }
                  if(_loc18_)
                  {
                     §§goto(addr411);
                  }
                  _loc8_ = {};
                  if(_loc18_)
                  {
                     while(true)
                     {
                        §§push(_loc2_);
                        if(_loc18_)
                        {
                           §§push(§§pop());
                           if(!_loc17_)
                           {
                              §§push(§§pop() - 1);
                           }
                           _loc2_ = §§pop();
                        }
                        if(!§§pop())
                        {
                           break;
                        }
                        _loc11_ = _orientData[_loc2_];
                        if(_loc18_ || Boolean(param1))
                        {
                           _loc8_[_loc11_[0]] = _target[_loc11_[0]];
                           if(_loc18_ || Boolean(param1))
                           {
                              _loc8_[_loc11_[1]] = _target[_loc11_[1]];
                           }
                        }
                     }
                  }
                  _loc13_ = _target;
                  if(!(_loc17_ && Boolean(_loc2_)))
                  {
                     _loc14_ = this.round;
                     if(!(_loc17_ && Boolean(_loc3_)))
                     {
                        _target = _future;
                        if(_loc18_)
                        {
                           this.round = false;
                           if(_loc18_ || Boolean(param1))
                           {
                           }
                           addr540:
                           loop3:
                           while(true)
                           {
                              §§push(_loc2_);
                              if(_loc18_)
                              {
                                 while(true)
                                 {
                                    §§push(§§pop());
                                    if(!_loc17_)
                                    {
                                       §§push(§§pop() - 1);
                                    }
                                    _loc2_ = §§pop();
                                 }
                                 addr666:
                              }
                              while(true)
                              {
                                 if(!§§pop())
                                 {
                                    break loop3;
                                 }
                                 addr543:
                                 §§push(_orientData);
                                 while(true)
                                 {
                                    _loc11_ = §§pop()[_loc2_];
                                    if(!_loc18_)
                                    {
                                       continue loop3;
                                    }
                                    §§push(this);
                                    §§push(param1);
                                    if(_loc18_)
                                    {
                                       addr562:
                                       §§pop().changeFactor = §§pop() + _loc11_[4];
                                       if(!(_loc17_ && Boolean(param1)))
                                       {
                                          §§push(Number(_loc11_[3]));
                                          if(_loc18_ || Boolean(_loc3_))
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc18_ || Boolean(param1))
                                                {
                                                }
                                             }
                                             addr598:
                                             §§push(§§pop());
                                             if(!_loc17_)
                                             {
                                                addr601:
                                                _loc12_ = §§pop();
                                                if(_loc18_)
                                                {
                                                   §§push(_future[_loc11_[0]] - _loc8_[_loc11_[0]]);
                                                   if(_loc18_ || Boolean(_loc2_))
                                                   {
                                                   }
                                                   addr647:
                                                   _loc10_ = §§pop();
                                                   addr646:
                                                   if(_loc17_)
                                                   {
                                                      continue loop3;
                                                   }
                                                }
                                                addr650:
                                                _loc13_[_loc11_[2]] = Math.atan2(_loc10_,_loc9_) * _RAD2DEG + _loc12_;
                                                continue loop3;
                                             }
                                             §§push(§§pop());
                                             if(!_loc17_)
                                             {
                                                _loc9_ = §§pop();
                                                if(!(_loc17_ && Boolean(param1)))
                                                {
                                                   §§push(_future[_loc11_[1]] - _loc8_[_loc11_[1]]);
                                                   if(_loc18_)
                                                   {
                                                      §§goto(addr646);
                                                   }
                                                }
                                                §§goto(addr650);
                                             }
                                             §§goto(addr647);
                                          }
                                          §§pop();
                                          if(_loc18_)
                                          {
                                          }
                                          §§goto(addr650);
                                       }
                                       §§push(0);
                                       if(!_loc17_)
                                       {
                                          §§goto(addr598);
                                       }
                                       §§goto(addr601);
                                    }
                                    §§goto(addr562);
                                    §§push(0.01);
                                 }
                              }
                           }
                           if(_loc18_)
                           {
                              _target = _loc13_;
                              if(_loc18_)
                              {
                                 addr686:
                                 this.round = _loc14_;
                                 if(_loc18_ || Boolean(param1))
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr411);
                     }
                     _orient = true;
                     addr411:
                     if(_orient)
                     {
                        if(_loc18_)
                        {
                           addr418:
                           _loc2_ = int(_orientData.length);
                        }
                     }
                     return;
                  }
                  _orient = false;
                  if(!(_loc17_ && Boolean(this)))
                  {
                     §§push(_orientData);
                     if(_loc18_)
                     {
                        §§push(int(§§pop().length));
                        if(!(_loc17_ && Boolean(this)))
                        {
                           _loc2_ = §§pop();
                           if(_loc18_ || Boolean(this))
                           {
                           }
                           §§goto(addr686);
                        }
                        §§goto(addr666);
                     }
                     §§goto(addr543);
                  }
                  §§goto(addr540);
               }
               else
               {
                  loop1:
                  while(true)
                  {
                     if(!§§pop())
                     {
                        break loop0;
                     }
                     _loc3_ = §§nextname(_loc15_,_loc16_);
                     if(!_loc17_)
                     {
                        while(true)
                        {
                           §§push(int(_beziers[_loc3_].length));
                           if(_loc18_ || Boolean(_loc2_))
                           {
                              _loc6_ = §§pop();
                              if(_loc18_)
                              {
                              }
                              while(true)
                              {
                                 §§push(0);
                                 if(_loc18_)
                                 {
                                 }
                                 addr219:
                                 while(true)
                                 {
                                    §§push(§§pop() - 1);
                                    if(_loc18_ || Boolean(_loc3_))
                                    {
                                       §§push(§§pop());
                                       if(!(_loc17_ && Boolean(param1)))
                                       {
                                          while(true)
                                          {
                                             _loc2_ = §§pop();
                                             if(_loc18_)
                                             {
                                             }
                                             addr263:
                                             while(true)
                                             {
                                                §§push(param1);
                                                if(_loc18_)
                                                {
                                                   §§push(_loc2_);
                                                   if(_loc18_)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(§§pop() - §§pop() * (1 / _loc6_));
                                                         if(_loc18_)
                                                         {
                                                         }
                                                      }
                                                      addr269:
                                                   }
                                                   while(true)
                                                   {
                                                      §§push(§§pop() * §§pop());
                                                      if(!_loc17_)
                                                      {
                                                         while(true)
                                                         {
                                                            §§push(§§pop());
                                                         }
                                                         addr280:
                                                      }
                                                   }
                                                   addr277:
                                                }
                                                while(true)
                                                {
                                                   _loc5_ = §§pop();
                                                }
                                             }
                                          }
                                          addr235:
                                       }
                                       else
                                       {
                                          addr255:
                                          while(true)
                                          {
                                             _loc2_ = §§pop();
                                             if(!(_loc17_ && Boolean(this)))
                                             {
                                                §§goto(addr263);
                                             }
                                          }
                                          addr255:
                                       }
                                       while(true)
                                       {
                                          _loc4_ = _beziers[_loc3_][_loc2_];
                                          if(!(_loc17_ && Boolean(param1)))
                                          {
                                             addr405:
                                             if(this.round)
                                             {
                                                if(!_loc17_)
                                                {
                                                   §§push(_loc4_[0] + _loc5_ * (2 * (1 - _loc5_) * (_loc4_[1] - _loc4_[0]) + _loc5_ * (_loc4_[2] - _loc4_[0])));
                                                   if(_loc18_)
                                                   {
                                                      _loc7_ = §§pop();
                                                      §§push(_loc7_);
                                                   }
                                                   if(§§pop() > 0)
                                                   {
                                                      if(_loc17_)
                                                      {
                                                      }
                                                      addr372:
                                                   }
                                                   else
                                                   {
                                                      _target[_loc3_] = _loc7_ - 0.5 >> 0;
                                                      if(_loc18_)
                                                      {
                                                         §§goto(addr372);
                                                      }
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                _target[_loc3_] = _loc4_[0] + _loc5_ * (2 * (1 - _loc5_) * (_loc4_[1] - _loc4_[0]) + _loc5_ * (_loc4_[2] - _loc4_[0]));
                                             }
                                             while(true)
                                             {
                                                continue loop1;
                                             }
                                             addr405:
                                          }
                                          _target[_loc3_] = _loc7_ + 0.5 >> 0;
                                          if(_loc18_ || Boolean(param1))
                                          {
                                             §§goto(addr372);
                                          }
                                          §§goto(addr405);
                                       }
                                       addr282:
                                    }
                                    addr276:
                                    while(true)
                                    {
                                       §§goto(addr277);
                                    }
                                 }
                              }
                              addr185:
                           }
                           while(true)
                           {
                              _loc2_ = §§pop();
                              if(_loc17_ && Boolean(this))
                              {
                                 addr211:
                                 while(true)
                                 {
                                    §§push(_loc6_);
                                    if(!(_loc17_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr219);
                                    }
                                    §§goto(addr235);
                                 }
                                 addr211:
                              }
                              §§goto(addr263);
                           }
                        }
                        addr156:
                     }
                     while(true)
                     {
                        §§push(param1);
                        if(!(_loc17_ && Boolean(this)))
                        {
                           §§push(0);
                           if(!_loc17_)
                           {
                              if(§§pop() < §§pop())
                              {
                                 if(!_loc17_)
                                 {
                                    §§goto(addr185);
                                 }
                                 §§goto(addr211);
                              }
                              else
                              {
                                 §§push(param1);
                                 if(!_loc17_)
                                 {
                                    §§push(1);
                                    if(_loc18_)
                                    {
                                       if(§§pop() >= §§pop())
                                       {
                                          if(_loc18_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr211);
                                          }
                                          §§goto(addr282);
                                       }
                                       else
                                       {
                                          §§push(_loc6_);
                                          if(_loc18_)
                                          {
                                             §§push(§§pop() * param1);
                                             if(_loc17_ && Boolean(_loc3_))
                                             {
                                             }
                                             §§goto(addr276);
                                          }
                                       }
                                       §§goto(addr255);
                                    }
                                 }
                              }
                              §§goto(addr280);
                           }
                           addr254:
                           §§goto(addr255);
                           §§push(§§pop() >> §§pop());
                        }
                        §§push(0);
                        if(!_loc17_)
                        {
                           §§goto(addr254);
                        }
                        §§goto(addr269);
                     }
                  }
               }
            }
            §§goto(addr408);
         }
         if(param1 == 1)
         {
            §§goto(addr60);
         }
         else
         {
            §§push(0);
            if(!(_loc17_ && Boolean(_loc3_)))
            {
               _loc15_ = §§pop();
               if(_loc18_ || Boolean(_loc3_))
               {
                  _loc16_ = _beziers;
                  if(_loc18_ || Boolean(_loc2_))
                  {
                     §§goto(addr405);
                  }
                  §§goto(addr156);
               }
               §§goto(addr408);
            }
         }
         §§goto(addr418);
      }
   }
}

