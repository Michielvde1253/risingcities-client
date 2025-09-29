package com.greensock.plugins
{
   import com.greensock.TweenLite;
   import com.greensock.core.PropTween;
   
   public class RoundPropsPlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         API = 1;
      }
      
      protected var _tween:TweenLite;
      
      public function RoundPropsPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               this.propName = "roundProps";
               if(!_loc2_)
               {
                  this.overwriteProps = ["roundProps"];
                  if(!(_loc2_ && _loc1_))
                  {
                     this.round = true;
                     if(_loc1_ || Boolean(this))
                     {
                     }
                  }
                  this.priority = -1;
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
            }
            §§goto(addr82);
         }
         this.onInitAllProps = _initAllProps;
         addr82:
      }
      
      public function add(param1:Object, param2:String, param3:Number, param4:Number) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!(_loc6_ && Boolean(param2)))
         {
            addTween(param1,param2,param3,param3 + param4,param2);
            if(!_loc6_)
            {
               this.overwriteProps[this.overwriteProps.length] = param2;
            }
         }
      }
      
      protected function _removePropTween(param1:PropTween) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(param1.nextNode);
            if(_loc3_)
            {
               if(§§pop())
               {
                  addr81:
                  addr56:
                  if(_loc3_)
                  {
                     §§push(param1.nextNode);
                  }
                  §§push(param1.isPlugin);
                  if(_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc3_)
                     {
                     }
                     addr106:
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           addr109:
                           param1.target.onDisable();
                        }
                     }
                     §§goto(addr112);
                  }
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§pop();
                        if(!_loc2_)
                        {
                           §§push(Boolean(param1.target.onDisable));
                        }
                        addr112:
                        return;
                     }
                  }
                  §§goto(addr106);
               }
               addr35:
               §§push(param1.prevNode);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(param1.prevNode);
                     }
                  }
                  else
                  {
                     §§push(_tween);
                     if(_loc3_)
                     {
                        if(§§pop().cachedPT1 == param1)
                        {
                           if(_loc3_ || Boolean(param1))
                           {
                           }
                           §§goto(addr109);
                        }
                        §§goto(addr81);
                     }
                  }
                  addr71:
                  §§pop().cachedPT1 = param1.nextNode;
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr109);
               }
               §§pop().nextNode = param1.nextNode;
               if(_loc3_)
               {
                  §§goto(addr56);
               }
               §§goto(addr109);
            }
            §§pop().prevNode = param1.prevNode;
            if(_loc3_)
            {
               §§goto(addr35);
            }
            §§goto(addr106);
         }
         §§goto(addr71);
         §§push(_tween);
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param1))
         {
            _tween = param3;
            if(_loc5_ || param2)
            {
            }
            §§goto(addr46);
         }
         this.overwriteProps = this.overwriteProps.concat(param2 as Array);
         addr46:
         return true;
      }
      
      protected function _initAllProps() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:String = null;
         var _loc2_:* = null;
         var _loc4_:PropTween = null;
         var _loc3_:Array = _tween.vars.roundProps;
         var _loc5_:* = int(_loc3_.length);
         while(true)
         {
            §§push(_loc5_);
            if(!_loc6_)
            {
               §§push(§§pop() - 1);
               if(_loc7_)
               {
               }
               addr297:
               if(§§pop() > -1)
               {
                  _loc1_ = _loc3_[_loc5_];
                  if(!(_loc7_ || Boolean(this)))
                  {
                     break;
                  }
                  _loc4_ = _tween.cachedPT1;
                  if(_loc7_)
                  {
                     loop1:
                     while(_loc4_)
                     {
                        §§push(_loc4_.name);
                        if(_loc7_)
                        {
                           if(§§pop() == _loc1_)
                           {
                              addr266:
                              if(_loc7_ || Boolean(_loc1_))
                              {
                                 §§push(_loc4_.isPlugin);
                                 if(_loc7_)
                                 {
                                    addr255:
                                    if(§§pop())
                                    {
                                       if(_loc6_)
                                       {
                                          break;
                                       }
                                       _loc4_.target.round = true;
                                       if(!(_loc7_ || Boolean(this)))
                                       {
                                          addr199:
                                          §§push(" ");
                                          if(_loc7_ || Boolean(this))
                                          {
                                             §§push(§§pop() + _loc4_.target.overwriteProps.join(" "));
                                             if(_loc7_ || Boolean(_loc3_))
                                             {
                                             }
                                             addr222:
                                             _loc2_ = §§pop();
                                             if(_loc6_ && Boolean(_loc1_))
                                             {
                                                break;
                                             }
                                          }
                                          §§goto(addr222);
                                          §§push(§§pop() + " ");
                                       }
                                       else
                                       {
                                          addr121:
                                       }
                                    }
                                    else
                                    {
                                       add(_loc4_.target,_loc1_,_loc4_.start,_loc4_.change);
                                       if(_loc7_ || Boolean(_loc1_))
                                       {
                                          _removePropTween(_loc4_);
                                          if(!(_loc6_ && Boolean(_loc2_)))
                                          {
                                             _tween.propTweenLookup[_loc1_] = _tween.propTweenLookup.roundProps;
                                             if(_loc6_)
                                             {
                                                break;
                                             }
                                          }
                                          §§goto(addr121);
                                       }
                                    }
                                    while(true)
                                    {
                                       _loc4_.target.round = true;
                                       if(!(_loc7_ || Boolean(this)))
                                       {
                                          break loop1;
                                       }
                                    }
                                    addr255:
                                 }
                              }
                              while(true)
                              {
                                 _loc4_ = _loc4_.nextNode;
                                 continue loop1;
                              }
                              addr266:
                           }
                           else
                           {
                              §§push(_loc4_.isPlugin);
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop());
                                 if(_loc7_ || Boolean(_loc3_))
                                 {
                                    §§push(§§pop());
                                    if(_loc7_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc7_ || Boolean(_loc1_))
                                          {
                                          }
                                       }
                                       addr175:
                                       §§push(§§pop());
                                    }
                                    if(§§pop())
                                    {
                                       if(!(_loc6_ && Boolean(_loc3_)))
                                       {
                                          addr184:
                                          §§pop();
                                          if(!_loc6_)
                                          {
                                             §§push(!_loc4_.target.round);
                                          }
                                          §§goto(addr255);
                                       }
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc7_ || Boolean(this))
                                    {
                                       §§goto(addr199);
                                    }
                                 }
                                 §§goto(addr266);
                              }
                           }
                           §§pop();
                           if(!_loc6_)
                           {
                              §§push(_loc4_.name);
                              if(_loc7_)
                              {
                                 §§push("_MULTIPLE_");
                                 if(_loc7_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc7_)
                                    {
                                       §§goto(addr175);
                                    }
                                    §§goto(addr184);
                                 }
                                 while(true)
                                 {
                                    §§push(§§pop() + " ");
                                    addr250:
                                    while(true)
                                    {
                                       if(§§pop().indexOf(§§pop()) != -1)
                                       {
                                          if(_loc6_)
                                          {
                                             break loop1;
                                          }
                                          §§goto(addr255);
                                       }
                                       §§goto(addr266);
                                    }
                                 }
                                 addr248:
                              }
                           }
                        }
                        while(true)
                        {
                           §§push(" ");
                           if(_loc7_ || Boolean(_loc1_))
                           {
                              §§push(§§pop() + _loc1_);
                              if(_loc6_ && Boolean(_loc1_))
                              {
                              }
                              §§goto(addr250);
                           }
                           §§goto(addr248);
                        }
                     }
                     continue;
                  }
                  while(true)
                  {
                     §§goto(addr231);
                  }
               }
               break;
            }
            §§push(§§pop());
            if(_loc7_)
            {
               §§push(§§pop());
               if(!(_loc6_ && Boolean(this)))
               {
                  _loc5_ = §§pop();
                  §§goto(addr297);
               }
            }
            §§goto(addr297);
         }
      }
   }
}

