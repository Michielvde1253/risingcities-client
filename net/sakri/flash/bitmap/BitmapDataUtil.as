package net.sakri.flash.bitmap
{
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BitmapDataUtil
   {
      public function BitmapDataUtil()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      public static function getPointsMatchingColor(param1:BitmapData, param2:uint) : Vector.<Point>
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc5_:* = 0;
         var _loc3_:Vector.<Point> = new Vector.<Point>();
         var _loc4_:* = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            loop1:
            while(§§pop() < param1.height)
            {
               §§push(0);
               if(_loc6_ || Boolean(param1))
               {
                  _loc5_ = §§pop();
                  if(!_loc7_)
                  {
                     while(true)
                     {
                        §§push(_loc5_);
                        if(_loc7_)
                        {
                           break;
                        }
                        if(§§pop() >= param1.width)
                        {
                           if(_loc7_ && Boolean(_loc3_))
                           {
                           }
                           break loop1;
                        }
                        if(param1.getPixel(_loc5_,_loc4_) == param2)
                        {
                           if(!(_loc7_ && BitmapDataUtil))
                           {
                              _loc3_.push(new Point(_loc5_,_loc4_));
                              if(_loc7_)
                              {
                              }
                           }
                        }
                        §§push(_loc5_);
                        if(_loc7_ && BitmapDataUtil)
                        {
                           break;
                        }
                        §§push(§§pop() + 1);
                        if(!_loc7_)
                        {
                           §§push(§§pop());
                           if(_loc6_ || Boolean(param2))
                           {
                              _loc5_ = §§pop();
                              if(_loc6_)
                              {
                                 continue;
                              }
                              continue loop0;
                           }
                        }
                        else
                        {
                           addr115:
                           §§push(§§pop());
                           if(!_loc7_)
                           {
                              _loc4_ = §§pop();
                              if(_loc7_)
                              {
                                 break loop1;
                              }
                              continue loop0;
                           }
                        }
                        continue loop1;
                        §§push(_loc4_);
                        if(_loc6_)
                        {
                           break;
                        }
                        continue loop1;
                     }
                     §§goto(addr115);
                     §§push(§§pop() + 1);
                  }
                  break;
               }
            }
            return _loc3_;
         }
      }
      
      public static function getPointsMatchingColor32(param1:BitmapData, param2:uint) : Vector.<Point>
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc5_:* = 0;
         var _loc3_:Vector.<Point> = new Vector.<Point>();
         var _loc4_:* = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            loop1:
            while(§§pop() < param1.height)
            {
               §§push(0);
               if(!_loc7_)
               {
                  _loc5_ = §§pop();
                  if(!_loc7_)
                  {
                     loop2:
                     while(true)
                     {
                        §§push(_loc5_);
                        if(!(_loc6_ || Boolean(_loc3_)))
                        {
                           addr110:
                           break;
                           addr94:
                        }
                        while(true)
                        {
                           if(§§pop() >= param1.width)
                           {
                              if(!_loc6_)
                              {
                                 continue loop0;
                              }
                           }
                           else if(param1.getPixel32(_loc5_,_loc4_) == param2)
                           {
                              if(_loc7_ && Boolean(_loc3_))
                              {
                                 continue loop2;
                              }
                              _loc3_.push(new Point(_loc5_,_loc4_));
                              if(_loc7_)
                              {
                              }
                           }
                           §§push(_loc4_);
                           if(!_loc7_)
                           {
                              §§push(§§pop() + 1);
                              break;
                           }
                           break loop2;
                        }
                        §§push(§§pop());
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           break;
                        }
                        continue loop1;
                     }
                     _loc4_ = §§pop();
                     if(_loc7_)
                     {
                        break;
                     }
                     continue loop0;
                     addr86:
                  }
                  while(true)
                  {
                     §§push(_loc5_);
                     if(!_loc6_)
                     {
                        continue loop1;
                     }
                     §§push(§§pop() + 1);
                     if(_loc6_)
                     {
                        §§push(§§pop());
                        if(_loc7_ && Boolean(_loc3_))
                        {
                        }
                        §§goto(addr94);
                     }
                     §§goto(addr110);
                  }
               }
               while(true)
               {
                  _loc5_ = §§pop();
                  if(!(_loc6_ || Boolean(param2)))
                  {
                     continue loop0;
                  }
                  §§goto(addr86);
               }
            }
            return _loc3_;
         }
      }
      
      public static function getNonTransparentPoints(param1:BitmapData, param2:uint = 2, param3:Number = 1, param4:Point = null) : Vector.<Point>
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc7_:* = 0;
         if(!(_loc8_ && Boolean(param2)))
         {
            if(param4 == null)
            {
            }
            addr33:
            var _loc5_:Vector.<Point> = new Vector.<Point>();
            var _loc6_:* = 0;
            loop0:
            while(true)
            {
               §§push(_loc6_);
               loop1:
               while(§§pop() < param1.height)
               {
                  §§push(0);
                  if(_loc9_ || Boolean(param1))
                  {
                     _loc7_ = §§pop();
                     if(_loc9_ || Boolean(param3))
                     {
                        while(true)
                        {
                           §§push(_loc7_);
                           if(!_loc9_)
                           {
                              addr151:
                              break;
                           }
                           if(§§pop() >= param1.width)
                           {
                              if(_loc9_)
                              {
                              }
                              break loop1;
                           }
                           if(param1.getPixel32(_loc7_,_loc6_) > 0)
                           {
                              if(_loc9_ || Boolean(param2))
                              {
                                 _loc5_.push(new Point(_loc7_ / param3 + param4.x,_loc6_ / param3 + param4.y));
                                 if(_loc8_)
                                 {
                                    continue;
                                 }
                              }
                              break loop1;
                           }
                           §§push(_loc7_);
                           if(!(_loc9_ || Boolean(param3)))
                           {
                              continue loop1;
                           }
                           §§push(§§pop());
                           if(!(_loc8_ && Boolean(param2)))
                           {
                              break;
                           }
                           continue loop1;
                        }
                        _loc6_ = §§pop();
                        if(!_loc9_)
                        {
                           break;
                        }
                        continue loop0;
                        addr131:
                     }
                     addr146:
                     §§push(_loc6_);
                     if(!_loc9_)
                     {
                        continue;
                     }
                     addr149:
                     §§goto(addr151);
                     §§push(§§pop() + param2);
                  }
                  while(true)
                  {
                     §§push(param2);
                     if(_loc9_)
                     {
                        §§push(§§pop() + §§pop());
                        if(!(_loc8_ && Boolean(param2)))
                        {
                           §§push(§§pop());
                           if(_loc9_ || Boolean(param3))
                           {
                              _loc7_ = §§pop();
                              if(_loc9_)
                              {
                                 §§goto(addr131);
                              }
                              §§goto(addr146);
                           }
                           §§goto(addr149);
                        }
                        §§goto(addr151);
                     }
                     break;
                  }
                  §§goto(addr149);
               }
               return _loc5_;
            }
         }
         param4 = new Point(0,0);
         §§goto(addr33);
      }
      
      public static function toMonoChrome(param1:BitmapData, param2:uint = 4278190080) : BitmapData
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:BitmapData = param1.clone();
         if(_loc5_)
         {
            _loc3_.threshold(_loc3_,_loc3_.rect,new Point(),">",0,param2);
         }
         return _loc3_;
      }
      
      public static function containsTransparentPixels(param1:BitmapData) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(!param1.transparent)
            {
               if(!(_loc3_ && _loc3_))
               {
                  return false;
               }
            }
         }
         var _loc2_:BitmapData = param1.clone();
         if(_loc4_ || BitmapDataUtil)
         {
            §§goto(addr78);
         }
         §§push(true);
         if(_loc3_ && _loc3_)
         {
         }
         addr78:
         §§push(_loc2_.threshold(param1,param1.rect,new Point(),"<",1,4278190080) > 0);
         if(_loc4_)
         {
            if(!§§pop())
            {
               §§push(false);
            }
         }
         return §§pop();
      }
      
      public static function containsSolidPixels(param1:BitmapData) : Boolean
      {
         var _loc2_:Rectangle = param1.getColorBoundsRect(4278190080,0,false);
         return !_loc2_.equals(new Rectangle());
      }
      
      public static function stripTransparentEdges(param1:BitmapData) : BitmapData
      {
         param1 = stripTransparentEdgeFromTop(param1);
         param1 = stripTransparentEdgeFromBottom(param1);
         param1 = stripTransparentEdgeFromRight(param1);
         return stripTransparentEdgeFromLeft(param1);
      }
      
      public static function stripTransparentEdgeFromTop(param1:BitmapData) : BitmapData
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         if(!_loc7_)
         {
            _loc2_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc2_);
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               loop1:
               while(true)
               {
                  if(§§pop() >= param1.height)
                  {
                     if(!(_loc7_ && Boolean(_loc2_)))
                     {
                        addr151:
                        §§push(_loc4_);
                     }
                     return param1;
                  }
                  §§push(0);
                  if(_loc6_)
                  {
                     _loc3_ = §§pop();
                     if(!_loc6_)
                     {
                        break;
                     }
                     while(true)
                     {
                        §§push(_loc3_);
                        if(_loc6_ || Boolean(param1))
                        {
                        }
                        break;
                     }
                     _loc2_ = §§pop();
                     if(!(_loc6_ || BitmapDataUtil))
                     {
                        break;
                     }
                     continue loop0;
                  }
                  while(true)
                  {
                     if(§§pop() >= param1.width)
                     {
                        if(_loc6_ || Boolean(param1))
                        {
                           addr118:
                           §§push(_loc2_);
                           if(_loc7_)
                           {
                              continue loop1;
                           }
                           addr122:
                           §§push(uint(§§pop() + 1));
                           if(!_loc6_)
                           {
                              break;
                           }
                        }
                        break loop1;
                     }
                     if(param1.getPixel32(_loc3_,_loc2_) != 0)
                     {
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(_loc2_);
                           if(!_loc7_)
                           {
                              §§push(§§pop());
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 _loc4_ = §§pop();
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    §§goto(addr151);
                                 }
                                 else
                                 {
                                    §§goto(addr100);
                                 }
                              }
                           }
                           addr79:
                           §§push(§§pop() + 1);
                           if(_loc6_)
                           {
                              §§push(§§pop());
                              if(!(_loc6_ || BitmapDataUtil))
                              {
                                 continue;
                              }
                              _loc3_ = §§pop();
                              if(_loc6_)
                              {
                                 §§goto(addr100);
                              }
                              else
                              {
                                 §§goto(addr161);
                              }
                           }
                        }
                        else
                        {
                           §§goto(addr118);
                        }
                        §§goto(addr122);
                     }
                     else
                     {
                        §§push(_loc3_);
                        if(!(_loc7_ && Boolean(_loc2_)))
                        {
                           §§goto(addr79);
                        }
                     }
                     §§goto(addr125);
                  }
               }
               var _loc5_:BitmapData = new BitmapData(param1.width,param1.height - _loc4_,true,0);
               _loc5_.draw(param1,new Matrix(1,0,0,1,0,-_loc4_));
               return _loc5_;
               addr163:
            }
            if(§§pop() == 0)
            {
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§goto(addr161);
               }
            }
            §§goto(addr163);
         }
      }
      
      public static function stripTransparentEdgeFromBottom(param1:BitmapData) : BitmapData
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = uint(param1.height);
         if(_loc7_)
         {
            _loc2_ = param1.height;
         }
         loop0:
         while(true)
         {
            §§push(_loc2_);
            loop1:
            while(true)
            {
               §§push(-1);
               while(true)
               {
                  if(§§pop() <= §§pop())
                  {
                     if(!_loc6_)
                     {
                        addr162:
                        if(_loc4_ == param1.height)
                        {
                           if(_loc7_)
                           {
                           }
                        }
                     }
                     var _loc5_:BitmapData = new BitmapData(param1.width,_loc4_,true,0);
                     _loc5_.draw(param1);
                     return _loc5_;
                  }
                  §§push(0);
                  if(!_loc6_)
                  {
                     §§push(§§pop());
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        _loc3_ = §§pop();
                        if(_loc7_ || Boolean(param1))
                        {
                           while(true)
                           {
                              §§push(_loc3_);
                              if(_loc7_ || Boolean(param1))
                              {
                                 loop4:
                                 while(true)
                                 {
                                    if(§§pop() >= param1.width)
                                    {
                                       if(!(_loc6_ && Boolean(_loc3_)))
                                       {
                                          §§push(_loc2_);
                                          if(!_loc6_)
                                          {
                                             §§push(§§pop() - 1);
                                             if(_loc6_)
                                             {
                                                continue loop1;
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr162);
                                       }
                                    }
                                    else
                                    {
                                       if(param1.getPixel32(_loc3_,_loc2_) != 0)
                                       {
                                          if(_loc7_)
                                          {
                                             §§push(_loc2_);
                                             if(_loc7_ || Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          break;
                                       }
                                       §§push(_loc3_);
                                       if(!(_loc7_ || Boolean(param1)))
                                       {
                                          continue;
                                       }
                                       while(true)
                                       {
                                          §§push(§§pop() + 1);
                                          addr112:
                                          while(true)
                                          {
                                             §§push(§§pop());
                                             if(_loc6_ && BitmapDataUtil)
                                             {
                                                continue loop4;
                                             }
                                          }
                                       }
                                       addr111:
                                    }
                                    _loc2_ = §§pop();
                                    if(!_loc7_)
                                    {
                                       break;
                                    }
                                    continue loop0;
                                 }
                              }
                              break;
                           }
                           §§goto(addr162);
                           addr123:
                        }
                     }
                     while(true)
                     {
                        _loc3_ = §§pop();
                        if(!_loc7_)
                        {
                           break;
                        }
                        §§goto(addr123);
                     }
                  }
                  while(true)
                  {
                     §§push(1);
                     if(_loc6_ && BitmapDataUtil)
                     {
                        break;
                     }
                     §§push(§§pop() + §§pop());
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           _loc4_ = §§pop();
                           if(_loc7_)
                           {
                           }
                           §§goto(addr162);
                        }
                        else
                        {
                           §§goto(addr111);
                        }
                     }
                     §§goto(addr112);
                  }
                  continue;
                  continue loop0;
                  return param1;
               }
            }
         }
      }
      
      public static function stripTransparentEdgeFromLeft(param1:BitmapData) : BitmapData
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         if(_loc7_)
         {
            _loc2_ = 0;
         }
         while(true)
         {
            §§push(_loc2_);
            if(_loc7_ || Boolean(_loc3_))
            {
               if(§§pop() >= param1.width)
               {
                  if(_loc7_)
                  {
                     addr147:
                     §§push(_loc4_);
                  }
               }
               else
               {
                  §§push(0);
                  if(_loc7_)
                  {
                     _loc3_ = §§pop();
                     if(!(_loc6_ && BitmapDataUtil))
                     {
                        loop1:
                        while(true)
                        {
                           §§push(_loc3_);
                           if(!_loc6_)
                           {
                              while(true)
                              {
                                 if(§§pop() >= param1.height)
                                 {
                                    if(!_loc6_)
                                    {
                                       addr119:
                                       §§push(_loc2_);
                                       if(!_loc6_)
                                       {
                                          break loop1;
                                       }
                                       break;
                                    }
                                 }
                                 else
                                 {
                                    if(param1.getPixel32(_loc2_,_loc3_) == 0)
                                    {
                                       §§push(_loc3_);
                                       if(_loc7_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop() + 1);
                                          if(!(_loc6_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop());
                                             if(!(_loc6_ && BitmapDataUtil))
                                             {
                                                §§goto(addr103);
                                             }
                                             break loop1;
                                          }
                                          addr123:
                                          §§push(§§pop());
                                          if(!(_loc7_ || Boolean(_loc3_)))
                                          {
                                             break;
                                          }
                                       }
                                       break;
                                    }
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                       §§push(_loc2_);
                                       if(!(_loc7_ || Boolean(_loc2_)))
                                       {
                                          continue;
                                       }
                                       §§push(§§pop());
                                       if(_loc7_)
                                       {
                                          _loc4_ = §§pop();
                                          if(_loc7_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr103:
                                          _loc3_ = §§pop();
                                          if(_loc7_ || Boolean(_loc2_))
                                          {
                                             continue loop1;
                                          }
                                          §§goto(addr119);
                                       }
                                    }
                                 }
                              }
                           }
                           break;
                        }
                        §§goto(addr123);
                        §§push(§§pop() + 1);
                     }
                     §§goto(addr147);
                  }
                  _loc2_ = §§pop();
                  if(_loc7_)
                  {
                     continue;
                  }
               }
               §§goto(addr157);
            }
            if(§§pop() == 0)
            {
               if(_loc7_ || BitmapDataUtil)
               {
                  addr157:
                  return param1;
               }
            }
            var _loc5_:BitmapData = new BitmapData(param1.width - _loc4_,param1.height,true,0);
            _loc5_.draw(param1,new Matrix(1,0,0,1,-_loc4_,0));
            return _loc5_;
         }
      }
      
      public static function stripTransparentEdgeFromRight(param1:BitmapData) : BitmapData
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = uint(param1.width);
         if(!_loc6_)
         {
            _loc2_ = param1.width;
         }
         loop0:
         while(true)
         {
            §§push(_loc2_);
            loop1:
            while(true)
            {
               §§push(-1);
               loop2:
               while(true)
               {
                  if(§§pop() <= §§pop())
                  {
                     if(!_loc6_)
                     {
                        addr148:
                        if(_loc4_ == param1.width)
                        {
                           if(!_loc6_)
                           {
                              break;
                           }
                        }
                     }
                  }
                  else
                  {
                     §§push(0);
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        §§push(§§pop());
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           _loc3_ = §§pop();
                           if(_loc7_)
                           {
                           }
                           loop3:
                           while(true)
                           {
                              §§push(_loc3_);
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 while(true)
                                 {
                                    if(§§pop() >= param1.height)
                                    {
                                       if(!_loc7_)
                                       {
                                          break;
                                       }
                                    }
                                    else
                                    {
                                       if(param1.getPixel32(_loc2_,_loc3_) != 0)
                                       {
                                          if(_loc7_)
                                          {
                                             §§push(_loc2_);
                                             if(!_loc6_)
                                             {
                                                §§push(1);
                                                if(_loc7_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc7_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc6_ && Boolean(_loc3_))
                                                      {
                                                      }
                                                   }
                                                   addr110:
                                                   _loc3_ = §§pop();
                                                   if(_loc6_)
                                                   {
                                                      break;
                                                   }
                                                   continue loop3;
                                                }
                                                continue loop2;
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(_loc3_);
                                          if(!(_loc7_ || Boolean(param1)))
                                          {
                                             continue;
                                          }
                                          §§push(§§pop() + 1);
                                       }
                                       §§push(§§pop());
                                       if(_loc6_)
                                       {
                                          continue;
                                       }
                                       §§goto(addr110);
                                    }
                                    §§push(_loc2_);
                                    if(_loc6_)
                                    {
                                    }
                                    break loop3;
                                 }
                              }
                              §§goto(addr148);
                           }
                           addr132:
                           _loc2_ = §§pop();
                           if(!_loc7_)
                           {
                              break;
                           }
                           continue loop0;
                        }
                        _loc4_ = §§pop();
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           §§goto(addr148);
                        }
                     }
                     §§push(§§pop() - 1);
                     if(_loc6_)
                     {
                        continue loop1;
                     }
                     §§goto(addr132);
                  }
                  var _loc5_:BitmapData = new BitmapData(_loc4_,param1.height,true,0);
                  _loc5_.draw(param1);
                  return _loc5_;
               }
               return param1;
            }
         }
      }
      
      public static function getFirstNonTransparentPixel(param1:BitmapData, param2:uint = 0) : Point
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:BitmapData = null;
         var _loc3_:Rectangle = new Rectangle(0,0,param1.width,1);
         var _loc4_:Point = new Point();
         if(!_loc9_)
         {
            _loc3_.y = param2;
         }
         while(_loc3_.y < param1.height)
         {
            if(param1.hitTest(_loc4_,1,_loc3_))
            {
               if(_loc9_ && Boolean(_loc3_))
               {
                  break;
               }
               _loc5_ = new BitmapData(param1.width,1,true,0);
               _loc5_.copyPixels(param1,_loc3_,_loc4_);
               if(!_loc9_)
               {
                  return _loc3_.topLeft.add(_loc5_.getColorBoundsRect(4278190080,0,false).topLeft);
               }
            }
            var _loc6_:* = _loc3_;
            var _loc7_:* = _loc6_.y + 1;
            if(_loc8_)
            {
               _loc6_.y = _loc7_;
            }
            if(_loc9_ && BitmapDataUtil)
            {
               break;
            }
         }
         return null;
      }
      
      public static function getFirstNonTransparentPixel2(param1:BitmapData) : Point
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:BitmapData = null;
         var _loc4_:Rectangle = null;
         var _loc2_:Rectangle = param1.getColorBoundsRect(4278190080,0,false);
         if(!_loc6_)
         {
            if(_loc2_.width > 0)
            {
            }
            §§goto(addr88);
         }
         _loc3_ = new BitmapData(_loc2_.width,1,true,0);
         if(_loc5_ || Boolean(_loc2_))
         {
            _loc3_.copyPixels(param1,_loc2_,new Point());
         }
         _loc4_ = _loc3_.getColorBoundsRect(4278190080,0,false);
         if(_loc5_ || BitmapDataUtil)
         {
            return _loc2_.topLeft.add(_loc4_.topLeft);
         }
         addr88:
         return null;
      }
      
      public static function getFirstNonTransparentPixelLooping(param1:BitmapData) : Point
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:uint = uint(param1.height);
         var _loc5_:uint = uint(param1.width);
         if(!_loc7_)
         {
            _loc3_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc3_);
            loop1:
            while(true)
            {
               §§push(_loc4_);
               loop2:
               while(§§pop() < §§pop())
               {
                  §§push(0);
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     _loc2_ = §§pop();
                     if(!_loc7_)
                     {
                        while(true)
                        {
                           §§push(_loc2_);
                           if(_loc7_ && Boolean(_loc3_))
                           {
                           }
                           break;
                        }
                        addr145:
                        _loc3_ = §§pop();
                        if(!_loc6_)
                        {
                           break;
                        }
                        continue loop0;
                        addr112:
                     }
                     while(true)
                     {
                        §§push(_loc2_);
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop() + 1);
                           if(!(_loc7_ && BitmapDataUtil))
                           {
                              §§push(§§pop());
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 _loc2_ = §§pop();
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                    §§goto(addr112);
                                 }
                                 break loop2;
                              }
                           }
                           addr142:
                           §§push(§§pop());
                           if(!_loc6_)
                           {
                              continue loop1;
                           }
                        }
                        §§goto(addr145);
                     }
                     addr80:
                  }
                  while(true)
                  {
                     §§push(_loc5_);
                     if(!_loc6_)
                     {
                        break;
                     }
                     if(§§pop() >= §§pop())
                     {
                        if(_loc7_)
                        {
                           continue loop0;
                        }
                        §§push(_loc3_);
                        if(_loc7_ && BitmapDataUtil)
                        {
                           continue loop1;
                        }
                        §§goto(addr142);
                        §§push(§§pop() + 1);
                     }
                     else if(param1.getPixel32(_loc2_,_loc3_) > 0)
                     {
                        if(!(_loc7_ && Boolean(_loc2_)))
                        {
                           return new Point(_loc2_,_loc3_);
                        }
                        §§goto(addr145);
                     }
                     else
                     {
                        §§goto(addr80);
                     }
                     §§goto(addr145);
                  }
               }
               return null;
            }
         }
      }
      
      public static function getFirstNonTransparentPixelFloodFill(param1:BitmapData, param2:uint = 4294967040) : Point
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:BitmapData = null;
         var _loc6_:Rectangle = null;
         var _loc4_:Matrix = new Matrix();
         var _loc5_:int = 0;
         while(_loc5_ < param1.height)
         {
            _loc4_.ty = -_loc5_;
            if(!_loc8_)
            {
               break;
            }
            _loc3_ = new BitmapData(param1.width,1,true,0);
            if(_loc8_ || Boolean(param2))
            {
               _loc3_.draw(param1,_loc4_);
               if(_loc7_)
               {
               }
               addr68:
               _loc6_ = _loc3_.getColorBoundsRect(4294967295,param2);
               if(_loc6_.width != param1.width)
               {
                  if(_loc8_ || Boolean(param2))
                  {
                     return new Point(_loc5_,_loc6_.width);
                  }
               }
               _loc3_.dispose();
               if(!_loc7_)
               {
                  _loc5_++;
               }
               continue;
            }
            _loc3_.floodFill(0,0,param2);
            §§goto(addr68);
         }
         return null;
      }
      
      public static function getFirstNonTransparentPixelHitTest(param1:BitmapData, param2:uint = 4294967040) : Point
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc5_:BitmapData = null;
         var _loc6_:Matrix = null;
         var _loc7_:Rectangle = null;
         var _loc3_:Rectangle = new Rectangle(0,0,param1.width,1);
         var _loc4_:* = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            while(§§pop() < param1.height)
            {
               if(param1.hitTest(new Point(),1,_loc3_))
               {
                  if(_loc11_ || BitmapDataUtil)
                  {
                     _loc5_ = new BitmapData(param1.width,1,true,0);
                     _loc6_ = new Matrix(1,0,0,1,0,-_loc4_);
                     if(_loc11_ || Boolean(param2))
                     {
                        _loc5_.draw(param1,_loc6_);
                        if(_loc11_)
                        {
                        }
                        addr96:
                        _loc7_ = _loc5_.getColorBoundsRect(4294967295,param2);
                        if(!_loc10_)
                        {
                           return new Point(_loc7_.width,_loc4_);
                        }
                     }
                     _loc5_.floodFill(0,0,param2);
                     §§goto(addr96);
                  }
                  break;
               }
               var _loc8_:* = _loc3_;
               var _loc9_:* = _loc8_.y + 1;
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  _loc8_.y = _loc9_;
               }
               if(!_loc11_)
               {
                  break;
               }
               §§push(_loc4_);
               if(!_loc10_)
               {
                  §§push(uint(§§pop() + 1));
                  if(!_loc10_)
                  {
                     _loc4_ = §§pop();
                     if(!_loc11_)
                     {
                        break;
                     }
                     continue loop0;
                  }
               }
            }
            return null;
         }
      }
      
      public static function changeEdgePixels(param1:BitmapData, param2:uint) : BitmapData
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc11_:Point = null;
         var _loc5_:uint = uint(param1.height);
         var _loc6_:uint = uint(param1.width);
         §§push(_loc5_);
         if(!_loc13_)
         {
            §§push(uint(§§pop() - 1));
         }
         var _loc7_:* = §§pop();
         §§push(_loc6_);
         if(!(_loc13_ && Boolean(param1)))
         {
            §§push(uint(§§pop() - 1));
         }
         var _loc8_:* = §§pop();
         var _loc9_:Vector.<Point> = new Vector.<Point>();
         if(!(_loc13_ && Boolean(_loc3_)))
         {
            _loc4_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc4_);
            if(!_loc13_)
            {
               loop1:
               while(true)
               {
                  §§push(_loc5_);
                  loop2:
                  while(true)
                  {
                     if(§§pop() < §§pop())
                     {
                        §§push(0);
                        if(_loc14_ || BitmapDataUtil)
                        {
                           _loc3_ = §§pop();
                           if(!(_loc14_ || BitmapDataUtil))
                           {
                              continue loop0;
                           }
                           loop3:
                           while(true)
                           {
                              §§push(_loc3_);
                              if(_loc14_ || Boolean(param2))
                              {
                                 §§push(_loc6_);
                                 if(_loc13_)
                                 {
                                    continue loop2;
                                 }
                                 loop4:
                                 while(true)
                                 {
                                    if(§§pop() >= §§pop())
                                    {
                                       if(_loc14_)
                                       {
                                          addr372:
                                          §§push(_loc4_);
                                          if(!(_loc13_ && Boolean(param2)))
                                          {
                                             §§push(§§pop() + 1);
                                          }
                                          break;
                                       }
                                       continue loop0;
                                    }
                                    if(param1.getPixel32(_loc3_,_loc4_) > 0)
                                    {
                                       if(_loc13_)
                                       {
                                          continue loop3;
                                       }
                                       §§push(_loc4_);
                                       if(_loc14_ || Boolean(param2))
                                       {
                                          §§push(!§§pop());
                                          if(!_loc13_)
                                          {
                                             §§push(§§pop());
                                             if(!(_loc13_ && Boolean(param1)))
                                             {
                                                if(!§§pop())
                                                {
                                                   if(!(_loc13_ && Boolean(param1)))
                                                   {
                                                      §§pop();
                                                      if(!(_loc13_ && Boolean(param2)))
                                                      {
                                                         §§push(_loc3_);
                                                         if(_loc14_ || Boolean(param2))
                                                         {
                                                            addr288:
                                                            §§push(!§§pop());
                                                            if(_loc13_)
                                                            {
                                                            }
                                                            while(true)
                                                            {
                                                               §§pop();
                                                               if(_loc13_)
                                                               {
                                                               }
                                                            }
                                                            addr288:
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(§§pop() + 1);
                                                            if(_loc14_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc14_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                         addr344:
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(param1.getPixel32(_loc3_,_loc4_ - 1) > 0);
                                                         if(_loc14_ || BitmapDataUtil)
                                                         {
                                                            addr305:
                                                            while(true)
                                                            {
                                                               §§push(§§pop());
                                                               addr306:
                                                               while(true)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(!(_loc13_ && Boolean(param1)))
                                                                     {
                                                                        while(true)
                                                                        {
                                                                           §§pop();
                                                                           if(!_loc13_)
                                                                           {
                                                                              §§push(param1.getPixel32(_loc3_,_loc4_ + 1) > 0);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr372);
                                                                           }
                                                                        }
                                                                        addr314:
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                            addr305:
                                                         }
                                                         while(true)
                                                         {
                                                            if(!§§pop())
                                                            {
                                                               if(!_loc14_)
                                                               {
                                                                  continue loop3;
                                                               }
                                                               while(true)
                                                               {
                                                                  _loc9_.push(new Point(_loc3_,_loc4_));
                                                                  if(_loc13_ && Boolean(param2))
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                   }
                                                }
                                                §§push(§§pop());
                                                if(!(_loc13_ && Boolean(_loc3_)))
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(_loc13_)
                                                      {
                                                      }
                                                      addr178:
                                                      §§pop();
                                                      if(_loc14_ || Boolean(_loc3_))
                                                      {
                                                         addr186:
                                                         §§push(_loc3_);
                                                         if(_loc13_ && BitmapDataUtil)
                                                         {
                                                         }
                                                         break;
                                                      }
                                                      while(true)
                                                      {
                                                      }
                                                      addr233:
                                                   }
                                                   addr167:
                                                   §§push(§§pop());
                                                   if(_loc13_)
                                                   {
                                                   }
                                                   §§goto(addr306);
                                                }
                                             }
                                             addr205:
                                             if(!§§pop())
                                             {
                                                if(_loc14_ || BitmapDataUtil)
                                                {
                                                   §§goto(addr178);
                                                }
                                                while(true)
                                                {
                                                   §§pop();
                                                   if(!_loc14_)
                                                   {
                                                      continue loop0;
                                                   }
                                                   §§push(param1.getPixel32(_loc3_ + 1,_loc4_) > 0);
                                                   if(!(_loc13_ && Boolean(param2)))
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc13_)
                                                         {
                                                            while(true)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc14_ || Boolean(_loc3_))
                                                                  {
                                                                     §§goto(addr288);
                                                                  }
                                                               }
                                                               §§goto(addr305);
                                                            }
                                                            addr280:
                                                         }
                                                         §§goto(addr306);
                                                      }
                                                      addr277:
                                                   }
                                                   §§goto(addr314);
                                                }
                                                addr259:
                                             }
                                             while(true)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc13_ && Boolean(param2)))
                                                   {
                                                      _loc9_.push(new Point(_loc3_,_loc4_));
                                                      if(!(_loc13_ && BitmapDataUtil))
                                                      {
                                                         §§goto(addr233);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr372);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr328);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(param1.getPixel32(_loc3_ - 1,_loc4_) > 0);
                                                   if(!(_loc13_ && Boolean(param1)))
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(§§pop());
                                                         if(!(_loc13_ && BitmapDataUtil))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc14_)
                                                               {
                                                                  §§goto(addr259);
                                                               }
                                                               §§goto(addr288);
                                                            }
                                                            §§goto(addr277);
                                                         }
                                                         §§goto(addr280);
                                                      }
                                                      addr248:
                                                   }
                                                   §§goto(addr305);
                                                }
                                             }
                                             addr205:
                                          }
                                          §§pop();
                                          if(!_loc13_)
                                          {
                                             §§push(_loc4_);
                                             if(_loc14_)
                                             {
                                                §§push(_loc7_);
                                                if(!_loc14_)
                                                {
                                                   continue loop2;
                                                }
                                                §§push(§§pop() == §§pop());
                                                if(!(_loc13_ && Boolean(_loc3_)))
                                                {
                                                   §§goto(addr167);
                                                }
                                                §§goto(addr205);
                                             }
                                          }
                                          §§goto(addr186);
                                       }
                                       while(true)
                                       {
                                          _loc3_ = §§pop();
                                          if(_loc14_ || Boolean(param1))
                                          {
                                             continue loop3;
                                          }
                                          continue loop0;
                                       }
                                    }
                                    while(true)
                                    {
                                       §§push(_loc3_);
                                       if(!_loc13_)
                                       {
                                          §§goto(addr344);
                                       }
                                       break loop4;
                                    }
                                    §§push(§§pop());
                                    if(!(_loc13_ && Boolean(_loc3_)))
                                    {
                                       break;
                                    }
                                    continue loop1;
                                 }
                              }
                              _loc4_ = §§pop();
                              if(!(_loc13_ && BitmapDataUtil))
                              {
                                 continue loop0;
                              }
                           }
                        }
                        while(true)
                        {
                           §§push(_loc8_);
                           if(_loc14_)
                           {
                              §§push(§§pop() == §§pop());
                              if(!(_loc13_ && Boolean(param1)))
                              {
                                 §§goto(addr205);
                              }
                              §§goto(addr248);
                           }
                           §§goto(addr369);
                        }
                     }
                  }
               }
            }
            var _loc10_:* = §§pop();
            var _loc12_:* = 0;
            if(_loc14_)
            {
               addr442:
               if(_loc12_ < _loc10_)
               {
                  _loc11_ = _loc9_[_loc12_];
                  if(_loc14_)
                  {
                     param1.setPixel32(_loc11_.x,_loc11_.y,param2);
                     if(_loc14_)
                     {
                     }
                     §§goto(addr442);
                  }
                  §§push(_loc12_);
                  if(_loc14_)
                  {
                     §§push(uint(§§pop() + 1));
                  }
                  _loc12_ = §§pop();
                  §§goto(addr442);
               }
            }
            return param1;
         }
      }
   }
}

