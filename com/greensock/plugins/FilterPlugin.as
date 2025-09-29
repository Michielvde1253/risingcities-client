package com.greensock.plugins
{
   import com.greensock.core.*;
   import flash.filters.*;
   
   public class FilterPlugin extends TweenPlugin
   {
      public static const VERSION:Number = 2.03;
      
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || FilterPlugin)
      {
         VERSION = 2.03;
         if(!(_loc1_ && _loc1_))
         {
            API = 1;
         }
      }
      
      protected var _remove:Boolean;
      
      protected var _target:Object;
      
      protected var _index:int;
      
      protected var _filter:BitmapFilter;
      
      protected var _type:Class;
      
      public function FilterPlugin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public function onCompleteTween() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Array = null;
         var _loc2_:* = 0;
         if(_loc3_ || _loc3_)
         {
            if(_remove)
            {
            }
            §§goto(addr112);
         }
         _loc1_ = _target.filters;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(!(_loc1_[_index] is _type))
            {
               if(_loc3_)
               {
                  _loc2_ = int(_loc1_.length);
               }
            }
            else
            {
               _loc1_.splice(_index,1);
               if(!(_loc4_ && _loc3_))
               {
                  addr109:
                  _target.filters = _loc1_;
               }
            }
            §§goto(addr112);
         }
         while(true)
         {
            §§push(_loc2_);
            if(!_loc4_)
            {
               §§push(§§pop());
               if(_loc3_)
               {
                  §§push(§§pop() - 1);
               }
               _loc2_ = §§pop();
            }
            if(!§§pop())
            {
               if(!_loc4_)
               {
                  break;
               }
               §§goto(addr109);
               addr112:
            }
            if(_loc1_[_loc2_] is _type)
            {
               if(!_loc4_)
               {
                  _loc1_.splice(_loc2_,1);
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               break;
            }
            continue;
            return;
         }
         §§goto(addr109);
      }
      
      protected function initFilter(param1:Object, param2:BitmapFilter, param3:Array) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc5_:* = null;
         var _loc6_:* = 0;
         var _loc7_:HexColorsPlugin = null;
         var _loc4_:Array = _target.filters;
         if(!_loc9_)
         {
            addr37:
            if(!(param1 is BitmapFilter))
            {
               §§push(param1);
            }
            var _loc8_:Object = §§pop();
            if(_loc10_ || Boolean(param1))
            {
               _index = -1;
               if(!_loc9_)
               {
                  if(_loc8_.index != null)
                  {
                     if(_loc10_ || Boolean(param2))
                     {
                        _index = _loc8_.index;
                        if(_loc10_)
                        {
                        }
                        addr129:
                        §§push(-1);
                        if(!_loc9_)
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc10_ || Boolean(param3))
                           {
                              §§push(§§pop());
                              if(_loc10_ || Boolean(param2))
                              {
                                 if(!§§pop())
                                 {
                                    if(!_loc9_)
                                    {
                                       §§pop();
                                       if(_loc10_)
                                       {
                                          addr551:
                                          §§push(_loc4_[_index] == null);
                                          if(_loc9_)
                                          {
                                          }
                                          while(true)
                                          {
                                             §§push(§§pop());
                                             addr552:
                                             while(true)
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc10_)
                                                   {
                                                      while(true)
                                                      {
                                                         §§pop();
                                                         if(_loc10_)
                                                         {
                                                            addr558:
                                                            while(true)
                                                            {
                                                               §§push(_loc5_);
                                                               addr559:
                                                               while(true)
                                                               {
                                                                  §§push("hideObject");
                                                                  addr560:
                                                                  while(true)
                                                                  {
                                                                     §§push(§§pop() == §§pop());
                                                                  }
                                                               }
                                                            }
                                                            addr558:
                                                         }
                                                         addr577:
                                                         while(true)
                                                         {
                                                         }
                                                      }
                                                      addr555:
                                                   }
                                                }
                                                addr561:
                                                while(true)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc10_ || Boolean(this))
                                                      {
                                                         addr569:
                                                         while(true)
                                                         {
                                                            _filter[_loc5_] = param1[_loc5_];
                                                            if(!_loc9_)
                                                            {
                                                               §§goto(addr577);
                                                            }
                                                         }
                                                         addr569:
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addTween(_filter,_loc5_,_filter[_loc5_],param1[_loc5_],_loc5_);
                                                      if(_loc10_ || Boolean(this))
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr622);
                                                }
                                             }
                                          }
                                          addr551:
                                       }
                                       loop8:
                                       while(true)
                                       {
                                          §§push(_loc6_);
                                          if(_loc10_ || Boolean(param1))
                                          {
                                             while(true)
                                             {
                                                §§push(§§pop());
                                                if(_loc10_ || Boolean(param2))
                                                {
                                                }
                                                addr620:
                                                while(true)
                                                {
                                                   _loc6_ = §§pop();
                                                }
                                             }
                                             addr611:
                                          }
                                          addr621:
                                          while(true)
                                          {
                                             if(§§pop())
                                             {
                                                §§push(param3);
                                                while(true)
                                                {
                                                   §§push(§§pop()[_loc6_]);
                                                   if(!_loc9_)
                                                   {
                                                      _loc5_ = §§pop();
                                                      §§push(_loc5_);
                                                      if(!_loc9_)
                                                      {
                                                         §§push(§§pop() in param1);
                                                         if(_loc10_)
                                                         {
                                                            §§push(§§pop());
                                                            if(!(_loc9_ && Boolean(param3)))
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc10_ || Boolean(param1))
                                                                  {
                                                                     §§pop();
                                                                     if(_loc10_)
                                                                     {
                                                                        while(true)
                                                                        {
                                                                           §§push(_filter[_loc5_] == param1[_loc5_]);
                                                                           if(_loc10_ || Boolean(this))
                                                                           {
                                                                              §§push(!§§pop());
                                                                              if(_loc9_ && Boolean(this))
                                                                              {
                                                                              }
                                                                              while(true)
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(_loc10_)
                                                                                 {
                                                                                    if(!§§pop())
                                                                                    {
                                                                                       if(_loc10_)
                                                                                       {
                                                                                          §§pop();
                                                                                          addr537:
                                                                                          if(_loc10_)
                                                                                          {
                                                                                             §§push(_loc5_);
                                                                                             if(!(_loc9_ && Boolean(param1)))
                                                                                             {
                                                                                                addr421:
                                                                                                §§push("highlightColor");
                                                                                                if(!_loc9_)
                                                                                                {
                                                                                                   §§push(§§pop() == §§pop());
                                                                                                   if(_loc10_ || Boolean(param1))
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                                while(true)
                                                                                                {
                                                                                                   §§push(§§pop() == §§pop());
                                                                                                   if(_loc10_ || Boolean(param3))
                                                                                                   {
                                                                                                   }
                                                                                                   addr528:
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(§§pop());
                                                                                                      if(_loc9_)
                                                                                                      {
                                                                                                      }
                                                                                                      §§goto(addr552);
                                                                                                   }
                                                                                                }
                                                                                                addr421:
                                                                                             }
                                                                                             while(true)
                                                                                             {
                                                                                                §§push("inner");
                                                                                                if(!(_loc9_ && Boolean(param3)))
                                                                                                {
                                                                                                   §§push(§§pop() == §§pop());
                                                                                                   if(!(_loc9_ && Boolean(this)))
                                                                                                   {
                                                                                                      §§goto(addr528);
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr560);
                                                                                             }
                                                                                             addr512:
                                                                                          }
                                                                                          while(true)
                                                                                          {
                                                                                             §§push(_loc5_);
                                                                                             if(_loc10_ || Boolean(param1))
                                                                                             {
                                                                                                addr545:
                                                                                                while(true)
                                                                                                {
                                                                                                   §§push("knockout");
                                                                                                   if(_loc10_)
                                                                                                   {
                                                                                                      addr548:
                                                                                                      while(true)
                                                                                                      {
                                                                                                         §§push(§§pop() == §§pop());
                                                                                                         if(_loc9_)
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                      addr548:
                                                                                                   }
                                                                                                   §§goto(addr560);
                                                                                                }
                                                                                                addr545:
                                                                                             }
                                                                                             §§goto(addr559);
                                                                                          }
                                                                                          addr537:
                                                                                       }
                                                                                       §§goto(addr555);
                                                                                    }
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(§§pop());
                                                                                       if(!_loc9_)
                                                                                       {
                                                                                          if(!§§pop())
                                                                                          {
                                                                                             if(_loc10_)
                                                                                             {
                                                                                                §§pop();
                                                                                                addr432:
                                                                                                if(_loc10_)
                                                                                                {
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(_loc5_);
                                                                                                      if(_loc10_ || Boolean(param1))
                                                                                                      {
                                                                                                         §§push("shadowColor");
                                                                                                         if(_loc10_ || Boolean(this))
                                                                                                         {
                                                                                                            §§goto(addr421);
                                                                                                         }
                                                                                                         §§goto(addr548);
                                                                                                      }
                                                                                                   }
                                                                                                   addr405:
                                                                                                }
                                                                                                while(true)
                                                                                                {
                                                                                                   _loc7_ = new HexColorsPlugin();
                                                                                                   _loc7_.initColor(_filter,_loc5_,_filter[_loc5_],param1[_loc5_]);
                                                                                                   if(!_loc9_)
                                                                                                   {
                                                                                                      _tweens[_tweens.length] = new PropTween(_loc7_,"changeFactor",0,1,_loc5_,false);
                                                                                                   }
                                                                                                   continue loop8;
                                                                                                }
                                                                                                addr432:
                                                                                             }
                                                                                             while(true)
                                                                                             {
                                                                                                §§push(§§pop());
                                                                                                if(_loc9_ && Boolean(param2))
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                             addr480:
                                                                                          }
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          if(!§§pop())
                                                                                          {
                                                                                             if(_loc9_ && Boolean(param3))
                                                                                             {
                                                                                             }
                                                                                             while(true)
                                                                                             {
                                                                                                §§pop();
                                                                                                if(_loc10_)
                                                                                                {
                                                                                                   §§goto(addr537);
                                                                                                }
                                                                                                §§goto(addr569);
                                                                                             }
                                                                                             addr534:
                                                                                          }
                                                                                          §§goto(addr528);
                                                                                       }
                                                                                    }
                                                                                    addr396:
                                                                                 }
                                                                              }
                                                                              addr368:
                                                                           }
                                                                           §§goto(addr551);
                                                                        }
                                                                        addr319:
                                                                     }
                                                                     §§goto(addr577);
                                                                  }
                                                               }
                                                               while(true)
                                                               {
                                                                  if(!§§pop())
                                                                  {
                                                                     continue loop8;
                                                                  }
                                                                  if(_loc10_ || Boolean(this))
                                                                  {
                                                                     §§push(_loc5_);
                                                                     if(_loc9_ && Boolean(this))
                                                                     {
                                                                     }
                                                                  }
                                                                  §§goto(addr432);
                                                               }
                                                            }
                                                         }
                                                         while(true)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(!_loc9_)
                                                               {
                                                                  §§goto(addr432);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr537);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(_loc5_);
                                                               if(_loc9_ && Boolean(param3))
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr545);
                                                         }
                                                      }
                                                      while(true)
                                                      {
                                                         §§push("quality");
                                                         if(_loc10_ || Boolean(param2))
                                                         {
                                                            §§push(§§pop() == §§pop());
                                                            if(!_loc9_)
                                                            {
                                                               §§goto(addr480);
                                                            }
                                                            §§goto(addr561);
                                                         }
                                                         §§goto(addr548);
                                                      }
                                                   }
                                                   while(true)
                                                   {
                                                      §§push("color");
                                                      if(!(_loc9_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop() == §§pop());
                                                         if(_loc10_)
                                                         {
                                                            §§goto(addr368);
                                                         }
                                                         §§goto(addr561);
                                                      }
                                                      §§goto(addr421);
                                                   }
                                                }
                                                addr280:
                                             }
                                             §§goto(addr622);
                                          }
                                       }
                                       addr603:
                                    }
                                    §§goto(addr191);
                                 }
                                 §§push(§§pop());
                                 if(!(_loc9_ && Boolean(this)))
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc10_ || Boolean(param2))
                                       {
                                          §§pop();
                                          if(!_loc9_)
                                          {
                                             addr180:
                                             §§push(_loc8_.addFilter == true);
                                             if(_loc9_ && Boolean(param3))
                                             {
                                             }
                                             §§goto(addr396);
                                          }
                                          §§goto(addr246);
                                       }
                                    }
                                    addr191:
                                    if(§§pop())
                                    {
                                       if(!(_loc9_ && Boolean(param3)))
                                       {
                                          §§push(§§findproperty(_index));
                                          if(_loc10_ || Boolean(this))
                                          {
                                             addr220:
                                             if(_loc8_.index == null)
                                             {
                                                §§push(int(_loc4_.length));
                                             }
                                             §§pop()._index = §§pop();
                                             if(!_loc9_)
                                             {
                                                _loc4_[_index] = param2;
                                                if(!_loc9_)
                                                {
                                                   _target.filters = _loc4_;
                                                   if(_loc9_ && Boolean(param1))
                                                   {
                                                   }
                                                }
                                                §§goto(addr569);
                                             }
                                             §§goto(addr405);
                                          }
                                          §§push(int(_loc8_.index));
                                          if(_loc10_)
                                          {
                                          }
                                          §§goto(addr220);
                                       }
                                       addr257:
                                       this.onComplete = onCompleteTween;
                                       if(_loc10_)
                                       {
                                          addr262:
                                          §§push(param3);
                                          if(!_loc9_)
                                          {
                                             §§push(int(§§pop().length));
                                             if(!_loc9_)
                                             {
                                                _loc6_ = §§pop();
                                                if(!(_loc9_ && Boolean(param3)))
                                                {
                                                   §§goto(addr603);
                                                }
                                                §§goto(addr622);
                                             }
                                             §§goto(addr611);
                                          }
                                          §§goto(addr280);
                                       }
                                       §§goto(addr319);
                                    }
                                    _filter = _loc4_[_index];
                                    if(_loc10_)
                                    {
                                       addr246:
                                       if(_loc8_.remove == true)
                                       {
                                          if(_loc10_)
                                          {
                                             addr252:
                                             _remove = true;
                                             if(_loc10_)
                                             {
                                             }
                                             §§goto(addr558);
                                          }
                                          §§goto(addr257);
                                       }
                                       §§goto(addr262);
                                    }
                                    addr622:
                                    return;
                                 }
                              }
                              while(true)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc10_)
                                    {
                                       §§goto(addr534);
                                    }
                                 }
                                 §§goto(addr551);
                              }
                           }
                           while(true)
                           {
                              §§pop();
                              if(_loc10_ || Boolean(param2))
                              {
                                 §§push(_loc5_);
                                 if(!(_loc9_ && Boolean(param1)))
                                 {
                                    §§goto(addr512);
                                 }
                                 §§goto(addr545);
                              }
                              §§goto(addr537);
                           }
                        }
                        while(true)
                        {
                           §§goto(addr620);
                        }
                        addr619:
                     }
                  }
                  else
                  {
                     _loc6_ = int(_loc4_.length);
                  }
                  while(true)
                  {
                     §§push(_loc6_);
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§push(§§pop());
                        if(_loc10_ || Boolean(param3))
                        {
                           §§push(§§pop() - 1);
                           if(!_loc9_)
                           {
                              _loc6_ = §§pop();
                              if(_loc10_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc10_ || Boolean(param2))
                                    {
                                       addr126:
                                       §§push(_index);
                                       if(!_loc9_)
                                       {
                                          break;
                                       }
                                       §§goto(addr621);
                                    }
                                    §§goto(addr252);
                                 }
                                 else
                                 {
                                    §§push(_loc4_[_loc6_] is _type);
                                    if(_loc10_ || Boolean(param2))
                                    {
                                       if(!§§pop())
                                       {
                                          continue;
                                       }
                                       if(!_loc9_)
                                       {
                                          _index = _loc6_;
                                          if(_loc10_)
                                          {
                                             §§goto(addr126);
                                          }
                                          §§goto(addr180);
                                       }
                                       §§goto(addr558);
                                    }
                                 }
                                 §§goto(addr551);
                              }
                              break;
                           }
                           §§goto(addr620);
                        }
                        §§goto(addr619);
                     }
                     break;
                  }
                  §§goto(addr129);
               }
            }
            §§goto(addr126);
         }
         §§goto(addr37);
         §§push({});
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:PropTween = null;
         var _loc2_:* = int(_tweens.length);
         var _loc4_:Array = _target.filters;
         loop0:
         while(true)
         {
            §§push(_loc2_);
            if(!_loc7_)
            {
               §§push(§§pop());
               if(!(_loc7_ && Boolean(param1)))
               {
                  §§push(§§pop() - 1);
                  if(_loc6_ || Boolean(_loc2_))
                  {
                  }
                  while(true)
                  {
                     _loc2_ = §§pop();
                     §§goto(addr172);
                  }
                  addr171:
               }
               _loc2_ = §§pop();
               if(!(_loc7_ && Boolean(this)))
               {
                  if(!§§pop())
                  {
                     if(_loc6_)
                     {
                        §§push(_loc4_[_index] is _type);
                        if(_loc6_ || Boolean(this))
                        {
                           if(!§§pop())
                           {
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§push(_index = _loc4_.length);
                                 if(!(_loc7_ && Boolean(_loc3_)))
                                 {
                                    _loc2_ = §§pop();
                                    if(!(_loc7_ && Boolean(param1)))
                                    {
                                       §§goto(addr147);
                                    }
                                 }
                                 addr172:
                                 §§goto(addr175);
                              }
                              §§goto(addr181);
                           }
                        }
                        §§goto(addr133);
                     }
                     addr175:
                     loop2:
                     while(true)
                     {
                        if(!§§pop())
                        {
                           if(!_loc7_)
                           {
                              break;
                           }
                        }
                        else
                        {
                           §§push(_loc4_[_loc2_] is _type);
                           while(true)
                           {
                              if(§§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    _index = _loc2_;
                                    if(_loc7_ && Boolean(_loc3_))
                                    {
                                    }
                                    break;
                                 }
                                 break loop2;
                              }
                              addr147:
                              while(true)
                              {
                                 §§push(_loc2_);
                                 if(!(_loc7_ && Boolean(_loc2_)))
                                 {
                                    break loop0;
                                 }
                                 continue loop2;
                              }
                           }
                           addr133:
                        }
                        §§goto(addr181);
                     }
                     _loc4_[_index] = _filter;
                     if(_loc6_)
                     {
                        addr181:
                        §§goto(addr184);
                     }
                  }
                  _loc3_ = _tweens[_loc2_];
                  if(_loc6_)
                  {
                     _loc3_.target[_loc3_.property] = _loc3_.start + _loc3_.change * param1;
                  }
                  continue;
                  addr184:
                  _target.filters = _loc4_;
                  return;
               }
            }
            break;
         }
         while(true)
         {
            §§push(§§pop());
            if(_loc6_ || Boolean(param1))
            {
               §§push(§§pop() - 1);
            }
            §§goto(addr171);
         }
      }
   }
}

