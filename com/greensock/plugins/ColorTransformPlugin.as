package com.greensock.plugins
{
   import com.greensock.*;
   import flash.display.*;
   import flash.geom.ColorTransform;
   
   public class ColorTransformPlugin extends TintPlugin
   {
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && ColorTransformPlugin))
      {
         API = 1;
      }
      
      public function ColorTransformPlugin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               this.propName = "colorTransform";
            }
         }
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc4_:ColorTransform = null;
         var _loc6_:* = null;
         var _loc7_:* = NaN;
         var _loc5_:ColorTransform = new ColorTransform();
         if(!(_loc11_ && Boolean(param3)))
         {
            §§push(param1 is DisplayObject);
            if(_loc10_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(!_loc11_)
                  {
                     _transform = DisplayObject(param1).transform;
                     if(!_loc10_)
                     {
                        addr78:
                        _loc4_ = param1 as ColorTransform;
                     }
                  }
                  _loc4_ = _transform.colorTransform;
                  if(_loc11_ && Boolean(this))
                  {
                  }
                  §§goto(addr89);
               }
               else
               {
                  §§push(param1 is ColorTransform);
                  if(_loc11_)
                  {
                  }
                  §§goto(addr85);
               }
            }
            if(§§pop())
            {
               if(!(_loc11_ && Boolean(param3)))
               {
                  §§goto(addr78);
               }
            }
            else
            {
               addr85:
               return §§pop();
               §§push(false);
            }
         }
         _loc5_.concat(_loc4_);
         addr89:
         var _loc8_:* = 0;
         var _loc9_:* = param2;
         for(_loc8_ in _loc9_)
         {
            §§push(_loc8_);
            if(!_loc11_)
            {
               _loc6_ = §§pop();
               §§push(_loc6_);
               if(!(_loc11_ && param2))
               {
                  §§push("tint");
                  if(!(_loc11_ && Boolean(param1)))
                  {
                     §§push(§§pop() == §§pop());
                     if(!(_loc11_ && param2))
                     {
                        §§push(§§pop());
                        if(_loc10_)
                        {
                           if(!§§pop())
                           {
                              if(!(_loc11_ && Boolean(param1)))
                              {
                                 §§pop();
                                 addr198:
                                 if(_loc10_)
                                 {
                                    §§push(_loc6_);
                                    if(_loc10_)
                                    {
                                       §§push("color");
                                       if(!_loc11_)
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(_loc10_ || Boolean(param1))
                                          {
                                          }
                                       }
                                       addr186:
                                       §§push(§§pop() == §§pop());
                                       if(_loc11_)
                                       {
                                       }
                                       addr195:
                                       §§pop();
                                       if(_loc10_)
                                       {
                                       }
                                       addr219:
                                       §§push(_loc6_);
                                    }
                                 }
                                 §§push(_loc6_);
                                 if(!_loc11_)
                                 {
                                    addr201:
                                    §§push("exposure");
                                    if(_loc10_)
                                    {
                                    }
                                    addr229:
                                    if(§§pop() == §§pop())
                                    {
                                       if(!_loc11_)
                                       {
                                          addr232:
                                       }
                                    }
                                    else
                                    {
                                       _loc5_[_loc6_] = param2[_loc6_];
                                    }
                                    continue;
                                 }
                              }
                              addr207:
                              if(!§§pop())
                              {
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    §§pop();
                                    if(_loc10_)
                                    {
                                       §§goto(addr219);
                                    }
                                    §§goto(addr232);
                                 }
                              }
                              §§goto(addr229);
                           }
                           if(§§pop())
                           {
                              if(_loc10_)
                              {
                                 if(param2[_loc6_] != null)
                                 {
                                    if(_loc10_)
                                    {
                                       _loc5_.color = int(param2[_loc6_]);
                                       if(_loc10_)
                                       {
                                       }
                                    }
                                    §§goto(addr232);
                                 }
                                 continue;
                              }
                              §§goto(addr198);
                           }
                           else
                           {
                              §§push(_loc6_);
                              if(_loc10_)
                              {
                                 §§push("tintAmount");
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    §§goto(addr186);
                                 }
                              }
                           }
                           §§goto(addr201);
                        }
                        addr192:
                        if(!§§pop())
                        {
                           if(_loc10_)
                           {
                              §§goto(addr195);
                           }
                        }
                        §§goto(addr207);
                     }
                     §§push(§§pop());
                     if(!_loc11_)
                     {
                        §§goto(addr192);
                     }
                     §§goto(addr207);
                  }
                  §§push(§§pop() == §§pop());
                  if(!_loc11_)
                  {
                     §§goto(addr207);
                  }
                  §§goto(addr201);
               }
            }
            §§goto(addr201);
            §§push("brightness");
         }
         if(_loc10_ || Boolean(this))
         {
            if(!isNaN(param2.tintAmount))
            {
               if(_loc10_)
               {
               }
               addr291:
               _loc5_.greenOffset *= _loc7_;
               if(_loc10_ || param2)
               {
                  _loc5_.blueOffset *= _loc7_;
                  if(!_loc11_)
                  {
                     _loc5_.redMultiplier = _loc5_.greenMultiplier = _loc5_.blueMultiplier = 1 - param2.tintAmount;
                     if(_loc11_ && Boolean(this))
                     {
                        _loc5_.redMultiplier = _loc5_.greenMultiplier = _loc5_.blueMultiplier = 1 - Math.abs(param2.brightness - 1);
                        addr425:
                        if(_loc10_)
                        {
                        }
                     }
                     §§goto(addr459);
                  }
                  addr337:
               }
            }
            else if(!isNaN(param2.exposure))
            {
               if(!_loc11_)
               {
                  _loc5_.redOffset = _loc5_.greenOffset = _loc5_.blueOffset = 255 * (param2.exposure - 1);
                  if(_loc10_ || Boolean(param1))
                  {
                     addr371:
                     _loc5_.redMultiplier = _loc5_.greenMultiplier = _loc5_.blueMultiplier = 1;
                     if(_loc11_)
                     {
                     }
                     §§goto(addr459);
                  }
               }
               else
               {
                  addr396:
                  _loc5_.redOffset = _loc5_.greenOffset = _loc5_.blueOffset = Math.max(0,(param2.brightness - 1) * 255);
                  if(_loc10_ || Boolean(param1))
                  {
                     §§goto(addr425);
                  }
               }
            }
            else if(!isNaN(param2.brightness))
            {
               if(_loc10_)
               {
                  §§goto(addr396);
               }
               §§goto(addr425);
            }
            init(_loc4_,_loc5_);
            §§goto(addr459);
         }
         §§push(param2.tintAmount / (1 - (_loc5_.redMultiplier + _loc5_.greenMultiplier + _loc5_.blueMultiplier) / 3));
         if(_loc10_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         _loc7_ = §§pop();
         if(!_loc11_)
         {
            _loc5_.redOffset *= _loc7_;
            if(!_loc11_)
            {
               §§goto(addr291);
            }
            §§goto(addr337);
         }
         else
         {
            §§goto(addr371);
         }
      }
   }
}

