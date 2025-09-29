package com.greensock.core
{
   public class SimpleTimeline extends TweenCore
   {
      public var autoRemoveChildren:Boolean;
      
      protected var _lastChild:TweenCore;
      
      protected var _firstChild:TweenCore;
      
      public function SimpleTimeline(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super(0,param1);
         }
      }
      
      public function get rawTime() : Number
      {
         return this.cachedTotalTime;
      }
      
      public function insert(param1:TweenCore, param2:* = 0) : TweenCore
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:SimpleTimeline = param1.timeline;
         if(!_loc5_)
         {
            §§push(param1.cachedOrphan);
            if(_loc4_)
            {
               §§push(!§§pop());
               if(!_loc5_)
               {
                  §§push(§§pop());
                  if(_loc4_ || param2)
                  {
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                        }
                        §§goto(addr119);
                     }
                     addr49:
                     if(§§pop())
                     {
                        if(!_loc5_)
                        {
                           _loc3_.remove(param1,true);
                           if(_loc5_ && param2)
                           {
                           }
                        }
                        §§goto(addr228);
                     }
                     param1.timeline = this;
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        param1.cachedStartTime = Number(param2) + param1.delay;
                        if(!_loc5_)
                        {
                           §§push(param1.gc);
                           if(!_loc5_)
                           {
                              if(§§pop())
                              {
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr218);
                              }
                              addr101:
                              §§push(param1.cachedPaused);
                              if(!_loc5_)
                              {
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr133);
                              }
                              §§goto(addr119);
                           }
                        }
                        §§goto(addr190);
                     }
                     §§goto(addr228);
                  }
                  addr116:
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        addr119:
                        §§pop();
                        if(_loc4_)
                        {
                           addr133:
                           §§push(_loc3_ == this);
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              addr132:
                              §§push(!§§pop());
                           }
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 §§push(param1);
                                 §§push(param1.cachedStartTime);
                                 if(!(_loc5_ && Boolean(this)))
                                 {
                                    §§push(this.rawTime);
                                    if(!_loc5_)
                                    {
                                       addr164:
                                       §§push(param1.cachedStartTime);
                                       if(_loc4_ || Boolean(param1))
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(_loc5_)
                                          {
                                          }
                                          addr165:
                                          §§push(§§pop() + §§pop());
                                       }
                                       §§goto(addr165);
                                       §§push(§§pop() / §§pop());
                                    }
                                    §§goto(addr164);
                                    §§push(param1.cachedTimeScale);
                                 }
                                 §§pop().cachedPauseTime = §§pop();
                                 if(_loc4_ || param2)
                                 {
                                 }
                                 addr228:
                                 param1.cachedOrphan = false;
                              }
                              §§goto(addr231);
                           }
                           §§push(_lastChild);
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              if(§§pop())
                              {
                                 addr201:
                                 if(_loc4_)
                                 {
                                    §§push(_lastChild);
                                 }
                                 param1.prevNode = _lastChild;
                                 if(_loc4_ || param2)
                                 {
                                    addr218:
                                    _lastChild = param1;
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§goto(addr228);
                              }
                              else
                              {
                                 _firstChild = param1;
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr201);
                                 }
                              }
                           }
                           §§pop().nextNode = param1;
                           if(!_loc5_)
                           {
                              addr190:
                              §§goto(addr201);
                           }
                        }
                        param1.nextNode = null;
                        if(_loc4_)
                        {
                           §§goto(addr228);
                        }
                        addr231:
                        return param1;
                     }
                     §§goto(addr132);
                  }
                  §§goto(addr133);
               }
               §§pop();
               if(!(_loc5_ && param2))
               {
                  §§push(Boolean(_loc3_));
                  if(_loc4_)
                  {
                     §§goto(addr49);
                  }
                  §§goto(addr132);
               }
            }
            §§goto(addr116);
            §§push(§§pop());
         }
         param1.setEnabled(true,true);
         if(!(_loc5_ && Boolean(param1)))
         {
            §§goto(addr101);
         }
         §§goto(addr228);
      }
      
      override public function renderTime(param1:Number, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc5_:* = NaN;
         var _loc6_:TweenCore = null;
         var _loc4_:TweenCore = _firstChild;
         if(!(_loc8_ && param2))
         {
            this.cachedTotalTime = param1;
            if(_loc8_ && Boolean(this))
            {
            }
            §§goto(addr41);
         }
         this.cachedTime = param1;
         addr41:
         for(; _loc4_; _loc4_ = _loc6_)
         {
            _loc6_ = _loc4_.nextNode;
            if(!(_loc8_ && Boolean(param1)))
            {
               §§push(_loc4_.active);
               if(!(_loc8_ && param3))
               {
                  addr162:
                  §§push(§§pop());
                  if(_loc7_)
                  {
                     §§push(§§pop());
                     if(!_loc8_)
                     {
                        if(!§§pop())
                        {
                           if(_loc7_)
                           {
                              §§pop();
                              if(!_loc8_)
                              {
                                 §§push(param1);
                                 if(_loc7_ || param3)
                                 {
                                    §§push(§§pop() >= _loc4_.cachedStartTime);
                                    if(!(_loc8_ && Boolean(this)))
                                    {
                                       §§push(§§pop());
                                       if(_loc7_)
                                       {
                                       }
                                       addr120:
                                       if(§§pop())
                                       {
                                          if(!(_loc8_ && param2))
                                          {
                                             addr128:
                                             §§pop();
                                             if(!(_loc8_ && param3))
                                             {
                                                §§push(_loc4_.gc);
                                                if(!_loc8_)
                                                {
                                                   addr147:
                                                   §§push(!§§pop());
                                                   if(_loc7_ || param2)
                                                   {
                                                   }
                                                }
                                             }
                                          }
                                          addr202:
                                          if(§§pop())
                                          {
                                             if(_loc8_ && Boolean(param1))
                                             {
                                                continue;
                                             }
                                             §§push(_loc4_.totalDuration);
                                             if(!(_loc8_ && Boolean(this)))
                                             {
                                                §§push(§§pop());
                                                if(_loc7_ || Boolean(param1))
                                                {
                                                   addr235:
                                                   §§push(§§pop());
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(_loc4_.cachedTotalDuration);
                                             if(_loc7_)
                                             {
                                             }
                                          }
                                          addr236:
                                          _loc5_ = §§pop();
                                          if(_loc7_)
                                          {
                                             addr239:
                                             §§push(_loc4_);
                                             §§push(_loc5_);
                                             if(_loc7_)
                                             {
                                                §§push(param1);
                                                if(!_loc8_)
                                                {
                                                   §§push(_loc4_.cachedStartTime);
                                                   if(_loc7_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop() - §§pop());
                                                      if(!(_loc8_ && Boolean(this)))
                                                      {
                                                         §§push(_loc4_.cachedTimeScale);
                                                      }
                                                   }
                                                   §§push(§§pop() * §§pop());
                                                }
                                                §§push(§§pop() - §§pop());
                                             }
                                             §§pop().renderTime(§§pop(),param2,false);
                                          }
                                          continue;
                                       }
                                    }
                                 }
                                 §§push(§§pop());
                                 if(_loc7_)
                                 {
                                    §§goto(addr235);
                                 }
                                 §§goto(addr236);
                              }
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc7_)
                        {
                           §§pop();
                           if(!(_loc8_ && Boolean(this)))
                           {
                              §§push(_loc4_.cachedPaused);
                              if(!_loc8_)
                              {
                                 §§push(!§§pop());
                                 if(_loc7_ || Boolean(param1))
                                 {
                                 }
                                 §§goto(addr147);
                              }
                           }
                        }
                        §§goto(addr128);
                     }
                     §§goto(addr120);
                     §§push(§§pop());
                  }
                  if(!§§pop())
                  {
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        §§push(_loc4_);
                        §§push(param1);
                        if(_loc7_)
                        {
                           §§push(_loc4_.cachedStartTime);
                           if(!(_loc8_ && param3))
                           {
                              §§push(§§pop() - §§pop());
                              if(_loc7_)
                              {
                                 §§push(_loc4_.cachedTimeScale);
                              }
                           }
                           §§push(§§pop() * §§pop());
                        }
                        §§pop().renderTime(§§pop(),param2,false);
                        if(!(_loc7_ || Boolean(param1)))
                        {
                           continue;
                        }
                     }
                  }
                  else
                  {
                     §§goto(addr202);
                     §§push(_loc4_.cacheIsDirty);
                  }
               }
               if(!§§pop())
               {
                  continue;
               }
               if(_loc7_)
               {
                  §§push(_loc4_.cachedReversed);
                  if(!_loc8_)
                  {
                     §§goto(addr162);
                  }
                  §§goto(addr202);
               }
               §§goto(addr239);
            }
         }
      }
      
      public function remove(param1:TweenCore, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(param1.cachedOrphan);
            if(!(_loc4_ && _loc3_))
            {
               if(§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     return;
                  }
                  addr93:
                  §§push(param1.prevNode);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                        }
                        §§goto(addr144);
                     }
                     else if(_firstChild == param1)
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           addr130:
                           _firstChild = param1.nextNode;
                           if(_loc4_ && param2)
                           {
                           }
                           §§goto(addr144);
                        }
                     }
                     §§goto(addr141);
                  }
                  §§goto(addr107);
               }
               else
               {
                  §§push(param2);
               }
               addr105:
               addr107:
               §§pop().nextNode = param1.nextNode;
               if(_loc3_)
               {
                  addr112:
                  addr141:
                  param1.cachedOrphan = true;
                  §§goto(addr144);
               }
               else
               {
                  §§goto(addr130);
               }
               §§push(param1.prevNode);
            }
            if(!§§pop())
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  param1.setEnabled(false,true);
                  if(_loc4_)
                  {
                  }
                  §§goto(addr130);
               }
               §§goto(addr105);
            }
            §§push(param1.nextNode);
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(param1.nextNode);
                  }
                  else
                  {
                     addr87:
                     _lastChild = param1.prevNode;
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr105);
               }
               else if(_lastChild == param1)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr87);
                  }
                  §§goto(addr112);
               }
               §§goto(addr93);
            }
            §§pop().prevNode = param1.prevNode;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr105);
         }
         §§goto(addr93);
      }
   }
}

