package com.greensock.plugins
{
   import com.greensock.*;
   
   public class EndArrayPlugin extends TweenPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         API = 1;
      }
      
      protected var _a:Array;
      
      protected var _info:Array;
      
      public function EndArrayPlugin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            _info = [];
            if(_loc1_ && _loc2_)
            {
            }
            addr47:
            this.overwriteProps = ["endArray"];
            §§goto(addr51);
         }
         super();
         if(_loc2_ || _loc2_)
         {
            this.propName = "endArray";
            if(_loc1_)
            {
            }
            addr51:
            return;
         }
         §§goto(addr47);
      }
      
      public function init(param1:Array, param2:Array) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param1))
         {
            _a = param1;
         }
         var _loc3_:* = int(param2.length);
         while(true)
         {
            §§push(_loc3_);
            if(!(_loc4_ && Boolean(param2)))
            {
               §§push(§§pop());
               if(!_loc4_)
               {
                  §§push(§§pop() - 1);
               }
               _loc3_ = §§pop();
            }
            if(§§pop())
            {
               §§push(param1);
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  §§push(_loc3_);
                  if(_loc5_ || Boolean(param2))
                  {
                     §§push(§§pop()[§§pop()] == param2[_loc3_]);
                     if(!_loc4_)
                     {
                        §§push(!§§pop());
                        if(_loc5_ || Boolean(this))
                        {
                        }
                        addr100:
                        if(§§pop())
                        {
                           if(!(_loc5_ || Boolean(this)))
                           {
                              break;
                           }
                           _info[_info.length] = new ArrayTweenInfo(_loc3_,_a[_loc3_],param2[_loc3_] - _a[_loc3_]);
                           addr109:
                           if(!(_loc5_ || Boolean(param2)))
                           {
                              break;
                           }
                        }
                        continue;
                     }
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                           §§pop();
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(param1);
                              if(_loc5_ || Boolean(param2))
                              {
                              }
                              §§goto(addr109);
                           }
                           break;
                        }
                        addr99:
                        §§push(!§§pop());
                     }
                     §§goto(addr100);
                  }
                  addr89:
                  §§push(§§pop()[§§pop()] == null);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§goto(addr99);
                  }
                  §§goto(addr100);
               }
               §§goto(addr89);
               §§push(_loc3_);
            }
            break;
         }
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(this)))
         {
            §§push(param1 is Array);
            if(_loc4_ || Boolean(param3))
            {
               §§push(!§§pop());
               if(_loc4_ || Boolean(this))
               {
                  if(!§§pop())
                  {
                     if(_loc4_)
                     {
                        §§pop();
                        if(!_loc5_)
                        {
                           §§push(param2 is Array);
                           if(_loc4_)
                           {
                           }
                           §§goto(addr93);
                        }
                     }
                  }
                  addr72:
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(false);
                        if(_loc5_)
                        {
                        }
                     }
                     §§goto(addr93);
                  }
               }
               §§push(!§§pop());
               if(!(_loc5_ && Boolean(param3)))
               {
                  §§goto(addr72);
               }
            }
            return §§pop();
         }
         init(param1 as Array,param2);
         addr93:
         true;
         return §§pop();
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:ArrayTweenInfo = null;
         var _loc4_:* = NaN;
         var _loc2_:* = int(_info.length);
         if(_loc6_)
         {
            if(this.round)
            {
            }
            loop0:
            while(true)
            {
               §§push(_loc2_);
               if(!_loc5_)
               {
                  while(true)
                  {
                     §§push(§§pop());
                     if(_loc6_)
                     {
                        while(true)
                        {
                           §§push(§§pop() - 1);
                        }
                        addr222:
                     }
                     addr223:
                     while(true)
                     {
                        _loc2_ = §§pop();
                     }
                  }
                  addr219:
               }
               addr224:
               while(true)
               {
                  if(!§§pop())
                  {
                     break loop0;
                  }
                  addr183:
                  §§push(_info);
                  while(true)
                  {
                     §§push(_loc2_);
                     addr184:
                     while(true)
                     {
                        _loc3_ = §§pop()[§§pop()];
                        if(_loc6_)
                        {
                           §§push(_a);
                           §§push(_loc3_.index);
                           §§push(_loc3_.start);
                           if(_loc6_ || Boolean(_loc2_))
                           {
                              §§push(_loc3_.change);
                              if(!_loc5_)
                              {
                                 §§push(§§pop() * param1);
                              }
                              §§push(§§pop() + §§pop());
                           }
                           §§pop()[§§pop()] = §§pop();
                        }
                        continue loop0;
                     }
                  }
               }
            }
            §§goto(addr225);
         }
         while(true)
         {
            §§push(_loc2_);
            if(_loc6_ || Boolean(this))
            {
               §§push(§§pop());
               if(!_loc5_)
               {
                  §§push(§§pop() - 1);
                  if(!_loc5_)
                  {
                     _loc2_ = §§pop();
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        if(!§§pop())
                        {
                           if(_loc6_)
                           {
                           }
                        }
                        else
                        {
                           §§push(_info);
                           if(_loc6_ || Boolean(param1))
                           {
                              §§push(_loc2_);
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 _loc3_ = §§pop()[§§pop()];
                                 if(_loc6_)
                                 {
                                    §§push(_loc3_.start);
                                    if(!_loc5_)
                                    {
                                       §§push(_loc3_.change);
                                       if(!(_loc5_ && Boolean(_loc2_)))
                                       {
                                          §§push(§§pop() * param1);
                                          if(_loc6_)
                                          {
                                          }
                                          addr80:
                                          _loc4_ = §§pop();
                                          addr81:
                                          if(§§pop() > 0)
                                          {
                                             if(!_loc6_)
                                             {
                                                continue;
                                             }
                                          }
                                          else
                                          {
                                             §§push(_a);
                                          }
                                          §§push(_loc3_.index);
                                          §§push(_loc4_);
                                          if(!(_loc5_ && Boolean(param1)))
                                          {
                                             addr149:
                                             §§push(§§pop() - 0.5);
                                          }
                                          §§pop()[§§pop()] = §§pop() >> 0;
                                          continue;
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(!_loc5_)
                                       {
                                          §§push(§§pop());
                                          if(_loc5_ && Boolean(param1))
                                          {
                                          }
                                       }
                                       §§goto(addr81);
                                    }
                                    §§goto(addr80);
                                    §§push(§§pop());
                                 }
                                 §§push(_a);
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    §§push(_loc3_.index);
                                    if(_loc6_)
                                    {
                                       §§push(_loc4_);
                                       if(!(_loc5_ && Boolean(_loc3_)))
                                       {
                                          §§push(0.5);
                                          if(!_loc5_)
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc6_ || Boolean(this))
                                             {
                                                §§push(0);
                                                if(_loc6_)
                                                {
                                                   §§push(§§pop() >> §§pop());
                                                   if(!_loc5_)
                                                   {
                                                      §§pop()[§§pop()] = §§pop();
                                                      if(_loc5_ && Boolean(param1))
                                                      {
                                                      }
                                                      continue;
                                                   }
                                                }
                                                §§goto(addr80);
                                             }
                                             else
                                             {
                                                §§goto(addr149);
                                             }
                                          }
                                          §§goto(addr149);
                                       }
                                    }
                                 }
                                 §§goto(addr80);
                              }
                              else
                              {
                                 §§goto(addr184);
                              }
                           }
                           §§goto(addr183);
                        }
                        addr225:
                        return;
                     }
                     §§goto(addr224);
                  }
                  §§goto(addr223);
               }
               §§goto(addr222);
            }
            break;
         }
         §§goto(addr219);
      }
   }
}

class ArrayTweenInfo
{
   public var change:Number;
   
   public var start:Number;
   
   public var index:uint;
   
   public function ArrayTweenInfo(param1:uint, param2:Number, param3:Number)
   {
      super();
      this.index = param1;
      this.start = param2;
      this.change = param3;
   }
}
