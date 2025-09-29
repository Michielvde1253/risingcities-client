package net.bigpoint.cityrama.view.common.skins
{
   import flash.display.Graphics;
   import flash.filters.DropShadowFilter;
   import flash.geom.Rectangle;
   import mx.controls.ToolTip;
   import mx.core.EdgeMetrics;
   import mx.core.IRectangularBorder;
   import mx.graphics.RectangularDropShadow;
   import mx.styles.ISimpleStyleClient;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class ToolTipBorder extends SkinnableComponent implements IRectangularBorder, ISimpleStyleClient
   {
      private var dropShadow:RectangularDropShadow;
      
      private var _borderMetrics:EdgeMetrics;
      
      public function ToolTipBorder()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               setStyle("skinClass",ToolTipBorderSkin);
            }
         }
      }
      
      public function get borderMetrics() : EdgeMetrics
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§push(this._borderMetrics);
            if(_loc4_ || _loc3_)
            {
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     return this._borderMetrics;
                  }
               }
            }
         }
         var _loc1_:String = getStyle("borderStyle");
         var _loc2_:* = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§push("errorTipRight");
            if(_loc4_ || Boolean(this))
            {
               §§push(_loc2_);
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr193);
               }
               addr192:
               if(§§pop() === §§pop())
               {
                  addr193:
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr201);
                  }
                  else
                  {
                     §§push("errorTipAbove");
                     if(_loc4_ || Boolean(_loc1_))
                     {
                     }
                     addr191:
                     §§push(_loc2_);
                  }
                  §§push(2);
                  if(!_loc3_)
                  {
                     addr196:
                  }
                  §§goto(addr201);
               }
               else
               {
                  §§push(3);
               }
               §§goto(addr201);
            }
            §§push(_loc2_);
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(1);
                     if(_loc3_)
                     {
                        §§goto(addr196);
                     }
                  }
                  §§goto(addr201);
               }
               else
               {
                  §§goto(addr191);
                  §§push("errorTipBelow");
               }
               §§goto(addr193);
            }
            §§goto(addr192);
         }
         §§push(0);
         if(_loc4_ || _loc3_)
         {
         }
         addr201:
         switch(§§pop())
         {
            case 0:
               this._borderMetrics = new EdgeMetrics(15,1,3,3);
               if(_loc3_ && _loc3_)
               {
               }
               break;
            case 1:
               this._borderMetrics = new EdgeMetrics(3,1,3,15);
               if(!_loc3_)
               {
                  break;
               }
               addr87:
               break;
            case 2:
               this._borderMetrics = new EdgeMetrics(3,13,3,3);
               if(_loc3_)
               {
                  addr111:
                  break;
               }
               §§goto(addr87);
               break;
            default:
               this._borderMetrics = new EdgeMetrics(3,1,3,3);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr111);
               }
         }
         return this._borderMetrics;
      }
      
      override public function styleChanged(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(param1);
            if(_loc2_)
            {
               §§push("borderStyle");
               if(!_loc3_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc2_)
                  {
                     §§push(§§pop());
                     if(!_loc3_)
                     {
                        if(!§§pop())
                        {
                           if(_loc2_ || Boolean(param1))
                           {
                           }
                           addr83:
                           §§pop();
                           if(_loc2_ || _loc2_)
                           {
                              §§push(param1);
                           }
                           this._borderMetrics = null;
                           if(!_loc3_)
                           {
                              addr102:
                              invalidateDisplayList();
                           }
                        }
                        addr67:
                        §§push(§§pop());
                     }
                     if(!§§pop())
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           §§goto(addr83);
                        }
                     }
                     addr94:
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§goto(addr83);
                        }
                     }
                     §§goto(addr102);
                  }
                  §§pop();
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(param1);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push("styleName");
                     }
                  }
                  §§goto(addr102);
               }
               §§push(§§pop() == §§pop());
               if(!_loc3_)
               {
                  §§goto(addr67);
               }
            }
            §§goto(addr94);
            §§push(§§pop() == null);
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         if(_loc10_)
         {
            super.updateDisplayList(param1,param2);
            if(_loc10_ || Boolean(this))
            {
            }
            addr39:
            var _loc3_:String = getStyle("borderStyle");
            var _loc4_:uint = uint(getStyle("backgroundColor"));
            var _loc5_:Number = Number(getStyle("backgroundAlpha"));
            var _loc6_:uint = uint(getStyle("borderColor"));
            var _loc7_:Number = Number(getStyle("cornerRadius"));
            var _loc8_:Graphics = graphics;
            _loc8_.clear();
            if(_loc10_)
            {
               filters = [];
            }
            var _loc9_:* = _loc3_;
            if(!_loc11_)
            {
               §§push("none");
               if(!_loc11_)
               {
                  §§push(_loc9_);
                  if(!(_loc11_ && Boolean(param2)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc11_ && Boolean(this)))
                        {
                           §§push(0);
                           if(_loc11_ && Boolean(param2))
                           {
                           }
                        }
                        else
                        {
                           addr425:
                           §§push(2);
                           if(!_loc10_)
                           {
                              addr435:
                           }
                        }
                     }
                     else
                     {
                        §§push("errorTipRight");
                        if(_loc10_)
                        {
                           §§push(_loc9_);
                           if(!_loc11_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    §§push(1);
                                    if(_loc10_ || Boolean(param1))
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr425);
                                 }
                                 §§goto(addr435);
                              }
                              else
                              {
                                 §§push("errorTipAbove");
                                 if(_loc10_ || Boolean(this))
                                 {
                                    §§push(_loc9_);
                                    if(_loc11_)
                                    {
                                    }
                                 }
                              }
                           }
                           if(§§pop() === §§pop())
                           {
                              if(!_loc11_)
                              {
                                 §§goto(addr425);
                              }
                           }
                           else
                           {
                              §§push("errorTipBelow");
                           }
                        }
                     }
                     §§goto(addr440);
                  }
                  §§goto(addr431);
               }
               addr431:
               if(§§pop() !== §§pop())
               {
                  §§push(4);
               }
               addr440:
               switch(§§pop())
               {
                  case 0:
                     break;
                  case 1:
                     drawRoundRect(11,0,param1 - 11,param2 - 2,3,_loc6_,_loc5_);
                     if(!(_loc11_ && Boolean(this)))
                     {
                        _loc8_.beginFill(_loc6_,_loc5_);
                        if(!_loc11_)
                        {
                           _loc8_.moveTo(11,7);
                           if(!(_loc11_ && Boolean(_loc3_)))
                           {
                              _loc8_.lineTo(0,13);
                              if(_loc10_ || Boolean(_loc3_))
                              {
                                 _loc8_.lineTo(11,19);
                                 if(_loc10_ || Boolean(_loc3_))
                                 {
                                    _loc8_.moveTo(11,7);
                                    if(!_loc11_)
                                    {
                                       _loc8_.endFill();
                                       if(_loc10_)
                                       {
                                          filters = [new DropShadowFilter(2,90,0,0.4)];
                                          if(!(_loc11_ && Boolean(param2)))
                                          {
                                             break;
                                          }
                                          addr189:
                                          _loc8_.moveTo(9,param2 - 13);
                                          if(!_loc11_)
                                          {
                                             _loc8_.lineTo(15,param2 - 2);
                                             if(_loc11_ && Boolean(this))
                                             {
                                                addr289:
                                                _loc8_.moveTo(9,11);
                                                if(_loc11_)
                                                {
                                                }
                                                break;
                                             }
                                             addr295:
                                             _loc8_.lineTo(15,0);
                                             if(_loc10_ || Boolean(param2))
                                             {
                                             }
                                          }
                                          _loc8_.lineTo(21,param2 - 13);
                                          if(_loc10_ || Boolean(_loc3_))
                                          {
                                             _loc8_.moveTo(9,param2 - 13);
                                             if(!_loc10_)
                                             {
                                                §§goto(addr295);
                                             }
                                          }
                                       }
                                    }
                                    addr322:
                                    filters = [new DropShadowFilter(2,90,0,0.4)];
                                    if(!(_loc10_ || Boolean(this)))
                                    {
                                       addr348:
                                       break;
                                    }
                                 }
                                 _loc8_.lineTo(21,11);
                                 if(_loc10_)
                                 {
                                 }
                                 addr318:
                                 _loc8_.endFill();
                                 if(!_loc11_)
                                 {
                                    §§goto(addr322);
                                 }
                              }
                              addr312:
                              _loc8_.moveTo(10,11);
                              if(_loc10_)
                              {
                                 §§goto(addr318);
                              }
                           }
                           addr238:
                           _loc8_.endFill();
                           if(_loc11_ && Boolean(param1))
                           {
                           }
                        }
                        break;
                     }
                     filters = [new DropShadowFilter(2,90,0,0.4)];
                     if(!_loc11_)
                     {
                        addr258:
                        break;
                     }
                     §§goto(addr312);
                     break;
                  case 2:
                     drawRoundRect(0,0,param1,param2 - 13,3,_loc6_,_loc5_);
                     if(_loc10_)
                     {
                        _loc8_.beginFill(_loc6_,_loc5_);
                        if(!(_loc11_ && Boolean(param1)))
                        {
                           §§goto(addr189);
                        }
                        §§goto(addr258);
                     }
                     §§goto(addr238);
                  case 3:
                     drawRoundRect(0,11,param1,param2 - 13,3,_loc6_,_loc5_);
                     if(_loc10_ || Boolean(this))
                     {
                        _loc8_.beginFill(_loc6_,_loc5_);
                        if(_loc10_ || Boolean(_loc3_))
                        {
                           §§goto(addr289);
                        }
                        break;
                     }
                     §§goto(addr295);
                  default:
                     ToolTip(parent).setStyle("styleName","fontABold");
                     if(!_loc11_)
                     {
                        §§goto(addr348);
                     }
               }
               return;
               §§push(_loc9_);
            }
            §§push(3);
            if(!_loc11_)
            {
               §§goto(addr435);
            }
            §§goto(addr440);
         }
         skin.width = param1;
         if(_loc10_ || Boolean(param1))
         {
            skin.height = param2;
         }
         §§goto(addr39);
      }
      
      public function layoutBackgroundImage() : void
      {
      }
      
      public function get backgroundImageBounds() : Rectangle
      {
         return null;
      }
      
      public function get hasBackgroundImage() : Boolean
      {
         return false;
      }
      
      public function set backgroundImageBounds(param1:Rectangle) : void
      {
      }
   }
}

