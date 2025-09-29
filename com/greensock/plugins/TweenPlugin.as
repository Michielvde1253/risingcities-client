package com.greensock.plugins
{
   import com.greensock.*;
   import com.greensock.core.*;
   
   public class TweenPlugin
   {
      public static const VERSION:Number = 1.4;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || TweenPlugin)
      {
         VERSION = 1.4;
         if(_loc1_ && _loc1_)
         {
         }
         §§goto(addr41);
      }
      
      public static const API:Number = 1;
      
      addr41:
      
      public var activeDisable:Boolean;
      
      public var onInitAllProps:Function;
      
      protected var _tweens:Array;
      
      public var onDisable:Function;
      
      public var propName:String;
      
      public var onEnable:Function;
      
      public var round:Boolean;
      
      public var priority:int = 0;
      
      public var overwriteProps:Array;
      
      public var onComplete:Function;
      
      protected var _changeFactor:Number = 0;
      
      public function TweenPlugin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            _tweens = [];
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
         super();
         addr28:
      }
      
      public static function activate(param1:Array) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:Object = null;
         if(!_loc5_)
         {
            TweenLite.onPluginEvent = TweenPlugin.onTweenEvent;
         }
         var _loc2_:* = int(param1.length);
         while(true)
         {
            §§push(_loc2_);
            if(_loc4_ || Boolean(param1))
            {
               §§push(§§pop());
               if(!_loc5_)
               {
                  §§push(§§pop() - 1);
               }
               _loc2_ = §§pop();
            }
            if(§§pop())
            {
               §§push(param1);
               if(_loc4_ || TweenPlugin)
               {
                  §§push(_loc2_);
                  if(_loc4_)
                  {
                     if(!§§pop()[§§pop()].hasOwnProperty("API"))
                     {
                        continue;
                     }
                     if(_loc5_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     §§push(param1);
                  }
                  addr59:
                  _loc3_ = new (§§pop()[§§pop()] as Class)();
                  if(!_loc5_)
                  {
                     TweenLite.plugins[_loc3_.propName] = param1[_loc2_];
                  }
                  continue;
               }
               §§goto(addr59);
               §§push(_loc2_);
            }
            break;
         }
         return true;
      }
      
      private static function onTweenEvent(param1:String, param2:TweenLite) : Boolean
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc4_:* = false;
         var _loc5_:Array = null;
         var _loc6_:* = 0;
         var _loc3_:PropTween = param2.cachedPT1;
         if(_loc9_)
         {
            if(param1 == "onInitAllProps")
            {
            }
            addr152:
            for(; _loc3_; _loc3_ = _loc3_.nextNode)
            {
               §§push(_loc3_.isPlugin);
               if(!(_loc9_ || TweenPlugin))
               {
                  return §§pop();
               }
               §§push(§§pop());
               if(!_loc8_)
               {
                  if(§§pop())
                  {
                     if(_loc9_)
                     {
                        §§pop();
                        if(_loc9_)
                        {
                           §§push(Boolean(_loc3_.target[param1]));
                           if(_loc9_ || Boolean(param1))
                           {
                           }
                        }
                        addr193:
                        if(_loc3_.target.activeDisable)
                        {
                           if(!(_loc9_ || Boolean(_loc3_)))
                           {
                              continue;
                           }
                           §§push(true);
                           if(_loc8_ && Boolean(param2))
                           {
                           }
                        }
                        _loc3_.target[param1]();
                        addr220:
                        if(_loc8_ && TweenPlugin)
                        {
                           break;
                        }
                        continue;
                     }
                     _loc4_ = §§pop();
                     if(_loc8_ && Boolean(param1))
                     {
                        continue;
                     }
                     §§goto(addr220);
                  }
               }
               if(§§pop())
               {
                  if(!(_loc8_ && Boolean(param2)))
                  {
                     §§goto(addr193);
                  }
                  break;
               }
            }
            §§goto(addr251);
            §§push(_loc4_);
         }
         _loc5_ = [];
         if(!_loc8_)
         {
            _loc6_ = 0;
         }
         while(_loc3_)
         {
            var _loc7_:*;
            _loc5_[_loc7_ = _loc6_++] = _loc3_;
            _loc3_ = _loc3_.nextNode;
         }
         if(!(_loc8_ && Boolean(param1)))
         {
            _loc5_.sortOn("priority",Array.NUMERIC | Array.DESCENDING);
            if(_loc9_)
            {
               while(true)
               {
                  §§push(_loc6_);
                  if(_loc9_)
                  {
                     §§push(§§pop() - 1);
                     if(!(_loc8_ && Boolean(param2)))
                     {
                        §§push(§§pop());
                        if(!_loc8_)
                        {
                           §§push(§§pop());
                           if(_loc9_ || TweenPlugin)
                           {
                              _loc6_ = §§pop();
                           }
                        }
                        addr140:
                        if(§§pop() <= §§pop())
                        {
                           break;
                        }
                        PropTween(_loc5_[_loc6_]).nextNode = _loc5_[_loc6_ + 1];
                        if(_loc8_ && Boolean(_loc3_))
                        {
                           break;
                        }
                        continue;
                     }
                  }
                  §§goto(addr140);
               }
               addr109:
            }
            while(true)
            {
               PropTween(_loc5_[_loc6_]).prevNode = _loc5_[_loc6_ - 1];
               if(_loc9_ || Boolean(param1))
               {
                  §§goto(addr109);
               }
            }
         }
         _loc3_ = param2.cachedPT1 = _loc5_[0];
         §§goto(addr152);
      }
      
      public function set changeFactor(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            updateTweens(param1);
            if(_loc3_ || _loc2_)
            {
               _changeFactor = param1;
            }
         }
      }
      
      protected function updateTweens(param1:Number) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:PropTween = null;
         var _loc4_:* = NaN;
         var _loc2_:* = int(_tweens.length);
         if(_loc6_)
         {
            if(this.round)
            {
            }
            loop0:
            while(true)
            {
               §§push(_loc2_);
               if(_loc6_)
               {
                  addr213:
                  §§push(§§pop() - 1);
                  if(_loc5_ && Boolean(param1))
                  {
                  }
                  while(true)
                  {
                     §§push(-1);
                     addr214:
                     while(true)
                     {
                        if(§§pop() <= §§pop())
                        {
                           break loop0;
                        }
                        addr160:
                        §§push(_tweens);
                        while(true)
                        {
                           §§push(_loc2_);
                           addr161:
                           while(true)
                           {
                              _loc3_ = §§pop()[§§pop()];
                              if(_loc6_)
                              {
                                 _loc3_.target[_loc3_.property] = _loc3_.start + _loc3_.change * param1;
                              }
                              continue loop0;
                           }
                        }
                     }
                  }
                  addr213:
               }
               addr196:
               while(true)
               {
                  §§push(§§pop());
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     §§push(§§pop());
                     if(!(_loc5_ && Boolean(this)))
                     {
                        while(true)
                        {
                           _loc2_ = §§pop();
                           §§goto(addr213);
                        }
                        addr212:
                     }
                  }
                  §§goto(addr214);
               }
            }
            §§goto(addr215);
         }
         while(true)
         {
            §§push(_loc2_);
            if(!_loc5_)
            {
               §§push(§§pop() - 1);
               if(!_loc5_)
               {
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     §§push(§§pop());
                     if(_loc6_ || Boolean(param1))
                     {
                        _loc2_ = §§pop();
                        if(_loc5_)
                        {
                        }
                        §§goto(addr213);
                     }
                     §§goto(addr153);
                  }
                  break;
               }
               §§goto(addr196);
            }
            §§push(-1);
            if(_loc6_)
            {
               addr153:
               if(§§pop() <= §§pop())
               {
                  if(_loc5_)
                  {
                  }
               }
               else
               {
                  §§push(_tweens);
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(_loc2_);
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        _loc3_ = §§pop()[§§pop()];
                        if(!_loc5_)
                        {
                           §§push(_loc3_.start);
                           if(_loc6_)
                           {
                              §§push(_loc3_.change);
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§push(§§pop() * param1);
                                 if(_loc6_ || Boolean(param1))
                                 {
                                 }
                                 addr85:
                                 _loc4_ = §§pop();
                                 addr86:
                                 if(§§pop() > 0)
                                 {
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                    }
                                    addr119:
                                 }
                                 else
                                 {
                                    _loc3_.target[_loc3_.property] = _loc4_ - 0.5 >> 0;
                                 }
                                 continue;
                              }
                              §§push(§§pop() + §§pop());
                              if(_loc6_)
                              {
                                 §§push(§§pop());
                                 if(_loc6_ || Boolean(param1))
                                 {
                                 }
                              }
                              §§goto(addr86);
                           }
                           §§goto(addr85);
                           §§push(§§pop());
                        }
                        _loc3_.target[_loc3_.property] = _loc4_ + 0.5 >> 0;
                        if(!(_loc6_ || Boolean(_loc3_)))
                        {
                           continue;
                        }
                        §§goto(addr119);
                     }
                     else
                     {
                        §§goto(addr161);
                     }
                  }
                  §§goto(addr160);
               }
               addr215:
               return;
            }
            break;
         }
         §§goto(addr212);
      }
      
      protected function addTween(param1:Object, param2:String, param3:Number, param4:*, param5:String = null) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc6_:* = NaN;
         if(_loc8_ || Boolean(param2))
         {
            if(param4 != null)
            {
               if(!_loc7_)
               {
                  if(typeof param4 == "number")
                  {
                     if(_loc7_)
                     {
                     }
                  }
                  else
                  {
                     §§push(Number(param4));
                     if(_loc8_)
                     {
                        addr63:
                        §§push(§§pop());
                        if(_loc8_ || Boolean(param1))
                        {
                        }
                        addr80:
                        if(§§pop() != 0)
                        {
                           if(_loc7_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr80);
                  _loc6_ = §§pop();
                  §§push(_loc6_);
               }
               §§push(Number(param4) - param3);
               if(!_loc7_)
               {
                  §§push(§§pop());
                  if(_loc7_ && Boolean(param2))
                  {
                  }
               }
               §§goto(addr63);
            }
            §§goto(addr102);
         }
         _tweens[_tweens.length] = new PropTween(param1,param2,param3,_loc6_,param5 || param2,false);
         addr102:
      }
      
      public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(this))
         {
            addTween(param1,this.propName,param1[this.propName],param2,this.propName);
         }
         return true;
      }
      
      public function get changeFactor() : Number
      {
         return _changeFactor;
      }
      
      public function killProps(param1:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = int(this.overwriteProps.length);
         loop0:
         while(true)
         {
            §§push(_loc2_);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§pop() - 1);
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        _loc2_ = §§pop();
                        if(_loc4_ && _loc3_)
                        {
                        }
                        break;
                     }
                     while(true)
                     {
                        _loc2_ = §§pop();
                        break loop0;
                     }
                     addr179:
                  }
                  loop3:
                  while(true)
                  {
                     if(§§pop() > §§pop())
                     {
                        §§push(PropTween(_tweens[_loc2_]).name in param1);
                        loop1:
                        while(true)
                        {
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                                 addr145:
                                 §§push(_tweens);
                                 while(true)
                                 {
                                    §§push(_loc2_);
                                    addr146:
                                    while(true)
                                    {
                                       §§push(1);
                                       addr147:
                                       while(true)
                                       {
                                          §§pop().splice(§§pop(),§§pop());
                                          if(!(_loc3_ || Boolean(this)))
                                          {
                                             break loop1;
                                          }
                                       }
                                    }
                                 }
                                 addr145:
                              }
                              break;
                           }
                           addr162:
                           while(true)
                           {
                              §§push(_loc2_);
                              if(!(_loc4_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop() - 1);
                                 if(_loc3_)
                                 {
                                 }
                                 break loop0;
                              }
                              addr173:
                              while(true)
                              {
                                 §§push(§§pop());
                                 if(!_loc4_)
                                 {
                                    while(true)
                                    {
                                       §§push(§§pop());
                                       if(_loc4_)
                                       {
                                          continue loop3;
                                       }
                                    }
                                    addr176:
                                 }
                                 §§goto(addr179);
                              }
                           }
                           continue loop3;
                        }
                        addr141:
                     }
                     §§goto(addr182);
                  }
                  addr181:
               }
               §§push(-1);
               if(_loc3_)
               {
                  if(§§pop() <= §§pop())
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        addr116:
                        §§push(_tweens);
                        if(_loc3_ || Boolean(param1))
                        {
                           §§push(int(§§pop().length));
                           if(_loc3_)
                           {
                              _loc2_ = §§pop();
                              if(_loc3_)
                              {
                              }
                              addr182:
                              return;
                           }
                           §§goto(addr173);
                        }
                        §§goto(addr145);
                     }
                     §§goto(addr162);
                  }
                  else
                  {
                     §§push(this.overwriteProps);
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(_loc2_);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(§§pop()[§§pop()] in param1);
                           if(_loc3_ || Boolean(param1))
                           {
                              if(!§§pop())
                              {
                                 continue;
                              }
                              if(_loc4_)
                              {
                                 continue;
                              }
                              §§push(this.overwriteProps);
                              if(_loc4_)
                              {
                              }
                              §§goto(addr145);
                           }
                           §§goto(addr141);
                        }
                        addr57:
                        §§push(1);
                        if(!_loc4_)
                        {
                           §§pop().splice(§§pop(),§§pop());
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              continue;
                           }
                           §§goto(addr116);
                        }
                        §§goto(addr147);
                     }
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                        §§goto(addr57);
                     }
                  }
                  §§goto(addr146);
               }
               §§goto(addr176);
            }
            break;
         }
         while(true)
         {
            §§goto(addr181);
         }
      }
   }
}

