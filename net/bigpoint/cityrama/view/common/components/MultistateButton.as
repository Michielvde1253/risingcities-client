package net.bigpoint.cityrama.view.common.components
{
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   import flash.ui.Keyboard;
   import mx.core.FlexGlobals;
   import mx.core.UIComponent;
   import net.bigpoint.cityrama.view.common.skins.MultiStateMiniButtonSkin;
   import net.bigpoint.cityrama.view.common.skins.MultistateSmallButtonSkin;
   
   public class MultistateButton extends ConfirmablePlusButton
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _skinParts = {
            "iconLeft":true,
            "iconRight":true,
            "sparkle":false,
            "plusIcon":false,
            "labelDisplay":false,
            "iconDisplay":false
         };
      }
      
      public var iconLeft:BriskImageDynaLib;
      
      public var iconRight:BriskImageDynaLib;
      
      public var sparkle:BriskImageDynaLib;
      
      private var _libNameLeft:String;
      
      private var _libNameRight:String;
      
      private var _imageNameLeft:String;
      
      private var _imageNameRight:String;
      
      private var _showSparkle:Boolean = false;
      
      private var _useSmallSkin:Boolean = false;
      
      private var _useMiniSkin:Boolean = false;
      
      public function MultistateButton()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr23);
         }
         this.focusEnabled = false;
         addr23:
      }
      
      public function get imageNameLeft() : String
      {
         return this._imageNameLeft;
      }
      
      public function set imageNameLeft(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._imageNameLeft = param1;
            if(!(_loc3_ && _loc2_))
            {
               invalidateProperties();
            }
         }
      }
      
      public function get libNameLeft() : String
      {
         return this._libNameLeft;
      }
      
      public function set libNameLeft(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._libNameLeft = param1;
            if(_loc2_)
            {
            }
            §§goto(addr23);
         }
         invalidateProperties();
         addr23:
      }
      
      public function get imageNameRight() : String
      {
         return this._imageNameRight;
      }
      
      public function set imageNameRight(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._imageNameRight = param1;
            if(_loc3_)
            {
               invalidateProperties();
            }
         }
      }
      
      public function get libNameRight() : String
      {
         return this._libNameRight;
      }
      
      public function set libNameRight(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._libNameRight = param1;
         }
      }
      
      override public function set label(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.label = param1;
            if(!_loc2_)
            {
               invalidateProperties();
            }
         }
      }
      
      override public function styleChanged(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.styleChanged(param1);
            if(_loc2_)
            {
               §§push(this.useSmallSkin);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        setStyle("skinClass",MultistateSmallButtonSkin);
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     addr58:
                     setStyle("skinClass",MultiStateMiniButtonSkin);
                  }
                  else
                  {
                     §§push(this.useMiniSkin);
                  }
               }
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§goto(addr58);
                  }
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.emphasized = false;
            if(_loc2_)
            {
               super.commitProperties();
               if(_loc2_ || _loc2_)
               {
                  §§push(this.iconLeft);
                  if(_loc2_ || _loc3_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(this._libNameLeft);
                           if(!_loc3_)
                           {
                              §§push(§§pop());
                              if(_loc2_)
                              {
                                 addr232:
                                 §§push(§§pop());
                                 if(_loc2_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§pop();
                                          if(_loc2_ || _loc1_)
                                          {
                                             §§push(this._imageNameLeft);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                §§push(§§pop());
                                                if(_loc2_ || _loc2_)
                                                {
                                                }
                                             }
                                          }
                                          addr92:
                                          addr183:
                                          addr160:
                                          §§push(this.iconLeft);
                                          if(_loc2_)
                                          {
                                             addr191:
                                             §§push(this.iconLeft);
                                             if(!_loc3_)
                                             {
                                                §§push(true);
                                                if(_loc2_ || _loc2_)
                                                {
                                                   §§push(§§pop());
                                                   if(!_loc3_)
                                                   {
                                                      var _loc1_:* = §§pop();
                                                      addr194:
                                                      if(_loc2_ || _loc2_)
                                                      {
                                                         §§pop().visible = §§pop();
                                                         if(!(_loc3_ && _loc1_))
                                                         {
                                                            §§push(_loc1_);
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                               if(!(_loc3_ && _loc1_))
                                                               {
                                                                  §§pop().includeInLayout = §§pop();
                                                                  if(_loc2_ || _loc2_)
                                                                  {
                                                                  }
                                                               }
                                                               addr197:
                                                               §§pop().includeInLayout = §§pop();
                                                               if(_loc3_ && Boolean(this))
                                                               {
                                                               }
                                                               addr372:
                                                               if(label != "")
                                                               {
                                                                  if(!(_loc3_ && _loc3_))
                                                                  {
                                                                     addr382:
                                                                     if(labelDisplay)
                                                                     {
                                                                        if(_loc3_)
                                                                        {
                                                                        }
                                                                     }
                                                                     addr410:
                                                                  }
                                                               }
                                                               else if(labelDisplay)
                                                               {
                                                                  if(!_loc3_)
                                                                  {
                                                                     addr415:
                                                                     UIComponent(labelDisplay).includeInLayout = false;
                                                                     if(_loc3_ && Boolean(this))
                                                                     {
                                                                     }
                                                                     addr450:
                                                                     plusIcon.includeInLayout = plusIcon.visible = showPlus;
                                                                     §§goto(addr459);
                                                                  }
                                                                  UIComponent(labelDisplay).visible = false;
                                                                  §§goto(addr427);
                                                               }
                                                               if(plusIcon)
                                                               {
                                                                  if(!_loc3_)
                                                                  {
                                                                     §§goto(addr450);
                                                                  }
                                                               }
                                                               §§goto(addr450);
                                                            }
                                                            addr196:
                                                            §§goto(addr197);
                                                         }
                                                         addr195:
                                                         §§goto(addr196);
                                                         §§push(_loc1_);
                                                      }
                                                      §§pop().visible = §§pop();
                                                      §§goto(addr195);
                                                   }
                                                   addr193:
                                                   _loc1_ = §§pop();
                                                   §§goto(addr194);
                                                }
                                                addr192:
                                                §§goto(addr193);
                                                §§push(§§pop());
                                             }
                                             §§goto(addr192);
                                             §§push(false);
                                          }
                                          §§push(this._libNameLeft);
                                          if(_loc2_ || _loc3_)
                                          {
                                             §§pop().dynaLibName = §§pop();
                                             if(_loc3_ && _loc2_)
                                             {
                                             }
                                             addr243:
                                             §§push(this._imageNameRight);
                                          }
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr372);
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc2_)
                                       {
                                          §§goto(addr92);
                                       }
                                       §§goto(addr415);
                                    }
                                    else
                                    {
                                       §§push(this.iconLeft);
                                    }
                                    addr189:
                                    §§goto(addr191);
                                    §§push(this.iconLeft);
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 addr246:
                                 if(§§pop())
                                 {
                                    if(_loc2_)
                                    {
                                       §§push(this.iconRight);
                                       if(_loc2_ || _loc3_)
                                       {
                                          addr358:
                                          §§push(this.iconRight);
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             §§push(true);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                §§push(§§pop());
                                                if(_loc2_ || _loc3_)
                                                {
                                                   _loc1_ = §§pop();
                                                   addr361:
                                                   if(_loc2_ || _loc2_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      if(_loc2_ || _loc2_)
                                                      {
                                                         §§push(_loc1_);
                                                         if(_loc2_ || _loc3_)
                                                         {
                                                            if(_loc2_ || Boolean(this))
                                                            {
                                                               §§pop().includeInLayout = §§pop();
                                                               if(!(_loc3_ && _loc1_))
                                                               {
                                                                  §§push(this.iconRight);
                                                                  if(!(_loc3_ && Boolean(this)))
                                                                  {
                                                                     §§push(this._libNameRight);
                                                                     if(!_loc3_)
                                                                     {
                                                                        §§pop().dynaLibName = §§pop();
                                                                        if(_loc2_ || _loc3_)
                                                                        {
                                                                           §§push(this.iconRight);
                                                                           if(_loc2_)
                                                                           {
                                                                           }
                                                                        }
                                                                        §§goto(addr415);
                                                                     }
                                                                     addr350:
                                                                     §§pop().dynaBmpSourceName = §§pop();
                                                                     if(!_loc3_)
                                                                     {
                                                                        §§goto(addr92);
                                                                     }
                                                                     §§goto(addr415);
                                                                  }
                                                                  §§goto(addr350);
                                                                  §§push(this._imageNameRight);
                                                               }
                                                               §§goto(addr415);
                                                            }
                                                            addr364:
                                                            §§pop().includeInLayout = §§pop();
                                                            if(_loc2_ || _loc3_)
                                                            {
                                                               §§goto(addr197);
                                                            }
                                                         }
                                                         addr363:
                                                         §§goto(addr364);
                                                      }
                                                      addr362:
                                                      §§goto(addr363);
                                                      §§push(_loc1_);
                                                   }
                                                   §§pop().visible = §§pop();
                                                   §§goto(addr362);
                                                }
                                                addr360:
                                                _loc1_ = §§pop();
                                                §§goto(addr361);
                                             }
                                             addr359:
                                             §§goto(addr360);
                                             §§push(§§pop());
                                          }
                                          §§goto(addr359);
                                          §§push(false);
                                       }
                                    }
                                    addr427:
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    addr459:
                                    return;
                                 }
                                 §§push(this.iconRight);
                                 §§goto(addr358);
                                 §§push(this.iconRight);
                              }
                              §§pop();
                              if(_loc2_ || _loc3_)
                              {
                                 §§goto(addr243);
                              }
                              §§goto(addr415);
                           }
                           addr245:
                           §§goto(addr246);
                           §§push(§§pop());
                        }
                        UIComponent(labelDisplay).includeInLayout = true;
                        if(_loc2_ || Boolean(this))
                        {
                           UIComponent(labelDisplay).visible = true;
                           if(_loc3_ && _loc3_)
                           {
                           }
                           §§goto(addr415);
                        }
                        §§goto(addr410);
                     }
                     addr205:
                     §§push(this.iconRight);
                     if(_loc2_)
                     {
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§push(this._libNameRight);
                              if(_loc2_ || _loc1_)
                              {
                                 §§push(§§pop());
                                 if(!_loc3_)
                                 {
                                    §§goto(addr232);
                                    §§push(§§pop());
                                 }
                                 §§goto(addr232);
                              }
                              §§goto(addr245);
                           }
                           §§goto(addr382);
                        }
                        §§goto(addr197);
                     }
                     §§goto(addr358);
                  }
                  addr181:
                  §§goto(addr183);
                  §§push(this._imageNameLeft);
               }
               §§goto(addr205);
            }
            §§push(this.iconLeft);
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr160);
            }
            §§goto(addr181);
         }
         §§push(this.iconLeft);
         if(!_loc3_)
         {
            §§goto(addr181);
         }
         else
         {
            §§goto(addr189);
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super.partAdded(param1,param2);
            if(!_loc3_)
            {
               if(param2 == this.iconLeft)
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§push(this._libNameLeft);
                     if(!_loc3_)
                     {
                        §§push(§§pop());
                        if(_loc4_ || Boolean(param1))
                        {
                           if(§§pop())
                           {
                              if(_loc4_ || Boolean(param1))
                              {
                              }
                           }
                           addr72:
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 §§push(this.iconLeft);
                                 if(!_loc3_)
                                 {
                                    §§push(true);
                                    if(!_loc3_)
                                    {
                                       §§pop().includeInLayout = §§pop();
                                       if(_loc4_ || Boolean(this))
                                       {
                                          addr102:
                                          §§push(this.iconLeft);
                                          if(!_loc3_)
                                          {
                                             §§push(true);
                                          }
                                          §§push(this._libNameLeft);
                                          if(!_loc3_)
                                          {
                                             §§pop().dynaLibName = §§pop();
                                             addr220:
                                             if(_loc4_ || Boolean(param1))
                                             {
                                                §§push(this.iconLeft);
                                             }
                                             §§push(this.sparkle);
                                             if(_loc4_)
                                             {
                                                §§push(true);
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   §§pop().includeInLayout = §§pop();
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                                else
                                                {
                                                   addr250:
                                                   §§pop().visible = §§pop();
                                                   if(_loc4_ || Boolean(param2))
                                                   {
                                                   }
                                                }
                                             }
                                             §§pop().includeInLayout = false;
                                          }
                                          addr118:
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(_loc3_ && Boolean(this))
                                          {
                                             addr205:
                                             §§push(this.sparkle);
                                             if(!_loc3_)
                                             {
                                                §§push(true);
                                                if(_loc4_ || _loc3_)
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(!_loc3_)
                                                   {
                                                      §§goto(addr220);
                                                   }
                                                }
                                                §§goto(addr250);
                                             }
                                             §§goto(addr220);
                                          }
                                       }
                                       else
                                       {
                                          addr144:
                                          UIComponent(labelDisplay).includeInLayout = true;
                                          if(!(_loc3_ && Boolean(param2)))
                                          {
                                             UIComponent(labelDisplay).visible = true;
                                             if(_loc4_)
                                             {
                                                addr188:
                                             }
                                          }
                                       }
                                       addr242:
                                    }
                                    §§pop().visible = §§pop();
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr116:
                                 §§goto(addr118);
                                 §§push(this._imageNameLeft);
                              }
                           }
                        }
                        §§pop();
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(this._imageNameLeft);
                        }
                        §§goto(addr205);
                     }
                     §§push(§§pop());
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr72);
                     }
                     else
                     {
                        addr202:
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              §§goto(addr205);
                           }
                           §§goto(addr220);
                        }
                        else
                        {
                           §§push(this.sparkle);
                           if(!_loc3_)
                           {
                              §§push(false);
                              if(_loc4_)
                              {
                                 §§goto(addr250);
                              }
                              §§goto(addr220);
                           }
                        }
                     }
                     §§goto(addr220);
                  }
                  else
                  {
                     addr139:
                     if(label != "")
                     {
                        if(_loc4_)
                        {
                           §§goto(addr144);
                        }
                        §§goto(addr242);
                     }
                     else
                     {
                        UIComponent(labelDisplay).includeInLayout = false;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           UIComponent(labelDisplay).visible = false;
                           if(_loc4_ || Boolean(this))
                           {
                              §§goto(addr188);
                           }
                           else
                           {
                              addr200:
                              §§goto(addr202);
                              §§push(this._showSparkle);
                           }
                        }
                     }
                  }
               }
               else if(param2 == labelDisplay)
               {
                  if(_loc4_)
                  {
                     §§goto(addr139);
                  }
                  §§goto(addr144);
               }
               else if(param2 == this.sparkle)
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr200);
                  }
               }
               return;
            }
            §§push(this.iconLeft);
            if(_loc4_)
            {
               §§goto(addr102);
            }
            §§goto(addr116);
         }
         §§goto(addr220);
         §§push(this.sparkle);
      }
      
      public function get showSparkle() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._showSparkle);
            if(_loc2_ || _loc2_)
            {
               §§push(§§pop());
               if(!(_loc1_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§pop();
            }
            §§goto(addr47);
         }
         addr47:
         !_showPlus;
         return §§pop();
      }
      
      public function set showSparkle(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && param1))
         {
            this._showSparkle = param1;
            if(_loc3_)
            {
               invalidateProperties();
            }
         }
      }
      
      public function get useSmallSkin() : Boolean
      {
         return this._useSmallSkin;
      }
      
      public function set useSmallSkin(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._useSmallSkin = param1;
         }
      }
      
      public function get useMiniSkin() : Boolean
      {
         return this._useMiniSkin;
      }
      
      public function set useMiniSkin(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._useMiniSkin = param1;
         }
      }
      
      override protected function keyDownHandler(param1:KeyboardEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Stage = null;
         if(_loc4_ || Boolean(param1))
         {
            if(param1.keyCode == Keyboard.SPACE)
            {
               if(_loc4_)
               {
                  this.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler);
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr103);
               }
               §§goto(addr63);
            }
            super.keyDownHandler(param1);
            §§goto(addr103);
         }
         this.removeEventListener(KeyboardEvent.KEY_UP,keyUpHandler);
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            addr63:
            _loc2_ = FlexGlobals.topLevelApplication.stage as Stage;
            if(!_loc3_)
            {
               _loc2_.focus = null;
               if(_loc4_ || Boolean(this))
               {
                  _loc2_.dispatchEvent(param1);
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            return;
         }
         addr103:
      }
      
      override public function set showPlus(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.showPlus = param1;
            if(_loc2_ || Boolean(this))
            {
               skin.invalidateProperties();
            }
         }
      }
   }
}

